local M = {}

---@see https://github.com/mfussenegger/nvim-lint
function M.setup()
  return {
    'mfussenegger/nvim-lint',
    config = M.config,
    event = 'LspAttach',
  }
end

function M.config()
  local lint = require('lint')
  -- local configs = vim.g.vim_dir .. '/lua/lsp/linter-config/'

	lint.linters_by_ft = {
		javascript = { 'eslint_d', 'oxlint' },
		typescript = { 'eslint_d', 'oxlint' },
		javascriptreact = { 'eslint_d' },
		typescriptreact = { 'eslint_d' },
		html = { 'htmlhint', 'eslint_d' },
		json = { 'jsonlint' },
	}
	table.insert(lint.linters.eslint_d.args, 1, '--no-warn-ignored')
	-- local add_args = function(linter, args) vim.list_extend(lint.linters[linter].args, args) end
	-- add_args('ruff', { '--config', configs .. '/ruff.toml' })

  utils.api.augroup('nvim-lint-augroup', {
    event = { 'BufEnter', 'LspAttach', 'BufReadPost', 'BufWritePost', 'InsertLeave', 'CursorHold', 'TextChanged' },
    command = function() vim.schedule(M.try_lint) end,
  })
end

--- eslint_d fica fora do linters_by_ft: sem config de ESLint (ex.: projetos
--- com oxlint) ele só falha, num processo novo a cada CursorHold/TextChanged.
local eslint_filetypes = { 'javascript', 'typescript', 'javascriptreact', 'typescriptreact', 'html' }
local eslint_configs = {
  'eslint.config.js',
  'eslint.config.mjs',
  'eslint.config.cjs',
  'eslint.config.ts',
  'eslint.config.mts',
  'eslint.config.cts',
  '.eslintrc',
  '.eslintrc.js',
  '.eslintrc.cjs',
  '.eslintrc.json',
  '.eslintrc.yaml',
  '.eslintrc.yml',
}

function M.try_lint()
  local lint = require('lint')
  lint.try_lint()
  if vim.tbl_contains(eslint_filetypes, vim.bo.filetype) and vim.fs.root(0, eslint_configs) then
    lint.try_lint('eslint_d')
  end
end

return M
