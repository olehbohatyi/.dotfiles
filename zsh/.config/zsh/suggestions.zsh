# While you type, shows the rest of the command in grey, from your history.
# Right arrow takes it all. Esc, then F takes one word.

ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=100       # no suggestions for long pasted text
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'    # grey, from the terminal theme

# The plugin itself, v0.7.1, not changed. To update, replace the file:
# https://github.com/zsh-users/zsh-autosuggestions
[ -f "$HOME/.config/zsh/zsh-autosuggestions.zsh" ] && . "$HOME/.config/zsh/zsh-autosuggestions.zsh"
