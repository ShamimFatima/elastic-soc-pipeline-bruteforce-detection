#!/bin/bash
set -e

mkdir -p /var/run/sshd /var/log/audit
touch /var/log/auth.log

echo "Starting rsyslog..."
rsyslogd || true

echo "Starting auditd..."
auditd || true
sleep 2

echo "Loading audit rules..."
auditctl -a always,exit -F arch=b64 -S execve -k exec_track || true
auditctl -w /etc/passwd -p wa -k passwd_change || true
auditctl -w /etc/sudoers.d/ -p wa -k sudoers_change || true
auditctl -w /usr/bin/sudo -p x -k sudo_exec || true

echo "Starting SSH..."
exec /usr/sbin/sshd -D -e
