" ============================================================
" SUDO SAVE
" Save file with sudo when vim was opened without root privileges
" :w!! will pipe the buffer through tee with sudo
" ============================================================
cmap w!! w !sudo tee > /dev/null %

" ============================================================
" LINE NUMBER TOGGLE  (Ctrl+N cycles through modes)
"   1st press → absolute numbers
"   2nd press → relative numbers (great for jumping with [N]j/k)
"   3rd press → no numbers
" ============================================================
function! NumberToggle()
    if(&nu == 0)
        set nu
    elseif(&rnu == 0)
        set rnu
    else
        set nornu
        set nonu
    endif
endfunction
nnoremap <C-n> :call NumberToggle()<CR>

" ============================================================
" VISUAL MODE — auto-switch number style
"   Entering visual mode: switch to relative (easier to select ranges)
"   Leaving visual mode:  restore absolute numbers
" ============================================================
augroup CopyMode
  autocmd!
  autocmd ModeChanged *:v :set nonu rnu
  autocmd ModeChanged v:* :set nu nornu
augroup END

" ============================================================
" DISPLAY
" ============================================================
set nu          " show absolute line numbers
set rnu         " show relative line numbers (both active = hybrid mode)

" ============================================================
" INDENTATION — 2 spaces, no tabs
" ============================================================
set tabstop=2       " a Tab character looks 4 spaces wide
set shiftwidth=2    " >> and << indent by 4 spaces
set expandtab       " insert spaces instead of a real tab character

" identation with tab + and keep the selection
vnoremap <Tab> >gv  
vnoremap <S-Tab> <gv


" ============================================================
" SYNTAX HIGHLIGHTING
" ============================================================
syntax on

" ============================================================
" SPLIT NAVIGATION — move between panes with Ctrl+hjkl
" (mirrors vim-tmux-navigator style inside vim)
" ============================================================
nnoremap <C-J> <C-W><C-J>  " move to pane below
nnoremap <C-K> <C-W><C-K>  " move to pane above
nnoremap <C-L> <C-W><C-L>  " move to pane right
nnoremap <C-H> <C-W><C-H>  " move to pane left


" ============================================================
" SEARCH
" ============================================================
set ignorecase      " case-insensitive search...
set smartcase       " ...unless you type a capital letter
set incsearch       " show matches as you type
set hlsearch        " highlight all matches
nnoremap <Esc> :nohlsearch<CR>  " clear highlights with Escape

" ============================================================
" BEHAVIOUR
" ============================================================
set scrolloff=8         " keep 8 lines visible above/below cursor
set sidescrolloff=8
set nowrap              " don't wrap long lines
set clipboard=unnamed   " yank goes to system clipboard
set hidden              " switch buffers without saving
set updatetime=250      " faster updates (good for later with LSP)

" ============================================================
" NETRW (built-in file explorer) — make it less ugly
" ============================================================
let g:netrw_banner=0        " remove the banner
let g:netrw_liststyle=3     " tree view

" ============================================================
" ARROW KEYS — disabled to force hjkl muscle memory
" (uncomment to re-enable the tough love)
" ============================================================
map <up> <nop>
map <down> <nop>
map <left> <nop>
map <right> <nop>
imap <up> <nop>
imap <down> <nop>
imap <left> <nop>
imap <right> <nop>


" ============================================================
" ============================================================
" Remmove Comments : \r
" note: backlash is the default leader
vnoremap <leader>r :<C-u>call RemoveChar()<CR>
function! RemoveChar()
  let c = input("Remove char: ")
  execute ":'<,'>s/^[ \\t]*" . c . "//"
endfunction'

