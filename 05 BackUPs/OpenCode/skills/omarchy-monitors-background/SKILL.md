---
name: omarchy-monitors-background
description: Разные обои на разных мониторах в Omarchy через awww (встроенный фон Omarchy рисует одну картинку на всех экранах).
---

# omarchy-monitors-background

Встроенный плагин `omarchy.background` рисует одну картинку на все мониторы. Для разных фонов служит `awww` (замена `swww`; `hyprpaper` в этом окружении не работает).

## Настройка

1. Проверить мониторы: `hyprctl monitors all` (здесь `HDMI-A-1`, `eDP-1`, `DP-2`).
2. Отключить встроенный фон: `omarchy plugin disable omarchy.background`; проверить: `omarchy plugin list | grep background`.
3. Убедиться, что установлен `awww` (`pacman -Qs awww`).
4. Скрипт `~/.config/hypr/swww-start.sh` (исполняемый; имя оставлено от swww, внутри команды awww):

```bash
#!/bin/bash
awww-daemon &
sleep 2
awww img /home/orr/.config/omarchy/themes/orr/backgrounds/Orr_1960x1103.jpg --outputs DP-2 --transition-type outer --transition-duration 1
awww img /home/orr/.config/omarchy/themes/orr/backgrounds/5-leaves.jpg --outputs eDP-1 --transition-type outer --transition-duration 1
awww img /home/orr/.config/omarchy/themes/orr/backgrounds/derrick-cooper.jpg --outputs HDMI-A-1 --transition-type outer --transition-duration 1
```

5. Автозапуск: в `~/.config/hypr/autostart.lua` строка `o.launch_on_start("/home/orr/.config/hypr/swww-start.sh")`.
6. Применить: `omarchy-restart-hyprctl`.

## Проверка

```bash
awww query          # какая картинка на каком мониторе
pgrep -a awww-daemon
omarchy plugin list | grep background   # disabled
```
