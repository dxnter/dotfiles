SHELL = /bin/bash
export DOTFILES_DIR := $(CURDIR)
export XDG_CONFIG_HOME = $(HOME)/.config

setup:
		./system/setup.sh

brew:
		./system/installs/brew.sh && ./bin/config-sync --done brew

mise:
		./system/installs/mise.sh && ./bin/config-sync --done mise

backup:
		./system/backup.sh

ssh:
		./system/set_github_ssh_key.sh

links:
		./system/create_symlinks.sh

unlink:
		./system/remove_symlinks.sh

prefs:
		./system/preferences/main.sh && ./bin/config-sync --done prefs

vscode:
		./system/installs/vscode.sh && ./bin/config-sync --done vscode

dev-sync:
		./system/installs/dev_sync.sh && ./bin/config-sync --done jobs

config-sync:
		./system/installs/config_sync.sh && ./bin/config-sync --done jobs

.PHONY: setup brew mise backup ssh links unlink prefs vscode dev-sync config-sync
