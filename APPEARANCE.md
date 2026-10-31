# VS Code Light Modern appearance

Uses [vscode_modern_theme.nvim](https://github.com/gmr458/vscode_modern_theme.nvim),
a Neovim port of VS Code's Modern themes, with `background = 'light'`.
The theme's own palette and plugin highlights are used without custom color overrides.
The previous custom Graphite colorscheme has been removed; it remains in Git history.

`lua/custom/plugins/appearance.lua` keeps the compact global footer, line numbers,
minimal gutter, thin floating borders, and non-blinking cursor. The terminal supplies
Meslo LG S and its font size. Editing, completion, LSP and navigation remain in Kickstart.

Restart Neovim to load the theme plugin and appearance. The active colorscheme is
`vscode_modern`; its light/dark variant follows Neovim's `background` option.

Existing shortcuts include Space-s-f (files), Space-s-g (project search), Space-Space
(buffers), and Ctrl-h/j/k/l (editor splits).

Changes are saved in this Neovim repository separately from the workstation dotfiles.
Nothing is pushed automatically. Git history provides rollback for the appearance changes.
