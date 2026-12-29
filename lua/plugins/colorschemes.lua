
local colors = {
    "custom",
    "dosbox-black",
    "dosbox",
    "rose-pine",
    "gruvbox",
    "black-metal",
    "tokyonight",
};

local current_color = colors[7];

return {
  {
    "metalelf0/black-metal-theme-neovim",
    enabled = current_color == colors[6],
    lazy = false,
    priority = 1000,
    config = function()
      require("black-metal").setup({
        theme = "gorgoroth",
        variant = "dark",
        trve = true,
      })

      require("black-metal").load()
      vim.cmd.colorscheme("gorgoroth")
    end,
  },
  {
    "ellisonleao/gruvbox.nvim",
    name = "gruvbox",
    enabled = current_color == colors[5],
    config = function()
      require("gruvbox").setup({
        transparent_mode = false,
        terminal_colors = true,
        undercurl = true,
        underline = true,
        bold = true,
        italic = {
          strings = true,
          emphasis = true,
          comments = true,
          operators = false,
          folds = true,
        },
        strikethrough = true,
        invert_selection = false,
        invert_signs = false,
        invert_tabline = false,
        inverse = true,
        contrast = "",
        palette_overrides = {},
        overrides = {},
        dim_inactive = false,
      })

      vim.cmd.colorscheme("gruvbox")

      for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
        hl.bg = 0x000000
        vim.api.nvim_set_hl(0, name, hl)
      end
    end,
  },
  {
    "rose-pine/neovim",
    enabled = current_color == colors[4],
    name = "rose-pine",
    config = function()
      require('rose-pine').setup({
        disable_background = not vim.g.neovide,
        styles = {
          italic = false,
        },
      })

      vim.cmd.colorscheme("rose-pine-moon")

      local bg = vim.g.neovide and "#1d2021" or "none"

      local groups = {
        "Normal",
        "NormalNC",
        "NormalFloat",
        "FloatBorder",
        "FloatTitle",
        "SignColumn",
        "EndOfBuffer",
        "LineNr",
        "FoldColumn",
        "StatusLine",
        "StatusLineNC",
        "WinBar",
        "WinBarNC",
        "TabLine",
        "TabLineFill",
        "TabLineSel",
        "WinSeparator",
        "MsgArea",
        "Pmenu",
        "PmenuSbar",
        "PmenuThumb",
        "NeoTreeNormal",
        "NeoTreeNormalNC",
        "TelescopeNormal",
        "TelescopeBorder",
        "NoiceCmdline",
        "NoiceCmdlinePopup",
        "NotifyBackground",
      }

      for _, group in ipairs(groups) do
        vim.api.nvim_set_hl(0, group, { bg = bg })
      end

      vim.opt.cursorline = true

      vim.api.nvim_set_hl(0, "CursorLine", {
        bg = vim.g.neovide and "#26233a" or "#363347",
      })

      vim.api.nvim_set_hl(0, "CursorLineNr", {
        link = "LineNr",
      })

      if vim.g.neovide then
        vim.g.neovide_opacity = 1.0
        vim.g.neovide_normal_opacity = 1.0
      end
    end
  },
  {
    "folke/tokyonight.nvim",
    enabled = current_color == colors[7],
    lazy = false,
    priority = 1000,
    opts = {
      style = "night",
      transparent = true,
    },
    config = function(_, opts)
      require("tokyonight").setup(opts);
      vim.cmd.colorscheme("tokyonight-night");
      vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
      vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
      vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
      vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
      vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })

      local transparent_groups = {
        "NeoTreeNormal",
        "NeoTreeNormalNC",
        "NeoTreeEndOfBuffer",
        "NeoTreeWinSeparator",
        "NeoTreeVertSplit",
        "NeoTreeFloatBorder",
        "NeoTreeFloatTitle",
        "NeoTreeTitleBar",
      }

      for _, group in ipairs(transparent_groups) do
        vim.api.nvim_set_hl(0, group, { bg = "none" })
      end
    end
  }
}

