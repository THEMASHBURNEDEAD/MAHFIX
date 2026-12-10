FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    unzip libgl1 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir \
    fastapi uvicorn python-multipart \
    pillow lz4 etcpak texture2ddecoder astc-encoder-py

COPY . /app

RUN if [ -f MASHiOS_VN_DeepConvert_Render_API.zip ]; then \
      unzip -o MASHiOS_VN_DeepConvert_Render_API.zip && \
      rm -f MASHiOS_VN_DeepConvert_Render_API.zip; \
    fi

CMD ["sh", "-c", "uvicorn app:app --host 0.0.0.0 --port ${PORT:-10000}"]
