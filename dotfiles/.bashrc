export PATH="$HOME/.local/bin:$PATH"
export STARSHIP_CONFIG="$HOME/.config/starship.toml"

if [[ $- == *i* ]] && [ -f "$HOME/.local/share/ble.sh/out/ble.sh" ]; then
  source "$HOME/.local/share/ble.sh/out/ble.sh"
fi

eval "$(starship init bash)"
eval "$(zoxide init bash)"

[ -f /usr/share/fzf/key-bindings.bash ] && source /usr/share/fzf/key-bindings.bash
[ -f /usr/share/fzf/completion.bash ] && source /usr/share/fzf/completion.bash

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

