# TruthGuard API Dockerfile
# A fact-checking API for social media content

FROM python:3.13-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    FLASK_APP=truthgaurd/main.py \
    FLASK_ENV=production \
    PORT=5000

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    python3-dev \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user and switch to it
RUN useradd -m -u 1000 truthguard
WORKDIR /app

# Copy requirements first for better caching
COPY --chown=truthguard truthgaurd/requirements.txt requirements.txt
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy the application code
COPY --chown=truthguard truthgaurd/ /app/truthgaurd/

# Switch to non-root user
USER truthguard

# Expose the port the app runs on
EXPOSE 5000

# Start the Flask application
CMD ["python", "-m", "flask", "run", "--host=0.0.0.0"]
