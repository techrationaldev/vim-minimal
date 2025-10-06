source ~/.vim/config/plugins.vim

 "ps / leader keys
source ~/.vim/config/keymaps.vim
 
" UI and visuals (statusline, colors, indent guides…)
source ~/.vim/config/ui.vim

" Other settings (editing defaults, search, etc.)
source ~/.vim/config/options.vim

 "colorscheme desert

 " Transparency tweak
 hi Normal guibg=NONE ctermbg=NONE
 hi SignColumn guibg=NONE ctermbg=NONE
 hi VertSplit guibg=NONE ctermbg=NONE
 hi LineNr guibg=NONE ctermbg=NONE
 hi EndOfBuffer guibg=NONE ctermbg=NONE


" Map <Ctrl + n> to toggle NERDTree
nnoremap <C-n> :NERDTreeToggle<CR>
