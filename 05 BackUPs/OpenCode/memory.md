# ПАМЯТЬ

## КРИТИЧНО: запрещено Wants=graphical-session.target в user-сервисах

Запомнить навсегда: НИКОГДА не добавлять `Wants=graphical-session.target` в `~/.config/systemd/user/*.service`.

Причина: эта строка уже дважды ломала загрузку Omarchy. После ввода пароля от LUKS система зависала — сервис пытался активировать `graphical-session.target` раньше времени. Выглядело как проблема шифрования, но диск разблокировался нормально; загрузку ломал сервис.

Правильно: только `After=graphical-session.target` (порядок запуска, без активации).

Где это уже случалось:
- `omathy-battery-notifications.service` — плагин Omarchy, активен после перезагрузки 2026-12-20.
- `omathy-keyboard-layout-notification.service` — ошибка повторена агентом и исправлена 2026-12-13.

Проверка: `grep -n "Wants=graphical-session.target" ~/.config/systemd/user/*.service` — вывод должен быть пустым.

Подробности: `~/.agents/skills/omathy-keyboard-layout-notification/SKILL.md`, `~/.agents/skills/omathy-battery-notifications/SKILL.md`, `~/.agents/AGENTS.md`.

## КРИТИЧНО: правило согласия пользователя (добавлено 2026-12-15)

Ничего не предпринимать без явного согласия пользователя. Решение всегда за пользователем. Агент только предлагает план и ждёт явного «ДЕЛАЙ».

Перед любым действием — созданием, изменением, удалением файлов, установкой/удалением пакетов, запуском сервисов — спрашивать разрешение и дожидаться явного подтверждения.

Это правило нарушалось ранее — не повторять.

## omathy-keyboard-layout-notification.service (текущее состояние 2026-12-14)

- Сервис: активен, enabled
- Скрипт: `~/.config/omarchy/hooks/omathy-keyboard-layout-notification/omathy-keyboard-layout-notification`
- Изменение: при пустом результате `get_current_code()` записывается `us` вместо `none` (строка 50 скрипта) — решение пользователя от 2026-12-14
- Сервисный файл: без `ExecStartPre`, без `Wants=graphical-session.target`
- Проблема, которую нужно проверить после перезагрузки: уведомления при смене раскладки могут не приходить, если `tail -1` берёт клавиатуру с неверной раскладкой (много клавиатур с разными раскладками в `hyprctl devices`)

## Скилл gpt-6-astra

- Назначение: работа GPT-6 Astra в OpenCode с генерацией/редактированием изображений и видео, включая разбор ошибок этой сессии.
- Инструкция: `~/.agents/skills/gpt-6-astra/SKILL.md`.
