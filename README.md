# MochiUI

`MochiUI.lua` is the active UI library. `Loader.lua` downloads and returns it.
`MochiUI-Example.lua` demonstrates its current controls and Winter Mode.

## Use

```lua
local MochiUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/mochiloader/ui-d/main/MochiUI.lua"))()
local Window = MochiUI.CreateWindow({
    Brand = "Mochi",
    Title = "My Hub",
    Snowfall = false,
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
MochiUI render. The existing tests/ suite also targets the removed UniversalUI;
it is retained as historical reference and does not validate MochiUI.

## Performance

See [PERFORMANCE.md](PERFORMANCE.md) for the source review and recommended changes.
Snowfall=false hides snow but does not avoid allocating it. ReducedMotion currently
controls winter motion only; it does not disable all UI tweens or avatar spin.
No runtime optimization has been applied by this repository cleanup.
