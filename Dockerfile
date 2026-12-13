# Use official Python image
FROM python:3.12-slim

# Update Debian security packages
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy requirements
COPY app/requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application files
COPY app/ .

# Expose Flask port
EXPOSE 5000

# Start Flask application
CMD ["python", "app.py"]
