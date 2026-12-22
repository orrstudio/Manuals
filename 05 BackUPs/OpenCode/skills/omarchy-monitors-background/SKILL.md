# omarchy-monitors-background — Разные фоны на разных мониторах в Omarchy

## Суть задачи

В Omarchy можно поставить три разные фоновые картинки на три разных монитора, но **не средствами самого Omarchy**.

## Что узнали про фон Omarchy

### Встроенный плагин `omarchy.background`

- Расположен в `/usr/share/omarchy/shell/plugins/background/Background.qml`.
- Манифест: `/usr/share/omarchy/shell/plugins/background/manifest.json` (id: `omarchy.background`, kind: service).
- Создаёт отдельный слой на каждый экран (`model: Quickshell.screens`), но **все слои рисуют одну и ту же картинку** (`root.displayedBackground`).
- Есть только одна настройка фона — симлинк `~/.local/state/omarchy/current/background`.
- Разные фоны на разных мониторах в Omarchy **не предусмотрены** и не настраиваются.

### Управление встроенным фоном

- Отключить: `omarchy plugin disable omarchy.background`
- Включить: `omarchy plugin enable omarchy.background`
- Проверить статус: `omarchy plugin list | grep background` (должно показать `disabled`)
- Есть также метод `setSuspended("true")` / `setSuspended("false")` у сервиса.

После отключения встроенного фона на всех мониторах будет **чёрный экран**, пока не запущен внешний менеджер фона.

## Решение: `awww` (бывший `swww`, не `hyprpaper`)

`hyprpaper` (0.8.5-5) был установлен и протестирован — **не заработал** в этом окружении:
- hyprpaper видит все 3 монитора (HDMI-A-1, eDP-1, DP-2), но пишет `Monitor ... has no target: no wp will be created` и не применяет обои.
- Пробовали с `preload` и без, с абсолютными путями, с PNG/JPG — результат тот же.

`swww` (0.11.2-1) работал стабильно, но **21.12.2026 обновление удалило пакет `swww` и установило `awww` 0.12.1-1** — это тот же проект с переименованными командами: `awww` и `awww-daemon` вместо `swww` и `swww-daemon`. Старые команды `swww` больше не существуют, поэтому скрипт автозапуска надо вызывать через `awww`. Поддерживает разную картинку на каждый вывод (`--outputs <ИМЯ>`).

Если после обновления обои пропали — проверить: `pacman -Qs awww`, `pgrep -a awww-daemon`, `awww query`.

### Конфигурация

**`~/.config/hypr/swww-start.sh`** (исполняемый скрипт автозапуска):

```bash
#!/bin/bash
# Запуск awww-daemon (замена swww) и применение разных фона на каждый монитор
awww-daemon &
sleep 2
awww img /home/orr/.config/omarchy/themes/orr/backgrounds/Orr_1960x1103.jpg --outputs DP-2 --transition-type outer --transition-duration 1
awww img /home/orr/.config/omarchy/themes/orr/backgrounds/5-leaves.jpg --outputs eDP-1 --transition-type outer --transition-duration 1
awww img /home/orr/.config/omarchy/themes/orr/backgrounds/derrick-cooper.jpg --outputs HDMI-A-1 --transition-type outer --transition-duration 1
```

Имя файла `swww-start.sh` оставлено старым — на него ссылается `autostart.lua`. Внутри скрипта используются только команды `awww`.

Права: `chmod +x /home/orr/.config/hypr/swww-start.sh`

**`~/.config/hypr/autostart.lua`** — добавлена строка:

```lua
o.launch_on_start("/home/orr/.config/hypr/swww-start.sh")
```

Расположен в конце файла после остальных `o.launch_on_start(...)`.

### Имена мониторов (из `hyprctl monitors all`)

- `HDMI-A-1` (ID 0) — 1920x1080, scale 2, описание: XXX HDMI
- `eDP-1` (ID 1) — 1920x1080, scale 2, описание: Chimei Innolux Corporation 0x15F6
- `DP-2` (ID 2) — 1920x1080, scale 1.6, описание: XXX SMART TV 0x00001000

### Картинки

Все лежат в `/home/orr/.config/omarchy/themes/orr/backgrounds/`:
- `Orr_1960x1103.jpg` → DP-2
- `5-leaves.jpg` → eDP-1
- `derrick-cooper.jpg` → HDMI-A-1

### Проверка работы

```bash
# Статус awww и какие картинки на каких мониторах:
awww query

# Ожидаемый вывод:
# : HDMI-A-1: ... currently displaying: image: .../derrick-cooper.jpg
# : eDP-1: ... currently displaying: image: .../5-leaves.jpg
# : DP-2: ... currently displaying: image: .../Orr_1960x1103.jpg

# Проверить, что демон запущен:
pgrep -a awww-daemon

# Проверить статус плагина Omarchy:
omarchy plugin list | grep background
# Должно показать: omarchy.background disabled
```

### Перезапуск Hyprland

После изменения конфига autostart.lua:

```bash
omarchy-restart-hyprctl
```

Скрипт `swww-start.sh` (команды `awww`) запустится через автозагрузку Hyprland и применит фоны на все три монитора.

## Важные правила (обязательно к соблюдению)

1. **Ничего не предпринимать без согласия пользователя.** Решение всегда за пользователем. Агент только предлагает план и ждёт явного «ДЕЛАЙ». Это нарушалось ранее — не повторять.
2. Перед созданием/изменением/удалением любых файлов, сервисов, пакетов — спрашивать разрешение.
3. Перед удалением любого пакета (pacman, yay, flatpak и т.д.) — проверить зависимости (`pacman -Rdn <имя>` в режиме предварительного просмотра) и получить согласие пользователя.
4. В user-сервисах systemd (`~/.config/systemd/user/*.service`) НЕ добавлять `Wants=graphical-session.target`. Разрешено только `After=graphical-session.target`. Провека: `grep -n "Wants=graphical-session.target" ~/.config/systemd/user/*.service` — вывод должен быть пустым.
5. Все временные файлы создавать в `~/.config/opencode/` или папках проектов, никогда не в `~/`.
6. Отвечать на русском языке, кратко и по делу.

## Шаги для повторения (если потребуется настроить заново)

1. Убедиться, что три монитора активны (`hyprctl monitors all`).
2. Отключить встроенный фон Omarchy: `omarchy plugin disable omarchy.background`.
3. Убедиться, что установлен `awww` (пакет `awww`; старый `swww` заменён им 21.12.2026).
4. Создать `/home/orr/.config/hypr/swww-start.sh` с `awww-daemon &` и тремя командами `awww img --outputs <МОНИТОР> <КАРТИНКА>`.
5. Добавить `o.launch_on_start("/home/orr/.config/hypr/swww-start.sh")` в `~/.config/hypr/autostart.lua`.
6. Сделать скрипт исполняемым: `chmod +x /home/orr/.config/hypr/swww-start.sh`.
7. Перезагрузить Hyprland: `omarchy-restart-hyprctl`.
8. Проверить: `awww query`.

## Зеркало

Дубликат этого файла должен находиться в:
`~/GitHub/Manuals/05 BackUPs/OpenCode/skills/omarchy-monitors-background/SKILL.md`
(без симлинков — только реальные файлы и папки).
