#!/usr/bin/env bash
# shellcheck shell=bash
#
# Login shells (e.g. macOS Terminal.app, TTY logins) source .bash_profile
# instead of .bashrc. Pull in .bashrc explicitly so login and non-login
# shells share the same prompt, functions, and aliases.

# macOS: no reminder that zsh is the default shell now.
export BASH_SILENCE_DEPRECATION_WARNING=1

[ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc"
