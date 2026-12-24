#!/bin/bash
set -e

image_name=base/python
image_tag=$(pwd | awk -F'/' '{print $NF}')

echo -e "\033[1;32m>>> 开始构建镜像 ${image_name}:${image_tag}\033[0m"

docker system prune --all --force
docker buildx prune --all --force

docker buildx build \
    --no-cache --pull \
    --platform linux/amd64,linux/arm64 \
    -t ${image_name}:${image_tag} \
    --push \
    .

docker buildx imagetools inspect ${image_name}:${image_tag}

