#!/bin/sh

# Disable service
if command -v systemctl >/dev/null; then
	systemctl stop battery_swap_fix.service
	systemctl disable battery_swap_fix.service
else
	rm /var/service/battery_swap_fix
fi

rm /usr/libexec/battery_swap_fix.sh
rm -f /etc/systemd/system/battery_swap_fix.service
rm -rf /etc/sv/battery_swap_fix
rm /etc/udev/rules.d/20-battery_swap_fix.rules
