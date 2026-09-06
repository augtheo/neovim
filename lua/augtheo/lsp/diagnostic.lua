local icons = require("augtheo.icons")

local severity = vim.diagnostic.severity

local config = {
	virtual_text = {
		prefix = "",
		suffix = " ",
		severity = { min = vim.diagnostic.severity.WARN },
	},
	-- `vim.diagnostic.config`'s signs table wants `text` keyed by the
	-- severity constant (vim.diagnostic.severity.*). It does not read
	-- legacy `sign_define`-registered signs at all, so without this,
	-- Neovim silently falls back to its built-in "E"/"W"/"I"/"H" letters.
	signs = {
		text = {
			[severity.ERROR] = icons.diagnostics.Error,
			[severity.WARN] = icons.diagnostics.Warn,
			[severity.HINT] = icons.diagnostics.Hint,
			[severity.INFO] = icons.diagnostics.Info,
		},
	},
	update_in_insert = true,
	underline = false,
	severity_sort = true,
	float = {
		focusable = true,
		style = "minimal",
		source = "always",
		header = "",
		prefix = "",
	},
}

vim.diagnostic.config(config)
