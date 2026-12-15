vim.opt.wrap = false
vim.opt.number = true
vim.opt.undofile = true
vim.opt.cursorline = true
vim.opt.smartcase = true
vim.opt.ignorecase = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.signcolumn = "yes"
vim.opt.clipboard = "unnamedplus"
vim.cmd.colorscheme("retrobox")

vim.pack.add({
  "https://github.com/KanielDasper/codepointer.nvim",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/tpope/vim-fugitive",
})

require("codepointer").setup({ keymap = "gp" })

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

vim.opt.completeopt = { "menuone", "fuzzy", "noselect", "popup" }
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client:supports_method('textDocument/completion') then
      local chars = {};
      for i = 32, 126 do
        table.insert(chars, string.char(i))
      end
      client.server_capabilities.completionProvider.triggerCharacters = chars
      vim.lsp.completion.enable(true, client.id, ev.buf, {
        autotrigger = true, 
        convert = function(item) 
          return { menu = '' } 
        end
      })
    end
  end
})
