#!/usr/bin/env bash
set -e

SCRIPT=$(readlink -f "$0")
SCRIPT_PATH=$(dirname "$SCRIPT")
cd "$SCRIPT_PATH"

# Load .env so $CONTAINER_NAME (etc.) are available to the script
set -a
source .env
set +a

# Auto-detect host UID/GID
export USER_ID=$(id -u)
export GROUP_ID=$(id -g)

export TARGET=dev

if ! docker ps -q --filter "name=^${CONTAINER_NAME}$" | grep -q .; then
  echo "Container '${CONTAINER_NAME}' not running, starting it..."
  docker compose up -d --build
fi

docker exec -it "${CONTAINER_NAME}" bash