---
name: bashrc-config
description: Настройка и бэкап файла ~/.bashrc в окружении Omarchy. Управляет пользовательскими алиасами, приглашением (PS1), EDITOR/FCEDIT и порядком загрузки omarty-блока.
---

# bashrc-config

Настройка файла `~/.bashrc` для окружения Omarchy. Позволяет добавлять собственные алиасы, переменные окружения и кастомное приглашение (PS1), которые не будут затёрты omarty-блоком.

## Когда вызывать

- Нужно добавить свои алиасы, `export` или функции в `~/.bashrc`
- Нужно изменить `PS1` (приглашение командной строки)
- Нужно изменить `EDITOR` / `FCEDIT`
- Нужно сделать бэкап `~/.bashrc` в `~/GitHub/Manuals/05 BackUPs/omarchy/`
- Изменения из `.bashrc` не применяются (перекрываются omarty или прерываются строкой `return`)

## Структура ~/.bashrc (Omarchy)

```bash
# 1. Omarchy environment (PATH и окружение) — подгружается всегда
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# 2. Интерактивность — закомментировать, иначе файл прерывается до пользовательских настроек
# [[ $- != *i* ]] && return

# 3. Omarty rc (aliases, functions, init, starship и т.д.)
source "$OMARCHY_PATH/default/bash/rc"

# 4. Пользовательские настройки — в КОНЦЕ файла, после omarty rc
PS1='\e[1;30;47m \u@\h \e[0m\e[1;30;46m \w/ \e[0m\n'
export EDITOR=nano
export FCEDIT=nano
```

## Важное

- Свои настройки добавлять **только в конец** `~/.bashrc`, после `source "$OMARCHY_PATH/default/bash/rc"`. Иначе omarty перезапишет алиасы и переменные.
- Строка `[[ $- != *i* ]] && return` прерывает выполнение файла для неинтерактивных оболочек. Если изменения не применяются — закомментируйте её.
- Omarty подключает **starship**, который перебивает `PS1`. Чтобы свой `PS1` работал, нужно убрать хук starship: `unset PROMPT_COMMAND`.
- После правки `~/.bashrc` выполните `source ~/.bashrc` или перезапустите терминал.

## Бэкап ~/.bashrc

Копия текущего `.bashrc` хранится здесь:

```
~/GitHub/Manuals/05 BackUPs/omarchy/.bashrc
```

## Зеркалирование навыка

При создании или изменении этого навыка обязательно зеркалировать в:

```
~/GitHub/Manuals/05 BackUPs/OpenCode/skills/bashrc-config/SKILL.md
```

и обновить `~/.agents/.skill-lock.json` (добавить `bashrc-config` в список `skills`, обновить `synced_at`).
