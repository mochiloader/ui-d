# MochiUI

`MochiUI.lua` is the active UI library. `Loader.lua` downloads and returns it.
`MochiUI-Example.lua` demonstrates its current controls and all three themes.

## Use

```lua
local MochiUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/mochiloader/ui-d/main/MochiUI.lua"))()
local Window = MochiUI.CreateWindow({
    Brand = "Mochi",
    Title = "My Hub",
    Theme = "Moonlit Mochi",
    AvatarPreview = true,
    ReducedMotion = true,
})
local Tab = Window:CreateTab({Name = "Tools", Icon = "layers"})
local Card = Tab:CreateSection({Name = "General"})
Card:AddToggle({Name = "Enabled", Default = false, Callback = function(value)
    print(value)
end})
Tab:Select()
```

In Roblox Studio, put MochiUI in a ModuleScript and require it from a client LocalScript.
File-based autosave requires runtime readfile/writefile support; it can be disabled
with `AutoSave = false`. Call `Window:Unload()` when disposing of the UI.

The controls include AddToggle, AddDropdown, AddSlider, AddButton, AddTextbox
(AddInput alias), and AddKeybind. See the example for their options.

## Migration

UniversalUI.lua, its identical "universal ui" alias, and the old Example.lua have
been removed. Existing direct URLs to those deleted files must be changed to
MochiUI.lua. Loader.lua now returns MochiUI. This is a library change for scripts
that used UniversalUI: its extra APIs, including subtabs and color pickers, are
not provided by MochiUI.

Assets and license credits remain available. Mochi-Preview.png and the historical
REBRAND_REPORT.md / VALIDATION.md describe the older UI, not a verified current
MochiUI render. The older tests/run-tests.cjs suite targets the removed UniversalUI;
it is retained as historical reference. tests/run-performance.cjs checks MochiUI.

## Themes and performance

Moonlit Mochi is the default and fallback theme. Soft Kitty and Graphite are also
available. Valid saved theme preferences still restore. Winter Mode, snow, and
frost have been removed; SetSnowfall is no longer supported.

The interactive 3D character, drag rotation, zoom, reset, and automatic spinning
are enabled by default. AvatarPreview=false switches to a static headshot.
ReducedMotion controls UI tweens independently from avatar spin.

Lightweight mode defaults on and autosaves every three seconds using a timer.
AutoSaveInterval=0.75 restores the former save frequency. SaveSession and Unload
still save immediately. Sliders share drag listeners and skip duplicate callbacks
for unchanged snapped values.

See [PERFORMANCE.md](PERFORMANCE.md) for details and verification limits.
Run `node tests/run-performance.cjs` with Node and Luau installed for six focused
MochiUI checks. Set LUAU_BIN if Luau is not on PATH. The older
`tests/run-tests.cjs` targets the removed UniversalUI and remains historical.
