# ~/.bashrc — NERV rice

[[ $- != *i* ]] && return

export HISTSIZE=10000
export HISTCONTROL=ignoredups:erasedups
export EDITOR="nvim"
export VISUAL="nvim"
export TERMINAL="alacritty"
export BROWSER="firefox"
export PATH="$HOME/.local/bin:$PATH"

# === DOTFILES GIT ===
alias dotfiles="git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME"

# === ALIASES ===
alias ls='ls --color=auto --group-directories-first'
alias ll='ls -lh --color=auto --group-directories-first'
alias la='ls -lah --color=auto --group-directories-first'
alias ..='cd ..'
alias ...='cd ../..'
alias cat='bat --style=plain'
alias grep='grep --color=auto'
alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -iv'
alias mkdir='mkdir -pv'
alias v='nvim'
alias vim='nvim'

# Config rapide
alias brc='nvim ~/.bashrc && source ~/.bashrc'
alias bsprc='nvim ~/.config/bspwm/bspwmrc'
alias sxrc='nvim ~/.config/sxhkd/sxhkdrc'
alias plrc='nvim ~/.config/polybar/config.ini'
alias nvrc='nvim ~/.config/nvim/lua/nerv/'

# Reload
alias reload-bsp='bspc wm -r'
alias reload-sx='pkill -USR1 -x sxhkd'
alias reload-bar='~/.config/polybar/launch.sh'

# Système
alias update='sudo pacman -Syu'
alias install='sudo pacman -S'

# Git
alias g='git'
alias gs='git status'
alias ga='git add'
alias gc='git commit -m'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'

# fastfetch au démarrage
fastfetch

# === STARSHIP ===
eval "$(starship init bash)"
