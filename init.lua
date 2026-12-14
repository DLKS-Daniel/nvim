vim.opt.wrap = false
vim.opt.number = true
vim.opt.undofile = true
vim.opt.cursorline = true
vim.opt.autocomplete = true
vim.opt.smartcase = true
vim.opt.ignorecase = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.pumheight = 10
vim.opt.pummaxwidth = 40
vim.opt.signcolumn = "yes"
vim.opt.complete:append("o")
vim.opt.clipboard:append("unnamedplus")
vim.opt.completeopt:append("fuzzy,noselect")
vim.cmd.colorscheme("retrobox")

vim.pack.add({
  "https://github.com/KanielDasper/codepointer.nvim",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/tpope/vim-fugitive",
})

vim.keymap.set('ca', 'grep', 'silent! grep!')
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "grf", vim.lsp.buf.format)
vim.keymap.set('n', '-', '<Plug>(nvim-dir-up)')

vim.cmd.autocmd("QuickFixCmdPost grep copen")
vim.cmd.autocmd("FileType directory setlocal bufhidden=delete")

vim.lsp.enable({
  "jdtls",
  "jsonls",
  "ruff",
  "tombi",
  "tsc",
  "ty",
})

vim.opt.grepprg = "rg --vimgrep --smart-case"
vim.opt.findfunc = function(arg)
  local files = vim.fn.systemlist({ "git", "ls-files", "--cached", "--others", "--exclude-standard" })
  if vim.v.shell_error ~= 0 then
    files = vim.fn.systemlist({ "rg", "--files", "--hidden", "--glob", "!.git" })
  end
  return (arg == "" and files) or vim.fn.matchfuzzy(files, arg)
end

require("codepointer").setup({ keymap = "gp" })
