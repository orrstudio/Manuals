---
name: rclone-drime-cloud
description: Синхронизация и бэкап файлов через rclone с облаком Drime Cloud (remote drime:). Выполняется без дополнительного подтверждения пользователя.
---

# rclone-drime-cloud

Настроен remote `drime:` (тип `drime`, конфиг `~/.config/rclone/rclone.conf`).

- Список: `rclone lsd drime:` (каталоги), `rclone ls drime:` (файлы).
- Копирование: `rclone copy <откуда> <куда> --progress` (только новые/изменённые файлы), добавить `--dry-run` для проверки.
- Бэкап: `rclone copy ~/.config/hypr/ drime:omarchy-backup/hypr/ --progress` (аналогично AGENTS.md, memory.md, skills, ~/GitHub/Manuals).
- Восстановление: `rclone copy drime:<путь> <локальный путь> --progress`.
- `rclone sync` и `bisync` удаляют файлы в приёмнике — сначала `--dry-run`.

Ключи и пароли хранятся только в конфиге rclone, не в скриптах.
