#
# ~/.bash_profile
#
[[ -f ~/.bashrc ]] && . ~/.bashrc

# XDG Spec Link: https://specifications.freedesktop.org/basedir/latest/
export XDG_DATA_HOME="${HOME}/.local/share"
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_STATE_HOME="${HOME}/.local/state"
# User-specific non-essential data file
export XDG_CACHE_HOME="${HOME}/.cache"
# No default given.
#
# User-specific non-essential runtime files and other file object
# (sockets, named pipes, ...). Mode MUST be 0700. Ephemeral
#export XDG_RUNTIME_DIR=...

# Used in addition with XDG_*_HOME above (: separated list)
FLATPAK_DESKTOP_FILE_PATHS="/var/lib/flatpak/exports/share:${HOME}/.local/share/flatpak/exports/share"
export XDG_DATA_DIRS="/usr/local/share/:/usr/share/:$FLATPAK_DESKTOP_FILE_PATHS"
export XDG_CONFIG_DIRS="/etc/xdg"

# User-specific executable file
PATH="$HOME/.local/bin:$PATH"

export COLORTERM='truecolor'

# Dark theme
export GTK_THEME=Adwaita:dark
export QT_STYLE_OVERRIDE=Adwaita-Dark

export SHELL='bash'
export PS1='[\u@\h \W]\$ '
export EDITOR='nvim'

export WM='hyprland'
export PAGER='less'

# Use color in less
export LESS='-R --use-color -Dd+r$Du+b$'

export npm_config_prefix="$HOME/.local"
