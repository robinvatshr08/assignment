FROM python:3.11-alpine

WORKDIR /app

COPY sensor_service_optimized.py .

RUN pip install flask prometheus_client

EXPOSE 8000

CMD ["python","sensor_service_optimized.py"]