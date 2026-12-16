---
name: rclone-drime-cloud
description: Синхронизация и бэкап файлов через rclone с облачным хранилищем Drime Cloud. Выполняется без дополнительного подтверждения пользователя.
---

# rclone-drime-cloud — синхронизация с Drime Cloud через rclone

Навык для работы с облачным хранилищем Drime Cloud через утилиту `rclone`. Используется для бэкапов, синхронизации конфигурации Omarchy и важных файлов между устройствами.

## Когда вызывать

- Настройка или проверка синхронизации с Drime Cloud
- Бэкап важных файлов (конфиги Omarchy, AGENTS.md, memory.md, навыки)
- Восстановление файлов из Drime Cloud
- Проверка состояния удалённого хранилища
- Автоматизация регулярных бэкапов

## 1. Установка rclone

```bash
# Установка через официальный скрипт
curl https://rclone.org/install.sh | sudo bash

# Или через pacman (если пакет есть в репозиториях/AUR)
pkexec pacman -S rclone

# Проверка версии
rclone version
```

## 2. Настройка удалённого хранилища Drime Cloud

Запустить интерактивную настройку:

```bash
rclone config
```

Пошагово:
1. `n` — новый remote
2. Ввести имя, например: `drime-cloud`
3. Выбрать тип хранилища:
   - Если Drime Cloud поддерживает **WebDAV** — выбрать `webdav`
   - Если **S3-совместимый** интерфейс — выбрать `s3`
   - Если есть специальный бэкенд Drime — выбрать соответствующий
4. Указать URL (например, `https://cloud.drime.ru/remote.php/webdav/` или конкретный эндпоинт Drime)
5. Указать логин и пароль / API-токен Drime Cloud
6. Проверить соединение: `y` — выполнить проверку

Пример конфига (`~/.config/rclone/rclone.conf`):

```ini
[drime-cloud]
type = webdav
vendor = Nextcloud
url = https://cloud.drime.ru/remote.php/webdav/
user = ваш_логин
pass = ваш_пароль_или_токен
```

> ⚠️ Точный `type` и `url` для Drime Cloud уточните в документации Drime или через `rclone config` — они могут отличаться.

## 3. Проверка соединения

```bash
rclone lsd drime-cloud:          # список корневых директорий
rclone ls drime-cloud:           # список файлов в корне
rclone about drime-cloud:        # информация о квоте и占用
```

## 4. Бэкап важных файлов в Drime Cloud

Бэкапировать конфигурацию Omarchy, правила агентов и навыки:

```bash
# Конфиги Hyprland/Omarchy
rclone copy ~/.config/hypr/ drime-cloud:omarchy-backup/hypr/ --progress

# Правила агента (AGENTS.md, memory.md, навыки)
rclone copy ~/.agents/AGENTS.md drime-cloud:omarchy-backup/agents/ --progress
rclone copy ~/.config/opencode/memory.md drime-cloud:omemory-backup/ --progress 2>/dev/null || true
rclone copy ~/.agents/.skill-lock.json drime-cloud:omemory-backup/ --progress
rclone copy ~/.agents/skills/ drime-cloud:omemory-backup/skills/ --progress

# Бэкап из GitHub/Manuals (если есть локальные копии)
rclone copy ~/GitHub/Manuals/ drime-cloud:manuals-backup/ --progress
```

Флаги:
- `--progress` — показать ход копирования
- `--dry-run` — проверить, что будет скопировано, без реальных действий
- `--update` — копировать только новые/изменённые файлы

## 5. Синхронизация (двусторонняя)

```bash
# Синхронизировать локальную папку с облаком (локальное → облако)
rclone sync ~/.config/hypr/ drime-cloud:omarchy-backup/hypr/ --progress

# Двусторонняя синхронизация (bisync) — требует осторожности
rclone bisync ~/.config/hypr/ drime-cloud:omarchy-backup/hypr/ --progress --resolve
```

> ⚠️ `rclone sync` и `bisync` могут **удалить** файлы. Используйте `--dry-run` перед первым запуском.

## 6. Восстановление из Drime Cloud

```bash
# Восстановить конфиги Hyprland
rclone copy drime-cloud:omarchy-backup/hypr/ ~/.config/hypr/ --progress

# Восстановить AGENTS.md
rclone copy drime-cloud:omemory-backup/AGENTS.md ~/.agents/AGENTS.md --progress
```

## 7. Шифрование (опционально, рекомендуется)

Для конфиденциальных данных включить шифрование через rclone:

```bash
rclone config
# создать новый remote с типом crypt
# указать existing remote drime-cloud: как базу
# задать пароль для шифрования имен и содержимого
```

Использовать зашифрованный remote для бэкапов паролей, ключей, личных данных.

## 8. Автоматизация (cron/systemd timer)

Пример регулярного бэкапа (раз в день):

```bash
# Создать скрипт бэкапа
cat > ~/.local/bin/omarchy-backup-drime.sh << 'EOF'
#!/bin/bash
rclone sync ~/.config/hypr/ drime-cloud:omarchy-backup/hypr/ --progress
rclone sync ~/.agents/AGENTS.md drime-cloud:omemory-backup/AGENTS.md --progress
rclone sync ~/.config/opencode/memory.md drime-cloud:omemory-backup/memory.md --progress 2>/dev/null || true
EOF
chmod +x ~/.local/bin/omarchy-backup-drime.sh

# Добавить в cron (запуск каждый день в 03:00)
(crontab -l 2>/dev/null; echo "0 3 * * * ~/.local/bin/omarchy-backup-drime.sh") | crontab -
```

## 9. Что НЕ делать

- Не хранить пароли и токены Drime Cloud в открытом виде в скриптах без шифрования
- Не использовать `rclone sync` без `--dry-run` при первом запуске
- Не удалять файлы из Drime Cloud без уверенности, что у них есть локальная копия
- Не настраивать rclone под root — пользовательские конфиги в `~/.config/rclone/`

## 10. Критерий завершения

- `rclone config` создал корректный remote `drime-cloud`
- `rclone lsd drime-cloud:` успешно выводит список директорий
- Бэкап важных файлов скопирован в Drime Cloud без ошибок
- `rclone check` подтверждает целостность скопированных файлов (опционально)
