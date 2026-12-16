---
name: omarchy-backup
description: Бэкап конфигурации Omarchy/Hyprland, зеркала правил (memory.md, AGENTS.md, skills.md), навыков и резервных копий окон. Выполняется без дополнительного подтверждения пользователя.
---

# omarchy-backup

Бэкап всей конфигурации Omarchy / Hyprland и зеркала правил агента. Выполняется **без дополнительного подтверждения** — пользователь уже дал разовое доверенное разрешение через этот скилл.

## Когда вызывать

Любое из:
- изменение правил окон в `~/.config/hypr/hyprland.lua` (новое приложение, смена монитора/рабочего стола/размера/положения)
- изменение `~/.config/hypr/looknfeel.lua` или любого другого файла в `~/.config/hypr/`
- запуск `omarchy refresh hyprland` (перед ним — сделать бэкап, после — восстановить)
- изменение `~/.agents/AGENTS.md`, `~/.config/opencode/memory.md`, навыков в `~/.agents/skills/`
- любое другое изменение конфигурации Omarchy, которое нужно сохранить в бэкап

## Куда бэкапить

Единственный источник истины для бэкапов Omarchy:

```
~/GitHub/Manuals/05 BackUPs/omarchy/
```

Внутри должны лежать:
- `hyprland.lua` — правила окон (привязка к мониторам, рабочим столам, плавающие окна, хук maximized)
- `looknfeel.lua` — раскладка окон по умолчанию
- `README.md` — инструкция по восстановлению после `omarchy refresh hyprland`
- `План расположения приложений.md` — план расстановки приложений по мониторам и рабочим столам

## Шаги выполнения (выполнять по порядку, не спрашивая)

### 1. Подготовить папку бэкапа
```bash
mkdir -p ~/GitHub/Manuals/05\ BackUPs/omarchy/
```

### 2. Скопировать текущие конфиги Hyprland из ~/.config/hypr/
```bash
cp ~/.config/hypr/hyprland.lua ~/GitHub/Manuals/05\ BackUPs/omarchy/hyprland.lua
cp ~/.config/hypr/looknfeel.lua ~/GitHub/Manuals/05\ BackUPs/omarchy/looknfeel.lua
# если есть — скопировать остальные файлы конфига
cp ~/.config/hypr/README.md ~/GitHub/Manuals/05\ BackUPs/omarchy/README.md 2>/dev/null || true
```

### 3. Обновить План расположения приложений.md
Аккуратно внести в файл `~/GitHub/Manuals/05 BackUPs/omarchy/План расположения приложений.md`:
- таблицу по мониторам с рабочими столами, окнами, классами и режимом
- блок lua-правил для `~/.config/hypr/hyprland.lua` (как в текущем конфиге)
- инструкцию по применению (`hyprctl reload`, `hyprctl configerrors`)

### 4. Зеркалировать правила агента (обязательное правило из AGENTS.md)
При любом изменении поддерживать полную синхронизацию, без напоминаний. Дублировать тем же содержимым в `~/GitHub/Manuals/05 BackUPs/OpenCode/`:
- `memory.md`    <- `~/.config/opencode/memory.md`
- `AGENTS.md`    <- `~/.config/opencode/AGENTS.md` (symlink на `~/.agents/AGENTS.md`)
- `skills.md`    <- снимок `~/.agents/skills` + `.skill-lock.json`
- `.skill-lock.json` <- `~/.agents/.skill-lock.json` (список установленных навыков)

### 4.1. Навыки в бэкапе — только реальные файлы, без симлинков (ОБЯЗАТЕЛЬНОЕ ПРАВИЛО)
В папке `~/GitHub/Manuals/05 BackUPs/OpenCode/skills/` НЕ ДОЛЖНЫ быть симлинки. Все навыки в бэкапе должны быть реальными папками с реальными файлами `SKILL.md` внутри.

```bash
mkdir -p ~/GitHub/Manuals/05\ BackUPs/OpenCode/skills/
# Копировать каждый навык как отдельную папку с SKILL.md:
cp -r ~/.agents/skills/<название>/ ~/GitHub/Manuals/05\ BackUPs/OpenCode/skills/<название>/
# Если в bэкапе уже есть симлинк — удалить и скопировать реальное содержимое:
rm ~/GitHub/Manuals/05\ BackUPs/OpenCode/skills/<symlink_имя>
cp -r <целевая_папка_навыка> ~/GitHub/Manuals/05\ BackUPs/OpenCode/skills/<название>/
# Никогда не оставлять симлинки в бэкапе — только копии файлов и папок.
```

```bash
mkdir -p ~/GitHub/Manuals/05\ BackUPs/OpenCode/
cp ~/.config/opencode/memory.md ~/GitHub/Manuals/05\ BackUPs/OpenCode/memory.md 2>/dev/null || true
cp ~/.agents/AGENTS.md ~/GitHub/Manuals/05\ BackUPs/OpenCode/AGENTS.md
cp ~/.agents/.skill-lock.json ~/GitHub/Manuals/05\ BackUPs/OpenCode/skill-lock.json
# снимок навыков (список имён)
ls ~/.agents/skills/ > ~/GitHub/Manuals/05\ BackUPs/OpenCode/skills.txt 2>/dev/null || true
```

### 4.5. Зарегистрировать навык в .skill-lock.json (если навык был создан или изменён)
Если создан или изменён любой навык в `~/.agents/skills/`, обязательно:
1. Добавить имя навыка в список `skills` в файле `~/.agents/.skill-lock.json`
2. Обновить поле `synced_at` на текущую дату
3. Зеркалировать `.skill-lock.json` в `~/GitHub/Manuals/05 BackUPs/OpenCode/` (см. п. 4)

Пример `.skill-lock.json`:
```json
{
  "source": "/home/orr/GitHub/Manuals/05 BackUPs/OpenCode/skills",
  "synced_at": "2026-12-08",
  "skills": [
    "omarchy-backup",
    ...
  ]
}
```

### 5. При необходимости — применить конфиг Hyprland
Если были изменены правила окон в `~/.config/hypr/hyprland.lua`:
```bash
hyprctl reload
hyprctl configerrors
```
Если `configerrors` пуст — всё работает.

### 6. При сбросе конфига (omarchy refresh hyprland) — восстановить
```bash
cp ~/GitHub/Manuals/05\ BackUPs/omarchy/hyprland.lua ~/.config/hypr/hyprland.lua
cp ~/GitHub/Manuals/05\ BackUPs/omarchy/looknfeel.lua ~/.config/hypr/looknfeel.lua
hyprctl reload
hyprctl configerrors
```

## ОБЯЗАТЕЛЬНЫЙ ПОЛНЫЙ АУДИТ ПОСЛЕ ЛЮБЫХ ИЗМЕНЕНИЙ

После любых изменений (создание, удаление, модификация файлов, сервисов, скиллов, конфигов) обязательно проводить полный аудит:

1. Проверить все созданные/изменённые/удалённые файлы — корректность путей, названий, содержимого.
2. Проверить systemd user-сервисы — статус (active/enabled), ExecStart указывает на правильный путь.
3. Проверить скиллы и их зеркала в `~/GitHub/Manuals/05 BackUPs/OpenCode/skills/` — файлы идентичны, нет симлинков.
4. Проверить бэкапы в `~/GitHub/Manuals/05 BackUPs/omarchy/` — файлы скопированы по полному пути, структура повторяет рабочую директорию.
5. Поиск старых названий — `grep -rn "старое_название"` в рабочих директориях, старые файлы удалены.
6. Проверить активность сервисов — `systemctl --user is-active` и `is-enabled`.
7. Результаты аудита зафиксировать (устно или в сообщении).

## ПРОВЕРКА ФАКТОВ И ЦИФР ПЕРЕД ОТВЕТОМ (ОБЯЗАТЕЛЬНОЕ ПРАВИЛО)

Перед тем как называть любые цифры, проценты, состояния системы, уровни заряда, версии, даты или другие фактические данные — обязательно проверить их в реальности:

- Не повторять значения из контекста предыдущих сообщений без проверки.
- Не называть уровень заряда батареи без чтения `/sys/class/power_supply/BAT0/capacity` или `upower -i`.
- Не называть статус процесса/сервиса без `systemctl --user status` или `ps aux`.
- Не называть версию программы без `--version` или проверки файла.
- Если не можем проверить сразу — сказать «не проверял, не знаю точно», а не угадывать.

## Что НЕ делать

- Не создавать лишних папок с бэкапами (только `~/GitHub/Manuals/05 BackUPs/omarchy/` и `~/GitHub/Manuals/05 BackUPs/OpenCode/`)
- Не спрашивать подтверждения перед каждым действием внутри этого скилла — пользователь уже autorized
- Не удалять существующие бэкапы без разбора

## Критерий завершения

Все файлы из п. 2 скопированы в бэкап, план_location обновлён, зеркала из п. 4 синхронизированы, конфиг применён через `hyprctl reload` без ошибок.
