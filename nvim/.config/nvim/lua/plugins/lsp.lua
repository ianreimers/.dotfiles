vim.lsp.config('*', {
  capabilities = {
    textDocument = {
      semanticTokens = {
        multilineTokenSupport = true,
      }
    }
  },
  root_markers = { '.git' },
})


-- C

vim.lsp.config('clangd', {
  cmd = { 'clangd' },
  root_markers = { '.clangd', 'compile_commands.json' },
  filetypes = { 'c', 'cpp' },
})
vim.lsp.enable('clangd')


-- Bash

vim.lsp.config('bash-language-server', {
  cmd = { 'bash-language-server', 'start' },
  filetypes = { 'sh' },
})
vim.lsp.enable('bash-language-server')


-- C# (CSharp)

vim.lsp.config('roslyn-language-server', {
  cmd = { 'roslyn-language-server', '--stdio', '--autoLoadProjects' },
  filetypes = { 'cs' },
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, function(name)
      return name:match('%.sln[x]?$') ~= nil
    end)

    root = root or vim.fs.root(bufnr, function(name)
      return name:match('%.csproj$') ~= nil
    end)

    if root then
      on_dir(root)
    end
  end
})
vim.lsp.enable('roslyn-language-server')


-- ty (Python)

vim.lsp.config('ty', {
  cmd = { 'ty', 'server' },
  filetypes = { 'python' },
  root_markers = { 'ty.toml', 'pyproject.toml', 'setup.py', 'setup.cfg', 'requirements.txt', '.git' },
})

vim.lsp.enable('ty')
