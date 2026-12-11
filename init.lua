
-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- General settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Appearance
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true

-- Splits
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Automatically reload files changed outside Neovim
vim.opt.autoread = true

vim.api.nvim_create_autocmd({
    "FocusGained",
    "BufEnter",
    "TermClose",
}, {
    pattern = "*",
    command = "checktime",
})

-- Periodically check for external file changes (every 1 second)
local checktime_timer = vim.uv.new_timer()

checktime_timer:start(1000, 1000, vim.schedule_wrap(function()
    vim.cmd("checktime")
end))

-- Lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins")

-- Auto Save (1 second after last change)
local autosave_timer = nil

vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
    callback = function()
        if autosave_timer then
            autosave_timer:stop()
        end

        autosave_timer = vim.defer_fn(function()
            if vim.bo.modified
                and vim.bo.buftype == ""
                and vim.bo.modifiable
                and vim.fn.expand("%") ~= "" then
                vim.cmd("silent! write")
            end
        end, 1000)
    end,
})

