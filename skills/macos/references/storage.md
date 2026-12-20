# Manage storage

## Measure before cleanup

Use `df -k /System/Volumes/Data` for current startup data space on modern macOS, or `df -k "$target"` for the requested volume. Record available KiB. Cloud file sizes can exceed locally allocated space. Respect exclusions even for eviction of local copies. In System Settings → General → Storage, wait for categories to finish calculating. APFS volumes can share space. Never add their free-space figures together.

For a requested local directory, run `du -x -k -d 1 "$target" | sort -nr | head -20` with an absolute verified path. The parent total includes children. Report permission errors as incomplete coverage. Avoid scanning unrelated private folders or downloading cloud-only items to measure them. Summarize by category unless filenames matter.

## Recover space

- For an audit, provide ranked candidates, estimated savings and consequences only. A space target alone does not identify which personal files may be discarded.
- Review exact paths, sizes, ownership, cloud status and whether files are in use. Show the proposed selection before removing ambiguous items. Check that the selected files still match. Prefer Finder → Move to Trash for authorized local items. Keep a private list of original locations for Put Back. Do not empty unrelated Trash to meet a target.
- For an iCloud Drive item already synced, use Finder → Remove Download when offered to evict the local copy. Verify it remains listed in iCloud. Download Now restores local availability. Deleting a synced item can delete it on other devices.
- Manage apps, photo libraries, backups and offline media with their owning tools. Avoid bulk deletion of Library, caches, snapshots, System Data or package contents. Do not follow symlinks into other trees.
- For optimization requests inspect General → Storage recommendations. Explain cloud storage requirements or automatic deletion before enabling the specific option. Record its prior state and where to disable it. Turning a policy off cannot restore permanently deleted files.

## Verify

Repeat the same free-space measurement. Report measured change separately from the size moved to Trash. Space may remain allocated by Trash, open files or snapshots. If permanent deletion is necessary, obtain explicit scope for that irreversible step and verify a recovery copy where needed. Report what remains recoverable and any shortfall.
