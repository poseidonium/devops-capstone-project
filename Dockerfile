FROM python:3.9-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY service ./service

RUN useradd --uid 1001 --create-home appuser
USER 1001

EXPOSE 8080

CMD ["gunicorn", "--workers=1", "--bind=0.0.0.0:8080", "--log-level=info", "service:app"]
