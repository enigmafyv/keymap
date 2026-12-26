# Super Keymap

Super Keymap is a single-file web app for building and viewing keyboard and mouse control maps for games. Open `keymap.html` in any modern browser: there is nothing to install, no account and no network access. Everything you enter stays in your browser, and you can back it up or share it as a JSON file.

> **Pinned note: how this app was made, and how to check it.** Super Keymap was "vibe coded" with the help of Perplexity, an AI assistant: the author described what the app should do and the AI wrote the code. It has been tested, but it has not been independently audited, so please check it yourself before you rely on it. The app is a single HTML file (`keymap.html`) that you can open in any text editor, and it is built to make no network requests of its own. You can also scan the file (or `bindings.zip`) with free online virus checkers; see [Scanning the file for viruses and malware](#scanning-the-file-for-viruses-and-malware) at the bottom of this page. If you are unsure, do not use the app with anything you cannot afford to lose, and ask someone you trust to read the code.

> Version 0.78.11. See [CHANGELOG.md](CHANGELOG.md) for the version history, and [docs/FEATURES.md](docs/FEATURES.md) for every feature in detail.

## Download

**[Download Super Keymap (keymap.zip)](../../releases/latest/download/keymap.zip)**

1. Click the link above. It always gives you the newest release.
2. Unzip the file. It holds a single file, `keymap.html`.
3. Open `keymap.html` in any modern browser. There is nothing to install.

Super Keymap holds no games of its own, so also download the games:

**[Download the games (bindings.zip)](../../releases/latest/download/bindings.zip)**

You do not need to unzip it. When Super Keymap starts, it asks you to open your games: press **Choose file(s)...**, pick `bindings.zip`, tick the games you want and press **Open**. The next time, press **Use last session**. The same game files are in the [`bindings`](bindings) folder of this repository. The **How to load games** button on the Games tab walks you through it.

Older versions and release notes are on the [Releases page](../../releases).

## Screenshots

| | |
|:-:|:-:|
| <img src="docs/screenshots/01-keyboard.png" alt="Keyboard view"> | <img src="docs/screenshots/02-key-popover.png" alt="Key popover"> |
| <sub>**Keyboard view.** Keys colored by legend category, with the game title, search field and tabs.</sub> | <sub>**Key popover.** A key popover with its bindings, the Add combo row and the lock button.</sub> |
| <img src="docs/screenshots/14-combine-modes.png" alt="Combined modes"> | <img src="docs/screenshots/16-modifier-leds.png" alt="Modifier buttons"> |
| <sub>**Combined modes.** Combine modes on: numbered tabs and superscript numbers on the keys.</sub> | <sub>**Modifier buttons.** The CTRL, SHIFT and ALT buttons, with SHIFT lit.</sub> |
| <img src="docs/screenshots/15-intro-splash.png" alt="Intro splash"> | <img src="docs/screenshots/03-games.png" alt="Games tab"> |
| <sub>**Intro splash.** The box-art splash with the sheen passing across the title.</sub> | <sub>**Games tab.** The Games tab with game buttons and the Data area.</sub> |
| <img src="docs/screenshots/04-bindings.png" alt="Bindings table"> | <img src="docs/screenshots/05-mouse-drawer.png" alt="Mouse drawer"> |
| <sub>**Bindings table.** The Bindings tab with layer buttons and a grouped table.</sub> | <sub>**Mouse drawer.** Top and thumb-side mouse drawings with editable callouts.</sub> |
| <img src="docs/screenshots/06-color-picker.png" alt="Color picker"> | <img src="docs/screenshots/10-background.png" alt="Background image"> |
| <sub>**Color picker.** The built-in color picker over the legend categories.</sub> | <sub>**Background image.** A background picture with matching legend colors.</sub> |
| <img src="docs/screenshots/11-hex-pattern.png" alt="Hex pattern"> | <img src="docs/screenshots/12-seasonal-themes.png" alt="Themes"> |
| <sub>**Hex pattern.** The faint hex pattern over the page background.</sub> | <sub>**Themes.** Falling snow over the keyboard, and the Themes list.</sub> |
| <img src="docs/screenshots/13-pixel-scenes.png" alt="Pixel-art scenes"> | <img src="docs/screenshots/07-manual.png" alt="Manual"> |
| <sub>**Pixel-art scenes.** A pixel-art scene behind the keyboard.</sub> | <sub>**Manual.** The Manual tab with contents, search and text size.</sub> |
| <img src="docs/screenshots/08-tutorial.png" alt="Tutorial"> | <img src="docs/screenshots/09-light-theme.png" alt="Light theme"> |
| <sub>**Tutorial.** A tutorial step with one area highlighted.</sub> | <sub>**Light theme.** Light mode with a dark drawer.</sub> |

## What it does

- **See your controls on a real keyboard.** Keys are colored by category, hold Shift, Ctrl or Alt to see each layer, click a key to edit its bindings, and search by key, action or category. [More](docs/FEATURES.md#see-your-controls-on-a-real-keyboard)
- **One game, several modes.** Tabs for each game mode, and Combine modes to see them all at once. [More](docs/FEATURES.md#one-game-several-modes)
- **Many games.** Load games from files, folders or `bindings.zip`, and add, order, rename, export and delete them. [More](docs/FEATURES.md#many-games)
- **Bindings table.** Every key and layer in one table, grouped and filtered, with a category for each layer. [More](docs/FEATURES.md#bindings-table)
- **Mouse bindings and mouse drawer.** Top and thumb-side mouse drawings with numbered, draggable, editable callouts. [More](docs/FEATURES.md#mouse-bindings-and-mouse-drawer)
- **Colors and LED effects.** Legend categories you can recolor, rename and add, with a color picker and animated keyboard LED effects. [More](docs/FEATURES.md#colors-and-led-effects)
- **Looks.** Background image with matching legend colors, hex pattern, notes background, search highlight, light and dark themes, and seasonal and style themes (including Retro Sun) with pixel-art scenes. [More](docs/FEATURES.md#background-image-and-matching-legend-colors)
- **Old monitor (CRT).** A single-color monitor look with scan lines, flicker, glow, screen reflection and burn-in. [More](docs/FEATURES.md#old-monitor-crt)
- **Keyboard size and text.** Key size sliders, and key text that is fixed, fitted to the largest entry, or fitted to each key. [More](docs/FEATURES.md#keyboard-size)
- **Print diagram and list.** Print the keyboard, legend and note in color or black and white, or print every binding as a `key = value` list in three columns, by category or A to Z. [More](docs/FEATURES.md#print-diagram)
- **Manual, tutorial and help.** A built-in manual you can edit, a guided tutorial you can run in full or one topic at a time, and a small **i** help icon beside each control. [More](docs/FEATURES.md#built-in-manual-and-tutorial)

The full guide, with every option, is in [docs/FEATURES.md](docs/FEATURES.md).

## Getting started

1. Download or clone this repository.
2. Open `keymap.html` in a modern browser (Chrome, Edge, Firefox or Safari).
3. Load your games from `bindings.zip` (the start window opens by itself; see Download above), then open the left drawer with the button on the left edge, choose a game on the **Games** tab and start clicking keys.

The first time you open it, Super Keymap offers a short tutorial.

## Saving, backing up and sharing

- Changes save automatically in your browser on that device. Clearing the browser's site data erases them.
- **Export Settings** saves everything you can edit (plus your background image as a separate file), and **Import Settings** restores it.
- **Export Games** saves just the games you pick, and **Import Games** brings them back without touching your other settings. Share a settings file to copy your whole setup, or a game file to share a game.
- **Compare Games** merges two games, such as two copies of the same one, in a side-by-side view where you choose which value to keep for every key and modifier. See [Comparing and merging games](docs/FEATURES.md#comparing-and-merging-games).

See [Saving, backing up and sharing](docs/FEATURES.md#saving-backing-up-and-sharing) for the details.

## Privacy and safety

Super Keymap runs entirely in your browser and makes no network requests. All text fields are treated as plain text, the manual's Markdown cannot run code, and the page carries a content security policy that blocks outside resources and connections. If you share the app itself, publish a checksum (`sha256sum keymap.html`) so others can confirm they have the original.

## Project files

| File | Purpose |
|---|---|
| `keymap.html` | The whole app |
| `README.md` | This short overview |
| `docs/FEATURES.md` | Every feature in detail |
| `CHANGELOG.md` | Version history |
| `docs/screenshots/` | Screenshots used by the README and the feature guide |

## License

No license has been chosen yet.

## Scanning the file for viruses and malware

To scan `keymap.html` (or `bindings.zip`) for viruses and malware, you can upload it to a free service such as:

- [VirusTotal](https://www.virustotal.com/gui/home/upload) checks a file against dozens of antivirus engines. Files you upload are shared with its security community.
- [MetaDefender Cloud](https://metadefender.com/) scans a file with 20 or more antivirus engines.
- [Hybrid Analysis](https://hybrid-analysis.com/) runs a file in a sandbox and reports what it does. It is free, with upload limits.

A clean result is good evidence, not a guarantee: scanners look for known malware and suspicious behavior, and cannot judge whether code does only what it says. For that reason, the pinned note near the top of this page also suggests asking someone you trust to read the code.
