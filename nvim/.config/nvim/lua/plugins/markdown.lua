-- Overrides for lazyvim.plugins.extras.lang.markdown.
-- Use Biome for formatting and markdownlint-cli2 for diagnostics.
-- The extra also provides marksman, render-markdown and its <leader>um toggle.
return {
  -- drop iamcco/markdown-preview.nvim in favour of mdkite
  { "iamcco/markdown-preview.nvim", enabled = false },

  {
    "selimacerbas/mdkite.nvim",
    dependencies = { "selimacerbas/kitehost.nvim" },
    cmd = { "MdKite" },
    keys = {
      { "<leader>cp", ft = "markdown", "<cmd>MdKite<cr>", desc = "Markdown Preview" },
    },
    config = function()
      require("mdkite").setup({
        instance_mode = "takeover", -- "takeover" (one tab) or "multi" (tab per instance)
        port = 0, -- 0 = auto (8421 for takeover, OS-assigned for multi)
        open_browser = true,
        default_theme = "light", -- "dark" or "light"; initial preview theme
        custom_css = vim.fn.stdpath("config") .. "/mdkite.css", -- Paper palette, layered over bundled styles
        debounce_ms = 300,
      })
    end,
  },

  -- edit enhanced
  {
    "yousefhadder/markdown-plus.nvim",
    ft = "markdown",
    opts = {},
  },

  -- Keep lint diagnostics on the shared rules file. Biome does not read markdownlint rules.
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        markdown = { "markdownlint-cli2" },
        ["markdown.mdx"] = { "markdownlint-cli2" },
      },
      linters = {
        ["markdownlint-cli2"] = {
          prepend_args = { "--config", vim.fn.stdpath("config") .. "/markdownlint.jsonc" },
        },
      },
    },
  },

  -- Use Biome's native config resolution: project, ancestors, then the OS config home.
  -- Prefer the project's binary; use Mason only when no local binary exists.
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        markdown = { "biome" },
      },
    },
  },
}
