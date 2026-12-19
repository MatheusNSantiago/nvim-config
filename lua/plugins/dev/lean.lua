local M = {}

function M.setup()
	return { ---@type LazyPluginSpec
		'Julian/lean.nvim',
		event = { 'BufReadPre *.lean', 'BufNewFile *.lean' },
		-- config = M.config,
		dependencies = {
			-- optional dependencies:

			-- 'nvim-telescope/telescope.nvim', -- for Lean-specific pickers
			-- 'andymass/vim-matchup',          -- for enhanced % motion behavior
			-- 'andrewradev/switch.vim',        -- for switch support
			-- 'tomtom/tcomment_vim',           -- for commenting
		},
		init = function()
			---@type lean.Config
			vim.g.lean_config = { -- see the manual for full configuration options
				mappings = true,
			}
			-- leanls é ligado pelo lean.nvim (vim.lsp.enable), fora do lsp.setup; sem isso gd/gr/gf não existem
			vim.lsp.config('leanls', {
				on_attach = function(client, bufnr) require('lsp').common_on_attach(client, bufnr) end,
			})
		end,
	}
end

function M.config() end

return M
