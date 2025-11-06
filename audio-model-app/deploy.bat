@echo off
REM Script de despliegue para Windows
REM Uso: deploy.bat [puerto]

set PORT=%1
if "%PORT%"=="" set PORT=8080

echo 🚀 Desplegando aplicación de reconocimiento de audio...
echo Puerto: %PORT%

REM Verificar que Docker está instalado
docker --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker no está instalado. Por favor, instálalo primero.
    pause
    exit /b 1
)

REM Verificar archivos del modelo
if not exist "my_model\model.json" (
    echo ⚠️  Advertencia: No se encontró model.json en my_model\
    echo    Por favor, coloca tu modelo de Teachable Machine en la carpeta my_model\
    set /p continue="¿Continuar de todos modos? (y/N): "
    if /i not "%continue%"=="y" exit /b 1
)

REM Detener contenedor existente
echo 🛑 Deteniendo contenedor existente...
docker stop teachable-machine-audio 2>nul
docker rm teachable-machine-audio 2>nul

REM Construir imagen
echo 🔨 Construyendo imagen Docker...
docker build -t teachable-machine-audio .
if errorlevel 1 (
    echo ❌ Error al construir la imagen
    pause
    exit /b 1
)

echo ✅ Imagen construida exitosamente

REM Ejecutar contenedor
echo 🚀 Iniciando contenedor...
docker run -d --name teachable-machine-audio -p %PORT%:80 -v "%cd%\my_model:/usr/share/nginx/html/my_model:ro" teachable-machine-audio

if errorlevel 1 (
    echo ❌ Error al iniciar el contenedor
    pause
    exit /b 1
)

echo ✅ Aplicación desplegada exitosamente
echo 🌐 Accede a: http://localhost:%PORT%
echo.
echo Comandos útiles:
echo   Ver logs: docker logs teachable-machine-audio -f
echo   Detener:  docker stop teachable-machine-audio
echo   Reiniciar: docker restart teachable-machine-audio
echo.
pause