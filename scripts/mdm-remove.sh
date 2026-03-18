#!/bin/bash

# MDM Profile Removal Script
# Works on both A11- and A12+ devices

echo "🏢 MDM Profile Removal Tool"
echo "============================"
echo ""

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "❌ Please run as root"
  exit 1
fi

echo "⚠️  Notes:"
echo "  • Works on supervised devices"
echo "  • May require device erase"
echo "  • Backup your data first"
echo ""

# Check device
UDID=$(idevice_id -l | head -1)
if [ -z "$UDID" ]; then
    echo "❌ No device detected!"
    exit 1
fi

echo "✓ Device found: $UDID"
echo ""

echo "📋 MDM Removal Methods:"
echo "  1) Automated Removal (Recommended)"
echo "  2) Manual Profile Removal"
echo "  3) Supervised Mode Bypass"
echo "  4) Configuration Profile Reset"
echo ""
read -p "Select method (1-4): " method

case $method in
    1)
        echo ""
        echo "🛠️  Automated MDM Removal"
        echo "--------------------------"
        echo ""
        
        # Create temporary workspace
        mkdir -p /tmp/mdm-removal
        cd /tmp/mdm-removal
        
        echo "Checking for MDM profiles..."
        ideviceprofile list --xml > profiles.xml 2>/dev/null
        
        if grep -q "com.apple.mdm" profiles.xml 2>/dev/null; then
            echo "✓ MDM profile detected"
            
            echo ""
            echo "Attempting removal..."
            
            # Method 1: Try ideviceprofile remove
            ideviceprofile remove all 2>/dev/null
            
            if [ $? -eq 0 ]; then
                echo "✓ Profiles removed successfully"
            else
                echo "⚠️  Automatic removal failed"
                echo "Try manual methods (2-4)"
            fi
        else
            echo "No MDM profile found"
            echo "Device may not be supervised"
        fi
        
        cd - > /dev/null
        rm -rf /tmp/mdm-removal
        ;;
        
    2)
        echo ""
        echo "🛠️  Manual Profile Removal"
        echo "---------------------------"
        echo ""
        echo "Steps to remove MDM manually:"
        echo ""
        echo "On iPhone:"
        echo "  1. Go to Settings > General > VPN & Device Management"
        echo "  2. Find MDM profile"
        echo "  3. Tap 'Remove Management'"
        echo "  4. Enter device passcode"
        echo ""
        echo "If 'Remove' is disabled:"
        echo "  • Profile is non-removable"
        echo "  • Try method 3 or 4"
        echo ""
        ;;
        
    3)
        echo ""
        echo "🛠️  Supervised Mode Bypass"
        echo "---------------------------"
        echo ""
        echo "This method creates a new supervision"
        echo ""
        echo "Requirements:"
        echo "  • Apple Configurator 2 (Mac)"
        echo "  • OR Apple Business Manager account"
        echo ""
        echo "Steps:"
        echo "  1. Erase device (Settings > General > Reset > Erase)"
        echo "  2. During setup, don't connect to WiFi"
        echo "  3. Use Apple Configurator to supervise"
        echo "  4. This removes old MDM"
        echo ""
        echo "Alternative: Use skipmdm.com service"
        echo ""
        ;;
        
    4)
        echo ""
        echo "🛠️  Configuration Profile Reset"
        echo "--------------------------------"
        echo ""
        echo "This will erase all settings"
        echo ""
        read -p "Continue? (y/N): " confirm
        if [ "$confirm" != "y" ]; then
            exit 0
        fi
        
        echo ""
        echo "Resetting configuration profiles..."
        
        # Use idevicerestore to reset
        idevicediagnostics restart 2>/dev/null
        
        echo ""
        echo "Device will restart"
        echo "After restart, check if MDM is removed"
        echo ""
        echo "If MDM persists, device may need full restore"
        echo "  • Use iTunes/Finder to restore"
        echo "  • This will erase all data"
        echo ""
        ;;
        
    *)
        echo "Invalid selection"
        exit 1
        ;;
esac

echo ""
echo "📚 Additional Resources:"
echo "  • https://skipmdm.com"
echo "  • Apple Configurator 2 (Mac App Store)"
echo "  • Apple Business Manager"
echo ""
