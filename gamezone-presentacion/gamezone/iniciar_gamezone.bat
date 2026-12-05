@echo off
title GameZone - Servidor Flask
cd /d "%~dp0"

echo ==================================================
echo      Iniciando GameZone - Plataforma de Ventas
echo ==================================================
echo.

set "PY_CMD="
where py >nul 2>nul && set "PY_CMD=py"
if not defined PY_CMD (
    where python >nul 2>nul && set "PY_CMD=python"
)
if not defined PY_CMD (
    echo [ERROR] Python no esta instalado o no esta en el PATH.
    echo Descargalo en https://www.python.org/downloads/
    pause
    exit /b 1
)

echo Verificando dependencias...
%PY_CMD% -m pip install -q -r requirements.txt

echo.
echo Abriendo navegador en http://127.0.0.1:5000 ...
start "" /min cmd /c "timeout /t 2 /nobreak >nul & start http://127.0.0.1:5000"

echo Servidor activo. Presiona CTRL+C para detenerlo.
echo.
%PY_CMD% app.py
pause