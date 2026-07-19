@echo off
REM DJ ASCII Cam - lanzador OFFLINE para Windows (servidor local, sin internet).
REM Doble clic para iniciar. Cierra esta ventana para detener el servidor.
cd /d "%~dp0"
set "PORT=8177"
set "URL=http://localhost:%PORT%/dj-ascii-cam.html"

echo ======================================================
echo   DJ ASCII Cam - servidor local (offline)
echo   %URL%
echo   Cierra esta ventana para detener el servidor.
echo ======================================================

REM Abre el navegador tras 2s, en paralelo (PowerShell siempre esta en Windows).
start "" /b powershell -NoProfile -Command "Start-Sleep -Seconds 2; Start-Process '%URL%'"

REM Elige el servidor disponible: Python (py o python) y, si no hay, PowerShell.
where py >nul 2>nul
if %errorlevel%==0 (
  py -3 -m http.server %PORT%
  goto :end
)
where python >nul 2>nul
if %errorlevel%==0 (
  python -m http.server %PORT%
  goto :end
)
echo Python no encontrado. Usando servidor de PowerShell...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1" %PORT%

:end
