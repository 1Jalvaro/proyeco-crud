FROM python:3.12-slim

# Evita escribir .pyc y habilita logging inmediato
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . /app

EXPOSE 8000

# Gunicorn servirá Django
CMD ["gunicorn", "app.wsgi:application", "--bind", "0.0.0.0:8000"]
