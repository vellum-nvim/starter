local config = require("vellum.config")
local state = require("vellum.state")

assert(config.preset == "vscode", "the starter did not select the vscode preset")
assert(#config.preset_plugins == 4, "the vscode preset should enable four plugins")
assert(vim.tbl_count(state.plugins) == 4, "the starter should load only the vscode preset")
assert(next(state.lsp) == nil, "the starter VS Code route should not register LSP servers")
assert(vim.o.number == false, "the starter applied the standalone UI in VS Code")
assert(vim.o.relativenumber == false, "the starter applied the standalone UI in VS Code")
assert(vim.fn.maparg(" w", "n") ~= "", "starter keymap <leader>w is missing in VS Code")
assert(vim.fn.exists(":VellumInfo") == 2, "VellumInfo command is missing from the starter")

print("vellum starter vscode ok")
vim.cmd("qa!")
