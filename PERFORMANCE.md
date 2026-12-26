# MochiUI performance review

Reviewed MochiUI.lua at commit 824645847f366af616c358f8bd485fdbfd9ef0a4.
These are source-based findings, not measured FPS results.

Deleting other files cleans up the repo. A script that downloads MochiUI.lua
alone does not load UniversalUI, so deleting UniversalUI does not reduce its
runtime work. Prioritize fewer GUI objects and less repeated work over removing
comments, whitespace, or shortening variable names.

## Recommended order

1. **Build winter effects only when requested.** The winter block (lines 4481–4572)
   always creates 22 flakes. Each has one container plus 18 Frame/UICorner pairs:
   22 * 37 = 814 objects, before the layer and frost. Each decorated tab/card adds
   a CanvasGroup and 54 child objects. Snowfall=false and ReducedMotion=true
   hide the snow but still allocate it; frost remains visible in Winter Mode.
   Lazily build effects on first enable, or add a lightweight option that skips
   them entirely. Use one snowflake image per flake if animation is retained.
   The current motion is already capped at 30 updates/second and pauses when
   hidden; preserve those useful limits.

2. **Make the 3D avatar optional.** Home constructs a humanoid model and updates
   its camera every rendered frame (roughly lines 2563–2930). The loop already
   skips hidden Home/window states. Add an AvatarPreview=false option with a
   static headshot, default spin off in lightweight mode, and update a stationary
   camera only when yaw/zoom/view changes. If a fetched model arrives after unload,
   explicitly destroy it before returning (around line 2832).

3. **Deduplicate slider changes and share input handling.** Slider SetValue
   (line 4114) updates visuals and spawns the callback for every pointer update,
   even if snapping produces the same numeric value. Compare the snapped value
   first, while preserving initial drawing and documented Set callback behavior.
   Offer optional throttled/on-release callbacks for expensive consumer code.
   InputChanged connections are created per slider (line 4169); one dispatcher
   for the active drag scales better with many sliders. Preserve touch ownership
   and release/unload cleanup.

4. **Make autosave change-driven.** Every 0.75 seconds, Flush reads all registered
   controls and JSON-encodes values/preferences, even while idle (lines 312–391,
   4601–4605). Unchanged payloads already skip writes. Mark values/preferences
   dirty on actual changes and debounce saves; keep the alternating slots,
   retry behavior, explicit SaveSession, and final unload flush. Cover control
   setters, keybinds, theme/layout changes, and config operations before removing
   polling. AutoSave=false is an existing opt-out.

5. **Coalesce layout updates.** LayoutPageColumns (line 1228) scans/reparents cards.
   Responsive refresh schedules layout for every tab (around line 4464). Batch
   repeated invalidations into one deferred pass, skip unchanged dimensions and
   parents, and defer hidden-tab layout until selection. Test resize, search,
   section collapse, columns, and mobile layout together.

6. **Make ReducedMotion consistent.** The Tween helper (line 243) creates a tween
   for each call; winter ReducedMotion does not affect it or avatar AutoSpin.
   Route motion through a window-specific policy and apply final properties
   directly when reduced motion is enabled. Reuse TweenInfo for common timings
   if profiling shows allocation pressure. Avoid cancelling unrelated property
   animations on the same object.

## Check before claiming a lag reduction

Compare the same client, scene, graphics settings, and control count before and
after each change: Home idle, a custom tab idle, hidden window, slider dragging,
resize, and repeated create/unload cycles. Record frame time, UI instance count,
memory, callback count, and autosave activity. Test both desktop and touch input.
Use Roblox's MicroProfiler to attribute spikes rather than assuming all lag is UI.

The current tests/ suite is for UniversalUI, not MochiUI. Add focused MochiUI
coverage for changes to callbacks, autosave restoration, input dispatch, and
unload before changing those behaviors. No in-client benchmark was run here.
