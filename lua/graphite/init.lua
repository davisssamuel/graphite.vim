local M = {}

local ts_links = {
	["@comment"] = "Comment",
	["@string"] = "String",
	["@string.escape"] = "SpecialChar",
	["@string.regex"] = "SpecialChar",
	["@character"] = "Character",
	["@number"] = "Number",
	["@boolean"] = "Boolean",
	["@float"] = "Float",
	["@constant"] = "Constant",
	["@constant.builtin"] = "Constant",
	["@function"] = "Function",
	["@function.builtin"] = "Function",
	["@function.call"] = "Function",
	["@function.macro"] = "Macro",
	["@method"] = "Function",
	["@method.call"] = "Function",
	["@constructor"] = "Type",
	["@keyword"] = "Keyword",
	["@keyword.function"] = "Keyword",
	["@keyword.return"] = "Keyword",
	["@keyword.operator"] = "Operator",
	["@keyword.import"] = "Include",
	["@conditional"] = "Conditional",
	["@repeat"] = "Repeat",
	["@operator"] = "Operator",
	["@punctuation.delimiter"] = "Delimiter",
	["@punctuation.bracket"] = "Delimiter",
	["@punctuation.special"] = "SpecialChar",
	["@type"] = "Identifier",
	["@type.builtin"] = "Identifier",
	["@type.definition"] = "Type",
	["@variable"] = "Identifier",
	["@variable.builtin"] = "Identifier",
	["@variable.parameter"] = "Identifier",
	["@property"] = "Identifier",
	["@field"] = "Identifier",
	["@namespace"] = "Identifier",
	["@module"] = "Identifier",
	["@tag"] = "Statement",
	["@tag.attribute"] = "Identifier",
	["@attribute"] = "PreProc",
	["@preproc"] = "PreProc",
	["@include"] = "Include",
	["@markup.heading"] = "markdownH1",
	["@markup.strong"] = "markdownBold",
	["@markup.italic"] = "markdownItalic",
	["@markup.strikethrough"] = "markdownStrike",
	["@markup.raw"] = "markdownCode",
	["@markup.link.url"] = "helpURL",
	["@markup.link"] = "markdownLinkText",
}

-- Called by colors/graphite.vim: applies the Neovim-only highlights
function M.setup()
	local palette = vim.fn["graphite#palette#get"]()

	local function hex(name)
		return palette[name][1]
	end

	local hl = vim.api.nvim_set_hl

	for group, target in pairs(ts_links) do
		hl(0, group, { link = target })
	end

	-- Built-in UI elements
	hl(0, "NormalFloat", { fg = hex("fg"), bg = hex("bg_alt") })
	hl(0, "FloatBorder", { fg = hex("fg_dim"), bg = hex("bg_alt") })
	hl(0, "FloatTitle", { fg = hex("slate_blue"), bg = hex("bg_alt"), bold = true })
	hl(0, "FloatFooter", { fg = hex("fg_dim"), bg = hex("bg_alt") })
	hl(0, "Removed", { fg = hex("red") })
	hl(0, "Added", { fg = hex("green") })

	-- Built-in LSP and diagnostics
	hl(0, "DiagnosticError", { fg = hex("red") })
	hl(0, "DiagnosticWarn", { fg = hex("orange") })
	hl(0, "DiagnosticInfo", { fg = hex("cyan") })
	hl(0, "DiagnosticHint", { fg = hex("slate_blue") })

	hl(0, "DiagnosticUnderlineError", { sp = hex("red"), underline = true })
	hl(0, "DiagnosticUnderlineWarn", { sp = hex("orange"), underline = true })
	hl(0, "DiagnosticUnderlineInfo", { sp = hex("cyan"), underline = true })
	hl(0, "DiagnosticUnderlineHint", { sp = hex("slate_blue"), underline = true })

	hl(0, "DiagnosticVirtualTextError", { fg = hex("red"), italic = true })
	hl(0, "DiagnosticVirtualTextWarn", { fg = hex("orange"), italic = true })
	hl(0, "DiagnosticVirtualTextInfo", { fg = hex("cyan"), italic = true })
	hl(0, "DiagnosticVirtualTextHint", { fg = hex("slate_blue"), italic = true })

	-- Neovim reads terminal colors from g:terminal_color_0 through _15
	for i, color in ipairs(vim.fn["graphite#palette#ansi"]()) do
		vim.g["terminal_color_" .. (i - 1)] = color
	end
end

return M
