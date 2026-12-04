@echo off
rem inicia el servidor, luego abrir localhost en el puerto 8080
cd /d "%~dp0"
where swipl >nul 2>nul
if %errorlevel%==0 (
  swipl prolog\servidor.pl
) else (
  "C:\Program Files\swipl\bin\swipl.exe" prolog\servidor.pl
)
