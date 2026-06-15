#!/bin/bash
set -e

echo "======================================"
echo " Jenkins Fresh Install – Ubuntu 24.04"
echo " (Remove old + latest Java + latest Jenkins)"
echo "======================================"

# Root check
[ "$EUID" -ne 0 ] && echo "Run as root" && exit 1

echo "---- Removing existing Jenkins (if any) ----"

# Stop Jenkins if running
systemctl stop jenkins 2>/dev/null || true

# Remove Jenkins package
apt remove --purge -y jenkins 2>/dev/null || true

# Remove residual files
rm -rf /var/lib/jenkins
rm -rf /etc/apt/sources.list.d/jenkins.list
rm -rf /usr/share/keyrings/jenkins*

# Clean unused packages
apt autoremove -y

echo "---- Installing prerequisites ----"

# Base update
apt update -y

# Install latest Java (Java 21)
apt install -y openjdk-21-jre-headless curl ca-certificates

echo "---- Adding Jenkins repo ----"

# Add Jenkins repo (APT TRUST BYPASS)
echo "deb [trusted=yes] https://pkg.jenkins.io/debian-stable binary/" \
  > /etc/apt/sources.list.d/jenkins.list

# Update repo
apt update -y

echo "---- Installing latest Jenkins ----"

# Install latest Jenkins
apt install -y jenkins

echo "---- Starting Jenkins ----"

# Start Jenkins
systemctl enable jenkins
systemctl start jenkins

echo "======================================"
echo " Jenkins Installed (Fresh + Latest)"
echo " URL: http://<VM_PUBLIC_IP>:8080"
echo " Password:"
cat /var/lib/jenkins/secrets/initialAdminPassword
echo "======================================"
