return {
	{
		"mini.bracketed",
		after = function()
			require("mini.bracketed").setup({
				file = { suffix = "" },
				quickfix = { suffix = "" },
				treesitter = { suffix = "" },
			})
		end,
		for_cat = "general",
		event = "DeferredUIEnter",
	},

	{
		"mini.surround",
		after = function()
			require("mini.surround").setup()
		end,
		for_cat = "general",
		event = "DeferredUIEnter",
	},

	{
		"mini.align",
		after = function()
			require("mini.align").setup()
		end,
		for_cat = "general",
		event = "DeferredUIEnter",
	},
}
