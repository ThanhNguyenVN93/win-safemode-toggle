# Windows Safe Mode Toggle

A lightweight, 2-in-1 Windows batch script (`Boot_SafeMode.bat`) that automatically toggles between **Safe Mode (Minimal)** and **Normal Boot**.

## Features

- **Auto-Elevation**: Automatically requests Administrator privileges via UAC if not already running as Admin.
- **Smart Toggle**:
  - When in **Normal Mode**: Enables Safe Mode (Minimal) via `bcdedit` and reboots immediately.
  - When in **Safe Mode**: Removes Safe Mode boot flags and reboots back into Normal Mode.
- **Error Handling**: Checks `bcdedit` exit codes and alerts if BitLocker or permission issues prevent modifying Boot Configuration Data (BCD).

## Usage

1. Double-click `Boot_SafeMode.bat`.
2. Accept the UAC prompt to grant Administrator privileges.
3. Your PC will immediately restart into **Safe Mode (Minimal)**.
4. Once finished in Safe Mode, double-click `Boot_SafeMode.bat` again to restore **Normal Boot** and restart.

## Requirements

- Windows 10 / Windows 11 (or any Windows version with `bcdedit` and PowerShell).
- Administrator privileges.
