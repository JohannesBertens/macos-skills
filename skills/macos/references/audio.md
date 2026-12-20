# Route and adjust sound

Open System Settings → Sound. Identify whether the user means media, system alerts or a specific app. Check Output and Input separately. If needed, inspect `system_profiler SPAudioDataType` for default devices. A missing device can be disconnected or unavailable to the session. Never silently substitute built-in speakers for private headphones.

For a projector, monitor or dock, establish the video connection first. Record the original sound route before the display change and check it again afterwards. Match audio by its own device label. A mirrored picture does not establish an audio route. If a display output disappears, verify the connection before changing sound defaults.

## Output

Record the current device, mute state, volume and balance. Select the named output and check its own remembered level before playback. For a percentage, use the slider's accessible value where available. Preserve mute unless the user asks for audible output. Report approximate values if the control lacks a numeric readout. A disabled slider can mean the display, receiver or audio interface controls volume. Leave balance unchanged unless requested.

## Input

Record the input device and gain. Choose the requested microphone and adjust Input volume if available. Check the input level meter with the user's participation without recording. A system default does not override every app's device selector. Check the affected app separately for a call-specific request. For access problems inspect Privacy & Security → Microphone for that app, leaving permission decisions to the user.

## Alerts and verification

For alert sounds inspect Sound Effects, alert volume and the effects output, where available. For one app's notification sounds use Notifications instead of changing all audio.

Reopen Sound and confirm selected devices, levels and mute. Check both routes after Bluetooth changes. Do not play unexpected test audio, especially in a call. Report physical listening tests separately. To undo, restore changed levels on each affected device, then select the former routes and recheck them. If a device disconnected, identify which restoration step remains.
