local MochiUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/mochiloader/ui-d/main/MochiUI.lua"))()

local Lighting = game:GetService("Lighting")
local LocalPlayer = game:GetService("Players").LocalPlayer

local Window = MochiUI:CreateWindow({
	Title = "Mochi Hub",
	Subtitle = "Silk Glass • v6.0",
	Icon = "cat",
	Theme = "Moonlit Mochi",
	Width = 780,
	Height = 510,
	ToggleKey = Enum.KeyCode.RightControl,
	Blur = true,
})

-- ============================================================================
-- TAB 1: MAIN
-- ============================================================================
local MainTab = Window:CreateTab({ Name = "Main", Icon = "crosshair" })
local SubGeneral = MainTab:CreateSubTab("General")
local SubExtra = MainTab:CreateSubTab("Extra")

local CoreSec = SubGeneral:CreateSection("Controls", "Left")
local masterToggle = CoreSec:AddToggle({
	Title = "Enable System",
	Description = "Dims linked controls smoothly when off",
	Default = true,
	Flag = "MasterEnable",
})
local checkToggle = CoreSec:AddToggle({
	Title = "Smooth Tracking",
	Description = "Clean checkbox with subtle scale glide",
	Style = "Checkbox",
	Default = true,
	Flag = "SmoothTrack",
})
local fovSlider = CoreSec:AddSlider({
	Title = "Field of View",
	Min = 50,
	Max = 120,
	Default = 75,
	Step = 1,
	Suffix = "°",
	Flag = "FOV",
	Callback = function(v)
		local cam = workspace.CurrentCamera
		if cam then cam.FieldOfView = v end
	end,
})
CoreSec:AddDropdown({
	Title = "Target Mode",
	Options = { "Dynamic", "Nearest", "Centered", "Custom" },
	Default = "Dynamic",
	Flag = "TargetMode",
})
masterToggle:Link(checkToggle, fovSlider)

local RightSec = SubGeneral:CreateSection("Triggers & Actions", "Right")
RightSec:AddToggle({
	Title = "Quick Trigger",
	Description = "Right-click key pill for Hold / Toggle",
	Default = false,
	Keybind = Enum.KeyCode.Q,
	Mode = "Hold",
})
RightSec:AddSlider({
	Title = "Reaction Delay",
	Description = "Grab thumb for smooth liquid glass lens",
	Min = 0,
	Max = 250,
	Default = 130,
	Step = 5,
	Suffix = " ms",
})
RightSec:AddKeybind({
	Title = "Pulse Action",
	Default = Enum.KeyCode.F,
	Callback = function()
		Window:Notify({ Title = "Mochi Pulse", Content = "Keybind fired smoothly!", Type = "Success", Duration = 2.6 })
	end,
})
RightSec:AddButtonRow({
	Primary = {
		Title = "Confirm",
		Callback = function() Window:Notify({ Title = "Mochi Hub", Content = "Primary action executed.", Type = "Success", Duration = 2.6 }) end,
	},
	Secondary = {
		Title = "Reset",
		Callback = function()
			Window:Prompt({
				Title = "Reset Controls?",
				Content = "Restore Field of View and Smooth Tracking back to defaults.",
				ConfirmText = "Reset",
				CancelText = "Cancel",
				OnConfirm = function()
					fovSlider.Set(70, false)
					Window:Notify({ Title = "Restored", Content = "Default values restored.", Type = "Info", Duration = 2.4 })
				end,
			})
		end,
	},
})

local ExtraLeft = SubExtra:CreateSection("Extra Controls", "Left")
ExtraLeft:AddDropdown({
	Title = "Active Layers",
	Options = { "Highlights", "Tracers", "Names", "Distance" },
	Default = { "Highlights", "Names" },
	Multi = true,
})
ExtraLeft:AddInput({
	Title = "Custom Tag",
	Placeholder = "Enter tag...",
	Flag = "CustomTag",
	Callback = function(txt)
		if txt ~= "" then Window:Notify({ Title = "Saved", Content = "Tag set to: " .. txt, Type = "Info", Duration = 2.4 }) end
	end,
})

local ExtraRight = SubExtra:CreateSection("Toast Previews", "Right")
ExtraRight:AddButton({ Title = "Success Toast", Callback = function() Window:Notify({ Title = "Mochi Synced", Content = "Smooth glass notification.", Type = "Success", Duration = 3.2 }) end })
ExtraRight:AddButton({ Title = "Warning Toast", Callback = function() Window:Notify({ Title = "Heads Up", Content = "Click any toast to dismiss early.", Type = "Warning", Duration = 3.2 }) end })
ExtraRight:AddButton({ Title = "Error Toast", Danger = true, Callback = function() Window:Notify({ Title = "Action Blocked", Content = "Simulated error toast preview.", Type = "Error", Duration = 3.4 }) end })

-- ============================================================================
-- TAB 2: VISUALS
-- ============================================================================
local VisualsTab = Window:CreateTab({ Name = "Visuals", Icon = "eye" })
local VisLeft = VisualsTab:CreateSection("World", "Left")
VisLeft:AddSlider({
	Title = "Time of Day",
	Min = 0,
	Max = 24,
	Default = 14,
	Step = 0.5,
	Suffix = "h",
	Callback = function(v) Lighting.ClockTime = v end,
})
VisLeft:AddColorPicker({
	Title = "Ambient Tint",
	Default = Color3.fromRGB(244, 152, 198),
	Callback = function(c) Lighting.OutdoorAmbient = c end,
})

local VisRight = VisualsTab:CreateSection("About Mochi v6.0", "Right")
VisRight:AddParagraph({
	Title = "Silk Glass Edition",
	Content = "Rebuilt around deliberate, slow Exponential & Quint Out curves, a unified single-window glass loader, calm glacial ambient mist, and the Mochi Hub • 0m Dynamic Island.",
})

-- ============================================================================
-- TAB 3: PLAYER
-- ============================================================================
local PlayerTab = Window:CreateTab({ Name = "Player", Icon = "user" })
local MoveSec = PlayerTab:CreateSection("Movement", "Left")
local moveMaster = MoveSec:AddToggle({ Title = "Enable Movement", Default = true })
local walkSlider = MoveSec:AddSlider({
	Title = "WalkSpeed",
	Min = 8,
	Max = 64,
	Default = 16,
	Step = 1,
	Callback = function(v)
		local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum.WalkSpeed = v end
	end,
})
local jumpSlider = MoveSec:AddSlider({
	Title = "JumpHeight",
	Min = 4,
	Max = 35,
	Default = 7.2,
	Step = 0.2,
	Callback = function(v)
		local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum.UseJumpPower = false; hum.JumpHeight = v end
	end,
})
moveMaster:Link(walkSlider, jumpSlider)

local UtilSec = PlayerTab:CreateSection("Utilities", "Right")
UtilSec:AddButton({ Title = "Restore Defaults", Callback = function() walkSlider.Set(16, false); jumpSlider.Set(7.2, false) end })

