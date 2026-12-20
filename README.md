A minimal colorscheme designed using tonsky's [principles for syntax highlighting](https://tonsky.me/blog/syntax-highlighting/).

Loosely based on Vim 8.0 "slate".

---

Per the principles in the article, there are only 4 classes and 7 syntactic colors (the latter 3 for diagnostics):

- Green: strings
- Purple:  statically known constants (numbers, symbols, keywords, booleans)
- Yellow: comments
- Blue: global definitions
- Red: errors
- Orange: warnings
- Slate: hints

Obviously the colorscheme has defined more colors than these, but that is primarily for UI elements.

---

![screenshot](screenshot.png)

---

To install in Vim, run:

```
mkdir -p ~/.vim/pack/plugins/start
git clone --depth=1 https://github.com/davisssamuel/graphite.vim ~/.vim/pack/plugins/start
```

Alternatively, if you want to use this colorscheme in your own, version-controlled dotfiles, use:

```
git submodule add --depth=1 https://github.com/davisssamuel/graphite.vim .vim/pack/plugins/start/graphite
```

NOTE: be sure to run this inside the root of your dotfiles repo.

Then, add the following to your `.vimrc`:

```vim
set termguicolors
colorscheme graphite
syntax enable
```

To install in Neovim (0.12+), add the following to your `init.lua`:

```lua
vim.pack.add({ "https://github.com/davisssamuel/graphite.vim" })
vim.opt.termguicolors = true
vim.cmd.colorscheme("graphite")
```

Terminal colorschemes can be found in `extras`.

---

To customize syntax highlighting for a specific language in Vim, add or modify a file in `after/syntax`. You can link to an existing highlight group from `autoload/graphite/groups.vim` or use the built-in palette and helper function to define syntax highlighting.

```vim
" Linking to an existing highlight group
hi! link rustType      Identifier
hi! link rustStructure Structure

" Defining syntax highlighting with the built-ins
let s:p = graphite#palette#get()
let s:hi = function('graphite#groups#hi')
call s:hi('rustAttribute',  s:p.fg_muted, s:p.none, 'NONE')
call s:hi('rustModPathSep', s:p.fg_muted, s:p.none, 'NONE')
```
