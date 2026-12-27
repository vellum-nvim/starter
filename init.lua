-- Vellum starter configuration.
--
-- This file is the entry point. It installs Vellum (or loads a local checkout
-- through VELLUM_SOURCE) and hands the rest of the configuration to setup().
-- Keep personal changes in lua/config and lua/plugins.

local config_root = vim.fs.dirname(debug.getinfo(1, "S").source:sub(2))
if config_root ~= "" then
    vim.opt.rtp:prepend(config_root)
end

local source = vim.env.VELLUM_SOURCE
if source ~= nil and source ~= "" then
    if vim.fn.isdirectory(source) == 0 then
        error("[vellum starter] VELLUM_SOURCE is not a directory: " .. source)
    end
    vim.opt.rtp:prepend(source)
else
    vim.pack.add({
        {
            src = "https://github.com/vellum-nvim/vellum.nvim",
            version = vim.version.range("0.3"),
        },
    })
end

local keymaps = require("config.keymaps")

if vim.g.vscode ~= nil then
    require("vellum.vscode").setup({
        keymaps = keymaps,
        plugins = require("plugins.vscode"),
    })
else
    require("config.options")

    local extra = require("config.extra")

    require("vellum").setup({
        preset = "balanced",
        extras = extra.extras or {},
        keymaps = keymaps,
        plugins = require("plugins"),
        lsp = extra.lsp or {},
    })
end
