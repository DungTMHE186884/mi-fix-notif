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

rem Run when notifications seem late, and after changing any app's battery
rem setting: HyperOS then drops Google Play Services from the list of apps
rem it does not freeze.
adb push "%~dp0gms.txt" /data/local/tmp/gms.txt
if errorlevel 1 goto fail
adb push "%~dp0check.txt" /data/local/tmp/check.txt
if errorlevel 1 goto fail

adb shell sh /data/local/tmp/gms.txt add
if errorlevel 1 goto fail
echo.
adb shell sh /data/local/tmp/check.txt

pause
exit /b 0

:fail
echo.
echo Did not complete. See the message above.
pause
exit /b 1
