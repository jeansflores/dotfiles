-- Tokyo Night (night) com fundo preto puro: todos os fundos que o tema pinta
-- em tom azulado viram #000000. kitty, btop e herdr usam o mesmo fundo.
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
        c.bg = "#000000"
        c.bg_dark = "#000000"
        c.bg_dark1 = "#000000"
        c.bg_float = "#000000"
        c.bg_sidebar = "#000000"
        c.bg_statusline = "#000000"
        c.bg_popup = "#000000"
      end,
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-night" } },
}
