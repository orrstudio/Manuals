---
name: omathy-keyboard-layout-notification
description: Звуковые уведомления о смене раскладки клавиатуры в Omarchy (хук + systemd-сервис).
---

# omathy-keyboard-layout-notification

## Файлы

- Скрипт: `~/.config/omarchy/hooks/omathy-keyboard-layout-notification/omathy-keyboard-layout-notification`
- Звуки там же: `EN.mp3`, `RU.mp3`, `AZ.mp3`
- Сервис: `~/.config/systemd/user/omathy-keyboard-layout-notification.service`
- Бэкап: `~/GitHub/Manuals/05 BackUPs/omarchy/.config/omarchy/hooks/omathy-keyboard-layout-notification/` и `.../omarchy/.config/systemd/user/`

## Поведение

- Требуется `socat`; слушает Unix-сокет Hyprland `$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock`, событие `activelayout>>клавиатура,раскладка` (без опроса `hyprctl` и `sleep`).
- Игнорирует служебные клавиатуры (`hl-virtual-keyboard*`, `power-button*`, `sleep-button*`, `lid-switch*`, `video-bus*`, `*-wmi-hotkeys*`, `*-wireless-radio-control*`).
- Дедупликация по последней озвученной раскладке (события от нескольких клавиатур подряд).
- Звук + state-файл + уведомление Omarchy: заголовок — полное название языка, текст — код.

| Раскладка | Звук | Заголовок | Текст |
|---|---|---|---|
| us | `EN.mp3` | English | US |
| ru | `RU.mp3` | Russian | RU |
| az | `AZ.mp3` | Azerbaijani | AZ |

## Установка

```bash
chmod +x ~/.config/omarchy/hooks/omathy-keyboard-layout-notification/omathy-keyboard-layout-notification
systemctl --user daemon-reload
systemctl --user enable --now omathy-keyboard-layout-notification.service
```

Правило `Wants=graphical-session.target` — см. `~/.agents/AGENTS.md` (только `After=`).
