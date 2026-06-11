# 🌅 Vitesse for tmux

A [tmux](https://github.com/tmux/tmux) theme with the color palette of
[antfu/vscode-theme-vitesse](https://github.com/antfu/vscode-theme-vitesse).
Options use the `@vitesse_*` namespace and the palette uses `@thm_*`.

## ✨ Flavors

| Flavor      | `@vitesse_flavor` value | Background |
| ----------- | ----------------------- | ---------- |
| Dark        | `dark` (default)        | `#121212`  |
| Dark Soft   | `dark-soft`             | `#222222`  |
| Black       | `black`                 | `#000000`  |
| Light       | `light`                 | `#ffffff`  |
| Light Soft  | `light-soft`            | `#F1F0E9`  |

## 📦 Installation

### With [TPM](https://github.com/tmux-plugins/tpm) (recommended)

```tmux
set -g @plugin 'hungthai1401/tmux-vitesse'

set -g @vitesse_flavor 'dark' # dark, dark-soft, black, light, light-soft

run '~/.tmux/plugins/tpm/tpm'
```

Press `prefix + I` to install.

### Manual

```sh
git clone https://github.com/hungthai1401/tmux-vitesse ~/.config/tmux/plugins/vitesse
```

```tmux
set -g @vitesse_flavor 'dark'
run '~/.config/tmux/plugins/vitesse/vitesse.tmux'
```

Reload: `tmux source-file ~/.tmux.conf`

## 🎨 Configuration

Set these `@vitesse_*` options **before** the `run '.../vitesse.tmux'` line.

```tmux
set -g @vitesse_flavor 'dark'                 # dark, dark-soft, black, light, light-soft
set -g @vitesse_status_background 'none'      # default, none (transparent), or a color
set -g @vitesse_window_status_style 'rounded' # basic, rounded, slanted, none
set -g @vitesse_window_number_position 'left' # left, right
set -g @vitesse_window_flags 'none'           # none, icon, text
```

### Window tab text

Window tabs default to `#T` (the pane title). To change what they show, set
these **before** the `run` line:

```tmux
# Running application only:
set -g @vitesse_window_text " #{pane_current_command}"
set -g @vitesse_window_current_text " #{pane_current_command}"

# Or the current folder name (basename):
# set -g @vitesse_window_text " #{b:pane_current_path}"
# set -g @vitesse_window_current_text " #{b:pane_current_path}"
```

### Status line

No status modules ship with this build. Define `status-left` / `status-right`
yourself **after** the `run` line. A minimal transparent setup:

```tmux
set -g status-left ""
set -g status-left-length 0
set -g status-right ""
set -g status-right-length 0
```

### Copy / vim-mode highlight

Style the selection highlight without touching the pane background (preserves
terminal transparency):

```tmux
set -gF mode-style "fg=#{@thm_crust},bg=#{@thm_mauve},bold"
```

## 🌗 Auto light/dark switching (tmux 3.5+)

```tmux
set-hook -g client-light-theme {
  set -g @vitesse_flavor 'light'
  set -g @vitesse_reset 'true'
  run '~/.config/tmux/plugins/vitesse/vitesse.tmux'
}
set-hook -g client-dark-theme {
  set -g @vitesse_flavor 'dark'
  set -g @vitesse_reset 'true'
  run '~/.config/tmux/plugins/vitesse/vitesse.tmux'
}
```

## 🧩 Color palette

Vitesse colors are mapped onto the `@thm_*` variable set:

| Variable        | Dark      | Light     | Role (Vitesse)    |
| --------------- | --------- | --------- | ----------------- |
| `@thm_green`    | `#4d9375` | `#1e754f` | keyword / green   |
| `@thm_teal`     | `#5DA994` | `#2e8f82` | type              |
| `@thm_sky`      | `#5eaab5` | `#2993a3` | cyan              |
| `@thm_sapphire` | `#5d99a9` | `#2e808f` | interface         |
| `@thm_blue`     | `#6394bf` | `#296aa3` | blue              |
| `@thm_lavender` | `#80a665` | `#59873a` | function (accent) |
| `@thm_yellow`   | `#e6cc77` | `#bda437` | yellow            |
| `@thm_peach`    | `#d4976c` | `#a65e2b` | orange            |
| `@thm_red`      | `#cb7676` | `#ab5959` | red / operator    |
| `@thm_maroon`   | `#c98a7d` | `#b56959` | string            |
| `@thm_pink`     | `#d9739f` | `#a13865` | magenta           |
| `@thm_mauve`    | `#6872ab` | `#5a6aa6` | class             |

## 🙏 Credits

- Styling engine & structure: [catppuccin/tmux](https://github.com/catppuccin/tmux)
- Color palette: [antfu/vscode-theme-vitesse](https://github.com/antfu/vscode-theme-vitesse)

## 📄 License

MIT
