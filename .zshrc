# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
if [[ "$TERM_PROGRAM" != "vscode" && -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi


# Import custom env variables
[ -f "$HOME/.env_vars" ] && source "$HOME/.env_vars"

export ZSH="$HOME/.oh-my-zsh"
export ZSH_COMPDUMP="$ZSH/cache/.zcompdump-$HOST"

typeset -U path

# default node on PATH for scripts; nvm itself loads on first use
export NVM_DIR="$HOME/.nvm"
if [[ -r $NVM_DIR/alias/default ]]; then
  node_bins=($NVM_DIR/versions/node/v${$(<$NVM_DIR/alias/default)#v}*/bin(Nn))
  (( $#node_bins )) && path=($node_bins[-1] $path)
  unset node_bins
fi
zstyle ':omz:plugins:nvm' lazy yes

# Plugins
plugins=(git nvm zsh-autosuggestions)

# ZSH Updates
zstyle ':omz:update' mode auto      # update automatically without asking
zstyle ':omz:update' frequency 13   # update frequency

# Theme
if [[ "$TERM_PROGRAM" == "vscode" ]]; then
  ZSH_THEME=""
else
  ZSH_THEME="powerlevel10k/powerlevel10k"
fi

source "$ZSH/oh-my-zsh.sh"

# Completion settings
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'  # Case-insensitive
zstyle ':completion:*' menu select  # Arrow-key navigation

# Directory navigation
setopt AUTO_PUSHD  # cd builds directory stack, use 'cd -<tab>' to navigate
setopt PUSHD_IGNORE_DUPS

# Use a minimal prompt in Cursor to avoid command detection issues
if [[ "$TERM_PROGRAM" == "vscode" ]]; then
  PROMPT='%n@%m:%~%# '
  RPROMPT=''
else
  [[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
fi

# PATH configuration
export PATH="$HOME/.local/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end


# aliases
alias vim="nvim"
alias vi="nvim"
alias docker="podman"
alias dots="/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME" # https://web.archive.org/web/20240307132655/https://engineeringwith.kalkayan.com/series/developer-experience/storing-dotfiles-with-git-this-is-the-way/
alias ob="vim \"$OBSIDIAN_PATH\""
alias obc="cd \"$OBSIDIAN_PATH\" && claude"
# Claude multi-account
alias cc1="claude"
alias cc2="CLAUDE_CONFIG_DIR=$HOME/.claude-2 claude"
alias cc="claude"

alias gaa="git add ."
alias gcm="git commit -m"
alias gcb="git checkout -b"
alias gco="git checkout"
alias gpr="git pull --rebase"
alias gsp="git stash pop"
alias gsd="git stash drop"
alias gpu="git push --set-upstream origin"
alias gs="git status"
alias gl="git log --oneline -20"
alias gd="git diff"
alias gds="git diff --staged"
alias grb="git rebase"
alias grc="git rebase --continue"
alias gra="git rebase --abort"

alias pd="pnpm dev"
alias pb="pnpm build"
alias pt="pnpm test"

alias ..="cd .."
alias ...="cd ../.."
alias ll="ls -la"

alias hosts="sudo nvim /etc/hosts"
alias flushdns="sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder"
alias ip="curl -s ifconfig.me"
alias ports="lsof -i -P -n | grep LISTEN"

alias nukemodules="find . -name 'node_modules' -type d -prune -exec rm -rf {} +"

alias brm="brew update && brew upgrade && brew autoremove && brew cleanup"

killport() { kill $(lsof -t -i:"$1"); }

export EDITOR=nvim

# History
export HISTORY_IGNORE="(ls|ls *|ll|ll *|la|la *|cd|cd *|pwd|exit|clear|history|history *|bg|bg *|fg|fg *|top|htop|jobs|..|tmux|tmux *|zed|zed *|code|code *|cursor|cursor *|vim|vim *|nvim|nvim *|export *|*(password|PASSWORD|passwd|TOKEN=|token=|SECRET=|secret=|KEY=|key=|api_key|api-key|apikey|--token|--password|Authorization:|Bearer )*| *)"
export HISTSIZE=50000
export SAVEHIST=50000
export HISTFILE="$HOME/.zsh_history"
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS

zshaddhistory() {
  emulate -L zsh
  ## uncomment if HISTORY_IGNORE
  ## should use EXTENDED_GLOB syntax
  # setopt extendedglob
  [[ $1 != ${~HISTORY_IGNORE}[[:space:]] ]]
}

alias love='/Applications/love.app/Contents/MacOS/love'

export PATH="/opt/homebrew/opt/rustup/bin:$PATH"
