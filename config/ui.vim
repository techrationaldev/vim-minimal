" Colors
 syntax on
 set background=dark
 colorscheme gruvbox

 " Airline settings
 let g:airline_powerline_fonts = 1
 let g:airline_theme = 'gruvbox'
 let g:airline#extensions#branch#enabled = 1
 let g:airline#extensions#tabline#enabled = 1
 let g:airline#extensions#tabline#formatter = 'unique_tail'

"" Indent guides
let g:indentLine_char = '│'
let g:indentLine_setColors = 0

" Rainbow parentheses
 let g:rainbow_active = 1


"---------------
" --- Safe defaults for Vim 7.4 + indentLine ---
  " Make sure indent step is never zero
  if &shiftwidth == 0
    set shiftwidth=4
  endif
   if &tabstop == 0
     set tabstop=4
   endif
"
"" Older indentLine sometimes needs explicit globals
let g:indentLine_indentLevel = 12
let g:indentLine_showFirstIndentLevel = 1

" Avoid conceal issues on old Vim builds
let g:indentLine_setConceal = 0
let g:indentLine_conceallevel = 0
let g:indentLine_concealcursor = ""
"
" Pick a simple ASCII fallback if your terminal/font dislikes │
let g:indentLine_char = '│'          " change to '|' if needed
"let g:indentLine_char = '|'        " <- uncomment if the box-drawing line looks weird
"
"
" " Don’t draw in side panels
 let g:indentLine_fileTypeExclude = ['help','nerdtree','tagbar','git','man','fzf']
 let g:indentLine_enabled = 0


 let g:signify_disable_by_default = 1
 let g:gitgutter_enabled = 0
