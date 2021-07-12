source $VIMRUNTIME/defaults.vim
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
set laststatus=2         " status line
set noshowcmd
set tabstop=4
set shiftwidth=4
set term=screen-256color
set mouse=
set noshowcmd
set shortmess+=F         " to get rid of the file name displayed in the command line bar

let g:netrw_banner = 0
let g:netrw_liststyle = 3

hi VertSplit ctermbg=NONE
set fillchars+=vert:│,eob:\ 

" Keymaps
noremap <silent> <C-S-E> :20Lexplore<CR>

" Functions
" Status Line Custom
let g:currentmode={
    \ 'n'  : 'N',
    \ 'no' : 'N·O P',
    \ 'v'  : 'V',
    \ 'V'  : 'V·L',
    \ '^V' : 'V·B',
    \ 's'  : 'S',
    \ 'S'  : 'S·L',
    \ '^S' : 'S·B',
    \ 'i'  : 'I',
    \ 'R'  : 'R',
    \ 'Rv' : 'V·R',
    \ 'c'  : 'C',
    \ 'cv' : 'Vim Ex',
    \ 'ce' : 'Ex',
    \ 'r'  : 'Prompt',
    \ 'rm' : 'More',
    \ 'r?' : 'Confirm',
    \ '!'  : 'Shell',
    \ 't'  : 'Terminal'
    \}

" Function: return current mode
" abort -> function will abort soon as error detected
function! ModeCurrent() abort
    let l:modecurrent = mode()
    " use get() -> fails safely, since ^V doesn't seem to register
    " 3rd arg is used when return of mode() == 0, which is case with ^V
    " thus, ^V fails -> returns 0 -> replaced with 'V Block'
    let l:modelist = toupper(get(g:currentmode, l:modecurrent, 'V·B'))
    let l:current_status_mode = l:modelist
    return l:current_status_mode
endfunction

set statusline=
set statusline+=%5*\ %{ModeCurrent()}\                   " The current mode
set statusline+=%1*\ %<%F%m%r%h%w\                       " File path, modified, readonly, helpfile, preview
set statusline+=%2*\ 
set statusline+=%=                                       " Right Side
set statusline+=%6*\ %02l/%L:%02v\ (%3p%%)\              " Line number / total lines, percentage of document

" Style
hi statusline guibg=NONE gui=NONE ctermbg=NONE cterm=NONE ctermfg=248
hi User1 ctermfg=248 ctermbg=234
hi User2 ctermfg=239 guifg=#303030
hi User3 ctermfg=237 guifg=#303030
hi User4 ctermfg=239 guifg=#4e4e4e
hi User5 ctermfg=16 ctermbg=247 guifg=#4e4e4e
hi User6 ctermfg=31 guifg=#4e4e4e
" status bar colors
au InsertEnter * hi User5 ctermbg=31
au InsertLeave * hi User5 ctermbg=247

set runtimepath+=$HOME/sathish/.vim/
colorscheme onehalfdark

