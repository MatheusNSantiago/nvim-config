---@type FiletypeSettings
return {
	mappings = {
		-- sobrescreve o K buffer-local do lean.nvim (hover interativo) pelo hover do lspsaga
		{ 'n', 'K', '<cmd>Lspsaga hover_doc<CR>', desc = 'Lspsaga hover' },
	},
}
