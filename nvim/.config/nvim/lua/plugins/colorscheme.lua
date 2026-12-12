-- Tokyo Night (night) com o fundo cinza-escuro do herdr-app (#17191d) no lugar
-- do tom azulado; sidebar, statusline e floats um nível abaixo (#131418).
-- kitty, btop e herdr usam o mesmo par.
return {
  {
    -- colchetes por nível, como o bracket pair colorization do VSCode; as
    -- cores vêm da integração rainbow_delimiters do tokyonight
    "HiPhish/rainbow-delimiters.nvim",
    event = "LazyFile",
  },
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "night",
      on_colors = function(c)
        c.bg = "#17191d"
        c.bg_dark = "#131418"
        c.bg_dark1 = "#131418"
        c.bg_float = "#131418"
        c.bg_sidebar = "#131418"
        c.bg_statusline = "#131418"
        c.bg_popup = "#131418"
      end,
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-night" } },
}
