let s:p = graphite#palette#get()
let s:hi = function('graphite#groups#hi')

hi! link vimUserFunc     Function
hi! link vimFunctionName Function

call s:hi('vimVarScope',     s:p.fg_muted, s:p.none, 'NONE')
call s:hi('vimNotation',     s:p.purple,   s:p.none, 'NONE')
call s:hi('vimCommentTitle', s:p.yellow,   s:p.none, 'bold')
