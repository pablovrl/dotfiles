# Dotfiles

Shared configuration for macOS and Linux.

## Shared shell aliases (Bash and Zsh)

Add this line to `~/.zshrc`, adjusting the path if you clone the repository elsewhere:

```zsh
source ~/work/dotfiles/shell/aliases.sh
```

Reload the configuration:

```zsh
source ~/.zshrc
```

These aliases also work in Bash (Omarchy's default shell). Add this after
Omarchy's default configuration in `~/.bashrc`:

```bash
if [[ -r "$HOME/Work/dotfiles/shell/aliases.sh" ]]; then
  source "$HOME/Work/dotfiles/shell/aliases.sh"
fi
```

Open a new terminal or run `source ~/.bashrc` to load them. Shared aliases
override any defaults with the same name. The `zshconf` alias still edits
`~/.zshrc`; it is intended for Zsh users.

## VS Code settings

`vscode/settings.json` contains shared user settings only (no keybindings,
snippets, or extension list). Link it from the repository root:

```sh
# Linux:
target="$HOME/.config/Code/User/settings.json"
# On macOS, use instead:
# target="$HOME/Library/Application Support/Code/User/settings.json"
mkdir -p "$(dirname "$target")"
if [ -e "$target" ] || [ -L "$target" ]; then
    mv "$target" "$target.backup-$(date +%Y%m%d%H%M%S)"
fi
ln -s "$PWD/vscode/settings.json" "$target"
```

VS Code reads the settings directly from the repository. Changes made through
VS Code's settings editor also update the tracked file.

## Kitty

The configuration in `kitty/kitty.conf` contains the active settings from the
original configuration, without Kitty's commented examples.

Link it on macOS or Linux, adjusting the repository path if needed:

```sh
mkdir -p ~/.config/kitty
if [ -e ~/.config/kitty/kitty.conf ] || [ -L ~/.config/kitty/kitty.conf ]; then
    mv ~/.config/kitty/kitty.conf ~/.config/kitty/kitty.conf.backup-$(date +%Y%m%d%H%M%S)
fi
ln -s ~/work/dotfiles/kitty/kitty.conf ~/.config/kitty/kitty.conf
```

Restart Kitty to load the configuration. `super` means Command on macOS and
the Super/Windows key on Linux.

## Omarchy (Linux only)

These settings require Omarchy and Hyprland's Lua configuration:

- `omarchy/foot/foot.ini`: Foot with JetBrainsMono Nerd Font at size 16,
  retaining Omarchy's live theme integration.
- `omarchy/hypr/floating-terminals.lua`: opens Omarchy floating terminals
  centered at 60% of the monitor's width and height, without resizing other apps.
- `omarchy/hypr/keyboard.lua`: US International keyboard layout (`us`, variant
  `intl`), with dead keys for accents.
- `omarchy/hypr/appearance.lua`: opaque windows and small inner/outer gaps (5),
  keeping window borders.

Install from this repository's root (backs up existing files):

```sh
mkdir -p ~/.config/foot ~/.config/hypr
for file in foot/foot.ini hypr/floating-terminals.lua hypr/keyboard.lua hypr/appearance.lua; do
    target="$HOME/.config/$file"
    if [ -e "$target" ] || [ -L "$target" ]; then
        mv "$target" "$target.backup-$(date +%Y%m%d%H%M%S)"
    fi
    ln -s "$PWD/omarchy/$file" "$target"
done
```

Add this line at the end of `~/.config/hypr/hyprland.lua`, after Omarchy's
defaults. If the floating-terminal handler is already inline there, replace
that handler with this line instead of loading it twice:

```lua
require("hypr.floating-terminals")
require("hypr.appearance")
```

Add this line to `~/.config/hypr/input.lua` to apply the keyboard layout:

```lua
require("hypr.keyboard")
```

Validate and reload:

```sh
hyprctl reload
hyprctl configerrors
```

Open a new Foot window to apply its font settings. The floating-terminal
handler applies to newly opened windows. Once linked, the desktop reads these
files directly from this repository.
