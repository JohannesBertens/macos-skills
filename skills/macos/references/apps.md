# Manage Mac applications

Check the requested app, edition and installation before offering an install. For Kitty, Ghostty, cmux, iTerm2, Apple Terminal, Warp or WezTerm, use [terminal selection](appearance.md#terminal-selection-and-colors) for detection and optional theme matching.

Resolve the app, publisher and intended edition. Check /Applications and ~/Applications for existing copies. If Homebrew is available, check `brew list --cask` for ownership. A matching cask in the catalog alone does not establish ownership. Avoid installing a second copy through another channel.

Before an update, record the installed version in Finder → Get Info and check compatibility with `sw_vers -productVersion` and the Mac architecture. Quit cleanly if required. If a rollback matters, establish availability of the prior installer and a compatible backup before updating.

## Homebrew

Use the verified cask token in place of TOKEN. Inspect `brew info --cask TOKEN` for publisher links, version, requirements and caveats. Use the command matching the request.

- Install with `brew install --cask TOKEN`.
- Upgrade with `brew upgrade --cask TOKEN`.
- Remove with `brew uninstall --cask TOKEN`. Check for bundled uninstall actions and unsaved work first. Avoid `--zap` for ordinary removal because it can delete shared files.

Verify with `brew list --cask --versions TOKEN` and check the actual app location. For removal, distinguish absence from a failed lookup.

## Other sources

For App Store apps use the product page to install or Updates → Update beside the named app. Avoid Update All for a single target. For vendor-managed apps prefer the built-in Check for Updates action. Verify the resulting version in Get Info. If an app is still in Trash, use Put Back to restore the bundle before considering a reinstall. Leave sign-in and purchase approval to the user. For direct downloads use the publisher's official instructions and respect Gatekeeper. Prefer the vendor uninstaller for apps with drivers, helpers or system extensions. For standalone bundles without an uninstaller, quit cleanly and move the exact bundle to Trash in Finder.

Keep documents, preferences and support files unless cleanup was requested. Identify any shared or irreversible deletions separately. Report the resulting app version or removal, any pending authorization, and the reinstall source. Reinstallation may not recover the prior version or data.

[Homebrew manual](https://docs.brew.sh/Manpage)
