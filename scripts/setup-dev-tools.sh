#!/usr/bin/env bash
# ==============================================================================
# setup-dev-tools.sh: Automated Developer Tools Installer for Ubuntu
# Part of ubuntu-dev-environment-setup suite
# ==============================================================================

set -euo pipefail

BOLD='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BOLD}------------------------------------------------------------${NC}"
echo -e "${BOLD}       INSTALLING ESSENTIAL DEV CLI TOOLS & PACKAGES        ${NC}"
echo -e "${BOLD}------------------------------------------------------------${NC}"

echo -e "Updating APT package lists..."
sudo apt-get update -qq

CORE_PACKAGES=(
    "build-essential"
    "curl"
    "wget"
    "git"
    "python3"
    "python3-pip"
    "python3-venv"
    "ripgrep"
    "fd-find"
    "fzf"
    "jq"
    "htop"
    "tree"
    "unzip"
    "zip"
    "software-properties-common"
    "apt-transport-https"
    "ca-certificates"
    "gnupg"
)

echo -e "Installing core development utilities..."
sudo apt-get install -y "${CORE_PACKAGES[@]}"

# Install GitHub CLI (gh) if not installed
if ! command -v gh &>/dev/null; then
    echo -e "\n${BOLD}Installing GitHub CLI (gh)...${NC}"
    sudo mkdir -p -m 755 /etc/apt/keyrings
    wget -qO- https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null
    sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
    sudo apt-get update -qq
    sudo apt-get install -y gh
    echo -e "  ${GREEN}✓ GitHub CLI installed successfully.${NC}"
else
    echo -e "  - GitHub CLI (gh) is already installed."
fi

# Install Fastfetch / Neofetch if available
if ! command -v fastfetch &>/dev/null; then
    sudo apt-get install -y fastfetch 2>/dev/null || sudo apt-get install -y neofetch 2>/dev/null || true
fi

echo -e "\n${GREEN}============================================================${NC}"
echo -e "${GREEN} Developer tools installation complete!${NC}"
echo -e "${GREEN}============================================================${NC}\n"
