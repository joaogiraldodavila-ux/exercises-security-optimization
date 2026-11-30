#!/bin/sh
set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO="$1"
DOCKER_IMAGE="$2"
REPO_URL="https://github.com/${GITHUB_REPO}.git"
TEMP_DIR="temp_build_dir"

if [ -n "$DOCKER_USER" ] && [ -n "$DOCKER_PWD" ]; then
  echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin
fi

rm -rf "$TEMP_DIR"
git clone "$REPO_URL" "$TEMP_DIR"
docker build -t "$DOCKER_IMAGE" "$TEMP_DIR"
docker push "$DOCKER_IMAGE"
rm -rf "$TEMP_DIR"