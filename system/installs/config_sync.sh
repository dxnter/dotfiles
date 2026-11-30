#!/usr/bin/env bash

cd "$(dirname "${BASH_SOURCE[0]}")" \
    && . "../utils.sh"

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

# Runs bin/config-sync every 15 minutes and at login. launchd runs an interval
# missed during sleep when the Mac wakes, so a pushed change lands soon after.

DOTFILES_DIR="${DOTFILES_DIR:-$(cd ../.. && pwd)}"

declare -r LABEL="local.dotfiles.config-sync"
declare -r PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
declare -r LOG_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/config-sync"

main() {

    print_info "• config-sync"

    # Like dev-sync, for personal Macs only.
    if is_work_mac; then
        print_success "Skipped config-sync on a work Mac"
        return 0
    fi

    mkdir -p "$(dirname "$PLIST")" "$LOG_DIR"

    cat >"$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$LABEL</string>
    <key>ProgramArguments</key>
    <array>
        <string>$DOTFILES_DIR/bin/config-sync</string>
    </array>
    <key>StartInterval</key>
    <integer>900</integer>
    <key>RunAtLoad</key>
    <true/>
    <key>LowPriorityIO</key>
    <true/>
    <key>ProcessType</key>
    <string>Background</string>
    <key>StandardOutPath</key>
    <string>$LOG_DIR/launchd.log</string>
    <key>StandardErrorPath</key>
    <string>$LOG_DIR/launchd.log</string>
</dict>
</plist>
EOF

    launchctl bootout "gui/$(id -u)/$LABEL" &>/dev/null
    execute "launchctl bootstrap gui/$(id -u) \"$PLIST\"" \
        "Scheduled config-sync every 15 minutes and at login"
}

main
