---
name: omathy-battery-notifications
description: Звуковые уведомления о зарядке батареи каждые 10% в Omarchy (плагин + systemd-сервис).
---

# omathy-battery-notifications

## Файлы

- Плагин: `~/.config/omarchy/plugins/io.github.orrstudio.battery-notifications/`
  - `manifest.json`, `BatteryNotifications.qml` (виджет бара, создаёт сервис), `battery-daemon.sh` (демон: звуки, нотификации, вебхуки), `sounds/`
- Сервис: `~/.config/systemd/user/omathy-battery-notifications.service`
- Бэкап: `~/GitHub/Manuals/05 BackUPs/omarchy/.config/omarchy/plugins/io.github.orrstudio.battery-notifications/` и `.../omarchy/.config/systemd/user/omathy-battery-notifications.service`

## Поведение

- Проверяет заряд через UPower каждые 30 секунд; при старте и смене статуса перечитывает реальный заряд.
- Пороги: 90, 80, 70, 60, 50, 40 (бип `low-battery-sound.mp3`), 30 (`low_battery-30.mp3`), 20 (`low_battery-20.mp3`), 15 (`low-battery-say.mp3`).
- Звуки: старт зарядки (`charging_activated.mp3`), полная зарядка (`battery_fully_charged.mp3`).
- Пропущенные пороги озвучиваются подряд; в нотификации реальный процент и время с прошлого порога.
- Вебхуки Home Assistant (URL в `battery-daemon.sh`): `low_battery` — при 20%, 15% и при включении ПК с зарядом < 50%; `full_battery` — при 100% и при выключении/остановке ПК.
- Правило `Wants=graphical-session.target` — см. `~/.agents/AGENTS.md` (только `After=`).

## Проверка

```bash
systemctl --user status omathy-battery-notifications.service --no-pager
grep -n "Wants=graphical-session.target" ~/.config/systemd/user/*.service
```
