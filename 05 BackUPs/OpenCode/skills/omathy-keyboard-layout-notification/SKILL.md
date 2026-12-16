---
name: omathy-keyboard-layout-notification
description: Звуковые уведомления о смене раскладки клавиатуры в Omarchy
---

# omathy-keyboard-layout-notification

Звуковые уведомления о смене раскладки клавиатуры для десктопа Omarchy.

## Файлы

- Скрипт: `~/.config/omarchy/hooks/omathy-keyboard-layout-notification/omathy-keyboard-layout-notification`
- Сервис: `~/.config/systemd/user/omathy-keyboard-layout-notification.service` (включён, активен)

## Что делает

- Следит за сменой раскладки клавиатуры через `hyprctl devices | grep "active keymap:"` каждую секунду
- При смене раскладки воспроизводит соответствующий звуковой файл
- Показывает системное уведомление Omarchy с полным названием языка в заголовке и кратким названием в тексте

## Звуки и языки

Звуковые файлы лежат в той же папке, что и скрипт: `~/.config/omarchy/hooks/omathy-keyboard-layout-notification/`

| Раскладка | Звуковой файл | Заголовок уведомления | Текст уведомления |
|-----------|---------------|-----------------------|-------------------|
| us (English) | `EN.mp3` | English | US |
| ru (Russian) | `RU.mp3` | Russian | RU |
| az (Azerbaijani) | `AZ.mp3` | Azerbaijani | AZ |

## Установка

1. Создать папку `~/.config/omarchy/hooks/omathy-keyboard-layout-notification/`
2. Положить скрипт `omathy-keyboard-layout-notification` и сделать исполняемым (`chmod +x`)
3. Положить звуковые файлы `EN.mp3`, `RU.mp3`, `AZ.mp3` в папку плагина `~/.config/omarchy/hooks/omathy-keyboard-layout-notification/`
4. Положить сервис `omathy-keyboard-layout-notification.service` в `~/.config/systemd/user/`
4. Выполнить:
   ```bash
   systemctl --user daemon-reload
   systemctl --user enable --now omathy-keyboard-layout-notification.service
   ```

## Известные проблемы и исправления

- В цикле `while` блок `case` изначально использовал несуществующие переменные `$SOUND_US`, `$SOUND_RU`, `$SOUND_AZ`, хотя звуковые пути хранятся в ассоциативном массиве `LAYOUT_SOUND`. Скрипт запущен с `set -uo pipefail` (опция `u`), поэтому при первой же смене раскладки он падал с ошибкой «переменная не задана», и systemd перезапускал его по кругу.
- Исправлено: заменены `$SOUND_US` → `${LAYOUT_SOUND[us]}`, `$SOUND_RU` → `${LAYOUT_SOUND[ru]}`, `$SOUND_AZ` → `${LAYOUT_SOUND[az]}`.

## Бэкап

Файлы подлежат бэкапу через скилл `omarchy-backup` в папку `~/GitHub/Manuals/05 BackUPs/omarchy/.config/omarchy/hooks/omathy-keyboard-layout-notification/` и `~/GitHub/Manuals/05 BackUPs/omarchy/.config/systemd/user/`.

## Зеркалирование в бэкап Omarchy

Все файлы функции бэкапятся в `~/GitHub/Manuals/05 BackUPs/omarchy/` по полному пути, как если бы папка `omarchy` была корневой.