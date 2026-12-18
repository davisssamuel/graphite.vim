function! s:hi(group, fg, bg, attr, ...) abort
    let l:cmd = 'hi ' . a:group
        \ . ' guifg=' . a:fg[0] . ' ctermfg=' . a:fg[1]
        \ . ' guibg=' . a:bg[0] . ' ctermbg=' . a:bg[1]
        \ . ' gui='   . a:attr  . ' cterm='   . a:attr
    if a:0 >= 1
        let l:cmd .= ' guisp=' . a:1[0]
    endif
    execute l:cmd
endfunction

function! graphite#groups#shared() abort
    let p = graphite#palette#get()

    " ==========================================================================
    " Base and cursor
    " ==========================================================================

    call s:hi('Normal',       p.fg,         p.bg,     'NONE')
    call s:hi('CursorLine',   p.none,       p.bg_alt, 'NONE')
    call s:hi('CursorLineNr', p.slate_blue, p.bg_alt, 'bold')
    call s:hi('CursorColumn', p.none,       p.bg_alt, 'NONE')
    call s:hi('ColorColumn',  p.none,       p.bg_alt, 'NONE')

    " ==========================================================================
    " Gutters and folds
    " ==========================================================================

    call s:hi('LineNr',     p.fg_muted, p.bg_alt, 'NONE')
    call s:hi('SignColumn', p.fg_muted, p.bg_alt, 'NONE')
    call s:hi('FoldColumn', p.fg_dim,   p.bg_alt, 'NONE')
    call s:hi('Folded',     p.fg_muted, p.bg_alt, 'NONE')

    " ==========================================================================
    " Selection, search, and matching
    " ==========================================================================

    call s:hi('Visual',     p.none,   p.bg_visual, 'NONE')
    call s:hi('Search',     p.yellow, p.bg_visual, 'NONE')
    call s:hi('IncSearch',  p.bg,     p.orange,    'NONE')
    call s:hi('MatchParen', p.yellow, p.bg_visual, 'NONE')

    " ==========================================================================
    " Splits, statusline, and tabs
    " ==========================================================================

    call s:hi('VertSplit',        p.bg,         p.bg,           'NONE')
    call s:hi('StatusLine',       p.slate_blue, p.bg_alt,       'bold')
    call s:hi('StatusLineNC',     p.fg_muted,   p.bg_alt,       'NONE')
    call s:hi('StatusLineTerm',   p.slate_blue, p.bg_alt,       'bold')
    call s:hi('StatusLineTermNC', p.fg_muted,   p.bg_alt,       'NONE')
    call s:hi('TabLine',          p.fg_muted,   p.bg_alt,       'NONE')
    call s:hi('TabLineFill',      p.bg_alt,     p.bg_alt,       'NONE')
    call s:hi('TabLineSel',       p.slate_blue, p.bg,           'bold')
    call s:hi('QuickFixLine',     p.none,       p.bg_highlight, 'NONE')

    " ==========================================================================
    " Popup menus and completion
    " ==========================================================================

    call s:hi('Pmenu',         p.fg,         p.bg_alt,     'NONE')
    call s:hi('PmenuSel',      p.bg,         p.slate_blue, 'NONE')
    call s:hi('PmenuSbar',     p.none,       p.bg_alt,     'NONE')
    call s:hi('PmenuThumb',    p.none,       p.fg_dim,     'NONE')
    call s:hi('WildMenu',      p.bg,         p.yellow,     'NONE')
    call s:hi('PmenuKind',     p.fg_muted,   p.bg_alt,     'NONE')
    call s:hi('PmenuKindSel',  p.bg,         p.slate_blue, 'NONE')
    call s:hi('PmenuExtra',    p.fg_muted,   p.bg_alt,     'NONE')
    call s:hi('PmenuExtraSel', p.bg,         p.slate_blue, 'NONE')
    call s:hi('PmenuMatch',    p.yellow,     p.bg_alt,     'NONE')
    call s:hi('PmenuMatchSel', p.bg,         p.slate_blue, 'NONE')

    " ==========================================================================
    " Messages and prompts
    " ==========================================================================

    call s:hi('ErrorMsg',   p.red,        p.none, 'bold')
    call s:hi('WarningMsg', p.orange,     p.none, 'NONE')
    call s:hi('ModeMsg',    p.slate_blue, p.none, 'NONE')
    call s:hi('MoreMsg',    p.green,      p.none, 'NONE')
    call s:hi('Question',   p.cyan,       p.none, 'NONE')

    " ==========================================================================
    " Invisible characters, titles, and directories
    " ==========================================================================

    call s:hi('NonText',     p.fg_dim,     p.none, 'NONE')
    call s:hi('EndOfBuffer', p.bg,         p.bg,   'NONE')
    call s:hi('SpecialKey',  p.fg_dim,     p.none, 'NONE')
    call s:hi('Directory',   p.slate_blue, p.none, 'NONE')
    call s:hi('Title',       p.slate_blue, p.none, 'bold')

    " ==========================================================================
    " Spelling
    " ==========================================================================

    call s:hi('SpellBad',   p.none, p.none, 'underline', p.red)
    call s:hi('SpellCap',   p.none, p.none, 'underline', p.blue)
    call s:hi('SpellRare',  p.none, p.none, 'underline', p.purple)
    call s:hi('SpellLocal', p.none, p.none, 'underline', p.cyan)

    " ==========================================================================
    " Diff and netrw
    " ==========================================================================

    call s:hi('DiffAdd',    p.green,  p.bg_alt,    'NONE')
    call s:hi('DiffChange', p.yellow, p.bg_alt,    'NONE')
    call s:hi('DiffDelete', p.red,    p.bg_alt,    'NONE')
    call s:hi('DiffText',   p.cyan,   p.bg_subtle, 'NONE')

    call s:hi('netrwDir',      p.slate_blue, p.none, 'NONE')
    call s:hi('netrwClassify', p.fg_dim,     p.none, 'NONE')
    call s:hi('netrwExe',      p.green,      p.none, 'NONE')
    call s:hi('netrwSymLink',  p.purple,     p.none, 'NONE')
    call s:hi('netrwTreeBar',  p.bg_subtle,  p.none, 'NONE')
    call s:hi('netrwPlain',    p.fg,         p.none, 'NONE')
    call s:hi('netrwList',     p.fg_dim,     p.none, 'NONE')
    call s:hi('netrwVersion',  p.fg_muted,   p.none, 'NONE')
    call s:hi('netrwHelpCmd',  p.fg,         p.none, 'NONE')

    " ==========================================================================
    " vim-lsp
    " ==========================================================================

    call s:hi('LspErrorText',       p.red,        p.bg_alt, 'bold')
    call s:hi('LspWarningText',     p.orange,     p.bg_alt, 'bold')
    call s:hi('LspInformationText', p.cyan,       p.bg_alt, 'bold')
    call s:hi('LspHintText',        p.slate_blue, p.bg_alt, 'bold')
    call s:hi('LspCodeActionText',  p.yellow,     p.bg_alt, 'bold')

    call s:hi('LspErrorHighlight',       p.red,        p.none, 'underline', p.red)
    call s:hi('LspWarningHighlight',     p.orange,     p.none, 'underline', p.orange)
    call s:hi('LspInformationHighlight', p.cyan,       p.none, 'underline', p.cyan)
    call s:hi('LspHintHighlight',        p.slate_blue, p.none, 'underline', p.slate_blue)

    call s:hi('LspErrorVirtualText',       p.red,        p.none, 'italic')
    call s:hi('LspWarningVirtualText',     p.orange,     p.none, 'italic')
    call s:hi('LspInformationVirtualText', p.cyan,       p.none, 'italic')
    call s:hi('LspHintVirtualText',        p.slate_blue, p.none, 'italic')

    call s:hi('lspInlayHintsType',      p.fg_dim, p.none, 'NONE')
    call s:hi('lspInlayHintsParameter', p.fg_dim, p.none, 'NONE')

    " ==========================================================================
    " Generic syntax
    " ==========================================================================

    " Comments
    call s:hi('Comment',        p.yellow, p.none, 'NONE')
    call s:hi('SpecialComment', p.yellow, p.none, 'NONE')
    call s:hi('Todo',           p.orange, p.none, 'bold')

    " Constants
    call s:hi('Constant', p.purple, p.none, 'NONE')
    call s:hi('Number',   p.purple, p.none, 'NONE')
    call s:hi('Boolean',  p.purple, p.none, 'NONE')
    call s:hi('Float',    p.purple, p.none, 'NONE')

    " Strings and escapes
    call s:hi('String',      p.green,      p.none, 'NONE')
    call s:hi('Character',   p.green,      p.none, 'NONE')
    call s:hi('SpecialChar', p.moss_green, p.none, 'NONE')

    " Top-level definitions
    call s:hi('Function',  p.blue, p.none, 'NONE')
    call s:hi('Macro',     p.blue, p.none, 'NONE')
    call s:hi('Type',      p.blue, p.none, 'NONE')
    call s:hi('Structure', p.blue, p.none, 'NONE')
    call s:hi('Typedef',   p.blue, p.none, 'NONE')

    " Identifiers
    call s:hi('Identifier', p.fg, p.none, 'NONE')

    " Keywords
    call s:hi('Statement',   p.fg, p.none, 'NONE')
    call s:hi('Conditional', p.fg, p.none, 'NONE')
    call s:hi('Repeat',      p.fg, p.none, 'NONE')
    call s:hi('Keyword',     p.fg, p.none, 'NONE')

    " Operators and punctuation
    call s:hi('Operator',  p.fg,        p.none, 'NONE')
    call s:hi('Delimiter', p.fg_muted,  p.none, 'NONE')
    call s:hi('Special',   p.fg,        p.none, 'NONE')
    call s:hi('Error',     p.red,       p.none, 'NONE')

    " Preprocessor and storage
    call s:hi('PreProc',      p.fg, p.none, 'NONE')
    call s:hi('Include',      p.fg, p.none, 'NONE')
    call s:hi('Define',       p.fg, p.none, 'NONE')
    call s:hi('StorageClass', p.fg, p.none, 'NONE')

    " ==========================================================================
    " Vimscript syntax
    " ==========================================================================

    call s:hi('vimUserFunc',     p.blue,     p.none, 'NONE')
    call s:hi('vimFunctionName', p.blue,     p.none, 'NONE')
    call s:hi('vimVarScope',     p.fg_muted, p.none, 'NONE')
    call s:hi('vimNotation',     p.purple,   p.none, 'NONE')
    call s:hi('vimCommentTitle', p.yellow,   p.none, 'bold')

    " ==========================================================================
    " Help syntax
    " ==========================================================================

    call s:hi('helpHeadline',       p.fg,       p.none, 'bold')
    call s:hi('helpSectionDelim',   p.fg_muted, p.none, 'NONE')
    call s:hi('helpURL',            p.cyan,     p.none, 'underline')
    call s:hi('helpHyperJump',      p.cyan,     p.none, 'underline')
    call s:hi('helpHyperTextJump',  p.cyan,     p.none, 'underline')
    call s:hi('helpHyperTextEntry', p.cyan,     p.none, 'NONE')
    call s:hi('helpCommand',        p.blue,     p.none, 'NONE')
    call s:hi('helpExample',        p.green,    p.none, 'NONE')
    call s:hi('helpOption',         p.purple,   p.none, 'NONE')

    " ==========================================================================
    " Manpage syntax
    " ==========================================================================

    call s:hi('manTitle',          p.fg,     p.none, 'bold')
    call s:hi('manSectionHeading', p.fg,     p.none, 'bold,underline')
    call s:hi('manSubHeading',     p.fg,     p.none, 'bold')
    call s:hi('manOptionDesc',     p.purple, p.none, 'NONE')
    call s:hi('manReference',      p.cyan,   p.none, 'NONE')
    call s:hi('manBold',           p.fg,     p.none, 'bold')
    call s:hi('manUnderline',      p.fg,     p.none, 'underline')

    " ==========================================================================
    " Markdown syntax
    " ==========================================================================

    call s:hi('markdownBold',       p.fg,    p.none, 'bold')
    call s:hi('markdownItalic',     p.fg,    p.none, 'italic')
    call s:hi('markdownStrike',     p.fg,    p.none, 'strikethrough')
    call s:hi('markdownLinkText',   p.cyan,  p.none, 'underline')
    call s:hi('markdownH1',         p.fg,    p.none, 'bold,underline')
    call s:hi('markdownH2',         p.fg,    p.none, 'bold,underline')
    call s:hi('markdownH3',         p.fg,    p.none, 'bold,underline')
    call s:hi('markdownH4',         p.fg,    p.none, 'bold,underline')
    call s:hi('markdownH5',         p.fg,    p.none, 'bold,underline')
    call s:hi('markdownH6',         p.fg,    p.none, 'bold,underline')
    call s:hi('markdownCode',       p.green, p.none, 'NONE')
    call s:hi('markdownCodeBlock',  p.green, p.none, 'NONE')
    call s:hi('markdownBlockquote', p.fg,    p.none, 'NONE')

    " ==========================================================================
    " C syntax
    " ==========================================================================

    call s:hi('cInclude',  p.fg,   p.none, 'NONE')
    call s:hi('cIncluded', p.fg,   p.none, 'NONE')
    call s:hi('cOperator', p.blue, p.none, 'NONE')

    " ==========================================================================
    " Rust syntax
    " ==========================================================================

    call s:hi('rustStructure',          p.fg,         p.none, 'NONE')
    call s:hi('rustEnum',               p.fg,         p.none, 'NONE')
    call s:hi('rustTrait',              p.fg,         p.none, 'NONE')
    call s:hi('rustType',               p.fg,         p.none, 'NONE')
    call s:hi('rustAttribute',          p.fg_muted,   p.none, 'NONE')
    call s:hi('rustModPathSep',         p.fg_muted,   p.none, 'NONE')
    call s:hi('rustEscape',             p.moss_green, p.none, 'NONE')
    call s:hi('rustStringContinuation', p.moss_green, p.none, 'NONE')
    call s:hi('rustQuestionMark',       p.blue,       p.none, 'NONE')
    call s:hi('tomlTable',              p.blue,       p.none, 'NONE')

    " ==========================================================================
    " Go syntax
    " ==========================================================================

    call s:hi('goBuiltins',    p.blue, p.none, 'NONE')
    call s:hi('goDeclaration', p.blue, p.none, 'NONE')

    " ==========================================================================
    " Python syntax
    " ==========================================================================

    call s:hi('pythonFStringField',     p.fg,         p.none, 'NONE')
    call s:hi('pythonEscape',           p.moss_green, p.none, 'NONE')
    call s:hi('pythonFStringDelimiter', p.moss_green, p.none, 'NONE')
    call s:hi('pythonDecorator',        p.blue,       p.none, 'NONE')
    call s:hi('pythonBuiltin',          p.blue,       p.none, 'NONE')
    call s:hi('pythonException',        p.red,        p.none, 'NONE')

    " ==========================================================================
    " Shell syntax
    " ==========================================================================

    call s:hi('shQuote',       p.green, p.none, 'NONE')
    call s:hi('shDoubleQuote', p.green, p.none, 'NONE')
    call s:hi('shSingleQuote', p.green, p.none, 'NONE')

    call s:hi('shVariable',    p.fg,   p.none, 'NONE')
    call s:hi('shDerefVar',    p.fg,   p.none, 'NONE')
    call s:hi('shDerefSimple', p.blue, p.none, 'NONE')

    " ==========================================================================
    " fzf.vim
    " ==========================================================================

    call s:hi('FzfNormal',   p.fg,         p.bg,           'NONE')
    call s:hi('FzfBorder',   p.fg_dim,     p.bg,           'NONE')
    call s:hi('FzfTitle',    p.slate_blue, p.bg,           'bold')
    call s:hi('FzfMatch',    p.yellow,     p.bg,           'bold')
    call s:hi('FzfSelected', p.fg,         p.bg_highlight, 'NONE')

    " ==========================================================================
    " oil.nvim
    " ==========================================================================

    " General
    call s:hi('OilDir',        p.slate_blue, p.none, 'NONE')
    call s:hi('OilDirHidden',  p.fg_muted,   p.none, 'NONE')
    call s:hi('OilDirIcon',    p.slate_blue, p.none, 'NONE')
    call s:hi('OilFile',       p.fg,         p.none, 'NONE')
    call s:hi('OilFileHidden', p.fg_muted,   p.none, 'NONE')
    call s:hi('OilLink',       p.cyan,       p.none, 'NONE')
    call s:hi('OilOrphanLink', p.red,        p.none, 'NONE')
    call s:hi('OilSocket',     p.purple,     p.none, 'NONE')

    " Pending-change previews in the buffer
    call s:hi('OilCreate',  p.green,  p.none, 'NONE')
    call s:hi('OilDelete',  p.red,    p.none, 'NONE')
    call s:hi('OilMove',    p.yellow, p.none, 'NONE')
    call s:hi('OilCopy',    p.cyan,   p.none, 'NONE')
    call s:hi('OilChange',  p.orange, p.none, 'NONE')
    call s:hi('OilRestore', p.blue,   p.none, 'NONE')
    call s:hi('OilPurge',   p.red,    p.none, 'bold')

    " Trash view
    call s:hi('OilTrash',           p.fg_dim, p.none, 'NONE')
    call s:hi('OilTrashSourcePath', p.fg_dim, p.none, 'italic')

    " ==========================================================================
    " gitsigns.nvim
    " ==========================================================================

    " Gutter signs
    call s:hi('GitSignsAdd',          p.green,    p.bg_alt, 'NONE')
    call s:hi('GitSignsChange',       p.yellow,   p.bg_alt, 'NONE')
    call s:hi('GitSignsDelete',       p.red,      p.bg_alt, 'NONE')
    call s:hi('GitSignsTopdelete',    p.red,      p.bg_alt, 'NONE')
    call s:hi('GitSignsChangedelete', p.orange,   p.bg_alt, 'NONE')
    call s:hi('GitSignsUntracked',    p.fg_muted, p.bg_alt, 'NONE')

    " Line number column (only used if numhl = true in gitsigns setup)
    call s:hi('GitSignsAddNr',          p.green,    p.bg_alt, 'NONE')
    call s:hi('GitSignsChangeNr',       p.yellow,   p.bg_alt, 'NONE')
    call s:hi('GitSignsDeleteNr',       p.red,      p.bg_alt, 'NONE')
    call s:hi('GitSignsTopdeleteNr',    p.red,      p.bg_alt, 'NONE')
    call s:hi('GitSignsChangedeleteNr', p.orange,   p.bg_alt, 'NONE')
    call s:hi('GitSignsUntrackedNr',    p.fg_muted, p.bg_alt, 'NONE')

    " Entire line highlights (only used if linehl = true in gitsigns setup)
    call s:hi('GitSignsAddLn',          p.none, p.bg_highlight, 'NONE')
    call s:hi('GitSignsChangeLn',       p.none, p.bg_highlight, 'NONE')
    call s:hi('GitSignsDeleteLn',       p.none, p.bg_highlight, 'NONE')
    call s:hi('GitSignsTopdeleteLn',    p.none, p.bg_highlight, 'NONE')
    call s:hi('GitSignsChangedeleteLn', p.none, p.bg_highlight, 'NONE')
    call s:hi('GitSignsUntrackedLn',    p.none, p.bg_highlight, 'NONE')

    " Word level diff inside changed lines
    call s:hi('GitSignsAddInline',    p.none, p.bg_visual, 'NONE')
    call s:hi('GitSignsChangeInline', p.none, p.bg_visual, 'NONE')
    call s:hi('GitSignsDeleteInline', p.none, p.bg_visual, 'NONE')

    " Inline preview (preview_hunk) and current line blame
    call s:hi('GitSignsAddPreview',       p.green,  p.bg_alt, 'NONE')
    call s:hi('GitSignsDeletePreview',    p.red,    p.bg_alt, 'NONE')
    call s:hi('GitSignsCurrentLineBlame', p.fg_dim, p.none,   'italic')

endfunction
