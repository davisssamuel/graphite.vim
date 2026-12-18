" Name:         graphite.vim
" Description:  A minimal colorscheme designed using tonsky's principles for
"               syntax highlighting: https://tonsky.me/blog/syntax-highlighting/
" Maintainer:   davisssamuel
" License:      MIT

set background=dark
hi clear

if exists('syntax_on')
    syntax reset
endif

let g:colors_name = 'graphite'

call graphite#groups#shared()

if has('nvim')
    lua require('graphite').setup()
elseif has('terminal')
    let g:terminal_ansi_colors = graphite#palette#ansi()
endif
