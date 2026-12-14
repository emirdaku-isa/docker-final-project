# Small official Python base image with a fixed version tag
FROM python:3.13-slim



# Install ffmpeg (needed by yt-dlp for MP3/MP4 conversion) and clean the apt cache
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg && rm -rf /var/lib/apt/lists/*

# Set the working directory inside the container
WORKDIR /python-app-project

# Copy only the dependency list first (so this layer is cached between builds)
COPY requirements.txt .

# Install the Python dependencies without keeping the pip cache
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the project files (except those in .dockerignore)
COPY . .

# Document the port the app listens on
EXPOSE 8000

# Start the Streamlit app on port 8000, reachable from outside the container
CMD ["python", "-m", "streamlit", "run", "youtube_downloader.py", "--server.port=8000", "--server.address=0.0.0.0"]