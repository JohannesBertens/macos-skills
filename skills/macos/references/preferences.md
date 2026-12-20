# Change a user preference

Keep terminal palettes separate from global defaults. For Kitty, Ghostty, cmux, iTerm2, Apple Terminal, Warp or WezTerm, use [terminal selection](appearance.md#terminal-selection-and-colors) for detection and optional theme matching.

Check `sw_vers -productVersion` and work as the target desktop user. Prefer visible settings for unfamiliar keys. Do not override managed preferences.

| Setting | Domain | Key | Where to verify |
| --- | --- | --- | --- |
| Automatically hide the Dock | com.apple.dock | autohide | System Settings → Desktop & Dock |
| Show all filename extensions | NSGlobalDomain | AppleShowAllExtensions | Finder → Settings → Advanced |

For these boolean keys, substitute the exact domain and key from the table.

1. Read `defaults read-type DOMAIN KEY` and `defaults read DOMAIN KEY`. Record the original type and value. Distinguish an absent override from access errors. Check the visible state before assuming an absent value means false.
2. Skip a change if the requested state is already effective. Otherwise use the UI or `defaults write DOMAIN KEY -bool true` to enable, substituting `false` to disable. Never replace the entire domain.
3. Read back the key and verify the behavior. If a refresh is needed, `killall Dock` restarts the user's Dock. For Finder, wait for file operations to finish before relaunching it. If refresh is deferred, report the stored value separately from the visible result.
4. To undo a command-line change, write the old boolean or use `defaults delete DOMAIN KEY` only if the override was originally absent. Repeat verification.

## Other common requests

- Finder → Settings → General controls new window destinations. Sidebar selects visible shortcuts. Advanced controls folder sorting options. Record the original selection and test in a new window. Hiding a sidebar entry should leave the folder in place.
- System Settings → Desktop & Dock controls size, magnification, position, recent apps and window behavior. Record exact slider positions where available. Verify the changed behavior and check neighboring controls. Restore only affected options.
- For a default app by file type, use Finder → Get Info → Open with on a representative file. Use Change All only for an explicit type-wide request. Record the previous association and verify on a second file without opening untrusted content. For a default browser use Desktop & Dock → Default web browser where available.

For other settings, consult the local `man defaults` and confirm the key, type and scope for this OS release, or use the relevant UI control. Avoid dumping unrelated preferences.
