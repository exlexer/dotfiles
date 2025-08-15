local fn = vim.fn

-- Automatically install packer
local install_path = fn.stdpath("data") .. "/site/pack/packer/start/packer.nvim"
if fn.empty(fn.glob(install_path)) > 0 then
	PACKER_BOOTSTRAP = fn.system({
		"git",
		"clone",
		"--depth",
		"1",
		"https://github.com/wbthomason/packer.nvim",
		install_path,
	})
	print("Installing packer close and reopen Neovim...")
	vim.cmd([[packadd packer.nvim]])
end

-- Autocommand that reloads neovim whenever you save the plugins.lua file
vim.cmd([[
  augroup packer_user_config
    autocmd!
    autocmd BufWritePost *-config.lua source <afile>
  augroup end
]])

vim.cmd([[
  augroup packer_user_config
    autocmd!
    autocmd BufWritePost plugins-config.lua source <afile> | PackerSync
  augroup end
]])

-- Use a protected call so we don't error out on first use
local status_ok, packer = pcall(require, "packer")
if not status_ok then
	return
end

-- Have packer use a popup window
packer.init({
	display = {
		open_fn = function()
			return require("packer.util").float({ border = "rounded" })
		end,
	},
})

-- Install your plugins here
return packer.startup(function(use)
	-- packager manager
	use("wbthomason/packer.nvim")

	-- styling
	use("nvim-lua/plenary.nvim")
	use("nvim-lua/popup.nvim")
	use("rmehri01/onenord.nvim")
	use("nvim-tree/nvim-web-devicons")
	use({ "nvim-lualine/lualine.nvim", requires = { "nvim-tree/nvim-web-devicons", opt = true } })
	use("lukas-reineke/indent-blankline.nvim")
	use("stevearc/dressing.nvim")

	-- fzf
	use({ "ibhagwan/fzf-lua", requires = { "nvim-tree/nvim-web-devicons" } })

	-- navigation
	use({
		"nvim-tree/nvim-tree.lua",
		requires = {
			"nvim-tree/nvim-web-devicons", -- optional
		},
	})
	use("christoomey/vim-tmux-navigator")

	-- git
	use("tpope/vim-fugitive")
	use("f-person/git-blame.nvim")
	use("lewis6991/gitsigns.nvim")

	use("tpope/vim-commentary")

	-- Completion
	use("hrsh7th/nvim-cmp")
	use("hrsh7th/cmp-buffer")
	use("hrsh7th/cmp-path")
	use("hrsh7th/cmp-cmdline")
	use("hrsh7th/cmp-nvim-lsp")
	use("L3MON4D3/LuaSnip")
	use("saadparwaiz1/cmp_luasnip")
	use({ "petertriho/cmp-git", requires = "nvim-lua/plenary.nvim" })

	-- language servers
	use("williamboman/mason.nvim")
	use("neovim/nvim-lspconfig")
	use("mhartington/formatter.nvim")
	use("nvim-treesitter/nvim-treesitter")

	-- language specific
	-- typescript
	use("jose-elias-alvarez/nvim-lsp-ts-utils")

	-- which-key
	use({
		"folke/which-key.nvim",
		config = function()
			vim.o.timeout = true
			vim.o.timeoutlen = 300
			require("which-key").setup({})
		end,
	})

	-- ai
	use("augmentcode/augment.vim")

	-- Automatically set up your configuration after cloning packer.nvim
	-- Put this at the end after all plugins
	if PACKER_BOOTSTRAP then
		require("packer").sync()
	end
end)
