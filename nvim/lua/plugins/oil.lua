return {
	'stevearc/oil.nvim',
	---@module 'oil'
	---@type oil.SetupOpts
	keys = {
		{ '-', '<CMD>Oil<CR>', desc = "Open parent directory" },
	},
	-- Optional dependencies
	-- dependencies = { { "nvim-mini/mini.icons", opts = {} } },
	dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
	-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
	lazy = false,
	config = function()
		require('oil').setup({ "ellisonleao/gruvbox.nvim", priority = 1000, config = true })

		vim.api.nvim_create_autocmd("BufEnter", {
			group = oil_augroup,
			pattern = "oil://*",
			callback = function(args)
				vim.keymap.set('n', '<leader>a', function()
						local current_dir = require('oil').get_current_dir()
						local relative_dir = vim.fn.fnamemodify(current_dir, ':.')
						vim.fn.setreg('+', relative_dir)
						print(string.format('Copied %s to clipboard', relative_dir))
					end,
					{ buffer = true, desc = 'Override get relative dir' })
			end,
		})
	end
}
