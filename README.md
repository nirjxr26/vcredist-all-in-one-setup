# PC Game Redistributables — All-in-One Setup Pack

A complete, single-click collection of official Microsoft and audio runtime installers required to run modern and classic PC games on Windows without missing `.dll` errors.

## Overview

Most PC game launch failures—such as missing `vcruntime140.dll`, `msvcp140.dll`, `msvcr120.dll`, `d3dx9_43.dll`, `xinput1_3.dll`, `OpenAL32.dll`, or error `0xc000007b`—occur because Windows does not ship older DirectX, Visual C++, XNA, or audio runtimes by default.

Instead of downloading individual `.dll` files from third-party websites (which is unsafe and often causes version mismatches), this repository bundles the official digitally signed redistributable installers and automates their installation in one step.

## Quick Start (One-Click Install)

1. Download or clone this repository to your Windows PC (if using **Download ZIP**, extract the entire `.zip` folder first—do not run `install-all.bat` from inside the ZIP preview).
2. Double-click **`install-all.bat`**.
3. If Windows SmartScreen appears, click **More info** and then **Run anyway**.
4. Accept the Administrator (UAC) prompt when asked.
5. Wait for all 16 installers and `.NET Framework 3.5` to finish, then review the summary.
6. Restart your computer if the summary recommends a reboot.

## Included Redistributables

| # | Package | Architecture | Installer File | Common Errors / DLLs Fixed |
|---|---|---|---|---|
| 1 | DirectX End-User Runtime (June 2010) | x86 / x64 | `dxwebsetup_DirectX_June2010.exe` | `d3dx9_43.dll`, `d3dx10_43.dll`, `d3dx11_43.dll`, `d3dcompiler_43.dll`, `xinput1_3.dll`, `X3DAudio1_7.dll`, `XAPOFX1_5.dll` |
| 2 | OpenAL | x86 / x64 | `oalinst.exe` | `OpenAL32.dll` |
| 3 | Visual C++ 2005 SP1 | x86 | `vcredist_2005_x86.exe` | `msvcr80.dll`, `msvcp80.dll` |
| 4 | Visual C++ 2005 SP1 | x64 | `vcredist_2005_x64.exe` | `msvcr80.dll`, `msvcp80.dll` |
| 5 | Visual C++ 2008 SP1 | x86 | `vcredist_2008_x86.exe` | `msvcr90.dll`, `msvcp90.dll` |
| 6 | Visual C++ 2008 SP1 | x64 | `vcredist_2008_x64.exe` | `msvcr90.dll`, `msvcp90.dll` |
| 7 | Visual C++ 2010 SP1 | x86 | `vcredist_2010_x86.exe` | `msvcr100.dll`, `msvcp100.dll` |
| 8 | Visual C++ 2010 SP1 | x64 | `vcredist_2010_x64.exe` | `msvcr100.dll`, `msvcp100.dll` |
| 9 | Visual C++ 2012 Update 4 | x86 | `vcredist_2012_x86.exe` | `msvcr110.dll`, `msvcp110.dll` |
| 10 | Visual C++ 2012 Update 4 | x64 | `vcredist_2012_x64.exe` | `msvcr110.dll`, `msvcp110.dll` |
| 11 | Visual C++ 2013 | x86 | `vcredist_2013_x86.exe` | `msvcr120.dll`, `msvcp120.dll` |
| 12 | Visual C++ 2013 | x64 | `vcredist_2013_x64.exe` | `msvcr120.dll`, `msvcp120.dll` |
| 13 | Visual C++ 2015–2022 | x86 | `vc_redist_2015_2022_x86.exe` | `vcruntime140.dll`, `msvcp140.dll` |
| 14 | Visual C++ 2015–2022 | x64 | `vc_redist_2015_2022_x64.exe` | `vcruntime140.dll`, `vcruntime140_1.dll`, `msvcp140.dll` |
| 15 | Microsoft XNA Framework 4.0 | x86 / x64 | `xnafx40_redist.msi` | `Microsoft.Xna.Framework.*.dll` |
| 16 | .NET Desktop Runtime 8.0 | x64 | `windowsdesktop-runtime-8.0-win-x64.exe` | Modern .NET / C# games and mod managers |
| 17 | .NET Framework 3.5 | Windows Feature | Enabled automatically by `install-all.bat` | Legacy .NET 2.0 / 3.0 / 3.5 games and launchers |

## What `install-all.bat` Does

- Automatically requests Administrator privileges and falls back cleanly with instructions if UAC elevation fails.
- Checks internet connectivity before running `dxwebsetup_DirectX_June2010.exe` and `.NET Framework 3.5`.
- Runs every installer sequentially (`start "" /wait`) to prevent concurrent Windows Installer conflicts.
- Automatically retries once if Windows Installer is temporarily busy (`1618`).
- Installs both 32-bit (`x86`) and 64-bit (`x64`) Visual C++ runtimes, preventing `0xc000007b` architecture mismatch errors.
- Writes a full execution log to `%TEMP%\vcredist-install-log.txt` and displays a final summary.

## Troubleshooting and Error Codes

### 1. Script Will Not Run or Closes Immediately

| Symptom | Cause | Fix |
|---|---|---|
| "Windows protected your PC" (SmartScreen) | Files downloaded from GitHub have the Mark of the Web | Click **More info** -> **Run anyway**. |
| Script says files are `SKIPPED (not found)` | `install-all.bat` was run directly from inside a `.zip` file | Right-click the `.zip`, choose **Extract All...**, open the extracted folder, and run `install-all.bat`. |
| "Could not elevate to Administrator" / Exit code `5` or `740` | UAC prompt was declined or blocked | Right-click `install-all.bat` and select **Run as administrator**. |
| Antivirus blocks `install-all.bat` | Overly strict heuristic protection | Temporarily allow `install-all.bat` in Windows Security / your antivirus, or run the `.exe` files manually. |

### 2. Installer Exit Codes Reported by `install-all.bat`

| Exit Code | Meaning | What to Do |
|---|---|---|
| `0` | Installed successfully | No action needed. |
| `3010` / `1641` | Installed successfully, reboot recommended | Restart your PC after `install-all.bat` finishes. |
| `1638` | Same or a newer version is already installed | No action needed; your system already has an up-to-date runtime. |
| `1618` | Another installation is already in progress | `install-all.bat` retries automatically once. If it still fails, close Windows Update or other setups, wait a minute, and re-run `install-all.bat`. |
| `1603` | Fatal error during installation | Restart your PC to clear pending Windows updates, temporarily pause third-party antivirus if it locks installer temp files, and re-run `install-all.bat`. |
| `1602` | Installation was cancelled | Re-run `install-all.bat` without cancelling any setup. |
| `1625` | Blocked by system policy / Group Policy | Contact your system administrator or run from an unrestricted local Administrator account. |
| Non-zero on `DirectX` or `.NET 3.5` | Offline or Windows Update service disabled | Connect to the internet and re-run `install-all.bat` (or `dxwebsetup_DirectX_June2010.exe` directly). For `.NET 3.5`, you can also enable it under **Control Panel -> Turn Windows features on or off**. |

### 3. Game Still Shows an Error After Installing Everything

- **GPU Drivers (`vulkan-1.dll`, DirectX 12, PhysX):** Update or clean-install your [NVIDIA](https://www.nvidia.com/drivers), [AMD](https://www.amd.com/support), or [Intel](https://www.intel.com/content/www/us/en/download-center/home.html) graphics driver.
- **Corrupted Core Windows DLLs (`ucrtbase.dll`, `mfplat.dll`, `ntdll.dll`):** Open Command Prompt as Administrator and run:
  ```cmd
  DISM /Online /Cleanup-Image /RestoreHealth
  sfc /scannow
  ```
- **Missing Game-Folder DLLs (`steam_api64.dll`, `bink2w64.dll`, etc.):** These belong inside the game's own directory. Check Windows Security or antivirus quarantine history, restore the file, and verify game files in your launcher.
