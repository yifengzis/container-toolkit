#!/bin/bash
set -e

image_name=base/debian
image_tag="11"

docker buildx prune --all -f

docker buildx build \
    --no-cache --pull \
    --platform linux/amd64,linux/arm64 \
    -t ${image_name}:${image_tag} \
    --push \
    .

docker buildx imagetools inspect ${image_name}:${image_tag}

