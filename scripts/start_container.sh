#!/bin/bash
set -e

IMAGE_NAME="tusharpol/simple-python-app:latest:latest"

# Pull the Docker image from Docker Hub
docker pull $IMAGE_NAME

# Run the Docker image as a container
docker run -d -p 5000:5000 $IMAGE_NAME
