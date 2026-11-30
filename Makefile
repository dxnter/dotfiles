SHELL = /bin/bash
export DOTFILES_DIR := $(CURDIR)
export XDG_CONFIG_HOME = $(HOME)/.config

setup:
		./system/setup.sh

brew:
		./system/installs/brew.sh

mise:
		./system/installs/mise.sh

backup:
		./system/backup.sh

ssh:
		./system/set_github_ssh_key.sh

links:
		./system/create_symlinks.sh

unlink:
		./system/remove_symlinks.sh

prefs:
		./system/preferences/main.sh

vscode:
		./system/installs/vscode.sh

dev-sync:
		./system/installs/dev_sync.sh

.PHONY: setup brew mise backup ssh links unlink prefs vscode dev-sync
