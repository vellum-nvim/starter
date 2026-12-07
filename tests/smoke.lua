local version = require("vellum.version")
assert(
    type(version.version) == "string" and version.version:match("^%d+%.%d+%.%d+"),
    "Vellum version metadata is missing"
)
assert(version.tag == "v" .. version.version, "Vellum version tag is stale")
assert(version.repository == "https://github.com/vellum-nvim/vellum.nvim", "Vellum repository URL is stale")
assert(vim.g.mapleader == " ", "Vellum did not set the leader")
assert(vim.fn.maparg(" w", "n") ~= "", "starter keymap <leader>w is missing")
assert(vim.fn.exists(":VellumInfo") == 2, "VellumInfo command is missing from the starter")
assert(vim.fn.exists(":VellumTerm") == 2, "VellumTerm command is missing from the starter")
assert(vim.fn.exists(":VellumProfile") == 0, "plugins should not load with --noplugin")
assert(require("vellum.state").lsp["lua-language-server"].enabled == true, "starter LSP is not enabled")
assert(require("vellum.config").preset == "balanced", "starter preset is not balanced")
assert(type(require("vellum.config").extras) == "table", "starter extras table is missing")
assert(vim.tbl_contains(require("vellum.config").extras, "lang.lua"), "starter lang.lua extra is missing")
assert(require("vellum.config").treesitter_parsers ~= nil, "default parsers are missing")

print("vellum starter ok")
vim.cmd("qa!")
