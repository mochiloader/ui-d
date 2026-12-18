local MochiUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/mochiloader/ui-d/main/MochiUI.lua"))()

local Window = MochiUI.CreateWindow({
	Brand = "Mochi",
	Title = "Test",
	Theme = "Winter Mode",
	Columns = 2,
	TabAlignment = "Left",
})

local TabOne = Window:CreateTab({ Name = "Test 1", Icon = "layers" })

local CardOne = TabOne:CreateSection({
	Name = "Test",
	Description = "Test description.",
	Icon = "sparkles",
	ShowInfo = true,
})
CardOne:AddToggle({ Name = "Test", Default = true })
CardOne:AddKeybind({ Name = "Test", Default = Enum.KeyCode.Q })
CardOne:AddDropdown({ Name = "Test", Options = { "Test", "Test 2", "Test 3" }, Default = "Test" })
CardOne:AddSlider({ Name = "Test", Min = 0, Max = 10, Default = 2, Increment = 0.01, Suffix = "units" })
CardOne:AddSlider({ Name = "Test", Min = 0, Max = 1, Default = 0, Increment = 0.01, Suffix = "seconds" })

local CardTwo = TabOne:CreateSection({
	Name = "Test",
	Description = "Test description.",
	Icon = "zap",
})
CardTwo:AddToggle({ Name = "Test", Default = false })
CardTwo:AddTextbox({ Name = "Test", Placeholder = "Test" })
CardTwo:AddButton({
	Name = "Test",
	Emphasized = true,
	Callback = function()
		Window:Notify("Test", "Test notification.", 3, "check")
	end,
})

local TabTwo = Window:CreateTab({ Name = "Test 2", Icon = "eye" })
local CardThree = TabTwo:CreateSection({ Name = "Test", Icon = "eye" })
CardThree:AddToggle({ Name = "Test", Default = true })
CardThree:AddSlider({ Name = "Test", Min = 0, Max = 100, Default = 50, Increment = 1, Suffix = "%" })

local WinterTab = Window:CreateTab({Name = "Winter Mode", Icon = "sparkles"})
local WinterCard = WinterTab:CreateSection({Name = "Winter Mode", Description = "Soft snow, crystalline corners and snow-capped sections.", Icon = "sparkles"})
WinterCard:AddToggle({Name = "Snowfall", Default = true, Callback = function(value) Window:SetSnowfall(value) end})
WinterCard:AddToggle({Name = "Reduce winter motion", Default = false, Callback = function(value) Window:SetReducedMotion(value) end})
WinterCard:AddButton({Name = "Winter notification", Callback = function() Window:Notify("Winter Mode", "A little frost, a little snowfall.", 3, "sparkles") end})
Window:SelectTab("Test 1")
