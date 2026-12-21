# AgendaTurnos

Portal web estático de información y solicitud de horas médicas para una red de centros de atención ambulatoria. Proyecto académico de DevOps (IACC, Tarea Semana 8).

Todos los datos del sitio son ficticios y el formulario no envía información.

## Contenido

```
src/
  index.html          Página principal: especialidades, horarios simulados, formulario y estado del servicio
  styles.css          Estilos
  verificacion.html   Ruta de verificación del servicio (ESTADO: OK)
nginx/default.conf    Configuración de Nginx
Dockerfile            Imagen basada en nginx:1.27-alpine con HEALTHCHECK
compose.yaml          Servicio "web" en el puerto 8080
.env.example          Variables no sensibles de ejemplo
.github/workflows/ci-cd.yml   Pipeline CI/CD (build, test y deploy)
```

## Requisitos

- Docker Desktop iniciado
- Git
- Navegador web

## Ejecución local

```bash
docker compose config
docker compose up -d --build
docker compose ps
```

Abrir en el navegador:

- Página principal: http://localhost:8080
- Verificación: http://localhost:8080/verificacion.html

Desde la terminal (PowerShell):

```powershell
curl.exe -i http://localhost:8080/verificacion.html
```

## Monitoreo básico

```bash
docker logs agendaturnos-web
docker stats --no-stream agendaturnos-web
```

## Detener

```bash
docker compose down
```

## Pipeline CI/CD

El archivo `.github/workflows/ci-cd.yml` tiene tres jobs:

| Job | Cuándo corre | Qué hace |
|---|---|---|
| build | pull request y push a main | Revisa archivos, valida compose.yaml y construye la imagen |
| test | después de build | Levanta la imagen y prueba la página principal, verificacion.html y una ruta inexistente (404) |
| deploy | después de test, solo en push a main | Levanta el servicio con Docker Compose, revisa el estado, consulta verificacion.html, guarda evidencias y elimina los contenedores |

El deploy es una simulación dentro del runner de GitHub Actions. La aplicación no se publica en un servidor externo.

## Seguridad

- No hay credenciales, tokens ni datos personales en el repositorio.
- `.env` está en `.gitignore`; solo se versiona `.env.example`.
- El workflow usa permisos de solo lectura (`contents: read`).
