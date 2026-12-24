#!/bin/bash
set -e

image_name=os/python
image_tag="3.13.3"

docker buildx build --no-cache --pull --platform linux/amd64,linux/arm64 -t ${image_name}:${image_tag} --push .

docker buildx imagetools inspect ${image_name}:${image_tag}
