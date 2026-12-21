# Imagen base liviana de Nginx (versión fijada para que el build sea reproducible)
FROM nginx:1.27-alpine

# Configuración del sitio
COPY nginx/default.conf /etc/nginx/conf.d/default.conf

# Contenido estático del portal
COPY src/ /usr/share/nginx/html/

EXPOSE 80

# El contenedor se considera sano si la ruta de verificación responde
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/verificacion.html || exit 1
