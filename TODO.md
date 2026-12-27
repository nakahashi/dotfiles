# TODO

## 不具合・効いていない設定

- [x] oh-my-zsh の扱いを決める（`source $ZSH/oh-my-zsh.sh` を追加する or `plugins=` 行と README の記述を削除）
- [ ] `.local.zsh` を追跡対象から外す（`git rm --cached .local.zsh`）
- [x] install.sh の `mkdir -p .vim/tmp` → `~/.vim/tmp` に修正
- [x] リポジトリ直下のゴミ削除（`.vim/tmp`, `tmp/doc`）
- [x] README の `install-win-shell.sh` → `install-win-shells.sh` に修正
- [x] install-win-apps.sh で `install_windows_app` 関数を使う＋shebang 追加

## 重複・整理

- [x] .vimrc: `jpo/vim-railscasts-theme` の重複 Plug を削除
- [x] .vimrc: `has('wind64')` → `has('win64')` に修正
- [x] .vimrc: `syntax enable` / `syntax on` の重複を整理
- [x] .vimrc: 使っていないカラースキームのプラグインを削除
- [x] unite.vim / vimfiler / syntastic の後継を検討（fzf.vim, ALE など）
- [x] vim/vimproc_win64.dll を削除
- [x] PATH 設定を集約（`brew shellenv` を使う、`typeset -U path`、`/usr/sbin/` の末尾スラッシュ削除）
- [x] .zprofile の `.zshrc` 二重読み込みを解消

## あると便利

- [x] プロンプト（view.zsh）の高速化（`git status` / `grep` / `sed` の毎回実行をやめる）
- [x] dev.zsh の `bindkey '9;5u' accept-line` が不要なら削除
- [x] fzf.zsh の `fbr` を `git switch` に変更
- [x] .gitconfig: `pull.ff` と `pull.rebase` の整理
- [x] .gitconfig: `init.defaultBranch` / `push.autoSetupRemote` / `core.quotepath = false` を追加
- [-] ~~.tmux.conf のクリップボード設定を macOS / WSL 両対応にする~~（tmux は使わないので不要）
- [x] Brewfile に `im-select` / `ripgrep` を追加（tmux は不要）
- [x] install.sh に vim-plug 導入などの不足分を追加
- [x] mise のグローバル設定（node / ruby）を dotfiles で管理し、`mise install` で入るようにする
