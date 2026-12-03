# Imagen base: Debian reducido con Python 3.14
FROM python:3.14-slim

# Carpeta de trabajo dentro de la imagen
WORKDIR /app

# Primero las dependencias, que cambian poco
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Después el código de la aplicación (app.py…), que cambia a menudo
COPY . .

# Usuario sin privilegios para ejecutar la aplicación
RUN useradd --create-home --uid 10001 appuser
USER 10001

# Puerto en el que escucha la aplicación y comando de arranque
EXPOSE 8000
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "app:app"]

#Commit del que sale la imagen (se pasa al construir)
ARG GIT_SHA=desconocido
LABEL org.opencontainers.image.revision=$GIT_SHA