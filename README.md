# hypr-config

hyprland config for Arch Linux, written in Lua

## Install

```sh
sudo pacman -S hyprland hyprlock hypridle hyprpaper hyprpolkitagent \
  waybar wofi mako kitty tmux dolphin firefox cliphist wl-clipboard \
  grim slurp libnotify brightnessctl playerctl network-manager-applet blueman flameshot

git clone git@github.com:LEEDASILVA/hypr-config.git ~/.config/hypr
```

Put a wallpaper at `~/Pictures/Wallpapers/wall0.png`

## Files

- `hyprland.lua` loads everything in `conf/`
- `conf/` has monitors, input, look, rules, keybinds and autostart
- `scripts/power-menu.sh` is the power menu
- `hyprlock.conf`, `hypridle.conf` and `hyprpaper.conf` set the lock screen, idle and wallpaper

## Keys

Press `SUPER + /` to see this list on screen

### Apps

| Keys             | Action            |
| ---------------- | ----------------- |
| `SUPER + Return` | Terminal          |
| `SUPER + B`      | Browser           |
| `SUPER + E`      | File manager      |
| `SUPER + D`      | App launcher      |
| `SUPER + V`      | Clipboard history |
| `` SUPER + ` ``  | Dropdown terminal |

### Windows

| Keys                        | Action                                 |
| --------------------------- | -------------------------------------- |
| `SUPER + Q`                 | Close                                  |
| `SUPER + F`                 | Fullscreen                             |
| `SUPER + SHIFT + F`         | Maximize                               |
| `SUPER + Space`             | Toggle floating                        |
| `SUPER + H/J/K/L`           | Move focus                             |
| `SUPER + SHIFT + H/J/K/L`   | Move window                            |
| `SUPER + R`, then `H/J/K/L` | Resize (`Escape` or `Return` to leave) |
| `SUPER + I`                 | Toggle split direction                 |
| `SUPER + G`                 | Toggle tab group                       |
| `SUPER + N`                 | Next tab in group                      |
| `SUPER + left mouse`        | Drag window                            |
| `SUPER + right mouse`       | Resize window                          |

### Workspaces

| Keys                               | Action                            |
| ---------------------------------- | --------------------------------- |
| `SUPER + 1-0`                      | Go to workspace 1-10              |
| `SUPER + SHIFT + 1-0`              | Send window to workspace 1-10     |
| `SUPER + Tab`                      | Previous workspace                |
| `SUPER + scroll` or 3-finger swipe | Next / previous workspace         |
| `SUPER + CTRL + H/J/K/L`           | Move workspace to another monitor |
| `SUPER + S`                        | Toggle scratchpad                 |
| `SUPER + SHIFT + S`                | Send window to scratchpad         |

### System

| Keys                | Action                                 |
| ------------------- | -------------------------------------- |
| `SUPER + X`         | Power menu                             |
| `SUPER + Escape`    | Lock screen                            |
| `SUPER + SHIFT + M` | Log out                                |
| `SUPER + SHIFT + N` | Do not disturb                         |
| `Print`             | Screenshot with Flameshot              |
| `SUPER + Print`     | Screenshot region to clipboard         |
| `SHIFT + Print`     | Screenshot to `~/Pictures/Screenshots` |

Volume, mute, brightness and media keys also work, including on the lock screen.
