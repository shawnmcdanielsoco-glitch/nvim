return {
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      default_file_explorer = true,
      delete_to_trash = true,
      skip_confirm_for_simple_edits = true,
      -- This matches the Telescope "Dropdown" or "Centered" look
      float = {
        padding = 2,
        max_width = 80, -- Fixed width like Telescope
        max_height = 20, -- Fixed height
        border = "rounded",
        win_options = {
          winblend = 0,
        },
      },
    },
    config = function(_, opts)
      require("oil").setup(opts)

      -- Keep your custom Oil key from your old config
      vim.keymap.set("n", "<leader>n", function()
        require("oil").toggle_float()
      end, { desc = "Oil Float (Telescope Style)" })
    end,
  },
}
