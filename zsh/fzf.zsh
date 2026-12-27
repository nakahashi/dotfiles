source <(fzf --zsh)

# Ctrl+B: fzf git branch switcher
fbr-widget() {
  fbr
  zle reset-prompt
}
zle -N fbr-widget
bindkey '^B' fbr-widget

fbr() {
  local branch
  branch=$(git branch -vv | fzf +m) &&
  git switch "$(echo "$branch" | sed 's/^[*+ ]*//' | awk '{print $1}')"
}
