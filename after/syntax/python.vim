let s:p = graphite#palette#get()
let s:hi = function('graphite#groups#hi')

hi! link pythonFStringDelimiter String
hi! link pythonFStringField     SpecialChar
hi! link pythonEscape           SpecialChar
hi! link pythonDecorator        Identifier
hi! link pythonBuiltin          Identifier
hi! link pythonException        Exception

syntax keyword Constant True False None containedin=ALL
