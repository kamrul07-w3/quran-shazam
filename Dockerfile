FROM python:3.11-slim

WORKDIR /app

# Install dependencies including transformers and torch
RUN pip install fastapi uvicorn numpy onnxruntime httpx python-multipart transformers torch --no-cache-dir

# Copy app files
COPY . .

EXPOSE 7860

CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "7860"]
