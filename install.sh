#!/bin/sh

# Current dir
DIR="$(dirname "$0")"

# Install udev rule to listen for power events
cp "$DIR/20-battery_swap_fix.rules" /etc/udev/rules.d/20-battery_swap_fix.rules

# Install script to set the 'charge_start_threshold'
cp "$DIR/battery_swap_fix.sh" /usr/libexec/battery_swap_fix.sh
chmod +x /usr/libexec/battery_swap_fix.sh

# Install service that watches start, shutdown and standby
if command -v systemctl >/dev/null; then
	cp "$DIR/battery_swap_fix.service" /etc/systemd/system/battery_swap_fix.service

	systemctl enable battery_swap_fix.service
	systemctl start battery_swap_fix.service
elif command -v runit >/dev/null; then
	cp -R "$DIR/battery_swap_fix" /etc/sv/
	chmod +x /etc/sv/battery_swap_fix/run

	# Enable service
	if [ -d /var/service/ ]; then
		ln -fs /etc/sv/battery_swap_fix /var/service/
	else
		ln -fs /etc/sv/battery_swap_fix /etc/runit/runsvdir/default/
	fi
else
	echo Unsupported init system, you must manually configure battery_swap_fix.sh to autostart
fi
