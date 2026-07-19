@echo off
REM DJ ASCII Cam - lanzador OFFLINE para Windows (servidor local, sin internet).
REM Doble clic para iniciar. NO abre el navegador: copia la direccion que sale abajo.
cd /d "%~dp0"
set "PORT=8177"
set "URL=http://localhost:%PORT%/dj-ascii-cam.html"

echo.
echo   ============================================================
echo    DJ ASCII Cam - servidor local (offline)
echo   ============================================================
echo.
echo    1) COPIA esta direccion y pegala en Chrome:
echo.
echo         %URL%
echo.
echo    2) En la pagina, clic en "Iniciar camara + mic" y da permiso
echo       de camara y microfono.
echo    3) Arrastra la ventana de Chrome al proyector (segunda pantalla).
echo    4) Tecla F = pantalla completa    Tecla H = ocultar el panel.
echo.
echo    Deja ESTA ventana abierta. Cierrala para detener el servidor.
echo   ============================================================
echo.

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
