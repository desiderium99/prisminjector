# PRISM Injector

A small, launcher-styled DLL injector for 64-bit Windows, built with Python and PySide6.

![PRISM Injector](preview.png)

## Features

- Dark, purple launcher UI with a custom frameless window (snap / resize / maximize supported)
- Live process browser with search, `x64` / `x86` filters, and `All` / `Apps` / `Background` tabs
- Target selector + one-click injection from the header or from any process row
- Classic Win32 injection: `OpenProcess` → `VirtualAllocEx` → `WriteProcessMemory` →
  `CreateRemoteThread(LoadLibraryW)`
- Picks up `SeDebugPrivilege` when available and offers a **Run as admin** relaunch
- Load a DLL with the file picker (`Ctrl+O`), drag-and-drop, or a command-line argument
- `F5` refreshes the process list; search by name, PID, window title, or path
- No external runtime assets — the cube logo and icons are drawn in code

## Requirements

- Windows 10 or 11, 64-bit
- **Running from source:** Python 3.10+ (64-bit) and PySide6
- **Packaged build:** no Python installation required

> This is a 64-bit injector. It can only target 64-bit processes. 32-bit processes
> are listed with a disabled Inject button.

## Run from source

1. Run `setup.bat` once. It creates a local `.venv` and installs `PySide6-Essentials`.
2. Run `run.bat`.

Or manually:

```bat
python -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements.txt
.venv\Scripts\pythonw.exe main.py
```

You can also start with a DLL already selected:

```bat
.venv\Scripts\pythonw.exe main.py "C:\path\to\mod.dll"
```

## Build a standalone app

Run `build.bat`. It installs PyInstaller, regenerates the app icon, and produces
`dist\PrismInjector\PrismInjector.exe` (one-folder build).

```bat
build.bat
```

## Using it

1. **Choose a DLL** — click `DLL · not selected`, press `Ctrl+O`, or drop a `.dll`
   onto the window.
2. **Pick a target** — use the search box and the `x64` / `x86` pills, then select
   a process. **Enter** in the search box selects the first visible result.
3. **Inject** — press the white **Inject** button, the row's **Inject** button,
   or double-click a process row.

The status bar at the bottom reports the selected target, the injection result,
and errors (access denied, missing DLL, failed `LoadLibrary`, etc.).

If a protected or elevated application is missing or refuses injection, use
**Run as admin** in the top-right of the action area (UAC will prompt) or launch
PRISM from an elevated terminal.

### Keyboard shortcuts

| Shortcut | Action |
| --- | --- |
| `Ctrl+O` | Choose a DLL |
| `F5` | Refresh the process list |
| `Enter` (in search) | Select the first visible process |
| `Esc` (in search) | Clear the search |

## How it works

PRISM uses the standard `LoadLibraryW` remote-thread technique. It opens the
target with the minimum rights needed (`PROCESS_CREATE_THREAD`,
`PROCESS_VM_OPERATION`, `PROCESS_VM_WRITE`, `PROCESS_VM_READ`, and
`PROCESS_QUERY_LIMITED_INFORMATION`), writes the DLL path into the target,
and starts a remote thread at `LoadLibraryW`. It waits for the thread, checks
the returned module handle, and frees the remote allocation.

There is no manual mapping, module hiding, anti-cheat bypass, or persistence.

## Notes and limitations

- **Permission:** the target must be at the same or a lower integrity level.
  Run PRISM as administrator for elevated applications.
- **Bitness:** this build is x64-only. A `LoadLibrary` failure inside a target
  usually means a bitness mismatch, missing dependency, or a `DllMain` error.
- **Games with anti-cheat:** injection will likely be blocked. PRISM does not
  attempt to evade protection systems, and using it where it is prohibited can
  get your account banned.
- **Minecraft Java / Fabric:** those installations run on the JVM. Use Fabric
  mods (or a Java agent) rather than DLL injection. PRISM targets native Windows
  processes.
- **Antivirus:** process-injection APIs are commonly flagged by heuristics.
  The full source is included so you can inspect and build it yourself.
- **Use responsibly:** only inject code into software you own or are explicitly
  authorised to modify.

## Project layout

```
main.py                 entry point
prism/theme.py          palette + Qt stylesheet
prism/widgets.py        custom UI pieces (logo, selector, rows, status bar…)
prism/mainwindow.py     window layout and application logic
prism/winapi.py         process enumeration + DLL injection
prism/icons.py          painted app/cube/arrow icons
tools/make_icon.py      generates assets/PrismInjector.ico
assets/                 generated icon
```

## License / warranty

Provided as-is, without warranty of any kind. You are responsible for how you
use it.

