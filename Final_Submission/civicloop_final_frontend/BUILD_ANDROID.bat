@echo off
setlocal
cd /d "%~dp0"
if not exist pubspec.yaml (
  echo Project root not found. Extract the complete ZIP first.
  pause
  exit /b 1
)
where flutter >nul 2>&1
if errorlevel 1 (
  echo Flutter is not installed or is missing from PATH.
  echo See ANDROID_SETUP.md.
  pause
  exit /b 1
)
call flutter pub get
if errorlevel 1 goto failed
call flutter build apk --release
if errorlevel 1 goto failed
echo.
echo APK is ready: build\app\outputs\flutter-apk\app-release.apk
pause
exit /b 0
:failed
echo.
echo Build failed. Run flutter doctor and review ANDROID_SETUP.md.
pause
exit /b 1
