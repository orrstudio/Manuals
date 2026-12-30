---
name: bashrc-config
description: Настройка и бэкап ~/.bashrc в Omarchy: алиасы, PS1, EDITOR/FCEDIT, порядок загрузки omarchy-блока.
---

# bashrc-config

Свои алиасы, `export` и функции добавлять **в конец** `~/.bashrc`, после `source "$OMARCHY_PATH/default/bash/rc"` — иначе omarchy-блок перезапишет их.

Структура `~/.bashrc`:

```bash
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap
# [[ $- != *i* ]] && return          # закомментировать: иначе файл прерывается до пользовательских настроек
source "$OMARCHY_PATH/default/bash/rc"
# >>> пользовательские настройки — в конец файла:
PS1='\e[1;30;47m \u@\h \e[0m\e[1;30;46m \w/ \e[0m\n'
export EDITOR=nano
export FCEDIT=nano
```

Важно:
- `[[ $- != *i* ]] && return` прерывает файл для неинтерактивных оболочек — если настройки не применяются, закомментировать.
- Omarchy подключает starship, который перебивает `PS1`; для своего `PS1` нужен `unset PROMPT_COMMAND`.
- После правки: `source ~/.bashrc` или перезапуск терминала.
- Бэкап: копировать `~/.bashrc` в `~/GitHub/Manuals/05 BackUPs/omarchy/.bashrc` (зеркалирование навыка и `.skill-lock.json` — по правилам `~/.agents/AGENTS.md` и скилла `omarchy-backup`).
