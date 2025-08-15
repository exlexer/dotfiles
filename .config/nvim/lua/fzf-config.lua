local wk = require("which-key")

wk.add({ "<Leader>b", ":FzfLua buffers<CR>", desc = "Fuzzy Find buffer" })
wk.add({ "<Leader>f", ":FzfLua files<CR>", desc = "Fuzzy Find file" })
wk.add({ "<Leader>g", ":FzfLua live_grep_resume<CR>", desc = "Fuzzy Find in project" })
wk.add({ "<Leader>gg", ":FzfLua live_grep<CR>", desc = "Fuzzy Find in project (force new)" })
