@echo off
title All-in-One PC Game Redistributables Installer
setlocal enabledelayedexpansion

:: Auto-elevate to Administrator
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

cd /d "%~dp0"

echo ============================================================
echo   All-in-One PC Game Redistributables Installer
echo ============================================================
echo.

if exist "dxwebsetup_DirectX_June2010.exe" (
    echo [1/16] Installing DirectX End-User Runtime (June 2010)...
    "dxwebsetup_DirectX_June2010.exe" /Q
)

if exist "oalinst.exe" (
    echo [2/16] Installing OpenAL...
    "oalinst.exe" /s
)

if exist "vcredist_2005_x86.exe" (
    echo [3/16] Installing Visual C++ 2005 SP1 (x86)...
    "vcredist_2005_x86.exe" /q
)
if exist "vcredist_2005_x64.exe" (
    echo [4/16] Installing Visual C++ 2005 SP1 (x64)...
    "vcredist_2005_x64.exe" /q
)

if exist "vcredist_2008_x86.exe" (
    echo [5/16] Installing Visual C++ 2008 SP1 (x86)...
    "vcredist_2008_x86.exe" /q
)
if exist "vcredist_2008_x64.exe" (
    echo [6/16] Installing Visual C++ 2008 SP1 (x64)...
    "vcredist_2008_x64.exe" /q
)

if exist "vcredist_2010_x86.exe" (
    echo [7/16] Installing Visual C++ 2010 SP1 (x86)...
    "vcredist_2010_x86.exe" /q /norestart
)
if exist "vcredist_2010_x64.exe" (
    echo [8/16] Installing Visual C++ 2010 SP1 (x64)...
    "vcredist_2010_x64.exe" /q /norestart
)

if exist "vcredist_2012_x86.exe" (
    echo [9/16] Installing Visual C++ 2012 Update 4 (x86)...
    "vcredist_2012_x86.exe" /install /quiet /norestart
)
if exist "vcredist_2012_x64.exe" (
    echo [10/16] Installing Visual C++ 2012 Update 4 (x64)...
    "vcredist_2012_x64.exe" /install /quiet /norestart
)

if exist "vcredist_2013_x86.exe" (
    echo [11/16] Installing Visual C++ 2013 (x86)...
    "vcredist_2013_x86.exe" /install /quiet /norestart
)
if exist "vcredist_2013_x64.exe" (
    echo [12/16] Installing Visual C++ 2013 (x64)...
    "vcredist_2013_x64.exe" /install /quiet /norestart
)

if exist "vc_redist_2015_2022_x86.exe" (
    echo [13/16] Installing Visual C++ 2015-2022 (x86)...
    "vc_redist_2015_2022_x86.exe" /install /quiet /norestart
)
if exist "vc_redist_2015_2022_x64.exe" (
    echo [14/16] Installing Visual C++ 2015-2022 (x64)...
    "vc_redist_2015_2022_x64.exe" /install /quiet /norestart
)

if exist "xnafx40_redist.msi" (
    echo [15/16] Installing Microsoft XNA Framework 4.0...
    msiexec /i "xnafx40_redist.msi" /qn /norestart
)

if exist "windowsdesktop-runtime-8.0-win-x64.exe" (
    echo [16/16] Installing .NET Desktop Runtime 8.0 (x64)...
    "windowsdesktop-runtime-8.0-win-x64.exe" /install /quiet /norestart
)

echo.
echo [Optional] Enabling .NET Framework 3.5 (for older 2006-2012 games)...
dism /online /enable-feature /featurename:NetFx3 /All /NoRestart >nul 2>&1

echo.
echo ============================================================
echo   All redistributables installed! Reboot if prompted by a game.
echo ============================================================
pause
