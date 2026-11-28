# PC Game Redistributables — All-in-One Setup Pack

A complete, single-click collection of official Microsoft and audio runtime installers required to run modern and classic PC games on Windows without missing `.dll` errors.

## Overview

Most PC game launch failures—such as missing `vcruntime140.dll`, `msvcp140.dll`, `msvcr120.dll`, `d3dx9_43.dll`, `xinput1_3.dll`, `OpenAL32.dll`, or error `0xc000007b`—occur because Windows does not ship older DirectX, Visual C++, XNA, or audio runtimes by default.

Instead of downloading individual `.dll` files from third-party websites (which is unsafe and often causes version mismatches), this repository bundles the official redistributable installers and automates their installation in one step.

## Quick Start (One-Click Install)

1. Download or clone this repository to your Windows PC.
2. Double-click **`install-all.bat`**.
3. Accept the Windows Administrator (UAC) prompt when asked.
4. Wait for all 16 installers and the `.NET Framework 3.5` feature check to complete.
5. Restart your computer if prompted by a game.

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

- Automatically requests Administrator privileges if not already elevated.
- Runs each installer silently without forcing a reboot mid-installation (`/norestart` / `/quiet` / `/q`).
- Installs both 32-bit (`x86`) and 64-bit (`x64`) Visual C++ runtimes, which prevents `0xc000007b` architecture mismatch errors.
- Enables `.NET Framework 3.5` via Windows DISM for older titles.

## Additional Notes

- **GPU Drivers (Vulkan / PhysX):** Ensure your [NVIDIA](https://www.nvidia.com/drivers), [AMD](https://www.amd.com/support), or [Intel](https://www.intel.com/content/www/us/en/download-center/home.html) graphics driver is up to date for `vulkan-1.dll`, DirectX 12, and PhysX support.
- **System File Integrity:** If a core Windows DLL (such as `ucrtbase.dll` or `mfplat.dll`) is corrupted, open Command Prompt as Administrator and run `DISM /Online /Cleanup-Image /RestoreHealth` followed by `sfc /scannow`.
- **Antivirus False Positives:** If a game-folder DLL (such as `steam_api64.dll`) is missing, check Windows Security or your antivirus quarantine history.
