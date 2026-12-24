FROM mirrors.nju.edu.cn/openeuler/openeuler:22.03-lts-sp4
LABEL MAINTAINER="yifengzis@qq.com"

# 设置环境变量
ENV SHELL=/bin/bash TZ=Asia/Shanghai LANG=en_US.UTF-8

RUN <<EOT
#!/usr/bin/env bash
set -ex
export mirrors_repository=https://mirrors.nju.edu.cn

# 设置时区为 Asia/Shanghai
ln -f /usr/share/zoneinfo/Asia/Shanghai /etc/localtime

# 配置镜像软件源
sed -e "s|^metalink=|#metalink=|g" \
    -e "s|http://repo.openeuler.org|${mirrors_repository}/openeuler|g" \
    -i /etc/yum.repos.d/openEuler.repo
dnf clean all && dnf makecache

# 更新系统, 修复漏洞
# dnf update -y

# 安装基本软件
dnf install -y \
    bash-completion glibc-all-langpacks iproute \
    tar gzip unzip \
    hostname iputils curl wget tzdata findutils ca-certificates p11-kit fontconfig less

# 删除无用语言环境
find /usr/lib/locale/ -maxdepth 1 -mindepth 1 -type d | grep -Ev '/usr/lib/locale/(zh_CN|en_US|C)' | xargs /bin/rm -rf
# 删除无用文件
dnf clean all
rm -rf /var/cache/dnf /etc/profile.d/system-info.sh

# 安装 dumb-init, https://github.com/Yelp/dumb-init
curl -fsSL -o /usr/local/bin/dumb-init ${mirrors_repository}/download/github-release/Yelp/dumb-init/dumb-init_1.2.5_$(arch)
chmod +x /usr/local/bin/dumb-init
EOT

