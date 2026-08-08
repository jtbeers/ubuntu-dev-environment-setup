#!/usr/bin/env bash
# ==============================================================================
# ubuntu-dev-environment-setup Master Installer Script
# ==============================================================================

set -euo pipefail

BOLD='\033[1;36m'
GREEN='\033[1;32m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${BOLD}============================================================${NC}"
echo -e "${BOLD}       UBUNTU DEV ENVIRONMENT BOOTSTRAPPER & INSTALLER       ${NC}"
echo -e "${BOLD}============================================================${NC}\n"

chmod +x "$SCRIPT_DIR"/scripts/*.sh

echo -e "${BOLD}[Step 1/3] Installing Dev Tools & CLI Packages...${NC}"
"$SCRIPT_DIR"/scripts/setup-dev-tools.sh

echo -e "${BOLD}[Step 2/3] Tuning Shell Environment & Aliases...${NC}"
"$SCRIPT_DIR"/scripts/tune-shell.sh

echo -e "${BOLD}[Step 3/3] Setting Up Git Configuration...${NC}"
"$SCRIPT_DIR"/scripts/git-setup.sh "${1:-}" "${2:-}"

echo -e "${GREEN}============================================================${NC}"
echo -e "${GREEN} Developer environment setup complete!${NC}"
echo -e "${GREEN} Please restart your terminal or run: source ~/.bashrc${NC}"
echo -e "${GREEN}============================================================${NC}\n"
