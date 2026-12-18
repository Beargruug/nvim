-- GitHub PR review inside nvim (inline comments, approve / request changes). Uses `gh` auth.
return {
	"pwntester/octo.nvim",
	cmd = "Octo",
	keys = {
		{ "<leader>gp", "<cmd>Octo pr list<CR>", desc = "Octo: list open PRs" },
		{ "<leader>gr", "<cmd>Octo review<CR>", desc = "Octo: start/resume review of current PR" },
		{ "<leader>gS", "<cmd>Octo review submit<CR>", desc = "Octo: submit review" },
	},
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		picker = "telescope",
	},
}
