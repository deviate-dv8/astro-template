-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 }, -- set global limits for large files for disabling features like treesitter
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = true, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = true,
      underline = true,
    },
    -- passed to `vim.filetype.add`
    filetypes = {
      -- see `:h vim.filetype.add` for usage
      extension = {
        foo = "fooscript",
      },
      filename = {
        [".foorc"] = "fooscript",
      },
      pattern = {
        [".*/etc/foo/.*"] = "fooscript",
      },
    },
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        relativenumber = true, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        spell = false, -- sets vim.opt.spell
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        wrap = false, -- sets vim.opt.wrap
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        -- second key is the lefthand side of the map

        -- tmux-aware split/pane navigation (overrides AstroNvim's <C-w> bindings)
        ["<C-H>"] = { "<Cmd>TmuxNavigateLeft<CR>", desc = "Move to left split/pane" },
        ["<C-J>"] = { "<Cmd>TmuxNavigateDown<CR>", desc = "Move to below split/pane" },
        ["<C-K>"] = { "<Cmd>TmuxNavigateUp<CR>", desc = "Move to above split/pane" },
        ["<C-L>"] = { "<Cmd>TmuxNavigateRight<CR>", desc = "Move to right split/pane" },
        ["<C-\\>"] = { "<Cmd>TmuxNavigatePrevious<CR>", desc = "Move to previous split/pane" },

        -- navigate nvim tabpages
        ["<C-A-.>"] = { function() vim.cmd.tabnext() end, desc = "Next tab" },
        ["<C-A-,>"] = { function() vim.cmd.tabprevious() end, desc = "Previous tab" },

        -- tabpage management (<Leader>T)
        ["<Leader>T"] = { desc = "Tabs" },
        ["<Leader>Tn"] = { "<Cmd>tabnew<CR>", desc = "New tab" },
        ["<Leader>Tc"] = { "<Cmd>tabclose<CR>", desc = "Close tab" },
        ["<Leader>To"] = { "<Cmd>tabonly<CR>", desc = "Close other tabs" },
        ["<Leader>Tp"] = { function() vim.cmd.tabprevious() end, desc = "Previous tab" },
        ["<Leader>T]"] = { function() vim.cmd.tabnext() end, desc = "Next tab" },
        ["<Leader>Tf"] = { "<Cmd>tabfirst<CR>", desc = "First tab" },
        ["<Leader>Tl"] = { "<Cmd>tablast<CR>", desc = "Last tab" },
        ["<Leader>T>"] = { "<Cmd>tabmove +1<CR>", desc = "Move tab right" },
        ["<Leader>T<"] = { "<Cmd>tabmove -1<CR>", desc = "Move tab left" },

        -- navigate buffers
        ["]b"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["[b"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
        ["<Tab>"] = {
          function() require("astrocore.buffer").nav(vim.v.count1) end,
          desc = "Next buffer",
        },

        ["<S-Tab>"] = {
          function() require("astrocore.buffer").nav(-vim.v.count1) end,
          desc = "Previous buffer",
        },
        -- mappings seen under group name "Buffer"
        ["<Leader>bd"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Close buffer from tabline",
        },

        -- tables with just a `desc` key will be registered with which-key if it's installed
        -- this is useful for naming menus
        -- ["<Leader>b"] = { desc = "Buffers" },

        -- setting a mapping to false will disable it
        -- ["<C-S>"] = false,
      },
      i = {
        ["<C-H>"] = { "<Cmd>TmuxNavigateLeft<CR>", desc = "Move to left split/pane" },
        ["<C-J>"] = { "<Cmd>TmuxNavigateDown<CR>", desc = "Move to below split/pane" },
        ["<C-K>"] = { "<Cmd>TmuxNavigateUp<CR>", desc = "Move to above split/pane" },
        ["<C-L>"] = { "<Cmd>TmuxNavigateRight<CR>", desc = "Move to right split/pane" },
        ["<C-A-.>"] = { function() vim.cmd.tabnext() end, desc = "Next tab" },
        ["<C-A-,>"] = { function() vim.cmd.tabprevious() end, desc = "Previous tab" },
      },
      t = {
        ["<C-H>"] = { "<Cmd>TmuxNavigateLeft<CR>", desc = "Move to left split/pane" },
        ["<C-J>"] = { "<Cmd>TmuxNavigateDown<CR>", desc = "Move to below split/pane" },
        ["<C-K>"] = { "<Cmd>TmuxNavigateUp<CR>", desc = "Move to above split/pane" },
        ["<C-L>"] = { "<Cmd>TmuxNavigateRight<CR>", desc = "Move to right split/pane" },
        ["<C-x>"] = {
          "<C-\\><C-n>",
          desc = "Exit terminal mode",
        },
      },
    },
  },
}
