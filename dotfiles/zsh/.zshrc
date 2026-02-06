[[ -o interactive ]] || return
export ZSH=~/.oh-my-zsh
export PATH="$HOME/.local/bin:$PATH"
source $ZSH/oh-my-zsh.sh

HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000

autoload -Uz compinit
compinit

eval "$(starship init zsh)"
 
plugins=(
  git 
  zsh-autosuggestions
  history-substring-search
  zsh-syntax-highlighting
)

source ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

alias arch='distrobox enter arch -- zsh'
