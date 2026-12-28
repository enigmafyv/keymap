# Changelog

> **Pinned note: how this app was made, and how to check it.** Super Keymap was "vibe coded" with the help of Perplexity, an AI assistant: the author described what the app should do and the AI wrote the code. It has been tested, but it has not been independently audited, so please check it yourself before you rely on it. The app is a single HTML file (`keymap.html`) that you can open in any text editor, and it is built to make no network requests of its own. To scan the file (or `bindings.zip`) for viruses and malware, you can upload it to a free service such as:
>
> - [VirusTotal](https://www.virustotal.com/gui/home/upload) checks a file against dozens of antivirus engines. Files you upload are shared with its security community.
> - [MetaDefender Cloud](https://metadefender.com/) scans a file with 20 or more antivirus engines.
> - [Hybrid Analysis](https://hybrid-analysis.com/) runs a file in a sandbox and reports what it does. It is free, with upload limits.
>
> A clean result is good evidence, not a guarantee: scanners look for known malware and suspicious behavior, and cannot judge whether code does only what it says. If you are unsure, do not use the app with anything you cannot afford to lose, and ask someone you trust to read the code.

All notable changes to Super Keymap are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

<!-- Add new bullets here, each ending with its update number in brackets, for example (v0.61.1). update_keymap.sh uses those tags to write commit messages, and a minor release renames this section to the new version. -->

- **A floating drawer now sits above the other buttons on the page.** The light/dark theme button no longer covers the close button when a floating options drawer or mouse drawer is moved to the top right. Key pop-ups and help pop-ups opened from a floating drawer still appear above it, and dialogs and the color picker are unchanged. Resizing a floating drawer by its bottom-right corner still works and keeps the drawer in place. Manual, tutorial and `docs/FEATURES.md` updated. (v0.82.3)

- **Fixed floating drawers on small screens.** On a short landscape screen (a phone turned sideways, or a small browser window), turning on the 16-bit themes could scroll the contents of a floating drawer up inside its frame, hiding the title bar, tabs and most of the settings, with no way to move or close it. The frame's own scrolling is now locked, a floating drawer always fits on the screen (its size and position adapt when the window changes and return to your choices when there is room), and on screens shorter than about 360 px, as well as narrower than about 760 px, the drawers dock automatically. A floating drawer is also never narrower than 360 px. (v0.82.2)

- **Fixed floating drawers growing while you resize the window.** Each resize added 4 px to a floating drawer's width and height, because its border was counted twice. Sizes now include the border, and only dragging the drawer's corner changes the size you saved. Manual and `docs/FEATURES.md` updated. (v0.82.2)

- **Brightness and glow intensity for the Modifier LEDs.** Under Modifier LEDs in Controls, two new sliders run from 0 to 255. **Brightness** (255 by default, the same look as before) dims a lit LED toward its off color; **Glow intensity** (128 by default, the usual glow) scales the glow from none to about double, and is unavailable while **Glow when on** is off. They apply to the Ctrl, Shift and Alt buttons, the floating bar and the marks on the keys, are remembered, and are included in Export Settings. Each has a small button that restores its default. Manual, help text and `docs/FEATURES.md` updated. (v0.82.1)

## [0.82.0] - 2026-12-27

- **Panel transparency.** A new **Panel transparency** section in Controls has sliders that make the keyboard and each drawer see-through, up to 90%, so the background, hex pattern and themes show behind them. **Keyboard and page** fades the keyboard plate, key faces, tabs, search box, buttons, legend, Modifier LEDs and the note; **Options drawer** and **Mouse drawer** fade those panels. Only fills fade: text, the colored key bars, the marks, boxes you type into, pop-ups and dialogs stay solid. (v0.82.0)

- **Separate values for dark and light, and a blur.** Each slider keeps its own value for dark and light mode and follows its panel's own theme button, and the label names the mode being edited. **Blur behind panels** (0 to 20 px) softens what shows through, and **Reset transparency** makes everything solid. The settings are saved and included in Export Settings. Printing is never see-through. (v0.82.0)

- **Print now fills the page.** Print color and Print B&W scale the keyboard diagram to the full width of a landscape page. When long bindings make the keys tall, the text shrinks to fit the page height instead of narrowing the whole diagram, and when the keyboard is short the key rows stretch to use the height. Manual, help text and `docs/FEATURES.md` updated. (v0.82.0)

## [0.81.0] - 2026-12-27

- **Modifier marks on the keys.** Each key now has three small slanted marks at the right end of its label row, in the order Ctrl, Shift, Alt (the same as the Modifier LEDs). Dark means nothing is assigned with that modifier on the key, dim means something is, and bright means that modifier is on, with the same glow as the Modifier LEDs. When a combination is assigned, the marks it involves are split into colored segments: the modifier alone uses the Modifier LED color, and Ctrl+Shift, Ctrl+Alt, Shift+Alt and Ctrl+Shift+Alt each have their own. (v0.81.0)

- **The keys show only the active layer.** The Shift, Ctrl and Alt bindings are kept out of sight until you hold the modifier, and the codes in front of them (such as CTR+SH:) are gone from the keyboard, so values are no longer pushed around. The key label now sits on the left instead of the middle (Shift still swaps it for the shifted symbol), and long labels such as PgDn get smaller to stay clear of the marks. (v0.81.0)

- **Mark colors and size are adjustable.** Under Modifier LEDs in Controls, pick the four combination colors and set the width and height of the marks, with a **Reset marks** button. The settings are saved and included in Export Settings. (v0.81.0)

- **Printing follows the new look.** Print color shows the marks in solid colors with a legend line. Print B&W has no marks: it prints every layer's binding on the key with a short code in front (C, S or A, for example C+S:) and a legend line. Print list is unchanged. Manual, help text, tutorial and `docs/FEATURES.md` updated. (v0.81.0)

## [0.80.0] - 2026-12-26

- **A list of Super Keymap's controls.** The Bindings tab has a new **Super Keymap controls** section below Mouse bindings that lists the app's keyboard shortcuts and mouse actions. It starts closed and is for reference only. (v0.80.0)

- **Ctrl+Alt+Page Up and Page Down switch tabs.** They move to the previous or next tab of the current game and wrap around at the ends. Page Up and Page Down alone still switch games. (v0.79.1)

## [0.79.0] - 2026-12-26

- **Symbol keys show their Shift line like other keys.** Number and punctuation keys no longer list the shifted symbol in the key's binding area when it has no binding. A filled Shift binding now starts with **SH:**, and Shift still switches the key's top label to the symbol. (v0.79.0)

- **Removed the temporary updater test.** The version line at the bottom of the Controls page shows only the app name and version again. (v0.78.12)

- **Removed the leftover shift-arrow symbol.** The single-key editor's title showed a shift arrow between a key and its shifted character (for example "1 / ⇧ !"). It now reads "1 / !". That was the last place the symbol appeared. (v0.78.10)

- **The Sort choice moved into the Keyboard bindings title bar.** It now takes the place of Collapse all / Expand all: with Group by **Key type** or **Legend category** you see Collapse all / Expand all, and with **None** you see **Sort** (QWERTY, A→Z, Z→A). The Group by row no longer changes size. Clicking them does not open or close the section, and the help icon stays at the far right. Manual, help text and `docs/FEATURES.md` updated. (v0.78.9)

- **Fixed the help icon drifting to the middle of the Keyboard bindings title bar.** With Group by **None** (when Collapse all / Expand all are hidden) the **i** icon now stays at the far right, next to the arrow, in every grouping. (v0.78.8)

- **Collapse all / Expand all only show when there are groups.** On the Bindings page they now appear only for Group by **Key type** and **Legend category**, and are hidden for **None**, where there is nothing to collapse. Manual, help text and `docs/FEATURES.md` updated. (v0.78.7)

- **Number-pad keys are named KP everywhere.** Number-pad keys now read **KP0** to **KP9**, **KP+**, **KP-**, **KP/**, **KP\***, **KP.**, **KP Enter** and **KP Num** on the keyboard, in the Bindings list (including the A→Z / Z→A sort), in Compare Games and in the key pop-ups, the same as the Print list already did, so they are no longer confused with the main-keyboard keys. In the filter box, `"7` now finds only the main 7, and `"kp7` or `"np7` finds the number-pad 7. Saved games are unaffected (key ids did not change). Manual, help text and `docs/FEATURES.md` updated. (v0.78.6)

- **Collapse all / Expand all moved into the Keyboard bindings heading.** They only affect the keyboard groups, so they now sit on the right of that section's title bar instead of in the Group by row. Clicking them does not open or close the section itself. Manual and `docs/FEATURES.md` updated. (v0.78.5)

- **Bindings tab: Group by is now a row of buttons, and None can be sorted.** **Key type**, **Legend category** and **None** are buttons (the chosen one is highlighted) instead of a drop-down. With **None**, a **Sort** choice appears with **QWERTY** (keyboard order, as before), **A→Z** and **Z→A** (alphabetical by key name, with F2 before F10). The choices are remembered and saved with Export Settings. Manual, help popover and `docs/FEATURES.md` updated. (v0.78.4)

- **Compare Games has Undo and Redo.** Two buttons in the window's header (and on the minimized bar), plus Ctrl+Z and Ctrl+Y, step back and forward through everything you change in the window: toggles, typed values, moved values, tab pairing and the All Master / All Other buttons. Undoing every change counts as untouched, so closing the window then needs no confirmation. The app's own Undo and Redo are not affected. Manual, help popover and `docs/FEATURES.md` updated. (v0.78.3)

- **The Compare Games toggle has a single knob.** It was drawn as two arrow-labelled halves, which looked like two sliders. It is now one track with one knob, like the other sliders: the knob sits on the left to keep the master's value and on the right to take the other game's. Click anywhere on it to switch, or use the arrow keys, Space or Enter. The knob sits half-way and dims when you have edited the Result by hand. (v0.78.2)

- **The Compare Games slider is now a toggle like the others.** It uses the same styled toggle as the other two-way settings, with a left arrow for keeping the master and a right arrow for taking the other game, and the **Keep** column header has arrows around it to match. (The old three-position slider's middle "empty" spot is gone: edit the Result to leave a cell empty.) (v0.78.1)
- **Two-way toggles switch when you click anywhere on them.** Before, you had to click the side you wanted, and clicking the side that was already chosen did nothing. Now a click on either side flips the toggle, in Compare Games and in the other two-choice toggles (such as Cover/Contain, In front/Behind and One zip/Separate files). The On/Off switches already worked this way, and the three-choice selectors (such as Fixed/Fit all/Fit each) still select the side you click. (v0.78.1)

## [0.78.0] - 2026-12-26

### Added
- **Compare Games.** A new button in the Game files group on the Games tab opens a side-by-side merge of two loaded games. Pick a Master and an Other game; tabs are paired by name or by hand. Each row shows the master's value, a slider, the other game's value and an editable Result: slide left to keep the master, right to take the other game, or to the middle to leave it empty. Modifier buttons (each with a count of differences), Mouse and Names & notes views, highlighted differing words, All Master and All Other buttons and a search box help you work through a long list. A mover under the list moves or copies a value from any modifier, or from another key, into any modifier of the result. Minimize shrinks the window to a bar and shows the result on the keyboard. Apply updates the master in one Undo step, or saves a new game. Manual, help popover, `docs/FEATURES.md` and README updated.

### Removed
- **The intro splash no longer has a Skip button.** Clicking anywhere or pressing any key already closed it, so the button was extra. The manual and the Intro splash help no longer mention it. Pressing Tab still moves to the **Do not show this intro again** box.

## [0.77.0] - 2026-12-26

### Changed
- **The Games tab buttons now follow a File-menu order, with matching names.** The old Data list is split into three labelled groups. **Game files** holds **Blank Game Template** (the "new" step), **Import Games…**, **Export Games…** and **Delete Games…**; **Settings** holds **Import Settings…** and **Export Settings**; **Reset** holds **Reset this game** and **Reset all edits**. Add New Game is now **Import Games…**, so bringing games in and sending them out use the matching words Import and Export. A "…" marks only the buttons that open a dialog, and "(JSON)" is gone from the labels. The Import dialog's title, button (**Import**) and tick-list prompt use the same words. The help popovers, tutorial, How to load games walkthrough, manual, README and `docs/FEATURES.md` use the new names, and the button ids and what each button does are unchanged.

## [0.76.0] - 2026-12-26

### Added
- **Add New Game takes several files at once.** Choose or drop more than one JSON file, or a zip, or press **Choose a folder**, and tick the games to add. A single file still fills in its name from the file. This is now the one way to bring games in from the Games tab.
- **A "Start with my last games" switch on the Games tab.** It turns the start window off (the app opens straight to the games you had last time) and back on, in the place where the Open games button used to be. It is the same setting as **Always use my last session** in the start window.

### Changed
- **Open games and Add New Game are no longer two ways to do the same thing.** The **Open games…** button at the top of the Games tab is gone; use **Add New Game (JSON)…** at the bottom, which adds games without replacing the ones you have. The start window still opens when the app starts, and the **Open games** button still shows on the empty keyboard. The help popovers, the How to load games walkthrough, the tutorial and the manual describe the change.
- **Help icons sit on the corner of their button.** The small **i** help icons that used to sit beside a button, with a gap that made them look like they belonged to the next button, now overlap the top-right corner of the control they explain: How to load games, Reorder, the Export, Import, Add New Game, Blank Game Template, Export Game and Delete Games buttons, the Controls filter box, and Clear, Redo, Hide keyboard, + Tab and Combine modes above the keyboard. An icon only moves there when it would cover no words and would not be cut off by the edge of a panel. Otherwise, or if the layout changes (a narrow window or drawer, for example), it stays beside its button as before. The manual's note on the help icons says so.

### Removed
- **The help icon beside the Data header** on the Games tab. Each button in the Data section already has its own icon.

## [0.75.0] - 2026-12-25

### Added
- **The legend row has a help icon.** A small **i** at the right end of the legend row under the keyboard now explains what the legend is and how to use it: click a block to recolor its category, Shift+click to highlight its keys (Shift+click more blocks to add them, or one again to remove it), and double-click to rename the category, plus what the mode numbers on a block mean with Combine modes on. The icon is hidden in printouts. The tutorial's Legend step, the manual and the overview help popover mention it.
- **The floating Ctrl / Shift / Alt bar can be tucked away.** On narrow screens and touch devices the floating bar now has a small handle above it. Tap the handle to slide the bar down off the bottom edge, leaving only the handle in view (so it is still reachable but not in the way, like the drawer handles), and tap it again to bring the bar back. A new **Tuck the floating bar away at the bottom edge** switch in Controls > Modifier LEDs does the same, and the existing **Show the floating Ctrl / Shift / Alt bar on narrow screens** switch still turns the bar off completely. The tucked state is remembered and saved with Export Settings, and the space reserved at the bottom of the page shrinks while the bar is tucked. The manual, the Modifier LEDs help and the tutorial describe it.
- **New: Print list.** A third print button, **Print list…**, next to Print color and Print B&W, prints every binding as `key = value` lines in three columns of faint gray, rounded boxes. Choose **By category** (one box per legend category, each headed by the category name and its color, with the mouse buttons in a final Mouse box), **A to Z by key** (a box for each letter, sorted by the key's name, so Ctrl+E sits with E) or **A to Z by value** (sorted by what the key does). Also choose Color or Black & white, Portrait or Landscape, All tabs (each line then carries its mode number) and whether to include mouse buttons; every layer with a binding gets its own line, and keys on the number pad are named KP0 to KP9, KP+, KP-, KP*, KP/, KP., KP Enter and KP Num so they are not mistaken for the top-row keys. The boxes are packed together to save space, and the text shrinks, down to about 5 points, to keep the list on one page; a larger list continues on a second page, and a box that must split carries on in the next column marked *(continued)* under its heading. Your choices are remembered and saved with Export Settings. The manual, the help popover and the button's tooltip describe it.

### Changed
- **Reorder moved next to the tabs.** The **Reorder** button above the keyboard now sits right after the tabs and to the left of **Combine modes**, instead of at the far right end of the row. The manual's description of the tab row says the same.
- **Expand all and Collapse all moved next to Edit.** In the manual, the two buttons now sit in the same row as the **Edit** button, on the right, instead of in the search row. They are hidden while you edit the manual, as before.
- **The Tabs help icon sits beside + Tab.** It used to be at the far right of the tab row, away from the button it describes. It now sits just to the right of **+ Tab**, at the left end of the row, and still opens the help for tabs.
- **Help popovers no longer say where their button is.** Because each popover opens right beside the item it describes, wording about position is gone: the Combine modes popover no longer says "(beside + Tab, for games with two or more tabs)", and Undo and Redo, Hide keyboard, the Background image BG toggle, the Data section, Open games, the section Expand all and Collapse all buttons, the Keyboard LED colors and the lists of icons in the Keyboard, Bindings and Games popovers lost similar phrases such as "next to the search box", "left of Remove" and "at the top". The manual's Themes entry now correctly says the Styles category has eleven themes.

### Fixed
- **Shift+clicking a legend category no longer highlights text.** Shift+click is also the browser's way of extending a text selection, so highlighting a category of keys could also select the text between your last click and the legend. The legend now stops that selection change when Shift is held. Shift+click still highlights the category as before, a plain click still changes its color, and you can still select and copy text everywhere else.
- **The See-through slider shows its effect.** In a floating drawer (and the floating mouse drawer), the panel always turned solid while the pointer was over it, and the slider is on the panel, so moving the slider seemed to do nothing. Now the panel shows the chosen see-through level while you drag the slider (or use the arrow keys on it), and for a moment after, then turns solid again while the pointer stays on it and fades whenever the pointer is away.
- **Clicking a help icon locks its popover again.** A help popover opens unlocked, whether you hover over its **i** icon or click it. While it is open, click the icon again to lock it (the lock button turns amber), and click the icon once more to unlock it. The lock button in the title bar still does the same.

## [0.72.0] - 2026-12-25

### Added
- **The manual's sections collapse, and its contents box floats.** Click any heading in the manual to collapse or expand that section (a collapsed section hides everything under its heading, including smaller headings), or use the new **Expand all** and **Collapse all** buttons beside the search box. Following a contents link or a search match opens the sections it needs, and your collapsed sections are remembered. The **Contents** box now floats over the manual instead of scrolling away: drag its title bar to put it anywhere, and it stays there (it is kept inside the manual, even when the drawer is resized). Click the title to collapse it to just the title, and press the **↺** button to send it back to the top right corner. The position and collapsed sections are saved with Export Settings.
- **Choose a topic in the tutorial.** **▶ Tutorial** now opens a contents list, styled like the manual's, instead of starting straight away. Click **Everything** for the whole tour (23 steps), or click one topic to see only the steps that belong to it: Searching; Modes, tabs and modifiers; Undo, redo and hiding the keyboard; The keyboard, legend and notes; The options drawer; Bindings tab; Games, saving and sharing; The manual; or The mouse view. The card names the topic you are in, and a new **Contents** button on every card brings the list back so you can switch topic. The first-visit offer still runs the whole tour.
- **New theme: Retro Sun.** A classic synthwave sunset in the Styles category, next to the monochrome themes: a big sun striped with yellow at the top, orange in the middle and neon pink at the bottom, with its stripes slowly sliding down, a glowing horizon, twinkling stars and a moving neon pink grid. It follows the usual theme settings (on or off, amount, in front of or behind the keyboard, light or dark mode), and has its own 16-bit pixel-art scene for the **Pixel-art scene background** option. The manual and README list it.

### Changed
- **The README is shorter, and the detail has its own document.** The README now has the pinned note, the download links, all the screenshots (in a two-column gallery), a short summary of what the app does, getting started, a brief note on saving and sharing, privacy and safety, the project files and the virus-scan tips. Everything it used to say about each feature, the saving and sharing details, and the documentation policy moved, word for word, into a new guide at `docs/FEATURES.md`, which the README links to from each summary line.

### Fixed
- **Help popovers open unlocked, and the lock shows.** Opening a help popover (by hovering or clicking its **i** icon) no longer locks it: it opens unlocked and closes when the pointer moves away, until you press its lock button. The lock button turns amber while a help popover is locked (and the same for key popovers), so you can see the state at a glance.
- **The title bar buttons stay put when you enlarge the text.** The **A−**, percentage, **A+**, lock and close buttons now stay in one row at the top at their normal size, however large the text is set, instead of wrapping onto the next row and pushing the close button out of view. A long title is shortened with an ellipsis, and a help popover is never narrower than its buttons need (250 pixels, or the width of a small screen).

## [0.71.0] - 2026-12-25

### Added
- **Key text size options.** A new **Key text size** section in the Controls tab sets the size of the bindings text inside the keys. **Fixed** uses one size for every key, set with a slider or a number box whose up and down arrows move it by 1 (6 to 28 pixels; the original size is 10.5). **Fit all** finds the biggest single size at which the key with the most text still fits and uses it for every key, so a lot of text means smaller text everywhere and little text means bigger text. **Fit each** gives every key the biggest size that fits its own text. In the two fit modes the slider becomes **Largest text size** (18 pixels at first), and a note under it says what was chosen, including which key set the size. The text updates as you edit, change the key size or switch tabs. The choices are saved with Export Settings, and the section has its own help icon.
- **You can set how search highlights look.** A new **Search highlight** section sets the highlight's **Background** color (with its opacity in the picker), the **Outline** color around the key, and the **Text** color, switches **Bold** and **Italic** text On or Off, and sets how far keys that do not match fade (0 to 90%). A sample key shows the result, and **Reset** returns to the default yellow with a red outline. It applies to search results and Shift+clicked legend blocks, and the mouse view uses the same background, outline, bold and italic.

### Changed
- **Legend categories run in two columns** when the drawer is wide enough (one column when it is narrow), so the list takes about half the height. The None row stays full width, and dragging a category works across both columns.
- **Drawers sit behind the theme effects.** With **Show behind the keyboard and drawers** turned off, the animated theme effects now fall over the drawers as well as the keyboard. Key popovers, the drawer tabs and dialogs stay on top, and clicks still pass through.

## [0.70.0] - 2026-12-25

### Added
- **Every on/off setting is now an Off | On slider toggle.** The checkboxes for settings (in Controls, Games, the keyboard page, the start window and the intro) are replaced by a small slider with **Off** on the left and **On** on the right, styled like the drawer's buttons: a dark track with a cyan block, the same look as a pressed button, and a grey block when Off. They sit where the checkbox was, work from the label or the toggle (and Space), grey out when their setting is unavailable, and have a light-drawer version. The seasonal theme list uses them too, to choose which themes Automatic may use. The lists of games you tick in the Export, Delete and Add windows stay as tick boxes.
- **Two-way choices are slider toggles too.** **Fit BG Image** (Cover or Contain), the **Layer** of each old monitor effect (In front or Behind), the scan-line flicker **Style** (Interference or Smooth pulse), the vertical hold **Direction** (Up or Down) and the **export type** (One zip or Separate files) share the same style with one option on each side, and sit beside a related control to save vertical space. Click either word, or press the arrow keys. The full wording is in each toggle's tooltip.
- **Two-column layouts to save height.** The Themes list, the paired switches in Themes and Modifier LEDs, and the game lists in the Export, Delete and Add windows use two columns when there is room, and one column on a narrow drawer. The Intro splash switch and its Preview button share a row.
- **The background image can be hidden without losing it.** A **BG** Off / On toggle just left of **Remove** hides the picture you uploaded and brings it back. The picture, its Fit and Dim settings, and the legend colors taken from it are kept, and the section title shows "Hidden" while it is off. Uploading a new picture turns it back on.

### Changed
- The **Fit** control is now labeled **Fit BG Image** and sits just left of the BG toggle.

## [0.69.0] - 2026-12-25

### Changed
- **The background image toggle is now a button.** In the Background image section, the **Show the background image** checkbox is replaced by a **BG On / BG Off** button just left of **Remove**. It shows the current state, is highlighted while the image is showing, and works the same way: the picture, its Fit and Dim settings and the legend colors taken from it are all kept while it is off.

## [0.68.0] - 2026-12-25

### Added
- **Help for each control, instead of one long list.** The big help windows on the Controls, Bindings, Games and keyboard pages used to list everything in one block. Now each section title, button and control has its own small **i** icon (beside the Keyboard LED, Background image, Hex pattern, Modifier LEDs, Intro splash, Themes, Legend categories, Notes background, Keyboard size and Old monitor sections; Print color and Print B&W; the settings filter and section controls; Key combos, Group by and the keyboard and mouse bindings sections; the Games list, Open games, How to load games, ordering and renaming, and the Export Settings, Import Settings, Add New Game, Blank Game Template, Export Game and Delete Games buttons; and the search box, Undo and Redo, Hide keyboard, Combine modes and the tabs). Hold the pointer over one, or click it, to see help for just that item. The larger **i** at the top of each tab is now a short overview. Clicking a section's icon no longer opens or closes the section, and the settings filter ignores the icons.
- **The background image can be hidden without losing it.** A new **Show the background image** checkbox in the Background image section hides the picture you uploaded and brings it back when you tick it again. The picture, its Fit and Dim settings, and the legend colors taken from it are all kept, and the section title shows "Hidden" while it is off. Uploading a new picture turns it back on, and the setting is saved with Export Settings.

## [0.67.0] - 2026-12-25

### Added
- **Dark mode and light mode now keep their own background dim, notes background and hex pattern.** The Background image section has two **Dim** sliders side by side, **Dark mode** and **Light mode**, and the outlined one is the one in use now, so an undimmed dark theme and a fully dimmed light theme stay as you set them when you switch the page theme. The Notes background (color and opacity, including the Dark, Light and None quick choices) and the Hex pattern (on or off, color and opacity, size and thickness) are also stored once for each mode, and switching the theme brings back the ones you set for it. Your existing settings are copied to both modes, so nothing looks different until you change one, and settings files from earlier versions load the same way. The settings are saved with Export Settings.
- **The None category can be recolored and renamed, and it is listed in Legend categories.** A last row in the Legend categories list, marked "no category", shows the color of keys and layers that have no category. Change the color with its swatch, or rename it with the pencil or by double-clicking its name: the new name appears in every category dropdown (Bindings tab, key popovers and the mouse drawer) while the saved games keep working. It cannot be removed or reordered, and **Reset legend** puts back the gray color and the name None. The color and name are saved with Export Settings.

### Changed
- **The intro splash's "About the app" text is updated.** The old description ended with "it all works offline in one file", which stopped being true once the games moved into separate files. The paragraph now mentions floating panels and printable diagrams and says that games load from separate files, and the "1 PLAYER" panel has a bulleted list of features (background images, modifier LEDs, seasonal themes, color patterns on keys, adjustable key sizes, export and import of settings, the built-in manual and tutorial, and reopening your last session).

### Fixed
- **The None color now shows on the mouse page.** Mouse buttons with no category (the callout number, dot, line and edge in the mouse drawer, and the row and dropdown colors in the Mouse bindings table) used a fixed blue and ignored the color you set for None in Legend categories. They now follow it, and change as soon as you pick a new color. Until you change it, buttons with no category show the default gray of None instead of blue.

## [0.66.0] - 2026-12-25

### Added
- **The drawers can float, and the left drawer can dock on the right.** A new position button in each drawer's header (next to the padlock) cycles the left drawer through **docked on the left** (as before), **floating** and **docked on the right**, and the mouse drawer through **docked on the right** and **floating**. A floating drawer is a window: drag its blue title bar to move it (the mouse drawer's header is its handle), drag its bottom-right corner to resize it, and use **See-through** to fade it while the pointer is away, so you can work on the keys behind it; it turns solid again when you point at it or use it. A floating drawer stays open while you click the keyboard, and closes with its ✕ or the ☰ / mouse button. Docked on the right, the left drawer sits next to the mouse drawer, with its tab and the mouse button stacked on the right edge, and its resize handle moves to its left edge. The position, size and see-through level are remembered and saved with Export Settings. On screens narrower than about 760 pixels the drawers stay docked. The manual, the tutorial (a new Move the drawer step) and the README describe it.

## [0.65.0] - 2026-12-25

### Added
- **Mouse buttons have categories, and the search and the legend highlight them.** Every mouse button can now have a category, and a different one for each key combo, just like a key. In the Bindings tab, each mouse row has a category dropdown under it for every column, and in the mouse drawer each callout has a dropdown for the layer being shown. The button's number, dot, line and callout edge take the category's color. Typing a binding into a button with no category gives it Misc, and the legend lists a category used only by the mouse. When you search (words, `cat:` searches or a quoted button such as `"rmb`) or Shift+click a block in the legend, the matching mouse buttons are outlined in red and the others fade, the same way the keys are highlighted, and the matches are counted on the tab. The Bindings tab's search, filter and `cat:` searches match mouse bindings and categories too. Categories are saved with each game, included in Export Game and Export Settings, and follow category renames. The blank game template now shows the category field for mouse buttons.
- **The Bindings tab's modifier buttons are titled "Key combos" and labeled the way you read them:** All combos, Key alone, Shift+key, Ctrl+key, Ctrl+Shift+key, Alt+key and More combos, with matching column headings.

### Changed
- The README now carries the pinned note about how the app was made, right after the app description, and the virus-scanning advice has its own section at the bottom.

## [0.64.0] - 2026-12-25

### Added
- **The Keyboard LED patterns can use one color or several colors you choose, not just a rainbow.** A new Colors choice in the Keyboard LED section sets what the four animated patterns use: **Rainbow** (the default, so existing setups look the same), **One color** (pick it with a swatch), or **Several colors** (set how many, from 2 to 12, and pick each one with its own swatch). With several colors, Wave, Center Ripple and Diagonal Cascade blend from one color to the next, and Breathing uses the next color on every breath. With one color, the patterns pulse that color's brightness, and Breathing fades it in and out. The Darkest and Brightest handles still control the fade, and 20% is fully dark. The section title shows the choice, for example "Wave, 3 colors, speed 1x". The colors are saved with Export Settings. The patterns are now named Wave and Breathing.
- **Each Controls section title shows its main setting**, in the same font as the title, for example "Old monitor (CRT) · Enabled", "Intro splash · Disabled", "Modifier LEDs · Red, glow", "Themes · Christmas", and for Keyboard size "key width 114%, key height 120%, key gap 4, main to arrows 7, arrows to 10-keys 7". The titles update as you change a setting or switch games, and the filter box searches them.
- **Modifier LEDs has quick color buttons** for red (the default), orange, yellow, green, cyan, blue, purple, pink and white. The swatch still opens the full color picker.

### Fixed
- The section arrows and hint added in 0.63.0 shared names with the Legend categories reorder feature, which could hide that section's up and down arrow buttons and its hint. Both features now work side by side.

## [0.63.0] - 2026-12-25

### Added
- **Controls sections can be dragged into your own order, and they start closed.** Drag a section's title to move it: a floating copy follows the pointer, the other sections fold up so they are easy to reach, a dashed outline shows where it will land, and Esc cancels. A plain click still opens or closes a section. **Reorder** adds up and down arrow buttons to every title (the way to move sections by touch), and **Reset order** restores the original order. Every section starts closed the first time, and the app remembers which sections you open or close on later visits. Your order is remembered and saved with Export Settings.
- **The Controls tab has a filter box and Expand all / Collapse all buttons.** They stay in view as you scroll. Type in **Filter settings** to show only the sections that mention what you typed (every word must match); the matching sections open on their own, the words are highlighted, and the list scrolls to the first match. Enter jumps to the next match and Shift+Enter to the previous one. Right-click the box to clear it. Starting the tutorial clears the filter.
- **Theme date ranges can be edited.** In the Themes section, the pencil beside each holiday sets how many days before and after it lasts, and the pencil beside each season sets the date it starts. **Reset** restores the defaults, and your dates are saved with Export Settings. The Themes title also shows the active theme, for example "Themes · Christmas".
- **Adding a game with a name that is already loaded offers to overwrite it.** A window asks whether to **Overwrite** (replace that game's tabs, bindings and notes, and your edits to it, keeping its place in the list), **Keep both** (add it with a number after the name, as before), **Skip** it, or **Cancel import**. When several games already exist, a tick box applies your answer to all of them.
- **"Always use my last session" on the Open your games window.** Tick it and the window is skipped on later loads; the app goes straight to your last games. Press Open games on the Games tab to see the window again and untick it.
- **The intro splash has a "Do not show this intro again" box**, the same setting as the switch in Controls. It works from the keyboard, and the 3-second auto-close pauses while you point at or focus the box.

### Changed
- Holiday themes now last until two days after the holiday (a week before to two days after by default). Christmas, for example, now shows Dec 19 - Dec 27.
- The tutorial tour's Search step says that right-clicking the search box clears it.

## [0.62.0] - 2026-12-25

### Added
- **`update_keymap.sh --update-keymaps` (or `-k`) prepares your keymaps every time.** It moves the keymaps you exported from the app (`keymap-game-*.json`, or a combined `keymap-games*.zip`) from the project folder into `bindings/`, matching each to its existing file by game id (a new game gets a new file); tidies every file so they all have the same layout (it drops the export timestamp and the mouse rows that are not needed, and keeps mouse rows only for games that use buttons outside the standard mouse); and validates every file in `bindings/`. The checks cover valid JSON, the file format, game name and id (each must be unique), tab ids and names, key ids that exist on the keyboard, modifier combinations, text bindings, categories that are not defined, and games with no bindings at all. Errors (red) stop the script before anything is committed; warnings (such as an unknown key id) are listed and do not. The exported originals are moved to `Archive/`. It can run on its own, with no update zip present, or together with an update; either way it runs before `bindings.zip` is built, so the release always contains the tidied files.

### Changed
- `update_keymap.sh` now only treats `keymap-X.Y.Z.zip` files as updates, so an exported `keymap-games.zip` is never mistaken for one.
- Update zips no longer contain the `bindings/` folder, so applying an update can never overwrite your own keymaps. Your `bindings/` folder in the project is the source for `bindings.zip`.

Nothing is rolled up in this entry, because v0.61.0 was the last release.

## [0.61.0] - 2026-12-25

### Changed
- **update_keymap.sh now asks before it commits, pushes and releases.** After it unpacks an update and builds the release zips, it shows the commit message it made from this changelog and waits while you test. Answer **y** to commit and push, **e** to edit the message first, or anything else to leave the update uncommitted (run `./update_keymap.sh --finish` later). The message lists every changelog bullet tagged with an update number for the versions since the last commit, so several tested updates in a row are all kept in the history, even if you only commit after the last one.
- **Releases are now only for minor versions.** For a new X.Y.0 version the script also asks whether to publish the GitHub release, attaching `release/keymap.zip` and `release/bindings.zip` and using that version's section of this changelog as the release notes (it needs the GitHub CLI, `gh`). Patch updates (X.Y.Z) are committed and pushed without a release; `--release` offers one anyway.
- New options: `--yes` (do not ask), `--no-git` (only unpack), `--finish` (only the commit, push and release questions) and `--release`. `--commit` still works and means `--yes`.
- **Changelog layout:** updates between releases now collect under **Unreleased**, each bullet tagged with its update number, and are rolled up into one entry when the next minor version is released. Nothing is rolled up in this entry, because v0.60.5 was the last release.

## [0.60.5] - 2026-12-25

### Fixed
- **Combine modes, + Tab and Reorder are readable on any background.** In light mode these three controls had no background of their own, so their dark text was hard to read over a dark background image. Each now sits on a solid-looking chip (a near-white one with dark text in light mode, a near-black one with light text in dark mode), so the text stays readable over any picture.

## [0.60.4] - 2026-12-25

### Fixed
- **How to load games now leaves the drawer where it was.** When the walkthrough ended (by finishing or skipping), the drawer jumped to the Controls tab. It now goes back to the tab you were on (such as Games) and reopens if it was open when you started. The main Tutorial behaves as before.

## [0.60.3] - 2026-12-25

### Changed
- **The page light/dark theme button now hides behind the mouse drawer** when it slides out, instead of floating on top of it. It comes back when the drawer closes.

## [0.60.2] - 2026-12-25

### Added
- **The version number on the Controls tab is now a link** to this changelog on GitHub. Manual updated.
- **A pinned note at the top of this changelog** says the app was vibe coded with the help of Perplexity and lists free sites where you can upload the code to have it scanned for viruses and malware.

### Fixed
- The version shown in the app (Controls tab) was out of date in the previous build, showing v0.59.2 instead of v0.60.1. It now matches the release.

## [0.60.1] - 2026-12-25

### Changed
- **Mode tabs now share one row as wide as the keyboard.** The row above the keyboard is exactly as wide as the keyboard (and follows it when you change the keyboard size). The tabs divide the space equally and stay on a single row for as many tabs as fit (about eight to nine at the default size), wrapping onto more rows only after that.
- **The + Tab button moved to the far left** of the row, before the tabs. Combine modes and Reorder sit at the right end. Manual updated.

## [0.60.0] - 2026-12-25

### Added
- **Move the mode tabs.** The tabs above the keyboard can now be dragged to a new spot, the same way as the game pills: a floating copy follows the pointer, a dashed placeholder shows where the tab will land and the others make room. Release to drop, or press Esc to cancel. A **Reorder** button beside Combine modes (shown when a game has two or more tabs) adds left and right arrow buttons to each tab, which also work on touch screens; press **Done** to finish. The new order is saved with the game, the Bindings tab's subtabs and the mode numbers with Combine modes follow it, and Undo takes a move back. Manual and help text updated.

## [0.59.1] - 2026-12-25

### Changed
- **Tutorial: Combine modes step now switches to a multi-mode game when it can.** If the game you are viewing has only one mode and another loaded game has several, the tour switches to the one with the most modes for that step (for example X4: Foundations), ticks Combine modes, explains this on the card, and switches back to your game when you leave the step, press Skip or press Esc. Only when no loaded game has several modes (or none is loaded) does it fall back to the temporary Example mode from 0.59.0. Nothing is saved either way, and your last-used game stays your last session. Manual updated.

## [0.59.0] - 2026-12-25

### Changed
- **The Tutorial's Combine modes step now works with any game.** Combine modes only exists for games with two or more modes, so with a one-mode game (or no game loaded) the step used to point at nothing. Now the tour adds a temporary **Example mode** to the current game (or two small example modes when there is nothing to show), ticks Combine modes so the numbered bindings are visible, and removes it all when you leave the step, skip, press Esc or finish. It is kept in memory only: nothing is saved, so your game, your edits and your last session are untouched.
- **Open games starts on the game with the most modes.** After you open several games, the one with the most modes (such as X4: Foundations, with three) is shown first instead of the first in the list. Pills stay in A to Z order. Manual updated.

## [0.58.3] - 2026-12-25

### Changed
- **Help popovers have more room between lines.** Items are spaced further apart with taller lines. Step-by-step instructions are now proper numbered lists with each step on its own indented line, starting with the **First time here?** steps in the Games help (previously "1) ... 2) ..." ran together in one paragraph).

## [0.58.2] - 2026-12-25

### Added
- **Resizable text in help popovers.** Each help (i) popover has **A-** and **A+** buttons in its title bar, with the current size between them. They change the text size of every help popover from 70% to 200% in steps of 10%. Click the percentage to return to 100%. The size is remembered and included in Export Settings, and the manual is updated.

## [0.58.1] - 2026-12-25

### Fixed
- **Help popovers no longer run off the bottom when moved.** Dragging a help (i) popover lower now shortens it so its bottom stays at the bottom of the window (its list scrolls inside), and dragging it back up gives it its full height again. Your chosen size is not changed by moving it. The same happens when the window is resized. It stays at least 120 pixels tall, and it cannot be dragged lower than that.

## [0.58.0] - 2026-12-25

### Added
- **Resizable help popovers.** Every help (i) popover can be resized by dragging its right edge (width), bottom edge (height) or bottom-right corner (both), like the drawer. Double-click an edge to restore the default size. Each popover remembers its own size, the size is included in Export Settings, and a popover still never grows larger than the window (a long one scrolls inside). The manual is updated.

## [0.57.1] - 2026-12-25

### Fixed
- **Help (i) popovers fit the window.** A long popover, such as the Games help, was taller than the screen and ran off the bottom. It is now never taller than the window, its title bar stays in view, and the list inside has its own scroll bar. It also shrinks or grows to match the window when you resize it while it is open, and stays on screen.

## [0.57.0] - 2026-12-25

### Changed
- **Games now come from JSON files instead of being built into the page.** The 11 built-in games are gone from `keymap.html` (it is about 30 KB smaller), and the same bindings now live in the `bindings` folder, one file per game, and in a `bindings.zip` attached to every release. Their ids are unchanged, so edits you made to a built-in game come back when you open its file. Files and folders are read inside your browser, so this works when you open `keymap.html` by double-clicking it, and the page still makes no network requests.
- Every time the page opens, a **start window** asks you to open your games. **Choose file(s)** takes one game file, several, or `bindings.zip`; **Choose folder** reads every game file in a folder (and its subfolders); files, folders and zips can also be dragged onto the window. A single game file opens at once; with several games a tick list appears with every game ticked and a **Select all / none** button. Opening games replaces the games you had, and your edits to a game are kept and come back when you open that game again.
- **Use last session** in the start window carries on with the games you had before, without choosing files again. **Skip for now** leaves the keyboard empty ("No game loaded", with the keyboard dimmed) and shows an **Open games** button beside the title, and your last session stays available. **Open games...** on the Games tab opens the same window at any time.
- Games keep a stable id from their file, so reopening a game finds your edits. Exported game files now include the game's id and note.
- Add New Game can read a folder too (**Choose a folder...**), and its tick list also has **Select all / none**.
- You can now remove every game. Removing a game removes your edits to it too; open the file again to bring it back. **Restore Removed Games** and **Select imported only** are gone, since no game is built in any more.
- The release now has a second file, `bindings.zip` (game files only). `release/keymap.zip` still holds only `keymap.html`, and `update_keymap.sh` builds both.

### Added
- **How to load games** walkthrough, on the Games tab, the start window and the empty keyboard. It uses the same step-by-step highlighting as the Tutorial, and shows where to download `bindings.zip` and how to open it. The Games help (**i**) button starts with a **First time here?** summary of the same steps.
- Manual, tutorial text and README updated for all of the above.

## [0.56.1] - 2026-12-25

### Changed
- **Manual revised** to cover every recent update, with these changes: a new description of the legend (click to recolor, double-click to rename, Shift+click to highlight a category) and of searching by category (section 2); per-layer category dropdowns in the key popover (section 3); mode chips and mode colors with Combine modes (section 4); layer categories in game files, the template, AI wording and exports (sections 5 to 7); the two-row Bindings table split into clear steps (section 8); a clean, step-by-step description of the print buttons (what is printed, every layer at full strength, color and black-and-white, the Modes row, PDF file names, pop-ups) and the per-game keyboard size defaults (section 12); the tab title (section 13); and new troubleshooting entries for stuck modifiers, gray keys, clipped text, blocked print windows, PDF names, the round tube bow and highlights (section 16). The Controls help popover also lists notes background, keyboard size, printing and the old monitor, and the Bindings help describes the two rows.

### Fixed
- Several manual entries added in earlier versions showed a literal "\n" between items. They now break lines normally.

## [0.56.0] - 2026-12-24

### Added
- **Search by category.** The search box above the keyboard now also matches category names (on any layer of the key, and in every mode when modes are combined), so typing `throttle` highlights every key with a Throttle binding as well as keys whose text contains the word. Start with `cat:` (for example `cat:throttle`) to match category names only. The Bindings tab filter and the tab match counts use the same matching.
- **Shift+click a legend block** to highlight every key in that category with the same highlight as a search. Shift+click more blocks to add them, Shift+click one again to remove it, and press **Clear** to remove them all. Legend highlights and a search add together. A plain click still opens the color picker and a double-click still renames. Manual and README updated.

## [0.55.1] - 2026-12-24

### Fixed
- The browser tab and title bar say **Super Keymap - <game title>** again (for example "Super Keymap - X4: Foundations"). They had been changed to the game's name alone to get good PDF file names, but Print color and Print B&W now print from their own window titled with the game's name, so the main page no longer has to give up its title. Only if you print with Ctrl+P or the browser's Print menu does the title briefly become the game's name, so the suggested PDF name is right, and it goes back a couple of seconds after the dialog closes.

## [0.55.0] - 2026-12-24

### Changed
- **Print color** and **Print B&W** now build the printout in a small separate window with the game's name as its title, and print from there. Browsers could remember or mis-read the file name when the same page was printed twice (the second print in a session suggested "keymap.html.pdf"); every print now starts from a fresh window, so the suggested PDF name is "<game name>.pdf" each time. The app itself returns to normal as soon as the printout is built, rather than waiting for the print dialog to close.
- The window needs pop-ups allowed for the page. If the browser blocks it, printing falls back to the old way (printing the page itself). In Chrome and Edge the window closes after printing, and in other browsers you close it yourself. Ctrl+P on the page itself still works, and it also suggests the game's name. Manual and README updated.

## [0.54.3] - 2026-12-24

### Fixed
- Some games still saved as "keymap.html.pdf". The previous version only put the game's name in the page title at the moment printing started, and browsers can read the title a moment later or earlier than that, which would explain why some prints worked and others did not (an older title containing a long dash may also have been rejected as a file name). The page title is now always just the game's name, for example "Minecraft" or "No Man's Sky (partial)", changed the moment you switch games, with dashes, colons and other symbols that cannot go in a file name replaced by spaces. It is settled long before any print, however you start it (the Print buttons, Ctrl+P or the browser menu), so the suggested file name is "<game name>.pdf". The browser tab now shows the game's name by itself.

## [0.54.2] - 2026-12-24

### Fixed
- Chrome cut a suggested PDF file name off at the first dash, so a game such as "Star Wars: X-Wing Alliance" lost everything after the "X". The game name used for the PDF file name now has dashes (hyphens, en dashes and em dashes), colons and other characters that file names cannot hold replaced by spaces, so it saves as "Star Wars X Wing Alliance.pdf".
- The game name is now put in the page title whenever the browser starts printing, including Ctrl+P and the browser's own Print menu, not just the two Print buttons, and the normal title returns a couple of seconds after the dialog closes. That also covers browsers that read the title a moment after the print dialog opens.
- I could not test Firefox, which chose "keymap.html.pdf" in the last version, so this may not fix it there. If it does not, the cause is in how Firefox names files saved from local pages, and it can be named in the Save dialog.

## [0.54.1] - 2026-12-24

### Fixed
- Saving a printout as a PDF now suggests the game's name as the file name (for example "X4 Foundations.pdf") instead of "keymap.html.pdf". Browsers take the suggested name from the page title, so Print color and Print B&W now set the title to the game's name (with characters that file names cannot hold, such as a colon, replaced by spaces) while the print dialog is open, then put the normal title back.

## [0.54.0] - 2026-12-24

### Added
- **Rename a category.** Double-click a block in the legend under the keyboard, or use the new pencil button (or double-click the name) in the **Legend categories** list in Controls. The new name replaces the old one on every key and layer, in every tab, and in every game, including the built-in games you have not changed, and it keeps the category's color, its position in the list and any color you pinned over a background image. A name that already exists, or that is reserved (None, Unbound, Unassigned), is refused with a message.
- Renames are remembered, and are included in Export Settings and Import Settings. Game exports use the new name. Adding a category that has an old name brings that name back as a separate category, and **Reset legend** restores the defaults and undoes renames. Manual and README updated.

## [0.53.0] - 2026-12-24

### Added
- **A category for each modifier layer.** A key's plain press, Shift, Ctrl, Alt and their combinations (and the shifted symbol on number and symbol keys) can each have their own legend category. A layer that has no category of its own follows the plain key, so existing games look exactly the same until you change something.
- **Bindings tab:** each key now takes two rows. The top row has the bindings you type, and the row beneath has a category dropdown under every layer column (the separate Category column is gone). Layer dropdowns offer **Same as no modifier**, **None** and every category.
- **Key popovers:** every binding box has a category dropdown under it, including in each mode's section with Combine modes on. The table and the popovers stay in step.
- **Colors:** each binding's text uses its own layer's category color, with or without Combine modes. While a modifier is held, the key's symbol, bottom bar and lighting use the category of that layer, and with Combine modes on, the first mode that has a binding on that layer wins. Releasing the modifier restores the plain key's color.
- The legend lists every category used by any layer, and the mode numbers on it follow suit. Grouping by category in the Bindings tab uses a key's first category. Game files carry the layer categories in an optional `cc` field (for example `{"S": "Communications"}`), which the Game Template now explains. Printouts color each binding by its own layer and each key by its first category. Manual and README updated.

### Changed
- Typing into an empty layer gives that layer the Misc category instead of the whole key, so a key whose first binding is a Shift value stays uncolored until you hold Shift. Mouse buttons are unchanged and still have one category each.

## [0.52.0] - 2026-12-24

### Added
- **Keyboard size**: every slider now has a number box beside it for typing an exact value. It applies as you type, Enter confirms, and a number outside the range is pulled back to the nearest allowed value.
- **Paste values** box: paste the line from the note under the sliders (for example `Keyboard: 1642 x 804 px. Values: key width 132%, key height 164%, key gap 0, main to arrows 7, arrows to 10-keys 7.`), or just the values part, or five plain numbers in that order, and all of them apply in one step to the current game. A partial paste changes only the values it contains, and a message says what was applied. **Copy** puts the current game's values on the clipboard in the same form, so a size can be moved between games or shared. Manual and README updated.

## [0.51.0] - 2026-12-24

### Changed
- **Keyboard size** is now remembered per game. Each game keeps its own five values, so a busy game such as X4 can have a large keyboard and a simple one such as Minecraft a smaller one. Switching games switches the size. The note under the sliders names the game and says whether it uses its own size or the default.
- New defaults from your measurements: X4 starts at key width 132%, key height 164%, key gap 0, main to arrows 7 and arrows to 10-keys 7 (1642 x 804 px), and every other game starts at 114%, 120%, 4, 7 and 7 (1502 x 612 px).
- **Reset** now gives the current game the default size again, and a new **Use as default** button makes the current sizes the default for every game that has no size of its own (X4's built-in size is kept). **Original size** applies to the current game only.
- Sizes saved by the earlier all-games version are replaced by these new defaults. Export Settings and Import Settings carry the per-game sizes. Manual and README updated.

## [0.50.1] - 2026-12-24

### Fixed
- Long entries were cut off at the bottom of their keys in printouts. All layers now print at once, and a key only has so much height, so some text did not fit. Printing now measures every key and makes any row of keys taller until its text fits (up to a few passes), then scales the whole page down to fit one landscape page. The on-screen keyboard is untouched afterwards.
- In the black-and-white version, the pattern bar along the bottom of each key could cover the last line of text. That text now stops above the bar.
- The note under the diagram could be pushed onto a second page when the diagram was tall. The printout is now laid out so it stays on one page. Manual and README updated.

## [0.50.0] - 2026-12-24

### Added
- With **Combine modes** on, a printout now includes a **Modes** row under the category legend that lists each mode's number and tab name (for example 1 General Controls, 2 Walking Controls), using the same colored number chips as the keys and legend (white with a black outline in the black-and-white version), so the superscript numbers on the keys can be read. It does not appear when modes are not combined. Manual and README updated.

## [0.49.2] - 2026-12-24

### Changed
- Printing now shows every layer's bindings at full strength. Before, only the layer matching the held modifiers was bright and the rest (Shift, Ctrl, Alt and combinations) printed in gray. Now all bindings print in their category colors (or black in the black-and-white version), in bold, in the order they normally appear. The on-screen display is unchanged. Manual and README updated.

## [0.49.1] - 2026-12-24

### Fixed
- The CTRL, SHIFT and ALT modifier buttons above the 10-key area did not follow the new **Keyboard size** settings. They now stay lined up with the 10-key block: they move with the gap sizes, match its width as the key width and gaps change, and sit centered in the top row as the key height changes.

## [0.49.0] - 2026-12-24

### Added
- **Keyboard size** section in the Controls tab with five sliders, each showing its value: **Key width** (70 to 200%), **Key height** (70 to 250%), **Gap between keys** (0 to 16 px), **Gap, main keys to arrows** (0 to 150 px) and **Gap, arrows to 10-keys** (0 to 150 px). They resize the keyboard diagram live, on screen and in printouts (the printed page scales to fit the width). A line under the sliders reports the keyboard's pixel size and all five values, **Reset** returns to the standard size and **Original size** returns to the exact earlier proportions. The sizes are remembered and included in Export Settings and Import Settings.

### Changed
- Starting values (to be replaced once you settle on a size): keys 120% tall, with gaps of 20 px (main to arrows) and 30 px (arrows to 10-keys), against 34 px and 64 px before. Key width and the gap between keys are unchanged. Manual and README updated.

## [0.48.1] - 2026-12-24

### Fixed
- The Ctrl, Shift and Alt buttons could stay lit after the real key was released. I could not reproduce your exact case, so I closed every route I could find that leaves one stuck:
  - A modifier that stayed on because its key release never reached the page (for example after switching windows, a dialog, or a text box that swallowed the key event) is now cleared the next time the mouse moves, clicks or scrolls, when the window gains or loses focus, or when the tab is hidden. Key events are now read before anything else can swallow them.
  - Pressing and releasing the real Ctrl, Shift or Alt key now also turns off the matching on-screen button if it had been clicked on. Before, tapping the real key did nothing to a clicked-on button.
  - After you click an on-screen modifier button with the mouse it no longer keeps keyboard focus, so a later Space or Enter press can no longer toggle it by accident.
- The manual now describes this.

## [0.48.0] - 2026-12-24

### Changed
- With **Combine modes** on, the legend under the keyboard now shows small numbered chips after each category name, in the same mode colors as the superscripts on the keys, for the modes that use it. Hovering a legend block names those modes. With Combine modes off the legend is unchanged. In black-and-white printouts the chips are white with a black outline. Manual and README updated.

## [0.47.0] - 2026-12-24

### Changed
- The print buttons moved out of their own section to the top row of the Controls tab, on the right beside the **i** help icon, and are now labeled **Print color** and **Print B&W**. The separate **Print diagram** section is gone.
- Holding the pointer over either print button (for 750 ms, like the help icons, or right away with the keyboard) shows a callout that says what printing does. Manual and README updated.

## [0.46.0] - 2026-12-24

### Added
- **Print diagram** section in the Controls tab, with **Print in color** and **Print in black and white**. Each opens the print dialog with the keyboard diagram, its legend and the note for the current game, tab and layer, scaled to one landscape page on a white background, with a title line naming the game, tab and any held modifier layer. Menus, drawers, themes, backgrounds and CRT effects are left out, and the page switches to light mode for the printout and back afterwards.
- In black and white, text and borders are black and each legend category gets its own pattern (solid, stripes, dots, and so on), shown in the legend and as a bar along the bottom of each key, so categories can still be told apart. Manual and README updated.

## [0.45.0] - 2026-12-24

### Added
- **Notes background** section in the Controls tab: choose a color and opacity (with the color picker's opacity slider) for a panel behind the note text under the keyboard diagram, so it stays readable over any background image or theme. **Dark** and **Light** buttons give quick choices, and **None** removes it. It is off by default, remembered, and included in Export Settings and Import Settings. Manual and README updated.

## [0.44.0] - 2026-12-24

### Changed
- The round **i** help icons now open their popover only after the pointer rests on them for 750 ms, so a popover no longer jumps out when you are only moving the mouse past an icon to something next to it. Moving away before the time is up cancels it. Clicking an icon still opens (and locks) the popover at once. Manual updated.

## [0.43.0] - 2026-12-24

### Added
- **Matrix** theme in the Styles category: green digital rain in both modes.
  - As the regular animated effect, columns of falling katakana and number glyphs flicker and change as they fall, each with a bright white head and a fading green trail. It has its own dark and light mode colors.
  - As the 16-bit pixel-art scene, three layers of pixel-glyph rain (far, middle and near) fall over a dark green skyline, in both dark and light mode.
- Manual and README updated, and the Styles count is now ten.

## [0.42.0] - 2026-12-24

### Changed
- The **Seasonal themes** section in the Controls tab is now called **Themes**. Its list has two categories: **Seasonal** (holidays and seasons, with their dates and the tick boxes that let Automatic use them) and **Styles** (Bladerunner, Cyberpunk, the four monochromes, Neon Nights, Fantasy and Sci-Fi).
- The **Theme** drop-down is gone. Click a theme's name in the list to show it (clicking also turns themes on if they were off). The chosen theme is highlighted and marked **showing**; click **Automatic (by date)** at the top to follow the calendar again. The checkbox is now **Show themes**.
- Manual and README updated.

## [0.41.2] - 2026-12-24

### Fixed
- **Round tube** showed nothing in Firefox. I could only test in a Chromium browser, so I could not confirm the exact cause, and made two changes:
  - The bend filter is now rebuilt from scratch each time it changes (it used to be created once and updated afterwards, which some browsers do not re-draw).
  - In Firefox, **Automatic** now bends the picture **and** draws the curved frame, so you always see the rounded screen even if Firefox still refuses to bend the page. The **Method** menu still lets you choose **Curved frame only**, or **Bend the picture** (now labeled for Chrome and Edge).
- Manual and README updated. If Firefox still does not bend the picture after this update, please say so, and I will try another approach.

## [0.41.1] - 2026-12-24

### Fixed
- **Round tube** did nothing in some browsers. Bending the page relies on an SVG filter that Safari (and every iPhone and iPad browser) does not support, so the slider changed nothing there. There is now a **Method** menu: **Automatic** (the default) bends the picture where the browser can, and otherwise draws a **curved frame** (a black frame with bowed edges, adjustable with the same **Bow amount**); **Bend the picture** and **Curved frame only** force one or the other. A line under the menu says which method is in use. Manual, README and changelog updated.

## [0.41.0] - 2026-12-24

### Added
- **Round tube** in the Old monitor (CRT) section: **Bow the screen like a round tube** curves the whole picture like the glass of a round CRT, with an adjustable **Bow amount** (5 to 100%). The edges and corners bend inward, the empty corners fill with black, and the middle stays unchanged. It bends everything, including the menus and the other CRT effects.
- It only changes how things look, so with a strong bow a click near a corner lands slightly away from where it appears to be. It needs SVG filter support on the page (current Chrome, Edge and Firefox) and uses more processing power. The presets leave it off. Manual and README updated.

## [0.40.0] - 2026-12-24

### Added
- **Burn-in** in the Old monitor (CRT) section: a faint ghost of your own picture on the screen, like a logo burned into an old tube. Choose any PNG, WebP, SVG, GIF or JPEG file. Its white or see-through parts form the shape. A picture with no transparency can use its brightness, its inverted brightness, or be shown solid (set **If the image has no transparency** before choosing the file).
- Adjustable **color and opacity** (swatch, plus **Monitor color** and **White** buttons), **Layer** (in front of everything, or behind the keyboard and menus), **Position** (nine places), **Burn-in size** (5 to 100% of the screen's shorter side) and **Burn-in blur** (0 to 12 px). **Remove** deletes the image.
- The image is shrunk to 512 px at most, saved in your browser, kept after a reload and included in Export Settings. Bad or unreadable files show a message. The burn-in ignores the mouse.
- This completes the Old monitor (CRT) set: monochrome monitor, scan lines, flicker, glow, vertical hold, glass reflection and burn-in. Manual and README updated.

## [0.39.0] - 2026-12-24

### Added
- **Screen reflection** in the Old monitor (CRT) section, to imitate curved tube glass: a soft **glare** patch with a faint diagonal sheen, a blurred **window reflection**, **corner darkening** and **rounded corners**. It has its own on/off switch and **Layer** (in front of everything, or behind the keyboard and menus), and adjustable **Glare corner** (top left, top right, bottom left or bottom right), **Glare strength**, **Glare size**, **Window strength**, **Corner darkening** and **Rounded corners**.
- The **CRT Green** and **CRT Orange** presets now also switch on a mild reflection (30% glare at top left, window reflection, 35% corner darkening, 3% rounded corners). Every value can still be changed.
- The reflection ignores the mouse and stays put during screen slips. Manual and README updated.

## [0.38.0] - 2026-12-24

### Added
- **Vertical hold** effects in the Old monitor (CRT) section, each with its own on/off switch and a shared **Direction** (up or down):
  - **Creep the scan lines:** the line pattern slides along at an adjustable speed (1 to 60 px/s). It needs scan lines turned on.
  - **Rolling dark bar:** a soft dark band drifts across the screen, with its own **Layer**, **Bar height**, **Bar speed** and **Bar darkness**.
  - **Slip the whole screen:** the whole app jumps out of place now and then and settles back, like a lost vertical sync. **Slip size**, **Slips per minute** and a constant tiny **Jitter** are adjustable. The overlay still ignores the mouse, but the content moves while it slips.
- The **CRT Green** and **CRT Orange** presets now also switch on a subtle rolling bar and small occasional slips (4% size, 3 per minute, 1 px jitter). They stay off if your system asks for reduced motion, and every value can be changed afterwards.
- Manual and README updated.

## [0.37.0] - 2026-12-24

### Changed
- The scan line **pulse** is now **Flicker**, and its new default **Interference** style is fast and jumpy instead of a slow breathing fade: the lines snap between bright and dim in an irregular rhythm, and crawl up and down a little, like signal interference. **Smooth pulse** (the old slow fade) is still available in the **Style** menu.
- **Flicker speed** (1 to 10, now much faster at the top) and **Flicker depth** (5 to 100%, which also sets how far the lines crawl) are adjustable. The presets use the Interference style at speed 6 and depth 40, and stay off if your system asks for reduced motion.
- Saved settings keep working: existing pulse settings become Interference style with the same speed and depth.

## [0.36.0] - 2026-12-24

### Added
- **Pulse** for the scan lines: the lines fade in and out smoothly. **Pulse speed** (1 to 10) and **Pulse depth** (5 to 100%) are adjustable. It works with scan lines turned on.
- **Glow**: a soft glowing band that sweeps down the screen like a refresh beam. It has its own on/off switch, a color and opacity swatch (with a **Monitor color** button), its own **Layer** (in front of everything, or behind the keyboard and menus), **Glow speed** and **Glow height** (5 to 60% of the screen). The band passes under the scan lines, so the lines appear to glow as it crosses.
- The **CRT Green** and **CRT Orange** presets now also switch on a gentle pulse (speed 4, depth 30%) and glow (monitor color, 20% opacity, speed 3, height 25%). They stay off if your system asks for reduced motion, and every value can be changed afterwards.
- Manual and README updated.

## [0.35.0] - 2026-12-24

### Added
- **Scan lines** in the Old monitor (CRT) section: thin horizontal lines over the page, with an on/off switch, a color and opacity swatch (the picker's Opacity slider sets the alpha), **Black** and **Monitor color** quick buttons, a **Layer** choice (in front of everything, or behind the keyboard and menus), **Line spacing** (2 to 12 px) and **Line thickness** (1 to 6 px). Lines sit above the monochrome tint, so the chosen color is shown as picked.
- The **CRT Green** and **CRT Orange** presets now also switch on scan lines (black, 35% opacity, 3 px spacing, 1 px thick); every value can still be changed afterwards.

### Fixed
- Reloading the page with the old monitor effects on could stop the app from starting ("Cannot access 'th' before initialization"). The effects now start after the theme is set up. If you installed 0.34.0 and turned the effect on, update to this version.

## [0.34.0] - 2026-12-24

### Added
- New **Old monitor (CRT)** section in the Controls tab, with a master switch. The first effect is the **monochrome monitor**: the whole app is shown in one phosphor color, green or orange (or any color from the swatch).
- **CRT Green** and **CRT Orange** one-click presets. Each turns on the effects with sensible values, and every value can still be changed afterwards.
- Fine-tuning: **Intensity**, **Brightness** and **Contrast** sliders, and a **Layer** choice: *In front of everything* (the whole app, including the keyboard, drawers, popups and dialogs) or *Behind the keyboard and menus* (page background only).
- **Switch to dark mode while it is on** (on by default) switches to dark mode with the effect and back again when the effect is turned off.
- The overlay ignores the mouse. Settings are remembered and included in Export Settings. Manual and README updated. More CRT effects follow in later versions.

## [0.33.1] - 2026-12-24

### Changed
- README: the 16 screenshots are now shown (the image lines were uncommented, the "screenshot placeholder" notes and the "not added yet" paragraph were removed, and each image keeps its caption). No change to how the app works; only the version number shown on the Controls tab changed.

## [0.33.0] - 2026-12-23

### Added
- **Nine style themes**, each with a regular animated effect and a 16-bit pixel-art scene, in both dark and light mode:
  - **Bladerunner** (dark, dilapidated): slanted rain, a ruined smoggy skyline, a pyramid tower, flickering windows and signs, a flaring chimney and passing spinner lights.
  - **Cyberpunk:** falling neon data bits and glitch bars, a neon megacity with a color-cycling billboard, signs and flying cars.
  - **Monochrome Orange, Green, Blue and Red:** falling single-color code, with a retro striped sun, mountains and a moving wireframe grid in the 16-bit scene.
  - **Neon Nights:** drifting glowing bokeh, and a neon street scene with flickering signs, palms, wet-road reflections and cars.
  - **Fantasy:** twinkling magic sparkles, and a castle scene with moons, floating islands, a passing dragon and fairy lights.
  - **Sci-Fi:** a star-warp streak field, and a scene with a ringed planet, a space station, domes with beacons, a scanning beam and passing ships.
- The style themes are never chosen by the calendar. Pick one in the Controls tab's **Theme** menu (it was called Preview; it now has *Holidays and seasons* and *Styles* groups, and the choice is kept until you return it to Automatic). The seasonal list also names the styles, and the hex pattern's Auto color follows the chosen theme. Manual and README updated.

## [0.32.0] - 2026-12-23

### Changed
- Dragging a game on the Games tab now shows a floating copy of the game under your pointer and a dashed placeholder in the list, where the game will land. The other games move to make room as you drag, so you can see the result before you let go. Releasing drops the game into the placeholder, and pressing **Esc** (or a cancelled touch) puts everything back. Dragging near the top or bottom edge still scrolls the list. Manual and Games help updated.

## [0.31.0] - 2026-12-23

### Added
- **Search for one key.** Start the search with a quote, such as `"i` or `"F5`, to match only that key instead of every action that contains the text. Plain `i` still searches key names and action text as before. It works in both the search box above the keyboard (highlighting, tab counts and the Bindings table) and the filter box on the Bindings tab.
- Key search is exact and ignores case. A closing quote is optional, `key:i` or `k:i` works the same way, and the Shift symbol also matches (`"(` finds the 9 key). `"7` matches both 7 keys, `"np7` only the numpad one. Friendly names work: `"esc`, `"space`, `"up`, `"down`, `"left`, `"right`, `"pgup`, `"pgdn`, `"shift`, `"ctrl` and so on. A mouse row can be picked the same way, such as `"lmb`.
- The boxes' placeholder text and tooltips explain the quote, and the manual (Quick start and Bindings tab) and the Keyboard help popover are updated.

## [0.30.0] - 2026-12-23

### Changed
- **Delete Game** is now **Delete Games…** and can remove several games at once. It works like Export Game: a list of tick boxes with the game you are on already ticked, **Select all / none**, and **Select imported only** to tick just the games you added from files. A hint counts the built-in games (hidden, restorable) and the imported games (deleted permanently) you have ticked, and the Delete button shows the number selected. At least one game must stay, so Delete is disabled when every game is ticked. Removing more than one game asks for confirmation. Manual, Games help, tutorial text and README updated.

## [0.29.0] - 2026-12-23

### Changed
- The **Add New Game (JSON)** dialog now says that you can add several games at once by putting their JSON files in one zip and dropping or choosing the zip, then picking which games to add. The manual (Games section and Games help) and README say the same.

## [0.28.0] - 2026-12-23

### Changed
- **Page Down and Page Up** now also load the next and previous game while the Bindings tab is open in the left drawer, so you can page through games and watch the table update. They still step aside on the Manual tab and while you type in a text box, use a slider or menu, or edit a binding in the table. Manual and Games help updated.

## [0.27.0] - 2026-12-23

### Added
- **Page Down and Page Up** now load the next and previous game, in the same order as the Games tab and wrapping at the ends, the same as the ❮ ❯ buttons beside the title. The shortcut works while the search box has focus, but it steps aside while you type in other text boxes, use a slider or menu, or have the Bindings or Manual tab open in the drawer, so those still scroll normally. Keys held with Ctrl, Alt, Shift or Cmd are left alone. The buttons' tooltips show the shortcuts, and the manual and Games help are updated.

## [0.26.0] - 2026-12-23

### Changed
- The next-game button (❯) now sits between the previous-game button (❮) and the game title, so both are side by side to the left of the title. The title area also reserves a fixed width, so the buttons stay in exactly the same place for every game, whatever its name length, and the cursor can stay put while you keep clicking next.

## [0.25.0] - 2026-12-23

### Added
- **Padlock buttons** to lock the left drawer and the mouse drawer open. The left drawer's padlock sits in the tab row beside the theme button, and the mouse drawer's sits in its header. While a drawer is locked, clicking the keyboard or anywhere else on the page no longer closes it, and choosing a game from the Games tab leaves the drawer open. Each drawer locks on its own, and the drawer's ✕ button still closes it. The lock choices are remembered and included in Export Settings. Manual, tour text and README updated.

## [0.24.0] - 2026-12-23

### Added
- **Reorder games** on the Games tab. Drag a game pill to a new spot with the mouse, or press **Reorder** and use the ‹ and › buttons on each pill, which also works on touch screens. The order is saved, included in Export Settings, and used by the export and delete lists.
- **Sort A→Z** and **Sort Z→A** buttons on the Games tab. Numbers sort naturally, and names are compared without regard to case.
- **Previous and next buttons** on either side of the game title above the keyboard. They cycle through the games in the same order as the Games tab, wrapping at the ends, for quick comparison of bindings across games. They hide when only one game remains.
- Manual, Games help popover and README updated.

## [0.23.0] - 2026-12-23

### Changed
- **Export Game (JSON)**, **One combined file**, now saves a zip, `keymap-games.zip`, that holds a separate `keymap-game-NAME.json` file for each game you ticked, instead of one large JSON file. The file names match the **Separate files** option, and duplicate names are numbered. The dialog text says what the option does. Exporting one game still saves one JSON file.
- **Add New Game** now accepts that zip, or any zip of game files, directly. It lists the games inside so you can choose which to add, and adds their categories and mouse buttons as before. Zips made by other tools work too.
- Manual, Games help popover and README updated.

## [0.22.0] - 2026-12-23

### Added
- The Controls tab in the left drawer now shows the installed version, "Super Keymap v0.22.0", in a footer at the bottom. The settings above it scroll on their own, so the version stays in view whatever the window height. Manual updated.

## [0.21.0] - 2026-12-23

### Added
- New manual section, **6. Getting more keybindings with an AI assistant**. It explains how to download the blank template, upload it to an AI assistant (attach button, drag and drop, or paste if file uploads are not available), what to ask, how to check and save the reply as a `.json` file, and how to load it with Add New Game. It includes ready-to-use wording for a basic request, several modes, your own bindings, a specific version or platform, fixing a failed import and a reply that was cut off, plus tips on accuracy and privacy.

### Changed
- Manual sections after the new one are renumbered 7 to 16, and the cross-reference in the notes section now points to section 11. If you have edited your own copy of the manual, use **Reset manual** in the manual editor to get the new section.
- README points to the new manual section.

## [0.20.0] - 2026-12-23

### Added
- **Blank Game Template (JSON)** button in the Data area of the Games tab. It downloads `keymap-game-template.json`, an empty game file in the same format as Export Game. It lists every key (all start as Unbound), your current categories with their colors, the mouse buttons, and a list of the valid key ids, plus plain-language instructions inside the file explaining the name, tabs, categories, modifier layers (plain, Shift, Ctrl, Alt and their combinations) and mouse buttons. Fill it in by hand, or hand it to an AI assistant with the name of a game and ask it to fill in the values, then load it with **Add New Game (JSON)**. The note fields in the file are ignored on import.
- Manual, Games help popover and README updated.

## [0.19.0] - 2026-12-23

### Added
- **Modifier LED buttons** for devices without Ctrl, Shift and Alt keys. Three button-style toggles, CTRL, SHIFT and ALT, sit in the empty strip above the 10-key area, each with an LED like a keyboard lock light. A tap latches the modifier on or off. While on, the keyboard shows shifted symbols and highlights that combo layer, and the mouse view switches to the same layer, exactly as if the key were held. Real keys held on a physical keyboard combine with the buttons, and the LEDs light for either.
- The mouse view header has its own compact set of the three buttons, kept in sync with the keyboard's.
- On narrow screens (under 900 px wide) and touch devices, a larger floating bar of the same buttons stays at the bottom of the screen. It keeps its size when you pinch-zoom the page.
- **Controls, Modifier LEDs:** choose any LED color with the swatch (default red, with a **Red** reset button), turn the glow on or off (default on), and show or hide the floating bar. The settings are remembered and included in Export Settings. The latched buttons are not remembered and reset on reload.
- Tutorial step, manual, Controls and keyboard help popovers and README updated.

### Fixed
- Export Settings and Import Settings now include the intro splash on/off setting.

## [0.18.1] - 2026-12-23

### Fixed
- The intro splash disappeared too soon. On the very first load it now stays up until you click anywhere, press any key or press **Skip**. On every later load it closes by itself after 3 seconds (clicking, pressing a key or **Skip** still closes it sooner), and its hint text says which applies. **Preview** and the small box art beside the search box always stay up until dismissed. Whether you have seen the splash before is kept in the browser and is not part of Export Settings.
- Manual, Controls help popover and README updated.

## [0.18.0] - 2026-12-23

### Added
- README **Download** section near the top, with a one-click link to the newest release's zip and short steps, so people can download straight from the repository's main page.

### Changed
- The release zip built by `update_keymap.sh` is now always named `release/keymap.zip` (it still contains only `keymap.html`). A fixed name lets the README link always point at the newest release; the version lives in the release's tag and title.

## [0.17.1] - 2026-12-23

### Changed
- `update_keymap.sh` now builds a release zip, `release/keymap-X.Y.Z.zip` (renamed `release/keymap.zip` in 0.18.0), containing only `keymap.html`, with no README, changelog, docs or scripts, so a GitHub release stays clean. It is rebuilt on every update, and `release/` is added to `.gitignore` so it is never committed. Use `-R` (`--no-release`) to skip it.
- `setup_repo.sh` ignores `release/` in the `.gitignore` it creates.

## [0.17.0] - 2026-12-23

### Added
- The game title above the keyboard is now clickable. It opens the left drawer straight on the **Games** tab. It also works from the keyboard (Tab to the title, then Enter or Space), shows a pointer cursor and a small hover lift, and has the tooltip "Click to choose a different game". Clicking it while the drawer is already open on Games keeps it open.
- Manual updated.

## [0.16.0] - 2026-12-23

### Changed
- The intro splash and the small logo beside the search box now use new **box art** in the style of a 16-bit era game box: red background with gold rays, a faint horned ram skull shadow behind a large gold two-line "SUPER KEYMAP" title, an ornate sword, keycaps, a black mouse and a controller with racing stripes. A black bar on the right carries a short description of the app and a dotted line whose dots grow closer together toward the bottom, and a black bar along the bottom holds the tagline, a gold "Official Seal of Quality" style stamp and a translucent tilted box logo with cut-out stripes and shapes.
- The sheen now passes over the title letters only. The first pass happens within three seconds, and later passes are spaced further apart each time, up to about 40 seconds. The splash and logo each schedule their own.
- The small logo shows the art area only and is slightly larger. The splash is larger on wide screens.
- Manual, Controls help popover and README updated.

## [0.15.0] - 2026-12-23

### Added
- The app is now called **Super Keymap**. The file is still `keymap.html`, and saved settings, export formats and file names are unchanged, so nothing resets.
- **Intro splash:** an original SVG cartridge-style label (red body, chrome slanted "SUPER KEYMAP" lettering drawn as vector paths, controller-button color accents) fades in on page load. A soft sheen sweeps across it at random, slow intervals and in random directions. Skip it with the **Skip** button, a click or any key, and it closes by itself after a few seconds.
- **Controls, Intro splash:** a **Show the Super Keymap intro when the page loads** checkbox (on by default) and a **Preview** button. The setting is remembered and included in Export Settings.
- A small copy of the label sits beside the search box with its own random sheen. Click it to replay the intro. It is hidden on narrow screens.
- The game title above the keyboard now uses the same slanted, uppercase, chrome-and-navy lettering style.
- The first-run tutorial prompt waits until the splash has closed. With reduced motion set on the device, the splash shows without animation and closes sooner.
- Manual, Controls help popover and README updated.

### Changed
- Page title, tutorial welcome and header text say Super Keymap.

## [0.14.1] - 2026-12-23

### Fixed
- Dragging popovers now works on touch screens. The header only nudged the popover before the browser took over the gesture; it now follows your finger all the way, and still works with a mouse. Popovers can no longer be dragged fully off screen, and they lift slightly while moving. The same fix applies to the help popovers and to the drawer resize handles.
- Manual updated.

## [0.14.0] - 2026-12-23

### Added
- **Combine modes** checkbox beside **+ Tab** (shown when a game has two or more tabs). When on, the keyboard shows every mode's bindings together. Tabs get numbered badges and each binding on a key gets a matching colored superscript number, with a dashed divider between modes on a key. Keys take the color of the first mode that uses them, each line keeps its own mode's category color, and the legend lists categories from all modes.
- In combined view, clicking a key opens a popover with a section for each mode, each with its own bindings and Add combo row. Search highlights keys that match in any mode. The setting is remembered per game and included in Export Settings. The Bindings table, notes and mouse view still follow the selected tab.
- Tutorial gets a Combine modes step. Manual, Keyboard help popover and README updated.

## [0.13.0] - 2026-12-23

### Added
- **Undo and Redo** for keyboard and mouse customizations. Buttons next to the search box and a matching pair in the mouse view header, plus Ctrl+Z and Ctrl+Y (or Ctrl+Shift+Z) when no text box is selected.
- Covers key bindings and combos, key categories, tab notes, adding, renaming and removing tabs, mouse bindings, mouse buttons and presets, and mouse button positions. Up to 100 steps for the current game. Typing in a box counts as one step, and a new change clears Redo. History clears when you switch games or reload, and does not cover legend colors, themes or imported and deleted games.
- Tutorial gets an Undo and Redo step. Manual, Keyboard help popover and README updated.

## [0.12.1] - 2026-12-23

### Fixed
- `update_keymap.sh` now follows your `.gitignore`. Files the zip contains that your `.gitignore` lists (such as `*.sh`) are skipped, so they are not overwritten or committed. Use `--include-ignored` to overwrite them anyway; they still are not committed.
- With `--commit`, files that are already tracked but now match `.gitignore` are removed from git tracking (they stay on disk), so they stop showing as modified in `git status`. Without `--commit`, the script prints the `git rm --cached` command to run.
- The `.gitignore` entry for `Archive/` and `*.zip` is only added when those are not already ignored.

## [0.12.0] - 2026-12-23

### Added
- **Hide keyboard / Show keyboard** button next to the search box. It hides the keyboard, legend and note so the background shows, and brings them back. Open key popovers close when hiding. The choice is saved and included in Export Settings. The tutorial shows the keyboard while it runs and restores your choice afterwards, and has a new step for the button.
- Manual, Keyboard help popover and README updated.

## [0.11.1] - 2026-12-23

### Changed
- Removed the repository setup instructions and the `setup_repo.sh` entry from the README.

## [0.11.0] - 2026-12-23

### Added
- **Pixel-art scene background (16-bit)** option in the Seasonal themes section, with a **Scene dim** slider. Each of the 12 themes has its own animated scene with a dithered banded-gradient sky: Winter (pines, snow, moon), Christmas (house, lit tree, snow), New Year's (city skyline and fireworks), Valentine's Day (heart sun, rising hearts), St. Patrick's Day (rainbow, pot of gold), Easter (eggs, butterflies), Independence Day (fireworks, waving flag), Halloween (moon, haunted house, bats, flickering pumpkins and embers), Thanksgiving (barn, corn, falling leaves), Autumn (colored trees, leaves), Spring (cherry tree, petals, flowers) and Summer (sunset over water with shimmer and fireflies).
- Scenes are drawn at 320 pixels wide and scaled up with sharp pixels. While a scene is on, it replaces the particle effects and covers the background image, and the hex pattern still shows over it. The setting is saved and exported.
- Manual, help popover and README updated.

## [0.10.0] - 2026-12-23

### Added
- **Show behind the keyboard and drawers** toggle in the Seasonal themes section. When ticked, the theme animation moves behind the keyboard and drawers (over only the page background) instead of over the keyboard. The choice is saved and exported.
- Manual and README updated.

## [0.9.0] - 2026-12-23

### Added
- **Seasonal themes**: animated effects and a soft color tint over the page, chosen by date. Holiday themes last the 7 days up to the holiday and win over the season; season themes last the season.
- Holidays: Christmas (snow and twinkling lights), New Year's (confetti), Valentine's Day (hearts), St. Patrick's Day (clovers), Easter (eggs), Independence Day (fireworks), Halloween (flickering fire glow with embers) and Thanksgiving (leaves). Seasons: Winter (snow), Spring (petals), Summer (fireflies) and Autumn (leaves).
- New Seasonal themes section on the Controls tab: master toggle, a per-theme toggle list with dates and a "showing" marker, an Amount slider, and a Preview menu to show any theme. Settings are saved and exported. Themes start off if the system asks for reduced motion.
- The hex pattern's Auto color follows the active theme.
- Dates assume the northern hemisphere and US holidays. Manual, help popover, tutorial text and README updated.

## [0.8.0] - 2026-12-23

### Added
- The manual's **Contents** list can be collapsed and expanded by clicking its heading (or pressing Enter or Space on it). It shows an arrow, keeps your choice after a reload, and includes it in Export Settings.
- Manual and README updated.

## [0.7.2] - 2026-12-23

### Fixed
- A blank saved manual no longer shows an empty Manual page. A blank saved copy is ignored on load, and if the manual is ever empty the page shows "The manual is empty" with a **Restore the default manual** button.

## [0.7.1] - 2026-12-23

### Fixed
- In the Export games dialog, checkboxes and radio buttons now line up with their labels instead of sitting above them. The same fix applies to the game picker in Add New Game. The Export dialog also opens in the center of the window.

## [0.7.0] - 2026-12-23

### Added
- **Export Game (JSON)** button in the Games tab Data area. A dialog lists every game with checkboxes and a Select all / none button, and lets you choose **One combined file** (`keymap-games.json`) or **Separate files** (`keymap-game-NAME.json`, one per game). One selected game always exports as a single file.
- Exported files hold each game's tabs, bindings, notes and mouse bindings, plus the legend categories, colors and mouse rows. They load with **Add New Game (JSON)**, which now also reads the combined file and shows a game picker. Nothing else is overwritten.
- Manual, help popover, tutorial text and README updated.

## [0.6.1] - 2026-12-23

### Changed
- **Add New Game (JSON)** now always shows a **Game name** box. Dropping a single-game file fills it from the name stored in the file (`game`, `name` or `title`), and typing a different name uses that instead. The file name is no longer used. Add stays disabled until a name is present. Settings files still use the names stored in them.
- Manual, help popover and README updated.

## [0.6.0] - 2026-12-23

### Changed
- **Add New Game (JSON)** has an optional **Game title** box again. If the file defines the game name (`game`, `name` or `title`), that name is used and the box shows it locked. If not, the typed title is used, and a blank box falls back to the file name. Duplicate names still get a number.
- Manual, help popover and README updated.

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
