FROM python:3.11-slim

WORKDIR /app

# Instalación de dependencias mínimas
RUN pip install --no-cache-dir flask

# Copiar el código fuente de la aplicación
COPY app/main.py /app/main.py

EXPOSE 8080

CMD ["python", "main.py"]
