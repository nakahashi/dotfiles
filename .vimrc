""
" プラグイン
""
if has('win32') || has('win64')
  call plug#begin('~/vimfiles/plugged')
else
  call plug#begin('~/.vim/plugged')
endif

" カラースキーマ（.gvimrc で使用）
Plug 'vim-scripts/summerfruit256.vim'

" EditorConfig
Plug 'editorconfig/editorconfig-vim'

" ファジーファインダー
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" Lint（rubocop）
Plug 'dense-analysis/ale'

" syntax
Plug 'slim-template/vim-slim'
Plug 'nathanaelkane/vim-indent-guides'
Plug 'kylef/apiblueprint.vim'
Plug 'joker1007/vim-markdown-quote-syntax'
Plug 'plasticboy/vim-markdown'

" IMEコントロール"
Plug 'brglng/vim-im-select'

call plug#end()

""
" fzf.vim
""
function! s:find_files()
  if isdirectory(getcwd() . '/.git')
    GFiles
  else
    Files
  endif
endfunction

" grep: ripgrep があれば :Rg、なければ git grep
if executable('rg')
  command! -bang -nargs=* Grep call fzf#vim#grep(
    \ 'rg --column --line-number --no-heading --color=always --smart-case --hidden --glob "!.git" -- ' . fzf#shellescape(<q-args>),
    \ fzf#vim#with_preview(), <bang>0)
else
  command! -bang -nargs=* Grep call fzf#vim#grep(
    \ 'git grep --line-number --column --ignore-case -- ' . fzf#shellescape(<q-args>),
    \ fzf#vim#with_preview({ 'dir': systemlist('git rev-parse --show-toplevel')[0] }), <bang>0)
endif

noremap <silent> ,b :Buffers<CR>
noremap <silent> ,h :History<CR>
noremap <silent> ,f :<C-u>call <SID>find_files()<CR>
noremap <silent> ,e :Explore<CR>

" grep検索
nnoremap <silent> ,g  :<C-u>Grep<CR>

" カーソル位置の単語をgrep検索
nnoremap <silent> ,cg :<C-u>Grep <C-R><C-W><CR>

" カラースキーマをプレビューしながら選ぶ: :Colors

""
" netrw（,e のファイラー）
""
let g:netrw_banner = 0
let g:netrw_liststyle = 3

""
" カラースキーマ
""
set background=light
" set background=dark

colorscheme default

""
" ALE（Rubocop）
""
" 指定した linter だけ使い、保存時のみチェックする
let g:ale_linters_explicit = 1
let g:ale_linters = { 'ruby': ['rubocop'] }
let g:ale_lint_on_text_changed = 'never'
let g:ale_lint_on_insert_leave = 0
let g:ale_lint_on_enter = 0

""
" 動作設定

""
" IMEコントロール
let g:im_select_get_im_cmd = ['im-select']
let g:im_select_default = 'com.google.inputmethod.Japanese.Roman'
let g:im_select_command = '/opt/homebrew/bin/im-select'

""
" マウス
set mouse=a
set ttymouse=xterm2

" BSで削除可能にする
set backspace=indent,eol,start

" コマンドラインの入力補完を利便化
set wildmenu
set history=2000
set whichwrap=h,l

""
" ファイル
""
set confirm
set hidden
set autoread
set nobackup
set noswapfile
if has('win32') || has('win64')
  set directory=~/vimfiles/tmp
  set backupdir=~/vimfiles/tmp
  set undodir=~/vimfiles/tmp
else
  set directory=~/.vim/tmp
  set backupdir=~/.vim/tmp
  set undodir=~/.vim/tmp
endif

" エンコード
set encoding=utf-8
set fileencodings=utf-8,sjis,iso-2022-jp,euc-jp
set fileformats=unix,dos,mac
set termencoding=utf-8

""
" 検索/置換設定
""
set ignorecase
set smartcase
set incsearch
set gdefault
set hlsearch

""
" 表示設定
""
syntax on
set number
set ruler
set nowrap
set list
set listchars=tab:^\ ,trail:-,nbsp:%,extends:>

" vimを立ち上げたときに、自動的にvim-indent-guidesをオンにする
let g:indent_guides_enable_on_vim_startup = 1

" 対応するカッコを強調表示
set showmatch

" スクロール
set scrolloff=8

" クリップボード
set clipboard=unnamed,autoselect

" 日本語の行の連結時には空白を入力しない。
set formatoptions+=mM

" □や○の文字があってもカーソル位置がずれないようにする。
set ambiwidth=double

" 画面最後の行をできる限り表示する。
set display+=lastline

" ビープ音すべてを無効にする
set noerrorbells
set novisualbell
set t_vb=

" ステータスラインに文字コードを表示
set laststatus=2
set statusline=%<%f\ %m\ %r%h%w%{'['.(&fenc!=''?&fenc:&enc).']['.&ff.']'}%=\ (%v,%l)/%L%8P\

""
" キーマップ
""
" 常に見た目の行数で移動
noremap j gj
noremap k gk
noremap gj j
noremap gk k

" 検索ワードハイライト解除
nnoremap <C-l> :noh<CR>

" 次のバッファ
noremap <C-N> :bn<CR>

" 拡張子ごとの設定
augroup fileTypeSettings
    autocmd!
    autocmd BufNewFile,BufRead *.txt setlocal wrap
    autocmd BufNewFile,BufRead *.md setlocal wrap
augroup END

