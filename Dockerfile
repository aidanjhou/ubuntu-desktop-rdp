# 基础镜像
FROM ubuntu:24.04

# 设置非交互模式
ENV DEBIAN_FRONTEND=noninteractive

# 安装 XFCE 桌面、xrdp 和浏览器
RUN apt-get update && \
    apt-get install -y xfce4 xfce4-terminal xrdp firefox sudo wget curl && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# 创建 admin 用户并设置密码
RUN useradd -m -s /bin/bash admin && \
    echo "admin:admin" | chpasswd && \
    usermod -aG sudo admin

# 配置 xrdp 使用 XFCE
RUN echo "startxfce4" > /home/admin/.xsession && \
    chown admin:admin /home/admin/.xsession

# 允许密码登录
RUN sed -i 's/^\(#auth\).*pam_securetty.so$/#auth       required pam_securetty.so/' /etc/pam.d/xrdp-sesman

# 暴露 RDP 端口
EXPOSE 3389

# 启动 xrdp 服务
CMD ["/usr/sbin/xrdp", "-nodaemon"]
