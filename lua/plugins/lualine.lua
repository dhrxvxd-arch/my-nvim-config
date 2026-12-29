return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "echasnovski/mini.icons" },
  config = function()
    require("lualine").setup({
      options = {
        icons_enabled = false,
        theme = "auto",
        component_separators = "",
        section_separators = "",
      },

      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch" },
        lualine_c = { "filename" },
        lualine_x = {
          function()
            local encoding = vim.o.fileencoding
            if encoding == "" then
              return vim.bo.fileformat .. " :: " .. vim.bo.filetype
            else
              return encoding .. " :: " .. vim.bo.fileformat .. " :: " .. vim.bo.filetype
            end
          end,
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    })

    local function make_transparent()
      local normal = vim.api.nvim_get_hl(0, {
        name = "Normal",
        link = false,
      })

      for _, group in ipairs(vim.fn.getcompletion("lualine_", "highlight")) do
        local hl = vim.api.nvim_get_hl(0, {
          name = group,
          link = false,
        })

        vim.api.nvim_set_hl(0, group, {
          fg = normal.fg,
          bg = "none",
          sp = hl.sp,
          bold = hl.bold,
          italic = hl.italic,
          underline = hl.underline,
          undercurl = hl.undercurl,
          strikethrough = hl.strikethrough,
          reverse = hl.reverse,
          standout = hl.standout,
          nocombine = hl.nocombine,
        })
      end
    end

    make_transparent()

    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = function()
        vim.schedule(make_transparent)
      end,
    })
  end,
}
