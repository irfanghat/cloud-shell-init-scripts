#!/usr/bin/env bash

set -euo pipefail

GREEN="\033[0;32m"
BLUE="\033[0;34m"
YELLOW="\033[1;33m"
NC="\033[0m"

echo -e "${BLUE}------------------------------------------------------------${NC}"
echo -e "${GREEN}Helix Editor Installation${NC}"
echo -e "${BLUE}------------------------------------------------------------${NC}"

if ! command -v apt >/dev/null 2>&1; then
  echo -e "${YELLOW}This script is intended for Debian/Ubuntu-based systems.${NC}"
  exit 1
fi

echo -e "\n${BLUE}Updating package lists...${NC}"
sudo apt update -y

echo -e "\n${BLUE}Installing prerequisites...${NC}"
sudo apt install -y software-properties-common

if ! grep -Rq "maveonair/helix-editor" /etc/apt/sources.list /etc/apt/sources.list.d/; then
  echo -e "\n${BLUE}Adding Helix repository...${NC}"
  sudo add-apt-repository -y ppa:maveonair/helix-editor
else
  echo -e "\n${YELLOW}Helix repository already exists. Skipping.${NC}"
fi

echo -e "\n${BLUE}Updating package lists again...${NC}"
sudo apt update -y

echo -e "\n${BLUE}Installing Helix editor...${NC}"
sudo apt install -y helix

if command -v hx >/dev/null 2>&1; then
  echo -e "\n${GREEN}Helix installed successfully!${NC}"
else
  echo -e "\n${YELLOW}Something went wrong. Helix not found in PATH.${NC}"
  exit 1
fi

echo -e "\n${BLUE}Useful resources:${NC}"
echo "Helix documentation: https://docs.helix-editor.com/"
echo "Themes collection:   https://github.com/irfanghat/GITHUB_HELIX_THEME"

echo -e "\n${GREEN}Done. Launch Helix with: hx${NC}"
