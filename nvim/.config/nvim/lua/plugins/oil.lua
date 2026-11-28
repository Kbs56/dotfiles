local in_rex = (vim.env.REX_BLOCK or "") ~= ""

return {
	"stevearc/oil.nvim",
	---@module 'oil'
	---@type oil.SetupOpts
	opts = {
		view_options = {
			show_hidden = true,
		},
		float = in_rex and {
			win_options = {
				winhighlight = "NormalFloat:Normal,FloatBorder:WinSeparator,FloatTitle:Title",
			},
		} or nil,
	},
	-- Optional dependencies
	dependencies = { { "echasnovski/mini.icons", opts = {} } },
	-- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
	-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
	lazy = false,
}
