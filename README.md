# 🔓 iPhone Bypass Toolkit v2.0 - Enhanced Edition

## ⚠️ IMPORTANT DISCLAIMER

**This toolkit is for:**
- ✅ Recovering YOUR OWN devices
- ✅ Educational/research purposes
- ✅ Testing on devices YOU OWN

**NOT for:**
- ❌ Bypassing devices you don't own
- ❌ Illegal activities
- ❌ Commercial use without authorization

**Use responsibly. Check local laws.**

---

## 🆕 What's New in v2.0

✅ **Added Multiple Bypass Tools from GitHub**
✅ **A12+ Support (Limited)**
✅ **MDM Removal Tools**
✅ **Jailbreak Guides (iOS 17/18)**
✅ **Enhanced Documentation**
✅ **Tool Launcher Menu**

---

## 📱 Device Compatibility

| Chip | iPhone Models | iCloud Bypass | MDM Removal | Passcode | Jailbreak |
|------|---------------|---------------|-------------|----------|-----------|
| **A7-A11** | 5s, 6, 6s, 7, 8, X | ✅ 70-80% | ✅ 85-90% | ⚠️ 50-60% | ✅ |
| **A12+** | XR, XS, 11, 12, 13, 14, 15, 16 | ⚠️ 10-20%* | ✅ 60-70% | ❌ 0% | ❌ |

*Requires paid services or specific exploits

---

## 🚀 Quick Start

### Option 1: Use Tool Launcher (Recommended)
```bash
cd iphone-bypass-toolkit
chmod +x scripts/tool-launcher.sh
./scripts/tool-launcher.sh
```

### Option 2: Manual Tool Selection
```bash
# Check device compatibility
./scripts/check-device.sh

# Install dependencies
./install.sh

# Choose your bypass method
# For A11- : ./scripts/icloud-bypass.sh
# For A12+ : ./scripts/a12-tools.sh
# For MDM : ./scripts/mdm-remove.sh
```

---

## 📦 Included Tools (11 Tools!)

### 🔓 iCloud Bypass Tools

#### 1. **Aurora iCloud Bypass** ⭐
- **Path:** `tools/aurora/`
- **Platform:** Mac, Linux, Windows (WSL)
- **Features:**
  - iCloud Unlocker
  - Root Shell for Jailbroken Devices
  - Remove Old iCloud Account
- **Source:** github.com/Toni-d-e-v/Aurora-Icloud-bypass

#### 2. **Applera1n**
- **Path:** `tools/bypass-tools/applera1n/`
- **Support:** iOS 15-16
- **Method:** Checkm8 exploit
- **Source:** github.com/Hackt1vator/applera1n

#### 3. **BlackRa1n (iOS 15.X)**
- **Path:** `tools/bypass-tools/BlackRa1n-iCloud-Bypass-iOS15.X/`
- **Support:** iOS 15.X, Checkm8 devices
- **Type:** Tethered bypass
- **Source:** github.com/bartektenDev/BlackRa1n-iCloud-Bypass-iOS15.X

#### 4. **HFZ Universal Activator 2.6**
- **Path:** `tools/bypass-tools/Bypass-CheckM8-devices-with-signal/`
- **Feature:** Preserves cellular signal
- **Support:** Checkm8 devices
- **Source:** github.com/LinhOnii/Bypass-CheckM8-devices-with-signal

---

### 🏢 MDM Removal Tools

#### 5. **MDMPatcher Enhanced**
- **Path:** `tools/mdm-tools/MDMPatcher-Enhanced/`
- **Platform:** macOS
- **Support:** Supervised iPhones/iPads
- **Source:** github.com/fled-dev/MDMPatcher-Enhanced

#### 6. **Bypass MDM (macOS)**
- **Path:** `tools/mdm-tools/bypass-mdm/`
- **Support:** macOS up to Tahoe 26.3
- **Method:** Temporary account trick
- **Source:** github.com/assafdori/bypass-mdm

---

### 🔧 Jailbreak Tools

#### 7. **iOS 17/18 Jailbreak Guide**
- **Path:** `tools/jailbreak/Jailbreak/`
- **Support:** iOS 17.0 - 17.7.6, iOS 18 - 18.4.1, iOS 26.x
- **Tools:** Palera1n, Serotonin, Dopamine, NekoJB
- **Source:** github.com/iOS17/Jailbreak

---

### 📝 Custom Scripts

#### 8. **Check Device Compatibility**
- **Path:** `scripts/check-device.sh`
- **Function:** Detect iPhone and check bypass compatibility

#### 9. **iCloud Bypass Script**
- **Path:** `scripts/icloud-bypass.sh`
- **Support:** A11 and below
- **Methods:** Palera1n, SSH Ramdisk, Aurora

#### 10. **MDM Removal Script**
- **Path:** `scripts/mdm-remove.sh`
- **Support:** All devices (A7-A18)
- **Methods:** Automated, Manual, Supervised bypass

#### 11. **A12+ Tools Menu**
- **Path:** `scripts/a12-tools.sh`
- **Function:** Specialized options for A12+ devices
- **Includes:** MDM removal, Official channels, Paid services

---

## 📂 Toolkit Structure

```
iphone-bypass-toolkit/
├── README.md                    # This file
├── QUICKSTART.md               # Quick guide
├── install.sh                  # Install dependencies
│
├── scripts/
│   ├── tool-launcher.sh        # Main menu launcher
│   ├── check-device.sh         # Device compatibility checker
│   ├── icloud-bypass.sh        # iCloud bypass script
│   ├── mdm-remove.sh           # MDM removal script
│   └── a12-tools.sh            # A12+ specific tools
│
├── tools/
│   ├── aurora/                 # Aurora iCloud Bypass
│   ├── bypass-tools/
│   │   ├── applera1n/         # Applera1n tool
│   │   ├── BlackRa1n/         # BlackRa1n tool
│   │   └── HFZ-Activator/     # HFZ Universal Activator
│   ├── mdm-tools/
│   │   ├── MDMPatcher-Enhanced/
│   │   └── bypass-mdm/
│   ├── jailbreak/
│   │   └── Jailbreak/         # iOS 17/18 jailbreak guide
│   └── utilities/             # Helper tools
│
└── docs/
    ├── LIMITATIONS.md         # What works/doesn't
    ├── METHODS.md             # Bypass methods explained
    └── TROUBLESHOOTING.md     # Common issues
```

---

## 🎯 Choosing the Right Tool

### For A11 and Below (iPhone X, 8, 7, etc.)

**Best iCloud Bypass Tools:**
1. **Aurora** - All-in-one, easiest
2. **Applera1n** - iOS 15-16 specific
3. **HFZ Activator** - Preserves signal
4. **BlackRa1n** - iOS 15.X specific

**Process:**
```bash
./scripts/tool-launcher.sh
# Select option 1 (Aurora)
# OR select option 9 (Custom iCloud bypass)
```

### For A12+ (iPhone XR and newer)

**Limited Options:**
1. **MDM Removal** - Best success rate (~60-70%)
2. **Official Apple** - 100% if you're the owner
3. **Paid Services** - Research carefully

**Process:**
```bash
./scripts/tool-launcher.sh
# Select option 11 (A12+ Tools Menu)
```

### For MDM Profile Removal

**Works on ALL devices:**
```bash
./scripts/tool-launcher.sh
# Select option 5 (MDMPatcher) or option 10 (Custom script)
```

---

## 📊 Success Rates by Tool

| Tool | A11- Success | A12+ Success | Signal Retained | Difficulty |
|------|--------------|--------------|-----------------|------------|
| Aurora | ~70% | ~15% | Maybe | ⭐⭐ |
| Applera1n | ~75% | 0% | Maybe | ⭐⭐⭐ |
| HFZ Activator | ~75% | 0% | ✅ Yes | ⭐⭐⭐ |
| BlackRa1n | ~70% | 0% | Maybe | ⭐⭐⭐ |
| MDMPatcher | ~85% | ~65% | ✅ Yes | ⭐⭐ |
| Bypass MDM | ~80% | ~60% | ✅ Yes | ⭐⭐ |

---

## 🔧 Installation

### Requirements
- Linux (Kali, Ubuntu) or macOS
- USB cable for iPhone connection
- Internet connection

### Install Dependencies
```bash
chmod +x install.sh
./install.sh
```

This installs:
- libimobiledevice
- Python 3 + packages
- Git tools
- palera1n (A11- jailbreak)
- Other utilities

---

## ⚠️ Limitations & Reality Check

### What WON'T Work

❌ **Free A12+ iCloud Bypass**
- Checkm8 doesn't affect A12+
- No free public exploits exist
- Most "free" tools are scams

❌ **Passcode Bypass on A12+**
- Secure Enclave prevents this
- No software solution exists
- Data is unrecoverable

❌ **Permanent Untethered Bypass**
- Most methods are tethered
- Requires computer after reboot
- Some lose cellular signal

### What DOES Work

✅ **MDM Removal (All Devices)**
- Good success rate
- Usually permanent
- Doesn't require jailbreak

✅ **iCloud Bypass (A11- Only)**
- Free tools available
- Tethered but functional
- May lose some features

✅ **Official Apple Recovery**
- Free if you're the owner
- Requires proof of purchase
- 100% success rate

---

## 🆘 Troubleshooting

### Device Not Detected
```bash
# Restart usbmuxd service
systemctl restart usbmuxd

# Check device connection
idevice_id -l

# Trust computer on iPhone
```

### DFU Mode Issues
- Try different USB port
- Use original Apple cable
- Disable USB selective suspend (Windows)
- Try another computer

### Bypass Failed
- Try different tool (Aurora → Applera1n → HFZ)
- Check iOS version compatibility
- Verify device is A11 or below
- Try older iOS version if possible

---

## 📚 Documentation

- **QUICKSTART.md** - Quick start guide
- **docs/LIMITATIONS.md** - Detailed limitations
- **docs/METHODS.md** - Bypass methods explained
- **Individual tool READMEs** - In each tool folder

---

## 🤝 Contributing

This toolkit aggregates open-source tools. If you have:
- New bypass methods
- Bug fixes
- Documentation improvements

Submit via GitHub Issues/PRs.

---

## 📜 Legal Notice

**This toolkit is for EDUCATIONAL PURPOSES ONLY.**

- Use only on devices you own
- Bypassing stolen devices is illegal
- Check your local laws
- Author not responsible for misuse

---

## 📞 Support Resources

### Free
- Apple Support: https://support.apple.com
- iForgot: https://iforgot.apple.com
- Reddit: r/jailbreak, r/iossecurity

### Professional
- Apple Genius Bar (free diagnosis)
- Authorized Service Providers
- Security researchers

---

## 🙏 Credits

**Tool Authors:**
- Toni-d-e-v (Aurora)
- Hackt1vator (Applera1n)
- bartektenDev (BlackRa1n)
- LinhOnii (HFZ Activator)
- fled-dev (MDMPatcher)
- assafdori (bypass-mdm)
- iOS17 (Jailbreak Guide)

**Exploit Developers:**
- axi0mX (checkm8)
- palera1n team
- checkra1n team

**Libraries:**
- libimobiledevice
- Open source community

---

**Created by Zero for MARU**
**Version: 2.0 - Enhanced Edition**
**Date: 2026-03-18**
**Total Tools: 11 bypass tools + 4 custom scripts**

💀 **Remember: With great power comes great responsibility**
