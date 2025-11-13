# Discord Dual Image Tool

A Linux/Termux tool that exploits a Discord glitch to send **two different images in one file**.  
- Mobile users (iOS/Android) see the first image.  
- PC and Browser users see the second image.  

---

## ⚡ Features
- Merge Two Images into One File  
- Works on Linux or Termux (with proot-distro Ubuntu)  
- Fully Automated Setup with Dependencies Installed  

---

## 🚀 How to Use
1. Prepare the First Image (PNG or JPG) — this is what mobile users will see.  
2. Convert the Second Image into a **1-second MP4 Video** — this is what PC/Browser users will see.  
   - Example: You can use CapCut or FFmpeg to make a 1-second video.  
3. Use the merge command to create the dual image:
```bash
cd beheader
bun run beheader.js output.png {mobile-image}.png {pc-image}.mp4
```
