#!/bin/bash

# 0=Power, 1=Battery
CHOICE=0
SWAP_THRESHOLD=5

if [ "$#" -eq 0 ]; then
	CHOICE=1

	for ps in /sys/class/power_supply/*; do
		if [ "$(cat "$ps/type" 2>/dev/null)" = "Mains" ] && [ "$(cat "$ps/online" 2>/dev/null)" = "1" ]; then
			CHOICE=0
		fi
	done

elif [ "$1" == "1" ]; then
	CHOICE=1
else
	CHOICE=0
fi

# Set the threshold
NEW_THRESHOLD=0
if [ "$CHOICE" -eq 0 ]; then
	echo "Battery-Swap-Fix: Charging Mode"
	NEW_THRESHOLD=0
else
	echo "Battery-Swap-Fix: Battery Swap Mode"
	NEW_THRESHOLD=$SWAP_THRESHOLD
fi

# Apply threshold to all batteries
for BAT in /sys/class/power_supply/BAT*; do
	echo "$NEW_THRESHOLD" > "$BAT"/charge_start_threshold
done
