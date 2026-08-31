vim.g.rustaceanvim = {
  server = {
    on_attach = function(_, bufnr)
      vim.keymap.set('n', '<C-e>', function()
        vim.cmd.RustLsp 'renderDiagnostic'
      end, { desc = 'Render diagnostic', buffer = bufnr })
      vim.keymap.set('n', ']r', '<cmd>RustLsp relatedDiagnostics<cr>')
      vim.keymap.set('n', '<leader>dd', '<cmd>RustLsp! debug<cr>', { desc = 'Debug last debug' })
      vim.keymap.set('n', '<leader>du', '<cmd>RustLsp debug<cr>', { desc = 'Debug under cursor' })
    end,
    default_settings = {
      -- rust-analyzer language server configuration
      ['rust-analyzer'] = {
        rustc = {
          source = 'discover',
        },
        inlayHints = {
          typeHints = {
            enable = false,
          },
          chainingHints = {
            enable = false,
          },
        },
        references = {
          excludeImports = true,
        },
        -- cargo = {
        --   allFeatures = true,
        --   loadOutDirsFromCheck = true,
        --   buildScripts = {
        --     enable = true,
        --   },
        -- },
        -- -- Add clippy lints for Rust.
        -- checkOnSave = true,
        -- procMacro = {
        --   enable = true,
        --   ignored = {
        --     ["async-trait"] = { "async_trait" },
        --     ["napi-derive"] = { "napi" },
        --     ["async-recursion"] = { "async_recursion" },
        --   },
        -- },
        check = {
          features = {},
          command = 'clippy',
        },
        diagnostics = {
          disabled = {
            'inactive-code',
          },
        },
        workspace = {
          symbol = {
            search = {
              excludeImports = true,
            },
          },
        },
        document = {
          symbol = {
            search = {
              excludeLocals = true,
            },
          },
        },
      },
    },
  },
}
return {
  {
    'mrcjkb/rustaceanvim',
    version = '^6', -- Recommended
    lazy = false, -- This plugin is already lazy
  },

  {
    'saecki/crates.nvim',
    event = { 'BufRead Cargo.toml' },

    opts = {
      enable_update_available_warning = false,
      -- loading_indicator = false,
      completion = {
        crates = {
          enabled = true,
        },
      },
      -- lsp = {
      --   enabled = true,
      --   actions = true,
      --   completion = true,
      --   hover = true,
      -- },
    },
  },
}
