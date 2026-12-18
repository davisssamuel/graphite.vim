local p = vim.fn["graphite#palette#get"]()

local function c(name)
	return p[name][1]
end

local function mode(color)
	return {
		a = { fg = c("bg"), bg = color, gui = "bold" },
		b = { fg = c("fg"), bg = c("bg_highlight") },
		c = { fg = c("fg_muted"), bg = c("bg_alt") },
	}
end

local inactive = {
	a = { fg = c("fg_dim"), bg = c("bg_alt") },
	b = { fg = c("fg_dim"), bg = c("bg_alt") },
	c = { fg = c("fg_dim"), bg = c("bg_alt") },
}

return {
	normal = mode(c("slate_blue")),
	insert = mode(c("green")),
	visual = mode(c("purple")),
	replace = mode(c("red")),
	command = mode(c("yellow")),
	terminal = mode(c("cyan")),
	inactive = inactive,
}
