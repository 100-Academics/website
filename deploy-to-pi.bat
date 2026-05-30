@echo off
REM ==============================================================
REM deploy-to-pi.bat  --  Copy website files to Raspberry Pi
REM
REM USAGE:
REM   1. Edit the PI_USER and PI_HOST variables below.
REM   2. Double-click this file, or run it from Command Prompt:
REM        deploy-to-pi.bat
REM
REM PREREQUISITES:
REM   - Windows 10/11 has built-in `ssh` and `scp`.
REM   - If your Pi uses a PASSWORD (not SSH keys), scp will
REM     prompt you for it each time. That's normal.
REM   - For KEY-BASED auth (no password prompts), see the
REM     "SSH Key Setup" section below.
REM
REM PI SETUP:
REM   SSH into your Pi first and make sure the target folder
REM   exists and is writable:
REM     ssh pi@raspberrypi
REM     sudo mkdir -p /var/www/html
REM     sudo chown pi:pi /var/www/html
REM ==============================================================

REM ----- CONFIGURE THESE TWO LINES -----
set "PI_USER=qwen-agent"
set "PI_HOST=192.168.1.198"
REM --------------------------------------

set "REMOTE_DIR=/var/www/html"
set "LOCAL_DIR=%~dp0website"

echo.
echo  Deploying from %LOCAL_DIR%
echo           to %PI_USER%@%PI_HOST%:%REMOTE_DIR%
echo.
echo  You may be prompted for your Pi password below.
echo.

scp -r "%LOCAL_DIR%\*" "%PI_USER%@%PI_HOST%:%REMOTE_DIR%/"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo  Done! Visit http://%PI_HOST% in your browser.
) else (
    echo.
    echo  ERROR: scp failed. Make sure --
    echo    1. The Pi is reachable  (try: ping %PI_HOST%)
    echo    2. Your username is correct
    echo    3. /var/www/html exists and is writable on the Pi
)

echo.
pause

REM ==============================================================
REM SSH KEY SETUP  (optional -- avoids password prompts)
REM ==============================================================
REM
REM 1. Generate a key on Windows (if you don't have one):
REM      ssh-keygen -t ed25519
REM
REM 2. Copy it to the Pi:
REM      ssh-copy-id pi@raspberrypi
REM    OR (if ssh-copy-id isn't available on your Windows):
REM      type %USERPROFILE%\.ssh\id_ed25519.pub | ssh pi@raspberrypi "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"
REM
REM 3. Test it:
REM      ssh pi@raspberrypi
REM    If it logs in without asking for a password, you're set.
REM
REM After this, deploy-to-pi.bat will run without any password
REM prompt.
REM ==============================================================
