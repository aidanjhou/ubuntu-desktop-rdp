FROM ubuntu:24.04

# Update and install desktop environment and XRDP
RUN apt update && \
    DEBIAN_FRONTEND=noninteractive apt install -y lubuntu-desktop && \
    apt install -y xrdp && \
    adduser xrdp ssl-cert

# Create a user and add to sudo group
RUN useradd -m admin && \
    echo "admin:admin" | chpasswd && \
    usermod -aG sudo admin

# Expose port 3389
EXPOSE 3389

# Start services

CMD service xrdp start && \
    /bin/bash
