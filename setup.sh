#!/bin/bash
#by discord: @coder.gg
clear

green="\033[32m"
purple="\033[35m"
blue="\033[34m"
reset="\033[0m"

print_banner() {
    clear
    echo -e "${green}Discord dual image - Discord: coder.gg${reset}"
    echo -e "${purple}
 -========== ≫ ──── ≪•◦ ❈ ◦•≫ ──── ≪==========-
 │                                            │
 │  ██████╗ ██████╗ ██████╗ ███████╗██████╗   │
 │ ██╔════╝██╔═══██╗██╔══██╗██╔════╝██╔══██╗  │
 │ ██║     ██║   ██║██║  ██║█████╗  ██████╔╝  │
 │ ██║     ██║   ██║██║  ██║██╔══╝  ██╔══██╗  │
 │ ╚██████╗╚██████╔╝██████╔╝███████╗██║  ██║  │
 │  ╚═════╝ ╚═════╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝  │
 │                                            │
 ╰─━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━─╯
${reset}"
}

print_banner
echo -e "${blue}Press Enter to continue...${reset}"
read

clear
echo -e "${green}This script is designed for Linux (Ubuntu recommended).${reset}"
echo
echo "It can also be used on Termux with proot-distro."
echo
echo "Installation on Termux:"
echo "  pkg install proot-distro"
echo "  pd install ubuntu"
echo "  pd login ubuntu"
echo
echo "After logging into Ubuntu, run:"
echo "  cp /data/data/com.termux/files/home/{thisfile}.sh ."
echo "  chmod +x {thisfile}.sh"
echo "  ./{thisfile}.sh"
echo
echo -e "${blue}Press Enter to continue with installation...${reset}"
read

apt update && apt upgrade -y
apt install -y ffmpeg imagemagick zip unzip
curl -fsSL https://bun.sh/install | bash
export BUN_INSTALL="/root/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

wget https://www.bok.net/Bento4/binaries/Bento4-SDK-1-6-0-641.x86_64-unknown-linux.zip -O /tmp/Bento4-SDK.zip
unzip /tmp/Bento4-SDK.zip -d /tmp/Bento4-SDK
cp /tmp/Bento4-SDK/Bento4-SDK-1-6-0-641.x86_64-unknown-linux/bin/mp4edit /usr/local/bin/
chmod +x /usr/local/bin/mp4edit
ldd /usr/local/bin/mp4edit || true
apt install -y libc6 build-essential cmake git

git clone https://github.com/axiomatic-systems/Bento4.git
cd Bento4
mkdir build && cd build
cmake ..
make
cp mp4edit /usr/local/bin/
chmod +x /usr/local/bin/mp4edit
cd ~/Bento4
cp ./build/mp4edit /usr/local/bin/
chmod +x /usr/local/bin/mp4edit
cd

git clone https://github.com/p2r3/beheader.git
cd beheader
cp /usr/local/bin/mp4edit .

clear
print_banner
echo -e "${green}Installation complete!${reset}"
echo
echo "You can now use the tool with the following commands:"
echo
echo "  cd beheader"
echo "  bun run beheader.js output.png {phone-pic}.png {pc-pic}.mp4"
echo
echo "Note:"
echo " - The PC picture must be converted to a video of at least 1 second (e.g. with CapCut)."
echo " - For best results, make sure both the picture and video have the same width/height."
echo
echo "To use after closing Termux or terminal:"
echo
echo "For Linux:"
echo "  cd beheader"
echo "  bun run beheader.js output.png {phone-pic}.png {pc-pic}.mp4"
echo
echo "For Termux:"
echo "  pd login ubuntu"
echo "  cd beheader"
echo "  bun run beheader.js output.png {phone-pic}.png {pc-pic}.mp4"
echo
