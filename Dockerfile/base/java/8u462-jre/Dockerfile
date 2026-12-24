# https://github.com/adoptium/containers/blob/main/8/jre/ubuntu/jammy/Dockerfile
FROM base/debian:11

ENV JAVA_VERSION=8u462b08 JAVA_HOME=/usr/java/openjre-8u462
ENV PATH=${JAVA_HOME}/bin:${PATH}

RUN <<EOT
#!/usr/bin/env bash
set -ex
export mirrors_repository=https://mirrors.nju.edu.cn

case $(arch) in
    x86_64)
        package_arch=x64
    ;;
    aarch64)
        package_arch=aarch64
    ;;
    *)
        echo -e "暂未适配......."
    ;;
esac

curl -fsSL -o openjre.tar.gz ${mirrors_repository}/Adoptium/8/jre/${package_arch}/linux/OpenJDK8U-jre_${package_arch}_linux_hotspot_${JAVA_VERSION}.tar.gz
mkdir -pv ${JAVA_HOME}
tar -zxf openjre.tar.gz -C ${JAVA_HOME} --strip-components=1
chown -R root:root ${JAVA_HOME}
/bin/rm -rf openjre.tar.gz ${JAVA_HOME}/src.zip

# https://github.com/docker-library/openjdk/issues/331#issuecomment-498834472
find "$JAVA_HOME/lib" -name '*.so' -exec dirname '{}' ';' | sort -u > /etc/ld.so.conf.d/docker-openjdk.conf
ldconfig
EOT

