FROM python:3.10-slim

# Keep python output unbuffered and avoid writing .pyc files
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /server

# Install system packages needed to build some Python packages (e.g. psycopg2)
RUN apt-get update \
	&& apt-get install -y --no-install-recommends \
	   build-essential \
	   gcc \
	   libpq-dev \
	   python3-dev \
	&& rm -rf /var/lib/apt/lists/*

# Upgrade pip
RUN pip install --upgrade pip

# Install psycopg2
RUN pip install psycopg2==2.9.9

# Copy only requirements first to leverage Docker layer caching
COPY app/requirements.txt /server/requirements.txt

# Install Python dependencies
# RUN pip install --no-cache-dir -r /server/requirements.txt
RUN python -m pip install --no-cache-dir -r /server/requirements.txt

# Copy application source
COPY app /server

EXPOSE 8000
