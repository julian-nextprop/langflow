FROM python:3.11-slim

# Crear directorio de trabajo
WORKDIR /app

# Instalar dependencias del sistema
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# Instalar Langflow
RUN pip install --no-cache-dir langflow

# Exponer el puerto (Railway usará $PORT)
EXPOSE 7860

# Comando de inicio
CMD ["sh", "-c", "langflow run --host 0.0.0.0 --port $PORT"]
