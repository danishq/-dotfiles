# ───────────── History ─────────────
HISTFILE=~/.zsh_history
HISTSIZE=200000
SAVEHIST=200000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt INC_APPEND_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_SAVE_NO_DUPS

# ───────────── PATH ────────────────
export PATH="$HOME/.local/bin:$PATH"
#export JAVA_HOME=/usr/lib/jvm/java-17-openjdk
export PATH=$JAVA_HOME/bin:$PATH

export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH

# ───────────── Completion ──────────
autoload -Uz compinit
compinit -d ~/.zcompdump-$HOST
#
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' menu select
## plugins
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ───────────── Prompt ──────────────
eval "$(oh-my-posh init zsh --config ~/Documents/-dotfiles/oh-my-posh/oh-my-posh-theme/negligible_updated.omp.json)"

# ───────────── Navigation ──────────
eval "$(zoxide init zsh)"

setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS


# ───────────── Vim Mode ────────────
bindkey -v

# Cursor colors
ZSH_CURSOR_RED='\e]12;#ef4444\a'
ZSH_CURSOR_BLUE='\e]12;#3b82f6\a'

# Change cursor according to Vim mode
function zle-keymap-select {
  if [[ $KEYMAP == vicmd ]]; then
    RPS1="-N-"
    printf '\e[4 q'
    printf '%b' "$ZSH_CURSOR_RED"
  else
    RPS1="-I-"
    printf '\e[4 q'
    printf '%b' "$ZSH_CURSOR_BLUE"
  fi

  zle reset-prompt
}
zle -N zle-keymap-select

# Initialize Insert mode
function zle-line-init {
  zle-keymap-select
}
zle -N zle-line-init

# Reset cursor before external commands
function preexec {
  printf '\e[2 q'
  printf '%b' "$ZSH_CURSOR_BLUE"
}

# Restore Insert cursor when prompt returns
function precmd {
  printf '\e[2 q'
  printf '%b' "$ZSH_CURSOR_BLUE"
}

# Faster Escape
bindkey -M viins 'jk' vi-cmd-mode





# ───────────── Vim Mode ────────────
#bindkey -v
#
## show mode indicator (INSERT / NORMAL)
#function zle-keymap-select {
#  if [[ $KEYMAP == vicmd ]]; then
#    RPS1="-N-"
#  else
#    RPS1="-I-"
#  fi
#  zle reset-prompt
#}
#zle -N zle-keymap-select
#
#function zle-line-init {
#  zle-keymap-select
#}
#zle -N zle-line-init
#
## faster escape
#bindkey -M viins 'jk' vi-cmd-mode

# ───────────── History search ──────
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# ───────────── Aliases ─────────────
alias cl='clear'
alias ll='ls -l'
alias reload='source ~/.zshrc'
alias zshconfig='nvim ~/.zshrc'
alias gitlog='git log --oneline'
alias gits='git status'
alias servenow='python3 -m http.server 8000'
alias cal='ncal -b'
alias gst='git stash push -m "poplater"'
alias gsp='git stash pop'
alias mongosh='docker exec -it mongodb-local mongosh -u admin -p admin --authenticationDatabase admin'

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# opencode
export PATH=/home/danish/.opencode/bin:$PATH
export PATH=$PATH:/usr/sbin
export PATH=$PATH:/snap/bin
export XDG_DATA_DIRS="$XDG_DATA_DIRS:/var/lib/snapd/desktop"
alias fd=fdfind
export PATH="$HOME/develop/flutter/bin:$PATH"


export ANDROID_HOME=$HOME/Android/Sdk
export ANDROID_SDK_ROOT=$ANDROID_HOME

export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
export HUSKY=0

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


# opencode
export PATH=/home/dqure/.opencode/bin:$PATH
# Added by Antigravity CLI installer
export PATH="/home/danish/.local/bin:$PATH"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/danish/miniforge3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/danish/miniforge3/etc/profile.d/conda.sh" ]; then
        . "/home/danish/miniforge3/etc/profile.d/conda.sh"
    else
        export PATH="/home/danish/miniforge3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# >>> mamba initialize >>>
# !! Contents within this block are managed by 'mamba shell init' !!
export MAMBA_EXE='/home/danish/miniforge3/bin/mamba';
export MAMBA_ROOT_PREFIX='/home/danish/miniforge3';
__mamba_setup="$("$MAMBA_EXE" shell hook --shell zsh --root-prefix "$MAMBA_ROOT_PREFIX" 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__mamba_setup"
else
    alias mamba="$MAMBA_EXE"  # Fallback on help from mamba activate
fi
unset __mamba_setup
# <<< mamba initialize <<<
