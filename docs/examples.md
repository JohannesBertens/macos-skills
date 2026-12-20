---
layout: default
title: Everyday requests
nav_order: 3
---

# Everyday requests

State the desired result, which device or account it applies to, and anything to preserve. You can mention `macos` explicitly. You never need to name individual guides.

**Inspect first** — “Compare my battery and charger sleep settings. Don’t make changes.”

**Make a change** — “Set the battery display timeout to five minutes. Leave computer sleep and password timing alone. Save the previous value in your reply.”

**Check the result** — An example report for a Mac that previously used ten minutes would read “Battery display timeout changed from 10 to 5 minutes. I reread both profiles. AC stayed at 20 minutes. To undo, set the battery timer in Lock Screen back to 10 minutes.” A saved timer alone cannot prove the screen has actually turned off.

**Move a window and undo** — “Move Chrome to another display.” Then, in the same conversation, “Move it back.” The agent checks the window’s location or compares the available display destinations before and after the move. Restoring a monitor may leave the window at a different size or position.

**Combine changes** — “Plan a reading setup with larger text on the external display, reduced motion and a weekday Focus. List anything that affects other devices before applying it.” The display scale can be per monitor, reduced motion applies more widely, and Focus may sync.

## Plan a presentation

> Mirror just the projector, use its speakers and silence alerts for an hour. Keep the laptop display available for recovery.

The agent checks what will be visible, identifies the projector, then checks whether it offers audio. Without a matching speaker it should leave the existing output in place. If Focus is shared across devices, ask about its scope before enabling it. For multiple screens, a command that mirrors every screen may exceed the request.

## Set up a workspace

> Move the Dock to the left, put my editor beside Safari and use my USB microphone. Save what you need to put it back.

The Dock changes the available window area. Once the Dock is in place, the agent can calculate new frames and check the microphone separately. Ask for the saved settings and the expected restoration order. A window layout requires those same windows to stay open.

## Recover space

> Find 5 GB of old installers in my local Downloads folder. Exclude Work. Show the largest candidates and leave all files alone.

Expect a ranked estimate, any skipped entries and the shortfall. Decide which files to move only after reviewing them. Moving to Trash can leave free space unchanged.

## Configure the remaining settings

- **Notifications.** “Keep Mail badges but hide previews while I share my screen.” Check whether the available setting is limited to Mail or affects every app.
- **Accessibility.** “Let me zoom in during a demo and show me how to zoom back out.” Confirm an exit shortcut before enabling the feature.
- **Network.** “Explain whether my VPN or Wi-Fi supplies DNS. Leave both alone.” The agent should compare manual overrides and scoped resolvers while keeping internal names private.

See [permissions and recovery](help.md) or open the [command reference](cli/index.md) for precise flags.
