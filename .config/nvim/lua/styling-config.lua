require("ibl").setup()

local onenord = require("onenord")

local filename = {
	"filename",
	path = 1,
}

local mode = {
	"mode",
	fmt = function(str)
		return str:sub(1, 1)
	end,
}

local dark_theme = "onenord"

onenord.setup({})
pcall(vim.cmd, "colorscheme " .. dark_theme)

require("lualine").setup({
	options = {
		theme = "onenord",
	},
	sections = {
		lualine_a = { mode },
		lualine_x = { "filetype" },
		lualine_z = {},
	},
	inactive_sections = {
		lualine_c = { filename },
	},
})

require("nvim-web-devicons").setup({
	override = {
		zsh = {
			icon = "",
			color = "#428850",
			cterm_color = "65",
			name = "Zsh",
		},
	},
	color_icons = true,
	default = true,
	strict = true,
	variant = "light|dark",
	override_by_filename = {
		[".gitignore"] = {
			icon = "",
			color = "#f1502f",
			name = "Gitignore",
		},
		["docker-compose.yaml"] = {
			icon = "",
			color = "#f1502f",
			name = "Gitignore",
		},
		["Dockerfile"] = {
			icon = "",
			color = "#f1502f",
			name = "Gitignore",
		},
		[".dockerignore"] = {
			icon = "",
			color = "#f1502f",
			name = "Gitignore",
		},
		["requirements.txt"] = {
			icon = "",
			color = "#f1502f",
			name = "Gitignore",
		},
	},
	override_by_extension = {
		["log"] = {
			icon = "",
			color = "#81e043",
			name = "Log",
		},
	},
})
