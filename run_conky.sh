#!/bin/sh

cd "$HOME/.conky" || exit 1

# Export .env assignments so the widgets can read them.
if [ -f ./.env ]; then
	set -a
	. ./.env
	set +a
fi

# Try to start all widgets, even if one fails.
conky -c "network_panel.conf"
conky -c "process_panel.conf"
conky -c "system_info.conf"
