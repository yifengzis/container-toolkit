#!/bin/bash
set -e

image_name=base/python
image_tag="2.7.18"

docker system prune --all -f
docker buildx prune --all -f

docker buildx build \
    --no-cache --pull \
    --platform linux/amd64,linux/arm64 \
    -t ${image_name}:${image_tag} \
    --push \
    .

docker buildx imagetools inspect ${image_name}:${image_tag}

