# PC Game Redistributables — Setup Pack

A single-folder collection of official Microsoft and audio runtime installers required to run modern and classic PC games on Windows without missing `.dll` errors.

## Overview

Most PC game launch failures—such as missing `vcruntime140.dll`, `msvcp140.dll`, `msvcr120.dll`, `d3dx9_43.dll`, `xinput1_3.dll`, `OpenAL32.dll`, or error `0xc000007b`—occur because Windows does not ship older DirectX, Visual C++, XNA, or audio runtimes by default.

Instead of downloading individual `.dll` files from third-party websites (which is unsafe and often causes version mismatches), this repository bundles the official digitally signed redistributable installers in one place.

## Quick Start

1. Download or clone this repository to your Windows PC (if using **Download ZIP**, extract the entire `.zip` folder first).
2. Open the extracted folder and run the installer(s) your game needs (for Visual C++, install both `x86` and `x64` packages on 64-bit Windows).
3. Accept the Administrator (UAC) prompt when asked.
4. Restart your computer if any installer recommends a reboot.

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

For legacy 2006–2012 games that require **.NET Framework 3.5**, enable it under **Control Panel -> Turn Windows features on or off**.

## Troubleshooting

### 1. Installer Fails or Won't Start

| Symptom | Cause | Fix |
|---|---|---|
| "Another installation is in progress" (`1618`) | Windows Update or another setup is running | Wait for the other installation to finish, then re-run the installer. |
| "A newer version is already installed" (`1638` / `5100`) | Your system already has an up-to-date runtime | No action needed. |
| Fatal error (`1603`) | Pending Windows update or locked temp files | Restart your PC, temporarily pause third-party antivirus if needed, and re-run. |
| DirectX or `.NET 3.5` fails | Offline or Windows Update service disabled | Connect to the internet and retry `dxwebsetup_DirectX_June2010.exe` or enable `.NET Framework 3.5` in Windows Features. |

### 2. Game Still Shows an Error After Installing Everything

- **GPU Drivers (`vulkan-1.dll`, DirectX 12, PhysX):** Update or clean-install your [NVIDIA](https://www.nvidia.com/drivers), [AMD](https://www.amd.com/support), or [Intel](https://www.intel.com/content/www/us/en/download-center/home.html) graphics driver.
- **Corrupted Core Windows DLLs (`ucrtbase.dll`, `mfplat.dll`, `ntdll.dll`):** Open Command Prompt as Administrator and run:
  ```cmd
  DISM /Online /Cleanup-Image /RestoreHealth
  sfc /scannow
  ```
- **Missing Game-Folder DLLs (`steam_api64.dll`, `bink2w64.dll`, etc.):** These belong inside the game's own directory. Check Windows Security or antivirus quarantine history, restore the file, and verify game files in your launcher.
