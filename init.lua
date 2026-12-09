vim.opt.wrap = false
vim.opt.number = true
vim.opt.smartcase = true
vim.opt.ignorecase = true
vim.opt.cursorline = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.signcolumn = "yes"
vim.opt.clipboard:append("unnamedplus")
vim.cmd.colorscheme("retrobox")
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })

vim.pack.add({
  "https://github.com/tpope/vim-fugitive",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/nvim-mini/mini.completion",
  "https://github.com/KanielDasper/codepointer.nvim",
})

vim.keymap.set("n", "-", ":Ex<CR>")
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")
vim.keymap.set("n", "<BS>", vim.lsp.buf.format)
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "gp", require("codepointer").set_codepointer_to_register)
vim.keymap.set('ca', 'grep', 'silent! grep')
vim.cmd("autocmd QuickFixCmdPost grep copen")

vim.lsp.enable({
  "jdtls",
  "jsonls",
  "ruff",
  "tsc",
  "tombi",
  "ty",
})

function _G.GitOrRgFind(arg, _)
  local files = vim.fn.systemlist({ "git", "ls-files", "--cached", "--others", "--exclude-standard" })
  if vim.v.shell_error ~= 0 then
    files = vim.fn.systemlist({ "rg", "--files", "--hidden", "--glob", "!.git" })
  end
  return arg == "" and files or vim.fn.matchfuzzy(files, arg)
end
vim.o.findfunc = "v:lua.GitOrRgFind"

require("mini.completion").setup()
