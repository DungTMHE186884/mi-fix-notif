@echo off
setlocal

where adb >nul 2>nul
if errorlevel 1 (
    echo ERROR: adb was not found. Install Android platform-tools and add it to PATH.
    goto fail
)

adb get-state >nul
if errorlevel 1 (
    echo ERROR: connect exactly one phone and accept the USB debugging prompt.
    goto fail
)

echo This resets PowerKeeper, including battery settings you chose per app.
echo Those cannot be restored. Press Ctrl+C to cancel.
pause

adb push "%~dp00.txt" /data/local/tmp/0.txt
if errorlevel 1 goto fail

adb shell sh /data/local/tmp/0.txt
if errorlevel 1 goto fail

pause
exit /b 0

:fail
echo.
echo Did not complete. See the message above.
pause
exit /b 1
