#!/bin/bash
# Запуск awww-daemon (замена swww) и применение разных фона на каждый монитор
awww-daemon &
sleep 2
awww img /home/orr/.config/omarchy/themes/orr/backgrounds/Orr_1960x1103.jpg --outputs DP-2 --transition-type outer --transition-duration 1
awww img /home/orr/.config/omarchy/themes/orr/backgrounds/5-leaves.jpg --outputs eDP-1 --transition-type outer --transition-duration 1
awww img /home/orr/.config/omarchy/themes/orr/backgrounds/derrick-cooper.jpg --outputs HDMI-A-1 --transition-type outer --transition-duration 1
