#!/bin/bash
set -e

# Pull Docker image from Docker Hub
docker pull tusharpol/simple-python-app:latest

# Remove existing container if present
docker stop simple-python-app || true
docker rm simple-python-app || true

# Start new container
docker run -d \
  --name simple-python-app \
  -p 5000:5000 \
  tusharpol/simple-python-app:latest

echo "Application deployed successfully!"
