# shellcheck shell=sh
# Settings that programs read only from environment variables, shared by bash
# and zsh. A program that finds its own config file doesn't need a line here.

# --- ripgrep ---
# It doesn't look for its config on its own, and prints an error on every search
# when the file is missing, so the path is set only when the file is there.
if [ -f "$HOME/.config/ripgrep/config" ]; then
  export RIPGREP_CONFIG_PATH="$HOME/.config/ripgrep/config"
fi
