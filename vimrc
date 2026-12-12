set number
"set wildmode=longest,list
set hidden
set mouse=a
set tabstop=4
set shiftwidth=4
set expandtab
set colorcolumn=80,73

filetype indent on
filetype plugin on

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

let g:black_linelength = 79
let g:black_skip_string_normalization = 1
let g:doge_doc_standard_python = 'google'
augroup PythonTools
    autocmd!

    " https://black.readthedocs.io/en/stable/integrations/editors.html#vim-8-native-plugin-management
    autocmd FileType python nnoremap <buffer> <F2> :Black<CR>

    " (apt install python3-mypy)
    " Run mypy on the currently open file.
    autocmd FileType python nnoremap <buffer> <F3> :w<CR>:!clear;python3 -m mypy %<CR>

    " Run the currently open file.
    autocmd FileType python nnoremap <buffer> <F5> :w<CR>:!clear;python3 %<CR>
augroup END
