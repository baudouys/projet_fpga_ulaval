from __future__ import annotations

import queue
from typing import Optional

from uart_core import BAUDRATE, CompensationVector, SerialFrameReader


class SerialController:

    def __init__(self, frame_queue: "queue.Queue[CompensationVector]"):
        self._queue = frame_queue
        self._reader: Optional[SerialFrameReader] = None

    @property
    def current_port(self) -> str:
        return self._reader.port if self._reader else ""

    def connect(self, port: str, baudrate: int = BAUDRATE) -> None:
        if not port:
            raise ValueError("Nom de port manquant")

        self.disconnect()
        reader = SerialFrameReader(port=port, baudrate=baudrate, output_queue=self._queue)
        reader.start()
        self._reader = reader

    def disconnect(self) -> None:
        if self._reader is None:
            return
        try:
            self._reader.stop()
        finally:
            self._reader = None

    def shutdown(self) -> None:
        self.disconnect()
