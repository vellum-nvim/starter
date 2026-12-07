-- Language support for the Neovim route.
--
-- `extras` enables a Vellum language bundle: an LSP server, its formatter,
-- and the parsers for that language. Run :VellumExtras to list the built-in
-- names. `lsp` adds or overrides individual servers; the entries merge with
-- the registrations carried by enabled language extras.
--
-- The VS Code profile ignores this file: VS Code owns LSP, and the profile
-- does not load extras or the LSP pipeline.
return {
    extras = {
        "lang.lua",
    },
    lsp = {
        -- ["pyright"] = { enabled = true },
    },
}
