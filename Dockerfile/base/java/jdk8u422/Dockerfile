# https://github.com/adoptium/containers/blob/main/8/jdk/ubuntu/jammy/Dockerfile
FROM os/debian:11
LABEL MAINTAINER="yifengzis@qq.com"

ENV JAVA_HOME=/usr/java/jdk8u422-b05
ENV PATH=${JAVA_HOME}/bin:${PATH}

RUN <<EOT
#!/usr/bin/env bash
set -ex
export mirrors_repository=https://mirrors.nju.edu.cn

case $(arch) in
    x86_64)
        curl -fsSL -o openjdk.tar.gz ${mirrors_repository}/Adoptium/8/jdk/x64/linux/OpenJDK8U-jdk_x64_linux_hotspot_8u422b05.tar.gz
    ;;
    aarch64)
        curl -fsSL -o openjdk.tar.gz ${mirrors_repository}/Adoptium/8/jdk/aarch64/linux/OpenJDK8U-jdk_aarch64_linux_hotspot_8u422b05.tar.gz
    ;;
    *)
        echo -e "暂未适配......."
    ;;
esac

mkdir -pv ${JAVA_HOME}
tar -zxf openjdk.tar.gz -C ${JAVA_HOME} --strip-components=1
chown -R root:root ${JAVA_HOME}
/bin/rm -rf openjdk.tar.gz

# https://github.com/docker-library/openjdk/issues/331#issuecomment-498834472
find "${JAVA_HOME}/lib" -name '*.so' -exec dirname '{}' ';' | sort -u > /etc/ld.so.conf.d/docker-openjdk.conf
ldconfig
EOT
