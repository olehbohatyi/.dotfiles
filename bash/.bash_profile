#!/usr/bin/env bash
# shellcheck shell=bash
#
# Login shells (e.g. macOS Terminal.app, TTY logins) source .bash_profile
# instead of .bashrc. Pull in .bashrc explicitly so login and non-login
# shells share the same prompt, functions, and aliases.

[ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc"
