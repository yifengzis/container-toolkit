# https://github.com/adoptium/containers/blob/main/21/jdk/ubuntu/jammy/Dockerfile
FROM mirrors.nju.edu.cn/library/debian:12-slim

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
ENV SHELL=/bin/bash TZ=Asia/Shanghai LANG=en_US.UTF-8 LANGUAGE=en_US:en

ENV JAVA_VERSION=21.0.13_9 JAVA_HOME=/usr/java/openjdk
ENV PATH=${JAVA_HOME}/bin:${PATH}

RUN <<EOT
#!/usr/bin/env bash
set -ex

export mirrors_repository=https://mirrors.nju.edu.cn
source /etc/os-release

cat > /root/.bashrc << 'EOF'
# ~/.bashrc: executed by bash(1) for non-login shells.

# You may uncomment the following lines if you want 'ls' to be colorized:
export LS_OPTIONS='--color=auto'
eval "$(dircolors)"
alias ls='ls $LS_OPTIONS'
alias ll='ls $LS_OPTIONS -l'

# Some more alias to avoid making mistakes:
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

[[ -f /etc/profile.d/bash_completion.sh ]] && . /usr/share/bash-completion/bash_completion
EOF

ln -snf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime

cat > /etc/apt/sources.list.d/debian.sources << EOF
Types: deb
URIs: ${mirrors_repository}/debian
Suites: ${VERSION_CODENAME} ${VERSION_CODENAME}-updates
Components: main contrib non-free non-free-firmware
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg

Types: deb
URIs: ${mirrors_repository}/debian-security
Suites: ${VERSION_CODENAME}-security
Components: main contrib non-free non-free-firmware
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
EOF

apt -o Acquire::https::Verify-Peer=false update
apt -o Acquire::https::Verify-Peer=false install -y apt-transport-https ca-certificates

DEBIAN_FRONTEND=noninteractive apt install -y \
    --no-install-recommends --no-install-suggests \
    bash-completion procps fontconfig locales iputils-ping curl wget p11-kit tzdata dumb-init unzip gnupg less gettext-base iproute2 jq binutils

apt clean all && rm -rf /var/lib/apt/lists/* /var/cache/apt/*

cat > /etc/locale.gen << EOF
en_US.UTF-8 UTF-8
zh_CN.UTF-8 UTF-8
EOF
locale-gen

# install JAVA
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

curl -fsSL -o openjdk.tar.gz ${mirrors_repository}/Adoptium/21/jdk/${package_arch}/linux/OpenJDK21U-jdk_${package_arch}_linux_hotspot_${JAVA_VERSION}.tar.gz
mkdir -pv ${JAVA_HOME}
tar -zxf openjdk.tar.gz -C ${JAVA_HOME} --strip-components=1
chown -R root:root ${JAVA_HOME}
/bin/rm -rf openjdk.tar.gz ${JAVA_HOME}/lib/src.zip

# https://github.com/docker-library/openjdk/issues/331#issuecomment-498834472
find "$JAVA_HOME/lib" -name '*.so' -exec dirname '{}' ';' | sort -u > /etc/ld.so.conf.d/docker-openjdk.conf
ldconfig
EOT

