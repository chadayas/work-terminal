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
    has rg || packages+=(ripgrep)
    has cc || packages+=(gcc)
    has tar || packages+=(tar)
    has gzip || packages+=(gzip)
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

    # Distro packages can be too old for Neo-tree and Treesitter. Install
    # verified releases locally without replacing existing user binaries.
    local_bin=$HOME/.local/bin
    export PATH="$local_bin:$PATH"
    if ! $preview; then
        tmp=$(mktemp -d)
        trap 'rm -rf -- "$tmp"' EXIT
    fi
    arch=$(uname -m)
    [[ $arch != aarch64 ]] || arch=arm64
    download() {
        local url=$1 hash=$2
        echo "Downloading $url"
        if ! $preview; then
            curl -fsSL "$url" -o "$tmp/download"
            printf '%s  %s\n' "$hash" "$tmp/download" | sha256sum -c -
        fi
    }

    if ! has nvim || ! nvim --headless -u NONE -i NONE '+if !has("nvim-0.11") | cquit | endif' +qa; then
        case $arch in
            x86_64) hash=38a7c6317f94503841096c00e8fde05ef04b9472fc9d7d62b6e033cecd6f7991 ;;
            arm64) hash=99bb3c53604e83ce18fc0b459e34cf1a5e212f4e5fbe2eb136b3c18092ae9905 ;;
            *) echo 'Install Neovim 0.11+ for this architecture first.' >&2; exit 1 ;;
        esac
        download "https://github.com/neovim/neovim/releases/download/v0.11.7/nvim-linux-$arch.tar.gz" "$hash"
        if ! $preview; then
            prefix=$HOME/.local/opt/nvim-0.11.7
            mkdir -p "$local_bin" "$prefix"
            tar -xzf "$tmp/download" --strip-components=1 -C "$prefix"
            ln -s "$prefix/bin/nvim" "$local_bin/nvim"
        fi
    elif nvim --headless -u NONE -i NONE '+if !has("nvim-0.12") | cquit | endif' +qa; then
        if ! has tree-sitter || ! printf '%s\n' 0.26.1 "$(tree-sitter --version | cut -d' ' -f2)" | sort -VC; then
            case $arch in
                x86_64) arch=x64; hash=2b9595064a7d9dbe208c6f09f521d73061f8039e4ffcc2fd08979d249aeabb54 ;;
                arm64) hash=7beef62e5d2683085b87188be83b1a73c59229110a125c5f12d922ae57789a7a ;;
                *) echo 'Install tree-sitter-cli >= 0.26.1 first.' >&2; exit 1 ;;
            esac
            download "https://github.com/tree-sitter/tree-sitter/releases/download/v0.26.6/tree-sitter-linux-$arch.gz" "$hash"
            if ! $preview; then
                mkdir -p "$local_bin"
                gzip -dc "$tmp/download" > "$tmp/tree-sitter"
                chmod +x "$tmp/tree-sitter"
                mv -n "$tmp/tree-sitter" "$local_bin/"
                [[ ! -e $tmp/tree-sitter ]] || { echo "Upgrade $local_bin/tree-sitter first" >&2; exit 1; }
            fi
        fi
    fi

    if ! has copilot; then
        echo 'Installing GitHub Copilot CLI from https://gh.io/copilot-install into ~/.local/bin'
        if ! $preview; then
            installer=$tmp/copilot-install
            curl -fsSL https://gh.io/copilot-install -o "$installer"
            PREFIX="$HOME/.local" bash "$installer"
        fi
    fi
    if ! $preview; then
        copilot --version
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
    # Lazy drops the inactive Neovim version's parser pin when restoring.
    if [[ ! $src/nvim/lazy-lock.json -ef $config/nvim/lazy-lock.json ]]; then
        run cp -- "$src/nvim/lazy-lock.json" "$config/nvim/lazy-lock.json"
    fi
    for step in WorkParsers WorkCheck; do
        run nvim --headless -i NONE "+lua local ok, err = pcall(vim.cmd, '$step'); if not ok then print(err); vim.cmd('cquit') end" +qa
    done
    echo
fi
if ! $preview; then
    echo 'Open a new Kitty window. Ctrl+B then E opens Neovim; Ctrl+B then G opens Copilot. Use /login to sign in.'
fi
