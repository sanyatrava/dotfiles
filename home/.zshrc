# ============ История ============
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS EXTENDED_HISTORY

# ============ Поведение ============
setopt AUTO_CD INTERACTIVE_COMMENTS NO_BEEP
export EDITOR=nvim
export VISUAL=nvim
export PATH="$HOME/.local/bin:$PATH"

# ============ Автодополнение ============
autoload -Uz compinit && compinit -d ~/.cache/zcompdump
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors ''

# ============ Горячие клавиши ============
bindkey -e                                   # emacs-режим

# «Слово» — только буквы/цифры (путь /usr/lib стирается по частям, а не целиком)
WORDCHARS='*?[]~&;!#$%^(){}<>'

bindkey '^[[1;5C' forward-word               # Ctrl + →  : слово вправо
bindkey '^[[1;5D' backward-word              # Ctrl + ←  : слово влево
bindkey '^H'      backward-kill-word         # Ctrl + Backspace : стереть слово назад
bindkey '^[[3;5~' kill-word                  # Ctrl + Delete    : стереть слово вперёд
bindkey '^[^?'    backward-kill-word         # Alt  + Backspace : то же

bindkey '^[[H'  beginning-of-line            # Home
bindkey '^[[F'  end-of-line                  # End
bindkey '^[[1~' beginning-of-line
bindkey '^[[4~' end-of-line
bindkey '^[OH'  beginning-of-line
bindkey '^[OF'  end-of-line
bindkey '^[[3~' delete-char                  # Delete

# ↑ / ↓ ищут в истории по уже набранному началу команды
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

# PgUp / PgDn прокручивают терминал (это делает сам kitty, см. kitty.conf)

# ============ Алиасы ============
if command -v lsd >/dev/null 2>&1; then
    alias ls='lsd'
    alias ll='lsd -lA'
    alias la='lsd -A'
    alias lt='lsd --tree'
fi
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
alias vim='nvim'
alias v='nvim'

# ============ Промпт ============
PROMPT=$'%F{white}┌[%F{red}%n%F{white}@%m] \n└[%~]> %f'
RPROMPT='%(?..%F{red}[%?]%f)'

# ============ Цвета подсветки (чёрный фон, кремовый текст) ============
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[default]='fg=#cdc8b2'
ZSH_HIGHLIGHT_STYLES[command]='fg=#f2eedd,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#cdc8b2'
ZSH_HIGHLIGHT_STYLES[function]='fg=#cdc8b2,underline'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#cdc8b2,underline'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#8a8673,bold'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#bdb58f,bold'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#000000,bg=#d4223a'
ZSH_HIGHLIGHT_STYLES[string]='fg=#a8b08a'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#a8b08a'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#a8b08a'
ZSH_HIGHLIGHT_STYLES[path]='fg=#cdc8b2,underline'
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#cdc8b2'
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#8a8673'
ZSH_HIGHLIGHT_STYLES[numeric]='fg=#bdb58f'
ZSH_HIGHLIGHT_STYLES[assign]='fg=#9aa3a8'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#55534a'
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=#9aa3a8'
ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]='fg=#9aa3a8'
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#55534a'

# ============ Плагины (подсветка синтаксиса — строго последней) ============
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
