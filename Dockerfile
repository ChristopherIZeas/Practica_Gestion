FROM python:3.10-slim

# Instalar dependencias del sistema necesarias para pymssql (FreeTDS)
RUN apt-get update && apt-get install -y \
    build-essential \
    freetds-dev \
    freetds-bin \
    && rm -rf /var/lib/apt/lists/*

# Establecer directorio de trabajo base
WORKDIR /app

# Copiar requirements.txt e instalar dependencias
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el resto del código del proyecto
COPY . .

# Cambiar al directorio de la aplicación Flask para que las importaciones relativas funcionen
WORKDIR /app/my-app

# Exponer el puerto de la aplicación (configurado en run.py)
EXPOSE 5600

# Comando para ejecutar la aplicación
CMD ["python", "run.py"]
