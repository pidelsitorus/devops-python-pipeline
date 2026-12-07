
# Use official Python image
FROM python:3.14-slim

# Set working directory
WORKDIR /app

# Prevent Python from creating pycache
ENV PYTHONDONTWRITEBYTECODE=1

# Enable Python logs
ENV PYTHONUNBUFFERED=1

# Install dependencies
COPY app/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY app/ .

# Configure application port
EXPOSE 5000

# Run application using Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
