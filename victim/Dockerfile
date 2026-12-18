FROM ubuntu:24.04
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    openssh-server auditd sudo rsyslog && \
    rm -rf /var/lib/apt/lists/*
RUN mkdir -p /var/run/sshd && \
    useradd -m -s /bin/bash analyst && echo 'analyst:Analyst123' | chpasswd && \
    useradd -m -s /bin/bash lowpriv && echo 'lowpriv:LowPriv123' | chpasswd && \
    echo 'analyst ALL=(ALL) ALL' > /etc/sudoers.d/analyst && \
    chmod 440 /etc/sudoers.d/analyst && \
    sed -i 's/^#*LogLevel.*/LogLevel VERBOSE/' /etc/ssh/sshd_config
COPY start.sh /start.sh
RUN chmod +x /start.sh
EXPOSE 22
CMD ["/start.sh"]
