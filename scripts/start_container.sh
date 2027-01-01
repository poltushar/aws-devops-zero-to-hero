#!/bin/bash
set -e

IMAGE="tusharpol/simple-python-app:latest"
CONTAINER="simple-python-app"

docker pull "$IMAGE"

docker stop "$CONTAINER" || true
docker rm "$CONTAINER" || true

docker run -d \
  --name "$CONTAINER" \
  -p 5000:5000 \
  "$IMAGE"

echo "Deployment successful"
