#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Sets vim bindings in shell
set -o vi

alias ls="ls --color=auto"
alias ll="ls --color=auto -la"
alias grep="grep --color=auto"
alias vim="nvim"
alias stow="stow --target=${HOME}"
alias mon="xrandr --output DP-2 --off && xrandr --output DP-2 \
  --auto --right-of DVI-D-0"

alias leetshot="flameshot gui -p ~/Pictures/leetcode/"
alias venv=". ./.venv/bin/activate"

alias tablet="xsetwacom --set 'Wacom One by Wacom S Pen stylus' Rotate half && xsetwacom set 'Wacom One by Wacom S Pen stylus' MapToOutput HEAD-0"
alias ..="cd .."

alias oo="cd ~/Documents/obsidian/test_vault/ && vim ."

alias nvim-godot-server="nvim --listen ./godothost"

# export TERM='alacritty'
export SHELL='bash'
# export OLDPS1='[\u@\h \W]\$ '

yellow="\[\033[38;5;3m\]"
white="\[\033[38;5;7m\]"
teal="\[\033[38;5;6m\]"
green="\[\033[38;5;2m\]"
blue="\[\033[38;5;4m\]"
purple="\[\033[38;5;5m\]"
reset_color="\[\033[0m\]"
export PS1="${teal}\u${reset_color}@${yellow}\h ${purple}\W ${reset_color}$ "
# export PS1='\[\e[33m\][\[\e[m\]\e[31m\]\u\[\e[m\]\e[32m\]@\[\e[m\]\h \e[32m\]\W\[\e[m\[\e[33m\]]\[\e[m\]\$ \e[m'
# export BROWSER="firefox"

# Use color in less
# export LESS='-R --use-color -Dd+r$Du+b$'
# export MANPAGER="less -R --use-color -Dd+r -Du+b" # couldn't get to work
export MANPAGER="nvim --clean --cmd 'colorscheme retrobox' +Man!"
export CHROME_PATH="/usr/bin/chromium"

export JAVA_HOME="/usr/lib/jvm/java-17-openjdk"
export PATH=$PATH:"$JAVA_HOME/bin"

export PATH=$PATH:"$HOME/.dotnet/tools"
export DOTNET_CLI_TELEMETRY_OPTOUT="1"

export PATH=$PATH:$(go env GOPATH)/bin
export GOTELEMETRY="off"


eval "$(dotnet completions script bash)"
