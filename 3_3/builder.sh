#!/bin/bash

set -e

# Check arguments
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <github-repo-url> <docker-hub-repo>"
    exit 1
fi

# Check environment variables
#if [ -z "$DOCKER_USERNAME" ] || [ -z "$DOCKER_PASSWORD" ]; then
#    echo "Error: DOCKER_USERNAME and DOCKER_PASSWORD must be set."
#    exit 1
#fi

# Read arguments
GITHUB_REPO="https://github.com/$1"
DOCKER_REPO="$2"

# Extract repository directory name
REPO_DIR=$(basename "$GITHUB_REPO" .git)

# Login to Docker Hub
echo "$DOCKER_PASSWORD" | docker login \
    --username "$DOCKER_USERNAME" \
    --password-stdin

# Clone GitHub repository
git clone "$GITHUB_REPO"

# Enter repository directory
cd "$REPO_DIR"

# Build Docker image
docker build -t "$DOCKER_REPO:latest" .

# Push image to Docker Hub
docker push "$DOCKER_REPO:latest"

echo "Image successfully published to Docker Hub!"
