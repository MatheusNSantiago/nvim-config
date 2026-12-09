-- Números relativos na janela ativa, absolutos fora dela, no insert e na linha de comando.
-- ref: https://github.com/sitiom/nvim-numbertoggle
--
-- O plugin original dava `redraw` de tela inteira em todo BufLeave/WinLeave/
-- InsertEnter (~25ms por troca de buffer). O redraw só é necessário em
-- CmdlineEnter (neovim/neovim#32068: a troca de relativenumber não aparece
-- enquanto a linha de comando está aberta); nos outros eventos o próprio
-- ciclo de redraw do nvim já mostra a mudança.

return {
	setup = function()
		utils.api.augroup('numbertoggle', {
			event = { 'BufEnter', 'FocusGained', 'InsertLeave', 'CmdlineLeave', 'WinEnter' },
			command = function()
				if vim.o.nu and vim.api.nvim_get_mode().mode ~= 'i' then vim.opt.relativenumber = true end
			end,
		}, {
			event = { 'BufLeave', 'FocusLost', 'InsertEnter', 'CmdlineEnter', 'WinLeave' },
			command = function(args)
				if not vim.o.nu then return end
				vim.opt.relativenumber = false
				local cmdtype = vim.v.event.cmdtype
				if args.event == 'CmdlineEnter' and cmdtype ~= '@' and cmdtype ~= '-' then vim.cmd('redraw') end
			end,
		})
	end,
}
