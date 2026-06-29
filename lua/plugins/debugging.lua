return {
  "mfussenegger/nvim-dap",
  config = function()
    local dap = require("dap")

    -- vim.keymap.set("n", "<Leader>dt", dap.toggle_breakpoint, {
    --   desc = "Toggle Breakpoint",
    -- })
    -- vim.keymap.set("n", "<Leader>dc", dap.continue, {
    --   desc = "Debug Continue",
    -- })
    vim.keymap.set("n", "<Leader>dn", dap.step_over, {
      desc = "Step Over",
    }) -- Next line (don't enter functions)
    -- vim.keymap.set("n", "<Leader>di", dap.step_into, {
    --   desc = "Step Into",
    -- }) -- Step into function calls
    -- vim.keymap.set("n", "<Leader>do", dap.step_out, {
    --   desc = "Step Out",
    -- }) -- Step out of current function
    -- vim.keymap.set("n", "<Leader>dq", dap.terminate, {
    --   desc = "Terminate Debug Session",
    -- }) -- Stop debugging
    -- vim.keymap.set("n", "<Leader>dr", dap.repl.open, {
    --   desc = "Open REPL",
    -- }) -- Open debug REPL
    --
    require("plugins.setup.js_debug")
  end,
}
