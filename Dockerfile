# Use the official lightweight Python image
FROM python:3.10-slim

# Set working directory inside container
WORKDIR /app

# Install system dependencies required by OpenCV
RUN apt-get update && apt-get install -y \
    libgl1 \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements (optional if you have one)
# COPY requirements.txt .
# RUN pip install --no-cache-dir -r requirements.txt

# Install Flask and OpenCV
RUN pip install --no-cache-dir flask opencv-python-headless

# Copy all project files into the container
COPY . /app

# Expose the Flask port
EXPOSE 5000

# Set environment variables (optional)
ENV PYTHONUNBUFFERED=1

# Run the Flask app
CMD ["python", "app.py"]
