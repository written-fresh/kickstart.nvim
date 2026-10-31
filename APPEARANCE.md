# Graphite appearance

Matches the Ghostty terminal: white background, charcoal/gray syntax, gray selection,
subtle split borders, and a compact global status line. Keywords use weight instead
of bright colors. Diagnostics and diffs retain muted semantic colors.

No new plugins are required. `colors/graphite.lua` uses the already-installed
`mini.base16`; `lua/custom/plugins/appearance.lua` handles presentation and the
existing `mini.statusline`. Editing, completion, LSP, and navigation remain in
Kickstart. The terminal supplies Meslo LG S and its font size.

The gutter keeps line numbers and a single sign column. The current line number
is emphasized, whitespace markers and empty-buffer tildes are hidden, and floating
windows use a thin straight border. The cursor does not blink; its shape still
indicates editing mode.

Start/restart Neovim to load everything. To reload just the palette after editing:

```vim
:colorscheme graphite
```

To inspect colors in use, `:Inspect` shows syntax/semantic highlights under the
cursor. Existing shortcuts still include Space-s-f (files), Space-s-g (project
search), Space-Space (buffers), and Ctrl-h/j/k/l (editor splits).

Changes are committed in this Neovim repository, separately from the workstation
dotfiles. Nothing is pushed automatically. Push this repository when you want the
new appearance available to clones on other machines. Use Git to revert the
appearance commit if you want the previous Kickstart presentation restored.
