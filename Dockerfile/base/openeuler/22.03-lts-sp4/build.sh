#!/bin/bash
set -e

image_name=os/openeuler
image_tag="22.03-lts-sp4"

docker buildx build \
    --no-cache --pull \
    --platform linux/amd64,linux/arm64 \
    -t ${image_name}:${image_tag} \
    --push \
    .

docker buildx imagetools inspect ${image_name}:${image_tag}
