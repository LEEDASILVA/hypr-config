#!/bin/sh
# power menu SUPER+X

pkill -x wofi && exit 0

menu() {
    prompt=$1; shift
    printf '%s\n' "$@" | wofi --dmenu --prompt "$prompt" --width 300 --height 270 --cache-file /dev/null
}

# asks before anything that closes your open apps, "No" by default
confirm() {
    [ "$(menu "$1?" "No" "Yes, $1")" = "Yes, $1" ]
}

choice=$(menu "Power" "  Lock" "  Sleep" "  Log out" "  Reboot" "  Shut down")
sleep 0.3   # let the menu disappear before the lock screen takes its screenshot

case $choice in
    *Lock)        loginctl lock-session ;;
    *Sleep)       systemctl suspend ;;      # hypridle locks the screen first
    *"Log out")   confirm "Log out"   && hyprctl dispatch 'hl.dsp.exit()' ;;
    *Reboot)      confirm "Reboot"    && systemctl reboot ;;
    *"Shut down") confirm "Shut down" && systemctl poweroff ;;
esac
exit 0
