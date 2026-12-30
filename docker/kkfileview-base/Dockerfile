FROM ubuntu:24.04

# APT_MIRROR 留空则使用 Ubuntu 官方源（海外 CI 推荐）；国内构建可传 --build-arg APT_MIRROR=mirrors.aliyun.com
ARG APT_MIRROR=mirrors.aliyun.com

# libreoffice-nogui 在 --no-install-recommends 下缺少 swriter/ui/annotation.ui，
# 带批注的 docx 经 UNO 转换会 SIGABRT（tdf#173010: https://bugs.documentfoundation.org/show_bug.cgi?id=173010）
RUN set -eux; \
    if [ -n "${APT_MIRROR}" ]; then \
        sed -i "s@//.*archive.ubuntu.com@//${APT_MIRROR}@g; s@//security.ubuntu.com@//${APT_MIRROR}@g; s@//ports.ubuntu.com@//${APT_MIRROR}@g" /etc/apt/sources.list.d/ubuntu.sources; \
    fi; \
    # ttf-mscorefonts-installer 需预先接受 EULA，否则 noninteractive 下会反复重试下载字体
    echo "ttf-mscorefonts-installer msttcorefonts/accepted-mscorefonts-eula select true" | debconf-set-selections; \
    apt-get update; \
    export DEBIAN_FRONTEND=noninteractive; \
    apt-get install -y --no-install-recommends openjdk-21-jre tzdata locales xfonts-utils fontconfig libreoffice-nogui libreoffice-uiconfig-writer; \
    echo 'Asia/Shanghai' > /etc/timezone; \
    ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime; \
    localedef -i zh_CN -c -f UTF-8 -A /usr/share/locale/locale.alias zh_CN.UTF-8; \
    locale-gen zh_CN.UTF-8; \
    apt-get install -y --no-install-recommends ttf-mscorefonts-installer; \
    apt-get install -y --no-install-recommends ttf-wqy-microhei ttf-wqy-zenhei xfonts-wqy; \
    apt-get autoremove -y; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/*

# 内置一些常用的中文字体，避免普遍性乱码
ADD fonts/* /usr/share/fonts/chinese/

RUN cd /usr/share/fonts/chinese && \
    # 安装字体
    mkfontscale && \
    mkfontdir && \
    fc-cache -fv

ENV LANG=zh_CN.UTF-8 LC_ALL=zh_CN.UTF-8
