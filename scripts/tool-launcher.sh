#!/bin/bash

# iPhone Bypass Toolkit - Tool Launcher
# Quick access to all bypass tools

clear
echo "🔓 iPhone Bypass Toolkit - Tool Launcher"
echo "========================================"
echo ""
echo "📦 Available Tools:"
echo ""
echo "═══════════════════════════════════════════════════════"
echo "  ICLOUD BYPASS TOOLS"
echo "═══════════════════════════════════════════════════════"
echo ""
echo "  1) Aurora iCloud Bypass"
echo "     • All-in-one bypass toolkit"
echo "     • Works on Mac/Linux/Windows (WSL)"
echo "     • Path: tools/aurora/"
echo ""
echo "  2) Applera1n"
echo "     • iOS 15-16 bypass"
echo "     • Checkm8 exploit based"
echo "     • Path: tools/bypass-tools/applera1n/"
echo ""
echo "  3) BlackRa1n (iOS 15.X)"
echo "     • Tethered iCloud bypass"
echo "     • Checkm8 devices only"
echo "     • Path: tools/bypass-tools/BlackRa1n-iCloud-Bypass-iOS15.X/"
echo ""
echo "  4) Bypass CheckM8 with Signal"
echo "     • HFZ Universal Activator 2.6"
echo "     • Preserves cellular signal"
echo "     • Path: tools/bypass-tools/Bypass-CheckM8-devices-with-signal/"
echo ""
echo "═══════════════════════════════════════════════════════"
echo "  MDM REMOVAL TOOLS"
echo "═══════════════════════════════════════════════════════"
echo ""
echo "  5) MDMPatcher Enhanced"
echo "     • Remove MDM profiles"
echo "     • macOS tool"
echo "     • Path: tools/mdm-tools/MDMPatcher-Enhanced/"
echo ""
echo "  6) Bypass MDM (macOS)"
echo "     • Works up to macOS Tahoe 26.3"
echo "     • Path: tools/mdm-tools/bypass-mdm/"
echo ""
echo "═══════════════════════════════════════════════════════"
echo "  JAILBREAK TOOLS"
echo "═══════════════════════════════════════════════════════"
echo ""
echo "  7) iOS 17/18 Jailbreak Guide"
echo "     • Complete jailbreak instructions"
echo "     • iOS 17-18, 26.x support"
echo "     • Path: tools/jailbreak/Jailbreak/"
echo ""
echo "═══════════════════════════════════════════════════════"
echo "  CUSTOM SCRIPTS"
echo "═══════════════════════════════════════════════════════"
echo ""
echo "  8) Check Device Compatibility"
echo "  9) iCloud Bypass (Custom Script)"
echo "  10) MDM Removal (Custom Script)"
echo "  11) A12+ Tools Menu"
echo ""
echo "═══════════════════════════════════════════════════════"
echo "  UTILITIES"
echo "═══════════════════════════════════════════════════════"
echo ""
echo "  12) Install Dependencies"
echo "  13) View Documentation"
echo "  14) Exit"
echo ""
read -p "Select tool (1-14): " choice

case $choice in
    1)
        echo ""
        echo "🚀 Launching Aurora..."
        cd tools/aurora
        ls -la
        echo ""
        echo "Run: bash ibypass.sh"
        ;;
    2)
        echo ""
        echo "🚀 Launching Applera1n..."
        cd tools/bypass-tools/applera1n
        ls -la
        echo ""
        echo "Check README for usage instructions"
        ;;
    3)
        echo ""
        echo "🚀 Launching BlackRa1n..."
        cd tools/bypass-tools/BlackRa1n-iCloud-Bypass-iOS15.X
        ls -la
        echo ""
        echo "Run: python3 goldra1n.py"
        ;;
    4)
        echo ""
        echo "🚀 Launching HFZ Universal Activator..."
        cd tools/bypass-tools/Bypass-CheckM8-devices-with-signal
        ls -la
        echo ""
        echo "Check README for usage"
        ;;
    5)
        echo ""
        echo "🚀 Launching MDMPatcher Enhanced..."
        cd tools/mdm-tools/MDMPatcher-Enhanced
        ls -la
        echo ""
        echo "macOS only - Check README"
        ;;
    6)
        echo ""
        echo "🚀 Launching Bypass MDM..."
        cd tools/mdm-tools/bypass-mdm
        ls -la
        echo ""
        echo "Run: bash bypass-mdm.sh"
        ;;
    7)
        echo ""
        echo "🚀 Opening Jailbreak Guide..."
        cd tools/jailbreak/Jailbreak
        cat README.md 2>/dev/null || ls -la
        ;;
    8)
        ./scripts/check-device.sh
        ;;
    9)
        ./scripts/icloud-bypass.sh
        ;;
    10)
        ./scripts/mdm-remove.sh
        ;;
    11)
        ./scripts/a12-tools.sh
        ;;
    12)
        ./install.sh
        ;;
    13)
        echo ""
        echo "📚 Available Documentation:"
        echo "  • cat README.md"
        echo "  • cat QUICKSTART.md"
        echo "  • cat docs/LIMITATIONS.md"
        echo "  • cat docs/METHODS.md"
        echo ""
        read -p "View which doc? (1-4): " doc
        case $doc in
            1) less README.md ;;
            2) less QUICKSTART.md ;;
            3) less docs/LIMITATIONS.md ;;
            4) less docs/METHODS.md ;;
        esac
        ;;
    14)
        echo ""
        echo "👋 Goodbye!"
        exit 0
        ;;
    *)
        echo "Invalid selection"
        ;;
esac
