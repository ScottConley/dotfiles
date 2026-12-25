# 🌿 Catppuccin Mocha Arch + Hyprland Dotfiles

Personal Arch Linux configuration files themed around **Catppuccin Mocha** and managed with **GNU Stow** [0.1.8].

## ✨ Stack Overview

| Component | Tool | Notes |
| :--- | :--- | :--- |
| **Window Manager** | [Hyprland](https://hyprland.org) | Lua-configured (`hyprland.lua`) with 5-workspace workflow & transparency |
| **Status Bar** | [Waybar](https://github.com) | Compact Catppuccin Mocha pill bar with persistent workspace icons |
| **Terminal** | [Kitty](https://kovidgoyal.net) | Catppuccin Mocha theme, `JetBrainsMono Nerd Font Mono`, translucent background |
| **Shell & Prompt** | [Zsh](https://zsh.org) + [Starship](https://starship.rs) | `catppuccin-powerline` preset, autosuggestions, syntax highlighting, `setwall` & `venv` helpers |
| **Editor** | [Neovim](https://neovim.io) | Lazy.nvim, Catppuccin Mocha, Lualine, Bufferline, Neo-tree, Telescope, Blink.cmp, Conform (Ruff/StyLua), Pyright |
| **App Launcher** | [Wofi](https://sr.ht) | Centered Catppuccin Mocha menu (`Super + Space`) |
| **Notifications** | [Mako](https://github.com) | Lightweight Wayland daemon styled with Mocha surfaces & Mauve borders |
| **Wallpaper & Lock** | `hyprpaper`, `hyprlock`, `hypridle` | Unified wallpaper management synced across desktop, lock screen, and SDDM |

---

## 📂 Repository Structure

Organized for **GNU Stow** so each top-level directory mirrors `$HOME` [0.1.8]:

```text
dotfiles/
├── hypr/       # Hyprland, hyprpaper, hyprlock, and hypridle configs
├── kitty/      # Kitty terminal config and Catppuccin Mocha theme
├── mako/       # Mako notification daemon styling
├── nvim/       # Modular Neovim configuration (plugins, keymaps, LSP, formatting)
├── starship/   # Starship prompt configuration (starship.toml)
├── waybar/     # Waybar layout (config.jsonc) and Mocha stylesheet
├── wofi/       # Wofi launcher config and stylesheet
└── zsh/        # Zsh configuration (.zshrc), aliases, and helper functions
Use code with caution.

🚀 Quick Installation (Fresh Arch Setup)


1. Install Dependencies

bash
sudo pacman -S --needed \
  hyprland hyprpaper hyprlock hypridle waybar wofi mako \
  kitty zsh zsh-autosuggestions zsh-syntax-highlighting starship \
  neovim stylua ripgrep fd git stow wl-clipboard brightnessctl \
  ttf-jetbrains-mono-nerd
Use code with caution.

2. Clone & Symlink with GNU Stow

bash
git clone git@github.com:ScottConley/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow hypr kitty mako nvim starship waybar wofi zsh
Use code with caution.

3. Switch Default Shell to Zsh

bash
chsh -s /usr/bin/zsh
Use code with caution.

⌨️ Highlights & Custom Helpers

• 5-Workspace Workflow: Dedicated persistent workspaces for Terminal (1), Browser (2), Dev (3), Music (4), and Communication (5).
• Unified Wallpaper Switcher (setwall): Updates the active hyprpaper wallpaper, hyprlock background, and SDDM login background in a single command (setwall ~/wallpaper/image.png).
• Python Helpers: Quick venv and act aliases in .zshrc, paired with Pyright LSP, Ruff auto-formatting on save, and <leader>r terminal execution inside Neovim.
