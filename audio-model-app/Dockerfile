# Usar nginx como servidor web ligero
FROM nginx:alpine

# Copiar archivos de la aplicación
COPY index.html /usr/share/nginx/html/
COPY debug.html /usr/share/nginx/html/
COPY my_model/ /usr/share/nginx/html/my_model/

# Copiar configuración personalizada de nginx
COPY nginx.conf /etc/nginx/nginx.conf

# Exponer puerto 80
EXPOSE 80

# Comando por defecto (nginx ya está configurado para iniciarse)