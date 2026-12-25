function change_colorscheme()
  color_path = '/usr/share/nvim/runtime/colors'
  i = 1
  color_list = {}
  list_size = 0

  for filename, _ in vim.fs.dir(color_path) do
    valid_name = vim.endswith(filename, 'vim') or vim.endswith(filename, 'lua')
    if valid_name then
      split_filename = vim.split(filename, '.', { plain=true })
      filename_no_ext = split_filename[1]
      table.insert(color_list, filename_no_ext)
      list_size = list_size + 1
    end
  end

  vim.cmd('colorscheme ' .. color_list[i])
  --print("i: ", i, ", list_size: " .. list_size)

  return function(num)
    dir = "right"
    if num == -1 then
      dir = "left"
    end

    i = i + num
    i = i % (list_size + 1)

    if num == -1 and i == 0 then
      i = list_size
    elseif num == 1 and i == 0 then
      i = 1
    end

    vim.o.background = 'dark'
    vim.cmd('colorscheme ' .. color_list[i])
    vim.print("i: " .. i .. ", list_size: " .. list_size .. ", colorscheme: " .. color_list[i] .. ", dir: " .. dir)
    --print('Changed to colorscheme ' .. color_list[i])

  end
end

-- change_colorscheme_iterator = change_colorscheme()
--vim.keymap.set('n', '<C-Left>', function() change_colorscheme_iterator(-1) end)
--vim.keymap.set('n', '<C-Right>', function() change_colorscheme_iterator(1) end)

--vim.cmd('colorscheme retrobox')
--require('everforest').setup({})
--vim.cmd([[colorscheme everforest]])
