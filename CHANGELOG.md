# Changelog

All notable changes to Keymap are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project uses [Semantic Versioning](https://semver.org/).

## [0.5.0] - 2026-12-23

### Added
- **Hexagon size** slider in the Hex pattern section, from 20 to 120 px (default 40), with a 40 button to reset. The size is saved and included in Export Settings.
- Manual, help popover and README updated.

## [0.4.0] - 2026-12-23

### Added
- **Hex pattern** over the page background and background image: a honeycomb of 40 px wide hexagons, faint by default. New Hex pattern section on the Controls tab with a show/hide toggle, line color swatch, Auto button (white lines in dark mode, black in light mode) and line thickness from 0.5 to 6 px. Settings are saved and included in Export Settings.
- **Opacity slider** in the color picker. It appears where a color can be see-through (the hex line color). Legend colors stay solid, so their picker has no slider.
- Manual, help popover and tutorial text updated.

## [0.3.0] - 2026-12-23

### Added
- Rename any game from the Games list: hover over a pill and click the blue pencil badge. Works for built-in and added games, rejects duplicate names, and renaming a built-in game back to its original name restores it. Names are saved and included in Export Settings.
- Manual, help popover and tutorial text updated.

## [0.2.1] - 2026-12-23

### Changed
- Renamed the built-in game "X4 Default" to "X4: Foundations" (game list, title and manual).

## [0.2.0] - 2026-12-23

### Added
- **Background image** section on the Controls tab: upload or drop a JPG, PNG, WebP or GIF to show behind the page, with Fit (Cover/Contain), a Dim slider, thumbnail and Remove. Images are shrunk to 1920px and stored as JPEG in the browser.
- **Set legend colors from the image** toggle (on by default) with **Colors to sample** (default 8, range 2 to 20). It finds the image's main hue families, counts a gradient as one color, and gives the legend vibrant versions tuned for dark or light mode.
- If the image has fewer distinct colors than needed, the remaining colors are lighter, darker and shifted versions of the dominant ones. Mostly gray images get evenly spaced colors.
- When there are more categories than the sample number, more colors are sampled. Fewer categories use only the most dominant colors. A strip shows the sampled colors.
- Recoloring a category while the toggle is on pins it (pin icon to release). Turning the toggle off restores the earlier legend colors. Colors recalculate on image, number, category and theme changes.
- Export Settings saves the background as a separate `keymap-background.jpg`. Import accepts the settings file and image selected together.
- Manual, help popovers, tutorial text and README updated.

## [0.1.0] - 2026-12-23

First tracked release. Keymap is a single-file web app (`keymap.html`) with no dependencies, no network access and no install step.

### Keyboard display
- Full keyboard rendering with per-key bindings shown on each key, colored by legend category.
- Modifier-aware display: holding Shift, Ctrl or Alt shows that layer. The matching binding lights up and moves to the top of the key, and Shift changes letters and symbols to their shifted form.
- Combo labels `SH:`, `CTR:` and `ALT:`. Keys with a shifted symbol show that symbol on the Shift line.
- Click a key to open an editable popover with an Add combo row (Ctrl, Shift and Alt combinations). Popovers can be locked in view, dragged and closed with Esc.
- Keys receive the Misc category when they get their first binding.
- Search field that finds keys by name or action, with per-tab match counts.
- Editable note under the keyboard for each tab, any length, with the default text restorable.
- Game title shown to the right of the search field and in the browser tab title.
- Keyboard LED effects: RGB Off (default, legend colors) plus four animated modes, with speed and darkest/brightest controls.

### Tabs (game modes)
- Per-game tabs that can be added (copy or blank), renamed by double-click and removed. Tabs wrap after three.
- Each game keeps its own tabs, bindings and notes.

### Games
- Built-in presets for X4 and nine other games, including Star Wars: X-Wing Alliance and Squadrons.
- **Add New Game (JSON):** adds one game from a file by drag and drop or file chooser. A settings file shows a picker to choose which games to add. Legend categories and mouse rows in the file are merged in. Duplicate names get a number.
- **Delete Game:** remove a game from a red hover button on its pill or from a dropdown dialog. Built-in games are hidden and can be brought back with **Restore Removed Games**. The last game cannot be removed.
- **Reset this game** and **Reset all edits**.

### Left drawer
- Tabs: Controls, Bindings, Games and Manual. Resizable by dragging its edge, closes on outside click, remembers its width, and shows a "Click for options" hover hint on its button.
- Own light/dark theme, separate from the page.
- Collapsible sections that remember their state. The Games page keeps its Data area pinned in view.

### Bindings tab
- Table with one row per key and a column per modifier layer: All, None, Shift, Ctrl, Ctrl+Shift, Alt and More (Shift+Alt, Ctrl+Alt, Ctrl+Shift+Alt), with binding counts.
- Group by key type, legend category or none, with **Collapse all** and **Expand all**.
- Filter box, show/hide unbound keys and a per-key category dropdown.

### Mouse bindings
- Presets: Standard 5-button, Logitech G604, Logitech G502 HERO, Razer Naga V2 Pro and Custom (up to 40 extra buttons).
- Add, rename and remove button rows. Removing leaves an Undo gap so the list does not shift under the cursor.
- Same modifier columns as keyboard bindings. Mouse layout is shared across games and tabs, and bindings of removed rows are kept.

### Mouse drawer (right drawer)
- Two drawings shown together: the mouse from above and the thumb side with its button panel.
- Numbered dots with leader lines and callouts for every defined button. Click a callout to edit its binding.
- Layer selector (None through Ctrl+Shift+Alt). Holding Shift, Ctrl or Alt previews that layer.
- Mouse preset dropdown, **+ Add button** and **Reset positions**.
- Drag a dot between the two drawings to place a button at its real position. Positions are saved.
- Own light/dark theme, resizable, with the same hover hint on its button.

### Legend and colors
- Editable legend categories: add, remove and recolor, with colors applied everywhere.
- Built-in color picker with a saturation/brightness square, hue slider, hex field and preset swatches, used in place of the system picker.

### Manual
- In-app manual in the left drawer with a contents list, a Top link on every heading and a search that jumps to the next or previous match without filtering the text.
- Adjustable text size (70% to 200%, default 140%).
- Editable in Markdown with a View/Edit toggle and a toolbar. The contents list follows the headings in order. Changes are saved and exported, and the manual can be reset to its default.

### Tutorial
- First-run prompt asking whether to view the tutorial, with a "Remember my selection" option.
- Guided tour that dims the page and highlights each area with a description. It can be replayed from the Controls tab.

### Themes and layout
- Dark by default. The page, left drawer and mouse drawer each have their own light/dark button, showing a sun in dark mode and a moon in light mode.

### Settings, backup and sharing
- Everything saves automatically in the browser.
- **Export Settings (JSON)** saves all editable data: games, bindings, notes, tabs, imported games, removed games, mouse rows and positions, legend, LED settings, manual, and view choices such as themes and drawer widths.
- **Import Settings (JSON)** restores a settings file after confirmation. Older files in the earlier `keyboard-map-settings` format are still accepted.

### Security
- All editable fields are treated as plain text, and imported values are type-checked.
- The manual renders from Markdown without raw HTML, so markup typed into it is shown as text.
- A content security policy blocks external resources, network connections, forms and frames.

### Project
- Git setup script (`setup_repo.sh`), README and this changelog.
