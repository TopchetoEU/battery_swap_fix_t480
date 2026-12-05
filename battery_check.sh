#!/bin/sh

# Script to print the charge threshold values and the current capacity.

info() {
	printf \
		"%s: %-12.12s, capacity: %-10s, start: %-10s, stop: %s\n" \
		"$(basename "$1")" \
		"$(cat "$1/status")" \
		"$(cat "$1/capacity")" \
		"$(cat "$1/charge_start_threshold")" \
		"$(cat "$1/charge_stop_threshold")"
}

for bat in /sys/class/power_supply/BAT*; do
	info "$bat"
done
