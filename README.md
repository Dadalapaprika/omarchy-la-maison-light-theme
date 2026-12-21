# La Maison Light, a theme for Omarchy

Black ink on cream paper, with lamp orange for the window in use. The wallpapers are manga panels of a software factory, each framed on plain paper so windows sit on a calm page.

![La Maison Light](preview.png)

## Install

```bash
omarchy theme install https://github.com/Dadalapaprika/omarchy-la-maison-light-theme
```

This gives you the colours, the wallpapers with their moving backgrounds, and the VS Code colours. Omarchy leaves two files out of themes installed this way, because Lua files can run code: the solid windows and the Neovim colours. To have those too, keep your own copy and link it in place of the installed folder:

```bash
git clone https://github.com/Dadalapaprika/omarchy-la-maison-light-theme ~/Work/omarchy-la-maison-light-theme
rm -rf ~/.config/omarchy/themes/la-maison-light
ln -s ~/Work/omarchy-la-maison-light-theme ~/.config/omarchy/themes/la-maison-light
omarchy theme set la-maison-light
```

The theme looks best with window gaps on, so the paper shows round each window.

Its other half is [La Maison Night](https://github.com/Dadalapaprika/omarchy-la-maison-night-theme). Two optional timers, a new wallpaper every 20 minutes and Light by day with Night after 18:00, are in [omarchy-la-maison](https://github.com/Dadalapaprika/omarchy-la-maison).

## What is in it

- **Colours** (`colors.toml`): Omarchy draws the terminals, the bar and menus, the lock screen, the boot splash, the app icons, btop, the browser and the keyboard backlight from these.
- **Wallpapers** (`backgrounds/`): each panel has an intro and a loop of its own.
  - Intros (`backgrounds/intros/`), six seconds: each panel draws itself in: the pen sweeps the lines in pencil, the ink darkens, then the colour fills in. One plays when you log in, switch to the theme, or pick that wallpaper.
  - Loops (`backgrounds/loops/`), ten to twelve seconds: soft daylight drifts across the paper (in No. 5, Coffee, the pendant lamp glows instead). They play behind your windows, and pause on battery and when animations are off.
  - With the 20-minute wallpaper timer, an intro plays at each change. To keep the still pictures only, run `omarchy theme bg intro disable`; turning animations off stops the loops too.
- **Solid windows** (`hyprland.lua`): Omarchy makes terminals and a few apps slightly see-through, which lets the desktop show through the paper. This keeps them solid and sets the window borders. Your own `looknfeel.lua` and the Glassy toggle still win.
- **Editors** (`neovim.lua`, `vscode-theme.json`): code in a few inks instead of a rainbow. Plain code in ink, keywords in lamp orange, functions in indigo, strings in sepia, numbers and constants in stamp red, comments muted and italic, type names in bold ink, brackets and operators in faded ink. Every colour reads at 4.5:1 or more on the paper.
- **iPhone pictures** (`iphone-panels/`): square panels that the La Maison iPhone widget loads.

## Rights

The pictures and moving backgrounds are the author's own. No licence is given yet: ask before reusing them.
