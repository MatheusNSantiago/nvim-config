local M = {}

function M.setup()
	return {
		'stevearc/conform.nvim',
		event = { 'BufWritePre' },
		keys = {
			{
				'<leader>ff',
				function() require('conform').format({ async = true }) end,
				desc = 'Format buffer',
			},
		},
		config = M.config,
	}
end

function M.config()
	local conform = require('conform')

	conform.setup({

		formatters_by_ft = {
			lua = { 'stylua' },
			go = { 'goimports', 'gofmt' },
			c = { 'clang-format' },
			dart = { 'dart_format' },
			yamlfmt = { 'yamlfmt' },
			fish = { 'fish_indent' },
			javascript = { 'oxfmt', 'prettierd' },
			typescript = { 'oxfmt', 'prettierd', 'oxlint' },
			javascriptreact = { 'oxfmt', 'prettierd', 'rustywind' },
			typescriptreact = { 'oxfmt', 'prettierd', 'rustywind' },
			html = { 'oxfmt', 'prettierd' },
			htmlangular = { 'oxfmt', 'prettierd' },
			python = { 'black', 'isort' },
			markdown = { 'oxfmt', 'prettierd' },
			java = { 'google-java-format' },
			xml = { 'xmlformatter' },
			toml = { 'pyproject-fmt' },
		},
		default_format_opts = { lsp_format = 'fallback' },

		-- Set the log level. Use `:ConformInfo` to see the location of the log file.
		log_level = vim.log.levels.ERROR,
		-- Conform will notify you when a formatter errors
		notify_on_error = true,
		-- Conform will notify you when no formatters are available for the buffer
		notify_no_formatters = true,
		-- Custom formatters and overrides for built-in formatters
		---@see https://github.com/stevearc/conform.nvim?tab=readme-ov-file#options
		formatters = {
			stylua = {
				append_args = {
					'--config-path',
					vim.fn.expand('~/.config/nvim/lua/lsp/linter-config/stylua.toml'),
				},
			},
			-- oxfmt só em projeto com config dele; prettierd só onde não tem oxfmt
			oxfmt = { require_cwd = true },
			prettierd = {
				condition = function(_, ctx) return not conform.get_formatter_info('oxfmt', ctx.buf).available end,
			},
		},
	})
end

return M
