local wk = require("which-key")

require("nvim-tree").setup({
	view = {
		width = 40,
	},
})

wk.add({
	"<Leader>t",
	":NvimTreeFindFileToggle<CR>",
	desc = "Find file in tree",
})
