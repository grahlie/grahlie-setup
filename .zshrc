# Oh-My-Zsh Configuration
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="cloud"

# Plugins
plugins=(
	zsh-autosuggestions
	zsh-syntax-highlighting
)

# Oh-My-Zsh Performance Optimizations
DISABLE_UNTRACKED_FILES_DIRTY="true"
DISABLE_AUTO_UPDATE="true"
DISABLE_UPDATE_PROMPT="true"

source $ZSH/oh-my-zsh.sh

# Environment Variables
export APPLICATION_ENV=development

# PATH Configuration
export PATH="/usr/local/sbin:/opt/homebrew/opt/node@20/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# Docker Aliases
alias dps="docker ps"
alias dstopall="docker ps -aq | xargs docker stop"
alias dlang="docker exec -e APPLICATION_ENV=development ibrav-dev.com php /var/www/varbi-platform/cli/writeLanguage.php"

# Laravel Sail
alias sail='[ -f sail ] && sh sail || sh vendor/bin/sail'
alias rlreset="sail artisan realcruit:development"

# Server Aliases
alias prod="ssh -p2222 grahl@185.99.36.221"
alias stage="ssh mathias@193.93.251.176"
alias db="ssh -p 2200 mathias@185.99.36.221"
alias rc-web="ssh -p22 grahl@193.93.248.189"
alias rc-db="ssh mathias@193.93.248.54"
alias rc-app="ssh -p 26209 mathias@193.93.251.225"
alias rc-staging="ssh -p26209 mathias@193.93.250.167"
alias rc-staging-db="ssh mathias@193.93.248.12"
alias aspose="ssh -p 26209 mathias@193.93.248.31"
alias opensearch01="ssh -p26209 mathias@193.93.249.226"
alias opensearch02="ssh -p26209 mathias@193.93.251.106"
alias opensearch03="ssh -p26209 mathias@193.93.248.90"
alias mail01="ssh -p26209 mathias@193.93.250.129"
alias mail02="ssh -p26209 mathias@5.150.254.51"
alias gitlab="ssh -p26209 mathias@172.30.1.210"
alias jump="ssh -p26209 mathias@98.128.240.158"
alias ansible="ssh -J office-jump -p 26209 ansible@172.30.1.251"
alias files="ssh grahl@193.93.251.100"
alias php81="brew unlink php && brew link php@8.1 --force"
alias php82="brew unlink php && brew link php@8.2 --force"
alias php83="brew unlink php && brew link php@8.3 --force"
alias php84="brew unlink php && brew link php@8.4 --force"

# Custom Functions
function myip() {
    /usr/bin/curl 'https://api.ipify.org?format=json'
}

function git-novpn() {
    sudo hostess add gitlab.varbi.com 172.30.1.210
}

function git-vpn() {
    sudo hostess add gitlab.varbi.com 98.128.240.158
}

# Completion System
zstyle ':completion:*:*:git:*' script ~/.zsh/git-completion.bash
fpath=(~/.zsh $fpath)

# FZF Integration
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Optimized Completion Initialization
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

# Docker CLI Completions
fpath=(/Users/grahl/.docker/completions $fpath)

# SDKMAN (must be at the end)
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# bun completions
[ -s "/Users/grahl/.bun/_bun" ] && source "/Users/grahl/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
