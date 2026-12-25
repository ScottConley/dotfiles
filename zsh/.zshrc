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

# Helpful aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias v='nvim'

# Start Starship prompt
eval "$(starship init zsh)"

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
alias dots='cd ~/dotfiles && git status'
alias dotpush='git -C ~/dotfiles add . && git -C ~/dotfiles commit -m "Update dotfiles" && git -C ~/dotfiles push'
alias zshreload='source ~/.zshrc'

alias py='python'
alias venv='python -m venv .venv && source .venv/bin/activate' # Create and activate local virtual environment
alias act='source .venv/bin/activate' # Activate an existing virtual environment

alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
