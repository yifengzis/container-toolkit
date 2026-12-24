FROM mirrors.nju.edu.cn/library/centos:7

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
ENV SHELL=/bin/bash TZ=Asia/Shanghai LANG=en_US.UTF-8 LANGUAGE=en_US:en

RUN <<EOT
#!/usr/bin/env bash
set -ex
export mirrors_repository=https://mirrors.nju.edu.cn

# 设置时区为 Asia/Shanghai
ln -snf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime

# 配置镜像软件源
case $(uname -m) in
    x86_64)
        sed -e 's|^mirrorlist=|#mirrorlist=|g' \
            -e 's|^#baseurl=http://mirror.centos.org/centos|baseurl=https://mirrors.nju.edu.cn/centos|g' \
            -i /etc/yum.repos.d/CentOS-*.repo
    ;;
    aarch64)
        sed -e 's|^mirrorlist=|#mirrorlist=|g' \
            -e 's|^#baseurl=http://mirror.centos.org/altarch/|baseurl=https://mirrors.nju.edu.cn/centos-altarch/|g' \
            -e 's|^#baseurl=http://mirror.centos.org/$contentdir/|baseurl=https://mirrors.nju.edu.cn/centos-altarch/|g' \
            -i /etc/yum.repos.d/CentOS-*.repo
    ;;
    *)
        echo -e "暂未适配......."
    ;;
esac

cat > /etc/yum.repos.d/epel.repo << EOF
[epel]
name=Extra Packages for Enterprise Linux 7 - \$basearch
baseurl=${mirrors_repository}/epel/7/\$basearch
enabled=1
gpgcheck=1
gpgkey=${mirrors_repository}/epel/RPM-GPG-KEY-EPEL-7
EOF

yum clean all && yum makecache
# 更新系统, 修复漏洞
# yum --exclude=kernel* update -y
# 安装基本软件
yum install -y bash-completion bash-completion-extras deltarpm hostname iputils curl unzip tzdata findutils less

# 删除无用文件
rm -rf /var/cache/yum

# 安装 dumb-init, https://github.com/Yelp/dumb-init
curl -fsSL -o /usr/local/bin/dumb-init ${mirrors_repository}/github-release/Yelp/dumb-init/v1.2.5/dumb-init_1.2.5_$(uname -m)
chmod +x /usr/local/bin/dumb-init
EOT

