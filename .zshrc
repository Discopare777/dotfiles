# main zsh settings

# Pywal integration - Load colors dynamically
[ -f ~/.cache/wal/colors.sh ] && source ~/.cache/wal/colors.sh

# Pywal integration - Brute-force terminal colors (from old bashrc)
[ -f ~/.cache/wal/sequences ] && cat ~/.cache/wal/sequences

alias vis="TERM=xterm-256color vis"
# source global shell alias & variables files
[ -f "$XDG_CONFIG_HOME/shell/alias" ] && source "$XDG_CONFIG_HOME/shell/alias"
[ -f "$XDG_CONFIG_HOME/shell/vars" ] && source "$XDG_CONFIG_HOME/shell/vars"
[ -f "$HOME/.config/shell/alias" ] && source "$HOME/.config/shell/alias" # Fallback if XDG isn't set

# load modules
zmodload zsh/complist
autoload -U compinit && compinit
autoload -U colors && colors

# cmp opts
zstyle ':completion:*' menu select
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS} ma=0\;33
zstyle ':completion:*' squeeze-slashes false

# main opts
setopt append_history inc_append_history share_history
setopt auto_menu menu_complete
setopt autocd
setopt auto_param_slash
setopt no_case_glob no_case_match
setopt globdots
setopt extended_glob
setopt interactive_comments
unsetopt prompt_sp
stty stop undef

# history opts
export XDG_CACHE_HOME="$HOME/.cache"
HISTSIZE=1000000
SAVEHIST=1000000
HISTFILE="$XDG_CACHE_HOME/zsh_history"
HISTCONTROL=ignoreboth

# fzf setup
source /usr/share/doc/fzf/examples/key-bindings.zsh
source /usr/share/doc/fzf/examples/completion.zsh

# binds
bindkey "^a" beginning-of-line
bindkey "^e" end-of-line
bindkey "^k" kill-line
bindkey "^j" backward-word
bindkey "^l" forward-word # Changed from ^k to avoid conflict
bindkey "^H" backward-kill-word
bindkey "^J" history-search-forward
bindkey "^K" history-search-backward


NEWLINE=$'\n'

# Top bar
echo -e "${NEWLINE}\x1b[38;5;8m it's $(date +'%l:%M%P' | tr -d ' ')   $(uptime -p | cut -c 4-)   $(uname -r) \033[0m"

# Prompt
PROMPT="${NEWLINE}%F{8}$SHELL %K{4}%F{0} %n %~ %k%f %F{4}❯%f "
# autosuggestions (Mint specific path)
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# syntax highlighting (Mint specific path)
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
export PATH=$PATH:$HOME/go/bin

# Quick music downloader controls
alias music-on="cd ~/music-grabber && docker compose up -d && echo 'Lidarr ready at http://localhost:8686'"
alias music-off="cd ~/music-grabber && docker compose down && echo 'Music stack stopped.'"

alias copy="xclip -selection clipboard"
export PATH="$HOME/.local/bin:$PATH:$HOME/go/bin"

export FZF_DEFAULT_COMMAND="rg --files --hidden --glob '!.git'"
# Use yazi to switch directories and bind it to ctrl-o
yazicd () {
    local tmp dir
    tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    command yazi "$@" --cwd-file="$tmp"
    if [ -f "$tmp" ]; then
        dir="$(cat "$tmp")"
        rm -f -- "$tmp"
        if [ -d "$dir" ] && [ "$dir" != "$PWD" ]; then
            cd -- "$dir"
            zle reset-prompt
        fi
    fi
}
zle -N yazicd
bindkey '^o' yazicd
