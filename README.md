# macos-skills

Ask your agent to adjust your Mac in everyday language. Start with “What keeps my Mac awake?” or “Make the text on my external monitor larger and leave the laptop display alone.”

Install [one macos skill](skills/macos/SKILL.md) and describe the outcome you want. The agent picks from twelve built-in guides, combines related changes, checks the results and gives you one set of undo steps. Installing the skill leaves macOS settings unchanged.

[Preview](#native-appearance-cli) · [Contribute](CONTRIBUTING.md) · [MIT](LICENSE) · [Capabilities](#capabilities) · [Install](#install) · [Use it](#use-it) · [Troubleshooting](#troubleshooting) · [Evidence and limitations](RESEARCH.md)

## Capabilities

| Guide | What it covers | Try saying |
| --- | --- | --- |
| [Appearance](skills/macos/references/appearance.md) | Portable themes, panoramic and adaptive wallpapers, animated transitions, terminal colors and undo | “Design a muted purple theme. Show me the recipe before applying it.” |
| [Apps](skills/macos/references/apps.md) | Homebrew, App Store and publisher installs, updates and removal | “Update Firefox through its existing installer. Leave other apps alone.” |
| [Power](skills/macos/references/power.md) | Battery health, timers, wake blockers, schedules and power profiles | “Turn off the display after five minutes on battery. Keep my charger settings.” |
| [Preferences](skills/macos/references/preferences.md) | Finder, Dock, file associations and user defaults | “Show file extensions and tell me how to undo that.” |
| [Windows](skills/macos/references/windows.md) | Tile, resize or move windows between monitors | “Put my two front windows side by side on the main display.” |
| [Displays](skills/macos/references/displays.md) | Scaling, resolution, refresh rate, mirroring and arrangement | “Extend my desktop onto the monitor on the left.” |
| [Input](skills/macos/references/input.md) | Keyboard mappings, repeat, mouse tracking and trackpad gestures | “Make Caps Lock act as Escape on my external keyboard only.” |
| [Notifications](skills/macos/references/notifications.md) | App alerts, previews, exceptions and Focus schedules | “Keep Calendar banners but silence their sounds.” |
| [Accessibility](skills/macos/references/accessibility.md) | Motion, contrast, Zoom, spoken navigation, captions and motor assistance | “Reduce motion without changing contrast.” |
| [Network](skills/macos/references/network.md) | Wi-Fi, DNS, DHCP, static addresses and proxies | “Check whether my Wi-Fi DNS comes from DHCP or a manual override.” |
| [Audio](skills/macos/references/audio.md) | Speakers, headphones, microphones, gain, volume and alerts | “Use my USB mic for input and keep my headphones for output.” |
| [Storage](skills/macos/references/storage.md) | Disk usage, cleanup candidates, local iCloud copies and storage policies | “Find 10 GB I could recover. Don’t move or delete anything.” |

### Optional DisplayLink support

[macos-displaylink](skills/macos-displaylink/SKILL.md) is a standalone skill for Synaptics USB graphics docks. The main skill still works independently. Try “Check my DisplayLink dock and explain why a screen might be missing. Change nothing.” See the [research notes](RESEARCH.md#displaylink-on-macos) for hardware and software limits.

From the checkout, run `/bin/sh skills/macos-displaylink/scripts/status.sh` for a read-only check of USB detection, software version, running agent and startup preference. It cannot verify Screen Recording access or map each monitor to a port. A missing monitor and black video in one streaming app have different troubleshooting paths.

## Install

You need an agent that supports Agent Skills. To change settings, the agent needs access to the intended Mac. A local shell handles some operations. Others require a desktop session with UI controls or your participation. A hosted agent without that access can still explain the steps.

### With the Skills CLI

Use Node.js and [the Skills CLI](https://github.com/vercel-labs/skills). The first command lists both skills. The second installs the main skill for your account and prompts for agents.

```sh
npx skills add JohannesBertens/macos-skills --list
npx skills add JohannesBertens/macos-skills --skill macos -g
```

To add the optional dock skill, run `npx skills add JohannesBertens/macos-skills --skill macos-displaylink -g`. To install both together for Codex, Claude Code and GitHub Copilot, use the following command.

```sh
npx skills add JohannesBertens/macos-skills --skill macos macos-displaylink -a codex claude-code github-copilot --copy -g
```

For one project, run the command from that project and omit `-g`. To install local changes use `.` as the source from a checkout. Review prompts before overwriting an existing skill.

### Manual installation

Copy the entire `skills/macos/` folder to **one** supported location for that client. For Codex, check that `~/.agents/skills/macos/` contains `SKILL.md`, `references/`, `scripts/` and `assets/`. For DisplayLink copy the full `skills/macos-displaylink/` folder alongside it.

| Agent | Personal | Inside a project |
| --- | --- | --- |
| [Codex](https://developers.openai.com/codex/skills/) | `~/.agents/skills/` | `.agents/skills/` |
| [Claude Code](https://code.claude.com/docs/en/skills) | `~/.claude/skills/` | `.claude/skills/` |
| [GitHub Copilot](https://docs.github.com/en/copilot/concepts/customizations/agent-skills) | `~/.agents/skills/` or `~/.copilot/skills/` | `.agents/skills/` or `.github/skills/` |

Codex and Copilot can share one copy. For another compatible client, use its documented skills directory. The repository's AGENTS.md files guide contributors and are unnecessary for installation.

### Check, update or remove

Upgrading from the earlier split layout? Verify the new package, then retire only the superseded individual capability copies (keep `macos-displaylink`) from this repository to avoid duplicate matches. Preserve local edits.

Start a fresh session. Ask “Use macos to list the saved display timers. Make no changes.” A desktop may report only AC power. If the agent cannot inspect the Mac, expect a clear limitation and a local check you can run.

- List personal CLI installations with `npx skills list -g`.
- To update a copied installation, review the updated checkout and repeat the original install. Preserve any local edits first.
- Remove a single CLI installation with `npx skills remove macos -g`. For manual copies, remove just the matching skill folder. Check whether another client shares it first. Omit `-g` for project installs.
- Removing instructions leaves previously applied settings intact. Use the restore steps from the original session to revert them.

## Use it

State the desired result, which device or account it applies to, and anything to preserve. You can mention `macos` explicitly. You never need to name individual guides.

**Inspect first** — “Compare my battery and charger sleep settings. Don’t make changes.”

**Make a change** — “Set the battery display timeout to five minutes. Leave computer sleep and password timing alone. Save the previous value in your reply.”

**Check the result** — An example report for a Mac that previously used ten minutes would read “Battery display timeout changed from 10 to 5 minutes. I reread both profiles. AC stayed at 20 minutes. To undo, set the battery timer in Lock Screen back to 10 minutes.” A saved timer alone cannot prove the screen has actually turned off.

**Move a window and undo** — “Move Chrome to another display.” Then, in the same conversation, “Move it back.” The agent checks the window’s location or compares the available display destinations before and after the move. Restoring a monitor may leave the window at a different size or position.

**Combine changes** — “Plan a reading setup with larger text on the external display, reduced motion and a weekday Focus. List anything that affects other devices before applying it.” The display scale can be per monitor, reduced motion applies more widely, and Focus may sync. The bundled CLI can import portable themes and apply their supported settings.

### Permissions and recovery

- Give passwords, purchase approvals and Wi-Fi credentials directly to macOS. Skills confer no administrator or UI automation privileges. Managed Macs may restrict settings.
- Keep a local recovery path before changing remote networking, display modes or input methods. Keep your original values somewhere private. A later agent session may lack the original conversation.
- Installing an older app, recovering deleted files and reversing synced changes may require backups. Moving files to Trash may reclaim no space until permanent deletion. Removing a local iCloud download affects offline access.
- Ask for a report that separates verified results, skipped items and remaining manual steps. If a change fails halfway, restore the affected settings using the recorded values. Check for intervening edits first.

### Native appearance CLI

**One-line theme prompt** — “Use macos to create the full [theme name] theme.”

The [full theme template](skills/macos/references/appearance.md#full-theme-template) follows your chosen design, previews it across your displays and waits for approval. Add “with [app]” for matching app colors. From a checkout without an installed skill, replace “macos” with the path to `skills/macos/SKILL.md`.

Ask “Preview Nordic Night across my three displays in both light and dark. Leave my settings alone.” The bundled [macos-appearance command](skills/macos/scripts/macos-appearance) builds a mockup using your current layout. Compare the [light version](docs/nordic-light.png) with the dark preview below.

![Nordic Night with a moonlit mountain lake spanning three displays](docs/nordic-dark.png)

Run as your desktop user with Python 3.9+ and Swift from Xcode Command Line Tools. From the checkout root, try these commands without changing the desktop.

```sh
export PATH="$PWD/skills/macos/scripts:$PATH"
macos-appearance status
macos-appearance capabilities
macos-appearance theme preview nordic-night --fit contain --variant dark --output night.png --movie night.mp4
macos-appearance theme apply nordic-night --fit contain --dry-run
```

Open night.png to inspect the panorama and night.mp4 for the transition. This example uses soft edge fill so the bundled panorama works on other display shapes. Nordic Night uses Auto, a blue accent, paired day and night images and an auto-hiding bottom Dock. The preview variant only affects the mockup. To apply, save a profile with `macos-appearance profile save original` and run `macos-appearance theme apply nordic-night --fit contain`. Inspect the result. Use `macos-appearance undo` for the latest verified change or `macos-appearance profile restore original` for saved desktop settings.

| Try this | Result |
| --- | --- |
| `macos-appearance theme create dusk --image lake.jpg --mode dark` | Create an editable local theme with a palette and suggested accent. |
| `macos-appearance theme render nordic-night ./crops --fit contain` | Produce per-display files in a new directory without setting them. |
| `macos-appearance wallpaper set lake.jpg --display main --dry-run` | Target just the main desktop. Use --all for the same image everywhere. |
| `macos-appearance wallpaper span lake.jpg --dry-run` | Plan a continuous panorama across the current layout. |
| `macos-appearance theme preview dusk --apps kitty vscode` | Preview optional app color changes. Repeat the flag on apply only if desired. |
| `macos-appearance theme export dusk dusk.zip` | Package the manifest and artwork. On another Mac use `macos-appearance theme import dusk.zip`. |

The [Appearance guide](skills/macos/references/appearance.md) covers individual settings, scheduled and solar images, import rules and recovery. Check manual items such as icon and folder styling in System Settings. A saved preference may require an app restart or another sign-in to become visible. Verify adaptive switching and Space behavior separately.

Keep `~/Library/Application Support/macos-appearance/` private. It contains local themes, images in use, preview metadata, profiles and recovery data including affected app files. Profiles reference original wallpaper files and exclude app files. Undo stops if affected values or files have changed. Keep original images available.

**Automatic recovery and refresh.** Before a wallpaper or app edit the CLI saves verified copies in a private, timestamped directory under `backups/`. It verifies each selected wallpaper against its full-resolution reference byte for byte. It restarts the Dock for Dock changes and requests a Kitty reload for Kitty edits after verification. Use `--no-refresh` to skip explicit signals. If auto-hide is on, move the pointer to the configured screen edge or toggle it with Option–Command–D. Keep backups private and retain files used by the desktop or undo.

**Compare ten themes.** Open the [color study gallery](docs/theme-studies.html) and expand a test for its commands. The [example manifests](examples/themes) cover appearance, accent and optional Kitty colors. They leave the wallpaper, icons and Dock alone. Import a study from the checkout with `macos-appearance theme import examples/themes/study-nord` and preview it with `macos-appearance theme preview study-nord --apps kitty`.

### Panoramas and desktop introductions

Ask “Create a continuous landscape across my displays. Check the framing and show me a preview first.” The agent should run `macos-appearance wallpaper plan` before generating artwork, then `macos-appearance wallpaper plan master.png` to check the actual file. Read the [sizing guide](skills/macos/references/appearance.md#panorama-sizing-before-generation) for mixed resolutions and offset monitors.

Spanning wallpapers default to an exact aspect ratio. If the check fails, extend or regenerate the artwork at the measured ratio. To preserve an existing picture with soft edge fill choose `--fit contain`. To crop deliberately choose `--fit cover`. Use the same choice for preview and apply. The bundled Nordic Night example above needs a matching layout or an explicit fit.

Every desktop theme change includes one six-second transition. Ask for the scene in plain language, such as “Design a winter forest across my monitors and show me the preview.” The agent chooses movement that fits the artwork and saves it with the theme. Snow drifts across winter scenes, rain falls over wet streets, and sunrise brings a warm glow to a dawn landscape. Abstract artwork gets a subtle reveal. No extra prompt is needed.

For older themes the CLI checks the theme and asset names for cues and falls back to a reveal. Preview a wallpaper transition with `--movie night.mp4` on the preview command. After verification the effect runs once on the desktop and fades to the saved wallpaper. Reduce Motion and explicit requests for a still take precedence. Dry runs, unchanged settings, terminal-only edits and undo skip playback. Lock screen settings stay unchanged.

### Matching terminal colors

Run `macos-appearance terminals list` to discover apps, then `macos-appearance terminals preview nordic-night --apps kitty` to inspect changes independently of the desktop. Use `--apps all-terminals` to include detected terminals. Review `terminals apply nordic-night --apps kitty --dry-run` before removing the dry-run flag. Use `terminals verify nordic-night --apps kitty` to check files.

For **Apple Terminal**, add `--apps terminal` to preview and apply. The exported profile includes all 16 ANSI colors and defaults to **82% background opacity** (18% transparency). For a fully opaque background use `"appleTerminalOpacity": 100` in theme.json. [Import the updated profile](skills/macos/references/appearance.md#apple-terminal-activation) in Terminal and test a new window. The CLI leaves your default and startup profiles unchanged. macOS controls the title bar and tab bar colors. See [terminal headers](skills/macos/references/appearance.md#terminal-headers) for the options in Terminal and Kitty.

Kitty can use all 256 indexed colors. Ghostty and cmux share configuration. For iTerm2, Warp and complex WezTerm configurations, follow the reported profile import or selection steps. Verification covers files, so confirm the active profile in the app. See [terminal selection and colors](skills/macos/references/appearance.md#terminal-selection-and-colors).

### Native power CLI

The [macos-power command](skills/macos/scripts/macos-power) uses Python 3.9+ and built-in macOS utilities. From the checkout root run `export PATH="$PWD/skills/macos/scripts:$PATH"` for this shell. For a persistent shortcut, symlink the script into a directory on PATH with `ln -s "$PWD/skills/macos/scripts/macos-power" "$HOME/.local/bin/macos-power"` if that directory exists. A copied skill also works directly from its scripts folder.

| Command | Effect |
| --- | --- |
| `macos-power status` | Compare AC and battery settings and check current sleep overrides. |
| `macos-power battery` | Read charge, cycle count, health and adapter details where available. |
| `macos-power capabilities` | Inspect native capabilities and CLI keys for each source. |
| `macos-power blockers` | Identify processes holding system or display sleep assertions. |
| `macos-power history` | Show the last ten sleep/wake transitions. Add `--limit 25` for more. |
| `macos-power awake --duration 2h` | Temporarily keep the Mac awake while allowing display sleep. |
| `macos-power awake --display --duration 30m` | Keep both awake until the assertion expires. |
| `macos-power sleep now` | Request **immediate system sleep**, which may close a remote session. |
| `macos-power set display-sleep 15m --ac` | Set a persistent idle display timer on external power. |
| `macos-power set low-power on --battery` | Enable Low Power Mode on battery alone. |
| `macos-power schedule list` | Inspect one-time and repeating events. |
| `macos-power schedule wake 08:00 --weekdays` | Set a repeating local wake time. Alternatives include `--weekends` and `--daily`. |
| `macos-power profile save desk` | Capture the currently supported settings for both sources. |
| `macos-power profile list` | List named snapshots. |
| `macos-power profile restore desk` | Restore the saved settings after checking compatibility. |
| `macos-power undo` | Revert one verified settings or schedule change if its values still match. |

**Preview first.** Try `macos-power set display-sleep 15m --ac --dry-run`. The same suffix works for awake, sleep now, schedule wake, profile restore and undo. Persistent edits use macOS administrator authorization. Run the CLI as your own user.

Timer keys are `display-sleep`, `system-sleep` and `disk-sleep`. Use whole minutes or hours, or `never` to disable. Available switches include `low-power`, `network-wake`, `terminal-awake` and battery-only `dim-on-battery`. Use `on` or `off`. Unsupported sources and keys are rejected.

Profiles and recovery data live in `~/Library/Application Support/macos-power/`. A profile saves supported timers and switches. It excludes schedules, charge limits and temporary assertions. Save a fresh profile before a series of edits. An existing recurring wake or power-on event requires `--replace`. Inspect the current schedule first. Unrecognized recurring events block schedule changes.

### Native display CLI

Use a signed-in Mac terminal with Swift installed. From the repository root, add the bundled command to this shell's PATH. The CLI works independently of any agent.

```sh
export PATH="$PWD/skills/macos/scripts:$PATH"
macos-display list
macos-display status
```

For a durable command on your PATH, you can instead symlink the launcher into an existing user bin directory with `ln -s "$PWD/skills/macos/scripts/macos-display" "$HOME/.local/bin/macos-display"`. Keep the checkout in place. If a client drops executable permissions, run `/bin/zsh skills/macos/scripts/macos-display status` from the repository root.

| Command | Effect |
| --- | --- |
| `macos-display list` | Show online screens, roles and coordinates. |
| `macos-display status` | Include current modes, sizes, refresh and rotation. |
| `macos-display modes ID` | List modes for a current numeric display ID. |
| `macos-display profile save work` | Save the current display layout under a fresh name. |
| `macos-display profile list` | List saved names. |
| `macos-display mirror --all` | Show the main desktop on every other online screen. |
| `macos-display extend --all` | Separate all receivers. Prefer the previous extended layout if available. |
| `macos-display arrange --layout horizontal` | Top-align extended screens left to right with the current main staying main. |
| `macos-display profile restore work` | Reapply a saved layout to matching hardware. |
| `macos-display undo` | Reverse the most recent verified session change if the current layout still matches it. |
| `macos-display test` | Temporarily mirror all screens, wait five seconds and check automatic restoration. |

**Before mirroring**, check who can see every screen. Windows may move. Preview with `macos-display mirror --all --dry-run`. The same suffix works for extend, arrange, profile restore and undo. For a brief experiment use test. For a meeting use mirror and then extend. Neither operation changes your permanent login defaults.

Profiles persist in `~/Library/Application Support/macos-display/` alongside a recovery snapshot and single-step undo history. Names accept letters, digits, underscores and hyphens, starting with a letter or digit. Existing names are protected. Profiles match displays by local hardware fingerprints. Missing or indistinguishable panels, a changed rotation or unavailable modes may prevent a restore. Verify the layout after reconnecting a dock.

Profiles cover the main screen, desktop positions, supported modes and mirror groups. They do not restore app windows, change display rotation, or save color calibration, HDR and brightness. An inactive mirror receiver can be normal. Only a final PASS confirms a requested change. UNCHANGED leaves undo intact. If restoration cannot be verified, inspect status before any more changes.

## Troubleshooting

| Symptom | Check |
| --- | --- |
| Skill missing | Verify folder depth, filename case, installation scope and client support. Restart the session and try the exact skill name. |
| Instructions appear but nothing changes | Confirm the agent runs on the target Mac and can interact with the current desktop. A cloud shell may belong to a different machine. |
| Control missing or greyed out | Check macOS version, connected hardware, management policy and the relevant app's own controls. |
| Setting appears to revert | Check for a Focus schedule, shared device preference, managed profile or another app controlling the value. |
| Only part of a task worked | Ask for the observed state per item before retrying. Avoid reapplying a whole preset blindly. |

## Development status

The main package, its twelve guides and the optional DisplayLink package passed local packaging and isolated project installation checks. A Chrome display move and its reversal were verified through the Window menu. Broader live testing of client routing, GUI changes, elevated actions and rollback remains open. See [research and test coverage](RESEARCH.md), [contributor instructions](AGENTS.md) and [test scenarios](tests/AGENTS.md).

## Contributing

[Open an issue](https://github.com/JohannesBertens/macos-skills/issues/new) or [send a pull request](https://github.com/JohannesBertens/macos-skills/compare). No prior issue is needed. See [CONTRIBUTING.md](CONTRIBUTING.md) for examples, testing and privacy guidance.

## License

[MIT](LICENSE) © 2026 macos-skills contributors.
