local lspconfig = require("lspconfig")
local common = require("languages/_common")

lspconfig.gopls.setup({
	capabilities = common.capabilities,
	on_attach = common.on_attach,
})

lspconfig.golangci_lint_ls.setup({
	capabilities = common.capabilities,
	on_attach = common.on_attach,
})

local result = {
	formatter = {
		require("formatter.filetypes.go").gofmt,
	},
}

return result
