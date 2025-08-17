require('lualine').setup {
  options = {
    icons_enabled = true,
    theme = 'auto'
  },
  sections = {
    lualine_a = {'mode'},
    lualine_b = {'branch', 'diff', 'diagnostics' },
    lualine_c = {
    {'filename'},
    {'filesize'},
    },
    lualine_x = {
      {'encoding'},
      {'filetype'},
      {'fileformat',
        symbols = {
          unix = '', -- e712
          dos = '',  -- e70f
          mac = '',  -- e711
        }
      },
    },
    lualine_y = {'progress' },
    lualine_z = {'location'},
  },
  inactive_sections = {
    lualine_a = { 'filename' },
    lualine_b = {},
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = { 'location' },
  },
  tabline = {},
  extensions = {},
}
