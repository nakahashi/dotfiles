####
# view.zsh

# color
autoload -Uz colors
colors

# prompt
autoload -Uz vcs_info
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' max-exports 4 # formatに入る変数の最大数
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' formats '%b@%r' '%c' '%u' '%m'
zstyle ':vcs_info:git:*' actionformats '%b@%r|%a' '%c' '%u' '%m'
zstyle ':vcs_info:git+set-message:*' hooks git-untracked
setopt prompt_subst
# untracked ファイルがあれば %m に印を入れる（最後の format のときだけ調べる）
function +vi-git-untracked {
  [[ $1 == 3 ]] || return 0
  if [[ -n $(git -C "${hook_com[base]}" ls-files --others --exclude-standard --directory --no-empty-directory 2>/dev/null | head -n 1) ]]; then
    hook_com[misc]='?'
  fi
}
function vcs_echo {
  local color
  STY= LANG=en_US.UTF-8 vcs_info
  if [[ -z "$vcs_info_msg_0_" ]]; then
    PROMPT_VCS=""
    return
  fi
  if   [[ -n "$vcs_info_msg_1_" ]]; then color=${fg[green]} # staged
  elif [[ -n "$vcs_info_msg_2_" ]]; then color=${fg[red]}   # unstaged
  elif [[ -n "$vcs_info_msg_3_" ]]; then color=${fg[blue]}  # untracked
  else color=${fg[cyan]}
  fi
  PROMPT_VCS="%{$color%}(${vcs_info_msg_0_/@/%F{yellow\}@%f%{$color%\}})%{$reset_color%}"
}
precmd() {
  vcs_echo
  # Ghostty のタブタイトルをカレントディレクトリに設定
  print -Pn "\e]2;%~\a"
}
PROMPT='%F{yellow}[%~]%f ${PROMPT_VCS}%(?.$.%F{red}$%f) '
setopt transient_rprompt

