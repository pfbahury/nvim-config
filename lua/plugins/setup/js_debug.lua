require("dap").adapters["pwa-node"] = {
  type = "server",
  host = "localhost",
  port = "${port}",
  executable = {
    command = "node",
    args = { "/home/pfbahury/.config/dap/js-debug/src/dapDebugServer.js", "${port}" },
  },
}

local dap = require("dap")

require("dap").configurations.javascript = {
  {
    type = "pwa-node",
    request = "launch",
    name = "Launch file",
    program = "${file}",
    cwd = "${workspaceFolder}",
  },
  {
    type = "pwa-node",
    request = "launch",
    name = "Launch with Yarn",
    runtimeExecutable = "yarn",
    runtimeArgs = { "dev" },
    cwd = "${workspaceFolder}",
    console = "integratedTerminal",
  },
  {
    type = "pwa-node",
    request = "launch",
    name = "Debug Jest Current File",
    runtimeExecutable = "node",
    runtimeArgs = {
      "./node_modules/jest/bin/jest.js",
      "${file}",
      "--runInBand",
    },
    cwd = "${workspaceFolder}",
    console = "integratedTerminal",
    internalConsoleOptions = "neverOpen",
  },
}

dap.configurations.typescript = dap.configurations.javascript
