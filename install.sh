#!/usr/bin/env bash
set -euo pipefail

src=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
config=${XDG_CONFIG_HOME:-$HOME/.config}
preview=false
configs_only=false
for arg in "$@"; do
    case $arg in
        --dry-run) preview=true ;;
        --config-only) configs_only=true ;;
        *) echo "Usage: bash install.sh [--dry-run] [--config-only]" >&2; exit 2 ;;
    esac
done

if (( EUID == 0 )); then
    echo 'Run as your normal user, not with sudo.' >&2
    exit 1
fi

run() {
    if $preview; then printf '%q ' "$@"; printf '\n'; else "$@"; fi
}
has() { command -v "$1" >/dev/null; }

# Keep the package separate from the live config, including on repeat runs.
for app in kitty tmux nvim; do
    [[ -d $src/$app ]] || { echo "Missing package directory: $src/$app" >&2; exit 1; }
    if [[ $src == "$(realpath -m "$config/$app")"/* ]]; then
        echo "Extract the package outside $config/$app first." >&2
        exit 1
    fi
done

if ! $configs_only; then
    packages=()
    for tool in kitty tmux git curl; do
        has "$tool" || packages+=("$tool")
    done
    has nvim || packages+=(neovim)
    [[ -x /usr/bin/vi ]] || packages+=(vim)
    if (( ${#packages[@]} )); then
        if has apt-get; then
            run sudo apt-get update
            run sudo apt-get install -y "${packages[@]}"
        elif has dnf; then
            run sudo dnf install -y "${packages[@]}"
        elif has pacman; then
            run sudo pacman -S --needed "${packages[@]}"
        else
            echo "Install these packages manually first: ${packages[*]}" >&2
            exit 1
        fi
    fi

    if ! has copilot && [[ ! -x $HOME/.local/bin/copilot ]]; then
        echo 'Installing GitHub Copilot CLI from https://gh.io/copilot-install into ~/.local/bin'
        if ! $preview; then
            installer=$(mktemp)
            trap 'rm -f -- "$installer"' EXIT
            curl -fsSL https://gh.io/copilot-install -o "$installer"
            PREFIX="$HOME/.local" bash "$installer"
        fi
    fi
    if ! has copilot; then
        echo 'For this session: export PATH="$HOME/.local/bin:$PATH". Ensure your login PATH includes ~/.local/bin before starting Kitty.'
        export PATH="$HOME/.local/bin:$PATH"
    fi
    if ! $preview; then
        copilot --version
        nvim --headless -u NONE -i NONE '+if !has("nvim-0.9") | cquit | endif' +qa || {
            echo 'Install a working Neovim 0.9 or newer before continuing.' >&2
            exit 1
        }
    fi
fi

backup=''
save_existing() {
    local path=$1
    [[ -e $path || -L $path ]] || return 0
    if [[ -z $backup ]]; then
        if $preview; then backup="$config/work-backup.XXXXXX"; else backup=$(mktemp -d "$config/work-backup.XXXXXX"); fi
        echo "Previous settings: $backup"
    fi
    run mv -- "$path" "$backup/"
}

run mkdir -p -- "$config"
# tmux reads the legacy file in preference to the XDG config.
save_existing "$HOME/.tmux.conf"
for app in kitty tmux nvim; do
    dest=$config/$app
    if [[ -d $dest ]] && diff -qr --no-dereference "$src/$app" "$dest" >/dev/null; then
        echo "Unchanged: $dest"
        continue
    fi
    save_existing "$dest"
    run cp -R -- "$src/$app" "$dest"
    echo "Config: $dest"
done

if ! $configs_only; then
    run nvim --headless -i NONE '+Lazy! restore' +qa
fi
if ! $preview; then
    echo 'Open a new Kitty window. Ctrl+B then E opens Neovim; Ctrl+B then G opens Copilot. Use /login to sign in.'
fi
