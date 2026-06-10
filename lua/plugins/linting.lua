return {
  "mfussenegger/nvim-lint",
  opts = function(_, opts)
    opts.linters = opts.linters or {}

    -- Dynamically grab the path to your Neovim config directory
    local nvim_config = vim.fn.stdpath("config")

    -- Target the cli2 version LazyVim actually uses
    opts.linters["markdownlint-cli2"] = {
      args = {
        "--config",
        nvim_config .. "/.markdownlint.json",
      },
    }
  end,
}
