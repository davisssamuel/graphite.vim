" Name:         graphite.vim
" Description:  A colorscheme loosely based on Vim 8.0's 'slate', designed
"               using Nikita Prokopov's principles for syntax highlighting:
"               https://tonsky.me/blog/syntax-highlighting/
" Maintainer:   davisssamuel
" License:      MIT

set background=dark
hi clear

if exists('syntax_on')
    syntax reset
endif

let g:colors_name = "graphite"

" ============================================================================
" Palette: [gui_hex, cterm_256]
" ============================================================================

let s:bg           = ['#262626', '235']
let s:bg_alt       = ['#303030', '236']
let s:bg_highlight = ['#3a3a3a', '237']
let s:bg_subtle    = ['#444444', '238']
let s:bg_visual    = ['#4e4e4e', '239']
let s:fg           = ['#d0d0d0', '252']
let s:fg_dim       = ['#6c6c6c', '242']
let s:fg_muted     = ['#808080', '244']
let s:red          = ['#ff5f5f', '203']
let s:orange       = ['#ffaf5f', '215']
let s:yellow       = ['#ffd787', '222']
let s:green        = ['#87d787', '114']
let s:moss_green   = ['#75a375', '65' ]
let s:cyan         = ['#87d7ff', '117']
let s:blue         = ['#87afff', '111']
let s:slate_blue   = ['#87afd7', '110']
let s:purple       = ['#d787ff', '177']
let s:none         = ['NONE',    'NONE']

" ============================================================================
" Helper
" ============================================================================

function! s:hi(group, fg, bg, attr, ...) abort
    let l:sp  = a:0 >= 1 ? ' guisp=' . a:1[0] : ''
    let l:cmd = 'hi ' . a:group
    let l:cmd .= ' guifg=' . a:fg[0] . ' ctermfg=' . a:fg[1]
    let l:cmd .= ' guibg=' . a:bg[0] . ' ctermbg=' . a:bg[1]
    let l:cmd .= ' gui='   . a:attr  . ' cterm='   . a:attr
    execute l:cmd
endfunction

" ============================================================================
" Base and cursor
" ============================================================================

call s:hi('Normal',       s:fg,         s:bg,     'NONE')
call s:hi('CursorLine',   s:none,       s:bg_alt, 'NONE')
call s:hi('CursorLineNr', s:slate_blue, s:bg_alt, 'bold')
call s:hi('CursorColumn', s:none,       s:bg_alt, 'NONE')
call s:hi('ColorColumn',  s:none,       s:bg_alt, 'NONE')

" ============================================================================
" Gutters and folds
" ============================================================================

call s:hi('LineNr',     s:fg_muted, s:bg_alt, 'NONE')
call s:hi('SignColumn', s:fg_muted, s:bg_alt, 'NONE')
call s:hi('FoldColumn', s:fg_dim,   s:bg_alt, 'NONE')
call s:hi('Folded',     s:fg_muted, s:bg_alt, 'NONE')

" ============================================================================
" Selection, search, and matching
" ============================================================================

call s:hi('Visual',     s:none,   s:bg_visual, 'NONE')
call s:hi('Search',     s:yellow, s:bg_visual, 'NONE')
call s:hi('IncSearch',  s:bg,     s:orange,    'NONE')
call s:hi('MatchParen', s:yellow, s:bg_visual, 'NONE')

" ============================================================================
" Splits, statusline, and tabs
" ============================================================================

call s:hi('VertSplit',    s:bg,         s:bg,           'NONE')
call s:hi('StatusLine',   s:slate_blue, s:bg_alt,       'bold')
call s:hi('StatusLineNC', s:fg_muted,   s:bg_alt,       'NONE')
call s:hi('TabLine',      s:fg_muted,   s:bg_alt,       'NONE')
call s:hi('TabLineFill',  s:bg_alt,     s:bg_alt,       'NONE')
call s:hi('TabLineSel',   s:slate_blue, s:bg,           'bold')
call s:hi('QuickFixLine', s:none,       s:bg_highlight, 'NONE')

" ============================================================================
" Popup menus and completion
" ============================================================================

call s:hi('Pmenu',         s:fg,         s:bg_alt,     'NONE')
call s:hi('PmenuSel',      s:bg,         s:slate_blue, 'NONE')
call s:hi('PmenuSbar',     s:none,       s:bg_alt,     'NONE')
call s:hi('PmenuThumb',    s:none,       s:fg_dim,     'NONE')
call s:hi('WildMenu',      s:bg,         s:yellow,     'NONE')
call s:hi('PmenuKind',     s:fg_muted,   s:bg_alt,     'NONE')
call s:hi('PmenuKindSel',  s:bg,         s:slate_blue, 'NONE')
call s:hi('PmenuExtra',    s:fg_muted,   s:bg_alt,     'NONE')
call s:hi('PmenuExtraSel', s:bg,         s:slate_blue, 'NONE')
call s:hi('PmenuMatch',    s:yellow,     s:bg_alt,     'NONE')
call s:hi('PmenuMatchSel', s:bg,         s:slate_blue, 'NONE')

" ============================================================================
" Messages and prompts
" ============================================================================

call s:hi('ErrorMsg',   s:red,        s:none, 'bold')
call s:hi('WarningMsg', s:orange,     s:none, 'NONE')
call s:hi('ModeMsg',    s:slate_blue, s:none, 'NONE')
call s:hi('MoreMsg',    s:green,      s:none, 'NONE')
call s:hi('Question',   s:cyan,       s:none, 'NONE')

" ============================================================================
" Invisible characters, titles, and directories
" ============================================================================

call s:hi('NonText',     s:fg_dim,     s:none, 'NONE')
call s:hi('EndOfBuffer', s:bg,         s:bg,   'NONE')
call s:hi('SpecialKey',  s:fg_dim,     s:none, 'NONE')
call s:hi('Directory',   s:slate_blue, s:none, 'NONE')
call s:hi('Title',       s:slate_blue, s:none, 'bold')

" ============================================================================
" Spelling
" ============================================================================

call s:hi('SpellBad',   s:none, s:none, 'underline', s:red)
call s:hi('SpellCap',   s:none, s:none, 'underline', s:blue)
call s:hi('SpellRare',  s:none, s:none, 'underline', s:purple)
call s:hi('SpellLocal', s:none, s:none, 'underline', s:cyan)

" ============================================================================
" Diff and netrw
" ============================================================================

call s:hi('DiffAdd',    s:green,  s:bg_alt,    'NONE')
call s:hi('DiffChange', s:yellow, s:bg_alt,    'NONE')
call s:hi('DiffDelete', s:red,    s:bg_alt,    'NONE')
call s:hi('DiffText',   s:cyan,   s:bg_subtle, 'NONE')

call s:hi('netrwDir',      s:slate_blue, s:none, 'NONE')
call s:hi('netrwClassify', s:fg_dim,     s:none, 'NONE')
call s:hi('netrwExe',      s:green,      s:none, 'NONE')
call s:hi('netrwSymLink',  s:purple,     s:none, 'NONE')
call s:hi('netrwTreeBar',  s:bg_subtle,  s:none, 'NONE')
call s:hi('netrwPlain',    s:fg,         s:none, 'NONE')
call s:hi('netrwList',     s:fg_dim,     s:none, 'NONE')
call s:hi('netrwVersion',  s:fg_muted,   s:none, 'NONE')
call s:hi('netrwHelpCmd',  s:fg,         s:none, 'NONE')

" ============================================================================
" vim-lsp: gutter signs, in-buffer diagnostics, virtual text, inlay hints
" ============================================================================

call s:hi('LspErrorText',       s:red,        s:bg_alt, 'bold')
call s:hi('LspWarningText',     s:orange,     s:bg_alt, 'bold')
call s:hi('LspInformationText', s:cyan,       s:bg_alt, 'bold')
call s:hi('LspHintText',        s:slate_blue, s:bg_alt, 'bold')
call s:hi('LspCodeActionText',  s:yellow,     s:bg_alt, 'bold')

call s:hi('LspErrorHighlight',       s:red,        s:none, 'underline', s:red)
call s:hi('LspWarningHighlight',     s:orange,     s:none, 'underline', s:orange)
call s:hi('LspInformationHighlight', s:cyan,       s:none, 'underline', s:cyan)
call s:hi('LspHintHighlight',        s:slate_blue, s:none, 'underline', s:slate_blue)

call s:hi('LspErrorVirtualText',       s:red,        s:none, 'italic')
call s:hi('LspWarningVirtualText',     s:orange,     s:none, 'italic')
call s:hi('LspInformationVirtualText', s:cyan,       s:none, 'italic')
call s:hi('LspHintVirtualText',        s:slate_blue, s:none, 'italic')

call s:hi('lspInlayHintsType',      s:fg_dim, s:none, 'NONE')
call s:hi('lspInlayHintsParameter', s:fg_dim, s:none, 'NONE')

" ============================================================================
" Generic syntax
" ============================================================================

" Comments
call s:hi('Comment',        s:yellow, s:none, 'NONE')
call s:hi('SpecialComment', s:yellow, s:none, 'NONE')
call s:hi('Todo',           s:orange, s:none, 'bold')

" Constants
call s:hi('Constant',  s:purple, s:none, 'NONE')
call s:hi('Number',    s:purple, s:none, 'NONE')
call s:hi('Boolean',   s:purple, s:none, 'NONE')
call s:hi('Float',     s:purple, s:none, 'NONE')

" Strings and escapes
call s:hi('String',       s:green,      s:none, 'NONE')
call s:hi('Character',    s:green,      s:none, 'NONE')
call s:hi('SpecialChar',  s:moss_green, s:none, 'NONE')

" Top-level definitions
call s:hi('Function',   s:blue, s:none, 'NONE')
call s:hi('Macro',      s:blue, s:none, 'NONE')
call s:hi('Type',       s:blue, s:none, 'NONE')
call s:hi('Structure',  s:blue, s:none, 'NONE')
call s:hi('Typedef',    s:blue, s:none, 'NONE')

" Identifiers
call s:hi('Identifier', s:fg, s:none, 'NONE')

" Keywords
call s:hi('Statement',   s:fg, s:none, 'NONE')
call s:hi('Conditional', s:fg, s:none, 'NONE')
call s:hi('Repeat',      s:fg, s:none, 'NONE')
call s:hi('Keyword',     s:fg, s:none, 'NONE')

" Operators and punctuation
call s:hi('Operator',  s:fg,  s:none, 'NONE')
call s:hi('Delimiter', s:fg,  s:none, 'NONE')
call s:hi('Special',   s:fg,  s:none, 'NONE')
call s:hi('Error',     s:red, s:none, 'NONE')

" Preprocessor and storage
call s:hi('PreProc',      s:fg, s:none, 'NONE')
call s:hi('Include',      s:fg, s:none, 'NONE')
call s:hi('Define',       s:fg, s:none, 'NONE')
call s:hi('StorageClass', s:fg, s:none, 'NONE')

" ============================================================================
" Vimscript syntax
" ============================================================================

call s:hi('vimUserFunc',     s:blue,     s:none, 'NONE')
call s:hi('vimVarScope',     s:fg_muted, s:none, 'NONE')
call s:hi('vimNotation',     s:purple,   s:none, 'NONE')
call s:hi('vimCommentTitle', s:yellow,   s:none, 'bold')

" ============================================================================
" Help syntax
" ============================================================================

call s:hi('helpHeadline',       s:fg,       s:none, 'bold')
call s:hi('helpSectionDelim',   s:fg_muted, s:none, 'NONE')
call s:hi('helpURL',            s:cyan,     s:none, 'underline')
call s:hi('helpHyperJump',      s:cyan,     s:none, 'underline')
call s:hi('helpHyperTextJump',  s:cyan,     s:none, 'underline')
call s:hi('helpHyperTextEntry', s:cyan,     s:none, 'NONE')
call s:hi('helpCommand',        s:blue,     s:none, 'NONE')
call s:hi('helpExample',        s:green,    s:none, 'NONE')
call s:hi('helpOption',         s:purple,   s:none, 'NONE')

" ============================================================================
" Manpage syntax
" ============================================================================

call s:hi('manTitle',          s:fg,     s:none, 'bold')
call s:hi('manSectionHeading', s:fg,     s:none, 'bold,underline')
call s:hi('manSubHeading',     s:fg,     s:none, 'bold')
call s:hi('manOptionDesc',     s:purple, s:none, 'NONE')
call s:hi('manReference',      s:cyan,   s:none, 'NONE')
call s:hi('manBold',           s:fg,     s:none, 'bold')
call s:hi('manUnderline',      s:fg,     s:none, 'underline')

" ============================================================================
" Markdown syntax
" ============================================================================

call s:hi('markdownBold',       s:fg,    s:none, 'bold')
call s:hi('markdownItalic',     s:fg,    s:none, 'italic')
call s:hi('markdownStrike',     s:fg,    s:none, 'strikethrough')
call s:hi('markdownLinkText',   s:cyan,  s:none, 'underline')
call s:hi('markdownH1',         s:fg,    s:none, 'bold,underline')
call s:hi('markdownH2',         s:fg,    s:none, 'bold,underline')
call s:hi('markdownH3',         s:fg,    s:none, 'bold,underline')
call s:hi('markdownH4',         s:fg,    s:none, 'bold,underline')
call s:hi('markdownH5',         s:fg,    s:none, 'bold,underline')
call s:hi('markdownH6',         s:fg,    s:none, 'bold,underline')
call s:hi('markdownCode',       s:green, s:none, 'NONE')
call s:hi('markdownCodeBlock',  s:green, s:none, 'NONE')
call s:hi('markdownBlockquote', s:fg,    s:none, 'NONE')

" ============================================================================
" Rust syntax
" ============================================================================

" Type declarations
call s:hi('rustStructure', s:fg, s:none, 'NONE')
call s:hi('rustEnum',      s:fg, s:none, 'NONE')
call s:hi('rustTrait',     s:fg, s:none, 'NONE')
call s:hi('rustType',      s:fg, s:none, 'NONE')

" Escapes
call s:hi('rustEscape', s:moss_green, s:none, 'NONE')

" Specials
call s:hi('rustQuestionMark',       s:blue, s:none, 'NONE')
call s:hi('rustStringContinuation', s:moss_green, s:none, 'NONE')

" TOML files
call s:hi('tomlTable', s:blue, s:none, 'NONE')

" ============================================================================
" Python syntax
" ============================================================================

call s:hi('pythonEscape',           s:moss_green, s:none, 'NONE')
call s:hi('pythonFStringField',     s:moss_green, s:none, 'NONE')
call s:hi('pythonFStringDelimiter', s:green,      s:none, 'NONE')

" ============================================================================
" C syntax
" ============================================================================

call s:hi('cInclude',  s:fg,   s:none, 'NONE')
call s:hi('cIncluded', s:fg,   s:none, 'NONE')
call s:hi('cOperator', s:blue, s:none, 'NONE')

" ============================================================================
" Shell syntax
" ============================================================================

call s:hi('shQuote',       s:green, s:none, 'NONE')
call s:hi('shDoubleQuote', s:green, s:none, 'NONE')
call s:hi('shSingleQuote', s:green, s:none, 'NONE')

call s:hi('shVariable',    s:fg,   s:none, 'NONE')
call s:hi('shDerefVar',    s:fg,   s:none, 'NONE')
call s:hi('shDerefSimple', s:blue, s:none, 'NONE')

" ============================================================================
" Terminal ANSI colors
" ============================================================================

if exists('*term_setansicolors')
    let g:terminal_ansi_colors = [
        \ s:bg_alt[0],
        \ s:red[0],
        \ s:green[0],
        \ s:yellow[0],
        \ s:slate_blue[0],
        \ '#b4a0ff',
        \ s:cyan[0],
        \ s:fg[0],
        \ s:fg_dim[0],
        \ '#ff8787',
        \ s:green[0],
        \ s:yellow[0],
        \ s:blue[0],
        \ s:purple[0],
        \ s:cyan[0],
        \ '#e4e4e4',
        \ ]
endif
