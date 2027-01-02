
vim.opt.termguicolors = false
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 8

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.api.nvim_create_autocmd("InsertLeave", {
  group = vim.api.nvim_create_augroup("SwitchLayoutToEn", { clear = true }),
  callback = function()
    vim.fn.jobstart({ "umbriel", "msg", "keyboard-layout-set", "1" }, { detach = true })
  end,
})

