return {
  'NeogitOrg/neogit',
  dependencies = {
    'nvim-lua/plenary.nvim', -- required
    -- 'sindrets/diffview.nvim', -- optional - Diff integration
    'esmuellert/codediff.nvim',
    -- Only one of these is needed.
    -- "nvim-telescope/telescope.nvim", -- optional
    -- "ibhagwan/fzf-lua", -- optional
    -- "echasnovski/mini.pick", -- optional
    'm00qek/baleia.nvim',
  },
  --- Configure Neogit with support for CodeDiff's current session format.
  config = function(_, opts)
    require('neogit').setup(opts)

    local view = require 'codediff.ui.view'
    local path = require 'codediff.core.path'
    local create = view.create

    --- Open legacy Neogit sessions and native CodeDiff sessions.
    ---@param session_config table
    ---@param ... any
    ---@return table?
    view.create = function(session_config, ...)
      -- https://github.com/NeogitOrg/neogit/issues/2008
      -- Neogit still supplies string paths and a separate explorer_data field.
      if session_config.original_path ~= nil then
        session_config = vim.tbl_extend('force', {}, session_config)
        session_config.original = session_config.original
          or path.make_ref(session_config.original_path, session_config.git_root)
        session_config.modified = session_config.modified
          or path.make_ref(session_config.modified_path, session_config.git_root)
        if session_config.mode == 'explorer' and not session_config.panel then
          session_config.panel = { name = 'explorer', data = session_config.explorer_data }
        end
      end
      return create(session_config, ...)
    end
  end,
  opts = {
    commit_editor = {
      staged_diff_split_kind = 'vsplit',
    },
    integrations = {
      telescope = true,
      codediff = true,
    },
    diff_viewer = 'codediff',
    -- log_pager = { 'delta', '--width', '117' },
  },
  keys = {
    {
      '<leader>gn',
      '<cmd>wa | Neogit<CR>',
      desc = 'Neogit',
    },
  },
}
