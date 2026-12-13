#!/bin/sh
set -eu

append_line() {
    line=$1
    file=$2
    if ! grep -Fqx "$line" "$file" 2>/dev/null; then
        printf '\n%s\n' "$line" >> "$file"
    fi
}

# Expand HOME when the shell reads the startup file, not while installing it.
# shellcheck disable=SC2016
env_line='[ ! -f "$HOME/.config/shell/env.sh" ] || . "$HOME/.config/shell/env.sh"'
# shellcheck disable=SC2016
aliases_line='[ ! -f "$HOME/.config/shell/aliases.sh" ] || . "$HOME/.config/shell/aliases.sh"'

for profile in "$HOME/.profile" "$HOME/.bashrc" "$HOME/.bash_profile" "$HOME/.bash_login" "$HOME/.zshenv" "$HOME/.zprofile" /etc/sandbox-persistent.sh; do
    # Do not create files that would shadow .profile or belong to the system.
    case "$profile" in
        "$HOME/.bash_profile"|"$HOME/.bash_login"|"$HOME/.zprofile"|/etc/sandbox-persistent.sh)
            [ -f "$profile" ] || continue ;;
    esac
    append_line "$env_line" "$profile"
done

for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
    append_line "$aliases_line" "$rc"
done
