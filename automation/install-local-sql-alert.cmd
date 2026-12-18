@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-local-sql-alert.ps1"
if errorlevel 1 (
  echo.
  echo No se pudo instalar la tarea. Anota el mensaje anterior y compartelo para revisarlo.
)
echo.
pause
