# https://github.com/adoptium/containers/blob/main/8/jdk/ubuntu/jammy/Dockerfile
FROM os/openeuler:22.03-lts-sp3
LABEL MAINTAINER="yifengzis@qq.com"

ENV JAVA_VERSION=8u144 JAVA_HOME=/usr/java/jdk8

RUN <<EOT
#!/usr/bin/env bash
set -ex
export mirrors_repository=https://mirrors.nju.edu.cn

case $(arch) in
    x86_64)
        curl -fsSL -o jdk.tar.gz https://mirrors.nju.edu.cn/oracle/java/8/jdk-${JAVA_VERSION}-linux-x64.tar.gz
    ;;
    aarch64)
        echo -e "暂未适配......."
        # curl -fsSL -o openjdk.tar.gz ${mirrors_repository}/Adoptium/8/jdk/aarch64/linux/OpenJDK8U-jdk_aarch64_linux_hotspot_${JAVA_VERSION}.tar.gz
    ;;
    *)
        echo -e "暂未适配......."
    ;;
esac

mkdir -pv ${JAVA_HOME}
tar -zxf jdk.tar.gz -C ${JAVA_HOME} --strip-components=1
chown -R root:root ${JAVA_HOME}
/bin/rm -rf jdk.tar.gz
EOT

ENV JRE_HOME=${JAVA_HOME}/jre CLASSPATH=${JAVA_HOME}/lib:${JRE_HOME}/lib PATH=${JAVA_HOME}/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
