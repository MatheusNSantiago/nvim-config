-- Runner do Tern: a parte de janela fica no plugin ~/.config/tern/plugins/tern-terminal.
local M = {}
M.active = vim.env.TERN_PANE ~= nil and vim.env.TMUX == nil

local function send(op, arg)
  local path = ('/ternterminal/%s/%s'):format(op, vim.env.TERN_PANE)
  if arg then path = path .. '/' .. vim.base64.encode(arg):gsub('%+', '-'):gsub('/', '_') end
  return vim.system({ 'tern', 'open', path })
end

local function toggle(orientation) send(orientation, vim.fn.getcwd()) end

---Foca o pane do Tern na direção; usado pelo smart-splits na borda do nvim.
function M.focus(direction) send(direction) end

function M.setup()
  return {
    'tern-terminal',
    virtual = true,
    lazy = false,
    cond = M.active,
    keys = {
      { '<A-i>', function() toggle('v') end, mode = { 'n', 'i', 'x' }, desc = 'tern-terminal: toggle runner horizontal' },
      { '<A-v>', function() toggle('h') end, mode = { 'n', 'i', 'x' }, desc = 'tern-terminal: toggle runner vertical' },
    },
    init = function()
      vim.api.nvim_create_autocmd('VimLeave', { callback = function() send('cleanup'):wait(2000) end })
    end,
  }
end

return M
