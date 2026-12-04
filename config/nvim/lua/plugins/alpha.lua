local alpha = require('alpha')
local dashboard = require("alpha.themes.dashboard")
dashboard.section.header.val = {

    " _   _                           ",
    "/(. .)\\\\  )                       ",
    "  (*)____/|         ^..^      /  ",
    "  /       |         /_/\\_____/   ",
    " /   |--\\\\ |           /\\   /\\   ",
    "(_)(_)  (_)           /  \\ /  \\  ",
}

dashboard.section.buttons.val = {
	dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
	dashboard.button("f", "󰍉  Find file", ":lua require('fzf-lua').files() <CR>"),
	dashboard.button("t", "  Browse home", ":Ex ~/<CR>"),
	dashboard.button("u", "  Browse Uni", ":Ex ~/Uni/EIE200/<CR>"),
	dashboard.button("s", "󰯂  Browse scripts", ":Ex ~/.local/bin/<CR>"),
	dashboard.button("c", "  Config", ":lua require('fzf-lua').files({ cwd = '~/.config/nvim/' }) <CR>"),
	dashboard.button("C", "  Dotfiles", ":lua require('fzf-lua').files({ cwd = '~/.config/' }) <CR>"),
	dashboard.button("p", "  Plugins", ":PlugInstall<CR>"),
	dashboard.button("q", "󰅙  Quit", ":q!<CR>"),
}

dashboard.section.footer.val = function()
  return "  "
end

dashboard.section.buttons.opts.hl = "Keyword"
dashboard.opts.opts.noautocmd = true
alpha.setup(dashboard.opts)
