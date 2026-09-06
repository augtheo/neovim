-- Single icon provider for the whole config. mini.icons replaces
-- nvim-web-devicons; mock_nvim_web_devicons() shims plugins (telescope.nvim,
-- and telescope-utils.lua's custom pickers) that still hard-`require`
-- "nvim-web-devicons" so they transparently get mini.icons' glyphs instead.
--
-- Must load before anything that requires "nvim-web-devicons" (telescope,
-- telescope-utils.lua) or "mini.files" (which prefers MiniIcons when present).
return {
	"mini.icons",
	after = function()
		require("mini.icons").setup()
		require("mini.icons").mock_nvim_web_devicons()
	end,
}
