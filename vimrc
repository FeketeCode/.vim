set number
"set wildmode=longest,list
set hidden
set mouse=a
set tabstop=4
set shiftwidth=4
set expandtab
set colorcolumn=80,73

filetype indent on

" Requires vim-gtk3 (apt install vim-gtk3)
" LSP plugin: https://github.com/yegappan/lsp
" LSP server: https://github.com/python-lsp/python-lsp-server (apt install
" python3-pylsp)
:set clipboard+=unnamedplus

" C#: https://github.com/razzmatazz/csharp-language-server
packadd lsp
call LspAddServer([#{name: 'pylsp',
                 \   filetype: 'python',
                 \   path: '/usr/bin/pylsp',
                 \   args: []},
                 \ #{name: 'csharp_ls',
                 \   filetype: 'cs',
                 \   path: expand('~/.dotnet/tools/csharp-ls'),
                 \   args: []}
                 \ ])
inoremap <leader>s <C-O>:call LspShowSignature()<CR>
nnoremap <leader>d :LspGotoDefinition<CR>
nnoremap <leader>h :LspHover<CR>
nnoremap <leader>r :LspShowReferences<CR>

" https://black.readthedocs.io/en/stable/integrations/editors.html#vim-8-native-plugin-management
nnoremap <F2> :Black<CR>
let g:black_linelength = 79
let g:black_skip_string_normalization = 1

" (apt install python3-mypy)
" Run mypy on the currently open file.
nnoremap <F3> :!clear;python3 -m mypy %<CR>

" Run the currently open file.
nnoremap <F5> <Esc>:w<CR>:!clear;python3 %<CR>

let g:doge_doc_standard_python = 'google'
filetype plugin on
