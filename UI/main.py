from __future__ import annotations

import queue

from uart_core import CompensationVector
from serial_controller import SerialController
from ui import App


def main() -> int:
    frames: "queue.Queue[CompensationVector]" = queue.Queue(maxsize=10)
    controller = SerialController(frame_queue=frames)
    app = App(controller=controller, frame_queue=frames)
    app.mainloop()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
