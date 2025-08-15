local lspconfig = require("lspconfig")
local common = require("languages/_common")

lspconfig.elixirls.setup({
	capabilities = common.capabilities,
	on_attach = common.on_attach,
	cmd = { "/Users/kylehilton/elixir-ls/language_server.sh" },
})

local result = {
	formatter = {
		require("formatter.filetypes.elixir").mixformat,
	},
}

return result
