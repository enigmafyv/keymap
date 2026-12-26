# Super Keymap

Super Keymap is a single-file web app for building and viewing keyboard and mouse control maps for games. Open `keymap.html` in any modern browser: there is nothing to install, no account and no network access. Everything you enter stays in your browser, and you can back it up or share it as a JSON file.

> **Pinned note: how this app was made, and how to check it.** Super Keymap was "vibe coded" with the help of Perplexity, an AI assistant: the author described what the app should do and the AI wrote the code. It has been tested, but it has not been independently audited, so please check it yourself before you rely on it. The app is a single HTML file (`keymap.html`) that you can open in any text editor, and it is built to make no network requests of its own. You can also scan the file (or `bindings.zip`) with free online virus checkers; see [Scanning the file for viruses and malware](#scanning-the-file-for-viruses-and-malware) at the bottom of this page. If you are unsure, do not use the app with anything you cannot afford to lose, and ask someone you trust to read the code.

> Version 0.71.2. See [CHANGELOG.md](CHANGELOG.md) for everything the app does today.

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

![Keyboard view](docs/screenshots/01-keyboard.png)
> *The keyboard view for a game, with keys colored by legend category, the game title next to the search field, and the tabs above the keyboard.*

## What it does

### See your controls on a real keyboard
Each key shows what it does. Keys are colored by category, and a legend under the keyboard explains the colors. Hold **Shift**, **Ctrl** or **Alt** and the keyboard switches to that layer, lighting up the matching bindings.

Click any key to edit its bindings in a popover, including Ctrl, Shift and Alt combinations. Search finds a key by name, by what it does or by its category (type `throttle` to highlight every Throttle key, or `cat:throttle` to match categories only), and Shift+clicking a block in the legend highlights every key in that category. Starting with a quote (such as `"i` or `"F5`) finds only that one key. **Undo** and **Redo** buttons (also Ctrl+Z and Ctrl+Y) step back through your keyboard and mouse changes, with a matching pair in the mouse view. The **Hide keyboard** button next to the search box hides the keyboard, legend and note so you can see your background, and brings them back again.

![Key popover](docs/screenshots/02-key-popover.png)
> *A key popover open on a key, showing its bindings, the Add combo row and the lock button.*

### One game, several modes
Each game has its own tabs, such as General, Walking and Menu for X4. Tabs can be added, renamed and removed. Every tab keeps its own bindings and its own editable note under the keyboard.

**Combine modes** shows every mode on the keyboard at once, which suits games with only a few bindings per mode, such as Starfield's Ship Flight and On Foot. The tabs are numbered, and each binding on a key carries a matching colored superscript, so you can tell which mode it belongs to. The legend lists every category from every mode, each with the numbers of the modes that use it.

![Combined modes](docs/screenshots/14-combine-modes.png)
> *Starfield with Combine modes on: numbered tabs 1 and 2, and keys showing superscript 1 and 2 beside their bindings.*

### Modifier buttons for touch screens
No Ctrl, Shift or Alt key on your phone or tablet? Tap the **CTRL**, **SHIFT** and **ALT** buttons above the 10-key area. Each has an LED, like the lock lights on a keyboard, that glows while the modifier is on. The keyboard and the mouse view then show that layer as if you were holding the key. The mouse view has its own small set in its header, and on narrow screens and touch devices a larger set floats along the bottom of the page. Under **Controls**, **Modifier LEDs**, you can pick any LED color (red with a glow by default). The buttons reset when you reload the page.

![Modifier buttons](docs/screenshots/16-modifier-leds.png)
> *The CTRL, SHIFT and ALT buttons above the 10-key area with SHIFT lit, and the shifted symbols on the keys.*

### Intro splash
When the page loads, the Super Keymap box art fades in: a red and gold 16-bit era box with the title, a sword, keycaps, a mouse and a controller, a black bar on the right describing the app, and a seal and publisher mark along the bottom. A soft sheen sweeps across the title letters only. The first pass happens within three seconds, and later passes are spaced further apart. The first time you open the app it stays up until you click anywhere, press any key or press **Skip**. On every later load it closes by itself after 3 seconds, and you can still dismiss it sooner. Turn it off under **Controls**, **Intro splash**, or watch it again with **Preview** or by clicking the small box art beside the search box. The art is original, in the style of a retro box. The seal is a stylized homage and does not mean Nintendo has approved this app.

![Intro splash](docs/screenshots/15-intro-splash.png)
> *The Super Keymap box art splash with the sheen passing across the title.*

### Many games
Super Keymap holds no games itself. Games are JSON binding files: `bindings.zip` (attached to every release, and also in the `bindings` folder) holds X4: Foundations, Star Wars: X-Wing Alliance and Squadrons, Elite Dangerous, Star Citizen, EVE Online, Everspace 2, Kerbal Space Program, Starfield, Space Engineers and No Man's Sky. A start window opens each time the app starts, and takes one file, several files, a folder or a zip (by choosing or dragging them in), with a tick list and **Select all / none** when there are several games. **Use last session** skips it next time, and **Skip for now** leaves the keyboard empty with an **Open games** button. You can add your own from a JSON file (the game name fills in from the file, and you can type a different one), put the games in any order you like (drag them, or sort A to Z or Z to A), cycle through them with the arrow buttons just left of the title, or the Page Up and Page Down keys, to compare bindings, rename any game, remove several games you do not use at once with Delete Games, and bring any game back by opening its file again.

**Blank Game Template (JSON)** on the Games tab downloads an empty game file that lists every key, your categories and the mouse buttons, with written instructions inside. Fill it in by hand, or give it to an AI assistant with the name of a game and ask it to fill in the values, then load the finished file with **Add New Game**. The manual's section 6, "Getting more keybindings with an AI assistant", walks through it step by step and gives wording you can paste into the AI.

![Games tab](docs/screenshots/03-games.png)
> *The Games tab with game buttons, the red remove button showing on hover, and the Data area at the bottom with Export, Import, Add New Game and Delete Games.*

### Bindings table
The Bindings tab lists every key with a column for each modifier layer. Each key takes two rows: the bindings you type on top, and a **category** for each layer beneath, so the plain key can be Target while Shift on the same key is Communications. The key popovers have the same category choices. Holding a modifier colors the key by that layer's category. Group rows by key type or category, collapse or expand all groups, filter, and hide unbound keys.

![Bindings table](docs/screenshots/04-bindings.png)
> *The Bindings tab with layer buttons, the Group by menu, Collapse all and Expand all, and a grouped table of keys.*

### Mouse bindings and mouse drawer
Choose a preset (Standard, Logitech G604, Logitech G502 HERO, Razer Naga V2 Pro) or build a custom mouse with up to 40 extra buttons. The mouse drawer on the right shows the mouse from above and from the thumb side. Every button gets a numbered dot and a callout where you can edit its binding and pick its category, so mouse buttons are colored and searched just like keys: searching, or Shift+clicking a legend block, outlines the matching mouse buttons and fades the rest. Drag a dot between the two drawings to put a button where it really is. Both drawers have a padlock button: lock a drawer open and clicking keys on the keyboard no longer closes it. Each drawer can also float as a window you drag, resize and make see-through while you work on the keys behind it, and the left drawer can be docked on the right instead.

![Mouse drawer](docs/screenshots/05-mouse-drawer.png)
> *The right-hand mouse drawer with the top view and thumb side drawings, numbered dots, leader lines and editable callouts.*

### Colors and LED effects
Edit the legend categories and their colors with the built-in color picker, and rename a category (with the pencil button, or by double-clicking it in the legend) to change it everywhere it is used. The categories list uses two columns when the drawer is wide enough, to save space. The Controls tab also has animated keyboard LED effects, with RGB Off as the default; the animated patterns can use a rainbow, one color, or several colors you choose.

![Color picker](docs/screenshots/06-color-picker.png)
> *The built-in color picker open over the legend categories list.*

### Background image and matching legend colors
Upload a picture on the Controls tab to use as the page background, with a **Fit BG Image** Cover / Contain slider toggle and two Dim sliders, one for dark mode and one for light mode, side by side, to keep text readable. Each mode keeps its own dim, so an undimmed dark theme and a fully dimmed light theme stay as you set them when you switch. Switch the **BG** Off / On toggle, just left of Remove, to hide the picture without losing it, and On to bring it back. Turn on **Set legend colors from the image** and Super Keymap finds the picture's main colors, one per color family, and gives the legend vibrant versions of them. You choose how many colors to sample (default 8). A gradient counts as one color, a single-color picture gets lighter and darker versions of it, and any color you set yourself stays pinned.

![Background image](docs/screenshots/10-background.png)
> *The Controls tab Background image section with the thumbnail, Dim slider and sampled color strip, next to the keyboard over a background picture with matching legend colors.*

### Hex pattern
A faint honeycomb of hexagons, 40 px wide by default, sits over the page background and any background image. Change the line color and opacity (the color picker has an opacity slider here), resize the hexagons from 20 to 120 px, set the line thickness from 0.5 to 6 px, or switch it off. Dark mode and light mode each keep their own hex pattern settings. By default the lines are white in dark mode and black in light mode.

![Hex pattern](docs/screenshots/11-hex-pattern.png)
> *The page background with the hex pattern, and the Controls tab Hex pattern section showing the line color swatch and thickness slider.*

### Print diagram
The top of the Controls tab has **Print color** and **Print B&W** buttons beside the help icon. Hold the pointer over either one to see what it prints. Either one opens the print dialog with the keyboard diagram, its legend and the note for the current game, tab and layer on a single landscape page with a white background and a title line. Every layer's bindings (plain, Shift, Ctrl, Alt and their combinations) print in full-strength text, instead of dimming the ones that are not active. With Combine modes on, a row under the legend lists each mode's number and tab name, so the superscript numbers can be read. If a key's text would be cut off, the printout makes that row of keys taller and scales the page to fit, so nothing is clipped. In black and white, each legend category gets its own pattern (solid, stripes, dots and so on), shown in the legend and as a bar along the bottom of each key. Choose Save as PDF in the print dialog to keep a file. The print dialog opens from a small separate window titled with the game's name, so every print suggests the right file name. Allow pop-ups for the page, and close that window when you are done.

### Keyboard size
The Controls tab has a **Keyboard size** section with sliders for key width, key height, the gap between keys, the gap between the main keys and the arrow keys, and the gap between the arrow keys and the number pad. Each shows its value, and a line below names the game and reports the resulting keyboard size and all five values. Each slider also has a number box for typing an exact value, and a **Paste values** box applies a whole set at once from that line (or five plain numbers); **Copy** copies the current game's values. **The size is remembered for each game**, so a busy game can have big keys and a simple one a smaller keyboard. Taller keys leave room for more text, and the printed diagram uses the same sizes. **Reset** gives the game the default size, **Use as default** makes the current sizes the default for games with no size of their own, and **Original size** returns to the original proportions.

### Key text size
The Controls tab has a **Key text size** section for the text inside the keys. **Fixed** uses one size for every key, set with a slider or a number box whose up and down arrows move it by 1. **Fit all** finds the biggest single size at which the key with the most text still fits, so a lot of text means smaller text everywhere and little text means bigger text. **Fit each** gives every key the biggest size that fits its own text. In the two fit modes the slider sets the largest size allowed, and a note under it names the key that decided the size. The text updates as you edit, and the printed diagram uses the same sizes.

### Notes background
The Controls tab has a **Notes background** section that sets a color and opacity behind the note text under the keyboard, so it stays readable over any background image or theme. Choose a color and opacity with the swatch, use **Dark** or **Light** for a quick choice, or **None** to remove it. Dark mode and light mode each keep their own notes background.

### Search highlight
The Controls tab has a **Search highlight** section that sets how keys matching a search (or a Shift+clicked legend block) look: the background color and opacity, the outline color, the text color, **Bold** and **Italic** (each an Off / On toggle), and how far the other keys fade. A sample key shows the result, and **Reset** returns to the default yellow with a red outline. The mouse view uses the same background, outline, bold and italic.

### Themes
The Themes section has a **Seasonal** category, whose gentle animated effects follow the calendar, and a **Styles** category. Holiday themes run for the week leading up to the holiday, and season themes run for the season: falling snow in winter, petals in spring, fireflies in summer, leaves in autumn, a flickering fire glow for Halloween, plus Christmas, New Year's, Valentine's Day, St. Patrick's Day, Easter, Independence Day and Thanksgiving. Turn them on or off, skip individual themes, set the amount, show them behind the keyboard and drawers instead of over them (otherwise the drawers sit behind the effects too), or click any theme's name to show it whatever the date. The Styles category holds eleven more themes: Bladerunner (dark and dilapidated), Cyberpunk, Monochrome Orange, Green, Blue and Red, Neon Nights, Retro Sun (a classic synthwave sunset with a striped yellow, orange and neon pink sun, a glowing horizon and a moving pink grid), Fantasy, Sci-Fi and Matrix (green digital rain). Each theme also has an optional animated 16-bit pixel-art scene to use as the page background. Dates assume the northern hemisphere and US holidays.

![Themes](docs/screenshots/12-seasonal-themes.png)
> *The keyboard with falling snow over it, and the Controls tab Themes section listing each theme with its dates.*

![Pixel-art scenes](docs/screenshots/13-pixel-scenes.png)
> *A pixel-art scene behind the keyboard, such as the Halloween haunted house with a flickering orange glow and flying bats.*

### Old monitor (CRT)
Turn the whole app into a single-color monitor. **CRT Green** and **CRT Orange** presets switch on the monochrome monitor in one click, and you can fine-tune the color, intensity, brightness and contrast, and choose whether it sits in front of everything (the whole app) or behind the keyboard and menus. **Scan lines** add the thin horizontal lines of a tube screen, with adjustable color, opacity, spacing, thickness and layer. The lines can **flicker** like signal interference (or fade in and out smoothly), and a glowing band can sweep down the screen, both with adjustable speed, depth and size. **Vertical hold** effects add creeping scan lines, a rolling dark bar and occasional slips of the whole screen, all adjustable. A **glass reflection** adds a glare, a faint window reflection, darkened edges and rounded corners. **Burn-in** leaves a faint ghost of any picture you choose (its white or see-through parts) on the screen, with adjustable color, opacity, position, size, blur and layer. **Round tube** bows the whole picture like the curved glass of a tube monitor, with an adjustable amount (it bends the picture in Chrome and Edge, draws a curved frame in browsers that cannot bend the page, such as Safari, and does both in Firefox).

### Built-in manual and tutorial
The Manual tab has a floating contents box that you can drag anywhere and collapse out of the way (it stays where you put it), sections you can collapse or expand by clicking their headings, with **Expand all** and **Collapse all** buttons at the top, search, adjustable text size and a Markdown editor, so you can add your own notes. A guided tutorial walks first-time users through the app and can be replayed at any time.

### Help on every control
Small **i** icons sit beside the section titles and buttons in the Controls, Bindings and Games tabs, and beside the search box, Undo and Redo, Hide keyboard, Combine modes and the tabs. Hold the pointer over one, or click it, to see help for just that control, instead of one long list for the whole tab. The larger **i** at the top of each tab gives a short overview. Help windows can be moved, resized, locked open and set to a larger text size.

Every on/off setting is a slider toggle with Off on the left and On on the right, in the same style as the buttons: dark with a cyan block, matching the pressed look of a button. Choices with exactly two options, such as Fit BG Image (Cover or Contain), the Layer of each old monitor effect (In front or Behind), the flicker Style, Direction and the export type, use the same style with one option on each side. Related toggles share rows, and the Themes list and the game lists in the Export, Delete and Add windows use two columns when there is room, to save vertical space.

![Manual](docs/screenshots/07-manual.png)
> *The Manual tab with the contents list, search bar and text size buttons.*

![Tutorial](docs/screenshots/08-tutorial.png)
> *A tutorial step with the rest of the page dimmed, one area highlighted and a description card.*

### Light and dark themes
The page, the left drawer and the mouse drawer each have their own dark or light setting. The app starts in dark mode.

![Light theme](docs/screenshots/09-light-theme.png)
> *The app in light mode with a dark drawer, showing that themes are set separately.*

## Getting started

1. Download or clone this repository.
2. Open `keymap.html` in a modern browser (Chrome, Edge, Firefox or Safari).
3. Load your games from `bindings.zip` (the start window opens by itself; see Download above), then open the left drawer with the button on the left edge, choose a game on the **Games** tab and start clicking keys.

The first time you open it, Super Keymap offers a short tutorial.

## Saving, backing up and sharing

- Changes save automatically in your browser on that device. Clearing the browser's site data erases them.
- **Export Settings (JSON)** saves everything you can edit to `keymap-settings.json`, plus your background image as a separate `keymap-background.jpg`. **Import Settings (JSON)** restores it and replaces the current settings. Select both files together to bring the background back too.
- **Export Game (JSON)** saves only the games you pick, either as one combined zip (`keymap-games.zip`) holding a JSON file per game, or as separate files (`keymap-game-NAME.json`). Bring them in with **Add New Game (JSON)**, which accepts the zip or a single file and does not replace your other settings. To add several games at once, put their JSON files in one zip and add the zip, then choose which games to add.
- To share, send the settings file. Others can import it to copy your whole setup, or use **Add New Game (JSON)** to take only the games they want.

## Privacy and safety

Super Keymap runs entirely in your browser and makes no network requests. All text fields are treated as plain text, the manual's Markdown cannot run code, and the page carries a content security policy that blocks outside resources and connections. If you share the app itself, publish a checksum (`sha256sum keymap.html`) so others can confirm they have the original.

## Project files

| File | Purpose |
|---|---|
| `keymap.html` | The whole app |
| `README.md` | This file |
| `CHANGELOG.md` | Version history |
| `docs/screenshots/` | Screenshots used by this README |

## Documentation policy

The in-app Manual, the tutorial, the mouse diagrams, this README and the changelog are kept in line with the app. They are updated with each change, or in a batch after several small changes when that is more practical. Every release gets a new entry in `CHANGELOG.md`.

## License

No license has been chosen yet.

## Scanning the file for viruses and malware

To scan `keymap.html` (or `bindings.zip`) for viruses and malware, you can upload it to a free service such as:

- [VirusTotal](https://www.virustotal.com/gui/home/upload) checks a file against dozens of antivirus engines. Files you upload are shared with its security community.
- [MetaDefender Cloud](https://metadefender.com/) scans a file with 20 or more antivirus engines.
- [Hybrid Analysis](https://hybrid-analysis.com/) runs a file in a sandbox and reports what it does. It is free, with upload limits.

A clean result is good evidence, not a guarantee: scanners look for known malware and suspicious behavior, and cannot judge whether code does only what it says. For that reason, the pinned note near the top of this page also suggests asking someone you trust to read the code.
