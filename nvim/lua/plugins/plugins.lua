return {
    {
	"folke/tokyonight.nvim",
	config = function()
	    vim.cmd.colorscheme "tokyonight-moon"
	    vim.api.nvim_set_hl(0, "Normal", {bg = "none"})
	end
    },
    {
	"nvim-telescope/telescope.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function ()
	    local builtin = require("telescope.builtin")
	    vim.keymap.set("n", "<leader>f", builtin.find_files)
	end
    },
}
