# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# =====================================================
# Oh My Zsh
# =====================================================

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
  git
  z
  history
  python
  pip
)

source $ZSH/oh-my-zsh.sh


# =====================================================
# Homebrew (Apple Silicon)
# =====================================================

eval "$(/opt/homebrew/bin/brew shellenv)"


# =====================================================
# Shell enhancements
# =====================================================

# Autosuggestions
if [ -f "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
  source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

# Syntax highlighting
if [ -f "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
  source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi


# =====================================================
# PATH
# =====================================================

export PATH="$HOME/bin:$PATH"
export PATH="/usr/local/sbin:$PATH"


# =====================================================
# Developer Environment
# =====================================================

# Java
if /usr/libexec/java_home >/dev/null 2>&1; then
    export JAVA_HOME=$(/usr/libexec/java_home)
fi


# =====================================================
# Aliases
# =====================================================

alias zshconfig="code ~/.zshrc"
alias ohmyzsh="code ~/.oh-my-zsh"

alias hy="history"
alias history="omz_history"


# Navigation
alias ..='../..'
alias ...='../../..'
alias ....='../../../..'
alias .....='../../../../..'

alias md='mkdir -p'


# =====================================================
# Git aliases
# =====================================================

alias g='git'

alias gs='git status'
alias gst='git status'
alias gsb='git status -sb'

alias ga='git add'
alias gaa='git add --all'

alias gc='git commit -v'
alias gcmsg='git commit -m'

alias gp='git push'
alias gl='git pull'

alias gf='git fetch'
alias gfa='git fetch --all --prune'

alias gd='git diff'
alias gds='git diff --staged'

alias gco='git checkout'
alias gcb='git checkout -b'

alias gb='git branch'
alias gba='git branch -a'

alias gm='git merge'

alias gr='git remote -v'

alias glog='git log --oneline --decorate --graph --all'

alias lg='lazygit'


# =====================================================
# Docker
# =====================================================

alias dc='docker compose'

alias dcb='docker compose build'
alias dce='docker compose exec'

alias dcl='docker compose logs'
alias dclf='docker compose logs -f'

alias dcps='docker compose ps'

alias dcpull='docker compose pull'

alias dcup='docker compose up'
alias dcupd='docker compose up -d'

alias dcdown='docker compose down'

alias dcrestart='docker compose restart'

alias drmall='docker rm $(docker ps -a -q) -f'


# =====================================================
# Kubernetes
# =====================================================

alias k='kubectl'

alias k8s-context='kubectl config current-context'

alias k8s-namespace='kubectl config view --minify --output "jsonpath={..namespace}"'

alias k8s-cluster='kubectl config view --minify --output "jsonpath={..cluster}"'

alias k8s-user='kubectl config view --minify --output "jsonpath={..user}"'


# =====================================================
# Utilities
# =====================================================

alias now='date +"%T"'
alias nowdate='date +"%d-%m-%Y"'

alias ll='eza -la'
alias cat='bat'

alias ports='netstat -tulanp'


# =====================================================
# Modern CLI tools
# =====================================================

# Better cd
if command -v zoxide >/dev/null; then
  eval "$(zoxide init zsh)"
fi


# =====================================================
# FZF
# =====================================================

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh


# =====================================================
# Private environment variables
# Add secrets using Keychain / 1Password / .env files
# =====================================================

# export GITLAB_CI_TOKEN=""


eval "$(zoxide init zsh)"

alias dn='dotnet'
alias dnb='dotnet build'
alias dnt='dotnet test'
alias dnr='dotnet run'
alias dnw='dotnet watch'

alias o='open .'
alias rider='open -a Rider .'
alias killapp='killall'
export PATH="$HOME/.local/bin:$PATH"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
