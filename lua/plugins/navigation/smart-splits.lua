local M = {}

function M.setup()
  local is_wsl = U.is_wsl()

  return {
    'mrjones2014/smart-splits.nvim',
    lazy = false,
    dependencies = {
      { 'smart-splits-nvim/backend-tmux', main = 'smart-splits-backend-tmux' },
    },
    config = M.config,
    keys = {
      --  ╭──────────────────────────────────────────────────────────╮
      --  │                     resizing splits                      │
      --  ╰──────────────────────────────────────────────────────────╯
      {
        is_wsl and '<A-Up>' or '<C-S-A-l>',
        function() require('smart-splits').resize_up() end,
        desc = 'smart-splits: resize up',
      },
      {
        is_wsl and '<A-Down>' or '<C-S-A-k>',
        function() require('smart-splits').resize_down() end,
        desc = 'smart-splits: resize down',
      },
      {
        is_wsl and '<A-Left>' or '<C-S-A-j>',
        function() require('smart-splits').resize_left() end,
        desc = 'smart-splits: resize left',
      },
      {
        is_wsl and '<A-Right>' or '<C-S-A-ç>',
        function() require('smart-splits').resize_right() end,
        desc = 'smart-splits: resize right',
      },

      --  ╭──────────────────────────────────────────────────────────╮
      --  │                  moving between splits                   │
      --  ╰──────────────────────────────────────────────────────────╯
      {
        '<C-l>',
        function() require('smart-splits').move_cursor_up() end,
        desc = 'smart-splits: move cursor up',
      },
      {
        '<C-k>',
        function() require('smart-splits').move_cursor_down() end,
        desc = 'smart-splits: move cursor down',
      },
      {
        '<C-j>',
        function() require('smart-splits').move_cursor_left() end,
        desc = 'smart-splits: move cursor left',
      },
      {
        is_wsl and '<C-A-a>' or '<C-ç>',
        function() require('smart-splits').move_cursor_right() end,
        desc = 'smart-splits: move cursor right',
      },
      --  ╭──────────────────────────────────────────────────────────╮
      --  │                     Swapping splits                      │
      --  ╰──────────────────────────────────────────────────────────╯
      { '<leader>J', function() require('smart-splits').swap_buf_left() end, desc = 'smart-splits: swap buffer left' },
      {
        '<leader>Ç',
        function() require('smart-splits').swap_buf_right() end,
        desc = 'smart-splits: swap buffer right',
      },
      { '<leader>L', function() require('smart-splits').swap_buf_up() end,   desc = 'smart-splits: swap buffer up' },
      { '<leader>K', function() require('smart-splits').swap_buf_down() end, desc = 'smart-splits: swap buffer down' },
    },
  }
end

function M.config()
  -- tmux backend options (zoom etc.) live in the backend plugin
  require('smart-splits-backend-tmux').setup({
    -- refuse to navigate out of a zoomed tmux pane
    disable_nav_when_zoomed = true,
  })

  require('smart-splits').setup({
    -- Ignored buffer types (only while resizing)
    ignored_buftypes = {
      'nofile',
      'quickfix',
      'prompt',
    },
    -- Ignored filetypes (only while resizing)
    ignored_filetypes = { 'NvimTree' },
    resize = {
      -- the default number of lines/columns to resize by at a time
      amount = 3,
      -- ignore these autocmd events (via :h eventignore) while resizing
      ignored_events = {
        'BufEnter',
        'WinEnter',
      },
    },
    move = {
      -- cursor at an edge moving towards that edge: 'wrap' | 'split' | 'stop' | function
      at_edge = 'stop',
      -- moving left/right keeps the cursor on the same *screen* row
      same_row = false,
    },
    swap = {
      -- cursor follows the buffer when swapping
      move_cursor = true,
    },
    mux = {
      backend = 'smart-splits-backend-tmux',
    },
    log = {
      -- one of: 'trace'|'debug'|'info'|'warn'|'error'|'fatal'
      level = 'info',
    },
  })
end

return M
