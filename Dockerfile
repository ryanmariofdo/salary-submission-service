FROM python:3.12-slim

# Set up working directory
WORKDIR /app

# Install OS-level dependencies for psycopg2; critical for database connection
RUN apt-get update && apt-get install -y --no-install-recommends gcc libpq-dev && rm -rf /var/lib/apt/lists/*

# Copy requirements separately for cache efficiency
COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Copy only source (excluding .env and venv, which are in .gitignore)
COPY app app

# Expose the port FastAPI runs on
EXPOSE 8000

# Default startup command; change if your app entry point moves!
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]