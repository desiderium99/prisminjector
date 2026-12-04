from __future__ import annotations

import ctypes
import os
import sys

from PySide6.QtWidgets import QApplication

from prism import theme
from prism.icons import app_icon
from prism.mainwindow import MainWindow


def main() -> None:
    if sys.platform == "win32":
        try:
            ctypes.windll.shell32.SetCurrentProcessExplicitAppUserModelID(
                "Prism.Injector.1"
            )
        except Exception:
            pass

    app = QApplication(sys.argv)
    app.setApplicationName("PRISM Injector")
    app.setApplicationDisplayName("PRISM Injector")
    app.setOrganizationName("PRISM")
    theme.apply_theme(app)
    app.setWindowIcon(app_icon())

    window = MainWindow(initial_dll=next(
        (arg for arg in sys.argv[1:] if arg.lower().endswith(".dll") and os.path.isfile(arg)),
        None,
    ))
    window.show()
    sys.exit(app.exec())


if __name__ == "__main__":
    main()
