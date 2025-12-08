FROM ubuntu:24.04

# 避免交互提示
ENV DEBIAN_FRONTEND=noninteractive

# 安装 Lubuntu 桌面、XRDP、DBus、sudo、wget
RUN apt update && \
    apt install -y lubuntu-desktop xrdp dbus-x11 sudo wget curl unzip && \
    adduser xrdp ssl-cert

# 创建用户 admin
RUN useradd -m admin && \
    echo "admin:admin" | chpasswd && \
    usermod -aG sudo admin

# 修复 XRDP session
RUN echo lxqt-session > /home/admin/.xsession && \
    chown admin:admin /home/admin/.xsession && \
    echo "export XDG_CURRENT_DESKTOP=lxqt" >> /home/admin/.xsession && \
    echo "export DESKTOP_SESSION=lxqt" >> /home/admin/.xsession && \
    echo "export XDG_SESSION_DESKTOP=lxqt" >> /home/admin/.xsession

# 安装 Firefox DEB（避免 Snap）
RUN wget -O /tmp/firefox.tar.bz2 "https://download.mozilla.org/?product=firefox-latest&os=linux64&lang=en-US" && \
    tar -xjf /tmp/firefox.tar.bz2 -C /opt/ && \
    ln -s /opt/firefox/firefox /usr/local/bin/firefox

# 暴露 RDP 端口
EXPOSE 3389

# 启动 DBus + XRDP + sesman，保持容器运行
CMD /usr/bin/dbus-launch --exit-with-session /usr/sbin/xrdp-sesman & \
    /usr/sbin/xrdp -nodaemon & \
    tail -f /dev/null
