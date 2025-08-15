require("mason").setup()

local cmp = require("cmp")

cmp.setup({
	snippet = {
		expand = function(args)
			require("luasnip").lsp_expand(args.body)
		end,
	},
	mapping = cmp.mapping.preset.insert({
		["<C-b>"] = cmp.mapping.scroll_docs(-4),
		["<C-f>"] = cmp.mapping.scroll_docs(4),
		["<C-Space>"] = cmp.mapping.complete(),
		["<C-e>"] = cmp.mapping.abort(),
		["<CR>"] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
	}),
	sources = cmp.config.sources({
		{ name = "nvim_lsp" },
		{ name = "luasnip" },
	}, {
		{ name = "buffer" },
	}),
})

cmp.setup.cmdline("/", {
	mapping = cmp.mapping.preset.cmdline(),
	sources = {
		{ name = "buffer" },
	},
})

cmp.setup.cmdline(":", {
	mapping = cmp.mapping.preset.cmdline(),
	sources = cmp.config.sources({
		{ name = "path" },
	}, {
		{ name = "cmdline" },
	}),
})

local elixir = require("languages/elixir")
local go = require("languages/go")
local lua = require("languages/lua")
local python = require("languages/python")
local rust = require("languages/rust")
local typescript = require("languages/typescript")

-- Original formatter configurations
local configs = {
	elixir = elixir.formatter,
	go = go.formatter,
	lua = lua.formatter,
	python = python.formatter,
	rust = rust.formatter,
	javascript = typescript.formatter.typescript,
	javascriptreact = typescript.formatter.typescriptreact,
	typescript = typescript.formatter.typescript,
	typescriptreact = typescript.formatter.typescriptreact,
	["*"] = {
		require("formatter.filetypes.any").remove_trailing_whitespace,
	},
}

require("formatter").setup({
	logging = true,
	log_level = vim.log.levels.DEBUG, -- Keep original DEBUG level
	filetype = configs,
})

vim.cmd([[
:augroup FormatAutogroup
:  autocmd!
:  autocmd BufWritePost * FormatWrite
:augroup END
]])

require("nvim-treesitter.configs").setup({
	ensure_installed = { "typescript", "go", "elixir", "eex", "heex" },
	highlight = {
		enable = true,
	},
	indent = {
		enable = true,
	},
})
