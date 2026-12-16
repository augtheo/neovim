require("lze").load({
	{
		"conform.nvim",
		auto_enable = true,
		event = "BufWritePre",
		keys = {
			{ "<leader>cf", mode = { "n", "v" }, desc = "[C]ode [F]ormat" },
		},
		after = function(_)
			local conform = require("conform")
			local languages = require("augtheo.languages")

			conform.setup({
				formatters_by_ft = languages.get_formatters_by_ft(),
				format_on_save = function(bufnr)
					if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
						return
					end
					return { timeout_ms = 1000, lsp_format = "fallback" }
				end,
			})

			vim.keymap.set({ "n", "v" }, "<leader>cf", function()
				conform.format({
					lsp_format = "fallback",
					async = false,
					timeout_ms = 1000,
				})
			end, { desc = "[C]ode [F]ormat" })
		end,
	},
})
