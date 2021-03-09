runtime! debian.vim

if has("syntax")
  syntax enable
endif

set nu
set relativenumber
set wildmenu             " visual autocomplete for command menu
set lazyredraw           " redraw only when we need to.
set incsearch            " search as characters are entered
set hlsearch             " highlight matches
set laststatus=0         " status line
set noshowmode
set noshowcmd
set tabstop=4
set shiftwidth=4
set term=screen-256color

let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 4
let g:netrw_altv = 1
let g:netrw_winsize = 20

colorscheme onehalfdark

hi VertSplit ctermbg=NONE
set fillchars+=vert:│

