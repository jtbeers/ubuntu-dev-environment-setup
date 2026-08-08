#!/usr/bin/env bash
# ==============================================================================
# git-setup.sh: Configures Git Global Settings & Default Branch Preferences
# Part of ubuntu-dev-environment-setup suite
# ==============================================================================

set -euo pipefail

BOLD='\033[1;36m'
GREEN='\033[1;32m'
NC='\033[0m'

echo -e "${BOLD}------------------------------------------------------------${NC}"
echo -e "${BOLD}               GIT GLOBAL CONFIGURATION SETUP               ${NC}"
echo -e "${BOLD}------------------------------------------------------------${NC}"

# Set default init branch
git config --global init.defaultBranch main
echo -e "  ${GREEN}✓ Default branch set to 'main'${NC}"

# Useful global git configurations
git config --global pull.rebase false
git config --global fetch.prune true
git config --global color.ui auto
git config --global core.editor "nano"

echo -e "  ${GREEN}✓ Configured rebase, prune, colorful output, and core editor preferences.${NC}"

# Check user.name and user.email
NAME=$(git config --global user.name || echo "")
EMAIL=$(git config --global user.email || echo "")

if [ -z "$NAME" ] || [ -z "$EMAIL" ]; then
    echo -e "\n${BOLD}Setting up Git identity:${NC}"
    if [ -n "${1:-}" ] && [ -n "${2:-}" ]; then
        git config --global user.name "$1"
        git config --global user.email "$2"
        echo -e "  ${GREEN}✓ Git identity set to: $1 <$2>${NC}"
    else
        echo -e "  Notice: user.name or user.email is not configured."
        echo -e "  Run: ${BOLD}git config --global user.name \"Your Name\"${NC}"
        echo -e "       ${BOLD}git config --global user.email \"your@email.com\"${NC}"
    fi
else
    echo -e "  Current Git Identity: ${GREEN}$NAME <$EMAIL>${NC}"
fi

echo -e "\n${GREEN}Git setup complete!${NC}\n"
