#!/bin/bash

# Script de despliegue automático para la aplicación de audio
# Uso: ./deploy.sh [puerto]

PORT=${1:-8080}

echo "🚀 Desplegando aplicación de reconocimiento de audio..."
echo "Puerto: $PORT"

# Verificar que Docker está instalado
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado. Por favor, instálalo primero."
    exit 1
fi

# Verificar que los archivos del modelo existen
if [ ! -f "my_model/model.json" ]; then
    echo "⚠️  Advertencia: No se encontró model.json en my_model/"
    echo "   Por favor, coloca tu modelo de Teachable Machine en la carpeta my_model/"
    read -p "¿Continuar de todos modos? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Detener contenedor existente si existe
echo "🛑 Deteniendo contenedor existente..."
docker stop teachable-machine-audio 2>/dev/null || true
docker rm teachable-machine-audio 2>/dev/null || true

# Construir la imagen
echo "🔨 Construyendo imagen Docker..."
docker build -t teachable-machine-audio .

if [ $? -eq 0 ]; then
    echo "✅ Imagen construida exitosamente"
else
    echo "❌ Error al construir la imagen"
    exit 1
fi

# Ejecutar el contenedor
echo "🚀 Iniciando contenedor..."
docker run -d \
    --name teachable-machine-audio \
    -p $PORT:80 \
    -v "$(pwd)/my_model:/usr/share/nginx/html/my_model:ro" \
    teachable-machine-audio

if [ $? -eq 0 ]; then
    echo "✅ Aplicación desplegada exitosamente"
    echo "🌐 Accede a: http://localhost:$PORT"
    echo ""
    echo "Comandos útiles:"
    echo "  Ver logs: docker logs teachable-machine-audio -f"
    echo "  Detener:  docker stop teachable-machine-audio"
    echo "  Reiniciar: docker restart teachable-machine-audio"
else
    echo "❌ Error al iniciar el contenedor"
    exit 1
fi