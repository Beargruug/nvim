return {
	{
		"nvim-telescope/telescope.nvim",
		cmd = "Telescope",
		keys = {
			"<leader>vf",
			"<c-P>",
			"<leader>vh",
			"<leader>of",
			"<leader>/",
			"<leader>or",
			"<leader>cb",
			"<leader>gwb",
			"<leader>sn",
			"<leader>gwt",
			"<leader>gct",
			"<leader>gdt",
			"<leader>pws",
			"<leader>pWs",
		},
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			"ThePrimeagen/git-worktree.nvim",
		},
		config = function()
			require("telescope").setup({
				defaults = {
					wrap_results = true,
					-- --hidden: search dotfiles/dot-dirs (e.g. stow's nvim/.config/...); still skip .git
					vimgrep_arguments = {
						"rg",
						"--color=never",
						"--no-heading",
						"--with-filename",
						"--line-number",
						"--column",
						"--smart-case",
						"--hidden",
						"--glob",
						"!**/.git/*",
					},
				},
				pickers = {
					find_files = {
						find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
					},
				},
				extensions = {
					fzf = {},
				},
			})

			pcall(require("telescope").load_extension, "fzf")
			pcall(require("telescope").load_extension, "git_worktree")

			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<leader>vf", builtin.find_files, {})
			vim.keymap.set("n", "<c-P>", builtin.git_files, {})
			vim.keymap.set("n", "<leader>vh", builtin.help_tags, {})
			vim.keymap.set("n", "<leader>of", builtin.oldfiles, {})
			vim.keymap.set("n", "<leader>/", builtin.current_buffer_fuzzy_find)
			vim.keymap.set("n", "<leader>or", builtin.live_grep, {})
			vim.keymap.set("n", "<leader>cb", builtin.buffers, {})
			vim.keymap.set("n", "<leader>gwb", ":Telescope git_branches<CR>")
			vim.keymap.set("n", "<leader>pWs", function()
				local word = vim.fn.expand("<cWORD>")
				builtin.grep_string({ search = word })
			end)
			vim.keymap.set("n", "<leader>pws", function()
				local word = vim.fn.expand("<cword>")
				builtin.grep_string({ search = word })
			end)
			vim.keymap.set("n", "<leader>sn", function()
				builtin.find_files({ cwd = vim.fn.stdpath("config") })
			end)
			vim.keymap.set("n", "<leader>gwt", ":Telescope git_worktree git_worktrees<CR>")
			vim.keymap.set("n", "<leader>gct", ":Telescope git_worktree create_git_worktree<CR>")
			vim.keymap.set(
				"n",
				"<leader>gdt",
				':lua require("git-worktree").delete_worktree(vim.fn.input("Delete worktree: "))<CR>'
			)
		end,
	},
}
