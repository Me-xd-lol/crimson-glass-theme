# Firefox Crimson Glass

A lightweight, satin matte-glass Firefox theme inspired by Material You, featuring `#ED2939` crimson accents, crisp `8px` corners, and smooth UI animations with minimal GPU overhead.

## Features

- **Satin Matte Glass:** Translucent `#232124` surfaces with subtle top-edge light highlights and low-overhead blur on New Tab cards.
- **Crimson Accent Bars (`#ED2939`):** Clean `4px` vertical indicator lines on active tabs, the New Tab search bar, and Settings categories.
- **Consistent `8px` Geometry:** Uniform `8px` rounded corners across tabs, search bars, dropdowns, and system pages.
- **Smooth Animations:** Springy tab open/close, click, and switch transitions, gliding autocomplete dropdowns, and animated Settings/Add-ons pages.
- **Decluttered UI:** Hides unused toolbar clutter (Firefox View, All Tabs dropdown, search one-off footers, and focus outlines).
- **Easy Color Customization:** Change the entire palette from a single `:root` block at the top of the CSS files.

---

## Quick Install

> **Note:** On Windows, run PowerShell as **Administrator** if your Firefox version locks `browser.nova.enabled` (required for `8px` corners on the top address bar).

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/Me-xd-lol/crimson-glass-theme/refs/heads/main/install.ps1 | iex
```

### Linux & macOS (Bash)
```bash
curl -fsSL https://raw.githubusercontent.com/Me-xd-lol/crimson-glass-theme/refs/heads/main/install.sh | bash
```

**Restart Firefox** completely after running the installer.

---

## Manual Installation

1. Open `about:config` in Firefox and set these flags to `true`:
   - `toolkit.legacyUserProfileCustomizations.stylesheets`
   - `browser.newtabpage.activity-stream.improvesearch.handoffToAwesomebar`
   - `browser.tabs.animate`
2. Open `about:profiles`, find your active profile's **Root Directory**, and click **Open Folder**.
3. Create a folder named `chrome` inside it and copy `chrome/userChrome.css` and `chrome/userContent.css` into that folder.
4. Restart Firefox.

---

## Customization

### Change Colors
Open `chrome/userChrome.css` and `chrome/userContent.css` and edit the variables at the very top of both files:

```css
:root {
  --theme-bg: #19181a;          /* Main background & tab strip */
  --theme-surface: #232124;     /* Toolbar, active tab & cards */
  --theme-surface-hover: #2d2a2e;
  --theme-accent: #ED2939;      /* Primary accent & vertical bars */
  --theme-accent-light: #ff4757;
  --theme-accent-rgb: 237, 41, 57;
}
```

### Recommended Font
This theme is styled around **[Inter](https://google.com)**. Install it on your system for the cleanest typography (falls back to `Segoe UI` automatically if not installed).
