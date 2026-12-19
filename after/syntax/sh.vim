let s:p = graphite#palette#get()
let s:hi = function('graphite#groups#hi')


hi! link shVariable    Identifier
hi! link shDerefVar    Identifier
hi! link shDerefSimple Identifier
hi! link shQuote       String
hi! link shDoubleQuote String
hi! link shSingleQuote String
