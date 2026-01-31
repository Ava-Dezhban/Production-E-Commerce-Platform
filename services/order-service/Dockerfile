FROM python:3.11-slim-bookworm AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt

FROM python:3.11-slim-bookworm
WORKDIR /app
RUN groupadd -r appgroup && useradd -r -g appgroup appuser
USER appuser
COPY --from=builder /root/.local /home/appuser/.local
COPY src ./src
COPY healthcheck.sh .
ENV PATH=/home/appuser/.local/bin:$PATH
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s CMD ["/bin/sh", "healthcheck.sh"]
EXPOSE 5000
CMD ["python", "src/app.py"]
