#!/usr/bin/env bash
# ==============================================================================
# tune-shell.sh: Enhances ~/.bashrc with modern aliases, prompt, & history settings
# Part of ubuntu-dev-environment-setup suite
# ==============================================================================

set -euo pipefail

BOLD='\033[1;36m'
GREEN='\033[1;32m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BASHRC="$HOME/.bashrc"
ALIAS_FILE="$SCRIPT_DIR/config/bash_aliases_custom"
TARGET_ALIAS="$HOME/.bash_aliases"

echo -e "${BOLD}------------------------------------------------------------${NC}"
echo -e "${BOLD}              TUNING BASH SHELL & ENVIRONMENT               ${NC}"
echo -e "${BOLD}------------------------------------------------------------${NC}"

# 1. Append custom aliases to ~/.bash_aliases
if [ -f "$ALIAS_FILE" ]; then
    echo -e "Installing custom bash aliases to $TARGET_ALIAS..."
    if [ ! -f "$TARGET_ALIAS" ]; then
        cp "$ALIAS_FILE" "$TARGET_ALIAS"
    else
        # Append unique block
        if ! grep -q "UBUNTU DEV ENVIRONMENT ALIASES" "$TARGET_ALIAS"; then
            echo "" >> "$TARGET_ALIAS"
            cat "$ALIAS_FILE" >> "$TARGET_ALIAS"
        fi
    fi
    echo -e "  ${GREEN}✓ Aliases installed.${NC}"
fi

# 2. Optimize history and PATH in ~/.bashrc
echo -e "Tuning ~/.bashrc settings..."

# Backup bashrc if not backed up yet
if [ ! -f "${BASHRC}.bak" ]; then
    cp "$BASHRC" "${BASHRC}.bak"
fi

# History tuning snippet
HIST_CONFIG='
# --- UBUNTU DEV ENVIRONMENT SETTINGS ---
export HISTSIZE=50000
export HISTFILESIZE=50000
export HISTCONTROL=ignoreboth:erasedups
export HISTTIMEFORMAT="%Y-%m-%d %H:%M:%S "
shopt -s histappend

# Ensure ~/.local/bin is in PATH
if [ -d "$HOME/.local/bin" ] && [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    export PATH="$HOME/.local/bin:$PATH"
fi
'

if ! grep -q "UBUNTU DEV ENVIRONMENT SETTINGS" "$BASHRC"; then
    echo "$HIST_CONFIG" >> "$BASHRC"
    echo -e "  ${GREEN}✓ Added expanded history (50,000 limit) and PATH settings to ~/.bashrc.${NC}"
else
    echo -e "  - History & PATH settings already configured in ~/.bashrc."
fi

echo -e "\n${GREEN}Shell tuning complete! Run 'source ~/.bashrc' or open a new terminal.${NC}\n"
