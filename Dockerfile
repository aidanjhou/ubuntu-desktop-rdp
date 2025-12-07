FROM ubuntu:24.04

# Install desktop environment and xrdp
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    xfce4 xfce4-terminal xrdp sudo wget curl && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Set root password
RUN echo "root:root" | chpasswd

# Set password to expired, force password change on first login
RUN chage -d 0 root

# Configure xrdp to use XFCE
RUN echo "startxfce4" > /root/.xsession

# Allow root login in xrdp
RUN sed -i 's/^\(#auth\).*pam_securetty.so$/#auth       required pam_securetty.so/' /etc/pam.d/xrdp-sesman

# Expose RDP port
EXPOSE 3389

# Start xrdp
CMD ["/usr/sbin/xrdp-sesman", "-nodaemon"]
