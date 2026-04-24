#!/bin/bash

set -e

echo "--------------------------------------------------------------------------------"
echo "This script will install helix editor & provide links toconfiguration resources"
echo "--------------------------------------------------------------------------------"

sudo apt update

echo ""
echo "Updating apt repository..."
echo ""

sudo add-apt-repository ppa:maveonair/helix-editor
sudo apt update
sudo apt install helix

echo "Helix themes:"
echo "  https://github.com/irfanghat/GITHUB_HELIX_THEME"
