FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    DOWNLOAD_DIR=/app/downloads

# Deno is the JS runtime yt-dlp needs to solve YouTube challenges (avoids HTTP 403).
COPY --from=denoland/deno:bin /deno /usr/local/bin/deno

WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ffmpeg \
        fonts-dejavu-core \
        gcc \
        libfreetype6-dev \
        libjpeg62-turbo-dev \
        zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --upgrade pip \
    && pip install -r requirements.txt

COPY bot.py README.md .env.example ./
COPY fonts ./fonts
RUN mkdir -p /app/downloads

CMD ["python", "bot.py"]
