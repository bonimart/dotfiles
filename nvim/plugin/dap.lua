vim.pack.add({
    "https://github.com/mfussenegger/nvim-dap",
    "https://github.com/nvim-neotest/nvim-nio",
    "https://github.com/rcarriga/nvim-dap-ui",
    "https://github.com/mfussenegger/nvim-dap-python",
})

local dap, dapui = require("dap"), require("dapui")
dapui.setup()
require("dap-python").setup("uv")

dap.listeners.after.event_initialized.dapui_config = function() dapui.open() end
dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

local function map(lhs, rhs, desc, mode)
    vim.keymap.set(mode or "n", lhs, rhs, { desc = desc })
end

-- stylua: ignore start
map("<leader>da", function()
    dap.continue({ before = function(config)
        local args = vim.split(vim.fn.input("Args: "), " ", { trimempty = true })
        return vim.tbl_extend("force", config, { args = args })
    end })
end, "Run with Args")
map("<leader>dB", function() dap.set_breakpoint(vim.fn.input("Breakpoint condition: ")) end, "Breakpoint Condition")
map("<leader>db", dap.toggle_breakpoint, "Toggle Breakpoint")
map("<leader>dc", dap.continue, "Continue")
map("<leader>dC", dap.run_to_cursor, "Run to Cursor")
map("<leader>dg", dap.goto_, "Go to Line (No Execute)")
map("<leader>di", dap.step_into, "Step Into")
map("<leader>dj", dap.down, "Down")
map("<leader>dk", dap.up, "Up")
map("<leader>dl", dap.run_last, "Run Last")
map("<leader>dO", dap.step_out, "Step Out")
map("<leader>do", dap.step_over, "Step Over")
map("<leader>dp", dap.pause, "Pause")
map("<leader>dr", dap.repl.toggle, "Toggle REPL")
map("<leader>dt", dap.terminate, "Terminate")
map("<leader>dw", function() require("dap.ui.widgets").hover() end, "Widgets")
map("<leader>du", function() dapui.toggle() end, "Dap UI")
map("<leader>de", function() dapui.eval() end, "Eval", { "n", "v" })
-- stylua: ignore end

vim.api.nvim_create_autocmd("FileType", {
    pattern = "python",
    callback = function(ev)
        local dp = require("dap-python")
        vim.keymap.set("n", "<leader>dPt", dp.test_method, { buffer = ev.buf, desc = "Debug Method" })
        vim.keymap.set("n", "<leader>dPc", dp.test_class, { buffer = ev.buf, desc = "Debug Class" })
    end,
})
