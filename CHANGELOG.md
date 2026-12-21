# Changelog

## 2026-12-21: moving backgrounds, solid windows, editor colours

New
- **Background intros** for all 12 wallpapers, in `backgrounds/intros/`: each panel draws itself in: the pen sweeps the lines in pencil grey, the ink darkens, then the colour fills in. Six seconds, silent, ending on the exact still. Omarchy plays one at login, when you switch to the theme, and when you pick that wallpaper.
- **Looping backgrounds** for all 12 wallpapers, in `backgrounds/loops/`: soft daylight drifts across the paper; in No. 5, Coffee, the pendant lamp's bulb glows instead. Ten to twelve seconds, starting on the exact still and joining up without a jump. Omarchy pauses them on battery and when animations are off.
- **Solid windows** (`hyprland.lua`): terminals and the apps Omarchy makes slightly see-through stay solid, so the desktop never shows through the paper. The window borders are unchanged. Your own `looknfeel.lua` and the Glassy toggle still win.
- **Neovim colours** (`neovim.lua`): Omarchy's aether scheme with this palette, and syntax in a few inks.
- **VS Code colours** (`vscode-theme.json`): the same syntax inks over Omarchy's generated interface colours.
- **iPhone pictures** (`iphone-panels/`): square panels for the La Maison iPhone widget.

The syntax inks: plain code in ink, keywords in lamp orange, functions in indigo, strings in sepia, numbers and constants in stamp red, comments muted and italic, type names in bold ink, brackets and operators in faded ink. Each reads at 4.5:1 or more on the paper.

Notes
- `omarchy theme install` leaves out `.lua` files, so the solid windows and Neovim colours only load from a copy you link yourself. The README shows how.
- With the 20-minute wallpaper timer, an intro plays at each change. `omarchy theme bg intro disable` keeps the stills only.
- The clips add about 17 MB to the repository.
- Checked against Omarchy 4.6.1 and its main branch.
