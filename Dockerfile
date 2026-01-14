# ---------- Base Image ----------
FROM python:3.12-slim

# Prevent Python from writing .pyc files
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set working directory
WORKDIR /app

# Install pipenv
RUN pip install --no-cache-dir pipenv

# Copy dependency files
COPY Pipfile Pipfile.lock ./

# Install dependencies (production-safe)
RUN pipenv install --deploy --system --ignore-pipfile

# Copy application code
COPY . .

# Expose Flask port
EXPOSE 3000

# Run Flask app
CMD ["python", "app.py"]
