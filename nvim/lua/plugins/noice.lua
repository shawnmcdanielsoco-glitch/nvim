return {
  {
    "folke/noice.nvim",
    opts = {
      -- MOVED: lsp must be at the top level of opts, not inside views!
      lsp = {
        signature = {
          enabled = false,
        },
      },

      -- 1. Route standard notifications and warnings into the mini view
      routes = {
        {
          filter = { event = "notify" },
          view = "mini",
        },
        {
          filter = { event = "msg_show" },
          view = "mini",
        },
      },

      -- 2. Use the native, clean bottom command line
      cmdline = {
        view = "cmdline",
      },
      presets = {
        bottom_search = true,
        command_palette = false,
      },
      views = {
        -- The auto-completion dropdown menu for commands
        popupmenu = {
          relative = "editor",
          border = { style = "single", padding = { 0, 1 } },
          win_options = { winblend = 0 },
        },

        -- Command outputs (like :messages)
        popup = {
          border = { style = "single" },
          win_options = { winblend = 0 },
        },

        -- LSP progress / mini notifications (Now handles ALL warnings too)
        mini = {
          win_options = { winblend = 0 },
          border = { style = "single" },
          position = { row = -2, col = "100%" },
          align = "right",
        },

        hover = {
          border = {
            style = "single",
            padding = { 0, 2 },
          },
          -- MOVED: position must be outside of the border block!
          position = { row = 2, col = 0 },
        },
      },
    },
  },

  {
    "rcarriga/nvim-notify",
    opts = {
      top_down = false,
      stages = "static",
      render = "minimal",
    },
  },
}
