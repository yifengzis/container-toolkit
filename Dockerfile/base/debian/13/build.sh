#!/bin/bash
set -e
SCRIPT_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

image_name=ghcr.io/yifengzis/base/debian
image_tag="13"

echo -e "\033[1;32m>>> 开始构建镜像 ${image_name}:${image_tag}\033[0m"

docker system prune --all
docker buildx prune --all

docker buildx build \
    --no-cache --pull \
    --platform linux/amd64,linux/arm64 \
    -t ${image_name}:${image_tag} \
    --push \
    "${SCRIPT_PATH}"

docker buildx imagetools inspect ${image_name}:${image_tag}
