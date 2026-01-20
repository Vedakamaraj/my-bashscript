
#!/usr/bin/env bash
# =====================================================
# UNIVERSAL BASH CONFIG WITH GIT & VS CODE
# =====================================================
# Works when sourced in ~/.bashrc or run directly
# =====================================================

# -----------------------------------------
# EXIT IF NON-INTERACTIVE SHELL
# -----------------------------------------
if [[ $- != *i* ]]; then
    # Non-interactive shell: skip rest
    return 2>/dev/null || exit 0
fi

# -----------------------------------------
# HISTORY & SHELL BEHAVIOR
# -----------------------------------------
export HISTSIZE=5000
export HISTFILESIZE=10000
export HISTCONTROL=ignoredups:erasedups
export HISTTIMEFORMAT="%F %T "

shopt -s histappend
shopt -s checkwinsize

# Disable terminal bell
bind 'set bell-style none' 2>/dev/null

# -----------------------------------------
# COLORS & LS
# -----------------------------------------
export CLICOLOR=1
export LS_COLORS='di=34:ln=36:ex=32'

# -----------------------------------------
# DEFAULT EDITOR (VS CODE)
# -----------------------------------------
export EDITOR=code
export VISUAL=code

# -----------------------------------------
# BASIC ALIASES
# -----------------------------------------
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'
alias cls='clear'
alias ll='ls -lh'
alias la='ls -A'
alias lla='ls -Alh'
alias grep='grep --color=auto'

alias ..='cd ..'
alias ...='cd ../..'
alias home='cd ~'

# -----------------------------------------
# DISTRIBUTION DETECTION
# -----------------------------------------
distribution() {
    if [ -r /etc/os-release ]; then
        . /etc/os-release
        echo "$ID"
    else
        echo "unknown"
    fi
}

DISTRO=$(distribution)

# -----------------------------------------
# PACKAGE MANAGER ALIASES
# -----------------------------------------
case "$DISTRO" in
    ubuntu|debian)
        alias install='sudo apt install -y'
        alias update='sudo apt update && sudo apt upgrade -y'
        ;;
    arch|manjaro)
        alias install='sudo pacman -S --noconfirm'
        alias update='sudo pacman -Syu --noconfirm'
        ;;
    fedora)
        alias install='sudo dnf install -y'
        alias update='sudo dnf upgrade -y'
        ;;
    centos|rhel)
        alias install='sudo yum install -y'
        alias update='sudo yum update -y'
        ;;
esac

# -----------------------------------------
# GIT CONFIG & ALIASES
# -----------------------------------------
alias g='git'
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gl='git pull'
alias gco='git checkout'
alias gb='git branch'
alias gd='git diff'
alias gcl='git clone'

# One-step add + commit
gac() {
    git add . && git commit -m "$1"
}

# Add + commit + push
gacp() {
    git add . && git commit -m "$1" && git push
}

# -----------------------------------------
# VS CODE ALIASES
# -----------------------------------------
alias codei='code .'
alias coder='code -r .'
alias codew='code --wait'
alias ebrc='code ~/.bashrc'

# -----------------------------------------
# VS CODE INSTALL FUNCTION
# -----------------------------------------
install_vscode() {
    case "$DISTRO" in
        ubuntu|debian)
            sudo apt install -y wget gpg
            wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
            sudo install -o root -g root -m 644 packages.microsoft.gpg /usr/share/keyrings/
            sudo sh -c 'echo "deb [arch=amd64 signed-by=/usr/share/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list'
            sudo apt update && sudo apt install -y code
            ;;
        arch|manjaro)
            sudo pacman -S --noconfirm code
            ;;
        fedora|rhel|centos)
            sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
            sudo sh -c 'echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" > /etc/yum.repos.d/vscode.repo'
            sudo dnf install -y code
            ;;
        *)
            echo "VS Code installation not supported for this distro"
            ;;
    esac
}

# -----------------------------------------
# USEFUL FUNCTIONS
# -----------------------------------------
mkcd() {
    mkdir -p "$1" && cd "$1"
}

extract() {
    case "$1" in
        *.tar.gz) tar -xzf "$1" ;;
        *.tar.bz2) tar -xjf "$1" ;;
        *.zip) unzip "$1" ;;
        *.gz) gunzip "$1" ;;
        *.7z) 7z x "$1" ;;
        *) echo "Cannot extract '$1'" ;;
    esac
}

myip() {
    echo "Internal IP:"
    ip addr | awk '/inet / && !/127/ {print $2}'
    echo "External IP:"
    curl -s ifconfig.me
}

# -----------------------------------------
# PATH
# -----------------------------------------
export PATH="$HOME/.local/bin:$PATH"

# -----------------------------------------
# PROMPT
# -----------------------------------------
PS1='\[\e[32m\]\u@\h \[\e[34m\]\w \[\e[0m\]$ '

# -----------------------------------------
# END OF SCRIPT
# -----------------------------------------
