from __future__ import annotations

import queue
import tkinter as tk
from tkinter import ttk, messagebox

from typing import Optional

from serial_controller import SerialController
from uart_core import CompensationVector, BAUDRATE, IMAGE_WIDTH, IMAGE_HEIGHT


class App(tk.Tk):

    def __init__(
        self,
        controller: SerialController,
        frame_queue: "queue.Queue[CompensationVector]",
    ):
        super().__init__()
        self.title("UART H-Detector Monitor")
        self.geometry("520x520")
        self.resizable(False, False)

        self.controller = controller
        self.frame_queue = frame_queue

        container = ttk.Frame(self, padding=12)
        container.pack(fill=tk.BOTH, expand=True)

        controls = ttk.Frame(container)
        controls.pack(fill=tk.X, pady=(0, 8))

        ttk.Label(controls, text="Port COM / URL:").pack(side=tk.LEFT)
        self.port_var = tk.StringVar(value=self.controller.current_port)
        self.entry_port = ttk.Entry(controls, textvariable=self.port_var, width=12)
        self.entry_port.pack(side=tk.LEFT, padx=6)

        self.btn_connect = ttk.Button(controls, text="Se connecter", command=self._connect_clicked)
        self.btn_connect.pack(side=tk.LEFT)

        self.var_h = tk.StringVar(value="H detecte: -")
        self.var_abs = tk.StringVar(value="Coord. dans l'image: -")
        self.var_rel = tk.StringVar(value="Coord depuis le centre: -")

        ttk.Label(container, textvariable=self.var_h, font=("Segoe UI", 14)).pack(anchor="w", pady=4)
        ttk.Label(container, textvariable=self.var_abs, font=("Segoe UI", 12)).pack(anchor="w", pady=2)
        ttk.Label(container, textvariable=self.var_rel, font=("Segoe UI", 12)).pack(anchor="w", pady=2)

        self.canvas_size = 220
        self.canvas = tk.Canvas(container, width=self.canvas_size, height=self.canvas_size, bg="white")
        self.canvas.pack(pady=8)
        self._vector_id: Optional[int] = None
        self._canvas_center = (self.canvas_size / 2, self.canvas_size / 2)
        self._visual_half = (self.canvas_size / 2) - 20
        self._half_extent = max(IMAGE_WIDTH, IMAGE_HEIGHT) / 2
        self._scale = self._visual_half / self._half_extent if self._half_extent else 1.0
        self._draw_axes()

        self.after(50, self._poll_queue)

        self.protocol("WM_DELETE_WINDOW", self._safe_close)

    def _connect_clicked(self) -> None:
        port = (self.port_var.get() or "").strip()
        if not port:
            messagebox.showerror("Port manquant", "Veuillez saisir un nom de port (ex: COM3 ou /dev/ttyUSB0)")
            return

        try:
            self.controller.connect(port, BAUDRATE)
        except ValueError as err:
            messagebox.showerror("Port invalide", str(err))
            self._display_unknown_if_physical(port)
            return
        except Exception as e:
            messagebox.showerror("Connexion échouée", f"Impossible de se connecter à {port}:\n{e}")
            self._display_unknown_if_physical(port)
            return

        messagebox.showinfo(
            "Connexion réussie", f"Connecté au port {port} à {BAUDRATE} bauds."
        )

    def _poll_queue(self):
        latest: Optional[CompensationVector] = None
        try:
            while True:
                latest = self.frame_queue.get_nowait()
        except queue.Empty:
            pass

        if latest is not None:
            if latest.h_found:
                self.var_h.set("H detecte: Oui")
                self.var_abs.set(f"Coord. dans l'image: ({latest.x}, {latest.y})")
                self.var_rel.set(f"Coord depuis le centre: ({int(latest.comp_x)}, {int(latest.comp_y)})")
                self._draw_vector(latest)
            else:
                self.var_h.set("H detecte: Non")
                self.var_abs.set("Coord. dans l'image: -")
                self.var_rel.set("Coord depuis le centre: -")
                self._clear_vector()

        self.after(50, self._poll_queue)

    def _safe_close(self):
        self.controller.shutdown()
        self.destroy()

    def _display_unknown_if_physical(self, port: str) -> None:
        if "://" in port:
            return
        self.var_h.set("H detecte: ?")
        self.var_abs.set("Coord. dans l'image: ?")
        self.var_rel.set("Coord depuis le centre: ?")
        self._clear_vector()

    def _draw_vector(self, frame: CompensationVector) -> None:
        self._clear_vector()
        offset_x = frame.comp_x * self._scale
        offset_y = frame.comp_y * self._scale
        offset_x = max(-self._visual_half, min(self._visual_half, offset_x))
        offset_y = max(-self._visual_half, min(self._visual_half, offset_y))
        if offset_x == 0 and offset_y == 0:
            return
        end_x = self._canvas_center[0] + offset_x
        end_y = self._canvas_center[1] - offset_y
        self._vector_id = self.canvas.create_line(
            self._canvas_center[0],
            self._canvas_center[1],
            end_x,
            end_y,
            arrow=tk.LAST,
            width=2,
            fill="red",
        )

    def _clear_vector(self) -> None:
        if self._vector_id is not None:
            self.canvas.delete(self._vector_id)
            self._vector_id = None

    def _draw_axes(self) -> None:
        cx, cy = self._canvas_center
        self.canvas.delete("axis")
        self.canvas.create_line(0, cy, self.canvas_size, cy, fill="gray", tags="axis")
        self.canvas.create_line(cx, 0, cx, self.canvas_size, fill="gray", tags="axis")
        self.canvas.create_text(self.canvas_size - 20, cy - 10, text="X (px)", fill="gray", tags="axis")
        self.canvas.create_text(cx + 20, 10, text="Y (px)", fill="gray", tags="axis")

        num_ticks = 3
        visual_step = self._visual_half / (num_ticks + 1)
        for i in range(1, num_ticks + 1):
            offset = visual_step * i
            # Positive direction (right)
            x_pos = cx + offset
            self.canvas.create_line(x_pos, cy - 5, x_pos, cy + 5, fill="gray", tags="axis")
            x_value = int(offset / self._scale)
            self.canvas.create_text(x_pos, cy + 15, text=f"+{x_value}", fill="gray", tags="axis")
            # Negative direction (left)
            x_neg = cx - offset
            self.canvas.create_line(x_neg, cy - 5, x_neg, cy + 5, fill="gray", tags="axis")
            self.canvas.create_text(x_neg, cy + 15, text=f"-{x_value}", fill="gray", tags="axis")

            y_pos = cy - offset
            y_value = int(offset / self._scale)
            self.canvas.create_line(cx - 5, y_pos, cx + 5, y_pos, fill="gray", tags="axis")
            self.canvas.create_text(cx - 35, y_pos, text=f"+{y_value}", fill="gray", tags="axis")
            y_neg = cy + offset
            self.canvas.create_line(cx - 5, y_neg, cx + 5, y_neg, fill="gray", tags="axis")
            self.canvas.create_text(cx - 35, y_neg, text=f"-{y_value}", fill="gray", tags="axis")
