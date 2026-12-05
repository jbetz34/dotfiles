" Standard startup options
set number relativenumber expandtab cursorline

" ------------------------------------------------------------------ colours --
"
" james is a 16-color scheme: every group sts ctermfg/ctermbg to an ANSI slot
" number and the terminals's own palette (Fruit Loops) supplies the colors.
" That is why 'termguicolors' is deliberately left off -- turning it on would
" draw the gui hex values instead of the terminal palette.

" Scheme options must be set BEFORE :colorscheme -- it reads them at load time.
" The full list is documented in section 1 of colors/james.vim. Defaults
" shown:
"   let g:james_transparent     = 1
"   let g:james_italic_comments = 1
"   let g:james_italic_keywords = 1
"   let g:james_bold_functions  = 0
"   let g:james_dim_inactive    = 1
colorscheme james

" Anything that should apply to both vim and nvim belongs in the scheme
" itself.
" Add overrides here only for things you want different in vim but not in
" nvim.

" Auto indent for specific filetypes
autocmd FileType yaml set tabstop=2
