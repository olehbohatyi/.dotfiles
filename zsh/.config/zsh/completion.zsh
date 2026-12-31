# What Tab suggests: git branches, options, files.

# Load zsh's completion system. Its cache lives in ~/.cache, not in $HOME.
mkdir -p "$HOME/.cache/zsh"
autoload -Uz compinit && compinit -d "$HOME/.cache/zsh/zcompdump"

# Files in the same colors as in ls, see LS_COLORS in ~/.config/shell/env.sh.
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# Move through the list with Tab and the arrows.
zstyle ':completion:*' menu select

# Small letters also match capital ones: read -> README.md
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
