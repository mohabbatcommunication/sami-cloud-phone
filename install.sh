#!/bin/bash
# Sami Cloud Phone — ek command setup (Ubuntu 22.04/24.04 server par)
# Chalao: bash install.sh
set -e

echo "=== Sami Cloud Phone setup shuru ==="

# 1. System update + zaroori cheezein
sudo apt-get update -y
sudo apt-get install -y curl git adb linux-modules-extra-$(uname -r) || sudo apt-get install -y curl git adb

# 2. Android kernel modules (redroid ke liye binder + ashmem)
sudo modprobe binder_linux devices="binder,hwbinder,vndbinder" || echo "binder module load nahi hua — server restart karke dobara try karo"
sudo modprobe ashmem_linux || echo "ashmem module nahi mila — kuch kernel me ye andar hi hota hai, aage badho"

# Restart ke baad bhi modules load rahein
echo "binder_linux" | sudo tee /etc/modules-load.d/redroid.conf > /dev/null
echo "ashmem_linux" | sudo tee -a /etc/modules-load.d/redroid.conf > /dev/null

# 3. Docker install (agar pehle se nahi hai)
if ! command -v docker > /dev/null; then
  curl -fsSL https://get.docker.com | sudo sh
  sudo usermod -aG docker $USER
fi

# 4. Phone data folder
mkdir -p data/phone1 data/phone2

# 5. Dono phone + panel chalu karo
sudo docker compose up -d

echo ""
echo "=== Ho gaya! ==="
echo "2 minute ruko, phone boot honge."
echo "ADB se jodo:  adb connect localhost:5555   aur   adb connect localhost:5556"
echo "Browser panel: http://$(curl -s ifconfig.me):8000"
echo "Panel khulne par dono phone ki screen dikhegi."
