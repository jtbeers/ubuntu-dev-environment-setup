# 💻 Ubuntu Dev Environment Setup

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Ubuntu: 24.04 LTS](https://img.shields.io/badge/Ubuntu-24.04%20LTS-orange.svg)](https://ubuntu.com/)

Automated developer workstation setup, shell environment tuning, and CLI tooling bootstrapper for **Ubuntu Linux**.

---

## 📌 What's Included

1. **🛠️ Dev Tools Installer (`scripts/setup-dev-tools.sh`)**:
   - Installs essential packages: `build-essential`, `curl`, `wget`, `git`, `python3-pip`, `python3-venv`, `jq`, `htop`, `tree`.
   - Modern CLI productivity search tools: `ripgrep` (`rg`), `fd-find` (`fd`), `fzf`, `fastfetch`.
   - Official **GitHub CLI (`gh`)** from GitHub's APT repository.

2. **🐚 Shell Tuner (`scripts/tune-shell.sh`)**:
   - Configures `~/.bashrc` with 50,000 history entries, timestamps, and deduplication (`erasedups`).
   - Adds custom aliases (`ll`, `ports`, `myip`, `gs`, `gl`, `sysclean`, `sysmonitor`).
   - Resolves `~/.local/bin` in system `$PATH`.

3. **⚙️ Git Bootstrapper (`scripts/git-setup.sh`)**:
   - Default branch configuration (`main`).
   - Auto-prune on fetch, rebase preferences, colorful terminal UI.

---

## 🛠️ Quick Start

```bash
cd ~/dev/ubuntu-dev-environment-setup
chmod +x install.sh scripts/*.sh
./install.sh
```

Or run individual steps using `make`:

```bash
make tools   # Install dev CLI tools
make shell   # Tune bash environment & aliases
make git     # Set up global Git preferences
```

---

## 📄 License

Distributed under the [MIT License](LICENSE).
