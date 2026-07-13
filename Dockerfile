# Usa una imagen oficial de Python ligera
FROM python:3.11-slim

# Instalar dependencias del sistema: Java (para Scala) y SWI-Prolog
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    default-jre \
    swi-prolog \
    && rm -rf /var/lib/apt/lists/*

# Establecer el directorio de trabajo
WORKDIR /app

# Copiar el archivo de dependencias primero para aprovechar la caché de Docker
COPY backend/python/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Copiar todo el backend (Python, Prolog y el JAR de Scala)
COPY backend /app/backend

# Copiar la carpeta database (necesaria para inicializar el esquema si está vacío)
COPY database /app/database

# Moverse al directorio donde está main.py
WORKDIR /app/backend/python

# Exponer el puerto que usará la aplicación (útil para Koyeb/Render)
EXPOSE 8080

# Comando para iniciar el servidor FastAPI
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8080"]
