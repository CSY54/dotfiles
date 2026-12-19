-- You can also add or configure plugins by creating files in this `plugins/` folder
-- PLEASE REMOVE THE EXAMPLES YOU HAVE NO INTEREST IN BEFORE ENABLING THIS FILE
-- Here are some examples:

---@type LazySpec
return {
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = table.concat({
            "███    ███ ███████  ██████  ██     ██",
            "████  ████ ██      ██    ██ ██     ██",
            "██ ████ ██ █████   ██    ██ ██  █  ██",
            "██  ██  ██ ██      ██    ██ ██ ███ ██",
            "██      ██ ███████  ██████   ███ ███ ",
          }, "\n"),
        },
      },
    },
  },

  {
    "sQVe/sort.nvim",
    opts = function() require("sort").setup() end,
  },

  {
    "folke/noice.nvim",
    opts = {
      presets = {
        bottom_search = true, -- use a classic bottom cmdline for search
        command_palette = true, -- position the cmdline and popupmenu together
        long_message_to_split = true, -- long messages will be sent to a split
        inc_rename = false, -- enables an input dialog for inc-rename.nvim
        lsp_doc_border = true, -- add a border to hover docs and signature help
      },
      routes = {
        {
          filter = {
            event = "msg_show",
            kind = "",
            find = "written",
          },
          opts = { skip = true },
        },
        {
          filter = {
            event = "notify",
            find = "No information available",
          },
          opts = { skip = true },
        },
        {
          filter = {
            event = "notify",
            find = "Request textDocument/inlayHint failed",
          },
          opts = { skip = true },
        },
      },
      messages = { view = "mini", view_warn = "mini" },
    },
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = function(_, opts)
      require("astrocore").extend_tbl(opts, {
        close_if_last_window = false,
        window = {
          mappings = {
            ["S"] = "split_with_window_picker",
            ["s"] = "vsplit_with_window_picker",
          },
        },
      })
    end,
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      html = {
        comment = {
          conceal = false,
        },
      },
    },
  },
}
