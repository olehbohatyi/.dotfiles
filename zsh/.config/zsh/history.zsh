# The commands you typed: how many are kept, and how to find them again.

# Keep a lot. The macOS default is only 1000, older commands are lost.
HISTSIZE=100000
SAVEHIST=100000

setopt INC_APPEND_HISTORY     # save at once, not when the window closes
setopt HIST_IGNORE_ALL_DUPS   # keep a repeated command once, the latest
setopt HIST_IGNORE_SPACE      # do not save a command that starts with a space
setopt HIST_REDUCE_BLANKS     # save without extra spaces

# Up and Down look only through commands that start with what is already typed:
# git + Up -> the last git commands. On an empty line they work as usual.
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search
