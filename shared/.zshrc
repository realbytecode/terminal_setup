export PATH="$HOME/.local/bin:$HOME/.opencode/bin:$HOME/.cargo/bin:$HOME/.volta/bin:$HOME/.bun/bin:$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:$HOME/.config:$HOME/.cargo/bin:/usr/local/lib/*:$PATH"

export EDITOR="nvim"
export VISUAL="nvim"

# Homebrew (Linux)
BREW_BIN="/home/linuxbrew/.linuxbrew/bin"
if [[ -f "$BREW_BIN/brew" ]]; then
    eval "$($BREW_BIN/brew shellenv)"
    BREW_SHARE="/home/linuxbrew/.linuxbrew/share"
fi

# Completion system (required before carapace and other completions)
autoload -Uz compinit && compinit

# Plugins
[[ -f "$BREW_SHARE/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && source "$BREW_SHARE/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
[[ -f "$BREW_SHARE/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && source "$BREW_SHARE/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Tools
[[ $(command -v carapace) ]] && source <(carapace _carapace)
[[ $(command -v fzf) ]] && eval "$(fzf --zsh)"
[[ $(command -v zoxide) ]] && eval "$(zoxide init zsh)"
[[ $(command -v atuin) ]] && eval "$(atuin init zsh)"

# Aliases
export LS_COLORS="di=38;5;67:ow=48;5;60:ex=38;5;132:ln=38;5;144:*.tar=38;5;180:*.zip=38;5;180:*.jpg=38;5;175:*.png=38;5;175:*.mp3=38;5;175:*.wav=38;5;175:*.txt=38;5;223:*.sh=38;5;132"
alias ls='gls --color=auto'
alias fzfbat='fzf --preview="bat --theme=gruvbox-dark --color=always {}"'
alias fzfnvim='nvim $(fzf --preview="bat --theme=gruvbox-dark --color=always {}")'

export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_DEFAULT_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

# Prompt (aubergine)
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' %F{#AD7E97}(%b)%f'

setopt PROMPT_SUBST
PROMPT='%F{#772953}%n%f%F{#9F6986}@%f%F{#925375}%m%f %F{#BB94A9}%~%f${vcs_info_msg_0_} %F{#772953}❯%f '
