#!/usr/bin/env bash

cd "$(dirname "${BASH_SOURCE[0]}")" \
    && . "../utils.sh"

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

print_info "• Power"

# Agents keep the system awake on their own (T3 Code holds a caffeinate
# assertion while one runs), but not the display. A laptop on the charger
# never sleeps so agents can run with the screen dark; on battery it still
# sleeps eventually. Closing the lid sleeps a laptop regardless.

if pmset -g batt | grep -q "InternalBattery"; then
    execute "sudo pmset -c displaysleep 30 sleep 0" \
        "On the charger: display off after 30 minutes, never sleep the system"

    execute "sudo pmset -b displaysleep 10 sleep 20" \
        "On battery: display off after 10 minutes, sleep after 20"
else
    execute "sudo pmset -a displaysleep 0 sleep 0" \
        "Never turn the display off or sleep the system"
fi

execute "defaults -currentHost write com.apple.screensaver idleTime -int 0" \
    "Never start the screen saver"
