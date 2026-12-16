# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# If not running interactively, don't do anything else (leave this above the rc source)
# [[ $- != *i* ]] && return  # отключено: иначе файл прерывается до пользовательских настроек

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source "$OMARCHY_PATH/default/bash/rc"

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'

# Qt platform theme: force qt6ct (Omarchy defaults to qtengine, which makes
# QtPass buttons invisible in dark mode). qt6ct uses the Fusion style with an
# explicit dark palette so buttons are always visible.
export QT_QPA_PLATFORMTHEME=qt6ct

# Пользовательская настройка: приглашение и редактор
# Starship (подключённый Omarchy) перебивает PS1, поэтому убираем его хук
unset PROMPT_COMMAND
PS1='\e[1;30;47m \u@\h \e[0m\e[1;30;46m \w/ \e[0m\n'
export FCEDIT=nano
export EDITOR=nano
