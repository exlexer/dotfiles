local lspconfig = require("lspconfig")
local common = require("languages/_common")

lspconfig.lua_ls.setup({
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim" },
			},
		},
	},
	capabilities = common.capabilities,
	on_attach = common.on_attach,
})

local result = {
	formatter = {
		require("formatter.filetypes.lua").stylua,
	},
}

return result
