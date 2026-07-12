# Plain

Plain is a small, native macOS scratchpad for quickly writing and retrieving one plain-text note. Its floating window stays above normal windows on its current desktop, opens globally with a keyboard shortcut, and avoids formatting controls or document management.

## Features

- One automatically saved plain-text note
- Global **Option–Space** shortcut to show or hide the window
- Menu-bar app with no permanent Dock icon
- Floating window that remains on its current desktop
- Auto-sizing and fixed-size scrolling modes
- Adjustable text size
- Native cut, copy, paste, undo, redo, and selection behavior
- Remembered window size, position, and preferences
- Light and dark mode support through native macOS colors

Plain requires macOS 14 or later.

## Install

Plain is currently distributed as a locally built app. Install the Xcode Command Line Tools or Xcode, then clone or download this repository and run:

```sh
Scripts/package-app.sh
```

The release build is created at `dist/Plain.app`. Open it directly, or copy it to the Applications folder:

```sh
cp -R dist/Plain.app /Applications/
open /Applications/Plain.app
```

Because the local package uses ad-hoc signing rather than an Apple Developer certificate, macOS may ask you to confirm opening the app the first time.

## Use

Plain opens its note window when launched and continues running from the note icon in the menu bar when the window is closed. Text is saved automatically to:

```text
~/Library/Application Support/Plain/note.txt
```

The menu-bar menu can show or close the window, change its sizing mode or text size, and quit the app.

### Window sizing

**Auto-size Window** is enabled by default and is available from the menu-bar menu or with **Command–Comma**:

- Enabled: the window follows the note's content height, up to 80% of the visible screen.
- Disabled: the window keeps a fixed size and overflowing text scrolls.
- Dragging an edge or corner manually switches the window to fixed-size mode.

### Shortcuts

| Shortcut | Action |
| --- | --- |
| **Option–Space** | Show or hide Plain |
| **Command–W** | Close the note window without quitting |
| **Command–Comma** | Toggle automatic window sizing |
| **Command–Plus** | Increase text size |
| **Command–Minus** | Decrease text size |
| **Command–Delete** | Delete to the beginning of a line; on an empty line, remove the line |
| **Command–Q** | Quit Plain |

Standard macOS editing shortcuts such as **Command–C**, **Command–V**, **Command–Z**, and **Command–A** also work.

## Development

Run the executable without packaging it:

```sh
swift run
```

Create an optimized, ad-hoc-signed application bundle:

```sh
Scripts/package-app.sh
```

The project is a Swift Package Manager executable using AppKit and Carbon's global-hotkey API. The main implementation is in `Sources/Plain/main.swift`; application metadata is in `Support/Info.plist`.
