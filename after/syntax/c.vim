let s:p = graphite#palette#get()
let s:hi = function('graphite#groups#hi')

hi! link cType     Identifier
hi! link cOperator Function
hi! link cInclude  Include
hi! link cIncluded Include

call s:hi('cOperator', s:p.blue, s:p.none, 'NONE')
