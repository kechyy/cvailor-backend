FROM python:3.11-slim

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy project metadata first
COPY pyproject.toml ./

# Upgrade pip
RUN pip install --no-cache-dir --upgrade pip

# Copy application code
COPY . .

# Install Python dependencies / project
RUN pip install --no-cache-dir -e .

# Create non-root user
RUN addgroup --system app && adduser --system --group app && \
    chown -R app:app /app

USER app

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]