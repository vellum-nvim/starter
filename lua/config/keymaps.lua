-- Extra keymaps merged over Vellum's core mappings.
-- The format is { mode, lhs, rhs, opts? }. Set a core name to `false` in
-- `keymaps` passed to setup() to remove a default mapping.

return {
    write_buffer = { "n", "<leader>w", "<Cmd>write<CR>", { desc = "write file" } },
    reload_config = { "n", "<leader>ur", "<Cmd>source $MYVIMRC<CR>", { desc = "reload config" } },
}
