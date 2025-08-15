require("options-config")
require("plugins-config")
require("navigation-config")
require("lsp-config")
require("fzf-config")
require("git-config")
require("styling-config")

-- Add to ~/.config/nvim/init.lua or create a new file
local log_file = vim.fn.expand("~/.local/state/nvim/formatter.log")
vim.api.nvim_create_autocmd("User", {
	pattern = "FormatterPre",
	callback = function()
		vim.fn.writefile({ os.date("%Y-%m-%d %H:%M:%S") .. " - Formatter starting" }, log_file, "a")
	end,
})

-- Override vim.notify to capture formatter messages
local orig_notify = vim.notify
vim.notify = function(msg, level, opts)
	orig_notify(msg, level, opts)
	if type(msg) == "string" and msg:match("formatter") then
		vim.fn.writefile({ os.date("%Y-%m-%d %H:%M:%S") .. " - " .. msg }, log_file, "a")
	end
end
