set number
"set wildmode=longest,list
set hidden
set mouse=a
set tabstop=4
set shiftwidth=4
set expandtab

filetype indent on
filetype plugin on

" Requires vim-gtk3 (apt install vim-gtk3)
:set clipboard+=unnamedplus

" LSP plugin: https://github.com/yegappan/lsp
" Python: https://github.com/python-lsp/python-lsp-server (apt install python3-pylsp)
" C#    : https://github.com/razzmatazz/csharp-language-server
packadd lsp
call LspAddServer([#{name: 'pylsp',
                 \   filetype: 'python',
                 \   path: '/usr/bin/pylsp',
                 \   args: []},
                 \ #{name: 'csharp_ls',
                 \   filetype: 'cs',
                 \   path: '/home/fekete/.dotnet/tools/csharp-ls',
                 \   args: []}
                 \ ])
inoremap <leader>s <C-O>:call LspShowSignature()<CR>
nnoremap <leader>d :LspGotoDefinition<CR>
nnoremap <leader>h :LspHover<CR>
nnoremap <leader>r :LspShowReferences<CR>
nnoremap <Leader>dd :LspDiag current<CR>
nnoremap <Leader>dn :LspDiag next<CR>
nnoremap <Leader>dp :LspDiag prev<CR>

let g:black_linelength = 79
let g:black_skip_string_normalization = 1
let g:doge_mapping = '<Leader>do'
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

    autocmd FileType python setlocal colorcolumn=80,73
augroup END

augroup CSharp
    autocmd!

    " Run csharpier on the current open file.
    autocmd FileType cs nnoremap <buffer> <F2> :w<CR>:!clear;csharpier format %<CR>:edit!<CR>

    " Run the currently open file.
    autocmd FileType cs nnoremap <buffer> <F5> :w<CR>:!clear;dotnet run %<CR>
augroup END
