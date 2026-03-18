#!/bin/bash

# iCloud Activation Lock Bypass Script
# For A11 and below devices (checkm8 compatible)

# WARNING: This script is for educational purposes and personal device recovery only

echo "🔓 iCloud Activation Lock Bypass"
echo "================================"
echo ""

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "❌ Please run as root"
  exit 1
fi

# Warning
echo "⚠️  IMPORTANT WARNINGS:"
echo "  • Works ONLY on A11 and below (iPhone X, 8, 7, etc.)"
echo "  • Does NOT work on A12+ (iPhone XR and newer)"
echo "  • This is TETHERED bypass (requires computer after reboot)"
echo "  • May not preserve cell signal"
echo "  • Use at your own risk"
echo ""
read -p "Continue? (y/N): " confirm
if [ "$confirm" != "y" ]; then
  exit 0
fi

echo ""
echo "📱 Checking device..."
UDID=$(idevice_id -l | head -1)
if [ -z "$UDID" ]; then
    echo "❌ No device detected!"
    echo "Connect iPhone and trust this computer"
    exit 1
fi

echo "✓ Device found: $UDID"

# Get device info
MODEL=$(ideviceinfo -k ProductType 2>/dev/null)
IOS_VERSION=$(ideviceinfo -k ProductVersion 2>/dev/null)
echo "  Model: $MODEL"
echo "  iOS: $IOS_VERSION"
echo ""

# Check if A11 or below
A12_MODELS="iPhone11,2 iPhone11,4 iPhone11,6 iPhone11,8 iPhone12,1 iPhone12,3 iPhone12,5 iPhone12,8 iPhone13,1 iPhone13,2 iPhone13,3 iPhone13,4 iPhone14,2 iPhone14,3 iPhone14,4 iPhone14,5 iPhone14,6 iPhone14,7 iPhone14,8 iPhone15,2 iPhone15,3 iPhone15,4 iPhone15,5"

for model in $A12_MODELS; do
    if [ "$MODEL" = "$model" ]; then
        echo "❌ A12+ device detected!"
        echo "This script does NOT work on iPhone XR and newer"
        echo "Try: ./scripts/a12-tools.sh"
        exit 1
    fi
done

echo "✓ A11 or below device confirmed"
echo ""

# Method selection
echo "📋 Select Bypass Method:"
echo "  1) Palera1n + Setup.App Patch (Recommended)"
echo "  2) SSH Ramdisk Method"
echo "  3) Aurora Tool (All-in-one)"
echo ""
read -p "Select method (1-3): " method

case $method in
    1)
        echo ""
        echo "🛠️  Method 1: Palera1n + Setup.App Patch"
        echo "----------------------------------------"
        echo ""
        echo "Step 1: Put device in DFU mode"
        echo "  • Connect device via USB"
        echo "  • Power off device"
        echo "  • Hold Power + Volume Down for 10 seconds"
        echo "  • Release Power, keep holding Volume Down for 15 seconds"
        echo ""
        read -p "Device in DFU mode? Press Enter to continue..."
        
        echo ""
        echo "Step 2: Running palera1n..."
        cd ../tools/palera1n
        ./palera1n -c -f
        
        echo ""
        echo "Step 3: After jailbreak, device will boot"
        echo "Connect via SSH and run setup.app removal commands"
        echo ""
        echo "Commands to run on device:"
        echo "  mount_filesystems"
        echo "  rm /mnt2/Applications/Setup.app"
        echo "  ldrestart"
        ;;
        
    2)
        echo ""
        echo "🛠️  Method 2: SSH Ramdisk"
        echo "--------------------------"
        echo "This method requires SSHRD Script"
        echo ""
        echo "Installing SSHRD..."
        git clone https://github.com/verygenericname/SSHRD_Script ../tools/SSHRD_Script
        
        echo ""
        echo "Run these commands:"
        echo "  cd ../tools/SSHRD_Script"
        echo "  ./sshrd.sh <iOS_VERSION>"
        echo "  ./sshrd.sh boot"
        echo "  ./sshrd.sh ssh"
        echo "  mount_filesystems"
        echo "  rm /mnt2/Applications/Setup.app"
        echo "  ldrestart"
        ;;
        
    3)
        echo ""
        echo "🛠️  Method 3: Aurora Tool"
        echo "--------------------------"
        echo "Installing Aurora..."
        
        cd ../tools
        git clone https://github.com/Toni-d-e-v/Aurora-Icloud-bypass aurora
        cd aurora
        chmod +x *.sh
        
        echo ""
        echo "Run Aurora:"
        echo "  cd ../tools/aurora"
        echo "  bash ibypass.sh"
        ;;
        
    *)
        echo "Invalid selection"
        exit 1
        ;;
esac

echo ""
echo "✓ Script completed"
echo ""
echo "⚠️  Remember:"
echo "  • This is TETHERED bypass"
echo "  • After reboot, run palera1n again"
echo "  • Some features may not work"
echo ""
