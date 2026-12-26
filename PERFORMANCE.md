# MochiUI performance update

Version 3.4.1-performance was prepared and checked locally before publication.
Moonlit Mochi is the default/fallback theme. Graphite and Soft Kitty remain
selectable. Existing valid saved preferences still restore.

## Implemented

- Removed Winter Mode, all snow/frost instances, and seasonal effect listeners.
  The old snow layer alone allocated 816 objects, excluding frost decorations.
- Restored the original interactive 3D character by default: rotation, zoom,
  portrait/full-body view, reset, and auto-spin. AvatarPreview=false optionally
  uses a static headshot without fetching a humanoid or adding avatar listeners.
- Shared slider InputChanged/InputEnded service listeners across each window.
  Touch dragging follows its initiating touch. Pointer movement with an unchanged
  snapped numeric value no longer redraws or calls the callback. Direct Set calls
  retain their prior callback behavior.
- Applied reduced UI motion directly to final property values without tweens.
  Character auto-spin remains independent and has its own toggle.
- Replaced per-frame autosave polling with a timer. Lightweight mode defaults to
  a three-second save interval; Lightweight=false defaults to 0.75 seconds.
  AutoSaveInterval can explicitly select the interval, with a 0.75-second minimum.
  Alternating slots, readback verification, saved-value restoration, explicit
  SaveSession, and final unload saves are preserved.
- Avoided unchanged card-parent assignments. Character camera updates skip
  hidden/compact states and unchanged views. A model arriving after unload is
  destroyed. External ScreenGui destruction flushes saves and disconnects listeners.

## Compatibility and limits

SetSnowfall has been removed along with the seasonal effects. A stored Winter Mode
theme is ignored and falls back to Moonlit Mochi. Valid saved themes are preserved.

Three-second autosaving can lose about three seconds of changes on abrupt client
termination. Normal Unload and SaveSession save immediately. Reduced UI motion
also makes notification progress bars jump directly to their final state.

The 3D character still has its original rendering cost. These changes reduce
object allocation and repeated work; no measured FPS improvement is claimed.

## Verification

The library, local direct-run preview, and examples compile with Luau. Six
focused mocked checks pass: reduced motion, mouse/touch drag ownership, duplicate
slider callbacks, autosave timer shutdown, unload/external destruction, and
palette completeness/default avatar behavior. Theme cycling includes all three
palettes. Run:

```
node tests/run-performance.cjs
```

Node and Luau are required; set LUAU_BIN if necessary. These checks extract source
functions and use mocks; they do not render the full Roblox UI. The user confirmed
the local preview worked before publication. No instrumented Roblox FPS benchmark
was run. The older tests/run-tests.cjs suite belongs to the removed UniversalUI.

Before further performance work, compare the same game, graphics settings, and
control count: Home idle, large tabs, hidden UI, slider dragging, resize/touch,
save restoration, and repeated create/unload cycles. Record frame time, instance
count, memory, callbacks, and autosave activity.
