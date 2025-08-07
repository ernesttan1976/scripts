Here’s a `README.md` you can include with your script to document what it does and how to use it.

---

## 📄 `README.md` — Protect External SSD from macOS Interference

### Overview

This project provides a simple shell script to **harden your external SSD** against unwanted interference by macOS features like:

- **Spotlight indexing**
- **App quarantine & translocation**
- **Silent deletion or app disappearance**
- **Broken symlinks when SSD is disconnected**

It’s especially useful if you store `.app` bundles (like Cursor or Docker) on an external SSD and want to **safely symlink them back into `/Applications`**.

---

### ✅ What the Script Does

- Creates a safe app directory (`/Volumes/myssd/CustomApps`)
- Disables Spotlight indexing for the entire SSD
- Removes macOS quarantine flags from any `.app` bundles in that directory
- Prints a symlink command you can use to relink apps into `/Applications`

---

### ⚙️ Requirements

- macOS Ventura or later
- External SSD mounted at `/Volumes/myssd`
- Administrator privileges (for Spotlight control)

---

### 🚀 How to Use

1. **Clone or copy the script**

Save as `protect-myssd.sh`.

2. **Make executable**

```bash
chmod +x protect-myssd.sh
```

3. **Run it**

```bash
./protect-myssd.sh
```

4. **Symlink apps**
   After moving `.app` bundles into `/Volumes/myssd/CustomApps`, run:

```bash
ln -s "/Volumes/myssd/CustomApps/YourApp.app" /Applications/YourApp.app
```

---

### 💡 Best Practices

| DO                                  | DON’T                                        |
| ----------------------------------- | -------------------------------------------- |
| Use `/Volumes/myssd/CustomApps`     | Don’t use `/Volumes/myssd/Applications`      |
| Format SSD as **APFS**              | Don’t use HFS+                               |
| Always eject safely                 | Don’t unplug SSD without ejecting            |
| Use `xattr -d` to remove quarantine | Don’t run quarantined apps from SSD directly |

---

### 🧪 Troubleshooting

**App still opens in a read-only sandbox?**
→ Run:

```bash
xattr -d com.apple.quarantine /Volumes/myssd/CustomApps/MyApp.app
```

**App missing after reboot?**
→ SSD was likely unmounted. Re-mount and check the symlink target.

**SSD keeps getting scanned by macOS?**
→ Re-run:

```bash
sudo mdutil -i off /Volumes/myssd
```

---

### 🔐 Notes

This script does **not**:

- Protect against physical SSD failure
- Bypass macOS System Integrity Protection (SIP)
- Work on FAT/exFAT/NTFS drives (use APFS)

---

### 📎 License

MIT License — Use at your own risk.
Pull requests and improvements welcome.

---

Let me know if you want to auto-generate this into a GitHub project layout.
