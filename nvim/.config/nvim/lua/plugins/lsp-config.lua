return {
  -- LSP Configuration
  -- Linters/formatters run from the project itself (bundle / node_modules) so
  -- each repo's own .rubocop.yml, .eslintrc, prettier and .stylelintrc apply.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Ruby Language Server: RuboCop diagnostics + formatting via the
        -- project's bundle (picks up rubocop-shopify, rubocop-rails, etc.)
        ruby_lsp = {
          mason = true,
          init_options = {
            formatter = "rubocop",
            linters = { "rubocop" },
          },
          settings = {
            rubyLsp = {
              enabledFeatures = {
                "codeActions",
                "diagnostics",
                "documentHighlights",
                "documentSymbols",
                "foldingRanges",
                "formatting",
                "hover",
                --"inlayHints",
                "selectionRanges",
                "semanticHighlighting",
                --"completion",
              },
            },
          },
        },
        -- Sorbet type checking (only attaches in projects with sorbet/config)
        sorbet = {
          mason = false,
          cmd = { "bundle", "exec", "srb", "tc", "--lsp", "--disable-watchman" },
        },
        -- ruby_lsp already runs the bundled RuboCop; a standalone (global)
        -- rubocop server would duplicate diagnostics with the wrong config.
        rubocop = { enabled = false },
        -- HTML Language Server (for .html.erb files)
        html = {
          mason = true,
          filetypes = { "html", "eruby" },
          settings = {
            html = {
              format = {
                templating = true,
                wrapLineLength = 120,
                wrapAttributes = "auto",
              },
            },
          },
        },
        -- CSS Language Server
        cssls = {
          mason = true,
          filetypes = { "css", "scss", "sass" },
        },
        -- Stylelint (project .stylelintrc, incl. styled-components in JS/TS)
        stylelint_lsp = {
          mason = true,
          -- Mason's stylelint-lsp ships `stylelint-lsp`, not lspconfig's default binary name
          cmd = { "stylelint-lsp", "--stdio" },
          filetypes = { "css", "scss", "javascript", "javascriptreact", "typescript", "typescriptreact" },
        },
        -- ESLint: uses the project's .eslintrc (no rule overrides here)
        eslint = {
          settings = {
            workingDirectories = { mode = "auto" },
          },
        },
      },
    },
  },
  -- Mason tool installer (rubocop intentionally omitted: use the bundled one)
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "ruby-lsp",
        "html-lsp",
        "css-lsp",
        "stylelint-lsp",
        "prettier",
        "htmlbeautifier",
      },
    },
  },
  -- Treesitter for syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "ruby",
        "html",
        "embedded_template", -- for ERB templates
        "css",
        "scss",
        "javascript",
        "json",
        "yaml",
        "bash",
        "lua",
        "vim",
        "markdown",
      },
    },
  },
  -- Rails-specific plugins
  {
    "tpope/vim-rails",
    ft = { "ruby", "eruby" },
    config = function()
      -- Rails-specific keymaps
      vim.keymap.set("n", "<leader>ra", ":A<CR>", { desc = "Rails Alternate" })
      vim.keymap.set("n", "<leader>rr", ":R<CR>", { desc = "Rails Related" })
      vim.keymap.set("n", "<leader>rm", ":Emodel<CR>", { desc = "Rails Model" })
      vim.keymap.set("n", "<leader>rc", ":Econtroller<CR>", { desc = "Rails Controller" })
      vim.keymap.set("n", "<leader>rv", ":Eview<CR>", { desc = "Rails View" })
    end,
  },
  {
    "tpope/vim-bundler",
    ft = { "ruby" },
  },
  -- Ruby syntax and indentation
  {
    "vim-ruby/vim-ruby",
    ft = { "ruby", "eruby" },
  },
  -- Formatting (JS/TS/CSS/JSON/HTML handled by the LazyVim prettier extra,
  -- which uses the project's prettier and package.json config)
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        ruby = {}, -- format via ruby_lsp (bundled RuboCop)
        eruby = { "htmlbeautifier" },
      },
    },
  },
}
