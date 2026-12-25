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

alias dotpush='git -C ~/dotfiles add . && git -C ~/dotfiles commit -m "Update dotfiles" && git -C ~/dotfiles push'
