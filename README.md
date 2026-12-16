# Work Terminal

A Linux terminal setup with a gray Graphite theme, Kitty panes, tmux-style shortcuts, Neovim and GitHub Copilot CLI. Kitty handles local panes and tabs on its own. Use tmux when you want a session you can detach from and reattach to.

## Install

You'll need Git, internet access and a Linux desktop. Run as your normal user. The installer uses `sudo` only for missing system packages on systems with `apt-get`, `dnf` or `pacman`. On a managed machine, check that your organization allows the software and downloads first.

```bash
git clone https://github.com/chadayas/work-terminal.git
cd work-terminal
./install.sh
```

**Existing settings:** the installer replaces the `kitty`, `tmux` and `nvim` configuration directories rather than merging files. It moves changed directories and any legacy `~/.tmux.conf` into a `work-backup.*` directory under `${XDG_CONFIG_HOME:-$HOME/.config}` and prints its path. To see the plan before making changes, run `./install.sh --dry-run` instead.

The installer sets up Kitty, tmux, Git, ripgrep, a C compiler and supporting tools as needed. It installs a checksum-verified Neovim 0.11.7 release if Neovim 0.11+ isn't available, or a compatible Tree-sitter CLI if needed for Neovim 0.12+. These binary downloads support x86-64 and ARM64. It installs missing Copilot CLI via GitHub's installer, restores Neovim plugins and installs parsers for Bash, C, C++, JSON, Lua and Python. Allow time for the first build.

1. Open a **new Kitty window**. Kitty adds `~/.local/bin` to its PATH. For another terminal, add that directory to your shell's PATH if needed.
2. `cd` into a project and run `nvim`, or press **Ctrl+B**, release, then **e** to open Neovim alongside the shell. In Normal mode press **Space**, then **e** for the file tree.
3. Press **Ctrl+B**, then **g** to open Copilot in the current directory. Use `/login` if prompted. Cloning is public; Copilot still requires authorized access. No credentials are included.

### Update or restore

From the cloned repository:

```bash
git pull --ff-only
./install.sh
```

- `./install.sh --config-only` copies settings without installing software, restoring plugins or building parsers. Opening Neovim may still bootstrap lazy.nvim and missing plugins.
- `./install.sh --dry-run` previews the actions. Combine it with `--config-only` to preview just the settings.
- To undo configuration changes, close the apps, move the newly installed directories aside and move each saved directory back from the printed backup path. Restore a saved `.tmux.conf` to your home directory. This does not uninstall packages.
- To reload a running tmux server, run `tmux source-file "${XDG_CONFIG_HOME:-$HOME/.config}/tmux/tmux.conf"`.

## Keyboard reference

`+` means hold keys together. Spaces between keys mean press them in sequence. Letter case matters. Tables below cover the bindings defined by this setup, followed by useful built-in and plugin defaults.

### Kitty

**Prefix: `Ctrl+B`**. Release it, then press the key in the table. New tabs and panes start in the current directory.

| After prefix | Action |
| --- | --- |
| `e` / `g` | Open Neovim / Copilot in a side-by-side pane |
| `%` / `"` | Split side by side / top and bottom (US keyboard: `Shift+5` / `Shift+'`) |
| `h` / `j` / `k` / `l` | Focus left / down / up / right |
| Arrow keys | Focus the pane in that direction |
| `o` | Focus the next pane |
| `Ctrl+Left` / `Ctrl+Right` | Make the pane narrower / wider by five cells |
| `Ctrl+Up` / `Ctrl+Down` | Make the pane taller / shorter by five cells |
| `z` | Zoom the current pane or restore the splits |
| `x` | Close the pane with confirmation |
| `c` | Create a tab |
| `n` / `p` | Next / previous tab |
| `0`–`9` | Go to the numbered tab, starting at zero |
| `,` | Rename the tab |
| `[` | Open scrollback in a read-only vi overlay. Select lines with `V`, move with `j`/`k`, then `y` to copy and exit. `q` quits. |
| `]` | Paste from the system clipboard |
| `Ctrl+B` | Send a literal `Ctrl+B` to the running program, including nested tmux |

**No prefix:** `Super+F11` or `Ctrl+Shift+F` toggles fullscreen. Scrollback copying uses `/usr/bin/vi` with Vim-compatible options and `kitten clipboard`.

### tmux

Start a session with `tmux new -s work`, then reconnect with `tmux attach -t work`. Outside Kitty the tmux prefix is `Ctrl+B`. **Inside this Kitty configuration, press `Ctrl+B` twice** to pass the prefix through to tmux. For example, `Ctrl+B Ctrl+B g` opens Copilot in tmux rather than splitting Kitty.

| After tmux prefix | Action |
| --- | --- |
| `e` / `g` | Open Neovim / Copilot alongside the current pane in its working directory |
| `h` / `j` / `k` / `l` or arrows | Focus left / down / up / right |
| `Ctrl+Arrow` | Resize five cells in that direction; repeat without the prefix while the repeat timer is active |
| `%` / `"` | Split side by side / top and bottom |
| `o` / `z` / `x` | Next pane / toggle zoom / close pane |
| `c` / `n` / `p` | Create / next / previous window |
| `0`–`9` / `,` | Select window by number / rename window |
| `[` / `]` | Enter vi copy mode / paste tmux buffer |
| `d` / `?` | Detach / show all active tmux bindings |

In tmux copy mode, use `Space` to start selecting, `Enter` to copy and `q` to quit. System clipboard integration depends on the terminal.

### Neovim

Press `Esc` for Normal mode. **Space is the leader**: press it and pause for Which-key. Press `Space f`, `Space b` or `Space g` and pause to see that group. `Space e` toggles the explorer, not the editor pane.

| Keys | Action |
| --- | --- |
| `Space e` | Toggle Neo-tree |
| `Space f f` | Telescope: find files by name |
| `Space f g` | Telescope: search project contents with ripgrep |
| `Space f b` | Telescope: search open buffers |
| `Space b n` / `Space b p` | Bufferline: next / previous buffer |
| `Space b d` | Close the current buffer without forcing unsaved changes away |
| `Space g p` | Gitsigns: preview the change under the cursor |
| `]c` / `[c` | Next / previous Git change |
| `Ctrl+W h` / `j` / `k` / `l` | After `Ctrl+W`, focus the left / lower / upper / right Neovim window |
| `:w` / `:q` / `:wq` | Save / quit / save and quit; press `Enter` to run |
| `:Lazy` | Inspect installed plugins |
| `:WorkParsers` / `:WorkCheck` | Install language parsers / check plugins and parsers; restart Neovim between these commands |

Bufferline shows open files, not Kitty tabs. Lualine shows mode, branch and file information. Treesitter highlights supported languages; Gitsigns marks changes in the gutter. These work automatically.

#### Neo-tree defaults

| Keys | Action |
| --- | --- |
| `j` / `k`, `Enter` | Move down / up, open file or expand directory |
| `s` / `S` / `t` | Open in vertical split / horizontal split / Neovim tab |
| `P` / `Esc` | Toggle preview / cancel preview |
| `H` / `R` | Toggle hidden files / refresh |
| `/` / `Ctrl+X` | Find in tree / clear filter |
| `Backspace` / `.` | Go up a directory / set root |
| `C` / `z` | Close node / collapse all |
| `a` / `A` | Create file / directory |
| `r` / `d` | Rename / delete |
| `y` / `x` / `p` | Copy / cut / paste a file in the tree |
| `[g` / `]g` | Previous / next Git-modified file |
| `?` / `q` | Show all bindings for the current tree / close tree |

#### Telescope defaults

Type to filter. `Ctrl+N` / `Ctrl+P` move through results. `Enter` opens a match; `Ctrl+V`, `Ctrl+X` or `Ctrl+T` open it in a vertical split, horizontal split or new tab. `Ctrl+C` cancels from Insert mode. `Esc` switches to Normal mode; press `Esc` again to close. Use `Ctrl+/` in Insert mode or `?` in Normal mode for mappings.

#### Editing and LaTeX

- Autopairs closes brackets and quotes in Insert mode. With nvim-surround, `ysiw"` wraps a word in double quotes, `ds"` removes surrounding quotes, and `cs"'` replaces double quotes with single quotes. In Visual mode, `S` followed by a delimiter wraps the selection. See `:help nvim-surround` for more.
- Insert-mode abbreviations: `\E` expands to `\mathbb{E}`, `\V` to `\mathrm{Var}`, and `\P` to `\mathbb{P}` when followed by a delimiter. These are global, not restricted to TeX files.
- VimTeX loads for TeX files. Its local leader is `\`: `\ll` toggles compilation and `\lv` opens the viewer. Install `latexmk`, a TeX distribution and Zathura separately if you need that workflow.

For the full live mapping list, run `:map` or `:imap` in Neovim. Use `:verbose nmap <Space>e` to see where a mapping was defined.
