" =========================
"  Leader: usability pack
" =========================
 let mapleader = ","
"
" " --- Save / Quit / Reload ---
 nnoremap <leader>w :write<CR>
 nnoremap <leader>q :quit<CR>
 nnoremap <leader>Q :q!<CR>
 nnoremap <leader>so :source $MYVIMRC<CR>
 nnoremap <leader>ev :vsplit $MYVIMRC<CR>
"
"" --- Buffers (files in memory) ---
nnoremap <leader>bl :ls<CR>
nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprevious<CR>
nnoremap <leader>bd :bdelete<CR>
" Quick “switch to last file”
 nnoremap <leader><leader> <C-^>
"
"" --- Tabs (tabpages) ---
nnoremap <leader>tn :tabnew<CR>
nnoremap <leader>tc :tabclose<CR>
nnoremap <leader>to :tabonly<CR>
nnoremap <leader>tp :tabprevious<CR>
nnoremap <leader>tP :tabfirst<CR>
nnoremap <leader>tN :tabnext<CR>
nnoremap <leader>t$ :tablast<CR>
" Go to tab 1..9 quickly
 for i in range(1,9)
   exec 'nnoremap <leader>t'.i i.'gt'
 endfor
"
"" --- Windows (splits) ---
nnoremap <leader>sv :vsplit<CR>
nnoremap <leader>sh :split<CR>
" Move between windows (more comfortable than <C-w>h/j/k/l)
 nnoremap <leader>h <C-w>h
 nnoremap <leader>j <C-w>j
 nnoremap <leader>k <C-w>k
 nnoremap <leader>l <C-w>l
 " Resize splits
 nnoremap <leader><Left>  :vertical resize -5<CR>
 nnoremap <leader><Right> :vertical resize +5<CR>
nnoremap <leader><Up>    :resize +3<CR>
 nnoremap <leader><Down>  :resize -3<CR>
 " Swap windows (move current split)
 nnoremap <leader>wh <C-w>H
 nnoremap <leader>wj <C-w>J
 nnoremap <leader>wk <C-w>K
 nnoremap <leader>wl <C-w>L
" " Equalize sizes
 nnoremap <leader>we <C-w>=
"
" " --- File tree / fuzzy find / symbols ---
 " NERDTree
 nnoremap <leader>e :NERDTreeToggle<CR>
 " CtrlP
 nnoremap <leader>p :CtrlP<CR>
 " Tagbar (needs ctags)
 nnoremap <leader>t :TagbarToggle<CR>
"
" " --- Git (vim-fugitive + git signs) ---
 nnoremap <leader>gs :Git status<CR>
 nnoremap <leader>gc :Git commit<CR>
 nnoremap <leader>gp :Git push<CR>
 nnoremap <leader>gl :Git log<CR>
" nnoremap <leader>gd :Gdiffsplit<CR>
 " If using vim-signify:
 nnoremap <leader>hn :SignifyHunkNext<CR>
 nnoremap <leader>hN :SignifyHunkPrev<CR>
 nnoremap <leader>hr :SignifyHunkUndo<CR>
"
" " --- Comment toggles (NERDCommenter) ---
" " Current line toggle
 nnoremap <leader>/ :NERDCommenterToggle<CR>
 " Visual toggle for a selection
 vnoremap <leader>/ :NERDCommenterToggle<CR>
"
"" --- Search / Quickfix helpers ---
nnoremap <leader>n :nohlsearch<CR>
nnoremap <leader>co :copen<CR>
nnoremap <leader>cc :cclose<CR>
nnoremap <leader>cn :cnext<CR>
nnoremap <leader>cN :cprev<CR>

" --- Writing / Focus mode (Goyo + Limelight) ---
  nnoremap <leader>z :Goyo<CR>
  nnoremap <leader>Z :Goyo \| Limelight!!<CR>
  nnoremap <leader>zz :Goyo \| Limelight<CR>
"" --- Toggle helpers ---
nnoremap <leader>rl :set relativenumber!<CR>
nnoremap <leader>lw :set list!<CR>
nnoremap <leader>wr :set wrap!<CR>

" --- Build / Run current file (simple shell execs) ---
  " (Works on Vim 7.4; no :terminal needed)
  autocmd FileType python   nnoremap <buffer> <leader>r :write<CR>:!python %<CR>
  autocmd FileType javascript,typescript nnoremap <buffer> <leader>r :write<CR>:!node %<CR>
  autocmd FileType sh,bash  nnoremap <buffer> <leader>r :write<CR>:!bash %<CR>
  autocmd FileType php      nnoremap <buffer> <leader>r :write<CR>:!php %<CR>
  autocmd FileType markdown nnoremap <buffer> <leader>r :write<CR>:!printf \n(markdown rendered via external tool if installed)\n"<CR>
