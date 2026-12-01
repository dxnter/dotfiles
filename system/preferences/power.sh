#!/usr/bin/env bash

cd "$(dirname "${BASH_SOURCE[0]}")" \
    && . "../utils.sh"

# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

print_info "• Power"

# Agents keep the system awake on their own (T3 Code holds a caffeinate
# assertion while one runs), but not the display. A laptop on the charger
# never sleeps so agents can run with the screen dark; on battery it still
# sleeps eventually. Closing the lid sleeps a laptop regardless.
#
# On battery an Apple silicon laptop sleeps within seconds of the display
# turning off, whatever `sleep` says, so `displaysleep` is the real idle
# timeout there. `lessbright 0` stops the display dimming the moment the
# charger comes out, which read as the Mac getting ready to sleep.

if pmset -g batt | grep -q "InternalBattery"; then
    execute "sudo pmset -c displaysleep 30 sleep 0" \
        "On the charger: display off after 30 minutes, never sleep the system"

    execute "sudo pmset -b displaysleep 20 sleep 30 lessbright 0" \
        "On battery: display off after 20 minutes, sleep after 30, no dimming"
else
    execute "sudo pmset -a displaysleep 0 sleep 0" \
        "Never turn the display off or sleep the system"
fi

execute "defaults -currentHost write com.apple.screensaver idleTime -int 0" \
    "Never start the screen saver"
