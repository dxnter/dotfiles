#!/usr/bin/env bash

cd "$(dirname "${BASH_SOURCE[0]}")" \
    && . "../utils.sh"

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

# Runs bin/dev-sync once a day and at login. launchd runs a missed calendar
# job when the Mac wakes, so a Mac that slept through it catches up on its own.

DOTFILES_DIR="${DOTFILES_DIR:-$(cd ../.. && pwd)}"

declare -r LABEL="local.dotfiles.dev-sync"
declare -r PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
declare -r LOG_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/dev-sync"

main() {

    print_info "• dev-sync"

    # A work Mac never holds personal repositories.
    if is_work_mac; then
        print_success "Skipped dev-sync on a work Mac"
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
        <string>$DOTFILES_DIR/bin/dev-sync</string>
    </array>
    <key>StartCalendarInterval</key>
    <dict>
        <key>Hour</key>
        <integer>9</integer>
        <key>Minute</key>
        <integer>30</integer>
    </dict>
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
        "Scheduled dev-sync daily at 09:30 and at login"
}

main
