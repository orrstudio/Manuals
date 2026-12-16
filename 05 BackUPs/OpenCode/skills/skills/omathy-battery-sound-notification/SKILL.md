---
name: omathy-battery-sound-notification
description: Звуковые уведомления о зарядке батареи каждые 10% в Omarchy
---

# omathy-battery-sound-notification

Звуковые уведомления о зарядке батареи каждые 10% для десктопа Omarchy.

## Файлы

- Скрипт: `~/.config/omarchy/hooks/omathy-battery-sound-notification/omathy-battery-sound-notification`
- Сервис: `~/.config/systemd/user/omathy-battery-sound-notification.service` (включён, активен)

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
- Все звуковые файлы лежат в той же папке, что и скрипт (`~/.config/omarchy/hooks/omathy-battery-sound-notification/`), скрипт автономен и не зависит от пользовательских папок (`~/Music/...`)
- Отправляет события в Home Assistant через вебхук: `low_battery` при 20% заряда (включает реле), при 15% заряда (включает реле), а также при старте ПК если заряд < 50%; `full_battery` при 100% (для выключения реле) и при остановке ПК

## Установка

1. Создать папку `~/.config/omarchy/hooks/omathy-battery-sound-notification/`
2. Положить скрипт `omathy-battery-sound-notification` и сделать исполняемым (`chmod +x`)
3. Положить сервис `omathy-battery-sound-notification.service` в `~/.config/systemd/user/`
4. Выполнить:
   ```bash
   systemctl --user daemon-reload
   systemctl --user enable --now omathy-battery-sound-notification.service
   ```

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

## ИСПРАВЛЕНИЕ СЕРВИСНОГО ФАЙЛА (ОБЯЗАТЕЛЬНО)

В файле сервиса `~/.config/systemd/user/omathy-battery-sound-notification.service` нужно убрать строку `Wants=graphical-session.target` из секции `[Unit]`.

Она вызывала проблемы при загрузке системы: после ввода пароля от шифрования система пыталась активировать `graphical-session.target` и зависала, не загружаясь дальше.

**Было:**
```ini
[Unit]
Description=Omathy Battery Sound Notifications (every 10%)
After=graphical-session.target
Wants=graphical-session.target
```

**Стало:**
```ini
[Unit]
Description=Omathy Battery Sound Notifications (every 10%)
After=graphical-session.target
```

Оставить только `After=graphical-session.target` — это говорит systemd запускать сервис после графической сессии, но не пытаться активировать её самостоятельно.

## Зеркалирование в бэкап Omarchy

Все файлы функции бэкапятся в `~/GitHub/Manuals/05 BackUPs/omarchy/` по полному пути,
как если бы папка `omarchy` была корневой:

- Скрипт: `~/GitHub/Manuals/05 BackUPs/omarchy/.config/omarchy/hooks/omathy-battery-sound-notification/omathy-battery-sound-notification`
- Сервис: `~/GitHub/Manuals/05 BackUPs/omarchy/.config/systemd/user/omathy-battery-sound-notification.service`

При зеркалировании не создавать сокращённые пути (например, без `.config/...`),
все вложенности должны повторять структуру рабочей директории.