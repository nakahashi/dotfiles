####
# main.zsh

# env
typeset -U path PATH  # PATH の重複を除く
path=(/usr/local/bin /usr/bin /bin /usr/sbin /sbin $path)
export LANG=ja_JP.UTF-8

# macvim
case "$(uname)" in
  Darwin)
    if [[ -d /Applications/MacVim.app ]]; then
      alias mvim='env LANG=ja_JP.UTF-8 /Applications/MacVim.app/Contents/bin/mvim "$@"'
      alias vim='env LANG=ja_JP.UTF-8 /Applications/MacVim.app/Contents/bin/Vim "$@"'
    fi
    ;;
  *) ;;
esac

# alias
alias mkdir='mkdir -p'
alias sudo='sudo '
alias relogin='exec $SHELL -l'

# history
HISTFILE=~/.zsh_history
HISTSIZE=1000000
SAVEHIST=1000000

# options
setopt print_eight_bit  # 日本語ファイル名
setopt no_beep
setopt no_flow_control
setopt ignore_eof # Ctrl+Dでzshを終了しない
setopt interactive_comments # '#' 以降をコメント
setopt auto_cd
setopt auto_pushd
setopt pushd_ignore_dups
setopt share_history
setopt hist_ignore_all_dups
setopt hist_ignore_space
setopt hist_reduce_blanks
setopt extended_glob

# Homebrew
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

# PATH（先頭ほど優先）
path=(
  /opt/homebrew/share/google-cloud-sdk/bin
  $HOME/.local/bin  # claude code
  /opt/homebrew/opt/openssl@3/bin
  $path
  $HOME/bin  # embulk
)

# WSL
if [ -d "/home/linuxbrew/.linuxbrew" ]; then
  alias open='explorer.exe'
  alias pbcopy='clip.exe'        # Macのクリップボードコピーを再現
  alias pbpaste='powershell.exe -command "Get-Clipboard"' # 貼り付けを再現
fi
