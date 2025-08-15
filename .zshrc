export EDITOR='nvim'

## Oh-my-zsh config
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

plugins=(git)
source $ZSH/oh-my-zsh.sh

# Languages
export PATH="$HOME/go/bin:$PATH"
export PATH="$(yarn global bin):$PATH"

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
