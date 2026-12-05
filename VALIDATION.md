Mochi Atelier 2.0 — validation

PASS — UniversalUI.lua, Loader.lua and Example.lua compile with luau-compile.
PASS — Every key in the original Mochi exported API table is retained.
PASS — No generated icon-data placeholders remain.
PASS — 56 unique icon records; atlas PNG visually inspected.

Deterministic mock-engine behavior checks:
PASS — Complete UI initialization with a supplied icon atlas image ID.
PASS — Transparent root, detached sidebar/header/card spacing and bottom dock.
PASS — Provider icon lookup, namespaced imports and rejection of raw SVG URLs.
PASS — Toggle, slider, dropdown and textbox getters/setters; range control API.
PASS — Separate section columns.
PASS — Subtab reuse, selection and dock entries.
PASS — Enabled controls in subtabs count toward their parent navigation badge.
PASS — Card collapse hides rows; search navigation expands the target card.
PASS — Config-manager theme control and original API bridge remain present.
PASS — Layout reset and unload.
PASS — Initialization without custom-asset support; stock navigation fallbacks
       and user-registered Roblox image IDs remain available.

Scope: the local harness simulates engine objects, signals and immediate tween
targets. It does not render Roblox UI or run background animation loops,
network downloads, real clipboard/file APIs or the full engine scheduler.

No connected Roblox Studio session was available. Live rendering, popups at
different scales, pointer/touch behavior, asset permissions, saved-config
round trips and loading animations require an in-client check.

Mochi-Preview.png is an illustrated layout preview, not a live Roblox capture.
No GitHub changes were made.

Integration checks (2026-12-04): UniversalUI.lua and Example.lua compile locally.
Existing hosted Loader.lua and original shared artwork retained. Package behavior
results above are supplied validation, not rerun in this integration. Historical
tests under tests/ target the previous layout and have not been adapted.
