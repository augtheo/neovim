return {
	"colorful-winsep.nvim",
	after = function()
		local hl = vim.api.nvim_get_hl(0, { name = "lualine_a_visual", link = false })
		require("colorful-winsep").setup({
			symbols = { "▁", "▏", "▁", " ", "🭼", "▏" },
			hi = {
				fg = hl.bg and string.format("#%06x", hl.bg) or nil,
				bg = hl.fg and string.format("#%06x", hl.fg) or nil,
			},
		})
	end,
	event = "WinNew",
}
