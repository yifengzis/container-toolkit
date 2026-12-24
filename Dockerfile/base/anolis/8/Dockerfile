FROM mirrors.nju.edu.cn/openanolis/anolisos:8
LABEL MAINTAINER="yifengzis@qq.com"

RUN <<EOT
#!/usr/bin/env bash
set -ex
export mirrors_repository=https://mirrors.nju.edu.cn

# 设置时区为 Asia/Shanghai
ln -f /usr/share/zoneinfo/Asia/Shanghai /etc/localtime

# 配置镜像软件源
sed -e "s|http://mirrors.openanolis.cn|${mirrors_repository}|g" \
    -i /etc/yum.repos.d/*.repo
dnf clean all && dnf makecache
# 更新系统, 修复漏洞
dnf update -y
# 安装基本软件
dnf install -y bash-completion glibc-langpack-zh glibc-langpack-en hostname iputils curl unzip tzdata findutils

# 删除无用语言环境
find /usr/lib/locale/ -maxdepth 1 -mindepth 1 -type d | grep -Ev '/usr/lib/locale/(zh_CN|en_US|C)' | xargs /bin/rm -rf
# 删除无用文件
rm -rf /var/cache/dnf /var/log/*

# 安装 dumb-init, https://github.com/Yelp/dumb-init
curl -fsSL -o /usr/local/bin/dumb-init ${mirrors_repository}/download/github-release/Yelp/dumb-init/dumb-init_1.2.5_$(arch)
chmod +x /usr/local/bin/dumb-init

# 添加 ls ll 别名以及输出色彩
cat >> /root/.bashrc << EOF
alias ls='ls --color=auto'
alias ll='ls -l --color=auto'
EOF
EOT

# 设置环境变量
ENV SHELL=/bin/bash TZ=Asia/Shanghai LANG=en_US.UTF-8
