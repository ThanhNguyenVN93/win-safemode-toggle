@echo off
chcp 65001 >nul
title Toggle Safe Mode (Minimal / Normal)

:: Check for Administrator privileges and auto-elevate if needed
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: Check if Safe Mode is currently configured in BCD or running in Safe Mode
bcdedit /enum {current} | findstr /i "safeboot" >nul
if %errorlevel% equ 0 goto EXIT_SAFEMODE
if defined SAFEBOOT_OPTION goto EXIT_SAFEMODE

:ENTER_SAFEMODE
bcdedit /deletevalue {current} safebootalternateshell >nul 2>&1
bcdedit /set {current} safeboot minimal
if %errorlevel% neq 0 (
    echo [ERROR] Failed to enable Safe Mode. Check BitLocker or Administrator rights.
    pause
    exit /b 1
)
shutdown /r /t 0
exit /b

:EXIT_SAFEMODE
bcdedit /deletevalue {current} safeboot >nul 2>&1
bcdedit /deletevalue {current} safebootalternateshell >nul 2>&1

bcdedit /enum {current} | findstr /i "safeboot" >nul
if %errorlevel% equ 0 (
    echo [ERROR] Failed to disable Safe Mode. Check Administrator rights.
    pause
    exit /b 1
)
shutdown /r /t 0
exit /b
