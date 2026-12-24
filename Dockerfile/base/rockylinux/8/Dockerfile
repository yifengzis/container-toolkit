FROM mirrors.nju.edu.cn/rockylinux/rockylinux:8
LABEL MAINTAINER="yifengzis@qq.com"

RUN <<EOT
#!/usr/bin/env bash
set -ex
export mirrors_repository=https://mirrors.nju.edu.cn

# 设置时区为 Asia/Shanghai
ln -f /usr/share/zoneinfo/Asia/Shanghai /etc/localtime

# 配置镜像软件源
sed -e "s|^mirrorlist=|#mirrorlist=|g" \
    -e "s|^#baseurl=http://dl.rockylinux.org/\$contentdir|baseurl=${mirrors_repository}/rockylinux|g" \
    -i /etc/yum.repos.d/*.repo
dnf clean all && dnf makecache
# 安装基本软件
dnf install -y bash-completion glibc-langpack-zh glibc-langpack-en hostname iputils curl unzip tzdata findutils

# 删除无用语言环境
find /usr/lib/locale/ -maxdepth 1 -mindepth 1 -type d | grep -Ev '/usr/lib/locale/(zh_CN|en_US|C)' | xargs /bin/rm -rf
# 删除无用文件
rm -rf /var/cache/dnf /var/log/*

# 安装 dumb-init, https://github.com/Yelp/dumb-init
dumb_init_version=1.2.5
curl -fsSL -o /usr/local/bin/dumb-init ${mirrors_repository}/github-release/Yelp/dumb-init/v${dumb_init_version}/dumb-init_${dumb_init_version}_$(arch)
chmod +x /usr/local/bin/dumb-init

# 添加 ls ll 别名以及输出色彩
cat >> /root/.bashrc << EOF
alias ls='ls --color=auto'
alias ll='ls -l --color=auto'
EOF

# 删除一些可能导致问题的单元文件 从而使用 systemd
# 设置 CMD ["/usr/sbin/init"] 启动 systemd
cd /lib/systemd/system/sysinit.target.wants/
for i in *
do 
    [ $i == systemd-tmpfiles-setup.service ] || rm -f $i
done

rm -f /lib/systemd/system/multi-user.target.wants/*
rm -f /etc/systemd/system/*.wants/*
rm -f /lib/systemd/system/local-fs.target.wants/*
rm -f /lib/systemd/system/sockets.target.wants/*udev*
rm -f /lib/systemd/system/sockets.target.wants/*initctl*
rm -f /lib/systemd/system/basic.target.wants/*
rm -f /lib/systemd/system/anaconda.target.wants/

EOT

# 设置环境变量
ENV SHELL=/bin/bash TZ=Asia/Shanghai LANG=en_US.UTF-8
