#!/bin/bash

# iPhone Bypass Toolkit - Dependency Installer
# For Kali Linux / Debian-based systems

set -e

echo "🔓 iPhone Bypass Toolkit - Installing Dependencies..."
echo "=================================================="

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running as root
if [ "$EUID" -ne 0 ]; then
  echo -e "${RED}Please run as root${NC}"
  exit 1
fi

# Update package list
echo -e "${YELLOW}[1/6] Updating package list...${NC}"
apt-get update -qq

# Install core dependencies
echo -e "${YELLOW}[2/6] Installing core dependencies...${NC}"
apt-get install -y \
  git \
  curl \
  wget \
  python3 \
  python3-pip \
  python3-venv \
  libimobiledevice-utils \
  libimobiledevice-dev \
  libplist-utils \
  libplist-dev \
  usbmuxd \
  libusbmuxd-dev \
  libssl-dev \
  build-essential \
  pkg-config \
  -qq

# Install Python packages
echo -e "${YELLOW}[3/6] Installing Python packages...${NC}"
pip3 install --break-system-packages \
  pyusb \
  construct \
  pyasn1 \
  rsa \
  cryptography \
  -q

# Create virtual environment for advanced tools
echo -e "${YELLOW}[4/6] Creating Python virtual environment...${NC}"
python3 -m venv /root/iphone-bypass-toolkit/tools/venv
source /root/iphone-bypass-toolkit/tools/venv/bin/activate
pip install -q \
  frida \
  frida-tools \
  objection
deactivate

# Download palera1n (checkm8 jailbreak)
echo -e "${YELLOW}[5/6] Downloading palera1n...${NC}"
mkdir -p tools/palera1n
cd tools/palera1n

if [ "$(uname)" = "Darwin" ]; then
  # macOS
  wget -q https://github.com/palera1n/palera1n/releases/download/v2.0.0-beta.9/palera1n-macos-universal
  chmod +x palera1n-macos-universal
  mv palera1n-macos-universal palera1n
else
  # Linux
  wget -q https://github.com/palera1n/palera1n/releases/download/v2.0.0-beta.9/palera1n-linux-x86_64
  chmod +x palera1n-linux-x86_64
  mv palera1n-linux-x86_64 palera1n
fi

cd ../..

# Download additional utilities
echo -e "${YELLOW}[6/6] Downloading utilities...${NC}"
mkdir -p tools/utilities

# irecovery (for recovery mode)
cd tools/utilities
git clone -q https://github.com/libimobiledevice/irecovery.git 2>/dev/null || true
cd irecovery
./autogen.sh -q 2>/dev/null || true
make -s 2>/dev/null || true
cd ../..

# idevicerestore
cd tools/utilities
git clone -q https://github.com/libimobiledevice/idevicerestore.git 2>/dev/null || true
cd idevicerestore
./autogen.sh -q 2>/dev/null || true
make -s 2>/dev/null || true
cd ../..

# Create log directory
mkdir -p logs

# Done
echo ""
echo -e "${GREEN}✓ Installation complete!${NC}"
echo ""
echo "Next steps:"
echo "  1. Connect your iPhone via USB"
echo "  2. Run: ./scripts/check-device.sh"
echo "  3. Choose bypass method based on your device"
echo ""
echo "Documentation: cat docs/LIMITATIONS.md"
echo ""
