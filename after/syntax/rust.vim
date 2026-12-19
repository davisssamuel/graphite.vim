let s:p = graphite#palette#get()
let s:hi = function('graphite#groups#hi')

hi! link rustType               Identifier
hi! link rustStructure          Structure
hi! link rustEnum               Structure
hi! link rustTrait              Structure
hi! link rustQuestionMark       Operator
hi! link rustEscape             SpecialChar
hi! link rustStringContinuation SpecialChar

call s:hi('rustAttribute',  s:p.fg_muted, s:p.none, 'NONE')
call s:hi('rustModPathSep', s:p.fg_muted, s:p.none, 'NONE')
