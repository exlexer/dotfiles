local lspconfig = require("lspconfig")
local common = require("languages/_common")

lspconfig.ts_ls.setup({
	capabilities = common.capabilities,
	on_attach = common.on_attach,
})

lspconfig.eslint.setup({
	capabilities = common.capabilities,
	on_attach = common.on_attach,
})

local result = {
	formatter = {
		typescript = {
			require("formatter.filetypes.javascript").prettierd,
			require("formatter.filetypes.javascript").eslint_d,
		},
		typescriptreact = {
			require("formatter.filetypes.javascriptreact").prettierd,
			require("formatter.filetypes.javascript").eslint_d,
		},
	},
}

return result
