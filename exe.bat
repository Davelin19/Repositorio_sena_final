@echo off
REM ------------------------------------------------------------
REM  Lanzador para la aplicaci?n Flask (Windows)
REM  Ubicaci?n: ra?z del proyecto
REM  Uso:
REM    - Doble clic en exe.bat
REM    - Opcional: establece PORT antes de ejecutar (por defecto 5000)
REM      set PORT=8000 && exe.bat
REM ------------------------------------------------------------

setlocal EnableExtensions

REM Ir al directorio donde est? este .bat
pushd "%~dp0"

REM Activar entorno virtual si existe
if exist ".venv\Scripts\activate.bat" (
  call ".venv\Scripts\activate.bat"
) else (
  echo [INFO] No se encontro entorno virtual .venv. Se utilizara Python del sistema.
)

REM Instalar dependencias si hay requirements.txt
if exist "requirements.txt" (
  echo [INFO] Instalando dependencias desde requirements.txt...
  pip install -r requirements.txt
) else (
  echo [INFO] No se encontro requirements.txt, se omitira la instalacion de dependencias.
)

REM Puerto por defecto si no esta definido
if "%PORT%"=="" set PORT=5000

REM Variables recomendadas de Flask para desarrollo
set FLASK_ENV=development
set FLASK_DEBUG=1

REM Elegir servidor: usar waitress si est? disponible, si no, fallback a python app.py
where waitress-serve >nul 2>&1
if %ERRORLEVEL%==0 (
  echo [INFO] Iniciando con waitress en el puerto %PORT%...
  start "Repositorio CBC - waitress" cmd /c waitress-serve --host 0.0.0.0 --port %PORT% app:app
) else (
  echo [INFO] waitress no encontrado. Iniciando con python app.py...
  start "Repositorio CBC - flask" cmd /c python app.py
)

REM Abrir el navegador automaticamente
timeout /t 3 /nobreak >nul
start "" http://localhost:%PORT%/

popd
endlocal

pause
