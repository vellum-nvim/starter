-- Add plugins that are not part of Vellum's default set.
--
-- The section format mirrors vim.pack and supports `enabled`, `version`,
-- `main`, `opts`, `config`, `dependencies`, `init`, `build`, `lazy`, `event`,
-- `ft`, `cmd`, `keys`, and `priority`.
--
-- A same-named section merges with Vellum's default section: scalar fields
-- override and `opts` deep-merges, with arrays replaced. Set `replace = true`
-- to replace the whole default section.
--
-- Example:
-- return {
--     ["mini.icons"] = {
--         "echasnovski/mini.icons",
--         event = "VellumLoad",
--         opts = {},
--     },
-- }

return {}
