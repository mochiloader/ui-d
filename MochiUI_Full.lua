local MochiUI = (function()
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end

local BrandAssets={
	Mark={File="MochiUI-brand-091f02bd188d6023.png",Url="https://raw.githubusercontent.com/mochiloader/ui-d/main/assets/mochi-mark-v2.png",Size=1245250},
	Full={File="MochiUI-brand-a2c13bf25fd54858.png",Url="https://raw.githubusercontent.com/mochiloader/ui-d/main/assets/mochi-logo-v1.png",Size=1531263},
}

local BrandUris={}
local BrandWaiters={}
local function ValidBrandImage(bytes,asset)
	return type(bytes)=="string" and #bytes==asset.Size and bytes:sub(1,8)=="\137PNG\13\10\26\10"
end
local function RequestBrand(image,kind,overrides)
	if type(overrides)=="table" and type(overrides[kind])=="string" then image.Image=overrides[kind];return end
	if BrandUris[kind] then image.Image=BrandUris[kind];return end
	if BrandWaiters[kind] then table.insert(BrandWaiters[kind],image);return end
	BrandWaiters[kind]={image}
	task.spawn(function()
		local loader=type(getcustomasset)=="function" and getcustomasset or getsynasset
		local asset=BrandAssets[kind]
		if type(loader)~="function" or not asset then BrandWaiters[kind]=nil;return end
		local ok,uri=pcall(function()
			local cached=false
			if type(readfile)=="function" then
				local found,bytes=pcall(readfile,asset.File)
				cached=found and ValidBrandImage(bytes,asset)
			end
			if not cached then
				assert(type(writefile)=="function")
				local bytes=game:HttpGet(asset.Url)
				assert(ValidBrandImage(bytes,asset),"Invalid logo download")
				writefile(asset.File,bytes)
			end
			return loader(asset.File)
		end)
		local waiting=BrandWaiters[kind]
		BrandWaiters[kind]=nil
		if not ok or type(uri)~="string" or uri=="" then return end
		BrandUris[kind]=uri
		for _,target in ipairs(waiting)do if target.Parent then target.Image=uri end end
	end)
end

local MochiUI = {}
MochiUI.Version = "6.2.2"

local function makeFont(weight, style)
	local ok, f = pcall(function()
		return Font.new("rbxasset://fonts/families/BuilderSans.json", weight, style or Enum.FontStyle.Normal)
	end)
	if ok and f then return f end
	return Font.fromEnum(Enum.Font.GothamMedium)
end

local Fonts = {
	Regular = makeFont(Enum.FontWeight.Regular),
	Medium = makeFont(Enum.FontWeight.Medium),
	SemiBold = makeFont(Enum.FontWeight.SemiBold),
	Bold = makeFont(Enum.FontWeight.Bold),
}

local Icons = {
	home = "rbxassetid://98755624629571",
	sparkles = "rbxassetid://138635884129147",
	cat = "rbxassetid://124252153404931",
	sliders = "rbxassetid://85538382643347",
	settings = "rbxassetid://80758916183665",
	eye = "rbxassetid://100033680381365",
	palette = "rbxassetid://86350350950064",
	search = "rbxassetid://121018724060431",
	user = "rbxassetid://81589895647169",
	crosshair = "rbxassetid://134242818164054",
	info = "rbxassetid://124560466474914",
	alert = "rbxassetid://83898160590116",
	check = "rbxassetid://93898873302694",
	x = "rbxassetid://110786993356448",
	chevronDown = "rbxassetid://134243273101015",
	chevronRight = "rbxassetid://92473583511724",
	wand = "rbxassetid://82546429942392",
}

local function resolveIcon(icon)
	if type(icon) == "number" then return "rbxassetid://" .. tostring(icon) end
	if type(icon) ~= "string" or icon == "" then return Icons.sparkles end
	if icon:match("^rbxassetid://") or icon:match("^rbxasset://") then return icon end
	if icon:match("^%d+$") then return "rbxassetid://" .. icon end
	return Icons[icon:lower()] or Icons.sparkles
end

local AccentPresets = {
	{ Name = "Mochi", Primary = Color3.fromRGB(244, 152, 198), Secondary = Color3.fromRGB(190, 146, 248), OnAccent = Color3.fromRGB(22, 13, 24) },
	{ Name = "Pure", Primary = Color3.fromRGB(246, 248, 255), Secondary = Color3.fromRGB(194, 204, 224), OnAccent = Color3.fromRGB(18, 20, 26) },
	{ Name = "Ice", Primary = Color3.fromRGB(138, 208, 255), Secondary = Color3.fromRGB(84, 158, 255), OnAccent = Color3.fromRGB(12, 18, 28) },
	{ Name = "Violet", Primary = Color3.fromRGB(174, 138, 255), Secondary = Color3.fromRGB(130, 96, 248), OnAccent = Color3.fromRGB(248, 245, 255) },
	{ Name = "Mint", Primary = Color3.fromRGB(84, 224, 174), Secondary = Color3.fromRGB(52, 196, 188), OnAccent = Color3.fromRGB(12, 24, 20) },
	{ Name = "Rose", Primary = Color3.fromRGB(248, 124, 168), Secondary = Color3.fromRGB(232, 94, 142), OnAccent = Color3.fromRGB(255, 250, 252) },
}

local Themes = {
	["Moonlit Mochi"] = {
		WindowBG = Color3.fromRGB(16, 14, 22),
		CardBG = Color3.fromRGB(23, 20, 32),
		RowBG = Color3.fromRGB(29, 25, 40),
		RowHover = Color3.fromRGB(39, 34, 54),
		InputBG = Color3.fromRGB(17, 15, 25),
		DockBG = Color3.fromRGB(20, 17, 29),
		RimBright = Color3.fromRGB(255, 228, 242),
		RimDim = Color3.fromRGB(96, 82, 124),
		BorderSubtle = Color3.fromRGB(166, 144, 196),
		Accent = Color3.fromRGB(244, 152, 198),
		AccentSecondary = Color3.fromRGB(190, 146, 248),
		AccentSoft = Color3.fromRGB(54, 36, 64),
		OnAccent = Color3.fromRGB(22, 13, 24),
		TextMain = Color3.fromRGB(250, 247, 254),
		TextSub = Color3.fromRGB(172, 162, 192),
		TextDim = Color3.fromRGB(116, 106, 138),
		Success = Color3.fromRGB(80, 222, 164),
		Warning = Color3.fromRGB(250, 194, 68),
		Error = Color3.fromRGB(246, 114, 128),
		Knob = Color3.fromRGB(255, 252, 255),
		TrackOff = Color3.fromRGB(52, 46, 70),
	},
	["Liquid Glass"] = {
		WindowBG = Color3.fromRGB(18, 19, 24),
		CardBG = Color3.fromRGB(25, 27, 34),
		RowBG = Color3.fromRGB(32, 34, 42),
		RowHover = Color3.fromRGB(43, 46, 58),
		InputBG = Color3.fromRGB(16, 17, 22),
		DockBG = Color3.fromRGB(20, 21, 27),
		RimBright = Color3.fromRGB(255, 255, 255),
		RimDim = Color3.fromRGB(102, 108, 126),
		BorderSubtle = Color3.fromRGB(162, 170, 190),
		Accent = Color3.fromRGB(246, 248, 255),
		AccentSecondary = Color3.fromRGB(194, 204, 224),
		AccentSoft = Color3.fromRGB(48, 52, 64),
		OnAccent = Color3.fromRGB(18, 20, 26),
		TextMain = Color3.fromRGB(248, 250, 255),
		TextSub = Color3.fromRGB(166, 172, 188),
		TextDim = Color3.fromRGB(110, 116, 132),
		Success = Color3.fromRGB(72, 216, 156),
		Warning = Color3.fromRGB(250, 192, 56),
		Error = Color3.fromRGB(248, 112, 118),
		Knob = Color3.fromRGB(255, 255, 255),
		TrackOff = Color3.fromRGB(52, 56, 68),
	},
	["Soft Kitty"] = {
		WindowBG = Color3.fromRGB(255, 243, 249),
		CardBG = Color3.fromRGB(255, 250, 253),
		RowBG = Color3.fromRGB(252, 236, 244),
		RowHover = Color3.fromRGB(248, 222, 236),
		InputBG = Color3.fromRGB(248, 228, 239),
		DockBG = Color3.fromRGB(255, 246, 251),
		RimBright = Color3.fromRGB(255, 255, 255),
		RimDim = Color3.fromRGB(232, 180, 208),
		BorderSubtle = Color3.fromRGB(224, 172, 200),
		Accent = Color3.fromRGB(232, 104, 164),
		AccentSecondary = Color3.fromRGB(246, 152, 198),
		AccentSoft = Color3.fromRGB(250, 216, 234),
		OnAccent = Color3.fromRGB(255, 252, 254),
		TextMain = Color3.fromRGB(68, 38, 54),
		TextSub = Color3.fromRGB(136, 94, 116),
		TextDim = Color3.fromRGB(172, 132, 154),
		Success = Color3.fromRGB(54, 184, 126),
		Warning = Color3.fromRGB(224, 152, 34),
		Error = Color3.fromRGB(226, 72, 98),
		Knob = Color3.fromRGB(255, 255, 255),
		TrackOff = Color3.fromRGB(226, 196, 212),
	},
}

local ThemeNames = { "Moonlit Mochi", "Liquid Glass", "Soft Kitty" }

local Motion = { Speed = 1.0 }
local activeTweens = setmetatable({}, { __mode = "k" })

function Motion.Glide(inst, duration, props, style, dir, onDone)
	if not inst or not inst.Parent then return nil end
	local scaledDur = math.clamp((duration or 0.45) / math.clamp(Motion.Speed, 0.4, 2.0), 0.06, 2.5)
	local bucket = activeTweens[inst]
	if not bucket then
		bucket = {}
		activeTweens[inst] = bucket
	end
	for k in pairs(props) do
		if bucket[k] then
			pcall(function() bucket[k]:Cancel() end)
			bucket[k] = nil
		end
	end

	activeTweens[inst] = bucket
	local tw = TweenService:Create(
		inst,
		TweenInfo.new(scaledDur, style or Enum.EasingStyle.Exponential, dir or Enum.EasingDirection.Out),
		props
	)
	for k in pairs(props) do
		bucket[k] = tw
	end
	tw:Play()
	tw.Completed:Once(function(playState)
		for k in pairs(props) do
			if bucket[k] == tw then bucket[k] = nil end
		end
		if next(bucket) == nil then activeTweens[inst] = nil end
		if playState == Enum.PlaybackState.Completed and type(onDone) == "function" then
			onDone()
		end
	end)
	return tw
end

function Motion.Stop(instance)
	local bucket=activeTweens[instance]
	if not bucket then return end
	local tweens={}
	for _,tween in pairs(bucket) do tweens[tween]=true end
	for tween in pairs(tweens) do tween:Cancel() end
	activeTweens[instance]=nil
end

local function New(className, props)
	local inst = Instance.new(className)
	if inst:IsA("GuiObject") then inst.BorderSizePixel = 0 end
	if inst:IsA("TextButton") or inst:IsA("ImageButton") then inst.AutoButtonColor = false end
	if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
		inst.FontFace = Fonts.Medium
		inst.TextSize = 14
	end
	if inst:IsA("TextBox") then inst.ClearTextOnFocus = false end
	local parent = props and props.Parent
	if props then
		for k, v in pairs(props) do
			if k ~= "Parent" then inst[k] = v end
		end
	end
	if parent then inst.Parent = parent end
	return inst
end

local function Corner(parent, radius)
	return New("UICorner", { CornerRadius = UDim.new(0, radius or 12), Parent = parent })
end

local function Pad(parent, t, r, b, l)
	return New("UIPadding", {
		PaddingTop = UDim.new(0, t or 0),
		PaddingRight = UDim.new(0, r or t or 0),
		PaddingBottom = UDim.new(0, b or t or 0),
		PaddingLeft = UDim.new(0, l or r or t or 0),
		Parent = parent,
	})
end

local function SurfacePoint(position, surface)
	if not surface or not surface.Adornee then return Vector2.new(position.X,position.Y) end
	local camera=workspace.CurrentCamera
	if not camera then return nil end
	local part=surface.Adornee
	local ray=camera:ScreenPointToRay(position.X,position.Y)
	local normal=part.CFrame.ZVector
	local origin=part.Position+normal*(part.Size.Z/2)
	local denominator=ray.Direction:Dot(normal)
	if math.abs(denominator)<1e-6 then return nil end
	local distance=(origin-ray.Origin):Dot(normal)/denominator
	if distance<0 then return nil end
	local hit=part.CFrame:PointToObjectSpace(ray.Origin+ray.Direction*distance)
	return Vector2.new((hit.X/part.Size.X+.5)*surface.CanvasSize.X,(.5-hit.Y/part.Size.Y)*surface.CanvasSize.Y)
end

local function DragPointer(input)
	if input.UserInputType==Enum.UserInputType.Touch then
		local inset=game:GetService("GuiService"):GetGuiInset()
		for _,touch in ipairs(UserInputService:GetTouches()) do
			if touch==input then return Vector2.new(touch.Position.X+inset.X,touch.Position.Y+inset.Y),touch end
		end
		local touches=UserInputService:GetTouches()
		if #touches==1 then local touch=touches[1];return Vector2.new(touch.Position.X+inset.X,touch.Position.Y+inset.Y),touch end
		return Vector2.new(input.Position.X+inset.X,input.Position.Y+inset.Y),input
	end
	return UserInputService:GetMouseLocation(),input
end

local function PlanePoint(position, origin, normal)
	local camera=workspace.CurrentCamera
	if not camera then return nil end
	local ray=camera:ViewportPointToRay(position.X,position.Y)
	local denominator=ray.Direction:Dot(normal)
	if math.abs(denominator)<1e-6 then return nil end
	local distance=(origin-ray.Origin):Dot(normal)/denominator
	if distance<0 then return nil end
	return ray.Origin+ray.Direction*distance
end

local function SpawnRipple(button, clickPos, color)
	if not button or not button.Parent then return end
	local absPos = button.AbsolutePosition
	local absSize = button.AbsoluteSize
	local point=SurfacePoint(clickPos,button:FindFirstAncestorWhichIsA("SurfaceGui"))
	if not point then return end
	local lx = point.X - absPos.X
	local ly = point.Y - absPos.Y
	local maxDim = math.max(absSize.X, absSize.Y) * 2.4

	local rip = New("Frame", {
		Parent = button,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(lx, ly),
		Size = UDim2.fromOffset(0, 0),
		BackgroundColor3 = color or Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 0.78,
		ZIndex = button.ZIndex + 3,
	})
	Corner(rip, 999)

	Motion.Glide(rip, 0.72, { Size = UDim2.fromOffset(maxDim, maxDim), BackgroundTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, function()
		if rip.Parent then rip:Destroy() end
	end)
end

local function ShortKey(key)
	if typeof(key) ~= "EnumItem" or key == Enum.KeyCode.Unknown then return "None" end
	local map = {
		RightControl = "R Ctrl", LeftControl = "L Ctrl",
		RightShift = "R Shift", LeftShift = "L Shift",
		RightAlt = "R Alt", LeftAlt = "L Alt",
		Return = "Enter", BackSlash = "\\",
	}
	return map[key.Name] or key.Name
end

local function RoundStep(val, step)
	step = tonumber(step) or 1
	if step <= 0 then return val end
	local snapped = math.floor(val / step + 0.5) * step
	local places = math.max(0, math.ceil(-math.log10(step)))
	return tonumber(string.format("%." .. tostring(math.min(places, 4)) .. "f", snapped)) or snapped
end

function MochiUI:CreateWindow(options)
	options = type(options) == "table" and options or {}

	local initialTouch=UserInputService.PreferredInput==Enum.PreferredInput.Touch
	local initialViewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920,1080)
	local initW=math.clamp(tonumber(options.Width)or 780,initialTouch and 280 or 620,1120)
	local initH=math.clamp(tonumber(options.Height)or 510,initialTouch and 240 or 420,780)
	if initialTouch and options.MobileAutoSize~=false then initW=math.max(260,math.min(initW,initialViewport.X-28));initH=math.max(240,math.min(initH,initialViewport.Y-112))end
	local themeName = Themes[options.Theme] and options.Theme or "Moonlit Mochi"

	local T = {}
	local themeHooks = {}
	local connections = {}

	local function loadPalette(name)
		local p = Themes[name] or Themes["Moonlit Mochi"]
		themeName = Themes[name] and name or "Moonlit Mochi"
		for k, v in pairs(p) do T[k] = v end
	end
	loadPalette(themeName)

	local function OnTheme(fn) table.insert(themeHooks, fn) end
	local function ApplyTheme(anim)
		for i = #themeHooks, 1, -1 do
			local ok = pcall(themeHooks[i], anim)
			if not ok then table.remove(themeHooks, i) end
		end
	end
	local function Track(conn) table.insert(connections, conn); return conn end

	local function SpecularRim(parent, thickness, baseTrans)
		local st = New("UIStroke", {
			Parent = parent,
			Color = Color3.fromRGB(255, 255, 255),
			Thickness = thickness or 1.15,
			Transparency = baseTrans or 0.48,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		})
		local grad = New("UIGradient", {
			Parent = st,
			Rotation = 135,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, T.RimBright),
				ColorSequenceKeypoint.new(0.45, T.RimDim),
				ColorSequenceKeypoint.new(0.65, T.RimDim),
				ColorSequenceKeypoint.new(1, T.RimBright),
			}),
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.14),
				NumberSequenceKeypoint.new(0.45, 0.74),
				NumberSequenceKeypoint.new(0.6, 0.74),
				NumberSequenceKeypoint.new(1, 0.28),
			}),
		})
		OnTheme(function()
			if grad.Parent then
				grad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, T.RimBright),
					ColorSequenceKeypoint.new(0.45, T.RimDim),
					ColorSequenceKeypoint.new(0.65, T.RimDim),
					ColorSequenceKeypoint.new(1, T.RimBright),
				})
			end
		end)
		return st, grad
	end

	local function SubtleStroke(parent, transparency, thickness)
		local st = New("UIStroke", {
			Parent = parent,
			Color = T.BorderSubtle,
			Transparency = transparency or 0.84,
			Thickness = thickness or 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		})
		OnTheme(function() if st.Parent then st.Color = T.BorderSubtle end end)
		return st
	end

	local function AccentGrad(parent, rot)
		local grad = New("UIGradient", {
			Parent = parent,
			Rotation = rot or 0,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, T.Accent),
				ColorSequenceKeypoint.new(1, T.AccentSecondary),
			}),
		})
		OnTheme(function()
			if grad.Parent then
				grad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, T.Accent),
					ColorSequenceKeypoint.new(1, T.AccentSecondary),
				})
			end
		end)
		return grad
	end

	local guiParent = LocalPlayer:WaitForChild("PlayerGui")
	pcall(function()
		if type(gethui) == "function" then
			local h = gethui()
			if h then guiParent = h end
		end
	end)

	local oldGui = guiParent:FindFirstChild("MochiUI_Interface")
	if oldGui then oldGui:Destroy() end

	local Screen = New("ScreenGui", {
		Name = "MochiUI_Interface",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ScreenInsets = Enum.ScreenInsets.None,
		ClipToDeviceSafeArea = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 100,
		Parent = guiParent,
	})

	local Viewport = New("Frame", {
		Parent = Screen, Name = "Viewport", Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
	})

	local oldBlur = Lighting:FindFirstChild("MochiUI_Blur")
	if oldBlur then oldBlur:Destroy() end
	local BlurEffect = Instance.new("BlurEffect")
	BlurEffect.Name = "MochiUI_Blur"
	BlurEffect.Size = 0
	BlurEffect.Enabled = true
	BlurEffect.Parent = Lighting

	local state = {
		Open = false,
		Destroyed = false,
		StartTime = os.clock(),
		ToggleKey = options.ToggleKey or Enum.KeyCode.RightControl,
		WinWidth = initW,
		WinHeight = initH,
		UserScale = 1.0,
		TransitionId = 0,
		HasDragged = false,
		World = nil,
		WorldBusy = false,
		RecallKey = options.RecallKey or Enum.KeyCode.R,
		ShowRecallButton = options.ShowRecallButton ~= false,
		GlassClarity = 30,
		BlurEnabled = options.Blur ~= false,
		BlurStrength = 18,
		SavedPosition = UDim2.fromScale(0.5, 0.5),
		CurrentTab = nil,
		CurrentTabIndex = 0,
		Tabs = {},
		ListeningKeybind = nil,
		AllItems = {},
		Flags = {},
		FlagCounts = {},
		IsTouch = initialTouch,
		UserResized = false,
	}

	local Responsive={Hooks={}}
	function Responsive:Add(hook)table.insert(self.Hooks,hook);hook()end
	function Responsive:Update()end
	local clampWorldFrame
	local function uiPoint(position)
		return SurfacePoint(position,state.World and state.World.Gui)
	end

	local function getGlassBgTrans()
		return math.clamp(0.06 + (state.GlassClarity / 100) * 0.40, 0.06, 0.52)
	end

	local Island = New("TextButton", {
		Parent = Screen,
		Name = "MochiIsland",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, -44),
		Size = UDim2.fromOffset(188, 34),
		BackgroundColor3 = T.DockBG,
		BackgroundTransparency = 0.16,
		Text = "",
		ClipsDescendants = true,
		ZIndex = 140,
	})
	Corner(Island, 99)
	local islandRim = SpecularRim(Island, 1.15, 0.38)
	local islandScale = New("UIScale", { Parent = Island, Scale = 1 })

	local islandIc = New("ImageLabel", {
		Parent = Island,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 11, 0.5, 0),
		Size = UDim2.fromOffset(26, 26),
		BackgroundTransparency = 1,
		ScaleType = Enum.ScaleType.Fit,
		Image = resolveIcon(options.Icon or "cat"),
		ImageColor3 = Color3.fromRGB(255,255,255),
		ZIndex = 141,
	})
	RequestBrand(islandIc,"Mark",options.BrandAssets)

	local islandTitle = New("TextLabel", {
		Parent = Island,
		Position = UDim2.fromOffset(40, 0),
		Size = UDim2.new(0, 84, 1, 0),
		BackgroundTransparency = 1,
		Text = tostring(options.Title or "Mochi Hub"),
		FontFace = Fonts.Bold,
		TextSize = 12,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 141,
	})

	local islandDot = New("Frame", {
		Parent = Island,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -38, 0.5, 0),
		Size = UDim2.fromOffset(6, 6),
		BackgroundColor3 = T.Success,
		ZIndex = 141,
	})
	Corner(islandDot, 99)

	local islandTimer = New("TextLabel", {
		Parent = Island,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -11, 0.5, 0),
		Size = UDim2.fromOffset(24, 18),
		BackgroundTransparency = 1,
		Text = "0m",
		FontFace = Fonts.Medium,
		TextSize = 11,
		TextColor3 = T.TextSub,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 141,
	})

	OnTheme(function()
		Island.BackgroundColor3 = T.DockBG
		islandIc.ImageColor3 = Color3.fromRGB(255,255,255)
		islandTitle.TextColor3 = T.TextMain
		islandTimer.TextColor3 = T.TextSub
	end)

	task.spawn(function()
		while not state.Destroyed do
			local mins = math.floor((os.clock() - state.StartTime) / 60)
			if islandTimer.Parent then
				islandTimer.Text = (mins < 60) and (tostring(mins) .. "m") or (tostring(math.floor(mins / 60)) .. "h")
			end
			task.wait(5)
		end
	end)

	local ToastStack = New("Frame", {
		Parent = Screen,
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -20, 1, -20),
		Size = UDim2.fromOffset(316, 420),
		BackgroundTransparency = 1,
		ZIndex = 200,
	})
	New("UIListLayout", {
		Parent = ToastStack,
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		Padding = UDim.new(0, 10),
	})

	local toastOrder = 0
	local function Notify(cfg)
		cfg = type(cfg) == "table" and cfg or { Title = tostring(cfg) }
		toastOrder += 1
		local duration = tonumber(cfg.Duration) or 3.6
		local kind = cfg.Type or "Info"
		local accentCol = T.Accent
		local iconName = "info"
		if kind == "Success" then accentCol = T.Success; iconName = "check"
		elseif kind == "Warning" then accentCol = T.Warning; iconName = "alert"
		elseif kind == "Error" then accentCol = T.Error; iconName = "x" end

		local holder = New("Frame", {
			Parent = ToastStack,
			LayoutOrder = toastOrder,
			Size = UDim2.fromOffset(308, 0),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			ZIndex = 201,
		})

		local card = New("TextButton", {
			Parent = holder,
			Text = "",
			Position = UDim2.fromOffset(324, 0),
			Size = UDim2.fromOffset(308, 66),
			BackgroundColor3 = T.CardBG,
			BackgroundTransparency = 0.08,
			ClipsDescendants = true,
			ZIndex = 202,
		})
		Corner(card, 14)
		local cStroke = New("UIStroke", { Parent = card, Color = accentCol, Transparency = 0.52, Thickness = 1 })

		local badge = New("Frame", {
			Parent = card,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 12, 0.5, 0),
			Size = UDim2.fromOffset(34, 34),
			BackgroundColor3 = accentCol,
			BackgroundTransparency = 0.85,
			ZIndex = 203,
		})
		Corner(badge, 10)
		New("ImageLabel", {
			Parent = badge,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(16, 16),
			BackgroundTransparency = 1,
			Image = resolveIcon(cfg.Icon or iconName),
			ImageColor3 = accentCol,
			ZIndex = 204,
		})
		New("TextLabel", {
			Parent = card,
			Position = UDim2.fromOffset(56, 12),
			Size = UDim2.new(1, -68, 0, 17),
			BackgroundTransparency = 1,
			Text = tostring(cfg.Title or "Mochi Hub"),
			FontFace = Fonts.SemiBold,
			TextSize = 13,
			TextColor3 = T.TextMain,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 203,
		})
		New("TextLabel", {
			Parent = card,
			Position = UDim2.fromOffset(56, 31),
			Size = UDim2.new(1, -68, 0, 17),
			BackgroundTransparency = 1,
			Text = tostring(cfg.Content or ""),
			FontFace = Fonts.Regular,
			TextSize = 11,
			TextColor3 = T.TextSub,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 203,
		})
		local bar = New("Frame", {
			Parent = card,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 12, 1, -2),
			Size = UDim2.new(1, -24, 0, 2),
			BackgroundColor3 = accentCol,
			BackgroundTransparency = 0.2,
			ZIndex = 204,
		})
		Corner(bar, 99)

		Motion.Glide(holder, 0.52, { Size = UDim2.fromOffset(308, 66) })
		Motion.Glide(card, 0.62, { Position = UDim2.fromOffset(0, 0) })

		local barTw = TweenService:Create(bar, TweenInfo.new(duration, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 0, 2) })
		barTw:Play()

		local dismissed = false
		local function dismiss()
			if dismissed then return end
			dismissed = true
			barTw:Cancel()
			Motion.Glide(card, 0.48, { Position = UDim2.fromOffset(324, 0) }, Enum.EasingStyle.Quint)
			task.delay(0.22, function()
				if holder.Parent then
					Motion.Glide(holder, 0.42, { Size = UDim2.fromOffset(308, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, function()
						if holder.Parent then holder:Destroy() end
					end)
				end
			end)
		end

		card.Activated:Connect(dismiss)
		card.MouseEnter:Connect(function() Motion.Glide(cStroke, 0.3, { Transparency = 0.18 }, Enum.EasingStyle.Quint) end)
		card.MouseLeave:Connect(function() Motion.Glide(cStroke, 0.3, { Transparency = 0.52 }, Enum.EasingStyle.Quint) end)
		task.delay(duration, dismiss)
	end

	local WindowRoot = New("Frame", {
		Parent = Viewport,
		Name = "MochiWindowRoot",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(0, 0),
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 10,
	})

	local WindowSurface = New("Frame", {
		Parent = WindowRoot, Name = "WindowSurface", AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(state.WinWidth, state.WinHeight), BackgroundTransparency = 1,
	})
	local WindowScale = New("UIScale", { Parent = WindowSurface, Scale = 0.94 })
	local function fittedScale()
		local size = Viewport.AbsoluteSize
		if size.X <= 0 or size.Y <= 0 then return state.UserScale end
		return math.min(state.UserScale, math.max(1, size.X - 40) / state.WinWidth,
			math.max(1, size.Y - 112) / state.WinHeight)
	end
	local function boundedPosition(position)
		local size = Viewport.AbsoluteSize
		if size.X <= 0 or size.Y <= 0 then return position end
		local scale = fittedScale()
		local halfW, halfH = state.WinWidth * scale / 2, state.WinHeight * scale / 2
		local x = math.clamp(size.X * position.X.Scale + position.X.Offset, halfW + 12, size.X - halfW - 12)
		local y = math.clamp(size.Y * position.Y.Scale + position.Y.Offset, halfH + 48, size.Y - halfH - 12)
		return UDim2.new(0.5, x - size.X / 2, 0.5, y - size.Y / 2)
	end
	local function refreshViewport()
		if state.Destroyed then return end
		if state.Resizing then state.PendingViewport=true;return end
		state.IsTouch=UserInputService.PreferredInput==Enum.PreferredInput.Touch
		local size=Viewport.AbsoluteSize
		if not state.World and state.IsTouch and options.MobileAutoSize~=false then
			state.WinWidth=math.max(260,math.min(state.UserResized and state.WinWidth or(tonumber(options.Width)or 780),size.X-28))
			state.WinHeight=math.max(240,math.min(state.UserResized and state.WinHeight or(tonumber(options.Height)or 510),size.Y-112))
			WindowSurface.Size=UDim2.fromOffset(state.WinWidth,state.WinHeight)
		end
		Responsive:Update()
		if state.World then return end
		state.SavedPosition=state.HasDragged and boundedPosition(state.SavedPosition)or UDim2.fromScale(.5,.5)
		if state.Open then
			Motion.Glide(WindowScale,.24,{Scale=fittedScale()},Enum.EasingStyle.Sine)
			Motion.Glide(WindowRoot,.24,{Position=state.SavedPosition},Enum.EasingStyle.Sine)
		end
	end

	Track(Viewport:GetPropertyChangedSignal("AbsoluteSize"):Connect(refreshViewport))

	local Shadow = New("ImageLabel", {
		Parent = WindowSurface,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 8),
		Size = UDim2.new(1, 72, 1, 72),
		BackgroundTransparency = 1,
		Image = "rbxassetid://6014261993",
		ImageColor3 = Color3.fromRGB(0, 0, 0),
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(49, 49, 450, 450),
		ZIndex = 9,
	})

	local MainCanvas = New("CanvasGroup", {
		Parent = WindowSurface,
		Name = "MainCanvas",
		ClipsDescendants = true,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = T.WindowBG,
		BackgroundTransparency = getGlassBgTrans(),
		GroupTransparency = 1,
		ZIndex = 11,
	})
	local MainCorner = Corner(MainCanvas, 20)
	SpecularRim(MainCanvas, 1.2, 0.36)

	OnTheme(function(anim)
		local tr = getGlassBgTrans()
		if anim then
			Motion.Glide(MainCanvas, 0.55, { BackgroundColor3 = T.WindowBG, BackgroundTransparency = tr }, Enum.EasingStyle.Quint)
		else
			MainCanvas.BackgroundColor3 = T.WindowBG
			MainCanvas.BackgroundTransparency = tr
		end
	end)

	local AppLayer = New("Frame", {
		Parent = MainCanvas,
		Name = "AppLayer",
		Position = UDim2.fromOffset(0, 14),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 14,
	})

	local LoaderLayer = New("Frame", {
		Parent = MainCanvas,
		Name = "UnifiedLoader",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 70,
	})

	local LoaderCenter = New("Frame", {
		Parent = LoaderLayer,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 10),
		Size = UDim2.fromOffset(280, 204),
		BackgroundTransparency = 1,
		ZIndex = 71,
	})

	local LoaderBadge = New("Frame", {
		Parent = LoaderCenter,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 0),
		Size = UDim2.fromOffset(236, 118),
		BackgroundColor3 = T.AccentSoft,
		BackgroundTransparency = 1,
		ZIndex = 72,
	})
	Corner(LoaderBadge, 16)

	local LoaderIc = New("ImageLabel", {
		Parent = LoaderBadge,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(236, 118),
		BackgroundTransparency = 1,
		ScaleType = Enum.ScaleType.Fit,
		Image = resolveIcon(options.Icon or "cat"),
		ImageColor3 = Color3.fromRGB(255,255,255),
		ZIndex = 73,
	})
	RequestBrand(LoaderIc,"Full",options.BrandAssets)

	local LoaderTitle = New("TextLabel", {
		Parent = LoaderCenter,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 130),
		Size = UDim2.new(1, 0, 0, 22),
		BackgroundTransparency = 1,
		Text = tostring(options.Title or "Mochi Hub"),
		FontFace = Fonts.Bold,
		TextSize = 18,
		TextColor3 = T.TextMain,
		ZIndex = 72,
	})

	local LoaderSub = New("TextLabel", {
		Parent = LoaderCenter,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 156),
		Size = UDim2.new(1, 0, 0, 16),
		BackgroundTransparency = 1,
		Text = "Preparing interface...",
		FontFace = Fonts.Regular,
		TextSize = 12,
		TextColor3 = T.TextSub,
		ZIndex = 72,
	})

	local LoaderTrack = New("Frame", {
		Parent = LoaderCenter,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 184),
		Size = UDim2.fromOffset(180, 4),
		BackgroundColor3 = T.TrackOff,
		BackgroundTransparency = 0.35,
		ZIndex = 72,
	})
	Corner(LoaderTrack, 99)

	local LoaderFill = New("Frame", {
		Parent = LoaderTrack,
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		ZIndex = 73,
	})
	Corner(LoaderFill, 99)
	AccentGrad(LoaderFill, 0)

	local Header = New("Frame", {
		Parent = AppLayer,
		Size = UDim2.new(1, 0, 0, 64),
		BackgroundTransparency = 1,
		ZIndex = 20,
	})

	local Grabber = New("Frame", {
		Parent = Header,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 9),
		Size = UDim2.fromOffset(42, 4),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 0.7,
		ZIndex = 22,
	})
	Corner(Grabber, 99)

	local BrandSlot = New("Frame", {
		Parent = Header,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 22, 0.5, 2),
		Size = UDim2.fromOffset(34, 34),
		BackgroundColor3 = T.AccentSoft,
		BackgroundTransparency = 1,
		ZIndex = 22,
	})
	Corner(BrandSlot, 11)

	local BrandIcon = New("ImageLabel", {
		Parent = BrandSlot,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(38, 38),
		BackgroundTransparency = 1,
		ScaleType = Enum.ScaleType.Fit,
		Image = resolveIcon(options.Icon or "cat"),
		ImageColor3 = Color3.fromRGB(255,255,255),
		ZIndex = 23,
	})
	RequestBrand(BrandIcon,"Mark",options.BrandAssets)

	local TitleLbl = New("TextLabel", {
		Parent = Header,
		Position = UDim2.fromOffset(66, 15),
		Size = UDim2.fromOffset(220, 18),
		BackgroundTransparency = 1,
		Text = tostring(options.Title or "Mochi Hub"),
		FontFace = Fonts.Bold,
		TextSize = 15,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 22,
	})

	local SubLbl = New("TextLabel", {
		Parent = Header,
		Position = UDim2.fromOffset(66, 34),
		Size = UDim2.fromOffset(240, 14),
		BackgroundTransparency = 1,
		Text = tostring(options.Subtitle or "Silk Glass • v6.0"),
		FontFace = Fonts.Regular,
		TextSize = 11,
		TextColor3 = T.TextSub,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 22,
	})

	OnTheme(function()
		BrandSlot.BackgroundColor3 = T.AccentSoft
		BrandIcon.ImageColor3 = Color3.fromRGB(255,255,255)
		TitleLbl.TextColor3 = T.TextMain
		SubLbl.TextColor3 = T.TextSub
	end)

	local SettingsButton=New("TextButton",{
		Parent=Header,Name="SettingsButton",AnchorPoint=Vector2.new(1,.5),
		Position=UDim2.new(1,-98,0,34),Size=UDim2.fromOffset(32,32),Text="",
		BackgroundColor3=T.InputBG,BackgroundTransparency=.28,ZIndex=24,
	})
	Corner(SettingsButton,10);SubtleStroke(SettingsButton,.74,1)
	local WorldButton=New("TextButton",{
		Parent=Header,Name="WorldModeButton",AnchorPoint=Vector2.new(1,.5),
		Position=UDim2.new(1,-60,.5,2),Size=UDim2.fromOffset(32,32),
		Text="3D",FontFace=Fonts.Bold,TextSize=11,TextColor3=T.TextMain,
		BackgroundColor3=T.InputBG,BackgroundTransparency=.28,ZIndex=24,
	})
	Corner(WorldButton,10)
	SubtleStroke(WorldButton,.74,1)
	OnTheme(function() WorldButton.TextColor3=T.TextMain end)

	local SearchPill = New("Frame", {
		Parent = Header,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -100, 0.5, 2),
		Size = UDim2.fromOffset(192, 32),
		BackgroundColor3 = T.InputBG,
		BackgroundTransparency = 0.28,
		ZIndex = 22,
	})
	Corner(SearchPill, 99)
	local searchStroke = SubtleStroke(SearchPill, 0.74, 1)

	local searchIc = New("ImageLabel", {
		Parent = SearchPill,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 12, 0.5, 0),
		Size = UDim2.fromOffset(13, 13),
		BackgroundTransparency = 1,
		Image = Icons.search,
		ImageColor3 = T.TextDim,
		ZIndex = 23,
	})

	local SearchBox = New("TextBox", {
		Parent = SearchPill,
		Position = UDim2.fromOffset(32, 0),
		Size = UDim2.new(1, -42, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = "Search Mochi...",
		PlaceholderColor3 = T.TextDim,
		TextColor3 = T.TextMain,
		FontFace = Fonts.Regular,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 23,
	})

	OnTheme(function()
		SearchPill.BackgroundColor3 = T.InputBG
		searchIc.ImageColor3 = T.TextDim
		SearchBox.PlaceholderColor3 = T.TextDim
		SearchBox.TextColor3 = T.TextMain
	end)

	SearchBox.Focused:Connect(function()
		Motion.Glide(SearchPill, 0.42, { Size = UDim2.fromOffset(232, 32) })
		Motion.Glide(searchStroke, 0.35, { Color = T.Accent, Transparency = 0.28 }, Enum.EasingStyle.Quint)
		Motion.Glide(searchIc, 0.35, { ImageColor3 = T.Accent }, Enum.EasingStyle.Quint)
	end)
	SearchBox.FocusLost:Connect(function()
		Motion.Glide(SearchPill, 0.42, { Size = UDim2.fromOffset(192, 32) })
		Motion.Glide(searchStroke, 0.35, { Color = T.BorderSubtle, Transparency = 0.74 }, Enum.EasingStyle.Quint)
		Motion.Glide(searchIc, 0.35, { ImageColor3 = T.TextDim }, Enum.EasingStyle.Quint)
	end)
	SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
		local q = SearchBox.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")
		for _, item in ipairs(state.AllItems) do
			if item.Frame and item.Frame.Parent then
				item.Frame.Visible = (q == "") or (item.SearchText:find(q, 1, true) ~= nil)
			end
		end
	end)

	local CloseBtn = New("TextButton", {
		Parent = Header,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -22, 0.5, 2),
		Size = UDim2.fromOffset(30, 30),
		BackgroundColor3 = T.RowBG,
		BackgroundTransparency = 0.38,
		Text = "",
		ZIndex = 22,
	})
	Corner(CloseBtn, 99)
	SubtleStroke(CloseBtn, 0.76, 1)
	local closeScale = New("UIScale", { Parent = CloseBtn, Scale = 1 })
	local closeIc = New("ImageLabel", {
		Parent = CloseBtn,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
		Image = Icons.x,
		ImageColor3 = T.TextSub,
		ZIndex = 23,
	})
	OnTheme(function() CloseBtn.BackgroundColor3 = T.RowBG; closeIc.ImageColor3 = T.TextSub end)
	CloseBtn.MouseEnter:Connect(function()
		Motion.Glide(closeScale, 0.32, { Scale = 1.08 }, Enum.EasingStyle.Quint)
		Motion.Glide(CloseBtn, 0.32, { BackgroundColor3 = T.Error, BackgroundTransparency = 0.16 }, Enum.EasingStyle.Quint)
		Motion.Glide(closeIc, 0.32, { ImageColor3 = Color3.fromRGB(255, 255, 255) }, Enum.EasingStyle.Quint)
	end)
	CloseBtn.MouseLeave:Connect(function()
		Motion.Glide(closeScale, 0.36, { Scale = 1 }, Enum.EasingStyle.Quint)
		Motion.Glide(CloseBtn, 0.36, { BackgroundColor3 = T.RowBG, BackgroundTransparency = 0.38 }, Enum.EasingStyle.Quint)
		Motion.Glide(closeIc, 0.36, { ImageColor3 = T.TextSub }, Enum.EasingStyle.Quint)
	end)

	local ContentStage = New("Frame", {
		Parent = AppLayer,
		Position = UDim2.fromOffset(0, 64),
		Size = UDim2.new(1, 0, 1, -138),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 14,
	})

	local DockWrap = New("Frame", {
		Parent = AppLayer,
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -16),
		Size = UDim2.fromOffset(0, 52),
		AutomaticSize = Enum.AutomaticSize.None,
		BackgroundColor3 = T.DockBG,
		BackgroundTransparency = 0.16,
		ZIndex = 24,
	})
	Corner(DockWrap, 26)
	SpecularRim(DockWrap, 1.15, 0.38)
	OnTheme(function(anim)
		if anim then Motion.Glide(DockWrap, 0.5, { BackgroundColor3 = T.DockBG }, Enum.EasingStyle.Quint) else DockWrap.BackgroundColor3 = T.DockBG end
	end)

	local DockItems = New("ScrollingFrame", {
		Parent = DockWrap,
		Size = UDim2.fromScale(1, 1),
		AutomaticSize = Enum.AutomaticSize.None,
		AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.fromOffset(0,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ClipsDescendants=true,
		BackgroundTransparency = 1,
		ZIndex = 26,
	})
	Pad(DockItems, 5, 6, 5, 6)
	New("UIListLayout", {
		Parent = DockItems,
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 4),
	})

	local ModalBackdrop = New("Frame", {
		Parent = MainCanvas,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(6, 8, 12),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 80,
	})
	Corner(ModalBackdrop, 20)

	local ModalCard = New("Frame", {
		Parent = ModalBackdrop,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(350, 166),
		BackgroundColor3 = T.CardBG,
		BackgroundTransparency = 0.04,
		ZIndex = 81,
	})
	Corner(ModalCard, 18)
	SpecularRim(ModalCard, 1.2, 0.36)
	local modalScale = New("UIScale", { Parent = ModalCard, Scale = 0.92 })

	local modalTitle = New("TextLabel", {
		Parent = ModalCard, Position = UDim2.fromOffset(22, 18), Size = UDim2.new(1, -44, 0, 20),
		BackgroundTransparency = 1, Text = "Confirm", FontFace = Fonts.Bold, TextSize = 15, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 82,
	})
	local modalBody = New("TextLabel", {
		Parent = ModalCard, Position = UDim2.fromOffset(22, 46), Size = UDim2.new(1, -44, 0, 56),
		BackgroundTransparency = 1, Text = "", FontFace = Fonts.Regular, TextSize = 12, TextColor3 = T.TextSub, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 82,
	})
	local modalOk = New("TextButton", {
		Parent = ModalCard, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -20, 1, -18), Size = UDim2.fromOffset(104, 34),
		BackgroundColor3 = T.Accent, Text = "Confirm", FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = T.OnAccent, ClipsDescendants = true, ZIndex = 82,
	})
	Corner(modalOk, 10)
	local modalCancel = New("TextButton", {
		Parent = ModalCard, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -132, 1, -18), Size = UDim2.fromOffset(94, 34),
		BackgroundColor3 = T.RowBG, Text = "Cancel", FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = T.TextMain, ClipsDescendants = true, ZIndex = 82,
	})
	Corner(modalCancel, 10)
	SubtleStroke(modalCancel, 0.72, 1)

	local promptOkCb, promptCancelCb
	local function closePrompt()
		Motion.Glide(modalScale, 0.42, { Scale = 0.92 }, Enum.EasingStyle.Quint)
		Motion.Glide(ModalBackdrop, 0.42, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, function()
			if ModalBackdrop.Parent then ModalBackdrop.Visible = false end
		end)
	end
	modalOk.Activated:Connect(function() local cb = promptOkCb; closePrompt(); if type(cb) == "function" then task.spawn(cb) end end)
	modalCancel.Activated:Connect(function() local cb = promptCancelCb; closePrompt(); if type(cb) == "function" then task.spawn(cb) end end)

	local Window = {}

	function Window:SetOpen(open)
		if state.World then if not open then self:SetWorldMode(false) end;return end
		if state.WorldBusy or state.Resizing then return end
		open = open == true
		if state.Destroyed or state.Open == open then return end
		state.TransitionId += 1
		local transitionId = state.TransitionId
		state.Open = open
		if open then
			WindowRoot.Visible = true
			if state.Loaded then
				AppLayer.Visible = false
				task.delay(0.14, function()
					if state.Destroyed or state.TransitionId ~= transitionId or not state.Open then return end
					AppLayer.Position = UDim2.fromOffset(0, 8)
					AppLayer.Visible = true
					Motion.Glide(AppLayer, 0.24, { Position = UDim2.fromOffset(0, 0) })
				end)
			end

			WindowRoot.Position = UDim2.new(0.5, 0, 0, 27)
			WindowSurface.Size = UDim2.fromOffset(188, 34)
			MainCorner.CornerRadius = UDim.new(0, 15)
			WindowScale.Scale = 1
			MainCanvas.GroupTransparency = 0.85

			Motion.Glide(WindowRoot, 0.48, { Position = state.SavedPosition })
			Motion.Glide(WindowSurface, 0.48, { Size = UDim2.fromOffset(state.WinWidth, state.WinHeight) })
			Motion.Glide(MainCorner, 0.68, { CornerRadius = UDim.new(0, 20) })
			Motion.Glide(WindowScale, 0.68, { Scale = fittedScale() })
			Motion.Glide(MainCanvas, 0.52, { GroupTransparency = 0 }, Enum.EasingStyle.Quint)
			Motion.Glide(Shadow, 0.68, { ImageTransparency = 0.42 }, Enum.EasingStyle.Quint)
			if state.BlurEnabled then
				Motion.Glide(BlurEffect, 0.78, { Size = state.BlurStrength }, Enum.EasingStyle.Quint)
			end
			Motion.Glide(islandDot, 0.4, { BackgroundColor3 = T.Success }, Enum.EasingStyle.Quint)

			Motion.Glide(islandScale, 0.22, { Scale = 0.94 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, function()
				Motion.Glide(islandScale, 0.36, { Scale = 1 }, Enum.EasingStyle.Quint)
			end)
		else
			AppLayer.Visible = false

			Motion.Glide(WindowRoot, 0.38, { Position = UDim2.new(0.5, 0, 0, 27) })
			Motion.Glide(WindowSurface, 0.38, { Size = UDim2.fromOffset(188, 34) })
			Motion.Glide(MainCorner, 0.58, { CornerRadius = UDim.new(0, 15) })
			Motion.Glide(WindowScale, 0.58, { Scale = 1 })
			Motion.Glide(Shadow, 0.44, { ImageTransparency = 1 }, Enum.EasingStyle.Quint)
			Motion.Glide(BlurEffect, 0.62, { Size = 0 }, Enum.EasingStyle.Quint)
			Motion.Glide(MainCanvas, 0.56, { GroupTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, function()
				if transitionId == state.TransitionId and not state.Open and WindowRoot.Parent then WindowRoot.Visible = false end
			end)
			Motion.Glide(islandDot, 0.4, { BackgroundColor3 = T.TextDim }, Enum.EasingStyle.Quint)

			task.delay(0.28, function()
				if transitionId == state.TransitionId and not state.Open and Island.Parent then
					Motion.Glide(islandScale, 0.24, { Scale = 1.07 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, function()
						Motion.Glide(islandScale, 0.38, { Scale = 1 }, Enum.EasingStyle.Quint)
					end)
				end
			end)
		end
	end

	CloseBtn.Activated:Connect(function() Window:SetOpen(false) end)
	Island.MouseEnter:Connect(function()
		Motion.Glide(islandScale, 0.34, { Scale = 1.04 }, Enum.EasingStyle.Quint)
		Motion.Glide(islandRim, 0.34, { Transparency = 0.14 }, Enum.EasingStyle.Quint)
	end)
	Island.MouseLeave:Connect(function()
		Motion.Glide(islandScale, 0.38, { Scale = 1 }, Enum.EasingStyle.Quint)
		Motion.Glide(islandRim, 0.38, { Transparency = 0.38 }, Enum.EasingStyle.Quint)
	end)
	Island.Activated:Connect(function() Window:SetOpen(not state.Open) end)

	do
		local dragging = false
		local dragStart, startPos
		local dragInput=nil
		local worldGrab=nil
		Header.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				if not state.Open or state.WorldBusy or state.Resizing then return end
				if state.World then
					local part=state.World.Part
					local hit=PlanePoint(DragPointer(inp),part.Position,part.CFrame.ZVector)
					if hit then worldGrab={Frame=part.CFrame,Origin=part.Position,Normal=part.CFrame.ZVector,Hit=hit,Input=select(2,DragPointer(inp))or inp} end
					return
				end
				dragging = true; dragStart,dragInput = DragPointer(inp); startPos = WindowRoot.Position
				state.HasDragged = true
				Motion.Glide(Grabber, 0.32, { Size = UDim2.fromOffset(62, 4), BackgroundTransparency = 0.25 }, Enum.EasingStyle.Quint)
			end
		end)
		Track(UserInputService.InputChanged:Connect(function(inp)
			if worldGrab and state.World and not state.WorldBusy and (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) then
				if worldGrab.Input.UserInputType==Enum.UserInputType.Touch and inp~=worldGrab.Input then return end
				local hit=PlanePoint(DragPointer(inp),worldGrab.Origin,worldGrab.Normal)
				if hit then
					local target=clampWorldFrame(worldGrab.Frame+(hit-worldGrab.Hit),state.World.Part.Size)
					Motion.Glide(state.World.Part,.18,{CFrame=target},Enum.EasingStyle.Sine)
				end
				return
			end
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
				if dragInput and dragInput.UserInputType==Enum.UserInputType.Touch and inp~=dragInput then return end
				local d = DragPointer(inp) - dragStart
				state.SavedPosition = boundedPosition(UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y))
				Motion.Glide(WindowRoot, 0.18, {
					Position = state.SavedPosition,
				}, Enum.EasingStyle.Quad)
			end
		end))
		Track(UserInputService.InputEnded:Connect(function(inp)
			if worldGrab and(inp==worldGrab.Input or inp.UserInputType==Enum.UserInputType.MouseButton1)then worldGrab=nil end
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp==dragInput) then
				dragging = false
				Motion.Glide(Grabber, 0.38, { Size = UDim2.fromOffset(42, 4), BackgroundTransparency = 0.7 }, Enum.EasingStyle.Quint)
			end
		end))
	end

	local ResizeGrip=New("TextButton",{
		Parent=AppLayer,Name="ResizeGrip",AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-3,1,-3),
		Size=UDim2.fromOffset(40,40),BackgroundTransparency=1,Text="",ZIndex=40,
	})
	local GripLines={}
	for i=1,3 do
		local line=New("Frame",{Parent=ResizeGrip,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(1,-6-i*3,1,-6-i*3),Size=UDim2.fromOffset(3+i*4,1.5),Rotation=-45,BackgroundColor3=T.TextDim,BackgroundTransparency=.38,ZIndex=41})
		Corner(line,2);GripLines[i]=line
	end
	local resizeDrag=nil
	local function tintGrip(hover)
		for _,line in ipairs(GripLines)do Motion.Glide(line,.42,{BackgroundColor3=hover and T.Accent or T.TextDim,BackgroundTransparency=hover and .05 or .38},Enum.EasingStyle.Sine)end
	end
	local function finishResize(drag)
		if resizeDrag~=drag then return end
		resizeDrag=nil;state.Resizing=false
		Motion.Stop(drag.Driver);drag.Connection:Disconnect();drag.Driver:Destroy()
		tintGrip(false)
		if state.PendingViewport then state.PendingViewport=false;refreshViewport()end
	end
	local function worldFrame(drag,width,height)
		local size=Vector3.new(width/100,height/100,drag.Size.Z)
		local offset=drag.Frame.RightVector*(size.X-drag.Size.X)/2-drag.Frame.UpVector*(size.Y-drag.Size.Y)/2
		return drag.Frame+offset,size
	end
	local function worldFits(drag,width,height)
		local frame,size=worldFrame(drag,width,height)
		return clampWorldFrame(frame,size).Position.Y-frame.Position.Y<.001
	end
	local function limitWorldResize(drag,width,height)
		if worldFits(drag,width,height)then return width,height end
		local previous=drag.Driver.Value
		if not worldFits(drag,width,previous.Y)then width=previous.X end
		if not worldFits(drag,width,height)then
			local lo,hi=previous.Y,height
			if hi>lo then
				for _=1,10 do local mid=(lo+hi)/2;if worldFits(drag,width,mid)then lo=mid else hi=mid end end
				height=lo
			else height=previous.Y end
		end
		return width,height
	end
	local function applyDimensions(drag,dimensions)
		if resizeDrag~=drag or state.Destroyed then return end
		local width,height=dimensions.X,dimensions.Y
		if drag.World then
			if state.World~=drag.World then return end
			local frame,size=worldFrame(drag,width,height)
			drag.World.FloorAdjusting=true
			drag.World.Part.Size=size;drag.World.Part.CFrame=frame
			drag.World.Gui.CanvasSize=Vector2.new(width,height)
			drag.World.FloorAdjusting=false
		else
			local viewport=Viewport.AbsoluteSize
			local center=drag.TopLeft+Vector2.new(width*drag.Scale/2,height*drag.Scale/2)
			WindowRoot.Position=UDim2.new(.5,center.X-viewport.X/2,.5,center.Y-viewport.Y/2)
			state.SavedPosition=WindowRoot.Position;state.HasDragged=true
		end
		WindowSurface.Size=UDim2.fromOffset(width,height)
		state.WinWidth=width;state.WinHeight=height;state.UserResized=true
		Responsive:Update()
	end
	OnTheme(function()tintGrip(resizeDrag~=nil)end)
	ResizeGrip.MouseEnter:Connect(function()tintGrip(true)end)
	ResizeGrip.MouseLeave:Connect(function()if not resizeDrag then tintGrip(false)end end)
	ResizeGrip.InputBegan:Connect(function(input)
		if input.UserInputType~=Enum.UserInputType.MouseButton1 and input.UserInputType~=Enum.UserInputType.Touch then return end
		if state.Destroyed or state.WorldBusy or not state.Open then return end
		if resizeDrag then finishResize(resizeDrag)end
		Motion.Stop(WindowRoot);Motion.Stop(WindowSurface);Motion.Stop(WindowScale)
		local pointer,tracked=DragPointer(input)
		local drag={Input=tracked or input,Scale=math.max(WindowScale.Scale,.001)}
		if state.World then
			local part=state.World.Part
			Motion.Stop(part)
			local hit=PlanePoint(pointer,part.Position,part.CFrame.ZVector)
			if not hit then return end
			drag.World=state.World;drag.Frame=part.CFrame;drag.Size=part.Size;drag.Hit=hit
		else
			local viewport=Viewport.AbsoluteSize
			local position=WindowRoot.Position
			local center=Vector2.new(viewport.X*position.X.Scale+position.X.Offset,viewport.Y*position.Y.Scale+position.Y.Offset)
			drag.Width=WindowSurface.Size.X.Offset;drag.Height=WindowSurface.Size.Y.Offset
			drag.Pointer=pointer;drag.TopLeft=center-Vector2.new(drag.Width*drag.Scale/2,drag.Height*drag.Scale/2)
		end
		drag.Driver=New("Vector2Value",{Parent=WindowRoot,Name="ResizeDimensions",Value=Vector2.new(state.WinWidth,state.WinHeight)})
		drag.Target=drag.Driver.Value
		drag.Connection=drag.Driver.Changed:Connect(function(value)applyDimensions(drag,value)end)
		resizeDrag=drag;state.Resizing=true;tintGrip(true)
	end)
	Track(UserInputService.InputChanged:Connect(function(input)
		local drag=resizeDrag
		if not drag or drag.Released or state.Destroyed or state.WorldBusy then return end
		if input.UserInputType~=Enum.UserInputType.MouseMovement and input.UserInputType~=Enum.UserInputType.Touch then return end
		if drag.Input.UserInputType==Enum.UserInputType.Touch and drag.Input~=input then return end
		local pointer=DragPointer(input)
		local width,height
		if drag.World then
			if state.World~=drag.World then return end
			local hit=PlanePoint(pointer,drag.Frame.Position,drag.Frame.ZVector)
			if not hit then return end
			local delta=drag.Frame:VectorToObjectSpace(hit-drag.Hit)
			width=math.clamp((drag.Size.X+delta.X)*100,math.min(state.IsTouch and 280 or 620,drag.Size.X*100),1120)
			height=math.clamp((drag.Size.Y-delta.Y)*100,math.min(state.IsTouch and(width<620 and 360 or 240)or 420,drag.Size.Y*100),780)
			width,height=limitWorldResize(drag,width,height)
		else
			local delta=pointer-drag.Pointer
			local viewport=Viewport.AbsoluteSize
			local maxWidth=math.max(1,math.min(1120,(viewport.X-12-drag.TopLeft.X)/drag.Scale))
			local maxHeight=math.max(1,math.min(780,(viewport.Y-12-drag.TopLeft.Y)/drag.Scale))
			width=math.clamp(drag.Width+delta.X/drag.Scale,math.min(state.IsTouch and 280 or 620,drag.Width,maxWidth),maxWidth)
			height=math.clamp(drag.Height+delta.Y/drag.Scale,math.min(state.IsTouch and(width<620 and 360 or 240)or 420,drag.Height,maxHeight),maxHeight)
		end
		drag.Target=Vector2.new(width,height)
		Motion.Glide(drag.Driver,.18,{Value=drag.Target},Enum.EasingStyle.Sine)
	end))
	Track(UserInputService.InputEnded:Connect(function(input)
		local drag=resizeDrag
		if not drag or(input.UserInputType~=Enum.UserInputType.MouseButton1 and input~=drag.Input)then return end
		drag.Released=true
		Motion.Glide(drag.Driver,.16,{Value=drag.Target},Enum.EasingStyle.Sine,nil,function()finishResize(drag)end)
	end))
	Track(Screen.Destroying:Connect(function()if resizeDrag then finishResize(resizeDrag)end end))

	Track(UserInputService.InputBegan:Connect(function(inp, gp)
		if state.Destroyed then return end
		if state.ListeningKeybind then
			if inp.UserInputType == Enum.UserInputType.Keyboard then
				local cb = state.ListeningKeybind; state.ListeningKeybind = nil; cb(inp.KeyCode)
			end
			return
		end
		if not gp and state.World and inp.KeyCode==state.RecallKey and not UserInputService:GetFocusedTextBox() then
			Window:RecallWorldPanel();return
		end
		if not gp and inp.KeyCode == state.ToggleKey then
			Window:SetOpen(not state.Open)
		end
	end))

	local function buildColumnCanvas(parentFrame, topOffset, scope)
		local scroll = New("ScrollingFrame", {
			Parent = parentFrame,
			Position = UDim2.fromOffset(0, topOffset or 0),
			Size = UDim2.new(1, 0, 1, -(topOffset or 0)),
			BackgroundTransparency = 1,
			ScrollBarThickness = 0,
			CanvasSize = UDim2.fromOffset(0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ZIndex = 15,
		})

		local colsHolder = New("Frame", {
			Parent = scroll,
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 10),
			Size = UDim2.new(1, -44, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 15,
		})

		local leftCol = New("Frame", {
			Parent = colsHolder,
			Position = UDim2.fromScale(0, 0),
			Size = UDim2.new(0.5, -9, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 15,
		})
		New("UIListLayout", { Parent = leftCol, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 14) })

		local rightCol = New("Frame", {
			Parent = colsHolder,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.fromScale(1, 0),
			Size = UDim2.new(0.5, -9, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 15,
		})
		New("UIListLayout", { Parent = rightCol, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 14) })

		local columnLayout=nil
		Responsive:Add(function()
			if not colsHolder.Parent then return end
			local compact=state.WinWidth<620
			colsHolder.Size=UDim2.new(1,compact and -28 or -44,0,0)
			scroll.ScrollBarThickness=3
			if compact then
				if not columnLayout then columnLayout=New("UIListLayout",{Parent=colsHolder,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,14)})end
				leftCol.LayoutOrder=1;rightCol.LayoutOrder=2
				leftCol.AnchorPoint=Vector2.new(0,0);rightCol.AnchorPoint=Vector2.new(0,0)
				leftCol.Size=UDim2.new(1,0,0,0);rightCol.Size=UDim2.new(1,0,0,0)
			else
				if columnLayout then columnLayout:Destroy();columnLayout=nil end
				leftCol.AnchorPoint=Vector2.new(0,0);rightCol.AnchorPoint=Vector2.new(1,0)
				leftCol.Position=UDim2.fromScale(0,0);rightCol.Position=UDim2.fromScale(1,0)
				leftCol.Size=UDim2.new(.5,-9,0,0);rightCol.Size=UDim2.new(.5,-9,0,0)
			end
		end)
		local sectionCount = 0

		local function createSection(sectionTitle, side)
			sectionCount += 1
			local targetCol = leftCol
			if side == "Right" or (side == nil and sectionCount % 2 == 0) then
				targetCol = rightCol
			end

			local cardWrap = New("Frame", {
				Parent = targetCol,
				LayoutOrder = sectionCount,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				ZIndex = 16,
			})
			New("UIListLayout", { Parent = cardWrap, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 7) })

			local secLbl = New("TextLabel", {
				Parent = cardWrap,
				LayoutOrder = 0,
				Size = UDim2.new(1, 0, 0, 14),
				BackgroundTransparency = 1,
				Text = "  " .. string.upper(tostring(sectionTitle or "SECTION")),
				FontFace = Fonts.Bold,
				TextSize = 10,
				TextColor3 = T.TextDim,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 17,
			})

			local card = New("Frame", {
				Parent = cardWrap,
				LayoutOrder = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = T.CardBG,
				BackgroundTransparency = 0.24,
				ZIndex = 16,
			})
			Corner(card, 16)
			SubtleStroke(card, 0.78, 1)
			Pad(card, 11, 11, 11, 11)

			OnTheme(function(anim)
				secLbl.TextColor3 = T.TextDim
				if anim then Motion.Glide(card, 0.5, { BackgroundColor3 = T.CardBG }, Enum.EasingStyle.Quint) else card.BackgroundColor3 = T.CardBG end
			end)

			New("UIListLayout", { Parent = card, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) })

			local itemOrder = 0
			local SectionAPI = {}
			local function registerControl(api,config)
				if config.Persist==false then return api end
				local key=config.Flag or(tostring(scope or"Tab").."/"..tostring(sectionTitle).."/"..tostring(config.Title or"Control"))
				if not config.Flag then state.FlagCounts[key]=(state.FlagCounts[key]or 0)+1;if state.FlagCounts[key]>1 then key=key.."#"..state.FlagCounts[key]end end
				state.Flags[key]=api;return api
			end

			local function registerSearch(frame, title, desc)
				table.insert(state.AllItems, { Frame = frame, SearchText = (tostring(title or "") .. " " .. tostring(desc or "")):lower() })
			end

			local function makeDimHelper(wrap)
				return function(dim)
					local targetT = dim and 0.62 or 0
					for _, desc in ipairs(wrap:GetDescendants()) do
						if desc:IsA("TextLabel") or desc:IsA("TextButton") or desc:IsA("TextBox") then
							if desc.Text ~= "" then Motion.Glide(desc, 0.42, { TextTransparency = targetT }, Enum.EasingStyle.Quint) end
						elseif desc:IsA("ImageLabel") then
							if desc.ImageTransparency < 0.95 then Motion.Glide(desc, 0.42, { ImageTransparency = targetT }, Enum.EasingStyle.Quint) end
						end
					end
				end
			end

			local function makeRow(height, title, desc, clickable, topAligned)
				itemOrder += 1
				local hasDesc = desc and desc ~= ""
				local rowH = height or (hasDesc and 54 or 42)
				if state.IsTouch then rowH=math.max(rowH,hasDesc and 60 or 48)end

				local wrap = New("Frame", {
					Parent = card,
					LayoutOrder = itemOrder,
					Size = UDim2.new(1, 0, 0, rowH),
					BackgroundTransparency = 1,
					ZIndex = 17,
				})

				local row = New(clickable and "TextButton" or "Frame", {
					Parent = wrap,
					Size = UDim2.fromScale(1, 1),
					BackgroundColor3 = T.RowBG,
					BackgroundTransparency = 0.40,
					ClipsDescendants = true,
					ZIndex = 17,
				})
				if clickable then row.Text = "" end
				Corner(row, 11)
				local rStroke = SubtleStroke(row, 0.86, 1)

				local titleY = (hasDesc or topAligned) and 10 or 0
				local titleSize = (hasDesc or topAligned) and UDim2.new(1, -110, 0, 17) or UDim2.new(1, -110, 1, 0)

				local tLbl = New("TextLabel", {
					Parent = row,
					Position = UDim2.fromOffset(14, titleY),
					Size = titleSize,
					BackgroundTransparency = 1,
					Text = tostring(title or "Control"),
					FontFace = Fonts.SemiBold,
					TextSize = 13,
					TextColor3 = T.TextMain,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 18,
				})

				local dLbl = nil
				if hasDesc then
					dLbl = New("TextLabel", {
						Parent = row,
						Position = UDim2.fromOffset(14, 28),
						Size = UDim2.new(1, -110, 0, 15),
						BackgroundTransparency = 1,
						Text = tostring(desc),
						FontFace = Fonts.Regular,
						TextSize = 11,
						TextColor3 = T.TextSub,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						ZIndex = 18,
					})
				end

				OnTheme(function(anim)
					if anim then Motion.Glide(row, 0.5, { BackgroundColor3 = T.RowBG }, Enum.EasingStyle.Quint) else row.BackgroundColor3 = T.RowBG end
					tLbl.TextColor3 = T.TextMain
					if dLbl then dLbl.TextColor3 = T.TextSub end
				end)

				registerSearch(wrap, title, desc)
				return row, rStroke, tLbl, dLbl, wrap
			end

			function SectionAPI:AddButton(bCfg)
				bCfg = type(bCfg) == "table" and bCfg or { Title = tostring(bCfg) }
				local row, rStroke, tLbl, _, wrap = makeRow(nil, bCfg.Title or "Button", bCfg.Description, true, false)
				if bCfg.Danger then tLbl.TextColor3 = T.Error end
				local sc = New("UIScale", { Parent = row, Scale = 1 })

				local chev = New("ImageLabel", {
					Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0),
					Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = Icons.chevronRight,
					ImageColor3 = bCfg.Danger and T.Error or T.TextDim, ZIndex = 19,
				})

				row.MouseEnter:Connect(function()
					Motion.Glide(row, 0.34, { BackgroundColor3 = T.RowHover, BackgroundTransparency = 0.20 }, Enum.EasingStyle.Quint)
					Motion.Glide(rStroke, 0.34, { Color = bCfg.Danger and T.Error or T.Accent, Transparency = 0.48 }, Enum.EasingStyle.Quint)
					Motion.Glide(chev, 0.34, { Position = UDim2.new(1, -10, 0.5, 0), ImageColor3 = bCfg.Danger and T.Error or T.Accent }, Enum.EasingStyle.Quint)
				end)
				row.MouseLeave:Connect(function()
					Motion.Glide(row, 0.40, { BackgroundColor3 = T.RowBG, BackgroundTransparency = 0.40 }, Enum.EasingStyle.Quint)
					Motion.Glide(rStroke, 0.40, { Color = T.BorderSubtle, Transparency = 0.86 }, Enum.EasingStyle.Quint)
					Motion.Glide(sc, 0.36, { Scale = 1 }, Enum.EasingStyle.Quint)
					Motion.Glide(chev, 0.40, { Position = UDim2.new(1, -14, 0.5, 0), ImageColor3 = bCfg.Danger and T.Error or T.TextDim }, Enum.EasingStyle.Quint)
				end)
				row.InputBegan:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						Motion.Glide(sc, 0.22, { Scale = 0.975 }, Enum.EasingStyle.Quint)
						SpawnRipple(row, inp.Position, bCfg.Danger and T.Error or T.Accent)
					end
				end)
				row.InputEnded:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						Motion.Glide(sc, 0.34, { Scale = 1 }, Enum.EasingStyle.Quint)
					end
				end)
				row.Activated:Connect(function() if type(bCfg.Callback) == "function" then task.spawn(bCfg.Callback) end end)
				return { Instance = wrap, SetDimmed = makeDimHelper(wrap) }
			end

			function SectionAPI:AddButtonRow(cfg)
				cfg = type(cfg) == "table" and cfg or {}
				itemOrder += 1
				local row = New("Frame", { Parent = card, LayoutOrder = itemOrder, Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1, ZIndex = 17 })
				local function mkBtn(spec, isPrim, pos, anchor, sz)
					local btn = New("TextButton", {
						Parent = row, AnchorPoint = anchor, Position = pos, Size = sz,
						BackgroundColor3 = isPrim and Color3.fromRGB(255, 255, 255) or T.RowBG,
						BackgroundTransparency = isPrim and 0.06 or 0.32,
						Text = tostring(spec.Title or (isPrim and "Confirm" or "Cancel")),
						FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = isPrim and T.OnAccent or T.TextMain,
						ClipsDescendants = true, ZIndex = 18,
					})
					Corner(btn, 10)
					if isPrim then AccentGrad(btn, 15) else SubtleStroke(btn, 0.74, 1) end
					local sc = New("UIScale", { Parent = btn, Scale = 1 })
					OnTheme(function() if not isPrim then btn.BackgroundColor3 = T.RowBG end; btn.TextColor3 = isPrim and T.OnAccent or T.TextMain end)
					btn.MouseEnter:Connect(function() Motion.Glide(sc, 0.34, { Scale = 1.02 }, Enum.EasingStyle.Quint) end)
					btn.MouseLeave:Connect(function() Motion.Glide(sc, 0.38, { Scale = 1 }, Enum.EasingStyle.Quint) end)
					btn.InputBegan:Connect(function(inp)
						if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
							Motion.Glide(sc, 0.22, { Scale = 0.965 }, Enum.EasingStyle.Quint)
							SpawnRipple(btn, inp.Position, isPrim and Color3.fromRGB(255, 255, 255) or T.Accent)
						end
					end)
					btn.InputEnded:Connect(function(inp)
						if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
							Motion.Glide(sc, 0.34, { Scale = 1 }, Enum.EasingStyle.Quint)
						end
					end)
					btn.Activated:Connect(function() if type(spec.Callback) == "function" then task.spawn(spec.Callback) end end)
				end
				mkBtn(cfg.Primary or {}, true, UDim2.fromScale(0, 0), Vector2.new(0, 0), UDim2.new(0.5, -5, 1, 0))
				mkBtn(cfg.Secondary or {}, false, UDim2.fromScale(1, 0), Vector2.new(1, 0), UDim2.new(0.5, -5, 1, 0))
			end

			function SectionAPI:AddToggle(tCfg)
				tCfg = type(tCfg) == "table" and tCfg or { Title = tostring(tCfg) }
				local row, rStroke, _, _, wrap = makeRow(nil, tCfg.Title or "Toggle", tCfg.Description, true, false)
				local enabled = tCfg.Default == true
				local linkedControls = {}
				local useCheckbox = (tCfg.Style == "Checkbox")

				local track, knob, checkBox, checkIc, checkScale
				if useCheckbox then
					checkBox = New("Frame", {
						Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0),
						Size = UDim2.fromOffset(21, 21), BackgroundColor3 = enabled and T.Accent or T.TrackOff,
						BackgroundTransparency = enabled and 0 or 0.45, ZIndex = 18,
					})
					Corner(checkBox, 6)
					SubtleStroke(checkBox, 0.65, 1)
					checkScale = New("UIScale", { Parent = checkBox, Scale = 1 })
					checkIc = New("ImageLabel", {
						Parent = checkBox, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
						Size = UDim2.fromOffset(13, 13), BackgroundTransparency = 1, Image = Icons.check,
						ImageColor3 = T.OnAccent, ImageTransparency = enabled and 0 or 1, ZIndex = 19,
					})
				else
					track = New("Frame", {
						Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0),
						Size = UDim2.fromOffset(44, 23), BackgroundColor3 = enabled and T.Accent or T.TrackOff, ZIndex = 18,
					})
					Corner(track, 99)
					knob = New("Frame", {
						Parent = track, AnchorPoint = Vector2.new(0, 0.5),
						Position = enabled and UDim2.new(0, 24, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
						Size = UDim2.fromOffset(17, 17), BackgroundColor3 = T.Knob, ZIndex = 19,
					})
					Corner(knob, 99)
				end

				local function render(anim)
					if useCheckbox then
						if anim then
							Motion.Glide(checkBox, 0.5, { BackgroundColor3 = enabled and T.Accent or T.TrackOff, BackgroundTransparency = enabled and 0 or 0.45 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
							Motion.Glide(checkIc, 0.5, { ImageTransparency = enabled and 0 or 1, ImageColor3 = T.OnAccent }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
							Motion.Glide(checkScale, 0.58, { Scale = 1 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
						else
							checkBox.BackgroundColor3 = enabled and T.Accent or T.TrackOff
							checkBox.BackgroundTransparency = enabled and 0 or 0.45
							checkIc.ImageTransparency = enabled and 0 or 1
						end
					else
						local col = enabled and T.Accent or T.TrackOff
						local pos = enabled and UDim2.new(0, 24, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
						if anim then
							Motion.Glide(track, 0.56, { BackgroundColor3 = col }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
							Motion.Glide(knob, 0.6, { Position = pos, Size = UDim2.fromOffset(17, 17), BackgroundColor3 = T.Knob }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
						else
							track.BackgroundColor3 = col; knob.Position = pos; knob.BackgroundColor3 = T.Knob
						end
					end
					for _, lc in ipairs(linkedControls) do
						if lc.SetDimmed then lc.SetDimmed(not enabled) end
					end
				end

				OnTheme(function() render(true) end)

				local function set(v, silent)
					enabled = v == true
					render(true)
					if not silent and type(tCfg.Callback) == "function" then task.spawn(tCfg.Callback, enabled) end
				end

				if tCfg.Keybind then
					local bindKey = tCfg.Keybind
					local mode = tCfg.Mode or "Toggle"
					local kBtn = New("TextButton", {
						Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, useCheckbox and -44 or -66, 0.5, 0),
						Size = UDim2.fromOffset(50, 23), BackgroundColor3 = T.InputBG, BackgroundTransparency = 0.25,
						Text = ShortKey(bindKey), FontFace = Fonts.SemiBold, TextSize = 10, TextColor3 = T.TextSub, ZIndex = 19,
					})
					Corner(kBtn, 7)
					registerControl({Get=function()return bindKey end,Set=function(key)bindKey=key;kBtn.Text=ShortKey(key)end},{Flag=tCfg.Flag and(tostring(tCfg.Flag).."/Keybind"),Title=tostring(tCfg.Title or"Toggle").."/Keybind",Persist=tCfg.Persist})
					registerControl({Get=function()return mode end,Set=function(value)if value=="Hold"or value=="Toggle"then mode=value end end},{Flag=tCfg.Flag and(tostring(tCfg.Flag).."/Mode"),Title=tostring(tCfg.Title or"Toggle").."/Mode",Persist=tCfg.Persist})
					SubtleStroke(kBtn, 0.72, 1)
					kBtn.Activated:Connect(function()
						kBtn.Text = "..."
						state.ListeningKeybind = function(nk)
							bindKey = (nk == Enum.KeyCode.Escape) and Enum.KeyCode.Unknown or nk
							kBtn.Text = ShortKey(bindKey)
						end
					end)
					kBtn.MouseButton2Click:Connect(function()
						mode = (mode == "Toggle") and "Hold" or "Toggle"
						Notify({ Title = tostring(tCfg.Title), Content = "Keybind mode: " .. mode, Type = "Info", Duration = 2 })
					end)
					Track(UserInputService.InputBegan:Connect(function(inp, gp)
						if not gp and not state.ListeningKeybind and bindKey ~= Enum.KeyCode.Unknown and inp.KeyCode == bindKey then
							set(mode == "Toggle" and (not enabled) or true, false)
						end
					end))
					Track(UserInputService.InputEnded:Connect(function(inp)
						if mode == "Hold" and bindKey ~= Enum.KeyCode.Unknown and inp.KeyCode == bindKey then set(false, false) end
					end))
				end

				row.MouseEnter:Connect(function()
					Motion.Glide(row, 0.34, { BackgroundColor3 = T.RowHover, BackgroundTransparency = 0.22 }, Enum.EasingStyle.Quint)
					Motion.Glide(rStroke, 0.34, { Transparency = 0.62 }, Enum.EasingStyle.Quint)
				end)
				row.MouseLeave:Connect(function()
					Motion.Glide(row, 0.40, { BackgroundColor3 = T.RowBG, BackgroundTransparency = 0.40 }, Enum.EasingStyle.Quint)
					Motion.Glide(rStroke, 0.40, { Transparency = 0.86 }, Enum.EasingStyle.Quint)
				end)
				row.InputBegan:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						if knob then Motion.Glide(knob, 0.22, { Size = UDim2.fromOffset(21, 16) }, Enum.EasingStyle.Quint) end
						SpawnRipple(row, inp.Position, T.Accent)
					end
				end)
				row.Activated:Connect(function() set(not enabled, false) end)

				local api = {
					Instance = wrap, Set = set, Get = function() return enabled end, SetDimmed = makeDimHelper(wrap),
					Link = function(_, ...)
						for _, ctrl in ipairs({ ... }) do
							table.insert(linkedControls, ctrl)
							if ctrl.SetDimmed then ctrl.SetDimmed(not enabled) end
						end
					end,
				}
				registerControl(api,tCfg)
				return api
			end

			function SectionAPI:AddSlider(sCfg)
				sCfg = type(sCfg) == "table" and sCfg or {}
				local minV = tonumber(sCfg.Min) or 0
				local maxV = tonumber(sCfg.Max) or 100
				local step = tonumber(sCfg.Step) or 1
				local suffix = tostring(sCfg.Suffix or "")
				local value = math.clamp(tonumber(sCfg.Default) or minV, minV, maxV)

				local hasDesc = sCfg.Description and sCfg.Description ~= ""
				local row, rStroke, _, _, wrap = makeRow(hasDesc and 74 or 62, sCfg.Title or "Slider", sCfg.Description, false, true)

				local valLbl = New("TextLabel", {
					Parent = row, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 10),
					Size = UDim2.fromOffset(74, 17), BackgroundTransparency = 1, Text = tostring(value) .. suffix,
					FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = T.Accent, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 18,
				})

				local trackBtn = New("TextButton", {
					Parent = row, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -11),
					Size = UDim2.new(1, -28, 0, state.IsTouch and 30 or 18), BackgroundTransparency = 1, Text = "", ZIndex = 18,
				})

				local barBg = New("Frame", {
					Parent = trackBtn, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5),
					Size = UDim2.new(1, 0, 0, 5), BackgroundColor3 = T.TrackOff, ZIndex = 18,
				})
				Corner(barBg, 99)

				local initAlpha = (maxV == minV) and 0 or ((value - minV) / (maxV - minV))
				local barFill = New("Frame", {
					Parent = barBg, Size = UDim2.fromScale(initAlpha, 1), BackgroundColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 19,
				})
				Corner(barFill, 99)
				AccentGrad(barFill, 0)

				local thumb = New("Frame", {
					Parent = barBg, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(initAlpha, 0.5),
					Size = UDim2.fromOffset(22, 13), BackgroundColor3 = T.Knob, BackgroundTransparency = 0, ZIndex = 20,
				})
				Corner(thumb, 99)
				local thumbRim = SpecularRim(thumb, 1.35, 0.65)

				OnTheme(function() valLbl.TextColor3 = T.Accent; barBg.BackgroundColor3 = T.TrackOff; thumb.BackgroundColor3 = T.Knob end)

				local function set(v, silent)
					value = math.clamp(RoundStep(v, step), minV, maxV)
					local alpha = (maxV == minV) and 0 or ((value - minV) / (maxV - minV))
					valLbl.Text = tostring(value) .. suffix
					Motion.Glide(barFill, 0.28, { Size = UDim2.fromScale(alpha, 1) }, Enum.EasingStyle.Quint)
					Motion.Glide(thumb, 0.28, { Position = UDim2.fromScale(alpha, 0.5) }, Enum.EasingStyle.Quint)
					if not silent and type(sCfg.Callback) == "function" then task.spawn(sCfg.Callback, value) end
				end

				local dragging = false
				local sliderInput=nil
				local function updateFromInput(inp)
					local point=uiPoint((select(2,DragPointer(inp))or inp).Position)
					if not point then return end
					local x=point.X
					local w = barBg.AbsoluteSize.X
					if w <= 0 then return end
					set(minV + (maxV - minV) * math.clamp((x - barBg.AbsolutePosition.X) / w, 0, 1), false)
				end

				trackBtn.MouseEnter:Connect(function() if not dragging then Motion.Glide(thumb, 0.34, { Size = UDim2.fromOffset(26, 15) }, Enum.EasingStyle.Quint) end end)
				trackBtn.MouseLeave:Connect(function() if not dragging then Motion.Glide(thumb, 0.38, { Size = UDim2.fromOffset(22, 13), BackgroundTransparency = 0 }, Enum.EasingStyle.Quint) end end)
				trackBtn.InputBegan:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						dragging = true;sliderInput=select(2,DragPointer(inp))or inp
						Motion.Glide(thumb, 0.36, { Size = UDim2.fromOffset(34, 21), BackgroundTransparency = 0.66 })
						Motion.Glide(thumbRim, 0.36, { Transparency = 0.08, Thickness = 1.9 }, Enum.EasingStyle.Quint)
						Motion.Glide(rStroke, 0.36, { Color = T.Accent, Transparency = 0.52 }, Enum.EasingStyle.Quint)
						updateFromInput(inp)
					end
				end)
				Track(UserInputService.InputChanged:Connect(function(inp)
					if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp==sliderInput) then updateFromInput(inp) end
				end))
				Track(UserInputService.InputEnded:Connect(function(inp)
					if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp==sliderInput) then
						dragging = false
						Motion.Glide(thumb, 0.42, { Size = UDim2.fromOffset(22, 13), BackgroundTransparency = 0 })
						Motion.Glide(thumbRim, 0.42, { Transparency = 0.65, Thickness = 1.35 }, Enum.EasingStyle.Quint)
						Motion.Glide(rStroke, 0.42, { Color = T.BorderSubtle, Transparency = 0.86 }, Enum.EasingStyle.Quint)
					end
				end))

				local api = { Instance = wrap, Set = set, Get = function() return value end, SetDimmed = makeDimHelper(wrap) }
				registerControl(api,sCfg)
				return api
			end

			function SectionAPI:AddDropdown(dCfg)
				dCfg = type(dCfg) == "table" and dCfg or {}
				local opts = type(dCfg.Options) == "table" and dCfg.Options or {}
				local multi = dCfg.Multi == true
				local expanded = false

				local selected = {}
				if multi then
					if type(dCfg.Default) == "table" then for _, v in ipairs(dCfg.Default) do selected[v] = true end end
				else
					selected = dCfg.Default or opts[1]
				end

				itemOrder += 1
				local baseH = state.IsTouch and 48 or 42
				local container = New("Frame", {
					Parent = card, LayoutOrder = itemOrder, Size = UDim2.new(1, 0, 0, baseH),
					BackgroundColor3 = T.RowBG, BackgroundTransparency = 0.40, ClipsDescendants = true, ZIndex = 17,
				})
				Corner(container, 11)
				local contStroke = SubtleStroke(container, 0.86, 1)

				local headerBtn = New("TextButton", { Parent = container, Size = UDim2.new(1, 0, 0, baseH), BackgroundTransparency = 1, Text = "", ZIndex = 18 })
				local tLbl = New("TextLabel", {
					Parent = headerBtn, Position = UDim2.fromOffset(14, 0), Size = UDim2.new(0.48, -14, 1, 0),
					BackgroundTransparency = 1, Text = tostring(dCfg.Title or "Dropdown"), FontFace = Fonts.SemiBold,
					TextSize = 13, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 19,
				})
				local selText = New("TextLabel", {
					Parent = headerBtn, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -30, 0.5, 0),
					Size = UDim2.new(.48,-30,0,22), BackgroundTransparency = 1, Text = "", FontFace = Fonts.Medium,
					TextSize = 11, TextColor3 = T.TextSub, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 20,
				})
				local chev = New("ImageLabel", {
					Parent = headerBtn, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -13, 0.5, 0),
					Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = Icons.chevronDown, ImageColor3 = T.TextSub, ZIndex = 20,
				})
				local listFrame = New("Frame", {
					Parent = container, Position = UDim2.fromOffset(10, baseH + 2), Size = UDim2.new(1, -20, 0, 0), BackgroundTransparency = 1, ZIndex = 18,
				})
				New("UIListLayout", { Parent = listFrame, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) })

				local function getDisplay()
					if multi then
						local out = {}
						for _, opt in ipairs(opts) do if selected[opt] then table.insert(out, tostring(opt)) end end
						return #out > 0 and table.concat(out, ", ") or "None"
					end
					return tostring(selected or "Select...")
				end

				local optionBtns = {}
				local function styleOptions()
					selText.Text = getDisplay()
					for _, ob in ipairs(optionBtns) do
						local isSel = multi and (selected[ob.Value] == true) or (selected == ob.Value)
						Motion.Glide(ob.Btn, 0.34, { BackgroundColor3 = isSel and T.AccentSoft or T.InputBG }, Enum.EasingStyle.Quint)
						Motion.Glide(ob.Lbl, 0.34, { TextColor3 = isSel and T.TextMain or T.TextSub }, Enum.EasingStyle.Quint)
						Motion.Glide(ob.Chk, 0.34, { ImageTransparency = isSel and 0 or 1, ImageColor3 = T.Accent }, Enum.EasingStyle.Quint)
					end
				end

				local function rebuild(newOpts)
					opts = newOpts
					for _, ob in ipairs(optionBtns) do ob.Btn:Destroy() end
					table.clear(optionBtns)
					for idx, opt in ipairs(opts) do
						local oBtn = New("TextButton", {
							Parent = listFrame, LayoutOrder = idx, Size = UDim2.new(1, 0, 0, state.IsTouch and 40 or 29),
							BackgroundColor3 = T.InputBG, BackgroundTransparency = 0.24, Text = "", ClipsDescendants = true, ZIndex = 19,
						})
						Corner(oBtn, 8)
						local oLbl = New("TextLabel", {
							Parent = oBtn, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -30, 1, 0),
							BackgroundTransparency = 1, Text = tostring(opt), FontFace = Fonts.Medium, TextSize = 12,
							TextColor3 = T.TextSub, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 20,
						})
						local oChk = New("ImageLabel", {
							Parent = oBtn, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0),
							Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = Icons.check, ImageColor3 = T.Accent, ImageTransparency = 1, ZIndex = 20,
						})
						table.insert(optionBtns, { Value = opt, Btn = oBtn, Lbl = oLbl, Chk = oChk })
						oBtn.InputBegan:Connect(function(inp)
							if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then SpawnRipple(oBtn, inp.Position, T.Accent) end
						end)
						oBtn.Activated:Connect(function()
							if multi then
								selected[opt] = not selected[opt]; styleOptions()
								if type(dCfg.Callback) == "function" then
									local out = {}
									for _, v in ipairs(opts) do if selected[v] then table.insert(out, v) end end
									task.spawn(dCfg.Callback, out)
								end
							else
								selected = opt; styleOptions(); expanded = false
								Motion.Glide(container, 0.48, { Size = UDim2.new(1, 0, 0, baseH) })
								Motion.Glide(chev, 0.44, { Rotation = 0 }, Enum.EasingStyle.Quint)
								Motion.Glide(contStroke, 0.44, { Color = T.BorderSubtle, Transparency = 0.86 }, Enum.EasingStyle.Quint)
								if type(dCfg.Callback) == "function" then task.spawn(dCfg.Callback, selected) end
							end
						end)
					end
					styleOptions()
				end

				rebuild(opts)
				headerBtn.Activated:Connect(function()
					expanded = not expanded
					local targetH = expanded and (baseH + #opts * (state.IsTouch and 44 or 33) + 10) or baseH
					Motion.Glide(container, 0.52, { Size = UDim2.new(1, 0, 0, targetH) })
					Motion.Glide(chev, 0.48, { Rotation = expanded and 180 or 0 }, Enum.EasingStyle.Quint)
					Motion.Glide(contStroke, 0.42, { Color = expanded and T.Accent or T.BorderSubtle, Transparency = expanded and 0.45 or 0.86 }, Enum.EasingStyle.Quint)
				end)

				OnTheme(function() container.BackgroundColor3 = T.RowBG; tLbl.TextColor3 = T.TextMain; selText.TextColor3 = T.TextSub; chev.ImageColor3 = T.TextSub; styleOptions() end)
				registerSearch(container, dCfg.Title, dCfg.Description)

				local api = { Instance = container, Set = function(val,silent)
					if multi then selected={};if type(val)=="table"then for _,opt in ipairs(opts)do selected[opt]=val[opt]==true or table.find(val,opt)~=nil end end else selected=val end
					styleOptions()
					if not silent and type(dCfg.Callback)=="function"then
						if multi then local values={};for _,opt in ipairs(opts)do if selected[opt]then values[#values+1]=opt end end;task.spawn(dCfg.Callback,values)else task.spawn(dCfg.Callback,selected)end
					end
				end, Get = function() return selected end, Refresh = rebuild, SetDimmed = makeDimHelper(container) }
				registerControl(api,dCfg)
				return api
			end

			function SectionAPI:AddKeybind(kCfg)
				kCfg = type(kCfg) == "table" and kCfg or {}
				local curKey = kCfg.Default or Enum.KeyCode.F
				local row, _, _, _, wrap = makeRow(nil, kCfg.Title or "Keybind", kCfg.Description, false, false)

				local keyBtn = New("TextButton", {
					Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
					Size = UDim2.fromOffset(68, 25), BackgroundColor3 = T.InputBG, BackgroundTransparency = 0.25,
					Text = ShortKey(curKey), FontFace = Fonts.SemiBold, TextSize = 11, TextColor3 = T.TextMain, ZIndex = 18,
				})
				Corner(keyBtn, 8)
				local kStroke = SubtleStroke(keyBtn, 0.72, 1)
				OnTheme(function() keyBtn.BackgroundColor3 = T.InputBG; keyBtn.TextColor3 = T.TextMain end)

				keyBtn.Activated:Connect(function()
					keyBtn.Text = "Press a key"
					Motion.Glide(keyBtn, 0.36, { Size = UDim2.fromOffset(84, 25), BackgroundColor3 = T.AccentSoft }, Enum.EasingStyle.Quint)
					Motion.Glide(kStroke, 0.36, { Color = T.Accent, Transparency = 0.25 }, Enum.EasingStyle.Quint)
					state.ListeningKeybind = function(nk)
						curKey = (nk == Enum.KeyCode.Escape) and Enum.KeyCode.Unknown or nk
						keyBtn.Text = ShortKey(curKey)
						Motion.Glide(keyBtn, 0.38, { Size = UDim2.fromOffset(68, 25), BackgroundColor3 = T.InputBG }, Enum.EasingStyle.Quint)
						Motion.Glide(kStroke, 0.38, { Color = T.BorderSubtle, Transparency = 0.72 }, Enum.EasingStyle.Quint)
						if type(kCfg.OnChanged) == "function" then task.spawn(kCfg.OnChanged, curKey) end
					end
				end)
				Track(UserInputService.InputBegan:Connect(function(inp, gp)
					if not gp and not state.ListeningKeybind and curKey ~= Enum.KeyCode.Unknown and inp.KeyCode == curKey then
						if type(kCfg.Callback) == "function" then task.spawn(kCfg.Callback) end
					end
				end))
				return registerControl({Instance=wrap,Set=function(k,silent)curKey=k;keyBtn.Text=ShortKey(k);if not silent and type(kCfg.OnChanged)=="function"then task.spawn(kCfg.OnChanged,k)end end,Get=function()return curKey end,SetDimmed=makeDimHelper(wrap)},kCfg)
			end

			function SectionAPI:AddInput(iCfg)
				iCfg = type(iCfg) == "table" and iCfg or {}
				local row, _, inputLabel, _, wrap = makeRow(state.IsTouch and(iCfg.Description and 94 or 78)or nil, iCfg.Title or "Input", iCfg.Description, false, state.IsTouch)
				if state.IsTouch then inputLabel.Size=UDim2.new(1,-28,0,17)end

				local boxWrap = New("Frame", {
					Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
					Size = UDim2.fromOffset(138, 26), BackgroundColor3 = T.InputBG, BackgroundTransparency = 0.25, ClipsDescendants = true, ZIndex = 18,
				})
				if state.IsTouch then boxWrap.AnchorPoint=Vector2.new(0,1);boxWrap.Position=UDim2.new(0,12,1,-10);boxWrap.Size=UDim2.new(1,-24,0,34)end
				Corner(boxWrap, 8)
				local wStroke = SubtleStroke(boxWrap, 0.74, 1)
				local underline = New("Frame", {
					Parent = boxWrap, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1),
					Size = UDim2.new(0, 0, 0, 2), BackgroundColor3 = T.Accent, ZIndex = 20,
				})
				local box = New("TextBox", {
					Parent = boxWrap, Position = UDim2.fromOffset(9, 0), Size = UDim2.new(1, -18, 1, 0),
					BackgroundTransparency = 1, Text = tostring(iCfg.Default or ""), PlaceholderText = tostring(iCfg.Placeholder or "Type..."),
					PlaceholderColor3 = T.TextDim, TextColor3 = T.TextMain, FontFace = Fonts.Regular, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 19,
				})
				OnTheme(function() boxWrap.BackgroundColor3 = T.InputBG; underline.BackgroundColor3 = T.Accent; box.PlaceholderColor3 = T.TextDim; box.TextColor3 = T.TextMain end)
				box.Focused:Connect(function() Motion.Glide(underline, 0.42, { Size = UDim2.new(1, 0, 0, 2) }); Motion.Glide(wStroke, 0.36, { Color = T.Accent, Transparency = 0.3 }, Enum.EasingStyle.Quint) end)
				box.FocusLost:Connect(function(enter)
					Motion.Glide(underline, 0.42, { Size = UDim2.new(0, 0, 0, 2) }); Motion.Glide(wStroke, 0.36, { Color = T.BorderSubtle, Transparency = 0.74 }, Enum.EasingStyle.Quint)
					if type(iCfg.Callback) == "function" then task.spawn(iCfg.Callback, box.Text, enter) end
				end)
				local api = { Instance = wrap, Set = function(t,silent)box.Text=tostring(t);if not silent and type(iCfg.Callback)=="function"then task.spawn(iCfg.Callback,box.Text,false)end end, Get = function() return box.Text end, SetDimmed = makeDimHelper(wrap) }
				registerControl(api,iCfg)
				return api
			end

			function SectionAPI:AddColorPicker(cCfg)
				cCfg = type(cCfg) == "table" and cCfg or {}
				local color = cCfg.Default or T.Accent
				local h, s, v = Color3.toHSV(color)
				local open = false

				itemOrder += 1
				local baseH = state.IsTouch and 48 or 42
				local container = New("Frame", {
					Parent = card, LayoutOrder = itemOrder, Size = UDim2.new(1, 0, 0, baseH),
					BackgroundColor3 = T.RowBG, BackgroundTransparency = 0.40, ClipsDescendants = true, ZIndex = 17,
				})
				Corner(container, 11)
				local contStroke = SubtleStroke(container, 0.86, 1)

				local headerBtn = New("TextButton", { Parent = container, Size = UDim2.new(1, 0, 0, baseH), BackgroundTransparency = 1, Text = "", ZIndex = 18 })
				local tLbl = New("TextLabel", {
					Parent = headerBtn, Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -60, 1, 0),
					BackgroundTransparency = 1, Text = tostring(cCfg.Title or "Color"), FontFace = Fonts.SemiBold, TextSize = 13,
					TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 19,
				})
				local swatch = New("Frame", {
					Parent = headerBtn, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0),
					Size = UDim2.fromOffset(22, 22), BackgroundColor3 = color, ZIndex = 19,
				})
				Corner(swatch, 99)
				SpecularRim(swatch, 1.3, 0.35)

				local svBox = New("TextButton", {
					Parent = container, Position = UDim2.fromOffset(14, baseH + 4), Size = UDim2.new(1, -48, 0, 96),
					BackgroundColor3 = Color3.fromHSV(h, 1, 1), Text = "", ZIndex = 19,
				})
				Corner(svBox, 8)
				local wOver = New("Frame", { Parent = svBox, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 20 })
				Corner(wOver, 8)
				New("UIGradient", { Parent = wOver, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }) })
				local bOver = New("Frame", { Parent = svBox, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(0, 0, 0), ZIndex = 21 })
				Corner(bOver, 8)
				New("UIGradient", { Parent = bOver, Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }) })
				local svCur = New("Frame", {
					Parent = svBox, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(s, 1 - v),
					Size = UDim2.fromOffset(11, 11), BackgroundColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 22,
				})
				Corner(svCur, 99)
				New("UIStroke", { Parent = svCur, Color = Color3.fromRGB(0, 0, 0), Thickness = 1.5 })

				local hueBar = New("TextButton", {
					Parent = container, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, baseH + 4),
					Size = UDim2.fromOffset(16, 96), BackgroundColor3 = Color3.fromRGB(255, 255, 255), Text = "", ZIndex = 19,
				})
				Corner(hueBar, 8)
				New("UIGradient", {
					Parent = hueBar, Rotation = 90,
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0.00, Color3.fromHSV(0, 1, 1)), ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
						ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)), ColorSequenceKeypoint.new(0.50, Color3.fromHSV(0.50, 1, 1)),
						ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)), ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
						ColorSequenceKeypoint.new(1.00, Color3.fromHSV(1, 1, 1)),
					}),
				})
				local hueCur = New("Frame", {
					Parent = hueBar, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, h),
					Size = UDim2.new(1, 4, 0, 4), BackgroundColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 21,
				})
				Corner(hueCur, 99)

				local function applyCol(silent)
					color = Color3.fromHSV(h, s, v); svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1); swatch.BackgroundColor3 = color
					Motion.Glide(svCur, 0.16, { Position = UDim2.fromScale(s, 1 - v) }, Enum.EasingStyle.Quad)
					Motion.Glide(hueCur, 0.16, { Position = UDim2.fromScale(0.5, h) }, Enum.EasingStyle.Quad)
					if not silent and type(cCfg.Callback) == "function" then task.spawn(cCfg.Callback, color) end
				end

				local dragSV, dragHue = false, false
				local colorInput=nil
				svBox.InputBegan:Connect(function(inp)
					local point=uiPoint((select(2,DragPointer(inp))or inp).Position);if not point then return end
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						dragSV = true;colorInput=select(2,DragPointer(inp))or inp; s = math.clamp((point.X - svBox.AbsolutePosition.X) / math.max(1, svBox.AbsoluteSize.X), 0, 1)
						v = 1 - math.clamp((point.Y - svBox.AbsolutePosition.Y) / math.max(1, svBox.AbsoluteSize.Y), 0, 1); applyCol(false)
					end
				end)
				hueBar.InputBegan:Connect(function(inp)
					local point=uiPoint((select(2,DragPointer(inp))or inp).Position);if not point then return end
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
						dragHue = true;colorInput=select(2,DragPointer(inp))or inp; h = math.clamp((point.Y - hueBar.AbsolutePosition.Y) / math.max(1, hueBar.AbsoluteSize.Y), 0, 1); applyCol(false)
					end
				end)
				Track(UserInputService.InputChanged:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseMovement or inp==colorInput then
						local point=uiPoint((select(2,DragPointer(inp))or inp).Position);if not point then return end
					if dragSV then
							s = math.clamp((point.X - svBox.AbsolutePosition.X) / math.max(1, svBox.AbsoluteSize.X), 0, 1)
							v = 1 - math.clamp((point.Y - svBox.AbsolutePosition.Y) / math.max(1, svBox.AbsoluteSize.Y), 0, 1); applyCol(false)
						elseif dragHue then
							h = math.clamp((point.Y - hueBar.AbsolutePosition.Y) / math.max(1, hueBar.AbsoluteSize.Y), 0, 1); applyCol(false)
						end
					end
				end))
				Track(UserInputService.InputEnded:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp==colorInput then dragSV=false;dragHue=false;colorInput=nil end
				end))

				headerBtn.Activated:Connect(function()
					open = not open
					Motion.Glide(container, 0.52, { Size = UDim2.new(1, 0, 0, open and (baseH + 114) or baseH) })
					Motion.Glide(contStroke, 0.42, { Color = open and T.Accent or T.BorderSubtle, Transparency = open and 0.45 or 0.86 }, Enum.EasingStyle.Quint)
				end)
				OnTheme(function() container.BackgroundColor3 = T.RowBG; tLbl.TextColor3 = T.TextMain end)
				registerSearch(container, cCfg.Title, cCfg.Description)
				return registerControl({Instance=container,Set=function(col,silent)h,s,v=Color3.toHSV(col);applyCol(silent==true)end,Get=function()return color end,SetDimmed=makeDimHelper(container)},cCfg)
			end

			function SectionAPI:AddAccentPicker(title)
				itemOrder += 1
				local box = New("Frame", {
					Parent = card, LayoutOrder = itemOrder, Size = UDim2.new(1, 0, 0, 70),
					BackgroundColor3 = T.RowBG, BackgroundTransparency = 0.40, ZIndex = 17,
				})
				Corner(box, 11)
				SubtleStroke(box, 0.86, 1)
				local lbl = New("TextLabel", {
					Parent = box, Position = UDim2.fromOffset(14, 8), Size = UDim2.new(1, -28, 0, 14),
					BackgroundTransparency = 1, Text = tostring(title or "Accent"), FontFace = Fonts.SemiBold, TextSize = 11,
					TextColor3 = T.TextSub, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 18,
				})
				local row = New("Frame", { Parent = box, Position = UDim2.fromOffset(10, 26), Size = UDim2.new(1, -20, 0, 38), BackgroundTransparency = 1, ZIndex = 18 })
				New("UIListLayout", { Parent = row, FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 12) })

				local rings = {}
				for idx, preset in ipairs(AccentPresets) do
					local slot = New("TextButton", { Parent = row, Size = UDim2.fromOffset(36, 36), BackgroundTransparency = 1, Text = "", ZIndex = 19 })
					local orb = New("Frame", { Parent = slot, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 3), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = preset.Primary, ZIndex = 20 })
					Corner(orb, 99)
					local orbScale = New("UIScale", { Parent = orb, Scale = 1 })
					local ring = New("Frame", { Parent = slot, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 12), Size = UDim2.fromOffset(26, 26), BackgroundTransparency = 1, Visible = (idx == 1), ZIndex = 21 })
					Corner(ring, 99)
					New("UIStroke", { Parent = ring, Color = preset.Primary, Thickness = 1.5, Transparency = 0.25 })
					rings[idx] = ring
					New("TextLabel", { Parent = slot, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 0), Size = UDim2.new(1, 4, 0, 12), BackgroundTransparency = 1, Text = preset.Name, FontFace = Fonts.Regular, TextSize = 9, TextColor3 = T.TextSub, ZIndex = 20 })
					slot.MouseEnter:Connect(function() Motion.Glide(orbScale, 0.34, { Scale = 1.18 }, Enum.EasingStyle.Quint) end)
					slot.MouseLeave:Connect(function() Motion.Glide(orbScale, 0.38, { Scale = 1 }, Enum.EasingStyle.Quint) end)
					slot.Activated:Connect(function()
						for j, r in ipairs(rings) do r.Visible = (j == idx) end
						T.Accent = preset.Primary; T.AccentSecondary = preset.Secondary; T.OnAccent = preset.OnAccent
						ApplyTheme(true)
						Notify({ Title = "Mochi Accent", Content = "Switched to " .. preset.Name, Type = "Info", Duration = 2.2 })
					end)
				end
				OnTheme(function() box.BackgroundColor3 = T.RowBG; lbl.TextColor3 = T.TextSub end)
				registerSearch(box, title or "Accent", "accent color swatch")
			end

			function SectionAPI:AddParagraph(pCfg)
				pCfg = type(pCfg) == "table" and pCfg or { Title = tostring(pCfg) }
				itemOrder += 1
				local box = New("Frame", {
					Parent = card, LayoutOrder = itemOrder, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundColor3 = T.RowBG, BackgroundTransparency = 0.40, ZIndex = 17,
				})
				Corner(box, 11)
				SubtleStroke(box, 0.86, 1)
				Pad(box, 12, 14, 12, 14)
				New("UIListLayout", { Parent = box, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 5) })
				local tLbl = New("TextLabel", { Parent = box, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 17), BackgroundTransparency = 1, Text = tostring(pCfg.Title or "About"), FontFace = Fonts.SemiBold, TextSize = 13, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 18 })
				local cLbl = New("TextLabel", { Parent = box, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = tostring(pCfg.Content or ""), FontFace = Fonts.Regular, TextSize = 12, TextColor3 = T.TextSub, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 18 })
				OnTheme(function() box.BackgroundColor3 = T.RowBG; tLbl.TextColor3 = T.TextMain; cLbl.TextColor3 = T.TextSub end)
				registerSearch(box, pCfg.Title, pCfg.Content)
				return { SetTitle = function(t) tLbl.Text = tostring(t) end, SetContent = function(c) cLbl.Text = tostring(c) end }
			end

			return SectionAPI
		end

		return createSection
	end

	local PageFades = setmetatable({}, {__mode="k"})
	local function cancelPageFade(page, finish)
		local fade=PageFades[page]
		if not fade then return end
		PageFades[page]=nil
		Motion.Stop(fade.Driver)
		fade.Connection:Disconnect()
		for _,record in ipairs(fade.Records) do
			if record.Node.Parent then record.Node[record.Property]=record.Base end
		end
		fade.Driver:Destroy()
		if finish and fade.Complete then fade.Complete() end
	end
	local function fadePage(page, from, target, duration, complete)
		cancelPageFade(page)
		for _=1,3 do
			local nested={}
			for child in pairs(PageFades) do
				if child:IsDescendantOf(page) then table.insert(nested,child) end
			end
			if #nested==0 then break end
			for _,child in ipairs(nested) do cancelPageFade(child,true) end
		end
		local records={}
		for _,node in ipairs(page:GetDescendants()) do
			local properties={}
			if node:IsA("GuiObject") then table.insert(properties,"BackgroundTransparency") end
			if node:IsA("TextLabel") or node:IsA("TextButton") or node:IsA("TextBox") then table.insert(properties,"TextTransparency") end
			if node:IsA("ImageLabel") or node:IsA("ImageButton") then table.insert(properties,"ImageTransparency") end
			if node:IsA("UIStroke") then table.insert(properties,"Transparency") end
			for _,property in ipairs(properties) do
				if node[property]<1 then table.insert(records,{Node=node,Property=property,Base=node[property]}) end
			end
		end
		local driver=New("NumberValue",{Parent=page,Name="PageOpacity",Value=from})
		local function apply(alpha)
			for _,record in ipairs(records) do
				if record.Node.Parent then record.Node[record.Property]=record.Base+(1-record.Base)*alpha end
			end
		end
		local fade={Driver=driver,Records=records,Complete=complete}
		fade.Connection=driver.Changed:Connect(apply)
		PageFades[page]=fade
		apply(from)
		Motion.Glide(driver,duration,{Value=target},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,function()
			if PageFades[page]~=fade then return end
			cancelPageFade(page)
			if complete then complete() end
		end)
	end
	local function transitionPage(previous, target, homeY, selected)
		cancelPageFade(target)
		target.Visible=false
		local function reveal()
			if state.Destroyed or not target.Parent or not selected() then return end
			target.Position=UDim2.fromOffset(0,homeY+12)
			target.Visible=true
			fadePage(target,1,0,.52)
			Motion.Glide(target,.62,{Position=UDim2.fromOffset(0,homeY)},Enum.EasingStyle.Sine,Enum.EasingDirection.Out)
		end
		if previous and previous.Parent and previous.Visible then
			fadePage(previous,0,1,.24,function()
				if previous~=target and previous.Parent then previous.Visible=false end
				reveal()
			end)
		else
			reveal()
		end
	end

	local tabCounter = 0

	local function SelectTab(tabObj)
		if state.CurrentTab==tabObj then return end
		local previous=state.CurrentTab
		state.CurrentTab=tabObj
		state.CurrentTabIndex=tabObj.Index
		for _,tab in ipairs(state.Tabs) do
			local active=tab==tabObj
			Motion.Glide(tab.Button,.5,{BackgroundColor3=T.AccentSoft,BackgroundTransparency=active and .32 or 1},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
			Motion.Glide(tab.Label,.5,{TextColor3=active and T.TextMain or T.TextSub},Enum.EasingStyle.Sine)
			Motion.Glide(tab.Icon,.5,{ImageColor3=active and T.Accent or T.TextDim},Enum.EasingStyle.Sine)
			Motion.Glide(tab.IconScale,.55,{Scale=active and 1.06 or 1},Enum.EasingStyle.Sine)
			if tab~=tabObj and tab~=previous then cancelPageFade(tab.Page);tab.Page.Visible=false end
		end
		transitionPage(previous and previous.Page,tabObj.Page,0,function()return state.CurrentTab==tabObj end)
	end

	function Window:CreateTab(cfg)
		cfg = type(cfg) == "table" and cfg or { Name = tostring(cfg) }
		tabCounter += 1
		local myIndex = tabCounter

		local btn = cfg.Header and SettingsButton or New("TextButton", { Parent = DockItems, LayoutOrder = myIndex, Size = UDim2.fromOffset(82, 42), BackgroundTransparency = 1, Text = "", ClipsDescendants = true, ZIndex = 27 })
		Corner(btn, 21)
		local ic = New("ImageLabel", { Parent = btn, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 6), Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, Image = resolveIcon(cfg.Icon or "sparkles"), ImageColor3 = T.TextDim, ZIndex = 28 })
		local icScale = New("UIScale", { Parent = ic, Scale = 1 })
		local lbl = New("TextLabel", { Parent = btn, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -4), Size = UDim2.new(1, -8, 0, 12), BackgroundTransparency = 1, Text = tostring(cfg.Name or ("Tab " .. myIndex)), FontFace = Fonts.SemiBold, TextSize = 10, TextColor3 = T.TextSub, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 28 })
		local page = New("Frame", { Parent = ContentStage, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ZIndex = 14 })

		if cfg.Header then ic.AnchorPoint=Vector2.new(.5,.5);ic.Position=UDim2.fromScale(.5,.5);lbl.Visible=false end
		local tabObj = { Header=cfg.Header==true, Index = myIndex, Button = btn, Icon = ic, IconScale = icScale, Label = lbl, Page = page }
		table.insert(state.Tabs, tabObj)
		Responsive:Update()

		OnTheme(function()
			local active = (state.CurrentTab == tabObj)
			btn.BackgroundColor3=T.AccentSoft
			btn.BackgroundTransparency=active and .32 or 1
			lbl.TextColor3 = active and T.TextMain or T.TextSub
			ic.ImageColor3 = active and T.Accent or T.TextDim
		end)
		btn.MouseEnter:Connect(function()
			if state.CurrentTab ~= tabObj then
				Motion.Glide(lbl, 0.34, { TextColor3 = T.TextMain }, Enum.EasingStyle.Quint)
				Motion.Glide(icScale, 0.34, { Scale = 1.08 }, Enum.EasingStyle.Quint)
				Motion.Glide(ic, 0.34, { Position = cfg.Header and UDim2.fromScale(.5,.5)or UDim2.new(0.5,0,0,4) }, Enum.EasingStyle.Quint)
			end
		end)
		btn.MouseLeave:Connect(function()
			if state.CurrentTab ~= tabObj then
				Motion.Glide(lbl, 0.38, { TextColor3 = T.TextSub }, Enum.EasingStyle.Quint)
				Motion.Glide(icScale, 0.38, { Scale = 1 }, Enum.EasingStyle.Quint)
				Motion.Glide(ic, 0.38, { Position = cfg.Header and UDim2.fromScale(.5,.5)or UDim2.new(0.5,0,0,6) }, Enum.EasingStyle.Quint)
			end
		end)
		btn.InputBegan:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then SpawnRipple(btn,inp.Position,T.Accent)end end)
		btn.Activated:Connect(function()SelectTab(tabObj)end)

		if #state.Tabs == 1 then SelectTab(tabObj) end

		local defaultCreateSection = nil
		local subBar, subList
		local subTabs = {}
		local currentSub, currentSubIdx = nil, 0
		local TabAPI = {}
		function TabAPI:Select()SelectTab(tabObj)end
		local subOffset=state.IsTouch and 54 or 42

		function TabAPI:CreateSection(sectionTitle, side)
			if not defaultCreateSection then defaultCreateSection = buildColumnCanvas(page, 0, tostring(cfg.Name or myIndex)) end
			return defaultCreateSection(sectionTitle, side)
		end

		function TabAPI:CreateSubTab(subName)
			if not subBar then
				subBar = New("Frame", { Parent = page, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = T.InputBG, BackgroundTransparency = 0.25, ZIndex = 18 })
				Corner(subBar, 99)
				SubtleStroke(subBar, 0.74, 1)
				subList = New("Frame", { Parent = subBar, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, ZIndex = 20 })
				Pad(subList, 3, 3, 3, 3)
				New("UIListLayout", { Parent = subList, FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) })
				OnTheme(function() subBar.BackgroundColor3 = T.InputBG end)
			end

			local idx = #subTabs + 1
			local sBtn = New("TextButton", { Parent = subList, LayoutOrder = idx, Size = UDim2.fromOffset(104, 26), BackgroundTransparency = 1, Text = tostring(subName or ("Group " .. idx)), FontFace = Fonts.SemiBold, TextSize = 11, TextColor3 = T.TextSub, ZIndex = 21 })
			Corner(sBtn, 99)
			local subPage = New("Frame", { Parent = page, Position = UDim2.fromOffset(0, subOffset), Size = UDim2.new(1, 0, 1, -subOffset), BackgroundTransparency = 1, Visible = false, ZIndex = 15 })

			local subCreateSec = buildColumnCanvas(subPage, 0, tostring(cfg.Name or myIndex).."/"..tostring(subName or idx))
			local sObj = { Index = idx, Button = sBtn, Page = subPage }
			table.insert(subTabs, sObj)
			Responsive:Add(function()
				subOffset=state.IsTouch and 54 or 42
				subBar.Size=UDim2.fromOffset(0,state.IsTouch and 44 or 32)
				for _,sub in ipairs(subTabs)do
					sub.Button.Size=UDim2.fromOffset(104,state.IsTouch and 36 or 26)
					sub.Page.Size=UDim2.new(1,0,1,-subOffset)
					if not PageFades[sub.Page]then sub.Page.Position=UDim2.fromOffset(0,subOffset)end
				end
			end)
			OnTheme(function() sBtn.BackgroundColor3=T.AccentSoft;sBtn.TextColor3=currentSub==sObj and T.TextMain or T.TextSub end)

			local function selectSub(target)
				if currentSub==target then return end
				local previous=currentSub
				currentSub=target;currentSubIdx=target.Index
				for _,sub in ipairs(subTabs) do
					local active=sub==target
					Motion.Glide(sub.Button,.5,{BackgroundColor3=T.AccentSoft,BackgroundTransparency=active and .16 or 1,TextColor3=active and T.TextMain or T.TextSub},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
					if sub~=target and sub~=previous then cancelPageFade(sub.Page);sub.Page.Visible=false end
				end
				transitionPage(previous and previous.Page,target.Page,subOffset,function()return currentSub==target end)
			end

			sBtn.Activated:Connect(function() selectSub(sObj) end)
			if idx == 1 then selectSub(sObj) end
			return { CreateSection = function(_, secTitle, side) return subCreateSec(secTitle, side) end }
		end

		return TabAPI
	end

	Window.Notify = function(_, cfg) Notify(cfg) end

	Window.Prompt = function(_, cfg)
		cfg = type(cfg) == "table" and cfg or {}
		modalTitle.Text = tostring(cfg.Title or "Confirm")
		modalBody.Text = tostring(cfg.Content or "Are you sure?")
		modalOk.Text = tostring(cfg.ConfirmText or "Confirm")
		modalCancel.Text = tostring(cfg.CancelText or "Cancel")
		promptOkCb = cfg.OnConfirm; promptCancelCb = cfg.OnCancel
		ModalBackdrop.Visible = true; ModalBackdrop.BackgroundTransparency = 1; modalScale.Scale = 0.92
		Motion.Glide(ModalBackdrop, 0.45, { BackgroundTransparency = 0.36 }, Enum.EasingStyle.Quint)
		Motion.Glide(modalScale, 0.50, { Scale = 1 })
	end

	Window.SetTheme = function(_, name)
		if Themes[name] then
			loadPalette(name); ApplyTheme(true)
			Notify({ Title = "Mochi Theme", Content = "Switched to " .. name, Type = "Success", Duration = 2.4 })
		end
	end

	local WorldPanel={}
	local RecallButton=New("TextButton",{
		Parent=Screen,Name="RecallPanelButton",AnchorPoint=Vector2.new(1,1),
		Position=UDim2.new(1,-24,1,-24),Size=UDim2.fromOffset(188,38),
		BackgroundColor3=T.DockBG,BackgroundTransparency=.12,Text="Bring panel nearby Â· R",
		TextColor3=T.TextMain,FontFace=Fonts.Medium,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,
		Visible=false,ZIndex=145,
	})
	Corner(RecallButton,12)
	SubtleStroke(RecallButton,.5,1)
	local function refreshRecallButton()
		RecallButton.Visible=state.World~=nil and state.ShowRecallButton
		RecallButton.Text="Bring panel nearby Â· "..ShortKey(state.RecallKey)
		RecallButton.BackgroundColor3=T.DockBG
		RecallButton.TextColor3=T.TextMain
	end
	clampWorldFrame=function(frame,size)
		local extent=(math.abs(frame.RightVector.Y)*size.X+math.abs(frame.UpVector.Y)*size.Y+math.abs(frame.ZVector.Y)*size.Z)/2
		local reference=frame.Position.Y+extent+8
		local camera=workspace.CurrentCamera
		if camera then reference=math.max(reference,camera:GetRenderCFrame().Position.Y+extent+8) end
		if state.World and state.World.SafeProbeY then reference=math.max(reference,state.World.SafeProbeY) end
		local character=LocalPlayer.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		if root then reference=math.max(reference,root.Position.Y+extent+8) end
		local exclude={}
		if character then table.insert(exclude,character) end
		if state.World then table.insert(exclude,state.World.Part) end
		local params=RaycastParams.new()
		params.ExcludeInstances=exclude
		params.RespectCanCollide=true
		params.IgnoreWater=true
		local right=frame.RightVector*size.X/2
		local depth=frame.ZVector*size.Z/2
		local offsets={Vector3.new(0,0,0),right+depth,right-depth,depth-right,(right+depth)*-1}
		local highest=nil
		for _,offset in ipairs(offsets) do
			local origin=Vector3.new(frame.Position.X+offset.X,reference,frame.Position.Z+offset.Z)
			local hit=workspace:Raycast(origin,Vector3.new(0,-512,0),params)
			if hit and hit.Normal.Y>.35 then highest=math.max(highest or hit.Position.Y,hit.Position.Y) end
		end
		local result=frame
		if highest then
			local lift=highest+extent+.2-frame.Position.Y
			if lift>0 then result=frame+Vector3.new(0,lift,0) end
		end
		if state.World then state.World.SafeProbeY=result.Position.Y+extent+8 end
		return result
	end
	local function updateWorldButton()
		WorldButton.Text=state.World and "2D" or "3D"
		WorldButton.BackgroundColor3=state.World and T.AccentSoft or T.InputBG
		islandTitle.Text=state.World and "Return to screen" or "Mochi Hub"
		refreshRecallButton()
	end
	local function projectedFrame(camera, center, pixels, depth)
		local viewport=camera.ViewportSize
		local ray=camera:ViewportPointToRay(center.X,center.Y,0)
		local cameraFrame=camera:GetRenderCFrame()
		local forward=cameraFrame.LookVector
		local directionDepth=math.max(ray.Direction:Dot(forward),.01)
		local center3D=ray.Origin+ray.Direction*(depth/directionDepth)
		local topRay=camera:ViewportPointToRay(viewport.X/2,0,0)
		local bottomRay=camera:ViewportPointToRay(viewport.X/2,viewport.Y,0)
		local top=topRay.Origin+topRay.Direction*(depth/math.max(topRay.Direction:Dot(forward),.01))
		local bottom=bottomRay.Origin+bottomRay.Direction*(depth/math.max(bottomRay.Direction:Dot(forward),.01))
		local unitsPerPixel=(top-bottom).Magnitude/math.max(viewport.Y,1)
		local frame=CFrame.new(center3D+forward*.06)*cameraFrame.Rotation
		return frame,Vector3.new(pixels.X*unitsPerPixel,pixels.Y*unitsPerPixel,.12)
	end
	local function desiredWorldFrame()
		local camera=workspace.CurrentCamera
		if not camera then return nil end
		local frame=camera:GetRenderCFrame()
		local forward=Vector3.new(frame.LookVector.X,0,frame.LookVector.Z)
		if forward.Magnitude<.05 then forward=Vector3.new(0,0,-1) else forward=forward.Unit end
		local right=forward:Cross(Vector3.yAxis)
		local position=frame.Position+forward*12+right*6
		return clampWorldFrame(CFrame.lookAt(position,position+forward,Vector3.yAxis),Vector3.new(state.WinWidth/100,state.WinHeight/100,.12))
	end
	function WorldPanel:Release()
		local world=state.World
		state.World=nil
		state.WorldBusy=false
		refreshRecallButton()
		if not world then return end
		for _,connection in ipairs(world.Connections or {}) do connection:Disconnect() end
		if WindowRoot.Parent==world.Gui and not state.Destroyed then WindowRoot.Parent=Viewport end
		Motion.Stop(world.Part)
		if world.Gui.Parent and not world.GuiDestroying then world.Gui:Destroy() end
		if world.Part.Parent and not world.PartDestroying then world.Part:Destroy() end
	end
	function WorldPanel:ReturnImmediately()
		if state.Destroyed then return end
		local world=state.World
		if not world then return end
		WindowRoot.Parent=Viewport
		WindowRoot.Position=state.SavedPosition
		WindowRoot.Visible=true
		WindowSurface.Size=UDim2.fromOffset(state.WinWidth,state.WinHeight)
		WindowScale.Scale=fittedScale()
		MainCanvas.GroupTransparency=0
		Shadow.Visible=true
		ResizeGrip.Visible=true
		AppLayer.Visible=true
		state.Open=true
		self:Release()
		updateWorldButton()
		if state.BlurEnabled then Motion.Glide(BlurEffect,.6,{Size=state.BlurStrength},Enum.EasingStyle.Sine) end
		refreshViewport()
	end
	function Window:SetWorldMode(enabled)
		enabled=enabled==true
		if state.Destroyed or state.WorldBusy or state.Resizing or not state.Loaded then return false end
		if enabled==(state.World~=nil) then return true end
		local camera=workspace.CurrentCamera
		if not camera then return false end
		if enabled then
			if not state.Open then return false end
			local destination=desiredWorldFrame()
			local center=WindowSurface.AbsolutePosition+WindowSurface.AbsoluteSize/2
			local startFrame,startSize=projectedFrame(camera,center,WindowSurface.AbsoluteSize,6)
			local part=New("Part",{
				Name="MochiWorldPanel",Anchored=true,CanCollide=false,CanTouch=false,CanQuery=true,
				CastShadow=false,Material=Enum.Material.Glass,Color=T.WindowBG,Transparency=.68,
				Size=startSize,CFrame=startFrame,Parent=workspace,
			})
			local surface=New("SurfaceGui",{
				Name="MochiWorldSurface",Parent=LocalPlayer:WaitForChild("PlayerGui"),Adornee=part,
				Face=Enum.NormalId.Back,SizingMode=Enum.SurfaceGuiSizingMode.FixedSize,
				CanvasSize=Vector2.new(state.WinWidth,state.WinHeight),AlwaysOnTop=false,
				LightInfluence=0,Brightness=1.3,MaxDistance=100,Active=true,
				ZIndexBehavior=Enum.ZIndexBehavior.Sibling,ResetOnSpawn=false,
			})
			state.World={Part=part,Gui=surface,Connections={}}
			state.WorldBusy=true
			state.TransitionId+=1
			Motion.Stop(WindowRoot);Motion.Stop(WindowSurface);Motion.Stop(WindowScale);Motion.Stop(MainCanvas)
			WindowRoot.Parent=surface
			WindowRoot.Position=UDim2.fromScale(.5,.5)
			WindowSurface.Size=UDim2.fromOffset(state.WinWidth,state.WinHeight)
			WindowScale.Scale=1
			MainCanvas.GroupTransparency=0
			Shadow.Visible=false
			ResizeGrip.Visible=true
			AppLayer.Visible=true
			Motion.Glide(BlurEffect,.65,{Size=0},Enum.EasingStyle.Sine)
			updateWorldButton()
			local current=state.World
			local function protectFloor()
				if state.World~=current or current.FloorAdjusting then return end
				local safe=clampWorldFrame(part.CFrame,part.Size)
				if safe.Position.Y>part.Position.Y+.0001 then
					current.FloorAdjusting=true
					part.CFrame=safe
					current.FloorAdjusting=false
				end
			end
			table.insert(current.Connections,part:GetPropertyChangedSignal("CFrame"):Connect(protectFloor))
			table.insert(current.Connections,part:GetPropertyChangedSignal("Size"):Connect(protectFloor))
			protectFloor()
			Motion.Glide(part,.95,{CFrame=destination,Size=Vector3.new(state.WinWidth/100,state.WinHeight/100,.12)},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,function()
				if state.World==current then state.WorldBusy=false end
			end)
			table.insert(current.Connections,part.Destroying:Connect(function()
				if state.World==current and not state.Destroyed then current.PartDestroying=true;WorldPanel:ReturnImmediately() end
			end))
			table.insert(current.Connections,surface.Destroying:Connect(function()
				if state.World==current and not state.Destroyed then current.GuiDestroying=true;WorldPanel:ReturnImmediately() end
			end))
		else
			local world=state.World
			state.WorldBusy=true
			local screenSize=Vector2.new(state.WinWidth*fittedScale(),state.WinHeight*fittedScale())
			local viewport=camera.ViewportSize
			local position=state.SavedPosition
			local center=Vector2.new(viewport.X*position.X.Scale+position.X.Offset,viewport.Y*position.Y.Scale+position.Y.Offset)
			local destination,size=projectedFrame(camera,center,screenSize,6)
			Motion.Glide(world.Part,.85,{CFrame=destination,Size=size},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,function()
				if state.World==world and not state.Destroyed then WorldPanel:ReturnImmediately() end
			end)
		end
		return true
	end
	function Window:RecallWorldPanel()
		if not state.World or state.WorldBusy or state.Resizing then return false end
		local destination=desiredWorldFrame()
		if not destination then return false end
		state.WorldBusy=true
		local world=state.World
		Motion.Glide(world.Part,.9,{CFrame=destination},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,function()
			if state.World==world then state.WorldBusy=false end
		end)
		return true
	end
	function Window:IsWorldMode() return state.World~=nil end
	function Window:SetRecallButtonVisible(enabled)
		state.ShowRecallButton=enabled==true
		refreshRecallButton()
	end
	function Window:SetRecallKey(key)
		if typeof(key)~="EnumItem" or key.EnumType~=Enum.KeyCode then return false end
		state.RecallKey=key
		refreshRecallButton()
		return true
	end
	RecallButton.Activated:Connect(function() Window:RecallWorldPanel() end)
	WorldButton.Activated:Connect(function() Window:SetWorldMode(not state.World) end)
	OnTheme(function()
		updateWorldButton()
		if state.World then state.World.Part.Color=T.WindowBG end
	end)

	Window.GetThemes = function() return ThemeNames end
	Window.SetBlurEnabled = function(_, e) state.BlurEnabled = e == true; if state.Open and not state.World then Motion.Glide(BlurEffect, 0.65, { Size = state.BlurEnabled and state.BlurStrength or 0 }, Enum.EasingStyle.Quint) end end
	Window.SetGlassClarity = function(_, pct) state.GlassClarity = math.clamp(tonumber(pct) or 30, 0, 100); Motion.Glide(MainCanvas, 0.45, { BackgroundTransparency = getGlassBgTrans() }, Enum.EasingStyle.Quint) end
	Window.SetScale = function(_, pct) state.UserScale = math.clamp((tonumber(pct) or 100) / 100, 0.75, 1.25); refreshViewport() end
	Window.SetAnimationSpeed = function(_, mult) Motion.Speed = math.clamp(tonumber(mult) or 1.0, 0.4, 2.0) end
	Window.SetToggleKey = function(_, k) state.ToggleKey = k end

	do
		local profiles={}
		local configPath="MochiUI-Profiles-"..tostring(LocalPlayer.UserId).."-"..tostring(game.PlaceId)..".json"
		local function encode(value,depth)
			depth=depth or 0
			if depth>6 then error("Config is too deeply nested")end
			if typeof(value)=="Color3"then return {Type="Color3",R=value.R,G=value.G,B=value.B}end
			if typeof(value)=="EnumItem"then return {Type="KeyCode",Name=value.Name}end
			if type(value)=="table"then local copy={};for key,item in pairs(value)do copy[key]=encode(item,depth+1)end;return copy end
			if type(value)=="boolean"or type(value)=="string"or type(value)=="number"then return value end
			return nil
		end
		local function decode(value,depth)
			depth=depth or 0
			if depth>6 then error("Config is too deeply nested")end
			if type(value)~="table"then return value end
			if value.Type=="Color3"then return Color3.new(value.R,value.G,value.B)end
			if value.Type=="KeyCode"then return Enum.KeyCode[value.Name]end
			local copy={};for key,item in pairs(value)do copy[key]=decode(item,depth+1)end;return copy
		end
		local function matches(flag,scope)
			return scope==nil or tostring(flag):sub(1,#scope)==scope
		end
		Window.ExportConfig=function(_,scope)
			local data={}
			for flag,control in pairs(state.Flags)do
				if matches(flag,scope)then local ok,value=pcall(control.Get);if ok then data[flag]=encode(value)end end
			end
			return HttpService:JSONEncode(data)
		end
		Window.ImportConfig=function(_,json,scope)
			local ok,data=pcall(function()return HttpService:JSONDecode(json)end)
			if not ok or type(data)~="table"then return false end
			for flag,value in pairs(data)do
				local control=state.Flags[flag]
				if control and control.Set and matches(flag,scope)then local decoded,result=pcall(decode,value);if decoded then pcall(control.Set,result,false)end end
			end
			return true
		end
		local function readProfiles()
			if type(readfile)~="function"then return end
			local ok,data=pcall(function()return HttpService:JSONDecode(readfile(configPath))end)
			if ok and type(data)=="table"then profiles=data end
		end
		function Window:SaveConfig(name,scope)
			name=tostring(name or "Default"):sub(1,64)
			if name==""then return false,"Enter a profile name"end
			if type(writefile)~="function"or type(readfile)~="function"then return false,"File saving is unavailable; use Export instead"end
			readProfiles()
			local snapshot=self:ExportConfig(scope)
			local previous=profiles[name];profiles[name]=snapshot
			local ok=pcall(function()local body=HttpService:JSONEncode(profiles);writefile(configPath,body);assert(readfile(configPath)==body)end)
			if not ok then profiles[name]=previous;return false,"The profile could not be written"end
			return true
		end
		function Window:LoadConfig(name,scope)
			readProfiles()
			local snapshot=profiles[tostring(name or "Default")]
			if type(snapshot)~="string"then return false,"Profile not found"end
			return self:ImportConfig(snapshot,scope)
		end
		function Window:GetConfigs()
			readProfiles();local names={};for name in pairs(profiles)do names[#names+1]=name end;table.sort(names);return names
		end
	end

	Window.Destroy = function()
		if state.Destroyed then return end
		state.Destroyed = true
		WorldPanel:Release()
		for page in pairs(PageFades) do cancelPageFade(page) end
		for _, conn in ipairs(connections) do pcall(function() conn:Disconnect() end) end
		if BlurEffect.Parent then BlurEffect:Destroy() end
		if Screen.Parent then Screen:Destroy() end
	end

	function Responsive:Update()
		if state.Destroyed then return end
		state.IsTouch=UserInputService.PreferredInput==Enum.PreferredInput.Touch
		for _,hook in ipairs(self.Hooks)do hook()end
	end
	Responsive:Add(function()
		local compact=state.WinWidth<620
		local touch=state.IsTouch
		local headerHeight=compact and 112 or 64
		Header.Size=UDim2.new(1,0,0,headerHeight)
		BrandSlot.Position=UDim2.new(0,compact and 14 or 22,.5,compact and -22 or 2)
		TitleLbl.Position=UDim2.fromOffset(compact and 58 or 66,15)
		TitleLbl.Size=compact and UDim2.new(1,-200,0,18)or UDim2.fromOffset(220,18)
		SubLbl.Position=UDim2.fromOffset(compact and 58 or 66,34)
		SubLbl.Size=compact and UDim2.new(1,-200,0,14)or UDim2.fromOffset(240,14)
		SubLbl.TextTruncate=Enum.TextTruncate.AtEnd
		local iconSize=touch and 44 or 32
		WorldButton.Size=UDim2.fromOffset(iconSize,iconSize);CloseBtn.Size=UDim2.fromOffset(iconSize,iconSize);SettingsButton.Size=UDim2.fromOffset(iconSize,iconSize)
		WorldButton.Position=UDim2.new(1,touch and -58 or -60,0,34)
		CloseBtn.Position=UDim2.new(1,touch and -10 or -22,0,34)
		SettingsButton.Position=UDim2.new(1,touch and -106 or -98,0,34)
		if compact then TitleLbl.Size=UDim2.new(1,-216,0,18);SubLbl.Size=UDim2.new(1,-216,0,14);TitleLbl.TextSize=14;SubLbl.TextSize=10 else TitleLbl.TextSize=15;SubLbl.TextSize=11 end
		SearchPill.AnchorPoint=compact and Vector2.new(.5,.5)or Vector2.new(1,.5)
		SearchPill.Position=compact and UDim2.new(.5,0,0,86)or UDim2.new(1,touch and -160 or -138,0,34)
		SearchPill.Size=compact and UDim2.new(1,-28,0,touch and 44 or 40)or UDim2.fromOffset(192,touch and 40 or 32)
		ContentStage.Position=UDim2.fromOffset(0,compact and 120 or 64)
		ContentStage.Size=UDim2.new(1,0,1,compact and -206 or(touch and -150 or -138))
		ResizeGrip.Size=UDim2.fromOffset(touch and 48 or 40,touch and 48 or 40)
		local count=0;for _,item in ipairs(state.Tabs)do if not item.Header then count+=1 end end
		local width=math.min(82,math.max(44,(state.WinWidth-(compact and 112 or 44))/math.max(1,count)-4))
		for _,tab in ipairs(state.Tabs)do
			if not tab.Header then
				tab.Button.Size=UDim2.fromOffset(width,touch and 48 or 42)
			end
		end
		local natural=12+count*width+math.max(0,count-1)*4
		DockWrap.Size=UDim2.fromOffset(math.min(natural,math.max(44,state.WinWidth-(compact and 100 or 44))),touch and 58 or 52)
		DockWrap.Position=UDim2.new(.5,compact and -12 or 0,1,touch and -12 or -16)
		ToastStack.Size=UDim2.fromOffset(math.max(180,math.min(316,Viewport.AbsoluteSize.X-24)),420)
		ToastStack.Position=UDim2.new(1,-12,1,-12)
		local modalWidth=math.min(350,state.WinWidth-28)
		ModalCard.Size=UDim2.fromOffset(modalWidth,166)
	end)
	Responsive:Update()
	Track(UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(refreshViewport))

	function Window:CreateSettings()
		if self.Settings then return self.Settings end
		SettingsButton.Visible=true
		local tab=self:CreateTab({Name="Settings",Icon="settings",Header=true})
		self.Settings=tab
		local motion=tab:CreateSection("Animation Speed","Left")
		motion:AddSlider({Title="Animation Speed",Min=.5,Max=1.6,Default=1,Step=.1,Suffix="x",Persist=false,Callback=function(value)self:SetAnimationSpeed(value)end})
		local configs=tab:CreateSection("Configs","Left")
		local name=configs:AddInput({Title="Profile Name",Default="Default",Placeholder="Profile name",Persist=false})
		configs:AddButtonRow({Primary={Title="Save",Callback=function()
			local ok,message=self:SaveConfig(name.Get());self:Notify({Title=ok and "Saved"or"Unable to save",Content=ok and name.Get()or message,Type=ok and"Success"or"Warning"})
		end},Secondary={Title="Load",Callback=function()
			local ok,message=self:LoadConfig(name.Get());self:Notify({Title=ok and"Loaded"or"Unable to load",Content=ok and name.Get()or(message or"Invalid profile"),Type=ok and"Success"or"Warning"})
		end}})
		local json=configs:AddInput({Title="Config JSON",Placeholder="Paste a config",Persist=false})
		configs:AddButtonRow({Primary={Title="Export",Callback=function()json.Set(self:ExportConfig());self:Notify({Title="Exported",Content="Config placed in the JSON field",Type="Success"})end},Secondary={Title="Import",Callback=function()
			local ok=self:ImportConfig(json.Get());self:Notify({Title=ok and"Imported"or"Invalid config",Content=ok and"Feature settings restored"or"Check the JSON field",Type=ok and"Success"or"Error"})
		end}})
		local world=tab:CreateSection("World Panel","Right")
		world:AddButton({Title="Place in World",Callback=function()self:SetWorldMode(true)end})
		world:AddButton({Title="Return to Screen",Callback=function()self:SetWorldMode(false)end})
		world:AddButton({Title="Bring Panel Nearby",Callback=function()self:RecallWorldPanel()end})
		world:AddKeybind({Title="Bring Nearby Key",Default=state.RecallKey,Persist=false,OnChanged=function(key)self:SetRecallKey(key)end})
		world:AddToggle({Title="On-screen Recall Button",Default=state.ShowRecallButton,Persist=false,Callback=function(value)self:SetRecallButtonVisible(value)end})
		local background=tab:CreateSection("Background Blur","Right")
		background:AddToggle({Title="Background Blur",Default=state.BlurEnabled,Persist=false,Callback=function(value)self:SetBlurEnabled(value)end})
		local menu=tab:CreateSection("Menu","Right")
		menu:AddKeybind({Title="Menu Key",Default=state.ToggleKey,Persist=false,OnChanged=function(key)self:SetToggleKey(key)end})
		menu:AddButton({Title="Unload Mochi",Danger=true,Callback=function()
			self:Prompt({Title="Unload Mochi Hub?",Content="Close this interface?",ConfirmText="Unload",CancelText="Keep Open",OnConfirm=function()self:Destroy()end})
		end})
		return tab
	end
	function Window:OpenSettings()
		self:CreateSettings():Select()
	end
	if options.Settings~=false then task.defer(function()if not state.Destroyed then Window:CreateSettings()end end)else SettingsButton.Visible=false end

	task.defer(function()
		if state.Destroyed then return end
		state.Open = true
		WindowScale.Scale = fittedScale() * 0.96
		WindowRoot.Visible = true

		Motion.Glide(Island, 0.75, { Position = UDim2.new(0.5, 0, 0, 10) })
		Motion.Glide(WindowRoot, 0.78, { Position = UDim2.fromScale(0.5, 0.5) })
		Motion.Glide(WindowScale, 0.78, { Scale = fittedScale() })
		Motion.Glide(MainCanvas, 0.65, { GroupTransparency = 0 }, Enum.EasingStyle.Quint)
		Motion.Glide(Shadow, 0.75, { ImageTransparency = 0.42 }, Enum.EasingStyle.Quint)
		if state.BlurEnabled then
			Motion.Glide(BlurEffect, 0.85, { Size = state.BlurStrength }, Enum.EasingStyle.Quint)
		end
		Motion.Glide(LoaderCenter, 0.72, { Position = UDim2.fromScale(0.5, 0.5) })

		task.delay(0.18, function()
			if not LoaderFill.Parent then return end
			Motion.Glide(LoaderFill, 0.95, { Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Quint)
		end)

		task.delay(1.12, function()
			if state.Destroyed or not LoaderLayer.Parent then return end
			LoaderSub.Text = "Ready"
			Motion.Glide(LoaderCenter, 0.48, { Position = UDim2.new(0.5, 0, 0.5, -14) }, Enum.EasingStyle.Quint)
			Motion.Glide(LoaderTitle, 0.42, { TextTransparency = 1 }, Enum.EasingStyle.Quint)
			Motion.Glide(LoaderSub, 0.42, { TextTransparency = 1 }, Enum.EasingStyle.Quint)
			Motion.Glide(LoaderIc, 0.42, { ImageTransparency = 1 }, Enum.EasingStyle.Quint)
			Motion.Glide(LoaderBadge, 0.42, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quint)
			Motion.Glide(LoaderTrack, 0.42, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quint)
			Motion.Glide(LoaderFill, 0.42, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quint)

			state.Loaded = true
			AppLayer.Visible = state.Open
			AppLayer.Position = UDim2.fromOffset(0, 14)
			Motion.Glide(AppLayer, 0.32, { Position = UDim2.fromOffset(0, 0) })

			task.delay(0.48, function()
				if LoaderLayer.Parent then LoaderLayer:Destroy() end
			end)
		end)
	end)

	Track(Screen.Destroying:Connect(function()
		state.Destroyed = true
		WorldPanel:Release()
		for page in pairs(PageFades) do cancelPageFade(page) end
		for _, connection in ipairs(connections) do connection:Disconnect() end
		if BlurEffect.Parent then BlurEffect:Destroy() end
	end))
	Window.Center = function(self)
		if state.World then Window:RecallWorldPanel();return end
		state.HasDragged = false
		state.SavedPosition = UDim2.fromScale(0.5, 0.5)
		refreshViewport()
	end
	return Window
end

return MochiUI
end)()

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

local VisRight = VisualsTab:CreateSection("About Mochi", "Right")
VisRight:AddParagraph({
	Title = "Silk Glass Edition",
	Content = "Screen and world panel controls.",
})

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
