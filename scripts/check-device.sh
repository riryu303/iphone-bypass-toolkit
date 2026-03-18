#!/bin/bash

# iPhone Device Checker
# Detects connected iPhone and checks compatibility

echo "📱 iPhone Device Checker"
echo "========================"
echo ""

# Check if device is connected
echo "🔍 Checking for connected devices..."
idevice_id -l > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "❌ No iPhone detected!"
    echo ""
    echo "Troubleshooting:"
    echo "  1. Connect iPhone via USB"
    echo "  2. Trust this computer on iPhone"
    echo "  3. Try: systemctl restart usbmuxd"
    exit 1
fi

# Get device info
UDID=$(idevice_id -l | head -1)
echo "✓ Device found: $UDID"
echo ""

# Get detailed info
echo "📋 Device Information:"
echo "----------------------"

# Device name
DEVICE_NAME=$(ideviceinfo -k DeviceName 2>/dev/null)
echo "  Name: $DEVICE_NAME"

# Model
MODEL=$(ideviceinfo -k ProductType 2>/dev/null)
echo "  Model: $MODEL"

# iOS Version
IOS_VERSION=$(ideviceinfo -k ProductVersion 2>/dev/null)
echo "  iOS Version: $IOS_VERSION"

# Chip info (determine from model)
CHIP=""
CHIP_FAMILY=""
DEVICE_YEAR=""

case "$MODEL" in
    iPhone6,1|iPhone6,2) CHIP="A7"; CHIP_FAMILY="A7-A11"; DEVICE_YEAR="2013" ;;  # 5s
    iPhone7,1|iPhone7,2) CHIP="A8"; CHIP_FAMILY="A7-A11"; DEVICE_YEAR="2014" ;;  # 6/6+
    iPhone8,1|iPhone8,2|iPhone8,4) CHIP="A9"; CHIP_FAMILY="A7-A11"; DEVICE_YEAR="2015" ;;  # 6s/6s+/SE
    iPhone9,1|iPhone9,2|iPhone9,3|iPhone9,4) CHIP="A10"; CHIP_FAMILY="A7-A11"; DEVICE_YEAR="2016" ;;  # 7/7+
    iPhone10,1|iPhone10,2|iPhone10,3|iPhone10,4|iPhone10,5|iPhone10,6) CHIP="A11"; CHIP_FAMILY="A7-A11"; DEVICE_YEAR="2017-2018" ;;  # 8/8+/X
    iPhone11,2|iPhone11,4|iPhone11,6|iPhone11,8) CHIP="A12"; CHIP_FAMILY="A12+"; DEVICE_YEAR="2018" ;;  # XS/XS Max/XR
    iPhone12,1|iPhone12,3|iPhone12,5|iPhone12,8) CHIP="A13"; CHIP_FAMILY="A12+"; DEVICE_YEAR="2019" ;;  # 11/11 Pro/SE 2
    iPhone13,1|iPhone13,2|iPhone13,3|iPhone13,4) CHIP="A14"; CHIP_FAMILY="A12+"; DEVICE_YEAR="2020" ;;  # 12 series
    iPhone14,2|iPhone14,3|iPhone14,4|iPhone14,5) CHIP="A15"; CHIP_FAMILY="A12+"; DEVICE_YEAR="2021" ;;  # 13 series
    iPhone14,6|iPhone14,7|iPhone14,8) CHIP="A15"; CHIP_FAMILY="A12+"; DEVICE_YEAR="2022" ;;  # 14/14 Plus
    iPhone15,2|iPhone15,3|iPhone15,4|iPhone15,5) CHIP="A16"; CHIP_FAMILY="A12+"; DEVICE_YEAR="2022-2023" ;;  # 14 Pro/15 series
    iPhone16,1|iPhone16,2) CHIP="A17"; CHIP_FAMILY="A12+"; DEVICE_YEAR="2024" ;;  # 16 series
    *) CHIP="Unknown"; CHIP_FAMILY="Unknown"; DEVICE_YEAR="Unknown" ;;
esac

echo "  Chip: $CHIP"
echo "  Chip Family: $CHIP_FAMILY"
echo "  Release Year: $DEVICE_YEAR"
echo ""

# Check bypass compatibility
echo "🔓 Bypass Compatibility:"
echo "------------------------"

if [ "$CHIP_FAMILY" = "A7-A11" ]; then
    echo "  ✅ Checkm8 Exploit: SUPPORTED"
    echo "  ✅ Palera1n Jailbreak: SUPPORTED"
    echo "  ✅ iCloud Bypass: POSSIBLE (tethered)"
    echo "  ✅ MDM Removal: POSSIBLE"
    echo "  ⚠️  Passcode Bypass: LIMITED (may lose data)"
    echo ""
    echo "📝 Recommendation:"
    echo "  Use palera1n for jailbreak, then run bypass scripts"
    echo "  Command: ./tools/palera1n/palera1n -c"
    
elif [ "$CHIP_FAMILY" = "A12+" ]; then
    echo "  ❌ Checkm8 Exploit: NOT SUPPORTED"
    echo "  ❌ Palera1n Jailbreak: NOT SUPPORTED (A12+)"
    echo "  ⚠️  iCloud Bypass: VERY LIMITED"
    echo "  ✅ MDM Removal: POSSIBLE (some methods)"
    echo "  ❌ Passcode Bypass: NOT POSSIBLE"
    echo ""
    echo "📝 Recommendation:"
    echo "  • Try MDM removal scripts"
    echo "  • Consider Apple Support (iforgot.apple.com)"
    echo "  • Research paid services (iToolab, TunesKit)"
    echo "  • Check: ./docs/LIMITATIONS.md"
else
    echo "  ❓ Unable to determine compatibility"
    echo "  Manual check required"
fi

echo ""
echo "📚 Next Steps:"
echo "  • Full guide: cat README.md"
echo "  • Limitations: cat docs/LIMITATIONS.md"
echo "  • A12+ tools: ./scripts/a12-tools.sh"
echo ""
