# Stage 1: Build dependencies
FROM python:3.11-slim-bookworm AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt

# Stage 2: Final Image
FROM python:3.11-slim-bookworm
WORKDIR /app

# Non-root user
RUN groupadd -r appgroup && useradd -r -g appgroup appuser
USER appuser

# Copy files from builder
COPY --from=builder /root/.local /home/appuser/.local
COPY src ./src
COPY healthcheck.sh .

ENV PATH=/home/appuser/.local/bin:$PATH

# Use the provided healthcheck script
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s \
  CMD ["/bin/sh", "healthcheck.sh"]

EXPOSE 5000
CMD ["python", "src/app.py"]
