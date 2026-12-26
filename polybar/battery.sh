#!/usr/bin/env bash
set -euo pipefail

bat=""
for b in /sys/class/power_supply/BAT*; do
  if [ -d "$b" ]; then
    bat="$b"
    break
  fi
done

if [ -z "$bat" ]; then
  echo "N/A"
  exit 0
fi

status=$(cat "$bat/status" 2>/dev/null || echo "Unknown")
capacity=$(cat "$bat/capacity" 2>/dev/null || echo "")

# Compute precise percentage like i3status: energy_now / energy_full * 100
pct=""
if [ -r "$bat/energy_now" ] && [ -r "$bat/energy_full" ]; then
  now=$(cat "$bat/energy_now")
  full=$(cat "$bat/energy_full")
  if [ "${full:-0}" -gt 0 ]; then
    pct=$(awk -v n="$now" -v f="$full" 'BEGIN { printf "%.2f", (n/f)*100 }')
  fi
elif [ -r "$bat/charge_now" ] && [ -r "$bat/charge_full" ]; then
  now=$(cat "$bat/charge_now")
  full=$(cat "$bat/charge_full")
  if [ "${full:-0}" -gt 0 ]; then
    pct=$(awk -v n="$now" -v f="$full" 'BEGIN { printf "%.2f", (n/f)*100 }')
  fi
fi

# Fallback to integer capacity
if [ -z "$pct" ]; then
  if [ -n "$capacity" ]; then
    pct=$(awk -v c="$capacity" 'BEGIN { printf "%.2f", c }')
  else
    pct="0.00"
  fi
fi

# Battery icon selection (commented out)
# icon=""
# # Determine icon by integer part
# int_pct=${pct%.*}
# if [ "$int_pct" -ge 90 ]; then
#   icon=""
# elif [ "$int_pct" -ge 65 ]; then
#   icon=""
# elif [ "$int_pct" -ge 40 ]; then
#   icon=""
# elif [ "$int_pct" -ge 15 ]; then
#   icon=""
# else
#   icon=""
# fi

case "$status" in
  Charging)
    # echo " $icon ${pct}%"
    echo "${pct}%"
    ;;
  Full)
    # echo " ${pct}%"
    echo "${pct}%"
    ;;
  Discharging|"Not charging")
    # echo "$icon ${pct}%"
    echo "${pct}%"
    ;;
  *)
    # echo "$icon ${pct}%"
    echo "${pct}%"
    ;;
esac
