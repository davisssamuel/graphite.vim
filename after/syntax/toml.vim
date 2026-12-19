let s:p = graphite#palette#get()
let s:hi = function('graphite#groups#hi')

call s:hi('tomlTable', s:p.blue, s:p.none, 'NONE')
