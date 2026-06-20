#!/bin/bash
# Montien Tech Terminal — macOS Setup Script

set -e

BOLD="\033[1m"
GREEN="\033[0;32m"
CYAN="\033[0;36m"
YELLOW="\033[1;33m"
RED="\033[0;31m"
RESET="\033[0m"

echo ""
echo -e "${CYAN}${BOLD}┌─────────────────────────────────────────────┐${RESET}"
echo -e "${CYAN}${BOLD}│   Montien Tech Terminal — macOS Setup        │${RESET}"
echo -e "${CYAN}${BOLD}└─────────────────────────────────────────────┘${RESET}"
echo ""

# ── Check macOS ──────────────────────────────────────────────
if [[ "$(uname)" != "Darwin" ]]; then
  echo -e "${RED}[ERROR] Script นี้รันได้เฉพาะบน macOS เท่านั้น${RESET}"
  exit 1
fi

MACOS_VER=$(sw_vers -productVersion)
echo -e "${GREEN}[OK]${RESET} macOS $MACOS_VER"

# ── Check Node.js ────────────────────────────────────────────
if ! command -v node &>/dev/null; then
  echo -e "${RED}[ERROR] ไม่พบ Node.js${RESET}"
  echo ""
  echo "  กรุณาติดตั้งก่อนด้วยวิธีใดวิธีหนึ่ง:"
  echo "  • Homebrew:  brew install node"
  echo "  • โดยตรง:   https://nodejs.org  (ดาวน์โหลด LTS)"
  echo ""
  exit 1
fi

NODE_VER=$(node --version)
NODE_MAJOR=$(echo "$NODE_VER" | cut -d. -f1 | tr -d 'v')
if [ "$NODE_MAJOR" -lt 18 ]; then
  echo -e "${YELLOW}[WARN] Node.js $NODE_VER เก่าเกินไป — ต้องการ v18 ขึ้นไป${RESET}"
  echo "  อัพเกรดด้วย: brew upgrade node"
  exit 1
fi
echo -e "${GREEN}[OK]${RESET} Node.js $NODE_VER"

# ── Check npm ────────────────────────────────────────────────
if ! command -v npm &>/dev/null; then
  echo -e "${RED}[ERROR] ไม่พบ npm${RESET}"
  exit 1
fi
echo -e "${GREEN}[OK]${RESET} npm $(npm --version)"

# ── Install dependencies ─────────────────────────────────────
echo ""
echo -e "${CYAN}[1/2] กำลัง npm install ...${RESET}"
npm install

echo ""
echo -e "${CYAN}[2/2] ติดตั้งเสร็จสมบูรณ์!${RESET}"
echo ""
echo -e "${BOLD}วิธีใช้งาน:${RESET}"
echo ""
echo -e "  ${GREEN}รันแบบ Electron App (แนะนำ):${RESET}"
echo "    npm start"
echo ""
echo -e "  ${GREEN}Build เป็น .dmg สำหรับแจกจ่าย:${RESET}"
echo "    npm run build:mac"
echo "    (ไฟล์จะอยู่ใน dist/)"
echo ""
echo -e "${CYAN}──────────────────────────────────────────────${RESET}"
