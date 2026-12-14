-- ~/.config/nvim/lua/plugins/snacks.lua
local is_wsl = vim.fn.has("wsl") == 1
local has_win32yank = vim.fn.executable("win32yank.exe") == 1

return {
  {
    "folke/snacks.nvim",
    opts = {
      -- scroll = {
      --   animate = {
      --     duration = {
      --       step = 5,
      --       total = 80,
      --     },
      --     easing = "linear",
      --   },
      --
      --   animate_repeat = {
      --     delay = 100,
      --     duration = {
      --       step = 3,
      --       total = 25,
      --     },
      --     easing = "linear",
      --   },
      -- },
      terminal = {
        win = {
          style = "float", -- ⭐ 浮动窗口
          border = "rounded",
          width = 0.9, -- 90% 屏幕
          height = 0.9, -- 85% 屏幕
        },
      },
      lazygit = {
        config = is_wsl and has_win32yank and {
          os = {
            copyToClipboardCmd = [[printf "%s" {{text}} | win32yank.exe -i --crlf]],
            readFromClipboardCmd = "win32yank.exe -o --lf",
          },
        } or {},
      },
    },
  },
}
