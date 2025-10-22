# Imagen base ligera con Python
FROM python:3.10-slim

# Evitar prompts interactivos
ENV DEBIAN_FRONTEND=noninteractive

# Crear directorio de trabajo
WORKDIR /app

# Copiar requirements primero para aprovechar cache
COPY requirements.txt .

# Instalar dependencias del sistema y de Python
RUN apt update && apt install -y libgl1 libglib2.0-0 && \
    pip install --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -r requirements.txt && \
    rm -rf /var/lib/apt/lists/*

# Copiar el resto del código
COPY . .

# Exponer el puerto
EXPOSE 8001

# Comando por defecto
CMD ["uvicorn", "deepface_service:app", "--host", "0.0.0.0", "--port", "8001"]
