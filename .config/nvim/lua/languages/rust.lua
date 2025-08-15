local lspconfig = require("lspconfig")
local common = require("languages/_common")

lspconfig.rust_analyzer.setup({
	capabilities = common.capabilities,
	on_attach = common.on_attach,
})

local result = {}

return result
