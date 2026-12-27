# dotfiles

## Installation

### for Mac/Linux

```console
# Homebrew 未導入なら先に入れる（git 用に Xcode CLT も入る）
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

cd
git clone https://github.com/nakahashi/dotfiles.git
dotfiles/install.sh
brew bundle
mise install
```

### for WSL on Windows

```console
cd
git clone https://github.com/nakahashi/dotfiles.git
dotfiles/install-win-apps.sh     # Windows側に VSCode / Chrome を入れる
dotfiles/install-win-shells.sh   # apt で zsh 等を入れる
chsh -s $(which zsh)
dotfiles/install.sh

# brewインストール
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
brew bundle
mise install
```

## Notes

- Vim は初回起動時に vim-plug とプラグインを自動で入れる
- マシン固有の設定は `~/dotfiles/.local.zsh` に書く
