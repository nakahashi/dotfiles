# dotfiles

## Installation

### for Mac/Linux

```zsh
$ cd
$ git clone https://github.com/nakahashi/dotfiles.git
$ dotfiles/install.sh
$ brew bundle
$ mise install
```

### for WSL on Windows

```zsh
$ cd
$ git clone https://github.com/nakahashi/dotfiles.git
$ dotfiles/install-win-apps.sh
$ dotfiles/install-win-shells.sh
# brewインストール
$ /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
$ brew bundle
$ mise install
```
