# History settings
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY

# Smart tab-completion
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Plugins (autosuggestions + syntax highlighting)
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Start Starship prompt
eval "$(starship init zsh)"

setwall() {
    local img="$(realpath "$1")"
    ln -sf "$img" "$HOME/wallpaper/current.png"
    killall hyprpaper 2>/dev/null
    nohup hyprpaper >/dev/null 2>&1 & disown
    # sudo cp "$img" /usr/share/sddm/themes/catppuccin-mocha-lavender/backgrounds/current.png
}

act() {
    local dir="$PWD"
    while [[ "$dir" != "/" ]]; do
        if [[ -f "$dir/.venv/bin/activate" ]]; then
            source "$dir/.venv/bin/activate"
            return 0
        fi
        dir="${dir:h}"
    done
    echo "No .venv found in current or parent directories."
    return 1
}

export SUDO_EDITOR="nvim"

alias update='yay -Syu' # Full system & AUR update
alias cleanup='sudo pacman -Rns $(pacman -Qtdq)' # Remove unused orphan dependencies
alias pacclean='sudo paccache -r' # Clear old cached package versions
alias pacsearch='pacman -Ss'
alias aursearch='yay -Ss'

alias v='nvim'
alias vconf='nvim ~/.config/nvim/lua/plugins/init.lua'
alias vkeys='nvim ~/.config/nvim/lua/keybinds.lua'
alias hconf='nvim ~/.config/hypr/hyprland.lua'
alias zconf='nvim ~/.zshrc'

alias zshreload='source ~/.zshrc'
alias wreload='pkill waybar; nohup waybar >/dev/null 2>&1 & disown'

alias dots='cd ~/dotfiles && git status'
alias dotpush='git -C ~/dotfiles add . && git -C ~/dotfiles commit -m "Update dotfiles" && git -C ~/dotfiles push'

alias py='python'
alias venv='python -m venv .venv && source .venv/bin/activate' # Create and activate local virtual environment

alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
