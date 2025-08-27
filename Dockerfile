FROM python:3.10-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Install Python dependencies
RUN pip install --no-cache-dir --upgrade pip
RUN pip install --no-cache-dir rasa==3.6.21

# Copy requirements if exists
# COPY requirements.txt .
# RUN pip install --no-cache-dir -r requirements.txt

# Create a non-root user
RUN useradd -m -u 1000 rasa
RUN chown -R rasa:rasa /app
USER rasa

# Expose port
EXPOSE 5005

# Default command
CMD ["rasa", "--help"]
