require("lze").load({
	{
		"nvim-lint",
		auto_enable = true,
		event = "FileType",
		after = function(_)
			local languages = require("augtheo.languages")
			local lint = require("lint")
			lint.linters_by_ft = languages.get_linters_by_ft()

			vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
				group = vim.api.nvim_create_augroup("UserLint", { clear = true }),
				callback = function()
					lint.try_lint()
				end,
			})

			lint.try_lint()
		end,
	},
})
