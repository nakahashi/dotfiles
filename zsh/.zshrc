####
# .zshrc

# sources
source $ZDOTDIR/main.zsh
source $ZDOTDIR/view.zsh
source $ZDOTDIR/zsh-completions.zsh
source $ZDOTDIR/dev.zsh
source $ZDOTDIR/fzf.zsh

# mise
(( $+commands[mise] )) && eval "$(mise activate zsh)"

[[ -f $ZDOTDIR/../.local.zsh ]] && source $ZDOTDIR/../.local.zsh

export PATH="$HOME/.local/bin:$PATH"
