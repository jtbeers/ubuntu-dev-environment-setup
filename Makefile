.PHONY: all install tools shell git help

all: help

install:
	@chmod +x install.sh scripts/*.sh
	@./install.sh

tools:
	@./scripts/setup-dev-tools.sh

shell:
	@./scripts/tune-shell.sh

git:
	@./scripts/git-setup.sh

help:
	@echo "ubuntu-dev-environment-setup Makefile commands:"
	@echo "  make install - Run complete developer environment setup"
	@echo "  make tools   - Install dev CLI tools (gh, ripgrep, fzf, jq, etc.)"
	@echo "  make shell   - Tune bashrc, history size, and install custom aliases"
	@echo "  make git     - Set up global Git preferences"
