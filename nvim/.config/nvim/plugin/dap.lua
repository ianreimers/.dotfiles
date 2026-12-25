-- Explore installed plugins:
-- 	vim.pack.update(nil, { offline = true })
--
--
-- See :help dap.set_log_level() for information regarding logging.
-- Note: Apparently there is a `-g` flag to set to include debug info
-- 		which fixed the debugger not attaching issue





local dap = require("dap")
local dapui = require("dapui")

--dapui.setup({
--    layouts = {
--      {
--        elements = { { id = "disassembly" } },
--        position = "bottom",
--        size = 0.15,
--      },
--    }
--})

dapui.setup()


dap.set_log_level("DEBUG")

dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
  dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
  dapui.close()
end

dap.adapters.gdb = {
  type = "executable",
  command = "gdb",
  --args = { "--interpreter=dap", "--eval-command", "set print pretty on" }
  args = { "--interpreter=dap" }
}
dap.configurations.c = {
  {
    name = "Launch",
    type = "gdb",
    request = "launch",
    program = function()
      local path = vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
      local basename = vim.fn.fnamemodify(path, ':t')
      return path
    end,
    --program = '${file}',
    args = {}, -- provide arguments if needed
    --cwd = "${workspaceFolder}",
    cwd = os.getenv('HOME') .. "/Projects/scratch/c/test",
    stopAtBeginningOfMainSubprogram = false,
  },
  {
    name = "Select and attach to process",
    type = "gdb",
    request = "attach",
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
    end,
    pid = function()
      local name = vim.fn.input('Executable name (filter): ')
      return require("dap.utils").pick_process({ filter = name })
    end,
    --cwd = '${workspaceFolder}'
    cwd = os.getenv('HOME') .. "/Projects/scratch/c/test",
  },
  {
    name = 'Attach to gdbserver :1234',
    type = 'gdb',
    request = 'attach',
    target = 'localhost:1234',
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
    end,
    --cwd = '${workspaceFolder}'
    cwd = os.getenv('HOME') .. "/Projects/scratch/c/test",
  }
}





--local dap = require('dap')
--dap.adapters.lldb = {
--  type = 'executable',
--  command = '/bin/lldb-dap', -- adjust as needed, must be absolute path
--  name = 'lldb'
--}
--
--dap.configurations.c = {
--  {
--    name = 'Launch',
--    type = 'lldb',
--    request = 'launch',
--    program = function()
--      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
--    end,
--    cwd = '${workspaceFolder}',
--    stopOnEntry = false,
--    args = {'--wait-for-debugger'},
--
--    -- 💀
--    -- if you change `runInTerminal` to true, you might need to change the yama/ptrace_scope setting:
--    --
--    --    echo 0 | sudo tee /proc/sys/kernel/yama/ptrace_scope
--    --
--    -- Otherwise you might get the following error:
--    --
--    --    Error on launch: Failed to attach to the target process
--    --
--    -- But you should be aware of the implications:
--    -- https://www.kernel.org/doc/html/latest/admin-guide/LSM/Yama.html
--    -- runInTerminal = false,
--  },
--}





--local dap = require('dap')
--dap.adapters.cppdbg = {
--  id = 'cppdbg',
--  type = 'executable',
--  command = '/home/cretlo/.local/bin/cpptools/extension/debugAdapters/bin/OpenDebugAD7',
--}
--
--local dap = require('dap')
--dap.configurations.c = {
--  {
--    name = "Launch file",
--    type = "cppdbg",
--    request = "launch",
--    program = function()
--      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
--    end,
--    cwd = '${workspaceFolder}',
--    stopAtEntry = true,
--  },
--  {
--    name = 'Attach to gdbserver :1234',
--    type = 'cppdbg',
--    request = 'launch',
--    MIMode = 'gdb',
--    miDebuggerServerAddress = 'localhost:1234',
--    miDebuggerPath = '/usr/bin/gdb',
--    cwd = '${workspaceFolder}',
--    program = function()
--      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
--    end,
--  },
--}


dap.configurations.cpp = dap.configurations.c



    vim.keymap.set('n', '<F5>', function() require('dap').continue() end)
    vim.keymap.set('n', '<F10>', function() require('dap').step_over() end)
    vim.keymap.set('n', '<F11>', function() require('dap').step_into() end)
    vim.keymap.set('n', '<F12>', function() require('dap').step_out() end)
    vim.keymap.set('n', '<Leader>b', function() require('dap').toggle_breakpoint() end)
    vim.keymap.set('n', '<Leader>B', function() require('dap').set_breakpoint() end)
    vim.keymap.set('n', '<Leader>lp', function() require('dap').set_breakpoint(nil, nil, vim.fn.input('Log point message: ')) end)
    vim.keymap.set('n', '<Leader>dr', function() require('dap').repl.open() end)
    vim.keymap.set('n', '<Leader>dl', function() require('dap').run_last() end)
    vim.keymap.set({'n', 'v'}, '<Leader>dh', function()
      require('dap.ui.widgets').hover()
    end)
    vim.keymap.set({'n', 'v'}, '<Leader>dp', function()
      require('dap.ui.widgets').preview()
    end)
    vim.keymap.set('n', '<Leader>df', function()
      --local widgets = require('dap.ui.widgets')
      --widgets.centered_float(widgets.frames)
      local dapui = require("dapui")
      dapui.float_element("disassembly", { 
	      width = 1024, 
	      height = 512, 
	      enter = true,
	      title  = "Disassembly",
	      position = "center"
      })
    end)
    vim.keymap.set('n', '<Leader>ds', function()
      local widgets = require('dap.ui.widgets')
      widgets.centered_float(widgets.scopes)
    end)




local dapdis = require("dap-disasm")

local element = { id = "disassembly", size = 0.25 }

--dapui.register_element("dissassembly", element)
dapui.setup(
  {
    controls = {
      element = "repl",
      enabled = true,
      icons = {
        disconnect = "",
        pause = "",
        play = "",
        run_last = "",
        step_back = "",
        step_into = "",
        step_out = "",
        step_over = "",
        terminate = ""
      }
    },
    element_mappings = {},
    expand_lines = true,
    floating = {
      border = "single",
      mappings = {
        close = { "q", "<Esc>" }
      }
    },
    force_buffers = true,
    icons = {
      collapsed = "",
      current_frame = "",
      expanded = ""
    },
    layouts = { {
        elements = { {
            id = "scopes",
            size = 0.25
          }, {
            id = "breakpoints",
            size = 0.25
          }, {
            id = "stacks",
            size = 0.25
          }, {
            id = "watches",
            size = 0.25
          } },
        position = "left",
        size = 40
      }, {
        elements = { {
            id = "repl",
            size = 0.33
          }, {
            id = "console",
            size = 0.33
          }, --{
            --id = "disassembly",
            --size = 0.33 } 
	    },
        position = "bottom",
        size = 10
      } },
    mappings = {
      edit = "e",
      expand = { "<CR>", "<2-LeftMouse>" },
      open = "o",
      remove = "d",
      repl = "r",
      toggle = "t"
    },
    render = {
      indent = 1,
      max_value_lines = 100
    }
  }

)

--table.insert(dapui.Config.layouts[1].elements, element)

--dapdis.setup({ dapui_register = true, dapview_register = false })

dapdis.setup({
    -- Add disassembly view to elements of nvim-dap-ui
    dapui_register = true,

    -- Add disassembly view to nvim-dap-view
    dapview_register = false,

    -- If registered, pass section configuration to nvim-dap-view
    dapview = {
      keymap = "D",
      label = "Disassembly [D]",
      short_label = "󰒓 [D]",
    },

    -- Show winbar with buttons to step into the code with instruction granularity
    -- This settings is overriden (disabled) if the dapview integration is enabled and the plugin is installed
    winbar = {
      enabled = true,
      labels = {
        step_into = "Step Into",
        step_over = "Step Over",
        step_back = "Step Back",
      },
      order = {
        "step_into", "step_over", "step_back"
      }
    },

    -- The sign to use for instruction the exectution is stopped at
    sign = "DapStopped",

    -- Number of instructions to show before the memory reference
    ins_before_memref = 16,

    -- Number of instructions to show after the memory reference
    ins_after_memref = 16,

    -- Columns to display in the disassembly view
    columns = {
      "address",
      "instructionBytes",
      "instruction",
    },
})
