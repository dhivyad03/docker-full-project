
# Stage 1: Builder
FROM python:3.12-slim AS builder

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# Stage 2: Final image
FROM python:3.12-slim

WORKDIR /app

# Create non-root user
RUN useradd -m appuser

# Copy dependencies and application
COPY --from=builder /install /usr/local
COPY app.py .

EXPOSE 5000

# Switch to non-root user
USER appuser

CMD ["python", "app.py"]
