# Сессия: сбой загрузки Omarchy после расшифровки LUKS

- Дата: 13 декабря 2026
- OpenCode: v2.5.1
- ID сессии: `ses_d912ff846ffeww13eTCccxRz24`
- Рабочая папка live-сессии: `/home/omarchy/Work`
- Установленная система: `/dev/nvme0n1p2` (LUKS + btrfs), пользователь `orr`
- Постоянная копия этого файла: `/home/orr/Documents/агент.md`
- Live-копия (до перезагрузки): `/home/omarchy/Documents/агент.md`

Пароль LUKS в этом файле намеренно не записан.

---

## Коротко

Причина зависания после ввода пароля LUKS — не шифрование и не пароль.
Диск разблокировался нормально. Загрузку ломал user-сервис
`omathy-keyboard-layout-notification.service` со строкой
`Wants=graphical-session.target`.

Эта строка заставляла systemd активировать `graphical-session.target`
раньше времени. Та же ошибка раньше уже была в
`omathy-battery-sound-notification.service` и была описана в скилле.

Ошибка исправлена. Запрет записан в AGENTS.md, память, оба скилла и все
зеркала бэкапов, чтобы агент не повторил её в третий раз.

Перезагрузкой исправление ещё не проверялось.

---

## Симптом

Пользователь: после ввода пароля от шифрования диска загрузка не доходит
до конца — система зависает/возвращается к запросу пароля. Машина:
HP ZBook 15 G6, NVIDIA Quadro RTX 3000, Omarchy.

Важно: диск LUKS при этом разблокируется корректно. Проблема начинается
позже, на этапе графической сессии.

---

## Причина

В `[Unit]` сервиса была строка:

```ini
After=graphical-session.target
Wants=graphical-session.target
```

- `After=graphical-session.target` — только порядок запуска. Это правильно.
- `Wants=graphical-session.target` — сам пытается активировать графическую
  сессию. Это запрещено: именно из-за этого загрузка зависала.

Правильно:

```ini
[Unit]
Description=Omathy Keyboard Layout Sound Notifications
After=graphical-session.target
```

---

## Что исправлено

Активный сервис:

- `~/.config/systemd/user/omathy-keyboard-layout-notification.service` —
  удалена строка `Wants=graphical-session.target`, оставлена `After=`.

Бэкапы:

- `~/GitHub/Manuals/05 BackUPs/omarchy/.config/systemd/user/omathy-keyboard-layout-notification.service`
- `~/.config/systemd/user/omathy-battery-sound-notification.service.bak-2026-12-12`
  (чтобы при восстановлении не вернуть ошибку)

Проверено: в реальных user-юнитах строки
`Wants=graphical-session.target` больше нет. Совпадения остались только
в текстах предупреждений и старых логах.

---

## Куда записано предупреждение

Установленная система (`/home/orr`):

- `~/.agents/AGENTS.md` — критический запрет в начале файла и отдельные
  разделы про оба сервиса.
- `~/.config/opencode/memory.md` — создан, записан запрет и история:
  батарея — 12.12.2026, раскладка — 13.12.2026.
- `~/.agents/skills/omathy-keyboard-layout-notification/SKILL.md` —
  обязательный раздел «не повторять ошибку».
- `~/.agents/skills/omathy-battery-sound-notification/SKILL.md` —
  предупреждение уже было, оставлено.

Симлинки, через которые правило видят все агенты:

- `~/.config/opencode/AGENTS.md`
- `~/.claude/CLAUDE.md`
- `~/.codex/AGENTS.md`
- `~/.pi/agent/AGENTS.md`
- `~/.gemini/config/AGENTS.md`

Все они указывают на `~/.agents/AGENTS.md`.

Зеркала в бэкапе:

- `~/GitHub/Manuals/05 BackUPs/OpenCode/AGENTS.md`
- `~/GitHub/Manuals/05 BackUPs/OpenCode/memory.md`
- `~/GitHub/Manuals/05 BackUPs/OpenCode/skills/omathy-keyboard-layout-notification/SKILL.md`
- `~/GitHub/Manuals/05 BackUPs/OpenCode/skills/omathy-battery-sound-notification/SKILL.md`
- `~/GitHub/Manuals/05 BackUPs/omarchy/.config/systemd/user/*.service`

Дополнительно установленный `AGENTS.md` синхронизирован с более полным
бэкапом: добавлены разделы про полный аудит и проверку фактов, исправлена
опечатка в пути `05 BackUps` → `05 BackUPs`.

---

## Проверка

Команда:

```bash
grep -n "Wants=graphical-session.target" ~/.config/systemd/user/*.service
```

Должна ничего не вывести.

Проверка юнита:

```bash
systemctl --user daemon-reload
systemctl --user restart omathy-keyboard-layout-notification.service
systemctl --user status omathy-keyboard-layout-notification.service
```

Скрипты на месте и исполняемые:

- `~/.config/omarchy/hooks/omathy-keyboard-layout-notification/omathy-keyboard-layout-notification`
- `~/.config/omarchy/hooks/omathy-battery-sound-notification/omathy-battery-sound-notification`

---

## Хронология (основное)

1. Загрузились с live-окружения Omarchy (LiveCD / omarchy-try),
   разблокировали LUKS, смонтировали установленный корень.
2. Проверили LUKS, btrfs-сабтома, ESP, rEFInd и Limine, UKI, initramfs,
   mkinitcpio, cmdline и modprobe.
3. Нашли в скилле `omathy-battery-sound-notification` запись о том, что
   `Wants=graphical-session.target` уже вызывал зависание после LUKS.
4. Обнаружили, что новый сервис раскладки создан с той же строкой и
   включён в `default.target.wants`.
5. Убрали `Wants=` из активного сервиса и бэкапов.
6. Записали запрет в AGENTS.md, memory.md, оба скилла и зеркала.
7. Проверили, отмонтировали диск и закрыли LUKS.

---

## Что делать дальше

1. Перезагрузиться в обычную систему (не LiveCD).
2. Если загрузка прошла — всё готово.
3. Если снова сбой — записать точный момент:
   - до запроса пароля LUKS;
   - после пароля LUKS;
   - чёрный экран;
   - экран входа (greeter);
   - самопроизвольная перезагрузка.
4. Вернуться с этим файлом и назвать точный момент — продолжим диагностику.

---

## Как продолжить эту сессию в OpenCode

Полный экспорт сессии:

```bash
opencode session export ses_d912ff846ffeww13eTCccxRz24 > session.json
```

Импорт на другой машине/live-системе:

```bash
opencode session import session.json
opencode --session ses_d912ff846ffeww13eTCccxRz24
```

Либо просто дать агенту этот файл `agent.md` — в нём есть всё основное.
