@echo off
setlocal
cd /d "%~dp0"
if not exist pubspec.yaml (
  echo Extract the complete project ZIP first.
  pause
  exit /b 1
)
call flutter pub get
if errorlevel 1 goto failed
call flutter run -d chrome --web-port 8000
exit /b %errorlevel%
:failed
pause
exit /b 1
