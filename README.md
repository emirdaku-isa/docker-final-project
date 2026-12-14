# YouTube Pro Downloader — Docker Final Project

A small **Python app** built with [Streamlit](https://streamlit.io/) and packaged in a **Docker** container.
It lets you convert a YouTube link to **MP3** or **MP4** using `yt-dlp` and `ffmpeg`.

## Project structure
```
python-app-project/
├── Dockerfile
├── .dockerignore
├── .gitignore
├── requirements.txt
├── youtube_downloader.py
├── README.md
└── screenshots/
```

## How to build and run

### Version 1
```bash
docker build -t my-project:v1 .
docker run -d --name project -p 8000:8000 my-project:v1
```
Open **http://localhost:8000** in the browser.

### Version 2
Make a change in `youtube_downloader.py` (for example change the title to `YouTube Pro Downloader v2`), then:
```bash
docker build -t my-project:v2 .
docker stop project && docker rm project
docker run -d --name project -p 8000:8000 my-project:v2
```
Refresh **http://localhost:8000** to see the change.

### Useful commands
```bash
docker ps                 # running containers
docker images my-project  # shows v1 and v2
docker logs project       # app logs
```

## Dockerfile explained

| Line | Explanation |
|------|-------------|
| `FROM python:3.13-slim` | Uses a small official Python image with a fixed version tag. |
| `ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1` | Python does not create `.pyc` files and prints logs immediately. |
| `RUN apt-get update && apt-get install ... ffmpeg && rm -rf /var/lib/apt/lists/*` | Installs `ffmpeg` (needed for MP3/MP4 conversion) and deletes the apt cache to keep the image small. |
| `WORKDIR /app` | Sets `/app` as the working directory inside the container. |
| `COPY requirements.txt .` | Copies only the dependency list first, so Docker can cache the install step. |
| `RUN pip install --no-cache-dir -r requirements.txt` | Installs Streamlit and yt-dlp without keeping the pip cache. |
| `COPY . .` | Copies the app code into the image (files in `.dockerignore` are skipped). |
| `EXPOSE 8000` | Documents that the app listens on port 8000. |
| `CMD [...]` | Starts Streamlit on port 8000 and address `0.0.0.0`, so it is reachable from outside the container. |

## .dockerignore
Keeps unnecessary files (`.git`, `.venv`, `__pycache__`, `screenshots/`, etc.) out of the build context, so builds are faster and the image is smaller.

## Screenshots

### Version 1
**App in the browser (v1)**
![v1 browser](screenshots/browser-v1-gui.png)

**docker ps (v1 running)**
![v1 docker ps](screenshots/browser-v1-cli.png)

### Version 2 — glassy purple theme
**App in the browser (v2)**
![v2 browser](screenshots/v2-gui.png)

**docker ps (v2 running)**
![v2 docker ps](screenshots/v2-cli.png)

### Images
**docker images (v1 and v2)**
![docker images](screenshots/docker-images.png)