# ---------------------------------------------------------
# VulnTracker FastAPI - Production Dockerfile
# ---------------------------------------------------------

# Minimal pinned Python image
FROM python:3.11.9-slim-bookworm

# Python runtime settings
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Create a non-root user
RUN groupadd -r appgroup && \
    useradd -r -g appgroup appuser

# Set working directory
WORKDIR /app

# Copy dependency file first (Docker cache optimization)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy FastAPI application
COPY app/ .

# Change ownership
RUN chown -R appuser:appgroup /app

# Run as non-root
USER appuser

# Expose application port
EXPOSE 8000

# Health Check
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8000/health')" || exit 1

# Start application
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]