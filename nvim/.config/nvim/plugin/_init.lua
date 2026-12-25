vim.pack.add({
  "https://github.com/neanias/everforest-nvim",
  { 
    src = 'https://github.com/mfussenegger/nvim-dap', 
    version = 'master' 
  },
  {
    src = 'https://github.com/nvim-neotest/nvim-nio'
  },
  {
    src = 'https://github.com/rcarriga/nvim-dap-ui',
    version = 'master'
  },
  {
    src = 'https://github.com/Jorenar/nvim-dap-disasm'
  },
})


--vim.o.background="dark"

require('everforest').setup({
  background = "hard",
})
vim.cmd([[colorscheme everforest]])
