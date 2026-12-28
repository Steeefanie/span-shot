# SpanShot

English | [简体中文](README-CN.md)

Capture a screen region or stitch scrolling screenshots vertically or horizontally on Windows and macOS. Scroll down a long page or sideways across a wide table. Both apps use native system APIs and require no third-party runtime.

## Download

Choose a file from the [latest release](https://github.com/Steeefanie/span-shot/releases/latest). Replace `<version>` with the release tag, such as `v1.2.3`.

| Platform | File | Installation |
| --- | --- | --- |
| Windows | `SpanShot_<version>.exe` | Run the portable executable directly. |
| macOS on Apple silicon | `SpanShot_<version>_AppleSilicon.dmg` | Open the disk image and drag SpanShot to Applications. |
| macOS on Intel or Apple silicon | `SpanShot_<version>_Universal.dmg` | Open the disk image and drag SpanShot to Applications. |

## Capture and edit

- Select a region. For scrolling captures, choose vertical or horizontal mode on the floating toolbar.
- In the preview, crop the image, add rectangles, arrows or freehand marks, and undo edits. Copy, save or pin the result above other windows.
- Enable quick capture to copy directly to the clipboard without opening the preview. Auto-save checks that the destination is writable and saves PNG files with unique names.

## Desktop integration

SpanShot follows the system appearance. You can launch it at login and keep it in the Windows system tray or macOS menu bar for keyboard shortcuts and quick settings. Opening SpanShot again brings the existing window forward.

Use the update control at the bottom of the main panel to check GitHub Releases, download an update and restart the app.

## How stitching works

The stitching engine (`StitchEngine`) handles tables with frozen columns, repeated values and fixed controls.

- Two passes identify fixed headers, frozen columns up to 68% of the screen width, and scrollbars along the bottom or right edge. This helps distinguish fixed content from hover highlights.
- `BuildActiveCrossBinMask` isolates moving rows from toolbars, totals and scrollbar thumbs that move in the opposite direction.
- Bidirectional half-step interpolation handles fractional shifts from display scaling and smooth scrolling. Separate checks on header and data bands reduce alignment errors when adjacent columns look alike.
- The engine places seams away from text strokes and embedded scrollbars. Intermediate frames help bridge gaps during fast scrolling.

## Build from source

### Windows

The C# implementation in `windows/src/` uses Win32. The build script uses `csc.exe` and the icons in `windows/assets/` to produce a single executable. Run the build and self-test from the repository root.

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1
.\SpanShot.exe --self-test | Out-Host
```

### macOS

The Swift implementation in `macos/` uses AppKit and CoreGraphics. Run the packaging script from the repository root to build the disk image.

```bash
chmod +x ./macos/build_dmg.sh
./macos/build_dmg.sh
```
