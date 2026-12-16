return {
	"which-key.nvim",
	-- cmd = { "" },
	event = "DeferredUIEnter",
	-- ft = "",
	-- keys = "",
	-- colorscheme = "",
	after = function(plugin)
		require("which-key").setup({
			win = {
				border = "single",
			},

			preset = "helix",
		})
		require("which-key").add({
			{ "<leader>a", group = "[a]i" },
			{ "<leader>ac", group = "[c]laude" },
			{ "<leader>ao", group = "[o]pencode" },
			{ "<leader>b", group = "[b]uffer" },
			{ "<leader>c", group = "[c]ode" },
			{ "<leader>d", group = "[d]ebug" },
			{ "<leader>g", group = "[g]it" },
			{ "<leader>gh", group = "[h]unk" },
			{ "<leader>go", group = "[o]cto" },
			{ "<leader>gt", group = "[t]oggle" },
			{ "<leader>m", group = "[m]arkdown" },
			{ "<leader>q", group = "[q]uit/session" },
			{ "<leader>s", group = "[s]earch" },
			{ "<leader>t", group = "[t]est" },
			{ "<leader>u", group = "[u]i/toggle" },
			{ "<leader>w", group = "[w]orkspace" },
			{ "<leader>x", group = "[x] diagnostics/trouble" },
		})
	end,
}
