# Teachable Machine audio-model-app

**Desarrollador:** Msg. Brayan Andru Montenegro Embus

Una aplicación web para reconocimiento de audio usando modelos de Teachable Machine desplegada con Docker.

## 📋 Requisitos Previos

- Docker instalado
- Docker Compose (opcional, pero recomendado)
- Un modelo de audio entrenado en [Teachable Machine](https://teachablemachine.withgoogle.com/)

## 🚀 Instalación y Despliegue

### Paso 1: Preparar el modelo

1. Entrena tu modelo en Teachable Machine
2. Descarga el modelo (Export Model > TensorFlow.js)
3. Extrae los archivos y colócalos en la carpeta `my_model/`:
   ```
   audio-model-app/
   ├── my_model/
   │   ├── model.json
   │   ├── metadata.json
   │   └── weights.bin (u otros archivos del modelo)
   ├── index.html
   ├── Dockerfile
   ├── docker-compose.yml
   └── nginx.conf
   ```

### Paso 2: Construir y ejecutar con Docker Compose (Recomendado)

```bash
# Clonar o descargar los archivos del proyecto
cd audio-model-app

# Construir y ejecutar la aplicación
docker-compose up --build -d

# Ver logs
docker-compose logs -f

# Detener la aplicación
docker-compose down
```

### Paso 3: Acceder a la aplicación

- Abre tu navegador y ve a: `http://localhost:8080`
- Permite el acceso al micrófono cuando se solicite
- Haz clic en "Start Recognition" para comenzar

## 🐳 Comandos Docker Alternativos

Si prefieres usar Docker directamente:

```bash
# Construir la imagen
docker build -t teachable-machine-audio .

# Ejecutar el contenedor
docker run -d -p 8080:80 --name audio-app teachable-machine-audio

# Ver logs
docker logs audio-app

# Detener y eliminar
docker stop audio-app
docker rm audio-app
```

## 🔧 Configuración

### Variables de Entorno (Opcional)

Puedes modificar el `docker-compose.yml` para añadir variables:

```yaml
environment:
  - MODEL_PATH=/usr/share/nginx/html/my_model/
  - PORT=80
```

### Puertos Personalizados

Para cambiar el puerto, modifica el `docker-compose.yml`:

```yaml
ports:
  - "3000:80"  # Acceso en localhost:3000
```

## 📁 Estructura del Proyecto

```
audio-model-app/
├── index.html          # Página web principal
├── Dockerfile          # Configuración Docker
├── docker-compose.yml  # Orquestación de servicios
├── nginx.conf          # Configuración del servidor
├── README.md           # Esta documentación
└── my_model/           # Carpeta del modelo (debes crearla)
    ├── model.json
    ├── metadata.json
    └── weights.bin
```

## 🛠️ Troubleshooting

### Problema: No se carga el modelo
- **Solución**: Verifica que los archivos `model.json` y `metadata.json` estén en `my_model/`
- Revisa los logs: `docker-compose logs`

### Problema: No funciona el micrófono
- **Solución**: Asegúrate de usar HTTPS en producción
- Para desarrollo local, algunos navegadores permiten HTTP en localhost

### Problema: Puerto ocupado
- **Solución**: Cambia el puerto en `docker-compose.yml`:
  ```yaml
  ports:
    - "8081:80"  # Usar puerto 8081 en lugar de 8080
  ```

## 🔒 Consideraciones de Seguridad

### Para Producción:

1. **HTTPS**: Configura un proxy reverso con SSL
2. **Firewall**: Limita acceso a puertos específicos
3. **Updates**: Mantén las imágenes Docker actualizadas

### Ejemplo con Nginx + SSL:

```yaml
# docker-compose.prod.yml
services:
  nginx-proxy:
    image: nginx:alpine
    ports:
      - "443:443"
      - "80:80"
    volumes:
      - ./ssl:/etc/ssl/certs
      - ./nginx-prod.conf:/etc/nginx/nginx.conf
```

## 📊 Monitoreo

### Ver logs en tiempo real:
```bash
docker-compose logs -f audio-model-app
```

### Estadísticas del contenedor:
```bash
docker stats teachable-machine-audio
```

## 🚀 Despliegue en la Nube

### Google Cloud Run:
```bash
# Construir y subir
docker build -t gcr.io/tu-proyecto/audio-app .
docker push gcr.io/tu-proyecto/audio-app

# Desplegar
gcloud run deploy --image gcr.io/tu-proyecto/audio-app --port 80
```

### AWS ECS / Heroku:
- Sigue las guías específicas de cada plataforma
- Asegúrate de configurar HTTPS para el acceso al micrófono

## 🎯 Características

- ✅ Interfaz web responsive
- ✅ Reconocimiento de audio en tiempo real
- ✅ Visualización de probabilidades
- ✅ Manejo de errores
- ✅ Botones de start/stop
- ✅ Configuración Docker optimizada
- ✅ Servidor nginx ligero

## 📝 Licencia

Este proyecto es de código abierto. Siéntete libre de modificar y distribuir.