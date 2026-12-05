MOCHI HUB — ATELIER 2.0

A full visual rebuild of the supplied Mochi UniversalUI, using message.txt's
detached navigation/subtab layout and ui.txt's modular control/column ideas.

START HERE

UniversalUI.lua is the complete replacement library, including the original
Mochi public API, settings, controls, favorites, configs, session prompt,
search, loading stages, notifications, cursor and unload hooks.

The new layout separates the tab rail, header, section cards and bottom dock.
Custom tabs support two independent section columns and optional subtabs.
Section headers have collapse buttons. Search reopens a folded result's card.
Navigation is pinned open initially; the small minus/plus button toggles
pinning. Settings still offers hover expansion and both Mochi palettes.

LOCAL USE

1. Copy UniversalUI.lua into your Lua runtime's file workspace. This is the
   directory used by that runtime's readfile, which can differ from Desktop.
2. Execute UniversalUI.lua directly, or run Loader.lua from that workspace.
3. Run Example.lua for the sample Workspace tab and Advanced subtab.
   Example.lua loads the library itself, so it can be run on its own.

   local UI = assert(loadstring(readfile("UniversalUI.lua")))()
   local Window = UI.CreateWindow({Name = "Mochi Hub"})
   local Tab = Window:CreateTab({Name = "Tools", Icon = "lucide:layers"})
   local Card = Tab:CreateSection({Name = "General", Column = "Left"})
   Card:AddToggle({Name = "Enabled", Default = true})

HOSTED USE WITH YOUR EXISTING LOADER

Replace UniversalUI.lua in mochiloader/ui-d with this package's UniversalUI.lua.
Your existing remote Loader.lua already downloads that path, so feature scripts
using it can keep their existing loading code and API calls.

This repository hosts the Atelier replacement. Use the existing remote Loader.lua;
the local Loader.lua supplied in the original ZIP is not the hosted entry point.

STUDIO / ORDINARY ROBLOX DEVELOPMENT

Use UniversalUI.lua as a ModuleScript and require it from a client LocalScript.
The UI accepts an explicit Parent option and can use PlayerGui when a hidden
host is unavailable. File-based config features need their original runtime
file APIs. The complete custom icon atlas needs a Roblox image asset ID:

   _G.__MOCHI_UI_OPTIONS = {
       Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui"),
       IconAtlas = "rbxassetid://YOUR_UPLOADED_IMAGE_ID",
   }
   local UI = require(path.to.UniversalUI)

Upload assets/mochi-icons.png as an image for that IconAtlas value. In runtimes
with writefile/getcustomasset, the embedded atlas is cached automatically;
there is no extra icon module to download or execute.

SECTIONS AND SUBTABS

   local Left = Tab:CreateSection({Name = "General", Column = "Left"})
   local Right = Tab:CreateSection({Name = "Details", Column = "Right"})
   local Advanced = Tab:CreateSubTab({Name = "Advanced"})
   Advanced:CreateSection("Shortcuts"):AddLabel("Your shortcuts")
   Tab:Select()

Without Column, new sections alternate between Left and Right. Subtabs live
in the independent bottom dock. Existing Mochi code without subtabs continues
to work. Built-in Home, Settings and Icons use a scrolling stack of cards.

ICON LIBRARIES

56 icons are bundled: 43 Lucide, 6 Heroicons, 6 free Font Awesome solid icons,
and 1 Iconsax sample obtained through SVG Repo. See assets/icons.json for
source URLs, atlas rectangles, creator names and licenses.

The Icons tab includes all seven requested sources:
Font Awesome, Flaticon, SVG Repo, Iconsax, Lucide, Heroicons and ff0l's library.
Flaticon, SVG Repo's wider catalog, and ff0l are import sources. Their complete
web catalogs and premium fonts are not embedded. Names remain provider-specific.

Import an icon after converting it to a PNG and uploading it to Roblox:

   UI.IconRegistry.Register("flaticon:flower", "rbxassetid://123456")
   UI.IconRegistry.Register("svgrepo:leaf", "rbxassetid://234567")
   UI.IconRegistry.Register("ff0l:custom", "rbxassetid://345678")

Use the registered name with CreateTab({Icon = "flaticon:flower"}), or call
UI.IconRegistry.Apply(imageLabel, "flaticon:flower"). Direct Roblox image IDs
and runtime custom-asset URIs work too. Web page and raw SVG URLs do not render
directly in Roblox ImageLabels. Preserve each imported asset's creator credit.

   UI.IconRegistry.List("lucide", "heart")
   UI.IconRegistry.Resolve("heroicons:swatch")

Icons can be selected/copied in the Icons tab. If clipboard support is absent,
the selected name is available in the text field. Without an atlas image ID
or custom-asset support, navigation retains stock Roblox image fallbacks;
the icon shelf displays placeholders for bundled atlas entries.

CHECKS AND PREVIEW

The full source, local loader and example compile with the installed Luau
compiler. A deterministic mocked Roblox runtime checks initialization,
detached geometry, icon lookup/imports, controls, columns, subtab switching,
collapse/search expansion, the config bridge, reset and unload.

No Roblox Studio session was connected. Actual rendering, touch hit areas,
asset loading, animated transitions and filesystem-backed configs still need
an in-client check. Mochi-Preview.png is an illustrated design preview of the
sample Workspace, not a screenshot of a running Roblox client.

The original message.txt, ui.txt and online repository are unchanged.
