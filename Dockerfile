FROM python:3.12-slim

WORKDIR /app

RUN pip install --no-cache-dir uv

COPY pyproject.toml uv.lock README.md ./
COPY src ./src
COPY frontend ./frontend
COPY data ./data

RUN mkdir -p /data && uv sync --frozen --no-dev

ENV PYTHONPATH=/app/src
EXPOSE 8000

CMD ["/app/.venv/bin/uvicorn", "--app-dir", "/app/src", "recon.main:app", "--host", "0.0.0.0", "--port", "8000"]
