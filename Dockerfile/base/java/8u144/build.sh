#!/bin/bash
set -e

image_name=os/java
image_tag="8u144-openeuler22.03"

echo -e "\033[1;32m>>> 开始构建镜像 ${image_name}:${image_tag}\033[0m"
docker build --no-cache --pull -t ${image_name}:${image_tag} .
# docker buildx build \
#     --no-cache --pull \
#     --build-arg FROM_IMAGE=${image_repository}/${i} \
#     --build-arg JAVA_VERSION=${JAVA_VERSION} \
#     --platform linux/amd64 \
#     -t ${image_name}:${image_tag} \
#     --push \
#     .
# 
# docker buildx imagetools inspect ${image_name}:${image_tag}
