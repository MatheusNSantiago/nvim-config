local opt = vim.opt
local o = vim.o
vim.g.mapleader = vim.keycode('<space>')

opt.hidden = true
opt.encoding = 'utf-8'
opt.showmatch = true -- show matching brackets.
o.completeopt = 'menu,menuone,popup,fuzzy'
opt.pumheight = 10 -- Maximum number of items to show in the popup menu
o.winborder = 'single' -- borda padrão nos floats (hover do lean.nvim, vim.lsp.buf.hover etc.)
o.shell = "zsh"

-- opt.mouse = ""      -- disabilita o mouse

opt.undofile = true -- Salva histórico de undo
o.undolevels = 10000 -- Max undo

-- Indentação
opt.autoindent = true -- indent a new line the same as the current line
opt.smartindent = true
opt.cindent = true
opt.tabstop = 2 -- number of columns occupied by a tab character
opt.shiftwidth = 2 -- width for autoindents
opt.softtabstop = 2 -- see multiple spaces as tabstops
opt.smarttab = true
opt.expandtab = true -- converts tabs to white space

-- Texto
opt.lbr = true -- ligar o linebreak
opt.tw = 500 -- linebreak on 500 characters
opt.wrap = true -- wrap lines

-- Fold
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true
vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'

-- Coisos de UI
opt.signcolumn = 'yes' -- Adiciona uma coluna (de signs) do lado dos números
opt.cmdheight = 1
opt.number = true
opt.relativenumber = true
opt.scrolloff = 6 -- número de mínimo de linhas acima e abaixo do cursor
-- opt.splitkeep = 'screen'
opt.laststatus = 3
opt.cursorline = true
opt.termguicolors = true
opt.background = 'dark'
vim.g.netrw_banner = 0


-- Desabilitar Backups
opt.swapfile = false -- No swap files
opt.backup = false -- No backup files
opt.writebackup = false -- No backup files

-- Search settings
opt.hlsearch = true -- highlight search results
opt.ignorecase = true -- case insensitive matching
opt.incsearch = true -- Start showing results as you type
opt.smartcase = true -- Be smart about case sensitivity when searching
opt.path:remove('/usr/include')
opt.path:append('**')
opt.wildignorecase = true
opt.wildignore:append('**/node_modules/*')
opt.wildignore:append('**/.git/*')

vim.o.updatetime = 200 -- save swap file with 200ms debouncing

vim.opt.clipboard = 'unnamedplus'

-- O PATH do WSL traz os diretórios do Windows (/mnt/c/...) repetidos.
-- Todo executable() que não acha o binário varre cada um deles via 9P
-- (~6ms por diretório): remover as duplicatas corta esse custo sem perder
-- nenhuma ferramenta do Windows (powershell.exe, code, explorer.exe).
vim.env.PATH = table.concat(vim.list.unique(vim.split(vim.env.PATH, ':', { trimempty = true })), ':')

-- Sem isso, o nvim descobre o provider testando ~12 executáveis
-- (wl-copy, xsel, win32yank.exe…) que não existem aqui antes de chegar no
-- tmux: ~1,8s no startup. Fora do tmux continua a detecção padrão.
if vim.env.TMUX then vim.g.clipboard = 'tmux' end

-- Providers remotos (pynvim, neovim-ruby, neovim-node, Neovim::Ext) não são
-- usados: nenhum plugin instalado tem rplugin e o pynvim nem está instalado.
-- O ftplugin de Python consulta has('python3'), o que fazia o nvim testar
-- ~6 executáveis python3.x (~200ms cada no WSL) ao abrir todo .py.
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_node_provider = 0
