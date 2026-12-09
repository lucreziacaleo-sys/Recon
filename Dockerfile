FROM python:3.12-slim

WORKDIR /app

RUN pip install --no-cache-dir uv

COPY pyproject.toml uv.lock README.md ./
COPY src ./src
COPY frontend ./frontend
COPY data ./data

RUN mkdir -p /data && uv sync --frozen --no-dev

EXPOSE 8000

CMD ["uv", "run", "uvicorn", "recon.api:app", "--host", "0.0.0.0", "--port", "8000"]
