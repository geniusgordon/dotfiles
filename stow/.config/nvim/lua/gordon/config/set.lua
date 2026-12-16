vim.opt.mouse = ""
vim.opt.guicursor = "n-v-c-sm:block,i-ci-ve:ver25-Cursor,r-cr-o:hor20"
vim.opt.cursorline = true

vim.opt.laststatus = 3
vim.opt.showmode = false

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.errorbells = false

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.o.timeout = true
vim.o.timeoutlen = 300

vim.opt.smartindent = true

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

-- Herdr panes can lack SSH_TTY; use OSC 52 for the attached client's clipboard.
-- A paste reads the local register, because most terminals block an OSC 52 read.
if vim.env.SSH_TTY or vim.env.HERDR_ENV == "1" then
  local osc52 = require("vim.ui.clipboard.osc52")
  local function paste()
    return vim.split(vim.fn.getreg(""), "\n")
  end

  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = paste, ["*"] = paste },
  }
end

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevelstart = 99
-- vim.opt.foldtext = require("gordon.lib.fold")
-- vim.opt.foldtext =
--   [[substitute(getline(v:foldstart),'\\t',repeat('\\ ',&tabstop),'g').'...'.trim(getline(v:foldend)) . ' (' . (v:foldend - v:foldstart + 1) . ' lines)']]

-- Give more space for displaying messages.
vim.opt.cmdheight = 1

-- Having longer updatetime (default is 4000 ms = 4 s) leads to noticeable
-- delays and poor user experience.
vim.opt.updatetime = 50

-- Don't pass messages to |ins-completion-menu|.
vim.opt.shortmess:append("c")

vim.opt.textwidth = 80
vim.opt.colorcolumn = "80"

vim.opt.splitbelow = true

vim.opt.fillchars = {
  diff = " ",
  fold = " ",
  eob = " ",
}

vim.opt.listchars = {
  -- eol = "↲",
  tab = "▸ ",
  trail = "•",
  extends = "❯",
  precedes = "❮",
  nbsp = "␣",
}
vim.opt.list = true
