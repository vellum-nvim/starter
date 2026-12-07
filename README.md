# Vellum starter

A ready-to-use Neovim configuration built on [vellum.nvim](https://github.com/vellum-nvim/vellum.nvim). It is the entry point for people who want Vellum's defaults without writing the installation and `setup()` wiring themselves.

Vellum is a distribution core, not a complete configuration. This repository supplies the missing `init.lua`: it installs Vellum with `vim.pack`, selects the `balanced` preset, enables the `lang.lua` extra, and keeps personal changes in `lua/config` and `lua/plugins`. Inside vscode-neovim the same files route to the official `vellum.vscode` profile instead.

## Requirements

- Neovim 0.12.0 or newer, with `vim.pack`.
- Git, so `vim.pack` can install Vellum and its plugins.
- A C compiler, `cmake`, `cargo`, `node`/`npm`, `python3`, and `gzip` or `7z` for the default plugin set. `:checkhealth vellum` reports what is missing and which tools are optional.
- A Nerd Font for the default icons.

The starter targets the same platforms as Vellum: Linux, macOS, and Windows.

## Install

Back up an existing configuration first.

Unix:

```sh
mv ~/.config/nvim ~/.config/nvim.bak
git clone https://github.com/vellum-nvim/starter.git ~/.config/nvim
```

Windows PowerShell:

```powershell
Move-Item $HOME\AppData\Local\nvim $HOME\AppData\Local\nvim.bak
git clone https://github.com/vellum-nvim/starter.git $HOME\AppData\Local\nvim
```

The repository is a GitHub template. Use **Use this template** instead of cloning if you want your own repository from the start. If you cloned it directly, remove the template's history before editing:

```sh
rm -rf ~/.config/nvim/.git
```

PowerShell:

```powershell
Remove-Item -Recurse -Force $HOME\AppData\Local\nvim\.git
```

## First run

Start Neovim:

```sh
nvim
```

`vim.pack` asks to install Vellum. Accept the prompt and wait for Vellum's default plugin set. The `lang.lua` extra also asks Mason to install `lua-language-server` and `stylua`; Vellum enables the server in the same session after the install finishes. Restart once after the first batch of plugin downloads completes.

Inside vscode-neovim the same configuration routes to the VS Code profile; see [VS Code](#vs-code).

Verify the result with:

```vim
:VellumInfo
:VellumLsp
:VellumConfig
```

`:VellumInfo` shows the version, paths, plugin counts, and startup time. `:VellumLsp` lists the enabled Lua server and its formatter. `:VellumConfig` shows the merged configuration, which is useful when changing `init.lua` or `lua/config/extra.lua`.

## Layout

```text
~/.config/nvim/
├── init.lua                installs Vellum and calls setup()
├── lua/
│   ├── config/
│   │   ├── options.lua     personal editor options
│   │   ├── keymaps.lua     extra keymaps
│   │   └── extra.lua       language extras and LSP entries
│   └── plugins/
│       ├── init.lua        merges your Neovim plugin files
│       ├── user.lua        Neovim-only plugins
│       └── vscode.lua      plugins that also work in vscode-neovim
└── nvim-pack-lock.json     created by vim.pack; commit it
```

## Configure

### `init.lua`

`init.lua` installs Vellum or loads a local checkout through `VELLUM_SOURCE`, then chooses the entrypoint. The starter uses:

```lua
if vim.g.vscode ~= nil then
    require("vellum.vscode").setup({
        keymaps = require("config.keymaps"),
        plugins = require("plugins.vscode"),
    })
else
    require("vellum").setup({
        preset = "balanced",
        extras = extra.extras,
        keymaps = require("config.keymaps"),
        plugins = require("plugins"),
        lsp = extra.lsp,
    })
end
```

Change the preset to `"minimal"` for fewer plugins and parsers, or `"full"` for Vellum's complete default parser list. An explicit `treesitter_parsers` list, if you add one, wins over the preset.

### Language support: `lua/config/extra.lua`

This is the language configuration for the Neovim route. It returns a table with two optional fields:

```lua
return {
    extras = {
        "lang.lua",
        -- "lang.python",
        -- "lang.rust",
    },
    lsp = {
        -- Add a server that is not covered by an extra:
        -- pyright = { enabled = true },
    },
}
```

- `extras` enables a Vellum language bundle: its LSP server, formatter, and parsers. Run `:VellumExtras` to list the built-in names.
- `lsp` adds or overrides individual servers. Entries merge with the registrations carried by enabled language extras; arrays are replaced.
- The starter enables `lang.lua`, which starts `lua-language-server` and uses `stylua` for formatting.
- Mason installs the packages for enabled entries. Vellum configures a server before the install starts and enables it when the install succeeds.
- The VS Code profile ignores this file. VS Code owns LSP, so the profile does not load extras or the LSP pipeline.

### Options and keymaps

- Add editor options in `lua/config/options.lua`. It loads only in the Neovim branch; the VS Code profile supplies its own core options, so keep terminal-only options here.
- Add keymaps in `lua/config/keymaps.lua` using `{ mode, lhs, rhs, opts? }` entries. Set a core mapping name to `false` to remove it.
- The starter adds `<leader>w` to write the current buffer and `<leader>ur` to reload the configuration. The keymaps are shared by both entrypoints.

### Plugins

Add Neovim-only plugins to `lua/plugins/user.lua`. Add sections that should also load inside vscode-neovim to `lua/plugins/vscode.lua`; the profile already includes the `vscode` preset, so only editor-safe additions belong there.

A section with a default name merges with Vellum's default section: scalar fields override and `opts` deep-merges; set `replace = true` to replace the section whole. Use `plugin_overrides` in `setup()` for arbitrary changes. Additional plugin files can be merged in `lua/plugins/init.lua`. The section format supports `version`, `main`, `opts`, `config`, `dependencies`, `init`, `build`, `lazy`, `event`, `ft`, `cmd`, `keys`, and `priority`.

Read `:help vellum` for the complete option, override, LSP, and command reference.

### VS Code

Inside vscode-neovim, `init.lua` routes to the official profile:

```lua
require("vellum.vscode").setup({
    keymaps = require("config.keymaps"),
    plugins = require("plugins.vscode"),
})
```

The profile enables the `vscode` preset (grug-far, hop, autopairs, surround), maps LSP, git, terminal, file, and theme actions to VS Code, installs the extension clipboard and notifications, and loads only a minimal core: common options, the read-only observability commands, FileType defaults, and keymaps. It does not register the updater, profile, check, clean, build, terminal, or misc commands, and it does not load `lua/config/options.lua`, `lua/config/extra.lua`, `lua/plugins/user.lua`, LSP, treesitter parsers, the standalone UI, or the theme.

## Update

Run `:VellumUpdate`. It opens `vim.pack`'s confirmation buffer; writing the buffer applies the plugin updates and then synchronizes Mason packages and treesitter parsers. `:VellumUpdate!` skips the confirmation buffer.

Commit `nvim-pack-lock.json` after an update you want to keep. To roll back, restore that file, restart, and run `:VellumUpdate plugins` to check out the locked revisions.

The starter is a template, not a plugin. Update it by copying the files you want from the upstream repository; do not add the starter itself to `vim.pack`.

## Uninstall

1. Move or remove your configuration: `mv ~/.config/nvim ~/.config/nvim.unused`.
2. Remove Vellum from `vim.pack`: run `vim.pack.del({ "vellum.nvim" })` from a Neovim instance that still loads it, or delete `~/.local/share/nvim/site/pack/core/opt/vellum.nvim`.
3. Optionally remove the plugins Vellum installed: `rm -rf ~/.local/share/nvim/site/pack/core/opt`.
4. Keep `~/.local/state/nvim` and `~/.local/share/nvim` if other Neovim configurations use them.

## Troubleshooting

- `:VellumInfo` shows the version, paths, plugin counts, and startup time.
- `:VellumConfig` opens the merged configuration; `:VellumLsp` lists enabled servers.
- `:VellumCheck` loads every plugin and reports failures.
- `:checkhealth vellum` checks Neovim, Git, plugins, LSP, and the core dependencies.
- `:VellumProfile` shows what loaded, what is still lazy, and any failed plugins.
- Inside VS Code, LSP and language extras do not load by design: the profile uses VS Code's LSP and `:VellumLsp` stays empty. The profile also registers only the observability commands, so the updater, profile, check, clean, build, terminal, and misc commands are missing there.
- If the first start fails because the network is unavailable, clone Vellum and run with `VELLUM_SOURCE` set.
- Read `:help vellum` or the [Vellum README](https://github.com/vellum-nvim/vellum.nvim) for core options and lifecycle commands.

## License

MIT. See [LICENSE](LICENSE).
