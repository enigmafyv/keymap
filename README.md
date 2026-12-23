# Keymap

Keymap is a single-file web app for building and viewing keyboard and mouse control maps for games. Open `keymap.html` in any modern browser: there is nothing to install, no account and no network access. Everything you enter stays in your browser, and you can back it up or share it as a JSON file.

> Version 0.1.0. See [CHANGELOG.md](CHANGELOG.md) for everything the app does today.

## Screenshots

Screenshots are not added yet. Save each image under `docs/screenshots/` with the file name shown, then replace its placeholder block below with the image line shown in the comment.

<!-- ![Keyboard view](docs/screenshots/01-keyboard.png) -->
> **Screenshot placeholder:** `docs/screenshots/01-keyboard.png`
> *The keyboard view for a game, with keys colored by legend category, the game title next to the search field, and the tabs above the keyboard.*

## What it does

### See your controls on a real keyboard
Each key shows what it does. Keys are colored by category, and a legend under the keyboard explains the colors. Hold **Shift**, **Ctrl** or **Alt** and the keyboard switches to that layer, lighting up the matching bindings.

Click any key to edit its bindings in a popover, including Ctrl, Shift and Alt combinations. Search finds a key by name or by what it does.

<!-- ![Key popover](docs/screenshots/02-key-popover.png) -->
> **Screenshot placeholder:** `docs/screenshots/02-key-popover.png`
> *A key popover open on a key, showing its bindings, the Add combo row and the lock button.*

### One game, several modes
Each game has one or more tabs for the different binding modes. For example, in the game X4: Foundations, there are three keyboard configuration modes: General Controls, Walking Controls, and Menu Navigation. Config mode tabs can be added, renamed and removed. Every tab keeps its own bindings and its own editable note under the keyboard.

### Many games
Keymap includes list of 10 game bindings to include: X4: Foundations, Star Wars: X-Wing Alliance, Star Wars: Squadrons, Elite Dangerous, Star Citizen, EVE Online, Everspace 2, Kerbal Space Program, Starfield, Space Engineers, and No Man's Sky (partial). You can add your own from a JSON file (drag it in), remove games you do not use, and bring back removed built-in games.

<!-- ![Games tab](docs/screenshots/03-games.png) -->
> **Screenshot placeholder:** `docs/screenshots/03-games.png`
> *The Games tab with game buttons, the red remove button showing on hover, and the Data area at the bottom with Export, Import, Add New Game and Delete Game.*

### Bindings table
The Bindings tab lists every key as a row with a column for each modifier layer. Group rows by key type or category, collapse or expand all groups, filter, and hide unbound keys.

<!-- ![Bindings table](docs/screenshots/04-bindings.png) -->
> **Screenshot placeholder:** `docs/screenshots/04-bindings.png`
> *The Bindings tab with layer buttons, the Group by menu, Collapse all and Expand all, and a grouped table of keys.*

### Mouse bindings and mouse drawer
Choose a preset (Standard, Logitech G604, Logitech G502 HERO, Razer Naga V2 Pro) or build a custom mouse with up to 40 extra buttons. The mouse drawer on the right shows the mouse from above and from the thumb side. Every button gets a numbered dot and a callout where you can edit its binding. Drag a dot between the two drawings to put a button where it really is.

<!-- ![Mouse drawer](docs/screenshots/05-mouse-drawer.png) -->
> **Screenshot placeholder:** `docs/screenshots/05-mouse-drawer.png`
> *The right-hand mouse drawer with the top view and thumb side drawings, numbered dots, leader lines and editable callouts.*

### Colors and LED effects
Edit the legend categories and their colors with the built-in color picker. The Controls tab also has animated keyboard LED effects, with RGB Off as the default.

<!-- ![Color picker](docs/screenshots/06-color-picker.png) -->
> **Screenshot placeholder:** `docs/screenshots/06-color-picker.png`
> *The built-in color picker open over the legend categories list.*

### Built-in manual and tutorial
The Manual tab has a contents list, search, adjustable text size and a Markdown editor, so you can add your own notes. A guided tutorial walks first-time users through the app and can be replayed at any time.

<!-- ![Manual](docs/screenshots/07-manual.png) -->
> **Screenshot placeholder:** `docs/screenshots/07-manual.png`
> *The Manual tab with the contents list, search bar and text size buttons.*

<!-- ![Tutorial](docs/screenshots/08-tutorial.png) -->
> **Screenshot placeholder:** `docs/screenshots/08-tutorial.png`
> *A tutorial step with the rest of the page dimmed, one area highlighted and a description card.*

### Light and dark themes
The page, the left drawer and the mouse drawer each have their own dark or light setting. The app starts in dark mode.

<!-- ![Light theme](docs/screenshots/09-light-theme.png) -->
> **Screenshot placeholder:** `docs/screenshots/09-light-theme.png`
> *The app in light mode with a dark drawer, showing that themes are set separately.*

## Getting started

1. Download or clone this repository.
2. Open `keymap.html` in a modern browser (Chrome, Edge, Firefox or Safari).
3. Open the left drawer with the button on the left edge, choose a game on the **Games** tab and start clicking keys.

The first time you open it, Keymap offers a short tutorial.

## Saving, backing up and sharing

- Changes save automatically in your browser on that device. Clearing the browser's site data erases them.
- **Export Settings (JSON)** saves everything you can edit to `keymap-settings.json`. **Import Settings (JSON)** restores it and replaces the current settings.
- To share, send the settings file. Others can import it to copy your whole setup, or use **Add New Game (JSON)** to take only the games they want.

## Privacy and safety

Keymap runs entirely in your browser and makes no network requests. All text fields are treated as plain text, the manual's Markdown cannot run code, and the page carries a content security policy that blocks outside resources and connections. If you share the app itself, publish a checksum (`sha256sum keymap.html`) so others can confirm they have the original.

## Project files

| File | Purpose |
|---|---|
| `keymap.html` | The whole app |
| `README.md` | This file |
| `CHANGELOG.md` | Version history |
| `setup_repo.sh` | Creates the git repository, first commit and version tag |
| `docs/screenshots/` | Screenshots used by this README |

## Setting up the repository

Run the script from anywhere. It finds the project folder from its own location:

```bash
chmod +x setup_repo.sh
./setup_repo.sh
```

To also add a remote and push:

```bash
./setup_repo.sh --remote git@github.com:YOU/keymap.git --push
```

## Documentation policy

The in-app Manual, the tutorial, the mouse diagrams, this README and the changelog are kept in line with the app. They are updated with each change, or in a batch after several small changes when that is more practical. Every release gets a new entry in `CHANGELOG.md`.

## License

No license has been chosen yet.
