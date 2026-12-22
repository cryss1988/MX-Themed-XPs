# MX Themed XP

A Windows XP Royale look for MX Linux KDE (Plasma 6).

![Preview](docs/preview.png)

*Top: screenshot by the WinXPconcept author. Your colours will be Royale's deeper navy. Bottom: the XP icons in this repo.*

## Before you start

- You need **MX Linux KDE** with Plasma 6.
- Take a snapshot with **MX Snapshot**, so you can go back if anything goes wrong.
- Open a terminal (Konsole).

## Install

```bash
git clone https://github.com/cryss1988/MX-Themed-XPs.git
cd MX-Themed-XPs
bash install.sh
```

Then log out and back in. Take an MX Snapshot first.

## Run one step at a time

```bash
bash install.sh icons
```

| Step | What it does |
|---|---|
| `packages` | Installs Kvantum (asks for your password) |
| `icons` | Windows XP icons |
| `windows` | XP window borders, panel style and button style |
| `gtk` | XP Royale theme for GTK apps like Brave |
| `colours` | XP Royale colour scheme |
| `pack` | Optional: XP sounds and wallpapers from the WinXP pack in your Downloads |
| `apply` | Switches it all on |
| `undo` | Back to the normal MX look |

## If something doesn't look right

- **Panel or Start menu still looks normal:** open System Settings > Colours & Themes > Plasma Style and pick *WinXPconcept*.
- **Buttons still look normal:** open *Kvantum Manager*, choose *WinXPconcept* under Change/Delete Theme, and click Use this theme.
- **A step prints a yellow warning:** it tells you what to pick by hand in System Settings.
- **Don't like it:** run `bash install.sh undo`, then log out and back in.

## XP sounds and wallpapers (optional)

These are Microsoft's, so they aren't in this repo. Download *Windows XP global theme transformation pack* from https://store.kde.org/p/1885548 into Downloads, then run `bash install.sh pack apply`.

## Also in here

GTK themes for Royale Dark, Embedded, Zune and Luna. To switch to one, use System Settings > Colours & Themes > Application Style > Configure GNOME/GTK Application Style.

## Credits

All GPL licensed, see `licenses/`.

- Window borders, panel and Kvantum style: [WinXPconcept-kde](https://github.com/yeyushengfan258/WinXPconcept-kde) by yeyushengfan258
- GTK themes: [B00merang-Project/Windows-XP](https://github.com/B00merang-Project/Windows-XP)
- Icons: [B00merang-Artwork/Windows-XP](https://github.com/B00merang-Artwork/Windows-XP)
- XP Royale colour scheme: made for this repo
