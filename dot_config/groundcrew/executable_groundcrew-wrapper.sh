#!/bin/sh
# On a Mac, launchd runs this script to start the groundcrew daemon. The script
# also sends a Pushover alert when config.toml is invalid. On Linux,
# groundcrew.service starts the daemon and groundcrew-failed.service sends the
# alert.

# The env file contains the Pushover secrets. They aren't in the plist because
# every user can read a plist, and only the owner can read a 0600 file.
set -a
[ -f "$HOME/.config/groundcrew/env" ] && . "$HOME/.config/groundcrew/env"
set +a

# launchd's default PATH has only the system directories, so add the mise,
# Homebrew, and user directories. Every Claude session inherits this new PATH.
export PATH="$HOME/.local/share/mise/shims:$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"

# launchd sends SIGTERM only to this script. Without the trap, the script exits
# and the daemon keeps running. The next time launchd runs the script, the
# script starts a second daemon.
groundcrew daemon &
pid=$!
trap 'kill -TERM "$pid"' TERM
wait "$pid"
status=$?
# SIGTERM interrupts the `wait` command, so call `wait` again until the daemon
# has exited.
while kill -0 "$pid" 2>/dev/null; do
    wait "$pid"
    status=$?
done

# Status 78 means config.toml is invalid. launchd restarts the job after any
# failure, so exit 0 to keep it stopped until someone fixes the file.
if [ "$status" = 78 ]; then
    "$HOME/Projects/groundcrew/contrib/notify-pushover" "groundcrew stopped" \
        "$(tail -n 3 "$HOME/Library/Logs/groundcrew.log")"
    exit 0
fi
exit "$status"
