#!/bin/bash

# omathy:summary=Звуковые уведомления о зарядке батареи каждые 10%
# omathy:hidden=true

set -uo pipefail

BATTERY="/org/freedesktop/UPower/devices/battery_BAT0"
STATE_FILE="${XDG_STATE_HOME:-$HOME/.local/state}/omathy/omathy-battery-notifications.state"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SOUND_BIP="$SCRIPT_DIR/sounds/low-battery-sound.mp3"
SOUND_30="$SCRIPT_DIR/sounds/low_battery-30.mp3"
SOUND_20="$SCRIPT_DIR/sounds/low_battery-20.mp3"
SOUND_10="$SCRIPT_DIR/sounds/low-battery-say.mp3"
SOUND_CHARGING="$SCRIPT_DIR/sounds/charging_activated.mp3"
SOUND_FULL="$SCRIPT_DIR/sounds/battery_fully_charged.mp3"

WEBHOOK_URL="http://192.168.10.20:8123/api/webhook/-ofUDDWp6KMwJRsjwMlO2d02-"

mkdir -p "$(dirname "$STATE_FILE")"

play_sound() {
  local file="$1"
  if [[ -f $file ]] && command -v pw-play >/dev/null 2>&1; then
    pw-play "$file" >/dev/null 2>&1 &
  fi
}

notify() {
  local title="$1" body="$2" icon="$3"
  if command -v omarchy-notification-send >/dev/null 2>&1; then
    omarchy-notification-send -g "󰁹" -u normal -i "$icon" -t 10000 "$title" "$body" >/dev/null 2>&1 &
  fi
}

send_event() {
  local event="$1"
  curl -X POST -H "Content-Type: application/json" \
    -d "{\"event\":\"$event\",\"percentage\":$pct}" \
    "$WEBHOOK_URL" \
    >/dev/null 2>&1 &
}

is_full() {
  local s="${1,,}"
  [[ "$s" == "full" || "$s" == "fully-charged" ]]
}

write_state() {
  local pct="$1" time="$2" status="$3" charge_start="$4" decile_time="$5"
  {
    echo "$pct"
    echo "$time"
    echo "$status"
    echo "$charge_start"
    echo "$decile_time"
  } > "$STATE_FILE"
}

on_exit() {
  pct=100
  send_event "full_battery"
}

trap on_exit EXIT TERM INT

current_pct=$(upower -i "$BATTERY" 2>/dev/null | awk '/percentage/ { print int($2); exit }')
[[ -z $current_pct ]] && current_pct=0
current_status=$(upower -i "$BATTERY" 2>/dev/null | awk '/state/ { print $2; exit }')
[[ -z $current_status ]] && current_status="Unknown"
current_time=$(date +%s)

if [[ "${current_status,,}" == "charging" ]]; then
  charge_start_time=$current_time
else
  charge_start_time=0
fi

write_state "$current_pct" "$current_time" "$current_status" "$charge_start_time" "$current_time"

if (( current_pct < 50 )); then
  pct=$current_pct
  send_event "low_battery"
fi

while true; do
  pct=$(upower -i "$BATTERY" 2>/dev/null | awk '/percentage/ { print int($2); exit }')
  [[ -z $pct ]] && pct=0
  status=$(upower -i "$BATTERY" 2>/dev/null | awk '/state/ { print $2; exit }')
  current_time=$(date +%s)

  last_pct=$(head -1 "$STATE_FILE" 2>/dev/null || echo 0)
  last_time=$(sed -n '2p' "$STATE_FILE" 2>/dev/null || echo 0)
  last_status=$(sed -n '3p' "$STATE_FILE" 2>/dev/null || echo "Unknown")
  charge_start_time=$(sed -n '4p' "$STATE_FILE" 2>/dev/null || echo 0)
  last_decile_time=$(sed -n '5p' "$STATE_FILE" 2>/dev/null || echo 0)

  if [[ "${status,,}" == "charging" && "${last_status,,}" != "charging" ]]; then
    play_sound "$SOUND_CHARGING"
    notify "Батарея" "Зарядка началась" battery-good-charging
    charge_start_time=$current_time
    last_pct=$pct
    write_state "$last_pct" "$current_time" "$status" "$charge_start_time" "$last_decile_time"
    last_status="$status"
  fi

  if (( pct == 100 )) && is_full "${status}" && ! is_full "${last_status}"; then
    if (( charge_start_time > 0 )); then
      charge_minutes=$(( (current_time - charge_start_time) / 60 ))
    else
      charge_minutes=0
    fi
    play_sound "$SOUND_FULL"
    notify "Батарея" "Полностью зарядилась. Заряжалась ${charge_minutes} минут." battery-full-charged
    send_event "full_battery"
    last_pct=$pct
    write_state "$last_pct" "$current_time" "$status" "$charge_start_time" "$last_decile_time"
    last_status="$status"
  fi

  if [[ "${status,,}" != "${last_status,,}" ]]; then
    last_pct=$pct
    write_state "$last_pct" "$current_time" "$status" "$charge_start_time" "$last_decile_time"
  fi

  if ! is_full "${status}" && [[ "${status,,}" != "charging" ]]; then
    for threshold in 90 80 70 60 50 40 30 20 15; do
      if (( last_pct > threshold && pct <= threshold )); then
        minutes=$(( (current_time - last_decile_time) / 60 ))
        case "$threshold" in
          30) play_sound "$SOUND_30"; notify "Батарея" "Осталось ${pct}% заряда. Прошло ${minutes} минут с предыдущей десятки." battery-low ;;
          20) play_sound "$SOUND_20"; send_event "low_battery"; notify "Батарея" "Осталось ${pct}% заряда. Прошло ${minutes} минут с предыдущей десятки." battery-low ;;
          15) play_sound "$SOUND_10"; send_event "low_battery"; notify "Батарея" "Осталось ${pct}% заряда. Прошло ${minutes} минут с предыдущей десятки." battery-caution ;;
          *)  play_sound "$SOUND_BIP";  notify "Батарея" "Осталось ${pct}% заряда. Прошло ${minutes} минут с предыдущей десятки." battery-low ;;
        esac
        last_pct=$pct
        last_time=$current_time
        last_decile_time=$current_time
        write_state "$last_pct" "$last_time" "$status" "$charge_start_time" "$last_decile_time"
      fi
    done
  fi

  if (( pct != last_pct )); then
    write_state "$pct" "$current_time" "$status" "$charge_start_time" "$last_decile_time"
  fi

  sleep 30
done
