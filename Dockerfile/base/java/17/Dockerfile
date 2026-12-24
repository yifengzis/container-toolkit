# https://github.com/adoptium/containers/blob/main/8/jdk/ubuntu/jammy/Dockerfile
# FROM os/openeuler:22.03-lts-sp3
FROM os/debian:11
LABEL MAINTAINER="yifengzis@qq.com"

ENV JAVA_VERSION=17.0.12_7 JAVA_HOME=/usr/java/openjdk17

RUN <<EOT
#!/usr/bin/env bash
set -ex
export mirrors_repository=https://mirrors.nju.edu.cn

case $(arch) in
    x86_64)
        curl -fsSL -o openjdk.tar.gz ${mirrors_repository}/Adoptium/17/jdk/x64/linux/OpenJDK17U-jdk_x64_linux_hotspot_${JAVA_VERSION}.tar.gz
    ;;
    aarch64)
        curl -fsSL -o openjdk.tar.gz ${mirrors_repository}/Adoptium/17/jdk/aarch64/linux/OpenJDK17U-jdk_aarch64_linux_hotspot_${JAVA_VERSION}.tar.gz
    ;;
    *)
        echo -e "暂未适配......."
    ;;
esac

mkdir -pv ${JAVA_HOME}
tar -zxf openjdk.tar.gz -C ${JAVA_HOME} --strip-components=1
chown -R root:root ${JAVA_HOME}
/bin/rm -rf openjdk.tar.gz
EOT

ENV CLASSPATH=${JAVA_HOME}/lib PATH=${JAVA_HOME}/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
