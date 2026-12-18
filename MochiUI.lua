local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TextService = game:GetService("TextService")
local ContentProvider = game:GetService("ContentProvider")
local MarketplaceService = game:GetService("MarketplaceService")
local StatsService = game:GetService("Stats")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end

local MochiUI = {}
MochiUI.Version = "3.4.0-winter-preview"

local INTER_ASSET = 12187365364
local Fonts = {
	Regular = Font.fromId(INTER_ASSET, Enum.FontWeight.Regular, Enum.FontStyle.Normal),
	Medium = Font.fromId(INTER_ASSET, Enum.FontWeight.Medium, Enum.FontStyle.Normal),
	SemiBold = Font.fromId(INTER_ASSET, Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
	Bold = Font.fromId(INTER_ASSET, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
	ExtraBold = Font.fromId(INTER_ASSET, Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal),
	BrandItalic = Font.fromId(INTER_ASSET, Enum.FontWeight.ExtraBold, Enum.FontStyle.Italic),
}

local Lucide = {
	["heart"] = "rbxassetid://116559368303288",
	["shield"] = "rbxassetid://110987169760162",
	["shield-half"] = "rbxassetid://117842634172647",
	["hand"] = "rbxassetid://130703864968637",
	["code"] = "rbxassetid://107380207681249",
	["code-xml"] = "rbxassetid://130150477351734",
	["rocket"] = "rbxassetid://87412317685854",
	["ban"] = "rbxassetid://90767043015246",
	["circle-slash"] = "rbxassetid://125206439913049",
	["eye"] = "rbxassetid://100033680381365",
	["scan-eye"] = "rbxassetid://99244790601968",
	["search"] = "rbxassetid://121018724060431",
	["sliders-horizontal"] = "rbxassetid://85538382643347",
	["settings"] = "rbxassetid://80758916183665",
	["settings-2"] = "rbxassetid://135684703553372",
	["user"] = "rbxassetid://81589895647169",
	["user-round"] = "rbxassetid://136485052187963",
	["users"] = "rbxassetid://115398113982385",
	["lock"] = "rbxassetid://134724289526879",
	["lock-open"] = "rbxassetid://93597915325122",
	["pin"] = "rbxassetid://120978111007514",
	["minus"] = "rbxassetid://118026365011536",
	["plus"] = "rbxassetid://111774323017047",
	["x"] = "rbxassetid://110786993356448",
	["info"] = "rbxassetid://124560466474914",
	["circle-alert"] = "rbxassetid://83898160590116",
	["chevron-down"] = "rbxassetid://134243273101015",
	["chevron-up"] = "rbxassetid://122444883127455",
	["chevron-right"] = "rbxassetid://92473583511724",
	["check"] = "rbxassetid://93898873302694",
	["copy"] = "rbxassetid://78979572434545",
	["download"] = "rbxassetid://134814648082393",
	["upload"] = "rbxassetid://138212042425501",
	["sparkles"] = "rbxassetid://138635884129147",
	["zap"] = "rbxassetid://130551565616516",
	["crosshair"] = "rbxassetid://134242818164054",
	["target"] = "rbxassetid://87563802520297",
	["globe"] = "rbxassetid://114238209622913",
	["house"] = "rbxassetid://98755624629571",
	["bell"] = "rbxassetid://97392696311902",
	["trophy"] = "rbxassetid://131545003268773",
	["footprints"] = "rbxassetid://139192589041315",
	["person-standing"] = "rbxassetid://125020872044147",
	["swords"] = "rbxassetid://81872698913435",
	["boxes"] = "rbxassetid://136372617578355",
	["palette"] = "rbxassetid://86350350950064",
	["key-round"] = "rbxassetid://83619031955390",
	["folder"] = "rbxassetid://80846616596607",
	["trash-2"] = "rbxassetid://109843431391323",
	["refresh-cw"] = "rbxassetid://138133190015277",
	["flame"] = "rbxassetid://98218034436456",
	["compass"] = "rbxassetid://115123411028382",
	["gamepad-2"] = "rbxassetid://92483947987410",
	["layers"] = "rbxassetid://81973586053257",
	["wand-sparkles"] = "rbxassetid://82546429942392",
	["cat"] = "rbxassetid://124252153404931",
	["paw-print"] = "rbxassetid://112218825427601",
	["activity"] = "rbxassetid://94212016861936",
}

local IconAliases = {
	home = "house",
	throwing = "target",
	qb = "crosshair",
	catching = "code-xml",
	physics = "rocket",
	movement = "person-standing",
	blocking = "ban",
	tackling = "trophy",
	coverage = "shield-half",
	defense = "shield",
	visuals = "eye",
	visual = "eye",
	esp = "scan-eye",
	automatics = "zap",
	kicker = "footprints",
	misc = "boxes",
	utility = "layers",
	general = "sparkles",
	world = "globe",
	player = "user",
	players = "users",
	combat = "swords",
	trolling = "cat",
	config = "sliders-horizontal",
	settings = "sliders-horizontal",
	close = "x",
	minimize = "minus",
}

local Themes = {
	["Moonlit Mochi"] = {
		WindowBG = Color3.fromRGB(13, 10, 18),
		ModalBG = Color3.fromRGB(18, 14, 25),
		CardBG = Color3.fromRGB(18, 14, 25),
		ViewportBG = Color3.fromRGB(22, 17, 31),
		RowBG = Color3.fromRGB(24, 19, 33),
		RowHoverBG = Color3.fromRGB(31, 24, 42),
		PillBG = Color3.fromRGB(33, 26, 45),
		PillHoverBG = Color3.fromRGB(42, 33, 56),
		AccentTint = Color3.fromRGB(43, 24, 44),
		Border = Color3.fromRGB(45, 35, 59),
		RowBorder = Color3.fromRGB(34, 26, 46),
		Divider = Color3.fromRGB(36, 27, 48),
		Accent = Color3.fromRGB(236, 152, 196),
		Accent2 = Color3.fromRGB(186, 134, 245),
		AccentStrong = Color3.fromRGB(224, 120, 178),
		OnAccent = Color3.fromRGB(18, 11, 20),
		Online = Color3.fromRGB(110, 222, 156),
		TextMain = Color3.fromRGB(245, 241, 248),
		TextSub = Color3.fromRGB(148, 137, 165),
		TextDim = Color3.fromRGB(106, 95, 124),
		Knob = Color3.fromRGB(250, 247, 252),
		Backdrop = Color3.fromRGB(6, 4, 10),
	},
	["Soft Kitty"] = {
		WindowBG = Color3.fromRGB(254, 247, 251),
		ModalBG = Color3.fromRGB(255, 251, 253),
		CardBG = Color3.fromRGB(250, 239, 246),
		ViewportBG = Color3.fromRGB(245, 230, 240),
		RowBG = Color3.fromRGB(244, 229, 238),
		RowHoverBG = Color3.fromRGB(238, 218, 231),
		PillBG = Color3.fromRGB(236, 217, 229),
		PillHoverBG = Color3.fromRGB(229, 205, 220),
		AccentTint = Color3.fromRGB(244, 214, 231),
		Border = Color3.fromRGB(220, 192, 209),
		RowBorder = Color3.fromRGB(228, 204, 219),
		Divider = Color3.fromRGB(226, 200, 216),
		Accent = Color3.fromRGB(196, 88, 144),
		Accent2 = Color3.fromRGB(158, 104, 212),
		AccentStrong = Color3.fromRGB(180, 72, 128),
		OnAccent = Color3.fromRGB(255, 250, 253),
		Online = Color3.fromRGB(58, 178, 112),
		TextMain = Color3.fromRGB(42, 30, 44),
		TextSub = Color3.fromRGB(118, 96, 116),
		TextDim = Color3.fromRGB(148, 126, 146),
		Knob = Color3.fromRGB(255, 255, 255),
		Backdrop = Color3.fromRGB(36, 20, 32),
	},
}

Themes["Winter Mode"] = {
	WindowBG = Color3.fromRGB(12, 23, 38),
	ModalBG = Color3.fromRGB(18, 34, 52),
	CardBG = Color3.fromRGB(17, 32, 49),
	ViewportBG = Color3.fromRGB(13, 28, 44),
	RowBG = Color3.fromRGB(23, 42, 61),
	RowHoverBG = Color3.fromRGB(31, 57, 78),
	PillBG = Color3.fromRGB(30, 52, 73),
	PillHoverBG = Color3.fromRGB(42, 70, 93),
	AccentTint = Color3.fromRGB(27, 65, 87),
	Border = Color3.fromRGB(60, 93, 116),
	RowBorder = Color3.fromRGB(40, 69, 91),
	Divider = Color3.fromRGB(37, 61, 81),
	Accent = Color3.fromRGB(151, 221, 247),
	Accent2 = Color3.fromRGB(185, 195, 255),
	AccentStrong = Color3.fromRGB(192, 238, 255),
	OnAccent = Color3.fromRGB(13, 30, 45),
	Online = Color3.fromRGB(139, 227, 209),
	TextMain = Color3.fromRGB(235, 248, 255),
	TextSub = Color3.fromRGB(157, 188, 209),
	TextDim = Color3.fromRGB(108, 144, 170),
	Knob = Color3.fromRGB(241, 253, 255),
	Backdrop = Color3.fromRGB(5, 12, 22),
}

local function New(className, props)
	local inst = Instance.new(className)
	if inst:IsA("GuiObject") then
		inst.BorderSizePixel = 0
	end
	if inst:IsA("TextButton") or inst:IsA("ImageButton") then
		inst.AutoButtonColor = false
	end
	if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
		inst.FontFace = Fonts.Medium
		inst.TextSize = 13
	end
	if inst:IsA("TextBox") then
		inst.ClearTextOnFocus = false
	end
	local parent = props and props.Parent or nil
	if props then
		for k, v in pairs(props) do
			if k ~= "Parent" then
				inst[k] = v
			end
		end
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function Corner(parent, radius)
	return New("UICorner", {
		CornerRadius = UDim.new(0, radius or 8),
		Parent = parent,
	})
end

local function Pad(parent, top, right, bottom, left)
	return New("UIPadding", {
		PaddingTop = UDim.new(0, top or 0),
		PaddingRight = UDim.new(0, right or top or 0),
		PaddingBottom = UDim.new(0, bottom or top or 0),
		PaddingLeft = UDim.new(0, left or right or top or 0),
		Parent = parent,
	})
end

local function Tween(obj, duration, props, style, dir)
	if not obj or not obj.Parent then
		return nil
	end
	local t = TweenService:Create(
		obj,
		TweenInfo.new(duration or 0.16, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out),
		props
	)
	t:Play()
	return t
end

local function ShortKeyName(key)
	if typeof(key) ~= "EnumItem" or key == Enum.KeyCode.Unknown then
		return "None"
	end
	local map = {
		RightControl = "RCtrl",
		LeftControl = "LCtrl",
		RightShift = "RShift",
		LeftShift = "LShift",
		RightAlt = "RAlt",
		LeftAlt = "LAlt",
		MouseButton1 = "MB1",
		MouseButton2 = "MB2",
		MouseButton3 = "MB3",
		Return = "Enter",
		BackSlash = "\\",
	}
	return map[key.Name] or key.Name
end

local function RoundToStep(value, step)
	step = tonumber(step) or 0.01
	if step <= 0 then
		return value
	end
	local places = math.max(0, math.ceil(-math.log10(step)))
	local snapped = math.floor(value / step + 0.5) * step
	return tonumber(string.format("%." .. tostring(math.min(places, 6)) .. "f", snapped)) or snapped
end

local function FormatStepValue(value, step)
	local s = tostring(step or 1)
	local dot = s:find("%.")
	if not dot then
		return tostring(math.floor(value + 0.5))
	end
	local dec = math.min(#s - dot, 4)
	local out = string.format("%." .. tostring(dec) .. "f", value)
	out = out:gsub("(%..-)0+$", "%1"):gsub("%.$", "")
	if out == "-0" then
		out = "0"
	end
	return out
end

local function FormatDuration(seconds)
	seconds = math.max(0, math.floor(seconds))
	local h = math.floor(seconds / 3600)
	local m = math.floor((seconds % 3600) / 60)
	local s = seconds % 60
	if h > 0 then
		return string.format("%dh %02dm %02ds", h, m, s)
	end
	return string.format("%02dm %02ds", m, s)
end

local function CreateAutoSave(state, options)
	local save = {Values = {}, Counts = {}, Controls = {}, Prefs = {}, Sequence = 0, Elapsed = 0, Signature = nil, Enabled = options.AutoSave ~= false and type(readfile) == "function" and type(writefile) == "function"}
	local scope = tostring(options.ConfigKey or (state.Brand .. "-" .. state.Title)):gsub("[^%w_%-]", "_"):sub(1,80)
	local base = "MochiHub-Autosave-" .. tostring(LocalPlayer.UserId) .. "-" .. tostring(game.GameId) .. "-" .. tostring(game.PlaceId) .. "-" .. scope
	local function encode(value)
		if typeof(value) == "EnumItem" then return {Kind="KeyCode",Name=value.Name} end
		return value
	end
	local function decode(value)
		if type(value) == "table" and value.Kind == "KeyCode" then
			local ok,key=pcall(function() return Enum.KeyCode[value.Name] end)
			return ok and key or Enum.KeyCode.Unknown
		end
		return value
	end
	local function readSlot(slot)
		local ok, raw = pcall(readfile,base .. slot .. ".json")
		if not ok or type(raw) ~= "string" then return end
		local parsed, data = pcall(function() return HttpService:JSONDecode(raw) end)
		if parsed and type(data) == "table" and data.Version == 1 and type(data.Sequence) == "number" and type(data.Values) == "table" and type(data.Prefs) == "table" then return data end
	end
	if save.Enabled then
		for _,slot in ipairs({"-a","-b"}) do
			local data = readSlot(slot)
			if data and data.Sequence > save.Sequence then save.Sequence=data.Sequence;save.Values=data.Values;save.Prefs=data.Prefs end
		end
	end
	if Themes[save.Prefs.Theme] then state.ThemeName=save.Prefs.Theme end
	if type(save.Prefs.Columns)=="number" then state.Columns=math.clamp(save.Prefs.Columns,1,3) end
	if table.find({"Top","Bottom","Left","Right"},save.Prefs.Alignment) then state.TabAlignment=save.Prefs.Alignment end
	if type(save.Prefs.MenuKey)=="string" then local ok,key=pcall(function() return Enum.KeyCode[save.Prefs.MenuKey] end);if ok and key then state.ToggleKey=key end end
	if type(save.Prefs.Configs)=="table" then state.Configs=save.Prefs.Configs end
	if type(save.Prefs.ConfigList)=="table" then state.ConfigList=save.Prefs.ConfigList end
	if type(save.Prefs.SelectedConfig)=="string" then state.SelectedConfig=save.Prefs.SelectedConfig end
	function save.Register(key,control,explicit)
		key=tostring(key)
		if not explicit then save.Counts[key]=(save.Counts[key] or 0)+1;if save.Counts[key]>1 then key=key .. "#" .. tostring(save.Counts[key]) end end
		state.Flags[key]=control
		save.Controls[key]=control
		if save.Enabled and save.Values[key] ~= nil then
			local value=decode(save.Values[key])
			task.defer(function() if not state.Destroyed then pcall(control.Set,value,false) end end)
		end
		return control
	end
	local function flush()
		if not save.Enabled then return false end
		for key,control in pairs(save.Controls) do
			local ok,value=pcall(control.Get)
			if ok and value ~= nil then save.Values[key]=encode(value) end
		end
		local prefs={Theme=state.ThemeName,Columns=state.Columns,Alignment=state.TabAlignment,MenuKey=state.ToggleKey.Name,Configs=state.Configs,ConfigList=state.ConfigList,SelectedConfig=state.SelectedConfig}
		if state.Winter then prefs.Snowfall=state.Winter.Snowfall;prefs.Reduced=state.Winter.Reduced end
		local ok,payload=pcall(function() return HttpService:JSONEncode({Values=save.Values,Prefs=prefs}) end)
		if not ok then return false end
		if payload == save.Signature then return true end
		local sequence=save.Sequence+1
		local encoded,body=pcall(function() return HttpService:JSONEncode({Version=1,Sequence=sequence,Values=save.Values,Prefs=prefs}) end)
		if not encoded then return false end
		local slot=sequence%2==0 and "-a" or "-b"
		local written=pcall(writefile,base .. slot .. ".json",body)
		local verify=written and readSlot(slot)
		if verify and verify.Sequence == sequence then save.Sequence=sequence;save.Signature=payload;return true end
		return false
	end
	function save.Flush()
		if save.Busy then return false end
		save.Busy=true
		local ok,result=pcall(flush)
		save.Busy=false
		return ok and result or false
	end
	return save
end

function MochiUI.CreateWindow(options)
	options = type(options) == "table" and options or {}

	local MIN_W = tonumber(options.MinWidth) or 640
	local MIN_H = tonumber(options.MinHeight) or 400
	local MAX_W = tonumber(options.MaxWidth) or 1240
	local MAX_H = tonumber(options.MaxHeight) or 840

	local initW = math.clamp(tonumber(options.Width) or 810, MIN_W, MAX_W)
	local initH = math.clamp(tonumber(options.Height) or 520, MIN_H, MAX_H)

	local state = {
		Brand = tostring(options.Brand or "Mochi"),
		Title = tostring(options.Title or options.SubTitle or "Hub"),
		ThemeName = Themes[options.Theme] and options.Theme or "Moonlit Mochi",
		Columns = math.clamp(tonumber(options.Columns) or 2, 1, 3),
		TabAlignment = options.TabAlignment or "Left",
		ToggleKey = options.ToggleKey or Enum.KeyCode.RightControl,
		Scale = math.clamp(tonumber(options.Scale) or 1, 0.75, 1.25),
		WinWidth = initW,
		WinHeight = initH,
		Locked = false,
		Resizing = false,
		Open = true,
		Destroyed = false,
		StartTime = os.clock(),
		CurrentTab = nil,
		ListeningKey = nil,
		CustomIcons = {},
		ThemeHooks = {},
		Connections = {},
		Tabs = {},
		TabOrder = {},
		AllCards = {},
		ToggleRecords = {},
		Flags = {},
		Configs = {
			["Default"] = "{}",
		},
		ConfigList = { "Default" },
		SelectedConfig = "Default",
	}

	if type(options.Icons) == "table" then
		for k, v in pairs(options.Icons) do
			state.CustomIcons[tostring(k):lower()] = v
		end
	end

	local T = {}
	local function LoadPalette(name)
		local palette = Themes[name] or Themes["Moonlit Mochi"]
		state.ThemeName = Themes[name] and name or "Moonlit Mochi"
		for k, v in pairs(palette) do
			T[k] = v
		end
	end
	state.AutoSave = CreateAutoSave(state, options)
	LoadPalette(state.ThemeName)

	local function OnTheme(fn)
		table.insert(state.ThemeHooks, fn)
		return fn
	end

	local function RefreshTheme()
		for i = #state.ThemeHooks, 1, -1 do
			local ok = pcall(state.ThemeHooks[i])
			if not ok then
				table.remove(state.ThemeHooks, i)
			end
		end
	end

	local function Track(conn)
		table.insert(state.Connections, conn)
		return conn
	end

	local function Stroke(parent, colorKey, transparency, thickness)
		local st = New("UIStroke", {
			Parent = parent,
			Color = T[colorKey or "Border"],
			Transparency = transparency or 0,
			Thickness = thickness or 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		})
		OnTheme(function()
			if st.Parent then
				st.Color = T[colorKey or "Border"]
			end
		end)
		return st
	end

	local function ResolveIconAsset(icon)
		if type(icon) == "number" then
			return "rbxassetid://" .. tostring(icon)
		end
		if type(icon) ~= "string" or icon == "" then
			return Lucide["sparkles"]
		end
		if icon:match("^rbxassetid://") or icon:match("^rbxasset://") or icon:match("^rbxthumb://") then
			return icon
		end
		if icon:match("^%d+$") then
			return "rbxassetid://" .. icon
		end
		local key = icon:lower():gsub("[%s_]+", "-")
		if state.CustomIcons[key] then
			local c = state.CustomIcons[key]
			return type(c) == "number" and ("rbxassetid://" .. tostring(c)) or tostring(c)
		end
		local mapped = IconAliases[key] or key
		return Lucide[mapped] or Lucide["sparkles"]
	end

	local preloadedAssets = {}
	local function Icon(parent, iconName, sizePx, colorKey, props)
		local asset = ResolveIconAsset(iconName)
		local imgProps = {
			Parent = parent,
			Size = UDim2.fromOffset(sizePx or 15, sizePx or 15),
			BackgroundTransparency = 1,
			Image = asset,
			ImageColor3 = T[colorKey or "TextSub"],
			ScaleType = Enum.ScaleType.Fit,
		}
		if props then
			for k, v in pairs(props) do
				imgProps[k] = v
			end
		end
		local img = New("ImageLabel", imgProps)
		if colorKey then
			OnTheme(function()
				if img.Parent then
					img.ImageColor3 = T[colorKey]
				end
			end)
		end
		if not preloadedAssets[asset] then
			preloadedAssets[asset] = true
			task.spawn(function()
				pcall(function()
					ContentProvider:PreloadAsync({ img })
				end)
			end)
		end
		return img
	end

	local guiParent = LocalPlayer:WaitForChild("PlayerGui")
	pcall(function()
		if type(gethui) == "function" then
			local h = gethui()
			if h then
				guiParent = h
			end
		end
	end)

	local old = guiParent:FindFirstChild("MochiHub_Interface")
	if old then
		old:Destroy()
	end

	local Screen = New("ScreenGui", {
		Name = "MochiHub_Interface",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 950,
		Parent = guiParent,
	})

	local ToastStack = New("Frame", {
		Parent = Screen,
		Name = "ToastStack",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -18, 1, -18),
		Size = UDim2.fromOffset(290, 360),
		BackgroundTransparency = 1,
		ZIndex = 200,
	})
	New("UIListLayout", {
		Parent = ToastStack,
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		Padding = UDim.new(0, 8),
	})

	local toastSerial = 0
	local function Notify(title, message, duration, iconName)
		toastSerial = toastSerial + 1
		duration = tonumber(duration) or 3.2

		local holder = New("Frame", {
			Parent = ToastStack,
			LayoutOrder = toastSerial,
			Size = UDim2.fromOffset(278, 54),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			ZIndex = 201,
		})

		local card = New("Frame", {
			Parent = holder,
			Position = UDim2.fromOffset(290, 0),
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = T.ModalBG,
			ZIndex = 202,
		})
		Corner(card, 10)
		Stroke(card, "Border", 0, 1)

		local badge = New("Frame", {
			Parent = card,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 12, 0.5, 0),
			Size = UDim2.fromOffset(32, 32),
			BackgroundColor3 = T.AccentTint,
			ZIndex = 203,
		})
		Corner(badge, 8)
		Stroke(badge, "Accent", 0.55, 1)

		Icon(badge, iconName or "sparkles", 15, "Accent", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			ZIndex = 204,
		})

		New("TextLabel", {
			Parent = card,
			Position = UDim2.fromOffset(54, 10),
			Size = UDim2.new(1, -66, 0, 16),
			BackgroundTransparency = 1,
			Text = tostring(title or "Mochi Hub"),
			FontFace = Fonts.SemiBold,
			TextSize = 13,
			TextColor3 = T.TextMain,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 203,
		})

		New("TextLabel", {
			Parent = card,
			Position = UDim2.fromOffset(54, 27),
			Size = UDim2.new(1, -66, 0, 15),
			BackgroundTransparency = 1,
			Text = tostring(message or ""),
			FontFace = Fonts.Regular,
			TextSize = 11,
			TextColor3 = T.TextSub,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 203,
		})

		local timerBar = New("Frame", {
			Parent = card,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 10, 1, -1),
			Size = UDim2.new(1, -20, 0, 2),
			BackgroundColor3 = T.Accent,
			BackgroundTransparency = 0.2,
			ZIndex = 204,
		})
		Corner(timerBar, 1)

		Tween(card, 0.26, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quint)
		Tween(timerBar, duration, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)

		task.delay(duration, function()
			if card.Parent then
				Tween(card, 0.22, { Position = UDim2.fromOffset(290, 0) }, Enum.EasingStyle.Quint)
				task.delay(0.24, function()
					if holder.Parent then
						holder:Destroy()
					end
				end)
			end
		end)
	end

	local Main = New("Frame", {
		Parent = Screen,
		Name = "MainWindow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(state.WinWidth, state.WinHeight),
		BackgroundColor3 = T.WindowBG,
		Active = true,
		ZIndex = 1,
	})
	Corner(Main, 14)
	Stroke(Main, "Border", 0, 1)

	local MainScale = New("UIScale", {
		Parent = Main,
		Scale = state.Scale,
	})

	OnTheme(function()
		Main.BackgroundColor3 = T.WindowBG
	end)

	local ResizeGrip = New("TextButton", {
		Parent = Main,
		Name = "ResizeGrip",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -3, 1, -3),
		Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 58,
	})

	local gripSpecs = {
		{ cx = 11.0 / 20, cy = 11.0 / 20, len = 14 },
		{ cx = 13.5 / 20, cy = 13.5 / 20, len = 9 },
		{ cx = 16.0 / 20, cy = 16.0 / 20, len = 4 },
	}
	local gripBars = {}
	for _, spec in ipairs(gripSpecs) do
		local bar = New("Frame", {
			Parent = ResizeGrip,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(spec.cx, 0, spec.cy, 0),
			Size = UDim2.fromOffset(spec.len, 2),
			Rotation = -45,
			BackgroundColor3 = T.TextDim,
			BackgroundTransparency = 0.25,
			ZIndex = 59,
		})
		Corner(bar, 1)
		table.insert(gripBars, bar)
	end

	local function StyleGripBars(hovered)
		local col = (hovered or state.Resizing) and T.Accent or T.TextDim
		local tr = (hovered or state.Resizing) and 0 or 0.25
		for _, bar in ipairs(gripBars) do
			Tween(bar, 0.12, { BackgroundColor3 = col, BackgroundTransparency = tr })
		end
	end

	OnTheme(function()
		StyleGripBars(false)
	end)

	local gripHovering = false
	ResizeGrip.MouseEnter:Connect(function()
		gripHovering = true
		StyleGripBars(true)
	end)
	ResizeGrip.MouseLeave:Connect(function()
		gripHovering = false
		if not state.Resizing then
			StyleGripBars(false)
		end
	end)

	local SyncModalHeight

	do
		local resizeOrigin, startW, startH, startPos
		ResizeGrip.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				state.Resizing = true
				StyleGripBars(true)
				resizeOrigin = input.Position
				startW = state.WinWidth
				startH = state.WinHeight
				startPos = Main.Position
				local endConn
				endConn = input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						state.Resizing = false
						StyleGripBars(gripHovering)
						endConn:Disconnect()
					end
				end)
			end
		end)

		Track(UserInputService.InputChanged:Connect(function(input)
			if state.Resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local scale = math.max(MainScale.Scale, 0.01)
				local vp = Screen.AbsoluteSize
				if vp.X <= 0 or vp.Y <= 0 then
					local cam = workspace.CurrentCamera
					vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
				end

				local effMaxW = math.max(MIN_W, math.min(MAX_W, math.floor((vp.X - 24) / scale)))
				local effMaxH = math.max(MIN_H, math.min(MAX_H, math.floor((vp.Y - 24) / scale)))

				local dx = (input.Position.X - resizeOrigin.X) / scale
				local dy = (input.Position.Y - resizeOrigin.Y) / scale

				local nextW = math.clamp(math.floor(startW + dx + 0.5), MIN_W, effMaxW)
				local nextH = math.clamp(math.floor(startH + dy + 0.5), MIN_H, effMaxH)

				local appliedDX = (nextW - startW) * scale
				local appliedDY = (nextH - startH) * scale

				state.WinWidth = nextW
				state.WinHeight = nextH
				Main.Size = UDim2.fromOffset(nextW, nextH)
				Main.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + appliedDX * 0.5,
					startPos.Y.Scale,
					startPos.Y.Offset + appliedDY * 0.5
				)
				if SyncModalHeight then
					SyncModalHeight()
				end
			end
		end))
	end

	local RestorePill = New("TextButton", {
		Parent = Screen,
		Name = "RestorePill",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 16),
		Size = UDim2.fromOffset(136, 34),
		BackgroundColor3 = T.WindowBG,
		Text = "",
		Visible = false,
		ZIndex = 120,
	})
	Corner(RestorePill, 17)
	Stroke(RestorePill, "Accent", 0.35, 1)

	Icon(RestorePill, "sparkles", 14, "Accent", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 14, 0.5, 0),
		ZIndex = 121,
	})
	local RestoreLabel = New("TextLabel", {
		Parent = RestorePill,
		Position = UDim2.fromOffset(34, 0),
		Size = UDim2.new(1, -44, 1, 0),
		BackgroundTransparency = 1,
		Text = state.Brand .. " Hub",
		FontFace = Fonts.SemiBold,
		TextSize = 12,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 121,
	})
	OnTheme(function()
		RestorePill.BackgroundColor3 = T.WindowBG
		RestoreLabel.TextColor3 = T.TextMain
	end)

	local Topbar = New("Frame", {
		Parent = Main,
		Name = "Topbar",
		Size = UDim2.new(1, 0, 0, 48),
		BackgroundTransparency = 1,
		ZIndex = 10,
	})

	local TopBorderLine = New("Frame", {
		Parent = Topbar,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 1, 1, 0),
		Size = UDim2.new(1, -2, 0, 1),
		BackgroundColor3 = T.Divider,
		ZIndex = 11,
	})
	OnTheme(function()
		TopBorderLine.BackgroundColor3 = T.Divider
	end)

	local BrandRow = New("Frame", {
		Parent = Topbar,
		Position = UDim2.fromOffset(18, 0),
		Size = UDim2.new(0.62, 0, 1, 0),
		BackgroundTransparency = 1,
		ZIndex = 11,
	})
	New("UIListLayout", {
		Parent = BrandRow,
		FillDirection = Enum.FillDirection.Horizontal,
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 12),
	})

	local BrandLogo = New("ImageLabel", {
		Parent = BrandRow,
		LayoutOrder = 0,
		Size = UDim2.fromOffset(26, 26),
		BackgroundTransparency = 1,
		Image = "",
		ScaleType = Enum.ScaleType.Fit,
		Visible = false,
		ZIndex = 12,
	})

	task.spawn(function()
		local src = options.Logo
		if src == nil and options.LogoUrl ~= false then
			local url = options.LogoUrl or "https://raw.githubusercontent.com/mochiloader/ui-d/main/assets/mochi-mark-v2.png"
			pcall(function()
				if type(writefile) == "function" and type(getcustomasset) == "function" and type(isfile) == "function" then
					if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder("MochiHub") then
						makefolder("MochiHub")
					end
					local path = "MochiHub/logo.png"
					if not isfile(path) then
						writefile(path, game:HttpGet(url))
					end
					src = getcustomasset(path)
				end
			end)
		end
		if src and BrandLogo.Parent then
			BrandLogo.Image = ResolveIconAsset(src)
			BrandLogo.Visible = true
		end
	end)

	local BrandWordmark = New("TextLabel", {
		Parent = BrandRow,
		LayoutOrder = 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 24),
		BackgroundTransparency = 1,
		Text = state.Brand,
		FontFace = Fonts.BrandItalic,
		TextSize = 18,
		TextColor3 = Color3.new(1, 1, 1),
		ZIndex = 12,
	})
	local BrandGradient = New("UIGradient", {
		Parent = BrandWordmark,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, T.TextMain),
			ColorSequenceKeypoint.new(0.5, T.Accent),
			ColorSequenceKeypoint.new(1, T.Accent2),
		}),
	})

	local BrandPipe = New("Frame", {
		Parent = BrandRow,
		LayoutOrder = 2,
		Size = UDim2.fromOffset(1, 15),
		BackgroundColor3 = T.Border,
		ZIndex = 12,
	})

	local HubTitleLabel = New("TextLabel", {
		Parent = BrandRow,
		LayoutOrder = 3,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 24),
		BackgroundTransparency = 1,
		Text = state.Title,
		FontFace = Fonts.SemiBold,
		TextSize = 14,
		TextColor3 = T.TextMain,
		ZIndex = 12,
	})

	OnTheme(function()
		BrandGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, T.TextMain),
			ColorSequenceKeypoint.new(0.5, T.Accent),
			ColorSequenceKeypoint.new(1, T.Accent2),
		})
		BrandPipe.BackgroundColor3 = T.Border
		HubTitleLabel.TextColor3 = T.TextMain
	end)

	local TopUtilities = New("Frame", {
		Parent = Topbar,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(186, 30),
		BackgroundTransparency = 1,
		ZIndex = 11,
	})
	New("UIListLayout", {
		Parent = TopUtilities,
		FillDirection = Enum.FillDirection.Horizontal,
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 6),
	})

	local topBtnOrder = 0
	local function AddTopIconBtn(iconName, onClick)
		topBtnOrder = topBtnOrder + 1
		local btn = New("TextButton", {
			Parent = TopUtilities,
			LayoutOrder = topBtnOrder,
			Size = UDim2.fromOffset(28, 28),
			BackgroundColor3 = T.RowBG,
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 12,
		})
		Corner(btn, 7)

		local ic = Icon(btn, iconName, 15, nil, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			ImageColor3 = T.TextSub,
			ZIndex = 13,
		})

		local api = { Button = btn, Icon = ic, Active = false }
		local function restColor()
			return api.Active and T.Accent or T.TextSub
		end

		btn.MouseEnter:Connect(function()
			Tween(btn, 0.12, { BackgroundTransparency = 0.25 })
			Tween(ic, 0.12, { ImageColor3 = api.Active and T.Accent or T.TextMain })
		end)
		btn.MouseLeave:Connect(function()
			Tween(btn, 0.12, { BackgroundTransparency = 1 })
			Tween(ic, 0.12, { ImageColor3 = restColor() })
		end)
		btn.MouseButton1Click:Connect(function()
			if onClick then
				onClick(api)
			end
		end)

		OnTheme(function()
			btn.BackgroundColor3 = T.RowBG
			ic.ImageColor3 = restColor()
		end)

		return api
	end

	local Body = New("Frame", {
		Parent = Main,
		Name = "Body",
		Position = UDim2.fromOffset(0, 48),
		Size = UDim2.new(1, 0, 1, -48),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 2,
	})

	local NavRail = New("Frame", {
		Parent = Body,
		Name = "NavRail",
		BackgroundTransparency = 1,
		ZIndex = 5,
	})
	local NavDivider = New("Frame", {
		Parent = NavRail,
		Name = "NavDivider",
		BackgroundColor3 = T.Divider,
		ZIndex = 6,
	})
	OnTheme(function()
		NavDivider.BackgroundColor3 = T.Divider
	end)

	local NavScroll = New("ScrollingFrame", {
		Parent = NavRail,
		Name = "NavScroll",
		Position = UDim2.fromOffset(10, 10),
		Size = UDim2.new(1, -20, 1, -20),
		BackgroundTransparency = 1,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 6,
	})
	Pad(NavScroll, 2, 2, 2, 2)
	local NavList = New("UIListLayout", {
		Parent = NavScroll,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 8),
	})

	local NavFooter = New("Frame", {
		Parent = NavRail,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 10, 1, -12),
		Size = UDim2.new(1, -20, 0, 46),
		BackgroundColor3 = T.CardBG,
		ZIndex = 7,
	})
	NavFooter.ClipsDescendants = true
	Corner(NavFooter, 10)
	Stroke(NavFooter, "Border", 0.1, 1)
	local FooterAvatar = New("ImageLabel", {
		Parent = NavFooter,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 8, 0.5, 0),
		Size = UDim2.fromOffset(30, 30),
		BackgroundColor3 = T.RowBG,
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(math.max(LocalPlayer.UserId, 1)) .. "&w=100&h=100",
		ZIndex = 8,
	})
	Corner(FooterAvatar, 15)
	local FooterName = New("TextLabel", {
		Parent = NavFooter,
		Position = UDim2.fromOffset(46, 7),
		Size = UDim2.new(1, -52, 0, 16),
		BackgroundTransparency = 1,
		Text = LocalPlayer.DisplayName,
		FontFace = Fonts.SemiBold,
		TextSize = 12,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 8,
	})
	local FooterSub = New("TextLabel", {
		Parent = NavFooter,
		Position = UDim2.fromOffset(46, 23),
		Size = UDim2.new(1, -52, 0, 14),
		BackgroundTransparency = 1,
		Text = "v3.4.0 · Winter",
		TextTruncate = Enum.TextTruncate.AtEnd,
		FontFace = Fonts.Regular,
		TextSize = 10,
		TextColor3 = T.TextSub,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 8,
	})
	OnTheme(function()
		NavFooter.BackgroundColor3 = T.CardBG
		FooterAvatar.BackgroundColor3 = T.RowBG
		FooterName.TextColor3 = T.TextMain
		FooterSub.TextColor3 = T.TextSub
	end)

	local ContentArea = New("Frame", {
		Parent = Body,
		Name = "ContentArea",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 3,
	})

	local PageHeader = New("Frame", {
		Parent = ContentArea,
		Name = "PageHeader",
		Size = UDim2.new(1, 0, 0, 46),
		BackgroundTransparency = 1,
		ZIndex = 4,
	})
	local PageIconBox = New("Frame", {
		Parent = PageHeader,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 18, 0.5, 1),
		Size = UDim2.fromOffset(26, 26),
		BackgroundColor3 = T.RowBG,
		ZIndex = 5,
	})
	Corner(PageIconBox, 7)
	Stroke(PageIconBox, "RowBorder", 0, 1)

	local PageIconImg = Icon(PageIconBox, "house", 14, "TextSub", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		ZIndex = 6,
	})

	local PageTitleLabel = New("TextLabel", {
		Parent = PageHeader,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 54, 0.5, 1),
		Size = UDim2.new(1, -72, 0, 24),
		BackgroundTransparency = 1,
		Text = "Home",
		FontFace = Fonts.SemiBold,
		TextSize = 15,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 5,
	})

	OnTheme(function()
		PageIconBox.BackgroundColor3 = T.RowBG
		PageTitleLabel.TextColor3 = T.TextMain
	end)

	local PageContainer = New("Frame", {
		Parent = ContentArea,
		Name = "PageContainer",
		Position = UDim2.fromOffset(0, 46),
		Size = UDim2.new(1, 0, 1, -46),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 4,
	})

	local OverlayLayer = New("Frame", {
		Parent = Main,
		Name = "OverlayLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 60,
	})

	local OpenDropdown = nil
	local DropdownCatcher = New("TextButton", {
		Parent = OverlayLayer,
		Name = "DropdownCatcher",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		Visible = false,
		ZIndex = 62,
	})

	local function CloseDropdown()
		if OpenDropdown then
			if OpenDropdown.Menu and OpenDropdown.Menu.Parent then
				OpenDropdown.Menu:Destroy()
			end
			if OpenDropdown.OnClose then
				OpenDropdown.OnClose()
			end
			OpenDropdown = nil
		end
		DropdownCatcher.Visible = false
	end

	DropdownCatcher.MouseButton1Down:Connect(CloseDropdown)

	local function LayoutPageColumns(page)
		if not page or page.IsCustomHome or not page.ColumnsRow then
			return
		end
		local cols = state.Mobile and 1 or state.Columns
		local gap = 14
		local availW = page.Scroll.AbsoluteSize.X / math.max(MainScale.Scale, .01)
		if availW <= 20 then
			availW = state.WinWidth - 190
		end
		local safeW = math.max(120, availW - 32)
		local colW = math.floor((safeW - gap * (cols - 1)) / cols)

		for i = 1, 3 do
			local cf = page.ColumnFrames[i]
			if i <= cols then
				cf.Visible = true
				cf.Size = UDim2.fromOffset(colW, 0)
			else
				cf.Visible = false
			end
		end

		local visibleCount = 0
		for _, cardEntry in ipairs(page.Cards) do
			if cardEntry.Visible ~= false and cardEntry.Frame then
				visibleCount = visibleCount + 1
				local targetCol = ((visibleCount - 1) % cols) + 1
				cardEntry.Frame.Parent = page.ColumnFrames[targetCol]
				cardEntry.Frame.LayoutOrder = visibleCount
				cardEntry.Frame.Visible = true
			elseif cardEntry.Frame then
				cardEntry.Frame.Visible = false
			end
		end
	end

	local function ApplyTabAlignment()
		local align = state.Mobile and "Top" or state.TabAlignment
		local horiz = (align == "Top" or align == "Bottom")
		local railW = 154
		local barH = 52

		if align == "Left" then
			NavRail.Position = UDim2.fromOffset(0, 0)
			NavRail.Size = UDim2.new(0, railW, 1, 0)
			NavDivider.AnchorPoint = Vector2.new(1, 0)
			NavDivider.Position = UDim2.new(1, 0, 0, 0)
			NavDivider.Size = UDim2.new(0, 1, 1, -1)
			NavScroll.Position = UDim2.fromOffset(10, 10)
			NavScroll.Size = UDim2.new(1, -20, 1, -80)
			ContentArea.Position = UDim2.fromOffset(railW, 0)
			ContentArea.Size = UDim2.new(1, -railW, 1, 0)
		elseif align == "Right" then
			NavRail.Position = UDim2.new(1, -railW, 0, 0)
			NavRail.Size = UDim2.new(0, railW, 1, 0)
			NavDivider.AnchorPoint = Vector2.new(0, 0)
			NavDivider.Position = UDim2.fromOffset(0, 0)
			NavDivider.Size = UDim2.new(0, 1, 1, -1)
			NavScroll.Position = UDim2.fromOffset(10, 10)
			NavScroll.Size = UDim2.new(1, -20, 1, -80)
			ContentArea.Position = UDim2.fromOffset(0, 0)
			ContentArea.Size = UDim2.new(1, -railW, 1, 0)
		elseif align == "Top" then
			NavRail.Position = UDim2.fromOffset(0, 0)
			NavRail.Size = UDim2.new(1, 0, 0, barH)
			NavDivider.AnchorPoint = Vector2.new(0, 1)
			NavDivider.Position = UDim2.new(0, 1, 1, 0)
			NavDivider.Size = UDim2.new(1, -2, 0, 1)
			NavScroll.Position = UDim2.fromOffset(14, 6)
			NavScroll.Size = UDim2.new(1, -28, 1, -12)
			ContentArea.Position = UDim2.fromOffset(0, barH)
			ContentArea.Size = UDim2.new(1, 0, 1, -barH)
		elseif align == "Bottom" then
			NavRail.Position = UDim2.new(0, 0, 1, -barH)
			NavRail.Size = UDim2.new(1, 0, 0, barH)
			NavDivider.AnchorPoint = Vector2.new(0, 0)
			NavDivider.Position = UDim2.fromOffset(1, 0)
			NavDivider.Size = UDim2.new(1, -2, 0, 1)
			NavScroll.Position = UDim2.fromOffset(14, 6)
			NavScroll.Size = UDim2.new(1, -28, 1, -12)
			ContentArea.Position = UDim2.fromOffset(0, 0)
			ContentArea.Size = UDim2.new(1, 0, 1, -barH)
		end

		NavFooter.Visible = not horiz
		NavScroll.ScrollingDirection = horiz and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
		NavScroll.AutomaticCanvasSize = horiz and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
		NavList.FillDirection = horiz and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
		NavList.HorizontalAlignment = Enum.HorizontalAlignment.Left
		NavList.VerticalAlignment = horiz and Enum.VerticalAlignment.Center or Enum.VerticalAlignment.Top
		NavList.Padding = UDim.new(0, 8)

		for _, tName in ipairs(state.TabOrder) do
			local tab = state.Tabs[tName]
			if tab and tab.NavBtn then
				if horiz then
					tab.NavBtn.Size = UDim2.fromOffset(state.Mobile and 46 or 40, state.Mobile and 42 or 34)
					tab.NavLabel.Visible = false
					tab.NavIcon.AnchorPoint = Vector2.new(0.5, 0.5)
					tab.NavIcon.Position = UDim2.fromScale(0.5, 0.5)
				else
					tab.NavBtn.Size = UDim2.new(1, 0, 0, 38)
					tab.NavLabel.Visible = true
					tab.NavIcon.AnchorPoint = Vector2.new(0, 0.5)
					tab.NavIcon.Position = UDim2.new(0, 13, 0.5, 0)
				end
			end
		end

		task.defer(function()
			if state.CurrentTab and state.Tabs[state.CurrentTab] then
				LayoutPageColumns(state.Tabs[state.CurrentTab].Page)
			end
		end)
	end

	local function SelectTab(name)
		CloseDropdown()
		local target = state.Tabs[name]
		if not target then
			return
		end
		state.CurrentTab = name
		PageTitleLabel.Text = target.Name
		PageIconImg.Image = ResolveIconAsset(target.IconName)

		for _, tName in ipairs(state.TabOrder) do
			local t = state.Tabs[tName]
			local active = (tName == name)
			t.Page.Root.Visible = active
			Tween(t.NavBtn, 0.14, {
				BackgroundColor3 = active and T.AccentTint or T.CardBG,
			})
			Tween(t.NavStroke, 0.14, {
				Color = active and T.Accent or T.Border,
				Transparency = active and 0.15 or 0.1,
			})
			Tween(t.NavLabel, 0.14, {
				TextColor3 = active and T.TextMain or T.TextSub,
			})
			Tween(t.NavIcon, 0.14, {
				ImageColor3 = active and T.TextMain or T.TextSub,
			})
		end

		LayoutPageColumns(target.Page)
	end

	local function SerializeFlags()
		local out = {}
		for key, ctrl in pairs(state.Flags) do
			if type(ctrl.Get) == "function" then
				local ok, v = pcall(ctrl.Get)
				if ok then
					if typeof(v) == "Color3" then
						out[key] = { __type = "Color3", r = v.R, g = v.G, b = v.B }
					elseif typeof(v) == "EnumItem" then
						out[key] = { __type = "KeyCode", name = v.Name }
					else
						out[key] = v
					end
				end
			end
		end
		local ok, encoded = pcall(function()
			return HttpService:JSONEncode(out)
		end)
		return ok and encoded or "{}"
	end

	local function ApplySerializedFlags(jsonText)
		local ok, parsed = pcall(function()
			return HttpService:JSONDecode(tostring(jsonText or ""))
		end)
		if not ok or type(parsed) ~= "table" then
			return false, "Invalid config JSON"
		end
		local applied = 0
		for key, raw in pairs(parsed) do
			local ctrl = state.Flags[key]
			if ctrl and type(ctrl.Set) == "function" then
				local val = raw
				if type(raw) == "table" and raw.__type == "Color3" then
					val = Color3.new(raw.r or 1, raw.g or 1, raw.b or 1)
				elseif type(raw) == "table" and raw.__type == "KeyCode" then
					val = Enum.KeyCode[raw.name] or Enum.KeyCode.Unknown
				end
				if pcall(ctrl.Set, val) then
					applied = applied + 1
				end
			end
		end
		return true, applied
	end

	local SettingsHolder = New("Frame", {
		Parent = OverlayLayer,
		Name = "SettingsHolder",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 70,
	})

	local SettingsBackdrop = New("TextButton", {
		Parent = SettingsHolder,
		Name = "SettingsBackdrop",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = T.Backdrop,
		BackgroundTransparency = 0.34,
		Text = "",
		ZIndex = 70,
	})
	Corner(SettingsBackdrop, 14)

	local SettingsCard = New("Frame", {
		Parent = SettingsHolder,
		Name = "SettingsCard",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(338, 462),
		BackgroundColor3 = T.ModalBG,
		Active = true,
		ZIndex = 72,
	})
	Corner(SettingsCard, 12)
	Stroke(SettingsCard, "Border", 0, 1)
	Pad(SettingsCard, 15, 15, 15, 15)

	SyncModalHeight = function()
		local maxModalH = math.max(260, state.WinHeight - 28)
		SettingsCard.Size = UDim2.fromOffset(math.min(338,state.WinWidth-24), math.min(464, maxModalH))
	end
	SyncModalHeight()

	OnTheme(function()
		SettingsBackdrop.BackgroundColor3 = T.Backdrop
		SettingsCard.BackgroundColor3 = T.ModalBG
	end)

	local SettingsHdr = New("Frame", {
		Parent = SettingsCard,
		Size = UDim2.new(1, 0, 0, 22),
		BackgroundTransparency = 1,
		ZIndex = 73,
	})
	local SettingsTitle = New("TextLabel", {
		Parent = SettingsHdr,
		Size = UDim2.new(1, -28, 1, 0),
		BackgroundTransparency = 1,
		Text = "Settings",
		FontFace = Fonts.SemiBold,
		TextSize = 15,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 74,
	})
	local SettingsCloseBtn = New("TextButton", {
		Parent = SettingsHdr,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(22, 22),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 74,
	})
	local SettingsCloseIcon = Icon(SettingsCloseBtn, "x", 14, "TextSub", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		ZIndex = 75,
	})
	SettingsCloseBtn.MouseEnter:Connect(function()
		Tween(SettingsCloseIcon, 0.12, { ImageColor3 = T.TextMain })
	end)
	SettingsCloseBtn.MouseLeave:Connect(function()
		Tween(SettingsCloseIcon, 0.12, { ImageColor3 = T.TextSub })
	end)

	local function SetSettingsOpen(openBool)
		CloseDropdown()
		if openBool then
			SyncModalHeight()
		end
		SettingsHolder.Visible = (openBool == true)
	end

	SettingsCloseBtn.MouseButton1Click:Connect(function()
		SetSettingsOpen(false)
	end)
	SettingsBackdrop.MouseButton1Click:Connect(function()
		SetSettingsOpen(false)
	end)

	local SettingsBody = New("ScrollingFrame", {
		Parent = SettingsCard,
		Position = UDim2.fromOffset(0, 30),
		Size = UDim2.new(1, 0, 1, -30),
		BackgroundTransparency = 1,
		ScrollBarThickness = 3,
		VerticalScrollBarInset = Enum.ScrollBarInset.Always,
		ScrollBarImageColor3 = T.Border,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 73,
	})
	Pad(SettingsBody, 2, 30, 14, 2)
	New("UIListLayout", {
		Parent = SettingsBody,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 7),
	})

	local function ModalCaption(text, order)
		local lbl = New("TextLabel", {
			Parent = SettingsBody,
			LayoutOrder = order,
			Size = UDim2.new(1, 0, 0, 15),
			BackgroundTransparency = 1,
			Text = text,
			FontFace = Fonts.Medium,
			TextSize = 11,
			TextColor3 = T.TextSub,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 74,
		})
		OnTheme(function()
			lbl.TextColor3 = T.TextSub
		end)
		return lbl
	end

	local function ModalSegments(choices, initialValue, order, onPick)
		local row = New("Frame", {
			Parent = SettingsBody,
			LayoutOrder = order,
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundTransparency = 1,
			ZIndex = 74,
		})
		New("UIListLayout", {
			Parent = row,
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 6),
		})

		local entries = {}
		local selected = initialValue

		local function restyle()
			for _, e in ipairs(entries) do
				local on = (e.Value == selected)
				e.Btn.BackgroundColor3 = on and T.AccentStrong or T.RowBG
				e.Btn.TextColor3 = on and T.OnAccent or T.TextSub
				e.Btn.FontFace = on and Fonts.SemiBold or Fonts.Medium
				e.Stroke.Color = on and T.Accent or T.RowBorder
			end
		end

		local n = #choices
		for idx, choice in ipairs(choices) do
			local btn = New("TextButton", {
				Parent = row,
				LayoutOrder = idx,
				Size = UDim2.new(1 / n, -math.floor(6 * (n - 1) / n), 1, 0),
				BackgroundColor3 = T.RowBG,
				Text = tostring(choice),
				FontFace = Fonts.Medium,
				TextSize = 12,
				TextColor3 = T.TextSub,
				ZIndex = 75,
			})
			Corner(btn, 7)
			local st = Stroke(btn, "RowBorder", 0, 1)
			table.insert(entries, { Btn = btn, Stroke = st, Value = choice })
			btn.MouseButton1Click:Connect(function()
				selected = choice
				restyle()
				if onPick then
					onPick(choice)
				end
			end)
		end

		OnTheme(restyle)
		restyle()
		return {
			Set = function(v)
				selected = v
				restyle()
			end,
		}
	end

	ModalCaption("Columns", 1)
	ModalSegments({ 1, 2, 3 }, state.Columns, 2, function(c)
		state.Columns = c
		if state.CurrentTab and state.Tabs[state.CurrentTab] then
			LayoutPageColumns(state.Tabs[state.CurrentTab].Page)
		end
	end)

	ModalCaption("Tab Alignment", 3)
	ModalSegments({ "Top", "Bottom", "Left", "Right" }, state.TabAlignment, 4, function(a)
		state.TabAlignment = a
		ApplyTabAlignment()
	end)

	local MenuKeyFrame = New("Frame", {
		Parent = SettingsBody,
		LayoutOrder = 5,
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundColor3 = T.RowBG,
		ZIndex = 74,
	})
	Corner(MenuKeyFrame, 7)
	Stroke(MenuKeyFrame, "RowBorder", 0, 1)

	local MenuKeyTitle = New("TextLabel", {
		Parent = MenuKeyFrame,
		Position = UDim2.fromOffset(11, 0),
		Size = UDim2.new(1, -86, 1, 0),
		BackgroundTransparency = 1,
		Text = "Menu Keybind",
		FontFace = Fonts.Medium,
		TextSize = 12,
		TextColor3 = T.TextSub,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 75,
	})
	local MenuKeyPill = New("TextButton", {
		Parent = MenuKeyFrame,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -6, 0.5, 0),
		Size = UDim2.fromOffset(64, 22),
		BackgroundColor3 = T.PillBG,
		Text = ShortKeyName(state.ToggleKey),
		FontFace = Fonts.Medium,
		TextSize = 11,
		TextColor3 = T.TextSub,
		ZIndex = 75,
	})
	Corner(MenuKeyPill, 5)
	Stroke(MenuKeyPill, "Border", 0, 1)

	local HomeKeybindRef
	MenuKeyPill.MouseButton1Click:Connect(function()
		MenuKeyPill.Text = "..."
		state.ListeningKey = function(key)
			if key ~= Enum.KeyCode.Unknown then
				state.ToggleKey = key
			end
			local txt = ShortKeyName(state.ToggleKey)
			MenuKeyPill.Text = txt
			if HomeKeybindRef then
				HomeKeybindRef.Text = txt
			end
		end
	end)

	ModalCaption("Theme", 6)
	local HomeThemeBadgeRef
	local ThemeSeg = ModalSegments({ "Moonlit Mochi", "Soft Kitty", "Winter Mode" }, state.ThemeName, 7, function(nextTheme)
		LoadPalette(nextTheme)
		RefreshTheme()
		if HomeThemeBadgeRef then
			HomeThemeBadgeRef.Text = nextTheme
		end
		if state.CurrentTab then
			SelectTab(state.CurrentTab)
		end
	end)

	ModalCaption("Configuration", 8)

	local SaveRow = New("Frame", {
		Parent = SettingsBody,
		LayoutOrder = 9,
		Size = UDim2.new(1, 0, 0, 31),
		BackgroundTransparency = 1,
		ZIndex = 74,
	})
	local CfgNameInput = New("TextBox", {
		Parent = SaveRow,
		Size = UDim2.new(1, -68, 1, 0),
		BackgroundColor3 = T.RowBG,
		PlaceholderText = "Config name",
		PlaceholderColor3 = T.TextDim,
		Text = "",
		FontFace = Fonts.Regular,
		TextSize = 12,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 75,
	})
	Corner(CfgNameInput, 7)
	Stroke(CfgNameInput, "RowBorder", 0, 1)
	Pad(CfgNameInput, 0, 10, 0, 10)

	local CfgSaveBtn = New("TextButton", {
		Parent = SaveRow,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.fromOffset(62, 31),
		BackgroundColor3 = T.AccentTint,
		Text = "Save",
		FontFace = Fonts.SemiBold,
		TextSize = 12,
		TextColor3 = T.TextMain,
		ZIndex = 75,
	})
	Corner(CfgSaveBtn, 7)
	Stroke(CfgSaveBtn, "Accent", 0.35, 1)

	local ImportRow = New("Frame", {
		Parent = SettingsBody,
		LayoutOrder = 10,
		Size = UDim2.new(1, 0, 0, 31),
		BackgroundTransparency = 1,
		ZIndex = 74,
	})
	local CfgJsonInput = New("TextBox", {
		Parent = ImportRow,
		Size = UDim2.new(1, -68, 1, 0),
		BackgroundColor3 = T.RowBG,
		PlaceholderText = "Paste Config JSON",
		PlaceholderColor3 = T.TextDim,
		Text = "",
		FontFace = Fonts.Regular,
		TextSize = 12,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 75,
	})
	Corner(CfgJsonInput, 7)
	Stroke(CfgJsonInput, "RowBorder", 0, 1)
	Pad(CfgJsonInput, 0, 10, 0, 10)

	local CfgImportBtn = New("TextButton", {
		Parent = ImportRow,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.fromOffset(62, 31),
		BackgroundColor3 = T.AccentTint,
		Text = "Import",
		FontFace = Fonts.SemiBold,
		TextSize = 12,
		TextColor3 = T.TextMain,
		ZIndex = 75,
	})
	Corner(CfgImportBtn, 7)
	Stroke(CfgImportBtn, "Accent", 0.35, 1)

	local CopyCfgBtn = New("TextButton", {
		Parent = SettingsBody,
		LayoutOrder = 11,
		Size = UDim2.new(1, 0, 0, 31),
		BackgroundColor3 = T.AccentTint,
		Text = "Copy Config JSON",
		FontFace = Fonts.SemiBold,
		TextSize = 12,
		TextColor3 = T.TextMain,
		ZIndex = 74,
	})
	Corner(CopyCfgBtn, 7)
	Stroke(CopyCfgBtn, "Accent", 0.35, 1)

	local CfgSelectBtn = New("TextButton", {
		Parent = SettingsBody,
		LayoutOrder = 12,
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundColor3 = T.RowBG,
		Text = "",
		ZIndex = 74,
	})
	Corner(CfgSelectBtn, 7)
	Stroke(CfgSelectBtn, "RowBorder", 0, 1)

	local CfgSelectLabel = New("TextLabel", {
		Parent = CfgSelectBtn,
		Position = UDim2.fromOffset(11, 0),
		Size = UDim2.new(1, -34, 1, 0),
		BackgroundTransparency = 1,
		Text = state.SelectedConfig,
		FontFace = Fonts.Medium,
		TextSize = 12,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 75,
	})
	local CfgSelectChev = Icon(CfgSelectBtn, "chevron-down", 14, "TextSub", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		ZIndex = 75,
	})

	local DeployCfgBtn = New("TextButton", {
		Parent = SettingsBody,
		LayoutOrder = 13,
		Size = UDim2.new(1, 0, 0, 33),
		BackgroundColor3 = T.AccentStrong,
		Text = "Deploy",
		FontFace = Fonts.SemiBold,
		TextSize = 13,
		TextColor3 = T.OnAccent,
		ZIndex = 74,
	})
	Corner(DeployCfgBtn, 7)

	OnTheme(function()
		SettingsTitle.TextColor3 = T.TextMain
		SettingsBody.ScrollBarImageColor3 = T.Border
		MenuKeyFrame.BackgroundColor3 = T.RowBG
		MenuKeyTitle.TextColor3 = T.TextSub
		MenuKeyPill.BackgroundColor3 = T.PillBG
		MenuKeyPill.TextColor3 = T.TextSub
		CfgNameInput.BackgroundColor3 = T.RowBG
		CfgNameInput.TextColor3 = T.TextMain
		CfgNameInput.PlaceholderColor3 = T.TextDim
		CfgJsonInput.BackgroundColor3 = T.RowBG
		CfgJsonInput.TextColor3 = T.TextMain
		CfgJsonInput.PlaceholderColor3 = T.TextDim
		CfgSaveBtn.BackgroundColor3 = T.AccentTint
		CfgSaveBtn.TextColor3 = T.TextMain
		CfgImportBtn.BackgroundColor3 = T.AccentTint
		CfgImportBtn.TextColor3 = T.TextMain
		CopyCfgBtn.BackgroundColor3 = T.AccentTint
		CopyCfgBtn.TextColor3 = T.TextMain
		CfgSelectBtn.BackgroundColor3 = T.RowBG
		CfgSelectLabel.TextColor3 = T.TextMain
		DeployCfgBtn.BackgroundColor3 = T.AccentStrong
		DeployCfgBtn.TextColor3 = T.OnAccent
	end)

	local function RegisterConfigEntry(cfgName, jsonStr)
		if not state.Configs[cfgName] then
			table.insert(state.ConfigList, cfgName)
		end
		state.Configs[cfgName] = jsonStr
		state.SelectedConfig = cfgName
		CfgSelectLabel.Text = cfgName
	end

	CfgSaveBtn.MouseButton1Click:Connect(function()
		local nameText = CfgNameInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
		if nameText == "" then
			nameText = "Config " .. tostring(#state.ConfigList)
		end
		RegisterConfigEntry(nameText, SerializeFlags())
		CfgNameInput.Text = ""
		Notify("Config Saved", "Saved \"" .. nameText .. "\"", 2.8, "check")
	end)

	CfgImportBtn.MouseButton1Click:Connect(function()
		local raw = CfgJsonInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
		local ok, res = ApplySerializedFlags(raw)
		if ok then
			local importName = CfgNameInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
			if importName == "" then
				importName = "Imported Config"
			end
			RegisterConfigEntry(importName, raw)
			CfgJsonInput.Text = ""
			Notify("Config Imported", "Loaded as \"" .. importName .. "\"", 3.0, "download")
		else
			Notify("Import Error", tostring(res), 3.0, "circle-alert")
		end
	end)

	CopyCfgBtn.MouseButton1Click:Connect(function()
		local encoded = SerializeFlags()
		local copied = false
		pcall(function()
			if type(setclipboard) == "function" then
				setclipboard(encoded)
				copied = true
			end
		end)
		CfgJsonInput.Text = encoded
		Notify(
			"Config Exported",
			copied and "Copied JSON to clipboard" or "Placed JSON in the import field",
			2.6,
			"copy"
		)
	end)

	DeployCfgBtn.MouseButton1Click:Connect(function()
		local raw = state.Configs[state.SelectedConfig]
		if raw then
			local ok = ApplySerializedFlags(raw)
			if ok then
				Notify("Config Deployed", "Applied \"" .. state.SelectedConfig .. "\"", 2.8, "sparkles")
			end
		end
	end)

	local function ShowDropdownMenu(anchorFrame, optionsList, currentValue, onChoose, zBase)
		if OpenDropdown and OpenDropdown.Anchor == anchorFrame then
			CloseDropdown()
			return
		end
		CloseDropdown()

		local z = zBase or 80
		DropdownCatcher.ZIndex = z - 1
		DropdownCatcher.Visible = true

		local scale = math.max(MainScale.Scale, 0.01)
		local relPos = (anchorFrame.AbsolutePosition - Main.AbsolutePosition) / scale
		local relSize = anchorFrame.AbsoluteSize / scale
		local winSize = Main.AbsoluteSize / scale

		local menuW = math.max(156, math.min(relSize.X, 296))
		local rowH = 28
		local menuH = math.min(#optionsList * (rowH + 3) + 10, 166)
		local posX = math.clamp(relPos.X + relSize.X - menuW, 8, winSize.X - menuW - 8)
		local posY = relPos.Y + relSize.Y + 4
		if posY + menuH > winSize.Y - 8 then
			posY = math.max(8, relPos.Y - menuH - 4)
		end

		local menu = New("Frame", {
			Parent = OverlayLayer,
			Position = UDim2.fromOffset(posX, posY),
			Size = UDim2.fromOffset(menuW, menuH),
			BackgroundColor3 = T.ModalBG,
			Active = true,
			ZIndex = z,
		})
		Corner(menu, 8)
		Stroke(menu, "Border", 0, 1)
		Pad(menu, 5, 5, 5, 5)

		local listScroll = New("ScrollingFrame", {
			Parent = menu,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = T.Border,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ZIndex = z + 1,
		})
		New("UIListLayout", {
			Parent = listScroll,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 3),
		})

		for idx, opt in ipairs(optionsList) do
			local selected = (opt == currentValue)
			local item = New("TextButton", {
				Parent = listScroll,
				LayoutOrder = idx,
				Size = UDim2.new(1, 0, 0, rowH),
				BackgroundColor3 = selected and T.AccentTint or T.RowBG,
				BackgroundTransparency = selected and 0 or 0.4,
				Text = "",
				ZIndex = z + 2,
			})
			Corner(item, 6)

			New("TextLabel", {
				Parent = item,
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(1, -30, 1, 0),
				BackgroundTransparency = 1,
				Text = tostring(opt),
				FontFace = selected and Fonts.SemiBold or Fonts.Regular,
				TextSize = 12,
				TextColor3 = selected and T.TextMain or T.TextSub,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = z + 3,
			})

			if selected then
				Icon(item, "check", 13, "Accent", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -8, 0.5, 0),
					ZIndex = z + 3,
				})
			end

			item.MouseEnter:Connect(function()
				if not selected then
					Tween(item, 0.1, { BackgroundTransparency = 0, BackgroundColor3 = T.RowHoverBG })
				end
			end)
			item.MouseLeave:Connect(function()
				if not selected then
					Tween(item, 0.1, { BackgroundTransparency = 0.4, BackgroundColor3 = T.RowBG })
				end
			end)
			item.MouseButton1Click:Connect(function()
				CloseDropdown()
				if onChoose then
					onChoose(opt)
				end
			end)
		end

		OpenDropdown = {
			Anchor = anchorFrame,
			Menu = menu,
		}
	end

	CfgSelectBtn.MouseButton1Click:Connect(function()
		Tween(CfgSelectChev, 0.14, { Rotation = 180 })
		ShowDropdownMenu(CfgSelectBtn, state.ConfigList, state.SelectedConfig, function(picked)
			state.SelectedConfig = picked
			CfgSelectLabel.Text = picked
		end, 85)
		if OpenDropdown then
			OpenDropdown.OnClose = function()
				Tween(CfgSelectChev, 0.14, { Rotation = 0 })
			end
		else
			Tween(CfgSelectChev, 0.14, { Rotation = 0 })
		end
	end)

	local SearchHolder = New("Frame", {
		Parent = OverlayLayer,
		Name = "SearchHolder",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 70,
	})
	local SearchBackdrop = New("TextButton", {
		Parent = SearchHolder,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = T.Backdrop,
		BackgroundTransparency = 0.42,
		Text = "",
		ZIndex = 70,
	})
	Corner(SearchBackdrop, 14)

	local SearchCard = New("Frame", {
		Parent = SearchHolder,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 58),
		Size = UDim2.fromOffset(370, 260),
		BackgroundColor3 = T.ModalBG,
		Active = true,
		ZIndex = 72,
	})
	Corner(SearchCard, 12)
	Stroke(SearchCard, "Border", 0, 1)
	Pad(SearchCard, 12, 12, 12, 12)

	local SearchField = New("Frame", {
		Parent = SearchCard,
		Size = UDim2.new(1, 0, 0, 34),
		BackgroundColor3 = T.RowBG,
		ZIndex = 73,
	})
	Corner(SearchField, 8)
	Stroke(SearchField, "Accent", 0.4, 1)

	Icon(SearchField, "search", 14, "TextSub", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 11, 0.5, 0),
		ZIndex = 74,
	})

	local SearchBox = New("TextBox", {
		Parent = SearchField,
		Position = UDim2.fromOffset(32, 0),
		Size = UDim2.new(1, -40, 1, 0),
		BackgroundTransparency = 1,
		PlaceholderText = "Search modules...",
		PlaceholderColor3 = T.TextDim,
		Text = "",
		FontFace = Fonts.Regular,
		TextSize = 12,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 74,
	})

	local SearchList = New("ScrollingFrame", {
		Parent = SearchCard,
		Position = UDim2.fromOffset(0, 44),
		Size = UDim2.new(1, 0, 1, -44),
		BackgroundTransparency = 1,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = T.Border,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 73,
	})
	New("UIListLayout", {
		Parent = SearchList,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 5),
	})

	OnTheme(function()
		SearchBackdrop.BackgroundColor3 = T.Backdrop
		SearchCard.BackgroundColor3 = T.ModalBG
		SearchField.BackgroundColor3 = T.RowBG
		SearchBox.TextColor3 = T.TextMain
		SearchBox.PlaceholderColor3 = T.TextDim
	end)

	local function RebuildSearchResults()
		for _, c in ipairs(SearchList:GetChildren()) do
			if c:IsA("GuiObject") then
				c:Destroy()
			end
		end
		local q = SearchBox.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")
		local idx = 0
		for _, entry in ipairs(state.AllCards) do
			local hit = (q == "")
				or entry.Title:lower():find(q, 1, true)
				or entry.TabName:lower():find(q, 1, true)
				or (entry.Description or ""):lower():find(q, 1, true)
			if hit then
				idx = idx + 1
				local item = New("TextButton", {
					Parent = SearchList,
					LayoutOrder = idx,
					Size = UDim2.new(1, 0, 0, 34),
					BackgroundColor3 = T.RowBG,
					Text = "",
					ZIndex = 74,
				})
				Corner(item, 7)

				Icon(item, entry.IconName, 14, "TextSub", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 11, 0.5, 0),
					ZIndex = 75,
				})
				New("TextLabel", {
					Parent = item,
					Position = UDim2.fromOffset(32, 0),
					Size = UDim2.new(0.62, -32, 1, 0),
					BackgroundTransparency = 1,
					Text = entry.Title,
					FontFace = Fonts.Medium,
					TextSize = 12,
					TextColor3 = T.TextMain,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 75,
				})
				New("TextLabel", {
					Parent = item,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -10, 0, 0),
					Size = UDim2.new(0.35, 0, 1, 0),
					BackgroundTransparency = 1,
					Text = entry.TabName,
					FontFace = Fonts.Medium,
					TextSize = 11,
					TextColor3 = T.Accent,
					TextXAlignment = Enum.TextXAlignment.Right,
					ZIndex = 75,
				})

				item.MouseEnter:Connect(function()
					Tween(item, 0.1, { BackgroundColor3 = T.RowHoverBG })
				end)
				item.MouseLeave:Connect(function()
					Tween(item, 0.1, { BackgroundColor3 = T.RowBG })
				end)
				item.MouseButton1Click:Connect(function()
					SearchHolder.Visible = false
					SelectTab(entry.TabName)
				end)
			end
		end
	end

	SearchBox:GetPropertyChangedSignal("Text"):Connect(RebuildSearchResults)
	SearchBackdrop.MouseButton1Click:Connect(function()
		SearchHolder.Visible = false
	end)

	local ProfileHolder = New("Frame", {
		Parent = OverlayLayer,
		Name = "ProfileHolder",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 70,
	})
	local ProfileBackdrop = New("TextButton", {
		Parent = ProfileHolder,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 70,
	})
	local ProfileCard = New("Frame", {
		Parent = ProfileHolder,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, 54),
		Size = UDim2.fromOffset(230, 152),
		BackgroundColor3 = T.ModalBG,
		Active = true,
		ZIndex = 72,
	})
	Corner(ProfileCard, 10)
	Stroke(ProfileCard, "Border", 0, 1)
	Pad(ProfileCard, 12, 12, 12, 12)

	local realUserId = math.max(LocalPlayer.UserId, 1)
	local AvatarImg = New("ImageLabel", {
		Parent = ProfileCard,
		Size = UDim2.fromOffset(38, 38),
		BackgroundColor3 = T.RowBG,
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(realUserId) .. "&w=100&h=100",
		ZIndex = 73,
	})
	Corner(AvatarImg, 19)
	Stroke(AvatarImg, "Accent", 0.35, 1)

	local DispNameLbl = New("TextLabel", {
		Parent = ProfileCard,
		Position = UDim2.fromOffset(48, 3),
		Size = UDim2.new(1, -50, 0, 17),
		BackgroundTransparency = 1,
		Text = LocalPlayer.DisplayName,
		FontFace = Fonts.SemiBold,
		TextSize = 13,
		TextColor3 = T.TextMain,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 73,
	})
	local UserHandleLbl = New("TextLabel", {
		Parent = ProfileCard,
		Position = UDim2.fromOffset(48, 20),
		Size = UDim2.new(1, -50, 0, 15),
		BackgroundTransparency = 1,
		Text = "@" .. LocalPlayer.Name,
		FontFace = Fonts.Regular,
		TextSize = 11,
		TextColor3 = T.TextSub,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 73,
	})

	local QuickThemeBtn = New("TextButton", {
		Parent = ProfileCard,
		Position = UDim2.fromOffset(0, 52),
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundColor3 = T.RowBG,
		Text = "Switch Mochi Theme",
		FontFace = Fonts.Medium,
		TextSize = 12,
		TextColor3 = T.TextMain,
		ZIndex = 73,
	})
	Corner(QuickThemeBtn, 7)
	Stroke(QuickThemeBtn, "RowBorder", 0, 1)

	local UnloadBtn = New("TextButton", {
		Parent = ProfileCard,
		Position = UDim2.fromOffset(0, 92),
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundColor3 = T.AccentTint,
		Text = "Unload Interface",
		FontFace = Fonts.SemiBold,
		TextSize = 12,
		TextColor3 = T.Accent,
		ZIndex = 73,
	})
	Corner(UnloadBtn, 7)
	Stroke(UnloadBtn, "Accent", 0.45, 1)

	OnTheme(function()
		ProfileCard.BackgroundColor3 = T.ModalBG
		AvatarImg.BackgroundColor3 = T.RowBG
		DispNameLbl.TextColor3 = T.TextMain
		UserHandleLbl.TextColor3 = T.TextSub
		QuickThemeBtn.BackgroundColor3 = T.RowBG
		QuickThemeBtn.TextColor3 = T.TextMain
		UnloadBtn.BackgroundColor3 = T.AccentTint
		UnloadBtn.TextColor3 = T.Accent
	end)

	local function CycleTheme()
		local nextT = (state.ThemeName == "Moonlit Mochi") and "Soft Kitty" or "Moonlit Mochi"
		LoadPalette(nextT)
		ThemeSeg.Set(nextT)
		if HomeThemeBadgeRef then
			HomeThemeBadgeRef.Text = nextT
		end
		RefreshTheme()
		if state.CurrentTab then
			SelectTab(state.CurrentTab)
		end
		Notify("Theme Updated", "Active theme: " .. nextT, 2.2, "palette")
	end

	QuickThemeBtn.MouseButton1Click:Connect(CycleTheme)
	ProfileBackdrop.MouseButton1Click:Connect(function()
		ProfileHolder.Visible = false
	end)

	local function SetOpen(openBool)
		state.Open = (openBool == true)
		CloseDropdown()
		if state.Open then
			Main.Visible = true
			RestorePill.Visible = false
			MainScale.Scale = state.Scale * 0.95
			Tween(MainScale, 0.2, { Scale = state.Scale }, Enum.EasingStyle.Quint)
		else
			SetSettingsOpen(false)
			SearchHolder.Visible = false
			ProfileHolder.Visible = false
			Tween(MainScale, 0.15, { Scale = state.Scale * 0.95 }, Enum.EasingStyle.Quart)
			task.delay(0.15, function()
				if not state.Open and Main.Parent then
					Main.Visible = false
					RestorePill.Visible = true
				end
			end)
		end
	end

	RestorePill.MouseButton1Click:Connect(function()
		SetOpen(true)
	end)

	AddTopIconBtn("minus", function()
		SetOpen(false)
	end)
	AddTopIconBtn("lock-open", function(api)
		state.Locked = not state.Locked
		api.Active = state.Locked
		api.Icon.Image = ResolveIconAsset(state.Locked and "lock" or "lock-open")
		api.Icon.ImageColor3 = state.Locked and T.Accent or T.TextMain
		Notify("Window Lock", state.Locked and "Window position locked" or "Window position unlocked", 2.0, state.Locked and "lock" or "lock-open")
	end)
	AddTopIconBtn("search", function()
		CloseDropdown()
		SetSettingsOpen(false)
		ProfileHolder.Visible = false
		SearchHolder.Visible = not SearchHolder.Visible
		if SearchHolder.Visible then
			RebuildSearchResults()
			SearchBox:CaptureFocus()
		end
	end)
	AddTopIconBtn("sliders-horizontal", function()
		CloseDropdown()
		SearchHolder.Visible = false
		ProfileHolder.Visible = false
		SetSettingsOpen(not SettingsHolder.Visible)
		if SettingsHolder.Visible then
			SettingsBody.CanvasPosition = Vector2.zero
		end
	end)
	AddTopIconBtn("user", function()
		CloseDropdown()
		SetSettingsOpen(false)
		SearchHolder.Visible = false
		ProfileHolder.Visible = not ProfileHolder.Visible
	end)

	do
		local dragging = false
		local dragOrigin, startPos
		Topbar.InputBegan:Connect(function(input)
			if state.Locked or state.Resizing then
				return
			end
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragOrigin = input.Position
				startPos = Main.Position
				local endConn
				endConn = input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						dragging = false
						endConn:Disconnect()
					end
				end)
			end
		end)
		Track(UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - dragOrigin
				Main.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end))
	end

	local keyActions = {}
	Track(UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if state.ListeningKey then
			if input.UserInputType == Enum.UserInputType.Keyboard then
				local cb = state.ListeningKey
				state.ListeningKey = nil
				if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
					cb(Enum.KeyCode.Unknown)
				else
					cb(input.KeyCode)
				end
			end
			return
		end
		if gameProcessed then
			return
		end
		if input.KeyCode == state.ToggleKey then
			SetOpen(not state.Open)
			return
		end
		for _, entry in ipairs(keyActions) do
			if entry.Key ~= Enum.KeyCode.Unknown and input.KeyCode == entry.Key then
				task.spawn(entry.Trigger)
			end
		end
	end))

	local function MakeKeybindPill(parent, sizeUDim2, defaultKey, onFire)
		local record = {
			Key = defaultKey or Enum.KeyCode.Unknown,
			Trigger = onFire or function() end,
		}
		table.insert(keyActions, record)

		local pill = New("TextButton", {
			Parent = parent,
			Size = sizeUDim2 or UDim2.fromOffset(48, 24),
			BackgroundColor3 = T.PillBG,
			Text = ShortKeyName(record.Key),
			FontFace = Fonts.Medium,
			TextSize = 11,
			TextColor3 = T.TextSub,
			ZIndex = 10,
		})
		Corner(pill, 6)
		local st = Stroke(pill, "Border", 0.25, 1)

		pill.MouseEnter:Connect(function()
			Tween(pill, 0.1, { BackgroundColor3 = T.PillHoverBG })
		end)
		pill.MouseLeave:Connect(function()
			Tween(pill, 0.1, { BackgroundColor3 = T.PillBG })
		end)
		pill.MouseButton1Click:Connect(function()
			pill.Text = "..."
			st.Color = T.Accent
			state.ListeningKey = function(pickedKey)
				record.Key = pickedKey
				pill.Text = ShortKeyName(pickedKey)
				st.Color = T.Border
			end
		end)

		OnTheme(function()
			if pill.Parent then
				pill.BackgroundColor3 = T.PillBG
				pill.TextColor3 = T.TextSub
				st.Color = T.Border
			end
		end)

		return pill, record
	end

	local function MakeNavButton(tabName, iconName, orderIndex)
		local navBtn = New("TextButton", {
			Parent = NavScroll,
			Name = "Tab_" .. tabName,
			LayoutOrder = orderIndex or (#state.TabOrder + 1),
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = T.CardBG,
			Text = "",
			ZIndex = 7,
		})
		Corner(navBtn, 9)
		local navStroke = Stroke(navBtn, "Border", 0.1, 1)

		local navIcon = Icon(navBtn, iconName, 15, nil, {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 13, 0.5, 0),
			ImageColor3 = T.TextSub,
			ZIndex = 8,
		})

		local navLabel = New("TextLabel", {
			Parent = navBtn,
			Position = UDim2.fromOffset(37, 0),
			Size = UDim2.new(1, -45, 1, 0),
			BackgroundTransparency = 1,
			Text = tabName,
			FontFace = Fonts.SemiBold,
			TextSize = 13,
			TextColor3 = T.TextSub,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 8,
		})

		navBtn.MouseEnter:Connect(function()
			if state.CurrentTab ~= tabName then
				Tween(navBtn, 0.12, { BackgroundColor3 = T.RowBG })
				Tween(navLabel, 0.12, { TextColor3 = T.TextMain })
				Tween(navIcon, 0.12, { ImageColor3 = T.TextMain })
			end
		end)
		navBtn.MouseLeave:Connect(function()
			if state.CurrentTab ~= tabName then
				Tween(navBtn, 0.12, { BackgroundColor3 = T.CardBG })
				Tween(navLabel, 0.12, { TextColor3 = T.TextSub })
				Tween(navIcon, 0.12, { ImageColor3 = T.TextSub })
			end
		end)
		navBtn.MouseButton1Click:Connect(function()
			SelectTab(tabName)
		end)

		return navBtn, navStroke, navIcon, navLabel
	end

	local function CreateHomeTab()
		local homeRoot = New("Frame", {
			Parent = PageContainer,
			Name = "Page_Home",
			Position = UDim2.fromOffset(18, 2),
			Size = UDim2.new(1, -36, 1, -18),
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 5,
		})

		local avatarCard = New("Frame", {
			Parent = homeRoot,
			Name = "AvatarShowcase",
			Size = UDim2.new(0, 236, 1, 0),
			BackgroundColor3 = T.CardBG,
			ZIndex = 6,
		})
		Corner(avatarCard, 12)
		Stroke(avatarCard, "Border", 0.08, 1)
		Pad(avatarCard, 12, 12, 12, 12)

		local vpShell = New("Frame", {
			Parent = avatarCard,
			Size = UDim2.new(1, 0, 1, -40),
			BackgroundColor3 = T.ViewportBG,
			ClipsDescendants = true,
			ZIndex = 7,
		})
		Corner(vpShell, 9)
		Stroke(vpShell, "RowBorder", 0, 1)

		local vpGrad = New("UIGradient", {
			Parent = vpShell,
			Rotation = 90,
			Color = ColorSequence.new(T.ViewportBG, T.CardBG),
		})

		local viewport = New("ViewportFrame", {
			Parent = vpShell,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Ambient = Color3.fromRGB(178, 172, 188),
			LightColor = Color3.fromRGB(255, 242, 248),
			LightDirection = Vector3.new(-0.45, -0.65, -0.75),
			ZIndex = 8,
		})
		local vpWorld = Instance.new("WorldModel")
		vpWorld.Parent = viewport

		local vpCam = Instance.new("Camera")
		vpCam.FieldOfView = 28
		vpCam.Parent = viewport
		viewport.CurrentCamera = vpCam

		local livePill = New("Frame", {
			Parent = vpShell,
			Position = UDim2.fromOffset(8, 8),
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 22),
			BackgroundColor3 = T.WindowBG,
			BackgroundTransparency = 0.2,
			ZIndex = 9,
		})
		Corner(livePill, 11)
		Stroke(livePill, "Border", 0.35, 1)
		Pad(livePill, 0, 9, 0, 8)

		local liveDot = New("Frame", {
			Parent = livePill,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.fromOffset(6, 6),
			BackgroundColor3 = T.Online,
			ZIndex = 10,
		})
		Corner(liveDot, 3)

		local liveText = New("TextLabel", {
			Parent = livePill,
			Position = UDim2.fromOffset(11, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 22),
			BackgroundTransparency = 1,
			Text = "Loading Avatar...",
			FontFace = Fonts.Medium,
			TextSize = 10,
			TextColor3 = T.TextSub,
			ZIndex = 10,
		})

		local rotateHint = New("TextLabel", {
			Parent = vpShell,
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -7),
			Size = UDim2.new(1, -12, 0, 14),
			BackgroundTransparency = 1,
			Text = "Drag to rotate  •  Scroll to zoom",
			FontFace = Fonts.Regular,
			TextSize = 10,
			TextColor3 = T.TextDim,
			ZIndex = 9,
		})

		local vpBar = New("Frame", {
			Parent = avatarCard,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 0, 1, 0),
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundTransparency = 1,
			ZIndex = 7,
		})

		local zoomModeBtn = New("TextButton", {
			Parent = vpBar,
			Size = UDim2.new(1, -72, 1, 0),
			BackgroundColor3 = T.RowBG,
			Text = "Full Body",
			FontFace = Fonts.Medium,
			TextSize = 11,
			TextColor3 = T.TextMain,
			ZIndex = 8,
		})
		Corner(zoomModeBtn, 7)
		Stroke(zoomModeBtn, "RowBorder", 0, 1)

		local spinToggleBtn = New("TextButton", {
			Parent = vpBar,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -36, 0, 0),
			Size = UDim2.fromOffset(30, 30),
			BackgroundColor3 = T.AccentTint,
			Text = "",
			ZIndex = 8,
		})
		Corner(spinToggleBtn, 7)
		local spinStroke = Stroke(spinToggleBtn, "Accent", 0.35, 1)
		local spinIcon = Icon(spinToggleBtn, "refresh-cw", 13, nil, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			ImageColor3 = T.Accent,
			ZIndex = 9,
		})

		local resetViewBtn = New("TextButton", {
			Parent = vpBar,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, 0, 0, 0),
			Size = UDim2.fromOffset(30, 30),
			BackgroundColor3 = T.RowBG,
			Text = "",
			ZIndex = 8,
		})
		Corner(resetViewBtn, 7)
		Stroke(resetViewBtn, "RowBorder", 0, 1)
		Icon(resetViewBtn, "crosshair", 13, "TextSub", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			ZIndex = 9,
		})

		local avState = {
			Loaded = false,
			Yaw = math.pi,
			Vel = 0,
			AutoSpin = true,
			Portrait = false,
			Zoom = 1.0,
			Dragging = false,
			Center = Vector3.new(0, 2.5, 0),
			HeadCenter = Vector3.new(0, 4.0, 0),
			FullDist = 8.5,
			PortraitDist = 4.2,
		}

		local vpHit = New("TextButton", {
			Parent = vpShell,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 11,
		})

		do
			local lastX, lastT = 0, 0
			vpHit.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					avState.Dragging = true
					lastX = input.Position.X
					lastT = os.clock()
					if rotateHint.TextTransparency < 1 then
						Tween(rotateHint, 0.35, { TextTransparency = 1 })
					end
					local endConn
					endConn = input.Changed:Connect(function()
						if input.UserInputState == Enum.UserInputState.End then
							avState.Dragging = false
							if os.clock() - lastT > 0.08 then
								avState.Vel = 0
							end
							endConn:Disconnect()
						end
					end)
				end
			end)

			Track(UserInputService.InputChanged:Connect(function(input)
				if avState.Dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					local now = os.clock()
					local dx = input.Position.X - lastX
					local dAngle = dx * 0.013
					avState.Yaw = avState.Yaw + dAngle
					local dt = math.max(now - lastT, 1 / 240)
					avState.Vel = math.clamp(dAngle / dt, -8, 8)
					lastX = input.Position.X
					lastT = now
				elseif input.UserInputType == Enum.UserInputType.MouseWheel and homeRoot.Visible then
					local m = UserInputService:GetMouseLocation()
					local p, s = vpShell.AbsolutePosition, vpShell.AbsoluteSize
					if m.X >= p.X and m.X <= p.X + s.X and m.Y >= p.Y and m.Y <= p.Y + s.Y then
						avState.Zoom = math.clamp(avState.Zoom - input.Position.Z * 0.1, 0.65, 1.6)
					end
				end
			end))
		end

		zoomModeBtn.MouseButton1Click:Connect(function()
			avState.Portrait = not avState.Portrait
			avState.Zoom = 1.0
			zoomModeBtn.Text = avState.Portrait and "Portrait" or "Full Body"
		end)

		local function RestyleSpinBtn()
			spinToggleBtn.BackgroundColor3 = avState.AutoSpin and T.AccentTint or T.RowBG
			spinStroke.Color = avState.AutoSpin and T.Accent or T.RowBorder
			spinStroke.Transparency = avState.AutoSpin and 0.35 or 0
			spinIcon.ImageColor3 = avState.AutoSpin and T.Accent or T.TextSub
		end

		spinToggleBtn.MouseButton1Click:Connect(function()
			avState.AutoSpin = not avState.AutoSpin
			RestyleSpinBtn()
		end)

		resetViewBtn.MouseButton1Click:Connect(function()
			avState.Yaw = math.pi
			avState.Vel = 0
			avState.Zoom = 1.0
		end)

		task.spawn(function()
			local targetId = LocalPlayer.UserId
			if targetId <= 0 then
				targetId = 1
			end

			local model = nil
			local ok, fetched = pcall(function()
				if Players.CreateHumanoidModelFromUserIdAsync then
					return Players:CreateHumanoidModelFromUserIdAsync(targetId)
				end
				return Players:CreateHumanoidModelFromUserId(targetId)
			end)
			if ok and fetched then
				model = fetched
			end

			if not model or state.Destroyed then
				if liveText.Parent then
					liveText.Text = "Roblox Avatar"
				end
				return
			end

			for _, desc in ipairs(model:GetDescendants()) do
				if desc:IsA("BaseScript") or desc:IsA("Sound") or desc:IsA("BillboardGui") or desc:IsA("ForceField") then
					desc:Destroy()
				elseif desc:IsA("BasePart") then
					desc.CanCollide = false
					desc.Massless = true
				end
			end

			local hum = model:FindFirstChildOfClass("Humanoid")
			if hum then
				hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				hum.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
			end

			local root = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
			if root then
				root.Anchored = true
				model.PrimaryPart = root
				model:PivotTo(CFrame.new(0, 0, 0))
			end

			model.Parent = vpWorld

			local coreNames = {
				Head = true,
				UpperTorso = true,
				LowerTorso = true,
				Torso = true,
				LeftUpperLeg = true,
				LeftLowerLeg = true,
				LeftFoot = true,
				RightUpperLeg = true,
				RightLowerLeg = true,
				RightFoot = true,
				["Left Leg"] = true,
				["Right Leg"] = true,
			}
			local minV, maxV
			for _, part in ipairs(model:GetChildren()) do
				if part:IsA("BasePart") and coreNames[part.Name] then
					local half = part.Size * 0.5
					local lo = part.Position - half
					local hi = part.Position + half
					minV = minV and minV:Min(lo) or lo
					maxV = maxV and maxV:Max(hi) or hi
				end
			end

			if minV and maxV then
				local center = (minV + maxV) * 0.5
				local height = math.max(maxV.Y - minV.Y, 3.5)
				local fovRad = math.rad(vpCam.FieldOfView)
				avState.Center = center + Vector3.new(0, 0.12, 0)
				local head = model:FindFirstChild("Head")
				avState.HeadCenter = head and (head.Position - Vector3.new(0, 0.22, 0)) or (center + Vector3.new(0, height * 0.28, 0))
				avState.FullDist = ((height * 0.62) / math.tan(fovRad * 0.5)) + 1.4
				avState.PortraitDist = avState.FullDist * 0.52
			end

			avState.Loaded = true
			if liveText.Parent then
				liveText.Text = "Roblox Avatar"
			end
		end)

		Track(RunService.RenderStepped:Connect(function(dt)
			if not Main.Visible or not homeRoot.Visible or not avState.Loaded then
				return
			end
			if not avState.Dragging then
				if math.abs(avState.Vel) > 0.02 then
					avState.Yaw = avState.Yaw + avState.Vel * dt
					avState.Vel = avState.Vel * math.exp(-5.5 * dt)
				elseif avState.AutoSpin then
					avState.Yaw = avState.Yaw + dt * 0.45
				end
			end

			local focus = avState.Portrait and avState.HeadCenter or avState.Center
			local baseDist = avState.Portrait and avState.PortraitDist or avState.FullDist
			local dist = baseDist * avState.Zoom
			local pitch = avState.Portrait and -0.05 or -0.08

			local rot = CFrame.Angles(0, avState.Yaw, 0) * CFrame.Angles(pitch, 0, 0)
			local camPos = focus + rot:VectorToWorldSpace(Vector3.new(0, 0, dist))
			vpCam.CFrame = CFrame.lookAt(camPos, focus)
		end))

		local rightCol = New("ScrollingFrame", {
			Parent = homeRoot,
			Name = "HomeRight",
			VerticalScrollBarInset = Enum.ScrollBarInset.Always,
			Position = UDim2.fromOffset(250, 0),
			Size = UDim2.new(1, -250, 1, 0),
			BackgroundTransparency = 1,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = T.Border,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ZIndex = 6,
		})
		Pad(rightCol, 1, 30, 8, 1)
		New("UIListLayout", {
			Parent = rightCol,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 12),
		})

		local welcomeCard = New("Frame", {
			Parent = rightCol,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 108),
			BackgroundColor3 = T.CardBG,
			ZIndex = 7,
		})
		Corner(welcomeCard, 12)
		Stroke(welcomeCard, "Border", 0.08, 1)
		Pad(welcomeCard, 16, 16, 16, 16)

		local greetPill = New("Frame", {
			Parent = welcomeCard,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 22),
			BackgroundColor3 = T.AccentTint,
			ZIndex = 8,
		})
		Corner(greetPill, 6)
		Stroke(greetPill, "Accent", 0.45, 1)
		Pad(greetPill, 0, 9, 0, 9)

		local greetTag = New("TextLabel", {
			Parent = greetPill,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromScale(0, 1),
			BackgroundTransparency = 1,
			Text = state.Brand .. " Hub  •  v" .. MochiUI.Version,
			FontFace = Fonts.SemiBold,
			TextSize = 10,
			TextColor3 = T.Accent,
			ZIndex = 9,
		})

		local welcomeHeading = New("TextLabel", {
			Parent = welcomeCard,
			Position = UDim2.fromOffset(0, 31),
			Size = UDim2.new(1, 0, 0, 24),
			BackgroundTransparency = 1,
			Text = "Welcome back, " .. LocalPlayer.DisplayName,
			FontFace = Fonts.Bold,
			TextSize = 19,
			TextColor3 = T.TextMain,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 8,
		})

		local welcomeSub = New("TextLabel", {
			Parent = welcomeCard,
			Position = UDim2.fromOffset(0, 57),
			Size = UDim2.new(1, 0, 0, 17),
			BackgroundTransparency = 1,
			Text = "@" .. LocalPlayer.Name .. "  •  User ID: " .. tostring(LocalPlayer.UserId),
			FontFace = Fonts.Regular,
			TextSize = 12,
			TextColor3 = T.TextSub,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 8,
		})

		local statsGrid = New("Frame", {
			Parent = rightCol,
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, 136),
			BackgroundTransparency = 1,
			ZIndex = 7,
		})

		local function MakeStatTile(posScaleX, posOffsetY, iconName, labelText, initialValue)
			local tile = New("Frame", {
				Parent = statsGrid,
				Position = UDim2.new(posScaleX, posScaleX > 0 and 6 or 0, 0, posOffsetY),
				Size = UDim2.new(0.5, -6, 0, 62),
				BackgroundColor3 = T.CardBG,
				ZIndex = 8,
			})
			Corner(tile, 10)
			Stroke(tile, "Border", 0.08, 1)
			Pad(tile, 10, 12, 10, 12)

			local badge = New("Frame", {
				Parent = tile,
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 0, 0.5, 0),
				Size = UDim2.fromOffset(34, 34),
				BackgroundColor3 = T.RowBG,
				ZIndex = 9,
			})
			Corner(badge, 8)
			Stroke(badge, "RowBorder", 0, 1)

			Icon(badge, iconName, 15, "Accent", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				ZIndex = 10,
			})

			local cap = New("TextLabel", {
				Parent = tile,
				Position = UDim2.fromOffset(44, 3),
				Size = UDim2.new(1, -46, 0, 14),
				BackgroundTransparency = 1,
				Text = labelText,
				FontFace = Fonts.Medium,
				TextSize = 11,
				TextColor3 = T.TextSub,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 9,
			})

			local val = New("TextLabel", {
				Parent = tile,
				Position = UDim2.fromOffset(44, 19),
				Size = UDim2.new(1, -46, 0, 18),
				BackgroundTransparency = 1,
				Text = initialValue,
				FontFace = Fonts.SemiBold,
				TextSize = 13,
				TextColor3 = T.TextMain,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 9,
			})

			OnTheme(function()
				tile.BackgroundColor3 = T.CardBG
				badge.BackgroundColor3 = T.RowBG
				cap.TextColor3 = T.TextSub
				val.TextColor3 = T.TextMain
			end)

			return val
		end

		local activeListLabel
		local gameStatVal = MakeStatTile(0, 0, "gamepad-2", "Experience", state.Title)
		local perfStatVal = MakeStatTile(0.5, 0, "activity", "Performance", "60 FPS  •  0 ms")
		local sessionStatVal = MakeStatTile(0, 74, "compass", "Session Uptime", "00m 00s")
		local activeStatVal = MakeStatTile(0.5, 74, "layers", "Active Modules", "0 Enabled")

		task.spawn(function()
			if game.PlaceId and game.PlaceId > 0 then
				local ok, info = pcall(function()
					return MarketplaceService:GetProductInfo(game.PlaceId)
				end)
				if ok and info and type(info.Name) == "string" and info.Name ~= "" and gameStatVal.Parent then
					gameStatVal.Text = info.Name
				end
			end
		end)

		do
			local fpsFrames = 0
			local acc = 0
			Track(RunService.RenderStepped:Connect(function(dt)
				fpsFrames = fpsFrames + 1
				acc = acc + dt
				if acc < 0.5 then
					return
				end
				local fps = math.clamp(math.floor(fpsFrames / acc + 0.5), 1, 999)
				fpsFrames = 0
				acc = 0

				if not Main.Visible or not homeRoot.Visible then
					return
				end

				local pingMs = 0
				pcall(function()
					local item = StatsService.Network.ServerStatsItem["Data Ping"]
					if item then
						pingMs = math.floor(item:GetValue() + 0.5)
					end
				end)
				if pingMs <= 0 then
					pcall(function()
						pingMs = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
					end)
				end

				perfStatVal.Text = tostring(fps) .. " FPS  •  " .. tostring(math.max(0, pingMs)) .. " ms"
				sessionStatVal.Text = FormatDuration(os.clock() - state.StartTime)

				local activeCount = 0
				local names, seen = {}, {}
				for _, rec in ipairs(state.ToggleRecords) do
					if rec.Get() == true then
						activeCount = activeCount + 1
						if not seen[rec.Card] then
							seen[rec.Card] = true
							table.insert(names, rec.Card)
						end
					end
				end
				activeStatVal.Text = tostring(activeCount) .. " Enabled"
				if activeListLabel then
					activeListLabel.Text = #names > 0 and table.concat(names, "   •   ") or "Nothing is enabled yet."
				end
			end))
		end

		local activeCard = New("Frame", {
			Parent = rightCol,
			LayoutOrder = 3,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = T.CardBG,
			ZIndex = 7,
		})
		Corner(activeCard, 12)
		Stroke(activeCard, "Border", 0.08, 1)
		Pad(activeCard, 12, 14, 12, 14)
		New("UIListLayout", {
			Parent = activeCard,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 6),
		})
		local activeTitle = New("TextLabel", {
			Parent = activeCard,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 18),
			BackgroundTransparency = 1,
			Text = "Active Now",
			FontFace = Fonts.SemiBold,
			TextSize = 13,
			TextColor3 = T.TextMain,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 8,
		})
		activeListLabel = New("TextLabel", {
			Parent = activeCard,
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Text = "Nothing is enabled yet.",
			FontFace = Fonts.Regular,
			TextSize = 12,
			TextColor3 = T.TextSub,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 8,
		})
		OnTheme(function()
			activeCard.BackgroundColor3 = T.CardBG
			activeTitle.TextColor3 = T.TextMain
			activeListLabel.TextColor3 = T.TextSub
		end)

		local quickCard = New("Frame", {
			Parent = rightCol,
			LayoutOrder = 4,
			Size = UDim2.new(1, 0, 0, 108),
			BackgroundColor3 = T.CardBG,
			ZIndex = 7,
		})
		Corner(quickCard, 12)
		Stroke(quickCard, "Border", 0.08, 1)
		Pad(quickCard, 12, 14, 12, 14)

		local quickTitle = New("TextLabel", {
			Parent = quickCard,
			Size = UDim2.new(1, 0, 0, 18),
			BackgroundTransparency = 1,
			Text = "Quick Controls",
			FontFace = Fonts.SemiBold,
			TextSize = 13,
			TextColor3 = T.TextMain,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 8,
		})

		local quickInfoRow = New("Frame", {
			Parent = quickCard,
			Position = UDim2.fromOffset(0, 24),
			Size = UDim2.new(1, 0, 0, 24),
			BackgroundTransparency = 1,
			ZIndex = 8,
		})

		local keyHintLabel = New("TextLabel", {
			Parent = quickInfoRow,
			Size = UDim2.new(0.5, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "Toggle Keybind",
			FontFace = Fonts.Regular,
			TextSize = 12,
			TextColor3 = T.TextSub,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 9,
		})

		local keyBadge = New("TextLabel", {
			Parent = quickInfoRow,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 96, 0.5, 0),
			Size = UDim2.fromOffset(52, 20),
			BackgroundColor3 = T.PillBG,
			Text = ShortKeyName(state.ToggleKey),
			FontFace = Fonts.Medium,
			TextSize = 11,
			TextColor3 = T.TextMain,
			ZIndex = 9,
		})
		Corner(keyBadge, 5)
		Stroke(keyBadge, "Border", 0.3, 1)
		HomeKeybindRef = keyBadge

		local themeBadge = New("TextLabel", {
			Parent = quickInfoRow,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 20),
			BackgroundColor3 = T.AccentTint,
			Text = state.ThemeName,
			FontFace = Fonts.Medium,
			TextSize = 11,
			TextColor3 = T.Accent,
			ZIndex = 9,
		})
		Corner(themeBadge, 5)
		Pad(themeBadge, 0, 8, 0, 8)
		HomeThemeBadgeRef = themeBadge

		local quickBtns = New("Frame", {
			Parent = quickCard,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 0, 1, 0),
			Size = UDim2.new(1, 0, 0, 32),
			BackgroundTransparency = 1,
			ZIndex = 8,
		})

		local openSettingsQuick = New("TextButton", {
			Parent = quickBtns,
			Size = UDim2.new(0.5, -4, 1, 0),
			BackgroundColor3 = T.RowBG,
			Text = "Open Settings",
			FontFace = Fonts.Medium,
			TextSize = 12,
			TextColor3 = T.TextMain,
			ZIndex = 9,
		})
		Corner(openSettingsQuick, 7)
		Stroke(openSettingsQuick, "RowBorder", 0, 1)

		local switchThemeQuick = New("TextButton", {
			Parent = quickBtns,
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, 0, 0, 0),
			Size = UDim2.new(0.5, -4, 1, 0),
			BackgroundColor3 = T.AccentTint,
			Text = "Switch Theme",
			FontFace = Fonts.SemiBold,
			TextSize = 12,
			TextColor3 = T.Accent,
			ZIndex = 9,
		})
		Corner(switchThemeQuick, 7)
		Stroke(switchThemeQuick, "Accent", 0.4, 1)

		openSettingsQuick.MouseButton1Click:Connect(function()
			SetSettingsOpen(true)
			SettingsBody.CanvasPosition = Vector2.zero
		end)
		switchThemeQuick.MouseButton1Click:Connect(CycleTheme)

		local function ReflowHome()
			local w = homeRoot.AbsoluteSize.X
			local compact = state.Mobile or w / math.max(MainScale.Scale,.01) < 500
			avatarCard.Visible = not compact
			if compact then
				rightCol.Position = UDim2.fromOffset(0,0)
				rightCol.Size = UDim2.new(1,-4,1,0)
				return
			end
			local avW = math.clamp(math.floor(w / math.max(MainScale.Scale,.01) * 0.37), 186, 246)
			avatarCard.Size = UDim2.new(0, avW, 1, 0)
			rightCol.Position = UDim2.fromOffset(avW + 14, 0)
			rightCol.Size = UDim2.new(1, -(avW + 18), 1, 0)
		end
		homeRoot:GetPropertyChangedSignal("AbsoluteSize"):Connect(ReflowHome)
		task.defer(ReflowHome)

		OnTheme(function()
			avatarCard.BackgroundColor3 = T.CardBG
			vpShell.BackgroundColor3 = T.ViewportBG
			vpGrad.Color = ColorSequence.new(T.ViewportBG, T.CardBG)
			livePill.BackgroundColor3 = T.WindowBG
			liveDot.BackgroundColor3 = T.Online
			liveText.TextColor3 = T.TextSub
			rotateHint.TextColor3 = T.TextDim
			zoomModeBtn.BackgroundColor3 = T.RowBG
			zoomModeBtn.TextColor3 = T.TextMain
			resetViewBtn.BackgroundColor3 = T.RowBG
			RestyleSpinBtn()
			rightCol.ScrollBarImageColor3 = T.Border
			welcomeCard.BackgroundColor3 = T.CardBG
			greetPill.BackgroundColor3 = T.AccentTint
			greetTag.TextColor3 = T.Accent
			welcomeHeading.TextColor3 = T.TextMain
			welcomeSub.TextColor3 = T.TextSub
			quickCard.BackgroundColor3 = T.CardBG
			quickTitle.TextColor3 = T.TextMain
			keyHintLabel.TextColor3 = T.TextSub
			keyBadge.BackgroundColor3 = T.PillBG
			keyBadge.TextColor3 = T.TextMain
			themeBadge.BackgroundColor3 = T.AccentTint
			themeBadge.TextColor3 = T.Accent
			openSettingsQuick.BackgroundColor3 = T.RowBG
			openSettingsQuick.TextColor3 = T.TextMain
			switchThemeQuick.BackgroundColor3 = T.AccentTint
			switchThemeQuick.TextColor3 = T.Accent
		end)

		local navBtn, navStroke, navIcon, navLabel = MakeNavButton("Home", "house", 1)
		local tabObj = {
			Name = "Home",
			IconName = "house",
			Page = {
				Name = "Home",
				Root = homeRoot,
				IsCustomHome = true,
				Cards = {},
			},
			NavBtn = navBtn,
			NavStroke = navStroke,
			NavIcon = navIcon,
			NavLabel = navLabel,
		}
		function tabObj:Select()
			SelectTab("Home")
		end

		state.Tabs["Home"] = tabObj
		table.insert(state.TabOrder, "Home")
		return tabObj
	end

	local WindowAPI = {}

	UnloadBtn.MouseButton1Click:Connect(function()
		WindowAPI:Unload()
	end)

	local function CreateTabInternal(tabName, iconName, orderIndex)
		local scroll = New("ScrollingFrame", {
			Parent = PageContainer,
			Name = "Page_" .. tabName,
			Position = UDim2.fromOffset(18, 2),
			Size = UDim2.new(1, -40, 1, -6),
			VerticalScrollBarInset = Enum.ScrollBarInset.Always,
			BackgroundTransparency = 1,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = T.Border,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
			ZIndex = 5,
		})
		OnTheme(function()
			scroll.ScrollBarImageColor3 = T.Border
		end)

		local colsRow = New("Frame", {
			Parent = scroll,
			Name = "ColumnsRow",
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -32, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			ZIndex = 5,
		})
		New("UIListLayout", {
			Parent = colsRow,
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 14),
		})

		local colFrames = {}
		for i = 1, 3 do
			local cf = New("Frame", {
				Parent = colsRow,
				Name = "Column_" .. tostring(i),
				LayoutOrder = i,
				Size = UDim2.fromOffset(270, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				ZIndex = 5,
			})
			New("UIListLayout", {
				Parent = cf,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 14),
			})
			Pad(cf, 0, 0, 20, 0)
			colFrames[i] = cf
		end

		local pageData = {
			Name = tabName,
			Root = scroll,
			Scroll = scroll,
			ColumnsRow = colsRow,
			ColumnFrames = colFrames,
			Cards = {},
		}

		scroll:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			if scroll.Visible then
				LayoutPageColumns(pageData)
			end
		end)

		local navBtn, navStroke, navIcon, navLabel = MakeNavButton(tabName, iconName, orderIndex)

		local tabObj = {
			Name = tabName,
			IconName = iconName,
			Page = pageData,
			NavBtn = navBtn,
			NavStroke = navStroke,
			NavIcon = navIcon,
			NavLabel = navLabel,
		}

		state.Tabs[tabName] = tabObj
		table.insert(state.TabOrder, tabName)

		function tabObj:CreateSection(secOpts)
			if type(secOpts) == "string" then
				secOpts = { Name = secOpts }
			end
			secOpts = secOpts or {}
			local cardTitle = tostring(secOpts.Name or "Module")
			local cardDesc = tostring(secOpts.Description or secOpts.Subtitle or "")
			local cardIcon = secOpts.Icon or iconName
			local hasDesc = (cardDesc ~= "")

			local card = New("Frame", {
				Parent = colFrames[1],
				Name = "Card_" .. cardTitle,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = T.CardBG,
				ZIndex = 6,
			})
			Corner(card, 12)
			Stroke(card, "Border", 0.08, 1)
			Pad(card, 13, 13, 13, 13)

			New("UIListLayout", {
				Parent = card,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 10),
			})

			OnTheme(function()
				if card.Parent then
					card.BackgroundColor3 = T.CardBG
				end
			end)

			local cardEntry = {
				Title = cardTitle,
				Description = cardDesc,
				IconName = cardIcon,
				TabName = tabName,
				Frame = card,
				InfoShown = (secOpts.ShowInfo == true),
				Collapsed = false,
				Visible = true,
			}
			table.insert(pageData.Cards, cardEntry)
			table.insert(state.AllCards, cardEntry)

			local headerRow = New("Frame", {
				Parent = card,
				LayoutOrder = 1,
				Size = UDim2.new(1, 0, 0, 28),
				BackgroundTransparency = 1,
				ZIndex = 7,
			})

			local iconBadge = New("Frame", {
				Parent = headerRow,
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 0, 0.5, 0),
				Size = UDim2.fromOffset(26, 26),
				BackgroundColor3 = T.RowBG,
				ZIndex = 8,
			})
			Corner(iconBadge, 7)
			Stroke(iconBadge, "RowBorder", 0, 1)

			Icon(iconBadge, cardIcon, 14, "TextMain", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				ZIndex = 9,
			})

			local titleLabel = New("TextLabel", {
				Parent = headerRow,
				Position = UDim2.fromOffset(36, 0),
				Size = UDim2.new(1, hasDesc and -92 or -64, 1, 0),
				BackgroundTransparency = 1,
				Text = cardTitle,
				FontFace = Fonts.SemiBold,
				TextSize = 14,
				TextColor3 = T.TextMain,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 8,
			})

			local foldBtn = New("TextButton", {
				Parent = headerRow,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, 0, 0.5, 0),
				Size = UDim2.fromOffset(24, 24),
				BackgroundTransparency = 1,
				Text = "",
				ZIndex = 8,
			})
			local foldIcon = Icon(foldBtn, "chevron-down", 15, "TextSub", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				ZIndex = 9,
			})

			local bodyHolder = New("Frame", {
				Parent = card,
				LayoutOrder = 2,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				ZIndex = 7,
			})
			New("UIListLayout", {
				Parent = bodyHolder,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 8),
			})

			foldBtn.MouseButton1Click:Connect(function()
				cardEntry.Collapsed = not cardEntry.Collapsed
				bodyHolder.Visible = not cardEntry.Collapsed
				Tween(foldIcon, 0.16, { Rotation = cardEntry.Collapsed and 180 or 0 })
			end)

			local SyncInfoStyle
			if hasDesc then
				local infoBtn = New("TextButton", {
					Parent = headerRow,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -28, 0.5, 0),
					Size = UDim2.fromOffset(24, 24),
					BackgroundColor3 = T.RowBG,
					BackgroundTransparency = 1,
					Text = "",
					ZIndex = 8,
				})
				Corner(infoBtn, 6)
				local infoIcon = Icon(infoBtn, "info", 14, nil, {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					ZIndex = 9,
				})

				local infoBanner = New("Frame", {
					Parent = bodyHolder,
					LayoutOrder = 1,
					Size = UDim2.new(1, 0, 0, 34),
					BackgroundColor3 = T.RowBG,
					Visible = cardEntry.InfoShown,
					ZIndex = 8,
				})
				Corner(infoBanner, 8)
				Stroke(infoBanner, "RowBorder", 0, 1)

				local dot = New("Frame", {
					Parent = infoBanner,
					Position = UDim2.fromOffset(12, 14),
					Size = UDim2.fromOffset(6, 6),
					BackgroundColor3 = T.Accent,
					ZIndex = 9,
				})
				Corner(dot, 3)

				local descText = New("TextLabel", {
					Parent = infoBanner,
					Position = UDim2.fromOffset(26, 9),
					Size = UDim2.new(1, -36, 0, 16),
					BackgroundTransparency = 1,
					Text = cardDesc,
					FontFace = Fonts.Regular,
					TextSize = 12,
					TextColor3 = T.TextSub,
					TextWrapped = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Top,
					ZIndex = 9,
				})

				local function FitBannerHeight()
					if not descText.Parent then
						return
					end
					local w = math.max(80, descText.AbsoluteSize.X)
					local ok, bounds = pcall(function()
						return TextService:GetTextBoundsAsync(New("GetTextBoundsParams", {
							Text = cardDesc,
							Font = Fonts.Regular,
							Size = 12,
							Width = w,
						}))
					end)
					local h = math.max(16, (ok and bounds and math.ceil(bounds.Y)) or math.ceil(descText.TextBounds.Y))
					descText.Size = UDim2.new(1, -36, 0, h)
					infoBanner.Size = UDim2.new(1, 0, 0, h + 18)
				end
				descText:GetPropertyChangedSignal("AbsoluteSize"):Connect(FitBannerHeight)
				task.defer(FitBannerHeight)

				SyncInfoStyle = function()
					infoBanner.Visible = cardEntry.InfoShown
					infoBanner.BackgroundColor3 = T.RowBG
					dot.BackgroundColor3 = T.Accent
					descText.TextColor3 = T.TextSub
					infoBtn.BackgroundColor3 = T.AccentTint
					infoBtn.BackgroundTransparency = cardEntry.InfoShown and 0 or 1
					infoIcon.ImageColor3 = cardEntry.InfoShown and T.Accent or T.TextSub
					if cardEntry.InfoShown then
						task.defer(FitBannerHeight)
					end
				end
				SyncInfoStyle()

				infoBtn.MouseEnter:Connect(function()
					if not cardEntry.InfoShown then
						Tween(infoIcon, 0.12, { ImageColor3 = T.TextMain })
					end
				end)
				infoBtn.MouseLeave:Connect(function()
					if not cardEntry.InfoShown then
						Tween(infoIcon, 0.12, { ImageColor3 = T.TextSub })
					end
				end)
				infoBtn.MouseButton1Click:Connect(function()
					if cardEntry.Collapsed then
						cardEntry.Collapsed = false
						bodyHolder.Visible = true
						Tween(foldIcon, 0.16, { Rotation = 0 })
					end
					cardEntry.InfoShown = not cardEntry.InfoShown
					SyncInfoStyle()
				end)
			end

			OnTheme(function()
				if card.Parent then
					iconBadge.BackgroundColor3 = T.RowBG
					titleLabel.TextColor3 = T.TextMain
					if SyncInfoStyle then
						SyncInfoStyle()
					end
				end
			end)

			if state.CurrentTab == tabName then
				LayoutPageColumns(pageData)
			end

			local sectionAPI = { Frame = card }
			local itemOrder = 10

			function sectionAPI:AddToggle(o)
				o = o or {}
				itemOrder = itemOrder + 1
				local lblName = tostring(o.Name or "Enabled")
				local val = (o.Default == true)
				local flagId = o.Flag or (tabName .. "/" .. cardTitle .. "/" .. lblName)

				local row = New("Frame", {
					Parent = bodyHolder,
					LayoutOrder = itemOrder,
					Size = UDim2.new(1, 0, 0, 42),
					BackgroundColor3 = T.RowBG,
					ZIndex = 8,
				})
				Corner(row, 9)
				Stroke(row, "RowBorder", 0, 1)

				local lbl = New("TextLabel", {
					Parent = row,
					Position = UDim2.fromOffset(14, 0),
					Size = UDim2.new(1, -126, 1, 0),
					BackgroundTransparency = 1,
					Text = lblName,
					FontFace = Fonts.Medium,
					TextSize = 13,
					TextColor3 = T.TextMain,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 9,
				})

				local switchTrack = New("TextButton", {
					Parent = row,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -66, 0.5, 0),
					Size = UDim2.fromOffset(38, 20),
					BackgroundColor3 = T.PillBG,
					Text = "",
					ZIndex = 9,
				})
				Corner(switchTrack, 10)

				local knob = New("Frame", {
					Parent = switchTrack,
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 3, 0.5, 0),
					Size = UDim2.fromOffset(14, 14),
					BackgroundColor3 = T.Knob,
					ZIndex = 10,
				})
				Corner(knob, 7)

				local function SetValue(nextVal, silent)
					val = (nextVal == true)
					Tween(switchTrack, 0.16, {
						BackgroundColor3 = val and T.AccentStrong or T.PillBG,
					})
					Tween(knob, 0.16, {
						Position = val and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
					}, Enum.EasingStyle.Quint)
					if not silent and type(o.Callback) == "function" then
						task.spawn(o.Callback, val)
					end
				end

				switchTrack.MouseButton1Click:Connect(function()
					SetValue(not val)
				end)

				local kbPill, kbRecord = MakeKeybindPill(row, UDim2.fromOffset(48, 24), o.Keybind, function()
					SetValue(not val)
				end)
				state.AutoSave.Register(flagId .. "/keybind", {Get=function() return kbRecord.Key end,Set=function(key) kbRecord.Key=key; kbPill.Text=ShortKeyName(key) end}, o.Flag ~= nil)
				kbPill.AnchorPoint = Vector2.new(1, 0.5)
				kbPill.Position = UDim2.new(1, -10, 0.5, 0)

				OnTheme(function()
					if row.Parent then
						row.BackgroundColor3 = T.RowBG
						lbl.TextColor3 = T.TextMain
						knob.BackgroundColor3 = T.Knob
						switchTrack.BackgroundColor3 = val and T.AccentStrong or T.PillBG
					end
				end)

				SetValue(val, true)
				local ctrl = {
					Get = function() return val end,
					Set = SetValue,
				}
				state.AutoSave.Register(flagId, ctrl, o.Flag ~= nil)
				table.insert(state.ToggleRecords, { Get = ctrl.Get, Card = cardTitle })
				return ctrl
			end

			function sectionAPI:AddDropdown(o)
				o = o or {}
				itemOrder = itemOrder + 1
				local lblName = tostring(o.Name or "Mode")
				local list = o.Options or o.Values or { "Default" }
				local val = o.Default or list[1] or ""
				local flagId = o.Flag or (tabName .. "/" .. cardTitle .. "/" .. lblName)

				local row = New("Frame", {
					Parent = bodyHolder,
					LayoutOrder = itemOrder,
					Size = UDim2.new(1, 0, 0, 42),
					BackgroundColor3 = T.RowBG,
					ZIndex = 8,
				})
				Corner(row, 9)
				Stroke(row, "RowBorder", 0, 1)

				local lbl = New("TextLabel", {
					Parent = row,
					Position = UDim2.fromOffset(14, 0),
					Size = UDim2.new(0.46, -14, 1, 0),
					BackgroundTransparency = 1,
					Text = lblName,
					FontFace = Fonts.Medium,
					TextSize = 13,
					TextColor3 = T.TextMain,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 9,
				})

				local trigger = New("TextButton", {
					Parent = row,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -66, 0.5, 0),
					Size = UDim2.new(0.48, -10, 0, 26),
					BackgroundTransparency = 1,
					Text = "",
					ZIndex = 9,
				})

				local chev = Icon(trigger, "chevron-down", 13, "Accent", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					ZIndex = 10,
				})

				local valText = New("TextLabel", {
					Parent = trigger,
					Size = UDim2.new(1, -18, 1, 0),
					BackgroundTransparency = 1,
					Text = tostring(val),
					FontFace = Fonts.Medium,
					TextSize = 12,
					TextColor3 = T.TextSub,
					TextXAlignment = Enum.TextXAlignment.Right,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 10,
				})

				local function SetValue(nextVal, silent)
					val = nextVal
					valText.Text = tostring(val)
					if not silent and type(o.Callback) == "function" then
						task.spawn(o.Callback, val)
					end
				end

				trigger.MouseEnter:Connect(function()
					Tween(valText, 0.1, { TextColor3 = T.TextMain })
				end)
				trigger.MouseLeave:Connect(function()
					Tween(valText, 0.1, { TextColor3 = T.TextSub })
				end)

				trigger.MouseButton1Click:Connect(function()
					Tween(chev, 0.14, { Rotation = 180 })
					ShowDropdownMenu(row, list, val, function(picked)
						SetValue(picked)
					end, 66)
					if OpenDropdown then
						OpenDropdown.OnClose = function()
							Tween(chev, 0.14, { Rotation = 0 })
						end
					else
						Tween(chev, 0.14, { Rotation = 0 })
					end
				end)

				local kbPill = MakeKeybindPill(row, UDim2.fromOffset(48, 24), o.Keybind, function()
					if #list == 0 then
						return
					end
					local idx = table.find(list, val) or 0
					SetValue(list[(idx % #list) + 1])
				end)
				kbPill.AnchorPoint = Vector2.new(1, 0.5)
				kbPill.Position = UDim2.new(1, -10, 0.5, 0)

				OnTheme(function()
					if row.Parent then
						row.BackgroundColor3 = T.RowBG
						lbl.TextColor3 = T.TextMain
						valText.TextColor3 = T.TextSub
					end
				end)

				SetValue(val, true)
				local ctrl = {
					Get = function() return val end,
					Set = SetValue,
				}
				state.AutoSave.Register(flagId, ctrl, o.Flag ~= nil)
				return ctrl
			end

			function sectionAPI:AddSlider(o)
				o = o or {}
				itemOrder = itemOrder + 1
				local lblName = tostring(o.Name or "Slider")
				local minV = tonumber(o.Min) or 0
				local maxV = tonumber(o.Max) or 100
				local stepV = tonumber(o.Increment) or 0.01
				local suffix = tostring(o.Suffix or "")
				local val = math.clamp(tonumber(o.Default) or minV, minV, maxV)
				local flagId = o.Flag or (tabName .. "/" .. cardTitle .. "/" .. lblName)

				local row = New("Frame", {
					Parent = bodyHolder,
					LayoutOrder = itemOrder,
					Size = UDim2.new(1, 0, 0, 84),
					BackgroundColor3 = T.RowBG,
					ZIndex = 8,
				})
				Corner(row, 9)
				Stroke(row, "RowBorder", 0, 1)

				local lbl = New("TextLabel", {
					Parent = row,
					Position = UDim2.fromOffset(14, 9),
					Size = UDim2.new(0.58, -14, 0, 16),
					BackgroundTransparency = 1,
					Text = lblName,
					FontFace = Fonts.Medium,
					TextSize = 13,
					TextColor3 = T.TextMain,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 9,
				})

				local valLbl = New("TextLabel", {
					Parent = row,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -14, 0, 9),
					Size = UDim2.new(0.42, -14, 0, 16),
					BackgroundTransparency = 1,
					Text = "",
					FontFace = Fonts.Medium,
					TextSize = 12,
					TextColor3 = T.TextSub,
					TextXAlignment = Enum.TextXAlignment.Right,
					ZIndex = 9,
				})

				local trackHit = New("TextButton", {
					Parent = row,
					Position = UDim2.fromOffset(14, 29),
					Size = UDim2.new(1, -28, 0, 16),
					BackgroundTransparency = 1,
					Text = "",
					ZIndex = 9,
				})
				local trackBg = New("Frame", {
					Parent = trackHit,
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 0, 0.5, 0),
					Size = UDim2.new(1, 0, 0, 5),
					BackgroundColor3 = T.PillBG,
					ZIndex = 9,
				})
				Corner(trackBg, 3)

				local trackFill = New("Frame", {
					Parent = trackBg,
					Size = UDim2.new(0, 0, 1, 0),
					BackgroundColor3 = Color3.new(1, 1, 1),
					ZIndex = 10,
				})
				Corner(trackFill, 3)

				local fillGradient = New("UIGradient", {
					Parent = trackFill,
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, T.Accent2),
						ColorSequenceKeypoint.new(1, T.Accent),
					}),
				})

				local THUMB_D = 12
				local thumb = New("Frame", {
					Parent = trackBg,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0, THUMB_D * 0.5, 0.5, 0),
					Size = UDim2.fromOffset(THUMB_D, THUMB_D),
					BackgroundColor3 = T.Knob,
					ZIndex = 11,
				})
				Corner(thumb, THUMB_D * 0.5)

				local fineBar = New("Frame", {
					Parent = row,
					Position = UDim2.fromOffset(14, 51),
					Size = UDim2.new(1, -28, 0, 24),
					BackgroundTransparency = 1,
					ZIndex = 9,
				})

				local minusBtn = New("TextButton", {
					Parent = fineBar,
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 0, 0.5, 0),
					Size = UDim2.fromOffset(16, 24),
					BackgroundTransparency = 1,
					Text = "",
					ZIndex = 10,
				})
				local minusIcon = Icon(minusBtn, "minus", 11, "TextSub", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					ZIndex = 11,
				})

				local plusBtn = New("TextButton", {
					Parent = fineBar,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(16, 24),
					BackgroundTransparency = 1,
					Text = "",
					ZIndex = 10,
				})
				local plusIcon = Icon(plusBtn, "plus", 11, "TextSub", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					ZIndex = 11,
				})

				local pillsContainer = New("Frame", {
					Parent = fineBar,
					Position = UDim2.fromOffset(22, 0),
					Size = UDim2.new(1, -44, 1, 0),
					BackgroundTransparency = 1,
					ZIndex = 10,
				})
				New("UIListLayout", {
					Parent = pillsContainer,
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, 6),
				})

				local SetValue

				local decKb = MakeKeybindPill(pillsContainer, UDim2.new(1 / 3, -4, 1, 0), nil, function()
					SetValue(val - stepV)
				end)
				decKb.LayoutOrder = 1

				local stepInput = New("TextBox", {
					Parent = pillsContainer,
					LayoutOrder = 2,
					Size = UDim2.new(1 / 3, -4, 1, 0),
					BackgroundColor3 = T.PillBG,
					Text = tostring(stepV),
					FontFace = Fonts.Medium,
					TextSize = 11,
					TextColor3 = T.TextMain,
					ZIndex = 10,
				})
				Corner(stepInput, 6)
				Stroke(stepInput, "Border", 0.25, 1)

				local incKb = MakeKeybindPill(pillsContainer, UDim2.new(1 / 3, -4, 1, 0), nil, function()
					SetValue(val + stepV)
				end)
				incKb.LayoutOrder = 3

				SetValue = function(nextVal, silent)
					val = math.clamp(RoundToStep(tonumber(nextVal) or minV, stepV), minV, maxV)
					local alpha = (maxV > minV) and ((val - minV) / (maxV - minV)) or 0
					local thumbOff = (0.5 - alpha) * THUMB_D
					trackFill.Size = UDim2.new(alpha, math.max(0, thumbOff), 1, 0)
					thumb.Position = UDim2.new(alpha, thumbOff, 0.5, 0)
					local numStr = FormatStepValue(val, stepV)
					valLbl.Text = (suffix ~= "" and (numStr .. " " .. suffix) or numStr)
					if not silent and type(o.Callback) == "function" then
						task.spawn(o.Callback, val)
					end
				end

				minusBtn.MouseEnter:Connect(function() Tween(minusIcon, 0.1, { ImageColor3 = T.TextMain }) end)
				minusBtn.MouseLeave:Connect(function() Tween(minusIcon, 0.1, { ImageColor3 = T.TextSub }) end)
				plusBtn.MouseEnter:Connect(function() Tween(plusIcon, 0.1, { ImageColor3 = T.TextMain }) end)
				plusBtn.MouseLeave:Connect(function() Tween(plusIcon, 0.1, { ImageColor3 = T.TextSub }) end)

				minusBtn.MouseButton1Click:Connect(function()
					SetValue(val - stepV)
				end)
				plusBtn.MouseButton1Click:Connect(function()
					SetValue(val + stepV)
				end)

				stepInput.FocusLost:Connect(function()
					local n = tonumber(stepInput.Text)
					if n and n > 0 then
						stepV = n
					else
						stepInput.Text = tostring(stepV)
					end
				end)

				local draggingSlider = false
				local function SlideAt(screenX)
					local left = trackBg.AbsolutePosition.X
					local width = math.max(1, trackBg.AbsoluteSize.X)
					local t = math.clamp((screenX - left) / width, 0, 1)
					SetValue(minV + (maxV - minV) * t)
				end

				trackHit.InputBegan:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						draggingSlider = true
						SlideAt(input.Position.X)
						local releaseConn
						releaseConn = input.Changed:Connect(function()
							if input.UserInputState == Enum.UserInputState.End then
								draggingSlider = false
								releaseConn:Disconnect()
							end
						end)
					end
				end)
				Track(UserInputService.InputChanged:Connect(function(input)
					if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						SlideAt(input.Position.X)
					end
				end))

				OnTheme(function()
					if row.Parent then
						row.BackgroundColor3 = T.RowBG
						lbl.TextColor3 = T.TextMain
						valLbl.TextColor3 = T.TextSub
						trackBg.BackgroundColor3 = T.PillBG
						thumb.BackgroundColor3 = T.Knob
						stepInput.BackgroundColor3 = T.PillBG
						stepInput.TextColor3 = T.TextMain
						fillGradient.Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, T.Accent2),
							ColorSequenceKeypoint.new(1, T.Accent),
						})
					end
				end)

				SetValue(val, true)
				local ctrl = {
					Get = function() return val end,
					Set = SetValue,
				}
				state.AutoSave.Register(flagId, ctrl, o.Flag ~= nil)
				return ctrl
			end

			function sectionAPI:AddButton(o)
				o = o or {}
				itemOrder = itemOrder + 1
				local primary = (o.Emphasized == true)
				local btn = New("TextButton", {
					Parent = bodyHolder,
					LayoutOrder = itemOrder,
					Size = UDim2.new(1, 0, 0, 36),
					BackgroundColor3 = primary and T.AccentTint or T.RowBG,
					Text = tostring(o.Name or "Action"),
					FontFace = Fonts.SemiBold,
					TextSize = 12,
					TextColor3 = primary and T.Accent or T.TextMain,
					ZIndex = 8,
				})
				Corner(btn, 8)
				Stroke(btn, primary and "Accent" or "RowBorder", primary and 0.35 or 0, 1)

				btn.MouseEnter:Connect(function()
					Tween(btn, 0.12, { BackgroundColor3 = primary and T.AccentStrong or T.RowHoverBG, TextColor3 = primary and T.OnAccent or T.TextMain })
				end)
				btn.MouseLeave:Connect(function()
					Tween(btn, 0.12, { BackgroundColor3 = primary and T.AccentTint or T.RowBG, TextColor3 = primary and T.Accent or T.TextMain })
				end)
				btn.MouseButton1Click:Connect(function()
					if type(o.Callback) == "function" then
						task.spawn(o.Callback)
					end
				end)

				OnTheme(function()
					if btn.Parent then
						btn.BackgroundColor3 = primary and T.AccentTint or T.RowBG
						btn.TextColor3 = primary and T.Accent or T.TextMain
					end
				end)
				return btn
			end

			function sectionAPI:AddTextbox(o)
				o = o or {}
				itemOrder = itemOrder + 1
				local lblName = tostring(o.Name or "Input")
				local val = tostring(o.Default or "")
				local flagId = o.Flag or (tabName .. "/" .. cardTitle .. "/" .. lblName)

				local row = New("Frame", {
					Parent = bodyHolder,
					LayoutOrder = itemOrder,
					Size = UDim2.new(1, 0, 0, 42),
					BackgroundColor3 = T.RowBG,
					ZIndex = 8,
				})
				Corner(row, 9)
				Stroke(row, "RowBorder", 0, 1)

				local lbl = New("TextLabel", {
					Parent = row,
					Position = UDim2.fromOffset(14, 0),
					Size = UDim2.new(0.45, -14, 1, 0),
					BackgroundTransparency = 1,
					Text = lblName,
					FontFace = Fonts.Medium,
					TextSize = 13,
					TextColor3 = T.TextMain,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 9,
				})

				local inputBox = New("TextBox", {
					Parent = row,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -10, 0.5, 0),
					Size = UDim2.new(0.5, 0, 0, 26),
					BackgroundColor3 = T.PillBG,
					PlaceholderText = tostring(o.Placeholder or "Enter..."),
					PlaceholderColor3 = T.TextDim,
					Text = val,
					FontFace = Fonts.Regular,
					TextSize = 12,
					TextColor3 = T.TextMain,
					ZIndex = 9,
				})
				Corner(inputBox, 6)
				Stroke(inputBox, "Border", 0.25, 1)
				Pad(inputBox, 0, 8, 0, 8)

				local function SetValue(nextVal, silent)
					val = tostring(nextVal or "")
					inputBox.Text = val
					if not silent and type(o.Callback) == "function" then
						task.spawn(o.Callback, val)
					end
				end

				inputBox.FocusLost:Connect(function()
					SetValue(inputBox.Text)
				end)

				OnTheme(function()
					if row.Parent then
						row.BackgroundColor3 = T.RowBG
						lbl.TextColor3 = T.TextMain
						inputBox.BackgroundColor3 = T.PillBG
						inputBox.TextColor3 = T.TextMain
						inputBox.PlaceholderColor3 = T.TextDim
					end
				end)

				local ctrl = { Get = function() return val end, Set = SetValue }
				state.AutoSave.Register(flagId, ctrl, o.Flag ~= nil)
				return ctrl
			end
			sectionAPI.AddInput = sectionAPI.AddTextbox

			function sectionAPI:AddKeybind(o)
				o = o or {}
				itemOrder = itemOrder + 1
				local lblName = tostring(o.Name or "Keybind")
				local row = New("Frame", {
					Parent = bodyHolder,
					LayoutOrder = itemOrder,
					Size = UDim2.new(1, 0, 0, 42),
					BackgroundColor3 = T.RowBG,
					ZIndex = 8,
				})
				Corner(row, 9)
				Stroke(row, "RowBorder", 0, 1)

				local lbl = New("TextLabel", {
					Parent = row,
					Position = UDim2.fromOffset(14, 0),
					Size = UDim2.new(1, -80, 1, 0),
					BackgroundTransparency = 1,
					Text = lblName,
					FontFace = Fonts.Medium,
					TextSize = 13,
					TextColor3 = T.TextMain,
					TextXAlignment = Enum.TextXAlignment.Left,
					ZIndex = 9,
				})

				local pill, rec = MakeKeybindPill(row, UDim2.fromOffset(56, 24), o.Default, function()
					if type(o.Callback) == "function" then
						task.spawn(o.Callback, rec.Key)
					end
				end)
				pill.AnchorPoint = Vector2.new(1, 0.5)
				pill.Position = UDim2.new(1, -10, 0.5, 0)

				OnTheme(function()
					if row.Parent then
						row.BackgroundColor3 = T.RowBG
						lbl.TextColor3 = T.TextMain
					end
				end)

				local control = {
					Get = function() return rec.Key end,
					Set = function(k)
						rec.Key = k or Enum.KeyCode.Unknown
						pill.Text = ShortKeyName(rec.Key)
					end,
				}
				return state.AutoSave.Register(o.Flag or (tabName .. "/" .. cardTitle .. "/" .. tostring(o.Name or "Keybind")), control, o.Flag ~= nil)
			end

			return sectionAPI
		end
		tabObj.AddSection = tabObj.CreateSection

		function tabObj:Select()
			SelectTab(tabName)
		end

		ApplyTabAlignment()
		return tabObj
	end

	CreateHomeTab()
	ApplyTabAlignment()
	SelectTab("Home")

	function WindowAPI:CreateTab(opts)
		if type(opts) == "string" then
			opts = { Name = opts }
		end
		opts = opts or {}
		local tName = tostring(opts.Name or "Tab")
		if state.Tabs[tName] then
			return state.Tabs[tName]
		end
		return CreateTabInternal(tName, opts.Icon or tName, opts.Order or (#state.TabOrder + 1))
	end
	WindowAPI.AddTab = WindowAPI.CreateTab

	function WindowAPI:SelectTab(tabName)
		SelectTab(tabName)
	end

	function WindowAPI:SetIcons(customTable)
		if type(customTable) ~= "table" then
			return
		end
		for k, v in pairs(customTable) do
			state.CustomIcons[tostring(k):lower()] = v
		end
	end

	function WindowAPI:SetTheme(name)
		LoadPalette(name)
		ThemeSeg.Set(state.ThemeName)
		if HomeThemeBadgeRef then
			HomeThemeBadgeRef.Text = state.ThemeName
		end
		RefreshTheme()
		if state.CurrentTab then
			SelectTab(state.CurrentTab)
		end
	end

	function WindowAPI:Notify(title, message, duration, iconName)
		Notify(title, message, duration, iconName)
	end

	function WindowAPI:SetVisible(v)
		SetOpen(v)
	end



	state.Responsive = {}
	;(function()
		local viewportConnection
		local function refresh()
			if state.Destroyed or not Screen.Parent then return end
			local camera = workspace.CurrentCamera
			local viewport = camera and camera.ViewportSize or Screen.AbsoluteSize
			if viewport.X < 1 or viewport.Y < 1 then return end
			local touch = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
			pcall(function() touch = UserInputService.PreferredInput == Enum.PreferredInput.Touch end)
			local mobile = (touch and viewport.X < 1000) or viewport.X < 620
			state.Mobile = mobile
			local available = Vector2.new(math.max(1,viewport.X-32), math.max(1,viewport.Y-76))
			local scale = mobile and math.min(1,available.X/360,available.Y/340) or math.min(tonumber(options.Scale) or 1,available.X/state.WinWidth,available.Y/state.WinHeight)
			scale = math.max(.1,scale)
			if mobile then
				state.WinWidth = math.min(720, available.X/scale)
				state.WinHeight = math.min(780, available.Y/scale)
			else
				state.WinWidth = math.clamp(tonumber(options.Width) or 810, MIN_W, MAX_W)
				state.WinHeight = math.clamp(tonumber(options.Height) or 520, MIN_H, MAX_H)
				scale = math.min(tonumber(options.Scale) or 1,available.X/state.WinWidth,available.Y/state.WinHeight)
			end
			state.Scale = scale
			MainScale.Scale = scale
			Main.Size = UDim2.fromOffset(state.WinWidth,state.WinHeight)
			Main.Position = UDim2.fromScale(.5,.5)
			ResizeGrip.Visible = not mobile
			BrandPipe.Visible = not mobile
			HubTitleLabel.Visible = not mobile
			SettingsCard.Size = UDim2.fromOffset(math.min(338,state.WinWidth-24),math.min(464,state.WinHeight-24))
			ApplyTabAlignment()
			task.defer(function()
				if state.Destroyed then return end
				for _, tab in pairs(state.Tabs) do LayoutPageColumns(tab.Page) end
			end)
		end
		local function watchCamera()
			if viewportConnection then viewportConnection:Disconnect() end
			if workspace.CurrentCamera then viewportConnection = Track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refresh)) end
			refresh()
		end
		Track(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera))
		pcall(function() Track(UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(refresh)) end)
		Track(Screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(refresh))
		state.Responsive.Refresh = refresh
		watchCamera()
	end)()

	state.Winter = {Snowfall = state.AutoSave.Prefs.Snowfall ~= false and options.Snowfall ~= false, Reduced = state.AutoSave.Prefs.Reduced == true or options.ReducedMotion == true, Flakes = {}, Frost = setmetatable({}, {__mode = "k"}), Clock = 0, Accumulator = 0}
	;(function()
		local winter = state.Winter
		local random = Random.new(2417)
		local layer = New("Frame", {Parent = Main, Name = "WinterSnow", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ClipsDescendants = true, Active = false, ZIndex = 90})
		Corner(layer, 14)
		for i = 1, 22 do
			local size = random:NextInteger(10, 17)
			local dot = New("Frame", {Parent = layer, Size = UDim2.fromOffset(size,size), BackgroundTransparency = 1, Active = false, ZIndex = 90, Rotation = random:NextNumber(0,60)})
			local opacity = random:NextNumber(.4,.72)
			local function segment(x1,y1,x2,y2)
				local dx,dy=(x2-x1)*size,(y2-y1)*size
				local line=New("Frame",{Parent=dot,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale((x1+x2)/2,(y1+y2)/2),Size=UDim2.fromOffset(math.sqrt(dx*dx+dy*dy),1),Rotation=math.deg(math.atan2(dy,dx)),BackgroundColor3=Color3.fromRGB(225,247,255),BackgroundTransparency=opacity,Active=false,ZIndex=90})
				Corner(line,1)
			end
			for arm=0,5 do
				local angle=math.rad(arm*60-90)
				local ux,uy=math.cos(angle),math.sin(angle)
				segment(.5,.5,.5+ux*.43,.5+uy*.43)
				for _,side in ipairs({-1,1}) do
					segment(.5+ux*.27,.5+uy*.27,.5+ux*.12-uy*side*.14,.5+uy*.12+ux*side*.14)
				end
			end
			table.insert(winter.Flakes,{Node=dot,X=random:NextNumber(),Y=random:NextNumber(),Speed=random:NextNumber(.014,.032),Phase=random:NextNumber(0,6.28),Spin=random:NextNumber(-6,6)})
		end
		local function decorate(target)
			local nav = target:IsA("TextButton") and target.Name:sub(1,4) == "Tab_"
			local section = target:IsA("Frame") and target.Name:sub(1,5) == "Card_"
			if winter.Frost[target] or not (nav or section) then return end
			local host = target
			if section then
				for _, child in ipairs(target:GetChildren()) do
					if child:IsA("Frame") and child.LayoutOrder == 1 and child.Size.Y.Offset == 28 then host = child; break end
				end
				if host == target then return end
			end
			local rng = Random.new(#target.Name * 139 + (nav and 17 or 41))
			local frost = New("CanvasGroup", {Parent = host, Name = "WinterFrost", Position = section and UDim2.fromOffset(-13,-13) or UDim2.fromOffset(0,0), Size = section and UDim2.new(1,26,0,25) or UDim2.new(1,0,1,0), BackgroundTransparency = 1, GroupTransparency = .12, Active = false, ZIndex = host.ZIndex + 2})
			local function grain(x,y,w,h,alpha,color,rotation)
				local node = New("Frame", {Parent = frost, Position = UDim2.new(x[1],x[2],0,y), Size = UDim2.fromOffset(w,h), BackgroundColor3 = color, BackgroundTransparency = alpha, Rotation = rotation or 0, Active = false, ZIndex = frost.ZIndex})
				Corner(node,math.min(w,h)/2)
				return node
			end
			local snow = Color3.fromRGB(220,234,242)
			local ice = Color3.fromRGB(145,191,214)
			for _, right in ipairs({false,true}) do
				local edge=New("Frame",{Parent=frost,AnchorPoint=Vector2.new(right and 1 or 0,0),Position=UDim2.new(right and 1 or 0,right and -9 or 9,0,0),Size=UDim2.new(nav and .3 or .18,0,0,2),BackgroundColor3=snow,BackgroundTransparency=.24,Active=false,ZIndex=frost.ZIndex})
				Corner(edge,2)
				New("UIGradient",{Parent=edge,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.35,.1),NumberSequenceKeypoint.new(.7,.4),NumberSequenceKeypoint.new(1,1)})})
				for i=1,12 do
					local x=rng:NextNumber(5,25)
					local y=rng:NextNumber(3,15)
					local size=rng:NextNumber(.65,1.3)
					grain({right and 1 or 0,right and -x or x},y,size,size,math.clamp(.48+x/95+y/85,.6,.94),ice)
				end
			end
			frost.Visible = state.ThemeName == "Winter Mode"
			winter.Frost[target] = frost
			if nav then
				Track(target.MouseEnter:Connect(function() if state.ThemeName == "Winter Mode" and not winter.Reduced then Tween(frost,.22,{GroupTransparency=0}) end end))
				Track(target.MouseLeave:Connect(function() Tween(frost,.25,{GroupTransparency=.12}) end))
			end
		end
		for _, child in ipairs(Main:GetDescendants()) do decorate(child) end
		Track(Main.DescendantAdded:Connect(function(child) task.defer(function() if not state.Destroyed and child.Parent then decorate(child) end end) end))
		local function sync()
			layer.Visible = state.ThemeName == "Winter Mode" and winter.Snowfall and not winter.Reduced
			for _, frost in pairs(winter.Frost) do if frost.Parent then frost.Visible = state.ThemeName == "Winter Mode" end end
		end
		Track(Screen.Destroying:Connect(function()
			if not state.Destroyed then state.AutoSave.Flush() end
			state.Destroyed = true
			for _, connection in ipairs(state.Connections) do connection:Disconnect() end
		end))
		OnTheme(sync)
		winter.Sync = sync
		sync()
		Track(RunService.Heartbeat:Connect(function(dt)
			if state.Destroyed or not Screen.Parent then layer.Visible = false; return end
			if not state.Open or not Main.Visible or not layer.Visible then winter.Accumulator = 0; return end
			winter.Accumulator = winter.Accumulator + dt
			if winter.Accumulator < 1/30 then return end
			local step = math.min(winter.Accumulator, .08)
			winter.Accumulator = 0
			winter.Clock = winter.Clock + step
			for _, flake in ipairs(winter.Flakes) do
				flake.Y = (flake.Y + step * flake.Speed) % 1
				flake.Node.Rotation = (flake.Node.Rotation + step * flake.Spin) % 360
				flake.Node.Position = UDim2.fromScale((flake.X + math.sin(winter.Clock * .45 + flake.Phase) * .018) % 1, flake.Y)
			end
		end))
	end)()
	function WindowAPI:SetSnowfall(enabled)
		state.Winter.Snowfall = enabled == true
		state.Winter.Sync()
	end
	function WindowAPI:SetReducedMotion(enabled)
		state.Winter.Reduced = enabled == true
		if enabled then for button in pairs(state.Winter.Frost) do local scale = button:FindFirstChildOfClass("UIScale"); if scale then Tween(scale, 0, {Scale = 1}) end end end
		state.Winter.Sync()
	end

	function WindowAPI:Unload()
		if state.Destroyed then
			return
		end
		state.AutoSave.Flush()
		state.Destroyed = true
		CloseDropdown()
		for _, conn in ipairs(state.Connections) do
			pcall(function()
				conn:Disconnect()
			end)
		end
		if Screen and Screen.Parent then
			Screen:Destroy()
		end
	end
	WindowAPI.Destroy = WindowAPI.Unload
	function WindowAPI:SaveSession() return state.AutoSave.Flush() end
	Track(RunService.Heartbeat:Connect(function(dt)
		if state.Destroyed or not state.AutoSave.Enabled then return end
		state.AutoSave.Elapsed=state.AutoSave.Elapsed+dt
		if state.AutoSave.Elapsed >= .75 then state.AutoSave.Elapsed=0;state.AutoSave.Flush() end
	end))

	return WindowAPI
end

return MochiUI
