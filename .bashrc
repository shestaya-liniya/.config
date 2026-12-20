#set -o vi

# PATH
PATH="${PATH}:/opt/homebrew/bin"
PATH="${PATH}:${HOME}/.local/bin"
export PATH

# Brew
export MANPATH="/opt/homebrew/share/man:${MANPATH}"
export bb="/opt/homebrew/bin"
export b="/opt/homebrew"

brewman() {
	man -M "$MANPATH" "$1"
}

# PLUGINS
eval "$(fzf --bash)"

# ALIASES

# General
alias ls='ls -Ga'
alias code='codium'
alias source='source ~/.config/.bashrc'

alias appletviewer="/Library/Java/JavaVirtualMachines/jdk1.8.0_202.jdk/Contents/Home/bin/appletviewer"

# Git Aliases
alias nb='git checkout -b "$USER-$(date +%s)"' # new branch
alias ga='git add . --all'
alias gb='git branch'
alias gc='git clone'
alias gci='git commit -a'
alias gco='git checkout'
alias gd="git diff ':!*lock'"
alias gdf='git diff' # git diff (full)
alias gi='git init'
alias gl='git log'
alias gp='git push origin HEAD'
alias gr='git rev-parse --show-toplevel' # git root
alias gs='git status'
alias gt='git tag'
alias gu='git pull' # gu = git update

# SCRIPTS
alias tdir='~/.config/tmux/scripts/create-session-from-dir'
alias trestore='~/.config/tmux/scripts/restore-sessions'

djvu_to_pdf() {
	if [ ! -e "$1" ]; then
		echo "No file found"
		return 1
	fi

	if [[ "$1" != *.djvu ]]; then
		echo "No .djvu file found"
		return 1
	fi

	local inp="$1"
    local out="${inp%.djvu}.pdf"

    ddjvu -format=pdf "$inp" "$out"
}


# Colorize man pages
#export LESS_TERMCAP_mb=$'\e[1;31m'
#export LESS_TERMCAP_md=$'\e[1;36m'
#export LESS_TERMCAP_me=$'\e[0m'
#export LESS_TERMCAP_so=$'\e[1;40;33m'
#export LESS_TERMCAP_se=$'\e[0m'
#export LESS_TERMCAP_us=$'\e[1;32m'
#export LESS_TERMCAP_ue=$'\e[0m'

