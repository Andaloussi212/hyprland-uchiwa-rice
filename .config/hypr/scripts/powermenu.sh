#!/usr/bin/env bash

options=" Verrouiller\n Déconnexion\n Redémarrer\n Éteindre"

chosen=$(echo -e "$options" | rofi -dmenu -i -p "Power" -theme ~/.config/rofi/powermenu.rasi)

case "$chosen" in
    " Verrouiller")
        hyprlock
        ;;
    " Déconnexion")
        hyprctl dispatch exit
        ;;
    " Redémarrer")
        systemctl reboot
        ;;
    " Éteindre")
        systemctl poweroff
        ;;
esac
