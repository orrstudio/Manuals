---
name: omathy-battery-notifications
description: Звуковые уведомления о зарядке батареи каждые 10% в Omarchy (плагин)
---

# omathy-battery-notifications

Звуковые уведомления о зарядке батареи для десктопа Omarchy. Реализовано как плагин Omarchy с виджетом для бара и systemd-сервисом для фонового démone.

## Файлы

- Плагин: `~/.config/omarchy/plugins/io.github.orrstudio.battery-notifications/`
  - `manifest.json` — метаданные плагина
  - `BatteryNotifications.qml` — виджет для бара, при запуске создаёт systemd-сервис
  - `battery-daemon.sh` — фоновый démon: звуки, нотификации, вебхуки Home Assistant
  - `sounds/` — звуковые файлы
- Сервис: `~/.config/systemd/user/omathy-battery-notifications.service` (создаётся плагином при первом запуске)

## Что делает

- Следит за зарядом батареи через UPower (тот же источник, что и бар Omarchy)
- Проверяет каждые 30 секунд
- При каждом запуске и при любом изменении статуса батареи считывает текущий заряд в реальности, чтобы не было рассинхрона с файлом состояния
- Срабатывает на точных планках 90, 80, 70, 60, 50, 40, 30, 20, 15% (когда заряд пересёк планку вниз, а не на диапазон)
- Проигрывает звук бипа (`low-battery-sound.mp3`) на планках 90, 80, 70, 60, 50, 40%
- Проигрывает предупреждающий звук на 30% (`low_battery-30.mp3`), 20% (`low_battery-20.mp3`), 15% (`low-battery-say.mp3`)
- Проигрывает звук при начале зарядки (`charging_activated.mp3`) и полной зарядке (`battery_fully_charged.mp3`)
- Если заряд просел сразу на несколько десятков между проверками — проигрывает звуки для всех пропущенных планок подряд
- В нотификации показывается реальный процент заряда (например, "Осталось 79% заряда") и сколько минут прошло с предыдущей планки
- При полной зарядке (100% и статус full/fully-charged) уведомление: "Полностью зарядилась. Заряжалась X минут."
- Отправляет системные нотификации Omarchy вместе со звуком
- При включении компьютера: если заряд батареи меньше 50%, отправляет вебхук `low_battery` с текущим процентом (включает реле); если 50% и выше — не отправляет ничего
- При выключении/остановке компьютера: отправляет вебхук `full_battery` с 100% (выключает реле)
- Все звуковые файлы лежат в папке плагина (`~/.config/omarchy/plugins/io.github.orrstudio.battery-notifications/sounds/`)

## Установка

Плагин устанавливается через плагин-менеджер Omarchy. При первом запуске плагин сам создаёт systemd-сервис `omathy-battery-notifications.service` в `~/.config/systemd/user/` и запускает его.

## Отправка событий в Home Assistant

При каждом срабатывании новой десятки скрипт отправляет POST-запрос на вебхук Home Assistant:

```
curl -X POST -H "Content-Type: application/json" \
  -d "{\"event\":\"$event\",\"percentage\":$pct}" \
  "http://192.168.10.20:8123/api/webhook/-ofUDDWp6KMwJRsjwMlO2d02-"
```

События:
- `low_battery` — при достижении 20% заряда, при достижении 15% заряда, а также при включении компьютера если заряд батареи меньше 50% (Home Assistant должен включить реле зарядки)
- `full_battery` — при достижении 100% заряда, а также при выключении/остановке компьютера (Home Assistant должен выключить реле зарядки)

## Бэкап

Файлы подлежат бэкапу через скилл `omarchy-backup`.

## Зеркалирование в бэкап Omarchy

Все файлы функции бэкапятся в `~/GitHub/Manuals/05 BackUPs/omarchy/` по полному пути,
как если бы папка `omarchy` была корневой:

- Плагин: `~/GitHub/Manuals/05 BackUPs/omarchy/.config/omarchy/plugins/io.github.orrstudio.battery-notifications/`
- Сервис: `~/GitHub/Manuals/05 BackUPs/omarchy/.config/systemd/user/omathy-battery-notifications.service`

При зеркалировании не создавать сокращённые пути (например, без `.config/...`),
все вложенности должны повторять структуру рабочей директории.

## ИСПРАВЛЕНИЕ СЕРВИСНОГО ФАЙЛА (ОБЯЗАТЕЛЬНО)

В файле сервиса `~/.config/systemd/user/omathy-battery-notifications.service` НЕ должно быть строки `Wants=graphical-session.target` из секции `[Unit]`.

Она вызывала проблемы при загрузке системы: после ввода пароля от шифрования система зависала, потому что сервис пытался активировать `graphical-session.target` раньше времени.

**Правильно:**
```ini
[Unit]
Description=Battery Sound Notifications (every 30s)
After=graphical-session.target
```

Оставить только `After=graphical-session.target` — это порядок запуска, не активация.

Проверка после установки или правки:
```bash
grep -n "Wants=graphical-session.target" ~/.config/systemd/user/*.service
```
Команда должна ничего не вывести.
