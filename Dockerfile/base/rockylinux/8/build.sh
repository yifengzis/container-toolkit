#!/bin/bash
set -e

image_name=os/rockylinux
image_tag="8"

docker buildx build --no-cache --pull --platform linux/amd64,linux/arm64 -t ${image_name}:${image_tag} --push .

docker buildx imagetools inspect ${image_name}:${image_tag}
