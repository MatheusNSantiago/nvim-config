local M = {}

function M.setup()
  return { ---@type LazyPluginSpec
    'nvim-lualine/lualine.nvim',
    event = 'VimEnter',
    enabled = not U.is_wsl(),
    config = M.config,
  }
end

function M.config()
  local icons = require('utils.icons')
  local statusline = require('plugins.ui.lualine.statusline')
  local lualine = require('lualine')

  lualine.setup({
    options = {
      theme = require('plugins.ui.lualine.theme'),
      component_separators = { left = '', right = '' },
      section_separators = { left = '', right = '' },
    },
    globalstatus = true,
    icons_enabled = true,
    refresh = {
      statusline = 1000, -- The refresh option sets minimum time that lualine tries
      tabline = 1000, -- to maintain between refresh. It's not guarantied if situation
      winbar = 100,   -- arises that lualine needs to refresh itself before this time
    },
    disabled_filetypes = {
      statusline = { 'NvimTree', 'toggleterm' },
      winbar = { 'help', 'startify', 'packer', 'neogitstatus', 'Trouble', 'Outline' },
    },
    sections = statusline.sections,
    inactive_sections = statusline.inactive_sections,
    winbar = {},
    extensions = {
      {
        filetypes = { 'toggleterm' },
        sections = {},
      },
      'quickfix',
      {
        filetypes = { 'NvimTree' },
        sections = {},
        winbar = {
          lualine_b = {
            {
              function()
                local repo_name = vim.fn.fnamemodify(vim.fn.getcwd(), ':t')
                return icons.git.Git .. ' ' .. repo_name
              end,
              color = { bg = 'None', fg = c.cyan, gui = 'underline,bold' },
            },
          },
        },
      },
    },
  })
end

return M
