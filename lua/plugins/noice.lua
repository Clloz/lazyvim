return {
  {
    "folke/noice.nvim",
    opts = function(_, opts)
      local filter = {
        any = {
          { event = "notify" },
          { error = true },
          { warning = true },
          {
            event = "msg_show",
            kind = { "", "echo", "echomsg", "lua_print" },
          },
          { event = "lsp", kind = "message" },
        },
      }

      opts.commands = opts.commands or {}

      opts.commands.history = {
        view = "split",
        opts = {
          enter = true,
          format = "details",
        },
        filter = filter,
      }

      opts.commands.last = {
        view = "popup",
        opts = {
          enter = true,
          format = "details",
        },
        filter = filter,
        filter_opts = {
          count = 1,
        },
      }
    end,
  },
}
