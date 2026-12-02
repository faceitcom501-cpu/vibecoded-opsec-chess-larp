# OPSEC: Terminal Cinema

A Linux terminal menu featuring chess-themed edits, secret menus, Project Boom,
and an Android 14-inspired deep-space terminal easter egg.

## Features

- fzf-powered terminal menu
- Four terminal video edits
- Hidden classified access code
- Project Boom sequence
- Ctrl+G deep-space easter egg
- Installer and uninstaller

## Requirements

- Bash
- fzf
- gum
- chafa
- mpv
- ffmpeg (provides ffplay)

Hyprland is optional. It is only used for the fullscreen effect in Project Boom.

## Install

Clone or download this repository, enter its directory, then run:

```bash
chmod +x install.sh
./install.sh
```

Launch it with:

```bash
opsec
```

## Uninstall

From the project directory, run:

```bash
./uninstall.sh
```

## Controls

- Use arrow keys to navigate the menu.
- Press Enter to select an item.
- Press Ctrl+G inside the menu to launch the deep-space easter egg.
- Use W, A, S, D to navigate in the space easter egg.
- Press Q to leave the space easter egg.

## Notes

The media files are stored in `assets/`. Keep their filenames and folder
structure unchanged unless you also update the paths in the scripts.
Only redistribute media that you own or have permission to share.
