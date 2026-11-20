-- Change active to one of: github-theme, catppuccin, tokyonight,
-- no-clown-fiesta, material, mellifluous. Restart Neovim after changing it.
local active = "github-theme"

-- Choose each theme's variant here. Lualine follows the active colorscheme.
local variants = {
  -- github_light, github_light_default, github_light_high_contrast,
  -- github_light_colorblind, github_light_tritanopia,
  -- github_dark, github_dark_default, github_dark_dimmed
  github = "github_light",
  -- latte (light), frappe, macchiato, mocha
  catppuccin = "mocha",
  -- day (light), night, storm, moon
  tokyonight = "night",
  -- light, dark, dim
  no_clown_fiesta = "dark",
  -- lighter (light), darker, palenight, oceanic, deep ocean
  material = "darker",
  -- mellifluous, alduin, mountain, tender, kanagawa_dragon
  mellifluous = "mellifluous",
  -- light is supported by the mellifluous colorset; others use dark.
  mellifluous_background = "dark",
}

-- Only the active theme is loaded at startup; the rest stay lazy so they can't
-- fight over `:colorscheme`. `setup`/`load` must stay inside `is(...)` because
-- some plugins (e.g. no-clown-fiesta) apply the colorscheme from that call.
local function is(name)
  return active == name
end

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = not is("catppuccin"),
    priority = 1000,
    config = function()
      require("catppuccin").setup({})
      vim.cmd.colorscheme("catppuccin-" .. variants.catppuccin)
    end,
  },
  {
    "folke/tokyonight.nvim",
    lazy = not is("tokyonight"),
    priority = 1000,
    config = function()
      require("tokyonight").setup({})
      vim.cmd.colorscheme("tokyonight-" .. variants.tokyonight)
    end,
  },
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = not is("github-theme"),
    priority = 1000,
    config = function()
      require("github-theme").setup({})
      vim.cmd.colorscheme(variants.github)
    end,
  },
  {
    "aktersnurra/no-clown-fiesta.nvim",
    name = "no-clown-fiesta",
    lazy = not is("no-clown-fiesta"),
    priority = 1000,
    config = function()
      require("no-clown-fiesta").load({ theme = variants.no_clown_fiesta })
    end,
  },
  {
    "marko-cerovac/material.nvim",
    name = "material",
    lazy = not is("material"),
    priority = 1000,
    config = function()
      require("material").setup({})
      vim.g.material_style = variants.material
      vim.cmd.colorscheme("material")
    end,
  },
  {
    "ramojus/mellifluous.nvim",
    name = "mellifluous",
    lazy = not is("mellifluous"),
    priority = 1000,
    config = function()
      vim.opt.background = variants.mellifluous_background
      require("mellifluous").setup({ colorset = variants.mellifluous })
      vim.cmd.colorscheme("mellifluous")
    end,
  },
}
