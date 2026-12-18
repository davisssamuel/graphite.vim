let s:palette = {
    \ 'bg':           ['#262626', '235'],
    \ 'bg_alt':       ['#303030', '236'],
    \ 'bg_highlight': ['#3a3a3a', '237'],
    \ 'bg_subtle':    ['#444444', '238'],
    \ 'bg_visual':    ['#4e4e4e', '239'],
    \ 'fg':           ['#d0d0d0', '252'],
    \ 'fg_dim':       ['#6c6c6c', '242'],
    \ 'fg_muted':     ['#808080', '244'],
    \ 'white':        ['#e4e4e4', '254'],
    \ 'red':          ['#ff5f5f', '203'],
    \ 'salmon':       ['#ff8787', '210'],
    \ 'orange':       ['#ffaf5f', '215'],
    \ 'yellow':       ['#ffd787', '222'],
    \ 'green':        ['#87d787', '114'],
    \ 'moss_green':   ['#75a375', '65'],
    \ 'cyan':         ['#87d7ff', '117'],
    \ 'blue':         ['#87afff', '111'],
    \ 'slate_blue':   ['#87afd7', '110'],
    \ 'purple':       ['#d787ff', '177'],
    \ 'lavender':     ['#b4a0ff', '147'],
    \ 'none':         ['NONE',    'NONE'],
    \ }

function! graphite#palette#get() abort
    return s:palette
endfunction

" 16 ANSI colors
function! graphite#palette#ansi() abort
    let p = s:palette
    return [
		\ p.bg_alt[0],
		\ p.red[0],
		\ p.green[0],
		\ p.yellow[0],
		\ p.slate_blue[0],
		\ p.lavender[0],
		\ p.cyan[0],
		\ p.fg[0],
		\ p.fg_dim[0],
		\ p.salmon[0],
		\ p.green[0],
		\ p.yellow[0],
		\ p.blue[0],
		\ p.purple[0],
		\ p.cyan[0],
		\ p.white[0],
		\ ]
endfunction
