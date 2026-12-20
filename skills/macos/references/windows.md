# Move and tile app windows

Treat a terminal window as an app window. Do not change colors or the shell for a move request. For Kitty, Ghostty, cmux, iTerm2, Apple Terminal, Warp or WezTerm, use [terminal selection](appearance.md#terminal-selection-and-colors) for detection and optional theme matching.

For “stack these apps next to each other”, use equal left and right halves. Use top and bottom for “one above the other”. Stay on the current desktop unless the user asks for full-screen Split View.

If the user rules out desktop automation, skip menu actions and provide manual steps unless the host has an authorized window-management API. Never launch another terminal to bypass an access restriction.

## Move one window between displays

For “move Chrome to another window”, clarify display versus detaching a tab if context leaves both plausible. A display move keeps the whole window together. For “move it back”, start with the last verified move below. Skip tiling for both requests.

### Read only the window controls

1. Identify the existing target window, using the app's front window by default. Keep a stable window identifier when available. Scope accessibility queries to the app's menu bar, Window menu and window frame. Avoid document trees, page text, tab contents and screenshots of unrelated apps.
2. Open **Window** in the native menu bar. Read the fresh accessibility tree for enabled **Move to [display]** menu items. Match their localized labels and menu roles. Keep complete monitor names, including numeric suffixes. Exclude commands for tabs, Spaces or other windows. Refresh element handles after every UI action. Never reuse indices from a prior menu.
3. Prefer a known frame-to-display mapping for the source. Otherwise, when this menu lists every other extended display, subtract its destinations from the known current display inventory. Infer the source only if exactly one distinct display remains and every other label matches. A single missing item without a known inventory is insufficient. If UI use is permitted and needed, use System Settings → Displays to identify roles and return to the same window. Numbered labels do not imply physical order.
4. For “another display” with no preference, choose the first enabled display destination and name it in the result. For a named or directional destination, resolve the exact label or physical position first. If already there, skip the move. If labels are ambiguous, displays are mirrored or the target is missing, clarify the destination or report the limitation. Leave display configuration alone.

### Execute and verify

Record the source if known, window identity, original frame if available and the **before** destination set. Choose the exact enabled command once. After the move settles, reopen Window for the same window and collect the **after** set. Dismiss the menu using its cancel action or Escape and check that it closed.

Prefer direct confirmation from the window frame on the target display. Where the app omits the current display from its menu, use this alternative check with stable, unique display labels and an unchanged display configuration.

- The only removed destination must be the requested target.
- The only added destination must be the original source. If initially unknown, the single newly available destination identifies the likely source.
- Every other destination must be unchanged. Compare sets, ignoring order. If window identity changed, the list is incomplete, the topology changed or evidence conflicts, report the move as unverified. Recheck state before retrying.

Example with three displays A, B and C. Before moving to B the menu offers B and C. Afterwards it offers A and C. This supports a move from A to B. The inverse move must restore the original choices. A successful click alone proves nothing about placement.

### Remember and restore

Keep a short record in the current conversation for each verified move, for example `Chrome · window W · A → B · verified by menu change`. Keep any available bounds private. Avoid saving titles, URLs or machine-specific state in the skill. For a follow-up like “back”, resolve the same window, check that it is still on B and that A remains available, then move it to A using the same verification procedure. Mark that move undone. If the record is unavailable or the user has since moved the window elsewhere, ask for the intended destination instead of guessing. Returning to a display does not guarantee exact prior size or position.

### Other agent environments

Use the host's available native window or accessibility controls. If only visual UI controls are available, use the visible Window menu labels and verify placement on the intended desktop. If desktop access is unavailable or restricted, give the user the exact menu path and the expected change in destinations. Browser tab controls alone cannot establish physical display placement. Leave the action pending.

## Resize one window

For one app use Window → Move & Resize → Left, Right, Top, Bottom or an offered corner. Use Window → Fill or Center for those requests. Do not use a paired Arrange command for one window. For precise dimensions require a tool that can read and set frames. Confirm points versus pixels and account for the visible work area. For full-screen Split View use Full Screen Tile only when requested. A new Space can change which windows are visible.

## Two front windows

1. Preserve focus. Before opening any utilities, identify the active window and the next eligible window from visible window order if available. Use window roles, app names, display and bounds. Avoid reading document or browser contents. Launch counts, running-app order and tied usage dates cannot identify the pair.
2. Check scope. For “two front windows”, let macOS choose the pair if the active window is on the requested display. For “two apps”, check that the windows belong to distinct apps. If the second window is uncertain and multiple pairs are plausible, ask which apps. Never close, launch or unminimize unrelated windows to force the selection.
3. If both already occupy the intended halves, stop. Otherwise record their prior positions when available. With the intended left window active, use **Window → Move & Resize → Arrange → Left & Right** (Arrange is a section heading). The equivalent shortcut is **Fn-Control-Shift-Left Arrow** if the client can send Fn reliably. Use one method once. The single-window Left item moves only one window.
4. Verify both windows as described below. Do not retry a pair shortcut blindly after focus changes.

## Named apps or multiple monitors

For a tiling request use the current display unless specified. For left/right destinations verify the monitor layout via [Displays](displays.md). Numeric display IDs and menu suffixes can differ. If mirroring is active, explain why an independent destination may be missing. Do not unmirror to move an app. For a requested main display, use known display roles from the current session if still valid. If necessary, inspect System Settings → Displays → Use as. Distinguish identically named monitors by their labels and roles. Close only a settings window you opened and restore the target focus. Never change which monitor is primary to move a window.

When automatic pairing might select a different window, use each named window’s **Window → Move to [display]** if needed, then **Window → Move & Resize → Left** or **Right** individually. Use the same approach for Top and Bottom. If the client restricts an app, respect that boundary. Give the user the missing step for that window. Avoid changing global tiling margins, Stage Manager or Spaces settings.

## Check and undo tiling

Inspect the two window frames or a permitted desktop overview after animation settles. Check identities, requested monitor, opposite halves and no material overlap. Allow for the Dock, menu bar, tiling margins and minimum window sizes. An enabled Return to Previous Size command indicates resize history for that window alone. If visibility is limited, report exactly which placement remains unverified.

To undo, use **Window → Move & Resize → Return to Previous Size** or **Fn-Control-R** for each affected window while it still has the relevant resize history. Restore any prior monitor and position separately using the recorded layout.
