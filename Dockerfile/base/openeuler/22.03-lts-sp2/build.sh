#!/bin/bash
set -e

image_name=openeuler
image_tag="22.03-lts-sp2"

docker buildx build --no-cache --pull --platform linux/amd64,linux/arm64 -t ${image_name}:${image_tag} --push .

docker buildx imagetools inspect ${image_name}:${image_tag}
