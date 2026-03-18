# 📥 How to Download iPhone Bypass Toolkit

## ✅ **Download Link (Working!)**

### **Version 2.0 - Scripts Only (18 KB)**
```
https://termbin.com/002c
```

**This includes:**
- ✅ All scripts (tool launcher, device checker, bypass scripts)
- ✅ Documentation (README, QUICKSTART, LIMITATIONS, METHODS)
- ✅ Install script
- ✅ Instructions to download tools separately

---

## 🚀 **วิธีดาวน์โหลด**

### **จาก PowerShell:**
```powershell
# ดาวน์โหลด
Invoke-WebRequest -Uri "https://termbin.com/002c" -OutFile "toolkit-scripts-only.tar.gz"

# แตกไฟล์
tar -xzf toolkit-scripts-only.tar.gz

# เข้าใช้งาน
cd iphone-bypass-toolkit
```

### **จาก Command Prompt:**
```cmd
curl -o toolkit-scripts-only.tar.gz https://termbin.com/002c
tar -xzf toolkit-scripts-only.tar.gz
cd iphone-bypass-toolkit
```

---

## 📦 **Download Tools Separately**

หลังจากแตกไฟล์แล้ว ให้รัน:

```bash
# ติดตั้ง dependencies
chmod +x install.sh
./install.sh

# ดาวน์โหลด bypass tools
cd tools
mkdir -p bypass-tools mdm-tools jailbreak aurora

# Aurora
git clone https://github.com/Toni-d-e-v/Aurora-Icloud-bypass aurora/

# Applera1n
git clone https://github.com/Hackt1vator/applera1n bypass-tools/applera1n/

# BlackRa1n
git clone https://github.com/bartektenDev/BlackRa1n-iCloud-Bypass-iOS15.X bypass-tools/BlackRa1n/

# HFZ Activator
git clone https://github.com/LinhOnii/Bypass-CheckM8-devices-with-signal bypass-tools/HFZ-Activator/

# MDMPatcher
git clone https://github.com/fled-dev/MDMPatcher-Enhanced mdm-tools/MDMPatcher-Enhanced/

# Bypass MDM
git clone https://github.com/assafdori/bypass-mdm mdm-tools/bypass-mdm/

# Jailbreak Guide
git clone https://github.com/iOS17/Jailbreak jailbreak/Jailbreak/
```

---

## 🎯 **เลือก Version**

### **Scripts Only (18 KB) - แนะนำเริ่มต้น**
- ✅ เร็วในการดาวน์โหลด
- ✅ มีทุกอย่างยกเว้น tools
- ✅ Tools ดาวน์โหลดแยกได้
- ✅ เหมาะสำหรับทดสอบก่อน

### **Full Toolkit (106 MB) - ถ้าต้องการทุกอย่างพร้อม**
- ใช้ SCP ดาวน์โหลด (ดูด้านล่าง)

---

## 🔧 **วิธีดาวน์โหลด Full Toolkit (106 MB)**

### **ใช้ SCP (แนะนำ):**

**จาก PowerShell:**
```powershell
scp root@76.13.221.218:/root/iphone-bypass-toolkit-v2.tar.gz C:\Users\YourName\Downloads\
```

**จาก macOS/Linux:**
```bash
scp root@76.13.221.218:/root/iphone-bypass-toolkit-v2.tar.gz ~/Downloads/
```

### **ใช้ WinSCP / FileZilla:**

**Settings:**
```
Protocol: SFTP
Host: 76.13.221.218
Port: 22
Username: root
Password: [your SSH password]
Remote Path: /root/iphone-bypass-toolkit-v2.tar.gz
```

**Drag & drop to download**

---

## 📋 **หลังดาวน์โหลด**

```bash
# แตกไฟล์
tar -xzf toolkit-scripts-only.tar.gz
# หรือ
tar -xzf iphone-bypass-toolkit-v2.tar.gz

# เข้า directory
cd iphone-bypass-toolkit

# รัน tool launcher
./scripts/tool-launcher.sh
```

---

## 🎯 **Quick Start**

1. ดาวน์โหลด scripts only ก่อน (18 KB)
2. แตกไฟล์และอ่าน README.md
3. รัน `./scripts/check-device.sh` เพื่อเช็ค device
4. ดาวน์โหลด tools ที่จำเป็นตาม device ของคุณ

---

## 📞 **ถ้ามีปัญหา**

**Link ใช้ไม่ได้:**
- บอกผม จะสร้าง link ใหม่
- หรือใช้ SCP แทน

**ต้องการ full version:**
- ใช้ SCP (เร็วกว่า)
- หรือบอกผมจะหาทางอื่นให้

**ถามได้เลย!** 💀
