local cmp_nvim_lsp = require("cmp_nvim_lsp")
local wk = require("which-key")

local common = {}

function common.buf_map(bufnr, mode, lhs, rhs, opts)
	vim.api.nvim_buf_set_keymap(bufnr, mode, lhs, rhs, opts or {
		silent = true,
	})
end

function common.on_attach(client, bufnr)
	vim.cmd("command! LspDef lua vim.lsp.buf.definition()")
	vim.cmd("command! LspCodeAction lua vim.lsp.buf.code_action()")
	vim.cmd("command! LspHover lua vim.lsp.buf.hover()")
	vim.cmd("command! LspRename lua vim.lsp.buf.rename()")
	vim.cmd("command! LspRefs lua vim.lsp.buf.references()")
	vim.cmd("command! LspTypeDef lua vim.lsp.buf.type_definition()")
	vim.cmd("command! LspImplementation lua vim.lsp.buf.implementation()")
	vim.cmd("command! LspDiagPrev lua vim.diagnostic.goto_prev()")
	vim.cmd("command! LspDiagNext lua vim.diagnostic.goto_next()")
	vim.cmd("command! LspDiagList lua vim.diagnostic.setqflist()")
	vim.cmd("command! LspDiagLine lua vim.diagnostic.open_float()")
	vim.cmd("command! LspSignatureHelp lua vim.lsp.buf.signature_help()")

	wk.add({ "K", ":LspHover<CR>", buffer = bufnr, desc = "Hover" })
	wk.add({ "[a", ":LspDiagPrev<CR>", buffer = bufnr, desc = "Previous diagnostic" })
	wk.add({ "]a", ":LspDiagNext<CR>", buffer = bufnr, desc = "Next diagnostic" })
	wk.add({ "ga", ":LspCodeAction<CR>", buffer = bufnr, desc = "Code action" })
	wk.add({ "gd", ":LspDef<CR>", buffer = bufnr, desc = "Go to definition" })
	wk.add({ "gr", ":LspRename<CR>", buffer = bufnr, desc = "Rename" })
	wk.add({ "gy", ":LspTypeDef<CR>", buffer = bufnr, desc = "Type definition" })
	wk.add({ "<Leader>A", ":LspDiagList<CR>", buffer = bufnr, desc = "List diagnostics" })
	wk.add({ "<Leader>R", ":LspRefs<CR>", buffer = bufnr, desc = "References" })
	wk.add({ "<Leader>a", ":LspDiagLine<CR>", buffer = bufnr, desc = "Show line diagnostics" })
	wk.add({ "<Leader>x", ":LspSignatureHelp<CR>", buffer = bufnr, desc = "Signature help" })
end

common.capabilities = cmp_nvim_lsp.default_capabilities(vim.lsp.protocol.make_client_capabilities())

return common
