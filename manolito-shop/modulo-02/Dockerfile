FROM python:3.12-slim
WORKDIR /app
COPY tienda.py .
ENV ESCUCHA=0.0.0.0 BASE=/tmp/ensayo.db
RUN mkdir /datos && chown 10001 /datos
USER 10001
EXPOSE 8000
CMD ["python","tienda.py"]
