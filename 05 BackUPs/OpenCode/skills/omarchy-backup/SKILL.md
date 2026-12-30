---
name: omarchy-backup
description: Бэкап конфигурации Omarchy/Hyprland, зеркала правил (AGENTS.md, memory.md, SKILLS.md), навыков и сервисов. Выполняется без дополнительного подтверждения пользователя.
---

# omarchy-backup

Бэкап конфигурации Omarchy и зеркала правил агента. Выполняется без дополнительного подтверждения.

## Когда

- изменение файлов в `~/.config/hypr/` (`hyprland.lua`, `looknfeel.lua`, `autostart.lua`, `swww-start.sh` и др.)
- запуск `omarchy refresh hyprland` (бэкап до, восстановление после)
- изменение `~/.agents/AGENTS.md`, `~/.config/opencode/memory.md`, файлов в `~/.agents/skills/`
- изменение сервисов, плагинов, хуков Omarchy

## Куда

Единственный источник истины — `~/GitHub/Manuals/05 BackUPs/`:

- `omarchy/` — конфиги Hyprland и снимки системы. Файлы функций кладутся по полному пути, как если бы `omarchy/` была корнем: `~/.config/omarchy/hooks/...` -> `omarchy/.config/omarchy/hooks/...`.
- `OpenCode/` — зеркала правил и навыков.

## Шаги

1. Конфиги Hyprland:

```bash
B="$HOME/GitHub/Manuals/05 BackUPs/omarchy"
mkdir -p "$B"
cp ~/.config/hypr/hyprland.lua "$B/hyprland.lua"
cp ~/.config/hypr/looknfeel.lua "$B/looknfeel.lua"
cp ~/.config/hypr/README.md "$B/README.md" 2>/dev/null || true
```

При изменении правил окон — обновить `$B/План расположения приложений.md` (таблица мониторов/столов/окон и lua-правила) и применить:

```bash
hyprctl reload && hyprctl configerrors
```

2. Зеркала правил в `~/GitHub/Manuals/05 BackUPs/OpenCode/`:

```bash
M="$HOME/GitHub/Manuals/05 BackUPs/OpenCode"
mkdir -p "$M"
cp ~/.agents/AGENTS.md "$M/AGENTS.md"
cp ~/.config/opencode/memory.md "$M/memory.md" 2>/dev/null || true
cp ~/.agents/.skill-lock.json "$M/skill-lock.json"
cp ~/.agents/SKILLS.md "$M/SKILLS.md" 2>/dev/null || true
```

3. Навыки — только реальные папки с файлами, БЕЗ симлинков:

```bash
rsync -a --delete --copy-links ~/.agents/skills/ "$M/skills/"
ls ~/.agents/skills/ > "$M/skills.txt"
```

4. Создан/изменён навык — добавить его имя в `skills` в `~/.agents/.skill-lock.json`, обновить `synced_at` (текущая дата), затем повторить п. 2–3.

5. Восстановление после `omarchy refresh hyprland`:

```bash
cp "$B/hyprland.lua" ~/.config/hypr/hyprland.lua
cp "$B/looknfeel.lua" ~/.config/hypr/looknfeel.lua
hyprctl reload && hyprctl configerrors
```

Общие правила (аудит, проверка фактов, запрет `Wants=graphical-session.target`, разрешения) — в `~/.agents/AGENTS.md`. Не удалять существующие бэкапы без разбора, не создавать других папок для бэкапов.
