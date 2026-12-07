-- Personal editor options on top of Vellum's core defaults.
-- Vellum already sets the common defaults; only add what you actually change.
-- This file is loaded only by the Neovim entrypoint; the VS Code profile has
-- its own core options and does not source it.

local opt = vim.opt

-- Use the system clipboard when the platform provides one. On a headless
-- Linux box without xclip/wl-copy this falls back to Neovim's own registers.
opt.clipboard = "unnamedplus"

-- A few safe defaults that are easy to grow into:
-- opt.relativenumber = true
-- opt.colorcolumn = "100"
-- opt.wrap = true
