FROM python:3.12-slim
WORKDIR /app
COPY app/main.py ./main.py
USER 10001:10001
EXPOSE 8080
ENTRYPOINT ["python", "main.py"]
CMD ["8080"]
