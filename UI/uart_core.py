from __future__ import annotations

from dataclasses import dataclass
import math
import queue
import threading
import time
from typing import Callable, Optional, Tuple

try:
    import serial
except Exception:
    serial = None


BAUDRATE = 19200
BYTES_PER_FRAME = 5
IMAGE_WIDTH = 1280
IMAGE_HEIGHT = 720


@dataclass(frozen=True)
class DetectionFrame:
    h_found: int
    x: int
    y: int


@dataclass(frozen=True)
class CompensationVector:
    h_found: int
    x: int
    y: int
    comp_x: float
    comp_y: float


class FrameDecoder:

    @staticmethod
    def decode(frame_bytes: bytes) -> DetectionFrame:
        if len(frame_bytes) != BYTES_PER_FRAME:
            raise ValueError(
                f"Trame invalide: attendu {BYTES_PER_FRAME} octets, "
                f"reçu {len(frame_bytes)}"
            )

        p5, p4, p3, p2, p1 = frame_bytes
        print(frame_bytes)
        h_found = p1 & 0x01
        x = (p2 << 8) | p3
        y = (p4 << 8) | p5
        return DetectionFrame(h_found=h_found, x=x, y=y)


class SerialPortFactory:

    @staticmethod
    def is_url_port(port: str) -> bool:
        return "://" in port

    @staticmethod
    def create(port: str, baudrate: int, timeout: float):
        if serial is None:
            raise RuntimeError(
                "pyserial non disponible. Installez-le avec: pip install pyserial"
            )

        open_kwargs = dict(
            baudrate=baudrate,
            bytesize=serial.EIGHTBITS,
            parity=serial.PARITY_NONE,
            stopbits=serial.STOPBITS_ONE,
            timeout=timeout,
        )

        opener = serial.serial_for_url if SerialPortFactory.is_url_port(port) else serial.Serial
        try:
            return opener(port, **open_kwargs)
        except Exception as exc:
            raise RuntimeError(
                f"Impossible d'ouvrir le port série {port}: {exc}"
            ) from exc


class LoopbackDataFeeder:

    def __init__(
        self,
        ser,
        width: int,
        height: int,
        interval: float = 0.05,
        radius_ratio: float = 0.35,
        angle_step: float = 0.08,
    ):
        self._ser = ser
        self._interval = interval
        self._width = width
        self._height = height
        self._cx = width / 2.0
        self._cy = height / 2.0
        self._radius = min(width, height) * radius_ratio
        self._angle = 0.0
        self._angle_step = angle_step
        self._stop = threading.Event()
        self._thread: Optional[threading.Thread] = None

    def start(self) -> None:
        if self._thread and self._thread.is_alive():
            return
        self._stop.clear()
        self._thread = threading.Thread(
            target=self._run, name="LoopbackFeeder", daemon=True
        )
        self._thread.start()

    def stop(self) -> None:
        self._stop.set()
        if self._thread:
            self._thread.join(timeout=1.0)
            self._thread = None

    def _run(self) -> None:
        while not self._stop.is_set():
            h_found = 1
            x = int(self._cx + self._radius * math.cos(self._angle))
            y = int(self._cy + self._radius * math.sin(self._angle))
            x = max(0, min(0xFFFF, x))
            y = max(0, min(0xFFFF, y))
            frame = bytes(
                [
                    h_found & 0x01,
                    (x >> 8) & 0xFF,
                    x & 0xFF,
                    (y >> 8) & 0xFF,
                    y & 0xFF,
                ]
            )
            try:
                self._ser.write(frame)
            except Exception:
                break

            time.sleep(self._interval)
            self._angle = (self._angle + self._angle_step) % (2 * math.pi)


class CompensationCalculator:

    def __init__(self, width: int, height: int):
        self.cx = width / 2.0
        self.cy = height / 2.0

    def compute(self, frame: DetectionFrame) -> CompensationVector:
        comp_x = frame.x - self.cx
        comp_y = self.cy - frame.y
        return CompensationVector(
            h_found=frame.h_found,
            x=frame.x,
            y=frame.y,
            comp_x=comp_x,
            comp_y=comp_y,
        )


class SerialFrameReader:

    def __init__(
        self,
        port: str,
        baudrate: int,
        output_queue: "queue.Queue[CompensationVector]",
        timeout: float = 0.05,
        verbose: bool = False,
        image_width: int = IMAGE_WIDTH,
        image_height: int = IMAGE_HEIGHT,
        port_factory: Callable[[str, int, float], object] = SerialPortFactory.create,
    ):
        self.port = port
        self.baudrate = baudrate
        self.timeout = timeout
        self.output_queue = output_queue
        self.verbose = verbose
        self._port_factory = port_factory
        self._stop_event = threading.Event()
        self._thread: Optional[threading.Thread] = None
        self._ser = None
        self._feeder: Optional[LoopbackDataFeeder] = None
        self._image_width = image_width
        self._image_height = image_height
        self._compensation = CompensationCalculator(image_width, image_height)

    def start(self) -> None:
        if self._thread and self._thread.is_alive():
            return

        self._ser = self._port_factory(self.port, self.baudrate, self.timeout)
        self._stop_event.clear()

        if SerialPortFactory.is_url_port(self.port) and "loop://" in self.port:
            self._feeder = LoopbackDataFeeder(
                self._ser,
                width=self._image_width,
                height=self._image_height,
            )
            self._feeder.start()

        self._thread = threading.Thread(
            target=self._run, name="SerialFrameReader", daemon=True
        )
        self._thread.start()

    def stop(self) -> None:
        self._stop_event.set()
        if self._thread:
            self._thread.join(timeout=1.0)
            self._thread = None

        if self._feeder:
            self._feeder.stop()
            self._feeder = None

        if self._ser:
            try:
                self._ser.close()
            except Exception:
                pass
            self._ser = None

    def _run(self) -> None:
        buffer = bytearray()
        ser = self._ser
        assert ser is not None

        while not self._stop_event.is_set():
            chunk = self._read_available(ser)
            if not chunk:
                continue

            buffer.extend(chunk)
            self._drain_buffer(buffer)

    def _read_available(self, ser) -> bytes:
        try:
            to_read = ser.in_waiting if hasattr(ser, "in_waiting") else 1
            if not isinstance(to_read, int) or to_read <= 0:
                to_read = 1
            return ser.read(to_read)
        except Exception:
            time.sleep(0.05)
            return b""

    def _drain_buffer(self, buffer: bytearray) -> None:
        total = len(buffer)
        usable = total - (total % BYTES_PER_FRAME)
        if usable <= 0:
            return

        frames_chunk = buffer[:usable]
        del buffer[:usable]

        for start in range(0, len(frames_chunk), BYTES_PER_FRAME):
            frame_bytes = bytes(frames_chunk[start : start + BYTES_PER_FRAME])
            try:
                frame = FrameDecoder.decode(frame_bytes)
            except ValueError:
                continue

            if self.verbose:
                self._log_frame(frame)

            processed = self._compensation.compute(frame)
            self._publish(processed)

    def _publish(self, frame: CompensationVector) -> None:
        try:
            self.output_queue.put_nowait(frame)
        except queue.Full:
            try:
                _ = self.output_queue.get_nowait()
            except queue.Empty:
                pass
            finally:
                try:
                    self.output_queue.put_nowait(frame)
                except queue.Full:
                    pass

    @staticmethod
    def _log_frame(frame: DetectionFrame) -> None:
        if frame.h_found:
            print(f"Forme trouvée : X={frame.x}, Y={frame.y}")
        else:
            print("Aucune aire d'atterrissage détectée")
