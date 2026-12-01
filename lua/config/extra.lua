-- Language support for this configuration.
--
-- `extras` enables a Vellum language bundle: an LSP server, its formatter,
-- and the parsers for that language. Run :VellumExtras to list the built-in
-- names. `lsp` adds or overrides individual servers that are not covered by
-- an extra; the entries merge with Vellum's defaults.
return {
    extras = {
        "lang.lua",
    },
    lsp = {
        -- ["pyright"] = { enabled = true },
    },
}
