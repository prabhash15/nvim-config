return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  -- mason v2 removed the `ensure_installed` option; this restores auto-installing
  -- non-LSP tools (formatters) at startup. Note: setup() alone does not trigger
  -- the install — run_on_start() must be called explicitly.
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    config = function()
      require("mason-tool-installer").setup({
        ensure_installed = {
          "ruff",           -- Python formatting/linting
          "clang-format",   -- C/C++
          "stylua",         -- Lua
          "prettier",       -- TS/JS/HTML/CSS/Markdown
          "shfmt",          -- Bash
        },
      })
      require("mason-tool-installer").run_on_start()
    end,
  },
}
