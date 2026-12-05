-- Mochi Hub · Atelier 2.0 | Detached panels edition
-- Complete visual rebuild on the supplied Mochi API. Local Zolar/Aether files are design references.

local __KZ_UI_ENV = _G
if type(getgenv) == "function" then
    local ok, environment = pcall(getgenv)
    if ok and type(environment) == "table" then
        __KZ_UI_ENV = environment
    end
end
local __KZ_UI_OPTIONS = (__KZ_UI_ENV and (__KZ_UI_ENV.__MOCHI_UI_OPTIONS or __KZ_UI_ENV.__KZ_UI_OPTIONS)) or {}
local __KZ_Cozy = {Preferences = {}, LogoGeneration = 0}
pcall(function()
    if __KZ_UI_ENV then __KZ_UI_ENV.__KZ_UI_OPTIONS = nil; __KZ_UI_ENV.__MOCHI_UI_OPTIONS = nil end
end)



do
if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")

q = q or {}
q.Flags = q.Flags or {}

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
    LocalPlayer = Players.LocalPlayer
end

local LOGO_FALLBACK = "" -- A text mark is used when custom images are unavailable.
local LOGO = LOGO_FALLBACK

local ASSET_ROOT = "MochiHub"
local ASSET_DIR = ASSET_ROOT .. "/Assets"
local LOGO_FILE = ASSET_DIR .. "/mochi-mark-v2.png"


local function EnsureAssetFolders()
    if typeof(makefolder) ~= "function" or typeof(isfolder) ~= "function" then return false end
    pcall(function()
        if not isfolder("MochiHub") then makefolder("MochiHub") end
        if not isfolder(ASSET_ROOT) then makefolder(ASSET_ROOT) end
        if not isfolder(ASSET_DIR) then makefolder(ASSET_DIR) end
        if not isfolder(ASSET_ROOT .. "/Configs") then makefolder(ASSET_ROOT .. "/Configs") end
    end)
    return true
end

local function Base64Decode(data)
    local b = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    data = tostring(data or ""):gsub("[^" .. b .. "=]", "")
    return (data:gsub(".", function(x)
        if x == "=" then return "" end
        local r, f = "", (b:find(x, 1, true) - 1)
        for i = 6, 1, -1 do
            r = r .. ((f % 2^i - f % 2^(i - 1) > 0 and "1") or "0")
        end
        return r
    end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
        if #x ~= 8 then return "" end
        local c = 0
        for i = 1, 8 do
            c = c + (x:sub(i, i) == "1" and 2^(8 - i) or 0)
        end
        return string.char(c)
    end))
end

local function ResolveCustomAsset(path)
    local loaders = {
        function() return getcustomasset(path) end,
        function() return getsynasset(path) end,
        function() return getcustomasset and getcustomasset(path) end,
        function()
            if syn and syn.getcustomasset then return syn.getcustomasset(path) end end,
        function()
            if crypt and crypt.base64 and readfile then

            end end,
    }
    for _, loader in ipairs(loaders) do
        local ok, result = pcall(loader)
        if ok and type(result) == "string" and result ~= "" then
            return result
        end
    end
    return nil
end

-- Public, unauthenticated fallback when GitHub's raw host fails. Existing local asset caching is unchanged.
function __KZ_Cozy.FetchRepositoryArt(rawURL, relativePath)
    local function Valid(body)
        return type(body)=="string" and #body>64 and #body<8*1024*1024
            and body:sub(1,8)==string.char(137,80,78,71,13,10,26,10)
    end
    local ok,body=pcall(function() return game:HttpGet(rawURL) end)
    if ok and Valid(body) then return body end
    local send
    for _,probe in ipairs({function()return request end,function()return http_request end,
        function()return syn and syn.request end,function()return http and http.request end}) do
        local available,candidate=pcall(probe)
        if available and type(candidate)=="function" then send=candidate;break end
    end
    if not send or type(relativePath)~="string" or not relativePath:match("^[%w%-%._/]+$") then return nil end
    local fetched,response=pcall(send,{
        Url="https://api.github.com/repos/mochiloader/ui-d/contents/"..relativePath,
        Method="GET",Headers={Accept="application/vnd.github.raw+json"},
    })
    if fetched and type(response)=="table" and tonumber(response.StatusCode)==200 and Valid(response.Body) then
        return response.Body
    end
    return nil
end

local function SaveAndLoadLogo()
    EnsureAssetFolders()

    if typeof(isfile) == "function" and isfile(LOGO_FILE) then
        local ok, asset = pcall(ResolveCustomAsset, LOGO_FILE)
        if ok and type(asset) == "string" and asset ~= "" then return asset end
    end

    if typeof(writefile) == "function" and game and game.HttpGet then
        local okDownload, body = pcall(function()
            return __KZ_Cozy.FetchRepositoryArt("https://raw.githubusercontent.com/mochiloader/ui-d/main/assets/mochi-mark-v2.png", "assets/mochi-mark-v2.png")
        end)
        if okDownload and type(body) == "string" and #body > 64 then
            pcall(writefile, LOGO_FILE, body)
        end
    end

    if typeof(isfile) == "function" and isfile(LOGO_FILE) then
        local ok, asset = pcall(ResolveCustomAsset, LOGO_FILE)
        if ok and type(asset) == "string" and asset ~= "" then return asset end
    end

    return LOGO_FALLBACK
end

-- Branding is prepared after the loading stage is visible.
if type(LOGO) ~= "string" or LOGO == "" then
    LOGO = LOGO_FALLBACK
end
local ICONS = {
    Home = "rbxassetid://7733960981",
    QB = "rbxassetid://6034227067",
    Catching = "rbxassetid://7733955740",
    Kicker = "rbxassetid://80008264726368",
    Player = "rbxassetid://7992557358",
    Physics = "rbxassetid://80072619653916",
    Visual = "rbxassetid://16369898431",
    Defense = "rbxassetid://98159911363596",
    Automatics = "rbxassetid://92629709486503",
    Trolling = "rbxassetid://76699723672654",
    Misc = "rbxassetid://127904742940104",
    World = "rbxassetid://7733954611",  -- globe-2 (earth)
    Settings = "rbxassetid://7734053495",
    Search = "rbxassetid://6031154871",
    Close = "rbxassetid://6031094678",
    Minimize = "rbxassetid://6031091004",
    Chevron = "rbxassetid://6031090990",
}

-- Provider names stay distinct so an icon name from one pack never silently becomes another.
do
    local system = {Entries = {}, Custom = {}, Atlas = "", Sources = {
        {Id = "lucide", Name = "Lucide", URL = "https://lucide.dev/icons/", Mode = "Bundled"},
        {Id = "heroicons", Name = "Heroicons", URL = "https://heroicons.com/", Mode = "Bundled"},
        {Id = "fontawesome", Name = "Font Awesome", URL = "https://fontawesome.com/icons/packs/classic", Mode = "Bundled free solid icons"},
        {Id = "iconsax", Name = "Iconsax", URL = "https://app.iconsax.io/", Mode = "Bundled sample via SVG Repo"},
        {Id = "svgrepo", Name = "SVG Repo", URL = "https://www.svgrepo.com/", Mode = "Import an asset"},
        {Id = "flaticon", Name = "Flaticon", URL = "https://www.flaticon.com/", Mode = "Import an asset"},
        {Id = "ff0l", Name = "ff0l's Icon Library", URL = "https://ff0l.github.io/ff0l-icon-library/", Mode = "Import an asset"},
    }}
    __KZ_Cozy.IconSystem = system
    system.Semantic = {home="house",main="house",qb="crosshair",catching="hand",catchingassist="hand",
        kicker="footprints",kicking="footprints",player="user-round",physics="atom",visual="eye",
        defense="shield",automatics="zap",trolling="cat",misc="boxes",world="globe",settings="settings-2",
        close="x",minimize="minus",chevron="chevron-right",paw="paw-print",scripts="code-xml",
        combat="swords",players="users",visuals="scan-eye",esp="scan-eye",movement="person-standing",
        teleport="navigation",config="sliders-horizontal",favorites="heart",active="activity",icons="palette"}
    function system.Key(name) return tostring(name or ""):lower():gsub("[%s_]", "-") end
    function system.Register(name, asset, offset, size)
        name = system.Key(name)
        assert(name:match("^[%w-]+:[%w-]+$"), "Use provider:icon-name, for example flaticon:flower")
        if type(asset) == "number" or (type(asset) == "string" and asset:match("^%d+$")) then asset = "rbxassetid://" .. tostring(asset) end
        assert(type(asset) == "string" and (asset:match("^rbxasset") or asset:match("^rbxthumb")), "Use an uploaded Roblox image ID or a custom asset URI")
        system.Custom[name] = {Image = asset, Offset = offset or Vector2.zero, Size = size or Vector2.zero}
        return name
    end
    function system.Resolve(name)
        local key = system.Key(name)
        local custom = system.Custom[key]
        if custom then return custom.Image, custom.Offset, custom.Size end
        if type(name) == "number" or key:match("^%d+$") then return "rbxassetid://" .. tostring(name), Vector2.zero, Vector2.zero end
        if key:match("^rbxasset") or key:match("^rbxthumb") then return name, Vector2.zero, Vector2.zero end
        if not key:find(":", 1, true) then key = "lucide:" .. (system.Semantic[key] or key) end
        local entry = system.Entries[key]
        if entry and system.Atlas ~= "" then return system.Atlas, entry.Offset, Vector2.new(64, 64) end
        return nil
    end
    function system.Apply(object, name)
        local asset, offset, size = system.Resolve(name)
        if not asset then return false end
        object.Image, object.ImageRectOffset, object.ImageRectSize = asset, offset, size
        return true
    end
    function system.List(provider, query)
        local result = {}
        provider, query = system.Key(provider), system.Key(query)
        for name in pairs(system.Entries) do
            if (provider == "" or name:sub(1, #provider + 1) == provider .. ":") and (query == "" or name:find(query, 1, true)) then table.insert(result, name) end
        end
        for name in pairs(system.Custom) do
            if not system.Entries[name] and (provider == "" or name:sub(1, #provider + 1) == provider .. ":") and (query == "" or name:find(query, 1, true)) then table.insert(result, name) end
        end
        table.sort(result)
        return result
    end
    -- Atlas data is embedded below during the build. No SVG parsing or remote Lua is executed.
    system.Embedded = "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"
    system.Entries["lucide:house"] = {Offset = Vector2.new(0, 0)}
    system.Entries["lucide:crosshair"] = {Offset = Vector2.new(64, 0)}
    system.Entries["lucide:hand"] = {Offset = Vector2.new(128, 0)}
    system.Entries["lucide:footprints"] = {Offset = Vector2.new(192, 0)}
    system.Entries["lucide:user-round"] = {Offset = Vector2.new(256, 0)}
    system.Entries["lucide:atom"] = {Offset = Vector2.new(320, 0)}
    system.Entries["lucide:eye"] = {Offset = Vector2.new(384, 0)}
    system.Entries["lucide:shield"] = {Offset = Vector2.new(448, 0)}
    system.Entries["lucide:zap"] = {Offset = Vector2.new(0, 64)}
    system.Entries["lucide:cat"] = {Offset = Vector2.new(64, 64)}
    system.Entries["lucide:boxes"] = {Offset = Vector2.new(128, 64)}
    system.Entries["lucide:globe"] = {Offset = Vector2.new(192, 64)}
    system.Entries["lucide:settings-2"] = {Offset = Vector2.new(256, 64)}
    system.Entries["lucide:search"] = {Offset = Vector2.new(320, 64)}
    system.Entries["lucide:x"] = {Offset = Vector2.new(384, 64)}
    system.Entries["lucide:minus"] = {Offset = Vector2.new(448, 64)}
    system.Entries["lucide:chevron-right"] = {Offset = Vector2.new(0, 128)}
    system.Entries["lucide:paw-print"] = {Offset = Vector2.new(64, 128)}
    system.Entries["lucide:code-xml"] = {Offset = Vector2.new(128, 128)}
    system.Entries["lucide:swords"] = {Offset = Vector2.new(192, 128)}
    system.Entries["lucide:users"] = {Offset = Vector2.new(256, 128)}
    system.Entries["lucide:scan-eye"] = {Offset = Vector2.new(320, 128)}
    system.Entries["lucide:person-standing"] = {Offset = Vector2.new(384, 128)}
    system.Entries["lucide:navigation"] = {Offset = Vector2.new(448, 128)}
    system.Entries["lucide:sliders-horizontal"] = {Offset = Vector2.new(0, 192)}
    system.Entries["lucide:info"] = {Offset = Vector2.new(64, 192)}
    system.Entries["lucide:heart"] = {Offset = Vector2.new(128, 192)}
    system.Entries["lucide:activity"] = {Offset = Vector2.new(192, 192)}
    system.Entries["lucide:palette"] = {Offset = Vector2.new(256, 192)}
    system.Entries["lucide:chevron-down"] = {Offset = Vector2.new(320, 192)}
    system.Entries["lucide:panel-left"] = {Offset = Vector2.new(384, 192)}
    system.Entries["lucide:pin"] = {Offset = Vector2.new(448, 192)}
    system.Entries["lucide:rotate-ccw"] = {Offset = Vector2.new(0, 256)}
    system.Entries["lucide:check"] = {Offset = Vector2.new(64, 256)}
    system.Entries["lucide:bell"] = {Offset = Vector2.new(128, 256)}
    system.Entries["lucide:sparkles"] = {Offset = Vector2.new(192, 256)}
    system.Entries["lucide:layers"] = {Offset = Vector2.new(256, 256)}
    system.Entries["lucide:layout-grid"] = {Offset = Vector2.new(320, 256)}
    system.Entries["lucide:keyboard"] = {Offset = Vector2.new(384, 256)}
    system.Entries["lucide:copy"] = {Offset = Vector2.new(448, 256)}
    system.Entries["lucide:external-link"] = {Offset = Vector2.new(0, 320)}
    system.Entries["lucide:sun"] = {Offset = Vector2.new(64, 320)}
    system.Entries["lucide:moon"] = {Offset = Vector2.new(128, 320)}
    system.Entries["heroicons:squares-2x2"] = {Offset = Vector2.new(192, 320)}
    system.Entries["heroicons:adjustments-horizontal"] = {Offset = Vector2.new(256, 320)}
    system.Entries["heroicons:swatch"] = {Offset = Vector2.new(320, 320)}
    system.Entries["heroicons:bookmark"] = {Offset = Vector2.new(384, 320)}
    system.Entries["heroicons:command-line"] = {Offset = Vector2.new(448, 320)}
    system.Entries["heroicons:cursor-arrow-rays"] = {Offset = Vector2.new(0, 384)}
    system.Entries["fontawesome:heart"] = {Offset = Vector2.new(64, 384)}
    system.Entries["fontawesome:star"] = {Offset = Vector2.new(128, 384)}
    system.Entries["fontawesome:gear"] = {Offset = Vector2.new(192, 384)}
    system.Entries["fontawesome:wand-magic-sparkles"] = {Offset = Vector2.new(256, 384)}
    system.Entries["fontawesome:layer-group"] = {Offset = Vector2.new(320, 384)}
    system.Entries["fontawesome:bolt"] = {Offset = Vector2.new(384, 384)}
    system.Entries["iconsax:flash-1"] = {Offset = Vector2.new(448, 384)}
    system.Atlas = tostring(__KZ_UI_OPTIONS.IconAtlas or "")
    if system.Atlas == "" and type(writefile) == "function" then
        local ok, asset = pcall(function()
            EnsureAssetFolders()
            local file = ASSET_DIR .. "/atelier-icons-v1.png"
            if type(isfile) ~= "function" or not isfile(file) then writefile(file, Base64Decode(system.Embedded)) end
            return ResolveCustomAsset(file)
        end)
        if ok and type(asset) == "string" then system.Atlas = asset end
    end
    system.Embedded = nil
end

local Themes = {
    ["Soft Kitty"] = {
        MainBG = Color3.fromRGB(255, 248, 252), SidebarBG = Color3.fromRGB(255, 228, 240),
        TopbarBG = Color3.fromRGB(255, 244, 249), SectionBG = Color3.fromRGB(255, 244, 249),
        SectionHeaderBG = Color3.fromRGB(255, 228, 240), ElementBG = Color3.fromRGB(255, 244, 249),
        ElementHoverBG = Color3.fromRGB(248, 187, 213), Accent = Color3.fromRGB(232, 140, 183),
        TextMain = Color3.fromRGB(33, 27, 35), TextSub = Color3.fromRGB(112, 70, 91),
        Border = Color3.fromRGB(232, 140, 183), ControlBG = Color3.fromRGB(255, 228, 240),
        Accent2 = Color3.fromRGB(248, 187, 213), Accent3 = Color3.fromRGB(190, 91, 137),
        GlassTransparency = .72, RowTransparency = .88, ArtTransparency = .02,
    },
    ["Moonlit Mochi"] = {
        MainBG = Color3.fromRGB(33, 27, 35), SidebarBG = Color3.fromRGB(43, 33, 44),
        TopbarBG = Color3.fromRGB(54, 39, 53), SectionBG = Color3.fromRGB(54, 39, 53),
        SectionHeaderBG = Color3.fromRGB(43, 33, 44), ElementBG = Color3.fromRGB(54, 39, 53),
        ElementHoverBG = Color3.fromRGB(73, 46, 66), Accent = Color3.fromRGB(232, 140, 183),
        TextMain = Color3.fromRGB(255, 248, 252), TextSub = Color3.fromRGB(224, 178, 203),
        Border = Color3.fromRGB(232, 140, 183), ControlBG = Color3.fromRGB(43, 33, 44),
        Accent2 = Color3.fromRGB(248, 187, 213), Accent3 = Color3.fromRGB(190, 91, 137),
        GlassTransparency = .32, RowTransparency = .62, ArtTransparency = .12,
    },
}

-- Atelier palettes: clear surfaces, soft blush accents and readable controls.
do
    local light, dark = Themes["Soft Kitty"], Themes["Moonlit Mochi"]
    light.MainBG = Color3.fromRGB(255, 247, 250)
    light.SidebarBG = Color3.fromRGB(255, 245, 249)
    light.TopbarBG = Color3.fromRGB(255, 247, 250)
    light.SectionBG = Color3.fromRGB(255, 247, 250)
    light.ElementBG = Color3.fromRGB(247, 232, 240)
    light.ElementHoverBG = Color3.fromRGB(241, 215, 229)
    light.ControlBG = Color3.fromRGB(241, 225, 235)
    light.TextMain = Color3.fromRGB(47, 36, 48)
    light.TextSub = Color3.fromRGB(113, 91, 109)
    light.Border = Color3.fromRGB(218, 190, 208)
    light.Accent = Color3.fromRGB(176, 90, 133)
    light.Accent2 = Color3.fromRGB(218, 150, 185)
    light.Accent3 = Color3.fromRGB(153, 90, 145)
    dark.MainBG = Color3.fromRGB(24, 22, 31)
    dark.SidebarBG = Color3.fromRGB(30, 27, 37)
    dark.TopbarBG = Color3.fromRGB(30, 27, 37)
    dark.SectionBG = Color3.fromRGB(30, 27, 37)
    dark.ElementBG = Color3.fromRGB(39, 35, 47)
    dark.ElementHoverBG = Color3.fromRGB(52, 44, 61)
    dark.ControlBG = Color3.fromRGB(45, 39, 52)
    dark.TextMain = Color3.fromRGB(247, 237, 245)
    dark.TextSub = Color3.fromRGB(172, 155, 176)
    dark.Border = Color3.fromRGB(85, 67, 88)
    dark.Accent = Color3.fromRGB(235, 173, 201)
    dark.Accent2 = Color3.fromRGB(205, 178, 236)
    dark.Accent3 = Color3.fromRGB(190, 123, 163)
    for _, theme in pairs(Themes) do
        theme.SectionHeaderBG = theme.SectionBG
        theme.GlassTransparency, theme.RowTransparency, theme.ArtTransparency = .035, .38, .94
    end
end

-- Retired choices migrate to a real, visually distinct theme.
function __KZ_Cozy.ThemeName(value)
    if value == "Moonlit Mochi" or value == "Cherry Blossom" or value == "Midnight" then return "Moonlit Mochi" end
    if value == "Soft Kitty" then return "Soft Kitty" end
    return "Moonlit Mochi"
end

do
    local c = __KZ_Cozy
    c.PreferenceFile = ASSET_ROOT .. "/IntroPreferences-v2.json"
    pcall(function()
        if type(readfile) == "function" and type(isfile) == "function" then
            local preferencePath = isfile(c.PreferenceFile) and c.PreferenceFile or "KZScripts/Test UI/IntroPreferences-v2.json"
            if not isfile(preferencePath) then return end
            local value = game:GetService("HttpService"):JSONDecode(readfile(preferencePath))
            if type(value) == "table" then c.Preferences = value end
        end
    end)
    c.Reduced = __KZ_UI_OPTIONS.ReducedMotion == true or c.Preferences.ReducedMotion == true
    if __KZ_UI_OPTIONS.ReducedMotion == false then c.Reduced = false end
    -- The short loading sequence applies to first and repeat launches.
    c.Short = false
    function c.SavePreferences()
        if type(writefile) ~= "function" then return end
        EnsureAssetFolders()
        pcall(function() writefile(c.PreferenceFile, game:GetService("HttpService"):JSONEncode(c.Preferences)) end)
    end
end
local themeName = __KZ_Cozy.ThemeName(__KZ_UI_OPTIONS.Theme or __KZ_Cozy.Preferences.Theme)

local T = {}
for key, value in pairs(Themes[themeName]) do T[key] = value end

-- Visual theme artwork is kept separate from the UI layout so the existing
-- game modules only see the same public controls and adapter methods.
local ThemeArtFiles = {}
for name in pairs(Themes) do ThemeArtFiles[name] = "mochi-dreamscape-v1.png" end
local LoaderArtFile = "mochi-dreamscape-v1.png"

-- Public GitHub asset source. Missing artwork is downloaded once and then
-- reused from the executor cache on later launches.
local ThemeArtBaseURL = "https://raw.githubusercontent.com/mochiloader/ui-d/main/assets/"
local ThemeArtCacheDir = ASSET_DIR

local function DownloadThemeArt(fileName)
    if type(fileName) ~= "string" or typeof(writefile) ~= "function" then return nil end
    EnsureAssetFolders()
    local destination = ThemeArtCacheDir .. "/" .. fileName
    if typeof(isfile) == "function" and isfile(destination) then return destination end

    local ok, body = pcall(function()
        return __KZ_Cozy.FetchRepositoryArt(ThemeArtBaseURL .. fileName, "assets/" .. fileName)
    end)
    if not ok or type(body) ~= "string" or #body < 64 then return nil end

    local wrote = pcall(writefile, destination, body)
    if wrote and (typeof(isfile) ~= "function" or isfile(destination)) then
        return destination
    end
    return nil
end

-- Share theme colors
pcall(function()
    getgenv().__kzQBAccent = T.Accent
    getgenv().__kzQBAccent2 = T.Accent2
    getgenv().__kzQBAccent3 = T.Accent3
    if not getgenv().__kzQBBeamCustom then getgenv().__kzQBBeamColor = T.Accent end
    getgenv().__kzQBCardDecals = (themeName == "Soft Kitty") and nil or nil
    getgenv().__kzQBCardStyle = (themeName == "Soft Kitty") and {
        bg1 = Color3.fromRGB(255, 240, 246), bg2 = Color3.fromRGB(255, 224, 236),
        label = Color3.fromRGB(179, 110, 140), value = Color3.fromRGB(97, 42, 68),
    } or nil
end)
local themeBindings = {}
local connections = {}
local destroyed = false
local uiScaleFactor = 1
local notificationsEnabled = true
local sidebarHoverEnabled = false
local menuToggleKey = Enum.KeyCode.RightControl
local GetTargetScale
local SetSidebar
local __KZ_SectionControls = setmetatable({}, {__mode = "k"})

local function DetectExecutor()
    local probes = {
        function() if identifyexecutor then return identifyexecutor() end end,
        function() if getexecutorname then return getexecutorname() end end,
        function() if getexecutor then return getexecutor() end end,
        function() if syn and syn.getexecutor then return syn.getexecutor() end end,
    }
    for _, probe in ipairs(probes) do
        local ok, value = pcall(probe)
        if ok and value and tostring(value) ~= "" then
            return tostring(value)
        end
    end
    return "Unknown"
end

local executorName = DetectExecutor()

-- UI-local native typography; no downloaded font overrides.
do
    local f = {Fonts = setmetatable({}, {__mode = "k"})}
    __KZ_Cozy.UIFont = f
    function f.Capture(object, font)
        if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
            f.Fonts[object] = font or Enum.Font.Gotham
        end
    end
    function f.Apply(object)
        if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
            object.Font = f.Fonts[object] or Enum.Font.Gotham
        end
    end
    function f.Attach(root) f.Root = root end
    function f.Start() end
    function f.Stop() f.Root = nil; f.Fonts = setmetatable({}, {__mode = "k"}) end
end

local function New(className, props)
    local object = Instance.new(className)
    for property, value in pairs(props or {}) do
        if property ~= "Parent" then object[property] = value end
    end
    if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
        object.TextSize = math.max(11, object.TextSize)
    end
    __KZ_Cozy.UIFont.Capture(object, props and props.Font)
    if props and props.Parent then object.Parent = props.Parent end
    __KZ_Cozy.UIFont.Apply(object)
    return object
end

local function Corner(parent, radius)
    return New("UICorner", {Parent = parent, CornerRadius = UDim.new(0, radius or 10)})
end

local function Stroke(parent, colorKey, transparency, thickness)
    local stroke = New("UIStroke", {
        Parent = parent, Color = T[colorKey or "Border"],
        Transparency = transparency or 0, Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    })
    table.insert(themeBindings, function()
        if stroke.Parent then stroke.Color = T[colorKey or "Border"] end
    end)
    return stroke
end

local function BindTheme(callback)
    table.insert(themeBindings, callback)
    callback()
end

local function Mix(a, b, alpha)
    return a:Lerp(b, alpha)
end

local function Gradient(parent, keys, rotation, transparency)
    local gradient = New("UIGradient", {
        Parent = parent,
        Rotation = rotation or 0,
        Color = ColorSequence.new(Color3.new(1, 1, 1)),
        Transparency = transparency or NumberSequence.new(0),
    })
    BindTheme(function()
        if not gradient.Parent then return end
        local points = {}
        for index, key in ipairs(keys) do
            local position = (#keys == 1) and 0 or ((index - 1) / (#keys - 1))
            local color
            if type(key) == "string" then color = T[key]
            else color = key(T) end
            points[index] = ColorSequenceKeypoint.new(position, color)
        end
        gradient.Color = ColorSequence.new(points)
    end)
    return gradient
end

__KZ_Cozy.Tweens = setmetatable({}, {__mode = "k"})
function __KZ_Cozy.CancelTweens(object, descendants)
    if not object then return end
    local active = __KZ_Cozy.Tweens[object]
    if active then
        for _, motion in pairs(active) do motion:Cancel() end
        __KZ_Cozy.Tweens[object] = nil
    end
    if descendants then
        for _, child in ipairs(object:GetDescendants()) do __KZ_Cozy.CancelTweens(child) end
    end
end
local function Tween(object, duration, properties, style, direction)
    if not object or not object.Parent then return end
    if __KZ_Cozy.Reduced then duration = math.min(duration or .2, .08); style = Enum.EasingStyle.Sine end
    local active = __KZ_Cozy.Tweens[object] or {}
    __KZ_Cozy.Tweens[object] = active
    for property in pairs(properties) do
        if active[property] then active[property]:Cancel() end
    end
    local tween = TweenService:Create(object, TweenInfo.new(
        duration or .2, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out
    ), properties)
    for property in pairs(properties) do active[property] = tween end
    local completed
    completed = tween.Completed:Connect(function()
        completed:Disconnect()
        for property in pairs(properties) do
            if active[property] == tween then active[property] = nil end
        end
    end)
    tween:Play()
    return tween
end

-- Keep UI out of PlayerGui
local function IsPlayerGuiHost(host)
    if typeof(host) ~= "Instance" then return false end
    local ok, result = pcall(function()
        if host.ClassName == "PlayerGui" then return true end
        local pg = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if not pg then return false end
        -- Reject PlayerGui children
        return host == pg or host:IsDescendantOf(pg)
    end)
    return ok and result or false
end

-- Check hidden host
local function HiddenHostUsable(host)
    if typeof(host) ~= "Instance" then return false end
    if IsPlayerGuiHost(host) then return false end
    return pcall(function()
        local probe = Instance.new("Folder")
        probe.Name = "_kz_host_probe"
        probe.Parent = host
        probe:Destroy()
    end)
end

local function ResolveHiddenHost()
    -- Try gethui
    local ok, gethuiHost = pcall(function()
        return gethui and gethui()
    end)
    if ok and HiddenHostUsable(gethuiHost) then
        return gethuiHost
    end

    -- Try CoreGui
    local coreGui = game:GetService("CoreGui")
    if HiddenHostUsable(coreGui) then
        return coreGui
    end

    return nil
end

local parent = __KZ_UI_OPTIONS.Parent
if typeof(parent) ~= "Instance" then parent = ResolveHiddenHost() end
if not parent then parent = LocalPlayer:FindFirstChildOfClass("PlayerGui") end

if not parent then
    error(
        "Mochi Hub: no hidden GUI container available on this executor "
        .. "(gethui returned PlayerGui or an unwritable container, and "
        .. "CoreGui is also unusable). Refusing to parent into PlayerGui "
        .. "because FF3 detects foreign GUIs there.",
        0
    )
end

-- Remove old UI copies
for _, location in ipairs({parent, LocalPlayer:FindFirstChild("PlayerGui")}) do
    if location then
        for _, staleName in ipairs({"MochiHubUniversal", "MochiHubCursor"}) do
            local old = location:FindFirstChild(staleName)
            if old then old:Destroy() end
        end
    end
end

local Screen = New("ScreenGui", {
    Parent = parent, Name = "MochiHubUniversal", ResetOnSpawn = false,
    IgnoreGuiInset = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
__KZ_Cozy.UIFont.Attach(Screen)

local Dim = New("Frame", {
    Parent = Screen, Name = "Dim", Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = T.MainBG, BackgroundTransparency = 1,
    BorderSizePixel = 0,
})

__KZ_Cozy.Shadow = New("Frame", {
    Parent = Screen, Name = "MochiSoftShadow", AnchorPoint = Vector2.new(.5, .5),
    Position = UDim2.new(.5, 0, .5, 8), Size = UDim2.fromOffset(1040, 650),
    BackgroundColor3 = Color3.fromRGB(33, 27, 35), BackgroundTransparency = .92,
    BorderSizePixel = 0, ZIndex = 0, Active = false,
})
Corner(__KZ_Cozy.Shadow, 22)
__KZ_Cozy.ShadowScale = New("UIScale", {Parent = __KZ_Cozy.Shadow, Scale = 1})

local Window = New("CanvasGroup", {
    Parent = Screen, Name = "Window", AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(1040, 650),
    BackgroundColor3 = T.MainBG, BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true,
    GroupTransparency = 0, Active = true,
})
Corner(Window, 18)
local windowStroke = Stroke(Window, "Border", 0.12, 1.2)
local Scale = New("UIScale", {Parent = Window, Scale = uiScaleFactor})

-- Main background
local WindowFade = New("Frame", {
    Parent = Window, Name = "WindowFade", Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = T.MainBG, BorderSizePixel = 0, ZIndex = 0,
})
local windowFadeGradient = Gradient(WindowFade, {
    function(t) return Mix(t.MainBG, t.Accent3, 0.18) end,
    "MainBG",
    function(t) return Mix(t.MainBG, t.Accent2, 0.2) end,
}, 20)
windowFadeGradient.Offset = Vector2.new(-0.18, -0.06)
BindTheme(function()
    if WindowFade.Parent then WindowFade.BackgroundColor3 = T.MainBG end
end)

local Artwork = New("ImageLabel", {
    Parent = Window, Name = "ThemeArtwork", Size = UDim2.new(1, 42, 1, 42),
    Position = UDim2.fromOffset(-21, -21), BackgroundTransparency = 1,
    ImageTransparency = T.ArtTransparency, ScaleType = Enum.ScaleType.Crop,
    ImageColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 1,
})
local ArtworkShade = New("Frame", {
    Parent = Window, Name = "ArtworkShade", Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = T.MainBG, BackgroundTransparency = .96,
    BorderSizePixel = 0, ZIndex = 2,
})
local ArtworkVignette = New("Frame", {
    Parent = Window, Name = "ArtworkVignette", Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.9,
    BorderSizePixel = 0, ZIndex = 3,
})

local function ResolveThemeArt(theme)
    local fileName = ThemeArtFiles[theme]
    if type(fileName) ~= "string" or typeof(isfile) ~= "function" then return nil end
    local candidates = {
        ASSET_DIR .. "/" .. fileName,
        "MochiHub/Assets/" .. fileName,
        fileName,
    }
    local downloaded = DownloadThemeArt(fileName)
    if downloaded then table.insert(candidates, 1, downloaded) end
    for _, path in ipairs(candidates) do
        if isfile(path) then
            local ok, asset = pcall(ResolveCustomAsset, path)
            if ok and type(asset) == "string" and asset ~= "" then return asset end
        end
    end
    return nil
end

local function ResolveLoaderArt()
    if typeof(isfile) ~= "function" then return nil end
    local candidates = {ASSET_DIR .. "/" .. LoaderArtFile, "MochiHub/Assets/" .. LoaderArtFile, LoaderArtFile}
    local downloaded = DownloadThemeArt(LoaderArtFile)
    if downloaded then table.insert(candidates, 1, downloaded) end
    for _, path in ipairs(candidates) do
        if isfile(path) then
            local ok, asset = pcall(ResolveCustomAsset, path)
            if ok and type(asset) == "string" and asset ~= "" then return asset end
        end
    end
    return ResolveThemeArt(themeName)
end


local function ResolveBackgroundMotionAsset(fileName)
    if type(fileName) ~= "string" or typeof(isfile) ~= "function" then return nil end
    local candidates = {
        ASSET_DIR .. "/" .. fileName,
        "MochiHub/Assets/" .. fileName,
        fileName,
    }
    local downloaded = DownloadThemeArt(fileName)
    if downloaded then table.insert(candidates, 1, downloaded) end
    for _, path in ipairs(candidates) do
        if isfile(path) then
            local ok, asset = pcall(ResolveCustomAsset, path)
            if ok and type(asset) == "string" and asset ~= "" then return asset end
        end
    end
    return nil
end

local function UpdateThemeArt(theme, animate)
    if not Artwork or not Artwork.Parent then return end
    __KZ_Cozy.ArtGeneration = (__KZ_Cozy.ArtGeneration or 0) + 1
    local generation = __KZ_Cozy.ArtGeneration
    local asset = ResolveThemeArt(theme)
    if destroyed or generation ~= __KZ_Cozy.ArtGeneration then return end
    if asset then
        local transparency = T.ArtTransparency
        if Artwork.Image == asset then
            if animate then Tween(Artwork, .28, {ImageTransparency = transparency}, Enum.EasingStyle.Sine)
            else Artwork.ImageTransparency = transparency end
        else
            if animate then Tween(Artwork, .16, {ImageTransparency = 1}, Enum.EasingStyle.Sine) end
            task.delay(animate and .16 or 0, function()
                if not Artwork.Parent or generation ~= __KZ_Cozy.ArtGeneration then return end
                Artwork.Image = asset
                Artwork.ImageTransparency = animate and 1 or transparency
                if animate then Tween(Artwork, .28, {ImageTransparency = transparency}, Enum.EasingStyle.Sine) end
            end)
        end
    else Artwork.Image = "" end
    ArtworkShade.BackgroundColor3 = T.MainBG
    ArtworkVignette.BackgroundTransparency = .98
end

function __KZ_Cozy.ResolveLogo(theme)
    local destination = DownloadThemeArt("mochi-mark-v2.png")
    return (destination and ResolveCustomAsset(destination)) or LOGO_FALLBACK
end

-- Reusable asset preparation shares the existing executor cache.
function __KZ_Cozy.Asset(file)
    local destination = DownloadThemeArt(file)
    return (destination and ResolveCustomAsset(destination)) or ""
end



-- Mochi loading host. A standalone wordmark opens into the existing window.
function __KZ_Cozy.Fade(root, duration, alpha)
    if not root or not root.Parent then return end
    local c = __KZ_Cozy
    c.FadeRecords = c.FadeRecords or {}
    local records = c.FadeRecords[root]
    if not records then
        records = {}
        local nodes = {root}
        for _, node in ipairs(root:GetDescendants()) do table.insert(nodes, node) end
        for _, node in ipairs(nodes) do
            local base = {}
            if node:IsA("GuiObject") then base.BackgroundTransparency = node.BackgroundTransparency end
            if node:IsA("TextLabel") or node:IsA("TextButton") then
                base.TextTransparency, base.TextStrokeTransparency = node.TextTransparency, node.TextStrokeTransparency
            end
            if node:IsA("ImageLabel") or node:IsA("ImageButton") then base.ImageTransparency = node.ImageTransparency end
            if node:IsA("UIStroke") then base.Transparency = node.Transparency end
            if next(base) then table.insert(records, {Node = node, Base = base}) end
        end
        c.FadeRecords[root] = records
    end
    for _, record in ipairs(records) do
        if record.Node.Parent then
            local goal = {}
            for property, value in pairs(record.Base) do goal[property] = value + (1 - value) * alpha end
            if duration == 0 then
                for property, value in pairs(goal) do record.Node[property] = value end
            else Tween(record.Node, duration, goal, Enum.EasingStyle.Sine) end
        end
    end
end

-- Kept as an internal compatibility hook; the intro has no framed background.
function __KZ_Cozy.SyncLoadingArtwork() end

function __KZ_Cozy.Begin()
    local c = __KZ_Cozy
    c.Active, c.Started = true, os.clock()
    c.Duration, c.DisplayFraction = c.Reduced and .8 or 2.2, 0
    c.RealStep, c.StageMessage = 1, "Preparing Mochi Hub"
    Window.Visible, Window.Active, Window.GroupTransparency = false, false, 1
    c.Stage = New("TextButton", {
        Parent = Screen, Name = "MochiLaunch", Size = UDim2.fromScale(1, 1), Text = "",
        BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false,
        Active = true, Modal = true, ClipsDescendants = false, ZIndex = 1000,
    })
    c.Host = New("Frame", {
        Parent = c.Stage, Name = "MochiWordmark", AnchorPoint = Vector2.new(.5, .5),
        Position = UDim2.new(.5, 0, .5, -26), Size = UDim2.fromOffset(360, 180),
        BackgroundTransparency = 1, ZIndex = 1100,
    })
    c.Cat = New("ImageLabel", {
        Parent = c.Host, Name = "LaunchWordmark", Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1, Image = "", ImageTransparency = 0,
        ScaleType = Enum.ScaleType.Fit, ResampleMode = Enum.ResamplerMode.Default, ZIndex = 1101,
    })
    c.CatFallback = New("TextLabel", {
        Parent = c.Cat, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        Text = "Mochi Hub", Font = Enum.Font.GothamBold, TextSize = 42,
        TextColor3 = Color3.fromRGB(255, 248, 252), TextStrokeColor3 = Color3.fromRGB(112, 70, 91),
        TextStrokeTransparency = .25, ZIndex = 1102,
    })
    c.HostScale = New("UIScale", {Parent = c.Host, Scale = 1})
    c.DockLogo = New("ImageLabel", {
        Parent = c.Stage, Name = "MochiDockMark", AnchorPoint = Vector2.new(.5, .5),
        Position = UDim2.new(.5, 0, .5, -26), Size = UDim2.fromOffset(80, 80),
        BackgroundTransparency = 1, Image = LOGO, ImageTransparency = 1,
        ScaleType = Enum.ScaleType.Fit, ResampleMode = Enum.ResamplerMode.Default, ZIndex = 1103,
    })
    c.MarkFallback = New("TextLabel", {
        Parent = c.DockLogo, Size = UDim2.fromScale(1,1), BackgroundTransparency = 1,
        Text = "M", Font = Enum.Font.GothamBold, TextSize = 28, TextTransparency = 1,
        TextColor3 = T.TextMain, Visible = false, ZIndex = 1104,
    })
    c.LoadingStrip = New("Frame", {
        Parent = c.Stage, Name = "LoadingLine", AnchorPoint = Vector2.new(.5, 0),
        Position = UDim2.new(.5, 0, .5, 88), Size = UDim2.fromOffset(280, 48),
        BackgroundColor3 = T.MainBG, BackgroundTransparency = .08, BorderSizePixel = 0, ZIndex = 1020,
    })
    Corner(c.LoadingStrip, 14)
    Stroke(c.LoadingStrip, "Border", .6, 1)
    c.Status = New("TextLabel", {
        Parent = c.LoadingStrip, Position = UDim2.fromOffset(12, 3), Size = UDim2.new(1, -24, 0, 25),
        BackgroundTransparency = 1, Text = "Preparing Mochi Hub  0%", TextXAlignment = Enum.TextXAlignment.Center,
        Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = T.TextMain, ZIndex = 1021,
    })
    local track = New("Frame", {
        Parent = c.LoadingStrip, Name = "LoadingTrack", Position = UDim2.fromOffset(16, 34),
        Size = UDim2.new(1, -32, 0, 3), BackgroundColor3 = T.ControlBG, BorderSizePixel = 0, ZIndex = 1021,
    })
    Corner(track, 3)
    c.Fill = New("Frame", {
        Parent = track, Size = UDim2.fromScale(0, 1), BackgroundColor3 = T.Accent,
        BorderSizePixel = 0, ZIndex = 1022,
    })
    Corner(c.Fill, 3)
    Gradient(c.Fill, {"Accent3", "Accent", "Accent2"}, 0)
    c.Motion = RunService.RenderStepped:Connect(function()
        if c.Active and not c.ExitStarted then c.UpdateLoading() end
    end)
    c.DestroyConnection = Screen.Destroying:Connect(function() c.Cleanup(false) end)
    c.ResizeIntro()
    if workspace.CurrentCamera then
        c.IntroViewportConnection = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(c.ResizeIntro)
    end
    c.Fade(c.Host, 0, 1)
    c.Fade(c.Host, c.Reduced and .08 or .3, 0)
    if not c.Reduced then
        local target = c.HostScale.Scale
        c.HostScale.Scale = target * .92
        Tween(c.HostScale, .5, {Scale = target}, Enum.EasingStyle.Quint)
    end
    task.delay(30, function()
        if c.Active then
            warn("Mochi Hub: initialization timed out; launch cleared.")
            c.Cleanup(false)
        end
    end)
end

function __KZ_Cozy.Progress(step, message)
    local c = __KZ_Cozy
    c.RealStep, c.StageMessage = math.clamp(step, 1, 4), tostring(message)
    if c.Error and c.Status and c.Status.Parent then c.Status.Text = "Could not load Mochi Hub"
    else c.UpdateLoading() end
end

function __KZ_Cozy.UpdateLoading()
    local c = __KZ_Cozy
    if not c.Active or c.Error or c.ExitStarted or not c.Status or not c.Status.Parent then return end
    local time = math.clamp((os.clock() - c.Started) / c.Duration, 0, 1)
    local eased = .5 - .5 * math.cos(time * math.pi)
    c.DisplayFraction = math.max(c.DisplayFraction, math.min(eased, c.Ready and 1 or .96))
    local percent = math.floor(c.DisplayFraction * 100 + .00001)
    c.Status.Text = (percent == 100 and "Ready" or c.StageMessage or "Preparing Mochi Hub") .. "  " .. percent .. "%"
    c.Fill.Size = UDim2.fromScale(c.DisplayFraction, 1)
end

function __KZ_Cozy.Cleanup(reveal)
    local c = __KZ_Cozy
    c.Active, c.Revealing = false, false
    for _, field in ipairs({"Motion", "IntroViewportConnection", "DestroyConnection"}) do
        if c[field] then c[field]:Disconnect(); c[field] = nil end
    end
    if c.CancelTweens then
        c.CancelTweens(c.Stage, true)
        c.CancelTweens(Scale)
        c.CancelTweens(Window)
    end
    if c.Stage then c.Stage:Destroy(); c.Stage = nil end
    c.Host, c.Cat, c.LoadingStrip, c.DockLogo, c.Status, c.Fill, c.HostScale = nil, nil, nil, nil, nil, nil, nil
    c.CatFallback, c.MarkFallback, c.FadeRecords = nil, nil, nil
    if not Window.Parent then return end
    if reveal and c.Ready and not destroyed then
        Window.Visible, Window.Active, Window.GroupTransparency = true, true, 0
        if GetTargetScale then Scale.Scale = GetTargetScale() end
        if not c.Committed then
            c.Committed = true
            c.Preferences.SeenIntro = true
            c.SavePreferences()
        end
    else
        Window.Visible, Window.Active = false, false
    end
end

function __KZ_Cozy.Finish(failure)
    local c = __KZ_Cozy
    if c.Finishing or not c.Active then return end
    c.Ready, c.Error = failure ~= true, failure == true
    c.Progress(4, failure and "Could not load Mochi Hub" or "Opening Mochi Hub")
    c.Finishing = true
    task.spawn(function()
        if failure then
            task.wait(.35)
            if c.Active then c.Cleanup(false) end
            return
        end
        while c.Active and c.DisplayFraction < 1 do
            c.UpdateLoading()
            task.wait(1/60)
        end
        if not c.Active then return end
        task.wait(.12)
        if not c.Active or destroyed then return end
        c.ExitStarted, c.Revealing = os.clock(), true
        if c.Motion then c.Motion:Disconnect(); c.Motion = nil end
        Window.Visible, Window.Active, Window.GroupTransparency = true, false, 1
        local targetScale = GetTargetScale and GetTargetScale() or Scale.Scale
        Scale.Scale = targetScale
        task.wait() -- Resolve the final sidebar position before the window expands.
        if not c.Active or destroyed then return end
        local dockPosition, dockSize
        if c.GetDockRect then dockPosition, dockSize = c.GetDockRect(targetScale) end
        Scale.Scale = targetScale * (c.Reduced and 1 or .22)
        c.Fade(c.LoadingStrip, c.Reduced and .08 or .14, 1)
        c.Fade(c.Host, c.Reduced and .08 or .18, 1)
        if not c.Reduced then
            if c.DockLogo.Image == "" then c.MarkFallback.Visible = true; c.MarkFallback.TextTransparency = 0 end
            Tween(c.DockLogo, .12, {ImageTransparency = 0}, Enum.EasingStyle.Sine)
            if dockPosition and dockSize then
                Tween(c.DockLogo, .6, {Position = dockPosition, Size = dockSize}, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
            else c.Fade(c.DockLogo, .4, 1) end
        end
        Tween(Window, c.Reduced and .08 or .42, {GroupTransparency = 0}, Enum.EasingStyle.Sine)
        Tween(Scale, c.Reduced and .08 or .64, {Scale = targetScale}, Enum.EasingStyle.Quint)
        task.wait(c.Reduced and .1 or .66)
        if not c.Active or destroyed then return end
        c.Cleanup(true)
        if c.RevealContent then c.RevealContent() end
    end)
end

function __KZ_Cozy.ResizeIntro()
    local c = __KZ_Cozy
    if c.Revealing then
        c.Cleanup(true)
        if c.RevealContent then c.RevealContent() end
        return
    end
    local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280,720)
    if Scale and Scale.Parent then
        local initial = math.clamp(math.min((viewport.X - 72) / 900, (viewport.Y - 72) / 540, 1), .55, 1)
        Scale.Scale = GetTargetScale and GetTargetScale() or math.clamp(initial * uiScaleFactor, .5, 1.15)
    end
    local fit = math.max(.35, math.min((viewport.X - 40) / 360, (viewport.Y - 120) / 180, 1))
    if c.HostScale and c.HostScale.Parent then c.HostScale.Scale = fit end
    if c.LoadingStrip and c.LoadingStrip.Parent then
        c.LoadingWidth = math.max(1, math.min(280, viewport.X - 48))
        c.LoadingStrip.Size = UDim2.fromOffset(c.LoadingWidth, 48)
        c.LoadingStrip.Position = UDim2.new(.5, 0, .5, 80 * fit)
    end
end


__KZ_Cozy.Begin()
__KZ_Cozy.UIFont.Start()
__KZ_Cozy.Progress(1, "Loading images…")
if __KZ_Cozy.Active then
    local destination = DownloadThemeArt("mochi-logo-v1.png")
    local asset = destination and ResolveCustomAsset(destination)
    if asset and __KZ_Cozy.Active then
        __KZ_Cozy.Cat.Image = asset
        __KZ_Cozy.CatFallback.Visible = false
    end

end
LOGO = __KZ_Cozy.ResolveLogo(themeName)
if __KZ_Cozy.DockLogo then __KZ_Cozy.DockLogo.Image = LOGO end
UpdateThemeArt(themeName, false)
__KZ_Cozy.Progress(2, "Loading interface…")
BindTheme(function()
    if ArtworkShade.Parent then ArtworkShade.BackgroundColor3 = T.MainBG end
end)


local __KZ_BackgroundMotion = {
    Layer = nil,
    Objects = {},
    Generation = 0,
    Started = false,
}

function __KZ_BackgroundMotion.Style()
    return {File = "mochi-paw-v2.png", Count = 3, Speed = .002, Sway = .015,
        MinSize = 16, MaxSize = 22, Opacity = .14, Interval = .12}
end

function __KZ_BackgroundMotion.Clear()
    __KZ_BackgroundMotion.Generation = __KZ_BackgroundMotion.Generation + 1
    for index = #__KZ_BackgroundMotion.Objects, 1, -1 do
        local particle = __KZ_BackgroundMotion.Objects[index]
        if particle and particle.Node and particle.Node.Parent then particle.Node:Destroy() end
        __KZ_BackgroundMotion.Objects[index] = nil
    end
end

function __KZ_BackgroundMotion.Build()
    __KZ_BackgroundMotion.Clear()
    if __KZ_Cozy.Reduced then return end
    if not __KZ_BackgroundMotion.Layer or not __KZ_BackgroundMotion.Layer.Parent then return end


    local style = __KZ_BackgroundMotion.Style()
    local asset = ResolveBackgroundMotionAsset(style.File)
    if not asset then return end

    local generation = __KZ_BackgroundMotion.Generation
    for index = 1, style.Count do
        local particle = New("ImageLabel", {
            Parent = __KZ_BackgroundMotion.Layer,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(math.random(style.MinSize, style.MaxSize), math.random(style.MinSize, style.MaxSize)),
            Position = UDim2.fromScale(math.random(0, 100) / 100, math.random(-10, 110) / 100),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = asset,
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            ImageTransparency = 1,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = 4,
        })
        table.insert(__KZ_BackgroundMotion.Objects, {
            Node = particle,
            X = math.random(-8, 108) / 100,
            Y = math.random(0, 125) / 100,
            Speed = style.Speed * math.random(78, 122) / 100,
            Sway = style.Sway * math.random(70, 130) / 100,
            Rotation = math.random(-35, 35),
            Spin = math.random(-80, 80),
        })
    end

    for _, particle in ipairs(__KZ_BackgroundMotion.Objects) do
        particle.Node.ImageTransparency = 1 - style.Opacity
    end
end

function __KZ_BackgroundMotion.Start()
    if __KZ_BackgroundMotion.Started then return end
    __KZ_BackgroundMotion.Started = true

    if Artwork then Artwork.Visible = true end
    __KZ_BackgroundMotion.Layer = New("Frame", {
        Parent = Window,
        Name = "ThemeMotionLayer",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 4,
    })

    __KZ_BackgroundMotion.Build()
    BindTheme(function()
        __KZ_BackgroundMotion.Build()
    end)
end

-- Floating panels need no hidden particle/artwork work.

local SIDEBAR_COMPACT, SIDEBAR_OPEN = 72, 204
local sidebarExpanded = true
local currentPage = "Home"
local navEntries = {}
local pages = {}

-- Shared UI state
local __KZ_QOL = {
    ToggleRegistry = {},
    KeybindRegistry = {},
}

local MARGIN = 12

local Sidebar = New("Frame", {
    Parent = Window, Name = "Sidebar", Size = UDim2.new(0, SIDEBAR_OPEN, 1, -88),
    BackgroundColor3 = T.SidebarBG, BackgroundTransparency = 0.08,
    BorderSizePixel = 0, ZIndex = 20, ClipsDescendants = true,
})

Gradient(Sidebar, {
    function(t) return Mix(t.SidebarBG, t.Accent, 0.16) end,
    "SidebarBG",
    function(t) return Mix(t.SidebarBG, t.Accent3, 0.13) end,
}, 90)
local sideLine = New("Frame", {
    Parent = Sidebar, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0),
    Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = T.Border,
    BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 21,
    Visible = true,
})

local Brand = New("Frame", {
    Parent = Sidebar, Size = UDim2.new(1, 0, 0, 78), BackgroundTransparency = 1, ZIndex = 22,
})
local BrandLogoShell = New("Frame", {
    Parent = Brand, Position = UDim2.fromOffset(12, 14), Size = UDim2.fromOffset(48, 48),
    BackgroundColor3 = T.ElementBG, BorderSizePixel = 0, ZIndex = 23,
    Visible = true,
})

BrandLogoShell.BackgroundTransparency = 1 -- The cat silhouette is its own frame.
local BrandLogo = New("ImageLabel", {
    Parent = Screen, Name = "CrispBrandLogo", AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(42, 42),
    BackgroundTransparency = 1, Image = LOGO, ScaleType = Enum.ScaleType.Fit,
    ResampleMode = Enum.ResamplerMode.Default, ZIndex = 24,
    Visible = not __KZ_Cozy.Active,
})
-- Intentionally unmasked: a transparent cat mark, with no square-in-circle badge.
__KZ_Cozy.BrandFallback = New("TextLabel", {Parent = BrandLogo, Size = UDim2.fromScale(1,1), BackgroundTransparency = 1,
    Text = "M", Font = Enum.Font.GothamBold, TextSize = 26, TextColor3 = T.TextMain, Visible = LOGO == "", ZIndex = 26})
__KZ_Cozy.BrandFade = New("NumberValue", {Parent = Screen, Value = 0})
function __KZ_Cozy.SyncBrandLogo()
    if destroyed or not BrandLogo.Parent then return end
    if __KZ_Cozy.Shadow and __KZ_Cozy.Shadow.Parent then
        __KZ_Cozy.Shadow.Visible = false
        __KZ_Cozy.Shadow.Position = Window.Position + UDim2.fromOffset(0, 8 * Scale.Scale)
        __KZ_Cozy.Shadow.Size = Window.Size
        __KZ_Cozy.Shadow.BackgroundTransparency = .92 + .08 * Window.GroupTransparency
        __KZ_Cozy.ShadowScale.Scale = Scale.Scale
    end
    local origin, pos, size = Dim.AbsolutePosition, BrandLogoShell.AbsolutePosition, BrandLogoShell.AbsoluteSize
    BrandLogo.Position = UDim2.fromOffset(math.floor(pos.X - origin.X + size.X / 2 + .5), math.floor(pos.Y - origin.Y + size.Y / 2 + .5))
    BrandLogo.Size = UDim2.fromOffset(math.max(1, math.floor(size.X * .92 + .5)), math.max(1, math.floor(size.Y * .92 + .5)))
    BrandLogo.Visible = not __KZ_Cozy.Active and Window.Visible and BrandLogoShell.Visible
    local alpha = __KZ_Cozy.BrandFade.Value
    BrandLogo.ImageTransparency = alpha + (1 - alpha) * Window.GroupTransparency
    if __KZ_Cozy.BrandFallback then __KZ_Cozy.BrandFallback.TextTransparency = BrandLogo.ImageTransparency end
end
function __KZ_Cozy.GetDockRect(targetScale)
    local origin, pos, size = Dim.AbsolutePosition, BrandLogoShell.AbsolutePosition, BrandLogoShell.AbsoluteSize
    local centerX = Window.AbsolutePosition.X + Window.AbsoluteSize.X / 2 - origin.X
    local centerY = Window.AbsolutePosition.Y + Window.AbsoluteSize.Y / 2 - origin.Y
    local ratio = targetScale / math.max(Scale.Scale, .001)
    local x = centerX + (pos.X + size.X / 2 - origin.X - centerX) * ratio
    local y = centerY + (pos.Y + size.Y / 2 - origin.Y - centerY) * ratio
    return UDim2.fromOffset(math.floor(x + .5), math.floor(y + .5)),
        UDim2.fromOffset(math.max(1, math.floor(size.X * .92 * ratio + .5)), math.max(1, math.floor(size.Y * .92 * ratio + .5)))
end
table.insert(connections, RunService.RenderStepped:Connect(__KZ_Cozy.SyncBrandLogo))
function __KZ_Cozy.UpdateLogo(theme)
    local c = __KZ_Cozy
    c.LogoGeneration += 1
    local generation = c.LogoGeneration
    Tween(c.BrandFade, .15, {Value = 1}, Enum.EasingStyle.Sine)
    task.spawn(function()
        local asset = c.ResolveLogo(theme)
        if destroyed or generation ~= c.LogoGeneration then return end
        LOGO = asset
        if BrandLogo.Parent then BrandLogo.Image = asset; Tween(c.BrandFade, .3, {Value = 0}, Enum.EasingStyle.Sine) end
        if c.OpenLogo and c.OpenLogo.Parent then c.OpenLogo.Image = asset end
        if c.BrandFallback then c.BrandFallback.Visible = asset == "" end
        if c.OpenFallback then c.OpenFallback.Visible = asset == "" end
    end)
end
local BrandTitle = New("TextLabel", {
    Parent = Brand, Name = "MochiWordmark", Position = UDim2.fromOffset(70, 18), Size = UDim2.new(1, -80, 0, 22),
    BackgroundTransparency = 1, Text = "Mochi Hub", Font = Enum.Font.GothamBold,
    TextSize = 16, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    TextTransparency = 0, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 23,
})
local BrandSub = New("TextLabel", {
    Parent = Brand, Position = UDim2.fromOffset(70, 40), Size = UDim2.new(1, -80, 0, 16),
    BackgroundTransparency = 1, Text = string.upper(tostring((__KZ_UI_OPTIONS.Subtitle or __KZ_UI_OPTIONS.Game) or "SOFT KITTY EDITION")), Font = Enum.Font.GothamMedium,
    TextSize = 8, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    TextTransparency = 0, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 23,
})

local NavScroll = New("ScrollingFrame", {
    Parent = Sidebar, Position = UDim2.fromOffset(0, 140), Size = UDim2.new(1, 0, 1, -210),
    BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0,
    CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 22,
})
New("UIPadding", {
    Parent = NavScroll, PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
    PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 8),
})
New("UIListLayout", {Parent = NavScroll, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder})

-- Keep the animated selection behind the scrolling buttons and clipped to the
-- navigation viewport. Scrolling should move the highlight with its real tab,
-- never leave it sitting over a different one.
local NavIndicatorLayer = New("Frame", {
    Parent = Sidebar, Position = UDim2.fromOffset(0, 140), Size = UDim2.new(1, 0, 1, -210),
    BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 22,
})

__KZ_QOL.NavSelectionGlow = New("Frame", {
    Parent = NavIndicatorLayer, Name = "AnimatedTabIndicator", Position = UDim2.fromOffset(10, 4),
    Size = UDim2.fromOffset(SIDEBAR_OPEN - 20, 38), BackgroundColor3 = T.Accent,
    BackgroundTransparency = 0.88, BorderSizePixel = 0, ZIndex = 22, Visible = false,
})
Corner(__KZ_QOL.NavSelectionGlow, 11)
__KZ_QOL.NavGlowStroke = Stroke(__KZ_QOL.NavSelectionGlow, "Accent", 0.3, 1)
Gradient(__KZ_QOL.NavSelectionGlow, {
    function(t) return Mix(t.Accent, t.MainBG, .12) end,
    function(t) return Mix(t.Accent2, t.MainBG, .18) end,
}, 0)
BindTheme(function()
    if __KZ_QOL.NavSelectionGlow.Parent then
        __KZ_QOL.NavSelectionGlow.BackgroundColor3 = T.Accent
        __KZ_QOL.NavGlowStroke.Color = T.Accent
    end
end)

local SideFooter = New("Frame", {
    Parent = Sidebar, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1),
    Size = UDim2.new(1, 0, 0, 70), BackgroundTransparency = 1, ZIndex = 22,
})
local Profile = New("Frame", {
    Parent = SideFooter, Position = UDim2.fromOffset(10, 8), Size = UDim2.new(1, -20, 0, 50),
    BackgroundColor3 = T.ElementBG, BackgroundTransparency = 0.7, ZIndex = 23,
})
Corner(Profile, 12)
Gradient(Profile, {function(t) return Mix(t.ElementBG, t.Accent3, .13) end, function(t) return Mix(t.ElementBG, t.Accent2, .10) end}, 15)
local Avatar = New("ImageLabel", {
    Parent = Profile, Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(34, 34),
    BackgroundColor3 = T.ControlBG, Image = "", ZIndex = 24,
})
Corner(Avatar, 10)
local ProfileName = New("TextLabel", {
    Parent = Profile, Position = UDim2.fromOffset(50, 7), Size = UDim2.new(1, -56, 0, 19),
    BackgroundTransparency = 1, Text = LocalPlayer.DisplayName, Font = Enum.Font.GothamSemibold,
    TextSize = 11, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    TextTransparency = 0, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 24,
})
local ProfileStatus = New("TextLabel", {
    Parent = Profile, Position = UDim2.fromOffset(50, 25), Size = UDim2.new(1, -56, 0, 16),
    BackgroundTransparency = 1, Text = "●  " .. string.upper(tostring((__KZ_UI_OPTIONS.Subtitle or __KZ_UI_OPTIONS.Game) or "UNIVERSAL HUB")), Font = Enum.Font.GothamMedium,
    TextSize = 8, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    TextTransparency = 0, ZIndex = 24,
})
task.spawn(function()
    -- Roblox avatar thumbnail
    if not Avatar.Parent then return end
    local url = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=150&h=150"
    pcall(function() Avatar.Image = url end)
end)

local CONTENT_RIGHT_INSET = 0
local Content = New("Frame", {
    Parent = Window, Name = "Content", Position = UDim2.fromOffset(SIDEBAR_OPEN + 18, 0),
    Size = UDim2.new(1, -(SIDEBAR_OPEN + 18 + CONTENT_RIGHT_INSET), 1, 0), BackgroundTransparency = 1, ZIndex = 5,
    Active = true,
})

local function ApplyContentLayout(expanded, instant)
    local offset = (expanded and SIDEBAR_OPEN or SIDEBAR_COMPACT) + 18
    if instant then
        Content.Position = UDim2.fromOffset(offset, 0)
        Content.Size = UDim2.new(1, -(offset + CONTENT_RIGHT_INSET), 1, 0)
    else
        Tween(Content, 0.28, {
            Position = UDim2.fromOffset(offset, 0),
            Size = UDim2.new(1, -(offset + CONTENT_RIGHT_INSET), 1, 0),
        })
    end
end

local Topbar = New("Frame", {
    Parent = Content, Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = T.TopbarBG,
    BackgroundTransparency = T.GlassTransparency, BorderSizePixel = 0, ZIndex = 10,
    Active = true,
})
local topLine = New("Frame", {
    Parent = Topbar, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1),
    Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = T.Border,
    BackgroundTransparency = 0.65, BorderSizePixel = 0, ZIndex = 11,
})
local PageTitle = New("TextLabel", {
    Parent=Topbar, Position=UDim2.fromOffset(112,16), Size=UDim2.new(1,-450,0,24),
    BackgroundTransparency=1, Text="Home", Font=Enum.Font.GothamBold, TextSize=14,
    TextColor3=T.TextMain, TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=12,
})
local Breadcrumb = New("TextLabel", {
    Parent=Topbar, Position=UDim2.fromOffset(18,16), Size=UDim2.fromOffset(90,24),
    BackgroundTransparency=1, Text="Mochi Hub  ›", Font=Enum.Font.GothamMedium, TextSize=10,
    TextColor3=T.TextSub, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=12,
})

-- Search lives with navigation; the compact sidebar retains a tappable magnifier.
local SearchBox = New("Frame", {
    Parent=Sidebar, Name="SidebarSearch", Position=UDim2.fromOffset(12,76), Size=UDim2.new(1,-24,0,36),
    BackgroundColor3=T.ControlBG, BackgroundTransparency=.56, ZIndex=25,
})
Corner(SearchBox,10)
Stroke(SearchBox,"Border",.7)
local SearchIcon = New("ImageLabel", {
    Parent=SearchBox, Position=UDim2.fromOffset(12,10), Size=UDim2.fromOffset(16,16),
    BackgroundTransparency=1, Image=ICONS.Search, ImageColor3=T.TextSub, ZIndex=26,
})
local SearchInput = New("TextBox", {
    Parent=SearchBox, Position=UDim2.fromOffset(36,0), Size=UDim2.new(1,-62,1,0), BackgroundTransparency=1,
    Text="", PlaceholderText="Search", PlaceholderColor3=T.TextSub, TextColor3=T.TextMain,
    Font=Enum.Font.Gotham, TextSize=10, TextXAlignment=Enum.TextXAlignment.Left, ClearTextOnFocus=false, ZIndex=26,
})
__KZ_QOL.SearchShortcut=New("TextLabel", {
    Parent=SearchBox, AnchorPoint=Vector2.new(1,.5), Position=UDim2.new(1,-7,.5,0), Size=UDim2.fromOffset(19,22),
    BackgroundColor3=T.ElementBG, BackgroundTransparency=.48, Text="/", Font=Enum.Font.GothamSemibold,
    TextSize=11, TextColor3=T.TextSub, ZIndex=26,
})
Corner(__KZ_QOL.SearchShortcut,6)
__KZ_QOL.SearchExpand=New("TextButton", {
    Parent=SearchBox, Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text="", Visible=false, ZIndex=27,
})
__KZ_QOL.NavCaption=New("TextLabel", {
    Parent=Sidebar, Position=UDim2.fromOffset(16,118), Size=UDim2.new(1,-32,0,18),
    BackgroundTransparency=1, Text="MODULES", Font=Enum.Font.GothamSemibold, TextSize=8,
    TextColor3=T.TextSub, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=23,
})
function __KZ_QOL.SyncSidebarSearch(expanded)
    SearchInput.Visible=expanded
    __KZ_QOL.SearchShortcut.Visible=expanded
    __KZ_QOL.SearchExpand.Visible=not expanded
    Tween(__KZ_QOL.NavCaption,.15,{TextTransparency=expanded and 0 or 1})
end
function __KZ_QOL.FocusSearch()
    if destroyed or not Window.Visible or __KZ_Cozy.Active then return end
    if SetSidebar then SetSidebar(true) end
    task.defer(function() if not destroyed and SearchInput.Parent and Window.Visible then SearchInput:CaptureFocus() end end)
end
__KZ_QOL.SearchExpand.MouseButton1Click:Connect(__KZ_QOL.FocusSearch)
SearchInput.Focused:Connect(function() if SetSidebar then SetSidebar(true) end end)
table.insert(connections,UserInputService.InputBegan:Connect(function(input,processed)
    if not processed and input.KeyCode==Enum.KeyCode.Slash and not UserInputService:GetFocusedTextBox() then
        __KZ_QOL.FocusSearch()
    end
end))

do
    local host=New("Frame", {Parent=Topbar, Name="ServerStatus", AnchorPoint=Vector2.new(1,.5),
        Position=UDim2.new(1,-96,.5,0), Size=UDim2.fromOffset(228,28), BackgroundTransparency=1, ZIndex=12})
    New("UIListLayout", {Parent=host, FillDirection=Enum.FillDirection.Horizontal, Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder})
    __KZ_QOL.HeaderStats={}
    for index,entry in ipairs({{"FPS","-- FPS","Active",76},{"Ping","-- ms","World",70},{"Players","--/--","Players",70}}) do
        local chip=New("Frame", {Parent=host, Name=entry[1], LayoutOrder=index, Size=UDim2.fromOffset(entry[4],28),
            BackgroundColor3=T.ControlBG, BackgroundTransparency=.52, ZIndex=12})
        Corner(chip,8); Stroke(chip,"Border",.78)
        local icon=New("ImageLabel", {Parent=chip, Position=UDim2.fromOffset(7,7), Size=UDim2.fromOffset(14,14),
            BackgroundTransparency=1, Image="", ImageColor3=T.TextSub, ZIndex=13})
        local label=New("TextLabel", {Parent=chip, Position=UDim2.fromOffset(25,0), Size=UDim2.new(1,-29,1,0),
            BackgroundTransparency=1, Text=entry[2], Font=Enum.Font.GothamSemibold, TextSize=9,
            TextColor3=T.TextMain, TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=13})
        __KZ_QOL.HeaderStats[entry[1]]={Frame=chip,Icon=icon,Label=label,IconName=entry[3]}
        BindTheme(function() if chip.Parent then chip.BackgroundColor3,icon.ImageColor3,label.TextColor3=T.ControlBG,T.TextSub,T.TextMain end end)
    end
    BindTheme(function()
        __KZ_QOL.SearchShortcut.BackgroundColor3,__KZ_QOL.SearchShortcut.TextColor3=T.ElementBG,T.TextSub
        __KZ_QOL.NavCaption.TextColor3=T.TextSub
    end)
end

local function IconButton(icon, xOffset)
    local button = New("ImageButton", {
        Parent = Topbar, AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, xOffset, 0.5, 0), Size = UDim2.fromOffset(32, 32),
        BackgroundColor3 = T.ControlBG, BackgroundTransparency = 0.68,
        Image = icon, ImageColor3 = T.TextSub, AutoButtonColor = false, ZIndex = 12,
    })
    Corner(button, 10)
    button.MouseEnter:Connect(function()
        Tween(button, 0.16, {BackgroundTransparency = 0, ImageColor3 = T.TextMain})
    end)
    button.MouseLeave:Connect(function()
        Tween(button, 0.16, {BackgroundTransparency = 0.68, ImageColor3 = T.TextSub})
    end)
    return button
end
local MinimizeButton = IconButton(ICONS.Minimize, -58)
local CloseButton = IconButton(ICONS.Close, -18)

local PageHost = New("Frame", {
    Parent = Content, Position = UDim2.fromOffset(0, 56), Size = UDim2.new(1, 0, 1, -56),
    BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 6,
})

local OpenButton = New("ImageButton", {
    Parent = Screen, Name = "OpenButton", AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 20, 0.5, 0), Size = UDim2.fromOffset(64, 64),
    BackgroundColor3 = T.MainBG, BackgroundTransparency = 1,
    Image = LOGO, ImageColor3 = Color3.fromRGB(255, 255, 255),
    ScaleType = Enum.ScaleType.Fit, ResampleMode = Enum.ResamplerMode.Default, Visible = false, ClipsDescendants = false,
    AutoButtonColor = false, ZIndex = 100,
})
-- The draggable reopen control uses the same freeform cat silhouette.
__KZ_Cozy.OpenLogo = OpenButton
__KZ_Cozy.OpenFallback = New("TextLabel", {Parent = OpenButton, Size = UDim2.fromScale(1,1), BackgroundTransparency = 1,
    Text = "M", Font = Enum.Font.GothamBold, TextSize = 28, TextColor3 = T.TextMain, Visible = LOGO == "", ZIndex = 26})
-- Keep minimized logo colors

New("UIPadding", {
    Parent = OpenButton, PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
    PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8),
})

local watermarkEnabled = true

local Watermark = New("Frame", {
    Parent = Screen, Name = "Watermark", AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -20, 0, 20), Size = UDim2.fromOffset(340, 30),
    BackgroundColor3 = T.SidebarBG, BackgroundTransparency = 0.15,
    Visible = watermarkEnabled and not __KZ_Cozy.Active, ZIndex = 300,
})
Corner(Watermark, 8)
local watermarkStroke = Stroke(Watermark, "Border", 0.25, 1)

local watermarkLabel = New("TextLabel", {
    Parent = Watermark, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
    Text = "Mochi Hub  |  " .. LocalPlayer.DisplayName .. "  |  0 FPS  |  0 ms",
    Font = Enum.Font.GothamSemibold, TextSize = 10, TextColor3 = T.TextMain,
    ZIndex = 301,
})
New("UIPadding", {
    Parent = watermarkLabel, PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
})

__KZ_Cozy.ReopenScale = New("UIScale", {Parent = OpenButton, Scale = 1})
OpenButton.MouseEnter:Connect(function() Tween(__KZ_Cozy.ReopenScale, .2, {Scale = 1.05}, Enum.EasingStyle.Quint) end)
OpenButton.MouseLeave:Connect(function() Tween(__KZ_Cozy.ReopenScale, .2, {Scale = 1}, Enum.EasingStyle.Quint) end)

local openButtonDragging = false
local openButtonDragStart = nil
local openButtonStartPosition = nil
local openButtonDragInput = nil
local openButtonMoved = false
local OPEN_BUTTON_DRAG_THRESHOLD = 6

OpenButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        openButtonDragging = true
        openButtonDragStart = input.Position
        openButtonStartPosition = OpenButton.Position
        openButtonDragInput = input
        openButtonMoved = false
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                openButtonDragging = false
                openButtonDragInput = nil
            end
        end)
    end
end)

OpenButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        openButtonDragInput = input
    end
end)

table.insert(connections, UserInputService.InputChanged:Connect(function(input)
    if not openButtonDragging or input ~= openButtonDragInput then return end
    local delta = input.Position - openButtonDragStart

    if not openButtonMoved then
        if math.abs(delta.X) < OPEN_BUTTON_DRAG_THRESHOLD
            and math.abs(delta.Y) < OPEN_BUTTON_DRAG_THRESHOLD then
            return
        end
        openButtonMoved = true
    end

    local newX = openButtonStartPosition.X.Offset + delta.X
    local newY = openButtonStartPosition.Y.Offset + delta.Y
    OpenButton.Position = UDim2.new(
        openButtonStartPosition.X.Scale, newX,
        openButtonStartPosition.Y.Scale, newY
    )
end))

local DropdownLayer = New("Frame", {
    Parent = Window, Name = "DropdownLayer", Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 350, Visible = false,
})

local SearchResults = New("ScrollingFrame", {
    Parent = DropdownLayer, Name = "SearchResults", Size = UDim2.fromOffset(310, 220),
    BackgroundColor3 = T.SectionBG, Visible = false, ZIndex = 500,
    BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = T.Accent,
    CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    Active = true, ScrollingEnabled = true, ScrollingDirection = Enum.ScrollingDirection.Y,
})
Corner(SearchResults, 10)
local searchResultsStroke = Stroke(SearchResults, "Border", 0.15)
New("UIListLayout", {Parent = SearchResults, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder})
New("UIPadding", {Parent = SearchResults, PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)})
__KZ_QOL.SearchEmpty = New("TextLabel", {
    Parent = SearchResults, LayoutOrder = 100000, Size = UDim2.new(1, 0, 0, 54),
    BackgroundTransparency = 1, Text = "No matching features\nTry another name or description.",
    Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = T.TextSub,
    TextWrapped = true, Visible = false, ZIndex = 501,
})
BindTheme(function() if __KZ_QOL.SearchEmpty.Parent then __KZ_QOL.SearchEmpty.TextColor3 = T.TextSub end end)

__KZ_QOL.ThemeTransitionOverlay = New("Frame", {
    Parent = Window, Name = "ThemeTransition", Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = T.Accent, BackgroundTransparency = 1, BorderSizePixel = 0,
    Visible = false, Active = false, ZIndex = 900,
})
Gradient(__KZ_QOL.ThemeTransitionOverlay, {"Accent3", "Accent", "Accent2"}, 25)
__KZ_QOL.PlayThemeTransition = function(applyTheme)
    __KZ_QOL.ThemeGeneration = (__KZ_QOL.ThemeGeneration or 0) + 1
    local generation = __KZ_QOL.ThemeGeneration
    __KZ_QOL.ThemeTransitionOverlay.Visible = true
    __KZ_QOL.ThemeTransitionOverlay.BackgroundTransparency = 1
    Tween(__KZ_QOL.ThemeTransitionOverlay, 0.12, {BackgroundTransparency = 0.94}, Enum.EasingStyle.Sine)
    task.delay(0.12, function()
        if destroyed or generation ~= __KZ_QOL.ThemeGeneration then return end
        if type(applyTheme) == "function" then pcall(applyTheme) end
        if destroyed or generation ~= __KZ_QOL.ThemeGeneration then return end
        Tween(__KZ_QOL.ThemeTransitionOverlay, 0.28, {BackgroundTransparency = 1}, Enum.EasingStyle.Quint)
        task.delay(0.52, function()
            if generation == __KZ_QOL.ThemeGeneration and __KZ_QOL.ThemeTransitionOverlay.Parent then
                __KZ_QOL.ThemeTransitionOverlay.Visible = false
            end
        end)
    end)
end

local function PositionSearchResults()
    if not SearchResults or not SearchBox or not Window then return end
    local scale=math.max(Scale.Scale,.01)
    local windowPos=Window.AbsolutePosition
    local layerSize=DropdownLayer.AbsoluteSize/scale
    local x=(SearchBox.AbsolutePosition.X-windowPos.X)/scale
    local y=(SearchBox.AbsolutePosition.Y-windowPos.Y+SearchBox.AbsoluteSize.Y)/scale+6
    local width,height=310,math.min(220,math.max(60,layerSize.Y-y-8))
    SearchResults.Size=UDim2.fromOffset(width,height)
    x=math.clamp(x,8,math.max(8,layerSize.X-width-8))
    y=math.clamp(y,8,math.max(8,layerSize.Y-height-8))
    SearchResults.Position=UDim2.fromOffset(x,y)
end

local ToastHost = New("Frame", {
    Parent = Screen, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -18, 1, -18),
    Size = UDim2.fromOffset(340, 320), BackgroundTransparency = 1, ZIndex = 200,
})
New("UIListLayout", {
    Parent = ToastHost, VerticalAlignment = Enum.VerticalAlignment.Bottom,
    HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 8),
})
local function Toast(title, message, duration)
    local life = math.max(tonumber(duration) or 3.2, 0.5)
    local holder = New("Frame", {
        Parent = ToastHost, Size = UDim2.fromOffset(320, 0), BackgroundTransparency = 1,
        ClipsDescendants = true, ZIndex = 201,
    })
    local card = New("CanvasGroup", {
        Parent = holder, Position = UDim2.fromOffset(340, 0), Size = UDim2.fromOffset(320, 86),
        BackgroundColor3 = T.SectionBG, BackgroundTransparency = 0.04,
        GroupTransparency = 1, ClipsDescendants = true, ZIndex = 202,
    })
    Corner(card, 15)
    local cardStroke = Stroke(card, "Border", 0.12, 1.1)
    Gradient(card, {
        function(t) return Mix(t.SectionBG, t.Accent3, 0.13) end,
        "SectionBG",
        function(t) return Mix(t.SectionBG, t.Accent2, 0.11) end,
    }, 0)

    local accent = New("Frame", {
        Parent = card, Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(4, 62),
        BackgroundColor3 = T.Accent, BorderSizePixel = 0, ZIndex = 203,
    })
    Corner(accent, 3)
    Gradient(accent, {"Accent3", "Accent", "Accent2"}, 90)

    local dot = New("Frame", {
        Parent = card, Position = UDim2.fromOffset(26, 15), Size = UDim2.fromOffset(8, 8),
        BackgroundColor3 = T.Accent, BorderSizePixel = 0, ZIndex = 204,
    })
    Corner(dot, 4)
    New("TextLabel", {Parent = dot, Size = UDim2.fromOffset(18,18), Position = UDim2.fromOffset(-5,-5),
        BackgroundTransparency = 1, Text = "♡", Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = T.TextMain, ZIndex = 205})
    local titleLabel = New("TextLabel", {
        Parent = card, Position = UDim2.fromOffset(42, 9), Size = UDim2.new(1, -54, 0, 22),
        BackgroundTransparency = 1, Text = tostring(title or "Notice"), Font = Enum.Font.GothamBold,
        TextSize = 12, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 204,
    })
    local messageLabel = New("TextLabel", {
        Parent = card, Position = UDim2.fromOffset(42, 32), Size = UDim2.new(1, -54, 0, 34),
        BackgroundTransparency = 1, Text = tostring(message or ""), Font = Enum.Font.Gotham,
        TextSize = 10, TextColor3 = T.TextSub, TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 204,
    })
    local progress = New("Frame", {
        Parent = card, Position = UDim2.new(0, 14, 1, -7), Size = UDim2.new(1, -28, 0, 3),
        BackgroundColor3 = T.Accent, BorderSizePixel = 0, ZIndex = 204,
    })
    Corner(progress, 2)
    Gradient(progress, {"Accent3", "Accent", "Accent2"}, 0)
    BindTheme(function()
        if not card.Parent then return end
        cardStroke.Color = T.Border
        dot.BackgroundColor3 = T.Accent
        titleLabel.TextColor3 = T.TextMain
        messageLabel.TextColor3 = T.TextSub
        progress.BackgroundColor3 = T.Accent
    end)

    Tween(holder, 0.22, {Size = UDim2.fromOffset(320, 86)})
    Tween(card, 0.35, {Position = UDim2.fromOffset(0, 0), GroupTransparency = 0})
    Tween(progress, life, {Size = UDim2.new(0, 0, 0, 3)}, Enum.EasingStyle.Linear)
    task.delay(life, function()
        if not card.Parent then return end
        local out = Tween(card, 0.28, {Position = UDim2.fromOffset(340, 0), GroupTransparency = 1})
        if out then out.Completed:Wait() end
        if holder.Parent then holder:Destroy() end
    end)
end

notify = function(title, message, duration)
    if notificationsEnabled then
        Toast(title, message, duration)
    end
end

local SCRIPT_ID = tostring(__KZ_UI_OPTIONS.ScriptId or __KZ_UI_OPTIONS.Game or "Universal")
local ConfigManager = (function()
    local HttpService = game:GetService("HttpService")
    local CM = {
        ScriptId = SCRIPT_ID,
        Root = "MochiHub",
        Folder = "MochiHub/Saves/" .. SCRIPT_ID,
        AutoloadFile = "MochiHub/Saves/" .. SCRIPT_ID .. "/Autoload.txt",
        Flags = {},
        Ignore = { ["Config Name"] = true, ["View Configs"] = true, ["Autoload"] = true },
    }

    local function ensureTree()
        if typeof(makefolder) ~= "function" or typeof(isfolder) ~= "function" then return end
        if not isfolder(CM.Root) then pcall(makefolder, CM.Root) end
        if not isfolder(CM.Root .. "/Saves") then pcall(makefolder, CM.Root .. "/Saves") end
        if not isfolder(CM.Root) then pcall(makefolder, CM.Root) end
        if not isfolder(CM.Folder) then pcall(makefolder, CM.Folder) end
        -- Read-only migration: never overwrite a Mochi save or alter legacy files.
        if not CM.MigrationDone and type(listfiles) == "function" and type(readfile) == "function"
            and type(writefile) == "function" and type(isfile) == "function" then
            CM.MigrationDone = true
            for _, legacyRoot in ipairs({"KZScriptsTestHub", "KZScriptsHub"}) do
                local legacyFolder = legacyRoot .. "/Saves/" .. SCRIPT_ID
                local ok, files = pcall(listfiles, legacyFolder)
                if ok and type(files) == "table" then
                    for _, entry in ipairs(files) do
                        local oldPath = type(entry) == "table" and (entry.Path or entry.path or entry.Name or entry.name) or entry
                        if type(oldPath) == "string" then
                            local name = oldPath:match("([^/\\]+)$")
                            if name and (name:match("%.json$") or name == "Autoload.txt") then
                                local destination = CM.Folder .. "/" .. name
                                if not isfile(destination) then pcall(function() writefile(destination, readfile(oldPath)) end) end
                            end
                        end
                    end
                end
            end
        end
    end

    local function sanitize(name)
        name = tostring(name or ""):gsub("^%s+", ""):gsub("%s+$", "")
        name = name:gsub("[\\/:*?\"<>|]", "_")
        return (name ~= "" and name) or "default"
    end

    local function encode(value)
        local t = typeof(value)
        if t == "Color3" then
            return { Type = "Color3", R = value.R, G = value.G, B = value.B }
        elseif t == "EnumItem" then
            return { Type = "EnumItem", EnumType = tostring(value.EnumType), Name = value.Name }
        elseif t == "table" then
            local out = {}
            for k, v in pairs(value) do out[k] = encode(v) end
            return out
        end
        return value
    end

    local function decode(value)
        if type(value) ~= "table" then return value end
        if value.Type == "Color3" then
            return Color3.new(value.R or 0, value.G or 0, value.B or 0)
        elseif value.Type == "EnumItem" then
            local et = Enum[tostring(value.EnumType):gsub("^Enum%.", "")]
            if et then
                local ok, item = pcall(function() return et[value.Name] end)
                if ok then return item end
            end
            return nil
        end
        local out = {}
        for k, v in pairs(value) do out[k] = decode(v) end
        return out
    end

    function CM.Register(name, control)
        if type(name) == "string" and type(control) == "table" then
            CM.Flags[name] = control
            if __KZ_QOL.BindHomeControl then pcall(__KZ_QOL.BindHomeControl,name,control) end
        end
        return control
    end

    function CM.List()
        local names = {}
        if typeof(listfiles) ~= "function" then return names end
        ensureTree()
        local ok, files = pcall(listfiles, CM.Folder)
        if not ok or type(files) ~= "table" then return names end
        for _, entry in ipairs(files) do
            local path = entry
            if type(entry) == "table" then
                path = entry.Path or entry.path or entry.Name or entry.name or tostring(entry)
            end
            if type(path) == "string" then
                local normalized = path:gsub("\\", "/")
                if not normalized:find("/Session/", 1, true) then
                    local n = path:match("([^/\\]+)%.json$")
                    if n then table.insert(names, n) end
                end
            end
        end
        table.sort(names)
        return names
    end

    function CM.Save(name)
        if typeof(writefile) ~= "function" then return false, "no writefile" end
        ensureTree()
        name = sanitize(name)
        local data = {}
        for flagName, flag in pairs(CM.Flags) do
            if not CM.Ignore[flagName] and type(flag) == "table" and type(flag.Get) == "function" then
                local ok, value = pcall(flag.Get)
                if ok then data[flagName] = encode(value) end
            end
        end
        local ok, encoded = pcall(function() return HttpService:JSONEncode(data) end)
        if not ok then return false, encoded end
        local path = CM.Folder .. "/" .. name .. ".json"
        local wok, err = pcall(writefile, path, encoded)
        return wok, wok and path or err
    end

    function CM.ExportJSON()
        local data = {}
        for flagName, flag in pairs(CM.Flags) do
            if not CM.Ignore[flagName] and type(flag) == "table" and type(flag.Get) == "function" then
                local ok, value = pcall(flag.Get)
                if ok then data[flagName] = encode(value) end
            end
        end
        local ok, encoded = pcall(function() return HttpService:JSONEncode(data) end)
        return ok, ok and encoded or tostring(encoded)
    end

    function CM.Load(name)
        if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then
            return false, "no filesystem"
        end
        ensureTree()
        name = sanitize(name)
        local path = CM.Folder .. "/" .. name .. ".json"
        if not isfile(path) then return false, "not found" end
        local ok, raw = pcall(readfile, path)
        if not ok then return false, raw end
        local dok, data = pcall(function() return HttpService:JSONDecode(raw) end)
        if not dok or type(data) ~= "table" then return false, "bad json" end

        if data["UI Theme"] and CM.Flags["UI Theme"] then
            local decoded = decode(data["UI Theme"])
            pcall(function() CM.Flags["UI Theme"].Set(decoded, true) end)
        end

        local applied = 0
        for flagName, rawValue in pairs(data) do
            if not CM.Ignore[flagName] and flagName ~= "UI Theme" then
                local flag = CM.Flags[flagName]
                if flag and type(flag.Set) == "function" then
                    local value = decode(rawValue)
                    if pcall(function() flag.Set(value, true) end) then
                        applied = applied + 1
                    end
                end
            end
        end
        return true, applied
    end

    function CM.ImportJSON(raw)
        raw = tostring(raw or "")
        if raw:gsub("%s+", "") == "" then
            return false, "paste a JSON config first"
        end

        local dok, data = pcall(function()
            return HttpService:JSONDecode(raw)
        end)
        if not dok or type(data) ~= "table" then
            return false, "invalid JSON"
        end

        -- Accept wrapped configs
        if type(data.flags) == "table" then
            data = data.flags
        elseif type(data.Flags) == "table" then
            data = data.Flags
        end

        local applied = 0
        local skipped = 0

        -- Apply theme first
        if data["UI Theme"] ~= nil and CM.Flags["UI Theme"] then
            local decodedTheme = decode(data["UI Theme"])
            if pcall(function() CM.Flags["UI Theme"].Set(decodedTheme, true) end) then
                applied = applied + 1
            else
                skipped = skipped + 1
            end
        end

        for flagName, rawValue in pairs(data) do
            if flagName ~= "UI Theme" and not CM.Ignore[flagName] then
                local flag = CM.Flags[flagName]
                if flag and type(flag.Set) == "function" then
                    local value = decode(rawValue)
                    if pcall(function() flag.Set(value, true) end) then
                        applied = applied + 1
                    else
                        skipped = skipped + 1
                    end
                else
                    skipped = skipped + 1
                end
            end
        end

        return true, applied, skipped
    end

    function CM.Delete(name)
        if typeof(delfile) ~= "function" or typeof(isfile) ~= "function" then
            return false, "no filesystem"
        end
        name = sanitize(name)
        local path = CM.Folder .. "/" .. name .. ".json"
        if isfile(path) then
            local ok, err = pcall(delfile, path)
            return ok, err
        end
        return false, "not found"
    end

    function CM.SetAutoload(name, enabled)
        if typeof(writefile) ~= "function" then return false end
        ensureTree()
        if enabled then
            pcall(writefile, CM.AutoloadFile, sanitize(name))
        elseif typeof(isfile) == "function" and isfile(CM.AutoloadFile) and typeof(delfile) == "function" then
            pcall(delfile, CM.AutoloadFile)
        end
        return true
    end

    function CM.GetAutoload()
        if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then return nil end
        if isfile(CM.AutoloadFile) then
            local ok, name = pcall(readfile, CM.AutoloadFile)
            if ok and type(name) == "string" and name ~= "" then
                return sanitize(name)
            end
        end
        return nil
    end

    function CM.LoadAutoload()
        local name = CM.GetAutoload()
        if not name then return false, "none" end
        return CM.Load(name)
    end

    -- Session snapshots contain feature values only, separate from named configs and favorites.
    local function SessionScope()
        return tostring((game.GameId and game.GameId~=0 and game.GameId) or game.PlaceId or 0)
    end
    function CM.FeatureSessionPath()
        return CM.Folder.."/Session/"..SessionScope().."-LastSession-v1.json"
    end
    function CM.CaptureFeatureSession()
        local flags, count = {},0
        for name,entry in pairs(__KZ_QOL.HomeControls or {}) do
            local control=entry.Control
            if control and (not entry.Row or entry.Row.Parent) and type(control.Get)=="function" and type(control.Set)=="function" then
                local ok,value=pcall(control.Get)
                if ok then
                    if value==nil and control.__KZType=="keybind" then
                        flags[name]={Type="Unbound"};count+=1
                    elseif value~=nil then
                        local encoded,result=pcall(encode,value)
                        if encoded then flags[name]=result;count+=1 end
                    end
                end
            end
        end
        return {Version=1,ScriptId=SCRIPT_ID,ScopeId=SessionScope(),Flags=flags},count
    end
    function CM.ReadFeatureSession()
        if typeof(readfile)~="function" or typeof(isfile)~="function" then return nil end
        local path=CM.FeatureSessionPath()
        local exists,found=pcall(isfile,path)
        if not exists or not found then return nil end
        local ok,data=pcall(function() return HttpService:JSONDecode(readfile(path)) end)
        if not ok or type(data)~="table" or data.Version~=1 or data.ScriptId~=SCRIPT_ID or data.ScopeId~=SessionScope() or type(data.Flags)~="table" then return nil end
        for name in pairs(data.Flags) do if type(name)~="string" then return nil end end
        return next(data.Flags) and data or nil
    end
    function CM.WriteFeatureSession(data)
        if typeof(writefile)~="function" or typeof(makefolder)~="function" or typeof(isfolder)~="function" then return false,"unavailable" end
        ensureTree()
        local folder=CM.Folder.."/Session"
        local made,problem=pcall(function() if not isfolder(folder) then makefolder(folder) end end)
        if not made then return false,problem end
        local ok,raw=pcall(function() return HttpService:JSONEncode(data) end)
        if not ok then return false,raw end
        return pcall(writefile,CM.FeatureSessionPath(),raw)
    end
    function CM.ApplyFeatureSession(data,onlyName,appliedNames)
        if type(data)~="table" or data.Version~=1 or data.ScriptId~=SCRIPT_ID or data.ScopeId~=SessionScope() or type(data.Flags)~="table" then return false,0,0 end
        local applied,skipped=0,0
        for name,raw in pairs(data.Flags) do
            if (not onlyName or onlyName==name) and (not appliedNames or not appliedNames[name]) then
                local entry=__KZ_QOL.HomeControls and __KZ_QOL.HomeControls[name]
                local control=entry and entry.Control
                if control and (not entry.Row or entry.Row.Parent) and type(control.Set)=="function" and type(control.Get)=="function" then
                    local unbound=type(raw)=="table" and raw.Type=="Unbound"
                    local ok,value=pcall(decode,raw)
                    if unbound then value=nil end
                    local got,current=pcall(control.Get)
                    local valid=ok and got and (not unbound or control.__KZType=="keybind")
                    if control.__KZType=="keybind" then valid=valid and (unbound or typeof(value)=="EnumItem")
                    elseif type(current)=="boolean" then valid=valid and type(value)=="boolean"
                    elseif current~=nil then valid=valid and typeof(value)==typeof(current) end
                    if valid and (value~=nil or unbound) and pcall(control.Set,value,true) then
                        applied+=1
                        if appliedNames then appliedNames[name]=true end
                    else skipped+=1 end
                else skipped+=1 end
            end
        end
        return true,applied,skipped
    end


    ensureTree()
    return CM
end)()

local function CreatePage(name)
    local page = New("CanvasGroup", {
        Parent = PageHost, Name = name .. "Page", Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1, Visible = false, GroupTransparency = 1,
    })
    local scroll = New("ScrollingFrame", {
        Parent = page, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
        BorderSizePixel = 0, ScrollBarThickness = 6, ScrollBarImageColor3 = T.Accent,
        Active = true, ScrollingEnabled = true, ScrollingDirection = Enum.ScrollingDirection.Y,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,

        CanvasSize = UDim2.fromOffset(0, 0),
        ScrollBarImageTransparency = 0.4,
    })
    New("UIPadding", {
        Parent = scroll, PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 16),
        PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 12),
    })

    local bodyLayout = New("UIListLayout", {Parent = scroll, Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder})

    pages[name] = {Name = name, Group = page, Scroll = scroll, Body = scroll, BodyLayout = bodyLayout, Searchables = {}, FavoriteCounts = {}}
    BindTheme(function()
        if scroll.Parent then scroll.ScrollBarImageColor3 = T.Accent end
    end)
    return pages[name]
end

-- Frosted controls use a light-catching overlay plus deliberate motion so the
-- artwork remains visible instead of being hidden behind opaque rectangles.
__KZ_QOL.ApplyGlassControl = function(control, radius)
    if not control or not control.Parent then return end
    control.BackgroundTransparency = 0.18
    control.ClipsDescendants = true
    local controlScale = New("UIScale", {Parent = control, Scale = 1})
    local glint = New("Frame", {
        Parent = control, Size = UDim2.new(1, -2, 0.48, 0), Position = UDim2.fromOffset(1, 1),
        BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.91,
        BorderSizePixel = 0, Active = false, ZIndex = (control.ZIndex or 1) + 1,
    })
    Corner(glint, radius or 9)
    New("UIGradient", {
        Parent = glint, Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.28),
            NumberSequenceKeypoint.new(1, 1),
        }),
    })
    control.MouseEnter:Connect(function()
        Tween(control, 0.16, {BackgroundTransparency = 0.22}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        Tween(controlScale, 0.16, {Scale = 1.006}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        Tween(glint, 0.16, {BackgroundTransparency = 0.9}, Enum.EasingStyle.Sine)
    end)
    control.MouseLeave:Connect(function()
        Tween(control, 0.18, {BackgroundTransparency = 0.18}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        Tween(controlScale, 0.18, {Scale = 1}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        Tween(glint, 0.18, {BackgroundTransparency = 0.91}, Enum.EasingStyle.Sine)
    end)
    if control:IsA("GuiButton") then
        control.MouseButton1Down:Connect(function()
            Tween(controlScale, 0.07, {Scale = 0.97}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        end)
        control.MouseButton1Up:Connect(function()
            Tween(controlScale, 0.16, {Scale = 1.006}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        end)
    end
    BindTheme(function()
        if glint.Parent then glint.BackgroundColor3 = Color3.new(1, 1, 1) end
    end)
end

local function Section(page, title, subtitle, widthScale)
    local card = New("Frame", {
        Parent = page.Body, Size = UDim2.new(widthScale or 1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = T.SectionBG,
        BackgroundTransparency = T.GlassTransparency,
    })
    Corner(card, 14)
    Gradient(card, {
        function(t) return Mix(t.SectionBG, t.Accent3, 0.10) end,
        "SectionBG",
        function(t) return Mix(t.SectionBG, t.Accent2, 0.09) end,
    }, 18)
    local cardStroke = Stroke(card, "Border", 0.62, 1)
    Gradient(cardStroke, {"Accent", "Border", "Accent2"}, 45, NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.5, 0.6),
        NumberSequenceKeypoint.new(1, 0.2)
    }))
    New("UIPadding", {
        Parent = card, PaddingTop = UDim.new(0, 14), PaddingBottom = UDim.new(0, 14),
        PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14),
    })
    New("UIListLayout", {Parent = card, Padding = UDim.new(0, 9), SortOrder = Enum.SortOrder.LayoutOrder})
    card.MouseEnter:Connect(function()
        Tween(card, 0.18, {BackgroundTransparency = math.max(.2, T.GlassTransparency - .025)}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    end)
    card.MouseLeave:Connect(function()
        Tween(card, 0.2, {BackgroundTransparency = T.GlassTransparency}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    end)
    local heading = New("Frame", {
        Parent = card, Name = "SectionHeading", Size = UDim2.new(1, 0, 0, subtitle and 42 or 25), BackgroundTransparency = 1,
    })
    local accent = New("Frame", {
        Parent = heading, Position = UDim2.fromOffset(0, 2), Size = UDim2.fromOffset(3, 18),
        BackgroundColor3 = T.Accent, BorderSizePixel = 0,
    })
    Corner(accent, 3)
    Gradient(accent, {"Accent", "Accent2"}, 90)
    local titleLabel = New("TextLabel", {
        Parent = heading, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -133, 0, 22),
        BackgroundTransparency = 1, Text = title, Font = Enum.Font.GothamSemibold,
        TextSize = 13, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    })
    local subLabel
    if subtitle then
        subLabel = New("TextLabel", {
            Parent = heading, Position = UDim2.fromOffset(12, 22), Size = UDim2.new(1, -133, 0, 17),
            BackgroundTransparency = 1, Text = subtitle, Font = Enum.Font.Gotham,
            TextSize = 9, TextColor3 = T.TextSub, TextXAlignment = Enum.TextXAlignment.Left,
        })
    end
    local resetButton = New("TextButton", {
        Parent = heading, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -32, 0, 0),
        Size = UDim2.fromOffset(76, 24), BackgroundColor3 = T.ControlBG,
        BackgroundTransparency = 0.16, Text = "↻  Reset", Font = Enum.Font.GothamMedium,
        TextSize = 9, TextColor3 = T.TextSub, AutoButtonColor = false, Visible = false,
    })
    Corner(resetButton, 8)
    local resetStroke = Stroke(resetButton, "Border", 0.36)
    __KZ_SectionControls[card] = {Button = resetButton, Entries = {}, Title = tostring(title or "Section")}
    resetButton.MouseEnter:Connect(function()
        Tween(resetButton, 0.15, {BackgroundTransparency = 0, TextColor3 = T.TextMain})
    end)
    resetButton.MouseLeave:Connect(function()
        Tween(resetButton, 0.15, {BackgroundTransparency = 0.16, TextColor3 = T.TextSub})
    end)
    resetButton.MouseButton1Click:Connect(function()
        local registry = __KZ_SectionControls[card]
        local changed = 0
        for _, entry in ipairs(registry and registry.Entries or {}) do
            if entry.Control and type(entry.Control.Set) == "function" then
                local ok = pcall(function() entry.Control.Set(entry.Default, true) end)
                if ok then changed = changed + 1 end
            end
        end
        Toast("Section reset", tostring(title or "Section") .. " restored " .. tostring(changed) .. " control" .. (changed == 1 and "." or "s."), 3)
    end)
    BindTheme(function()
        if card.Parent then
            card.BackgroundColor3 = T.SectionBG; card.BackgroundTransparency = T.GlassTransparency; accent.BackgroundColor3 = T.Accent
            titleLabel.TextColor3 = T.TextMain
            if subLabel then subLabel.TextColor3 = T.TextSub end
            resetButton.BackgroundColor3 = T.ControlBG
            resetButton.TextColor3 = T.TextSub
            resetStroke.Color = T.Border
        end
    end)
    if __KZ_QOL.Collapsible then __KZ_QOL.Collapsible(card, heading) end
    return card
end

local function RegisterSectionControl(card, control, defaultValue)
    local registry = __KZ_SectionControls[card]
    if not registry or type(control) ~= "table" or type(control.Set) ~= "function" then return control end
    table.insert(registry.Entries, {Control = control, Default = defaultValue})
    registry.Button.Visible = true
    return control
end

local function ElementBase(page, parent, label, height)
    local row = New("Frame", {
        Parent = parent, Size = UDim2.new(1, 0, 0, height or 44),
        BackgroundColor3 = T.ElementBG, BackgroundTransparency = T.RowTransparency,
    })
    Corner(row, 10)
    local rowGlint = New("Frame", {
        Parent = row, Size = UDim2.new(1, -2, 0.42, 0), Position = UDim2.fromOffset(1, 1),
        BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.94, BorderSizePixel = 0, Active = false,
    })
    Corner(rowGlint, 9)
    New("UIGradient", {Parent = rowGlint, Rotation = 90, Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 1),
    })})
    Gradient(row, {
        function(t) return Mix(t.ElementBG, t.Accent3, .07) end,
        "ElementBG",
        function(t) return Mix(t.ElementBG, t.Accent2, .065) end,
    }, 0)
    local outline = Stroke(row, "Border", 0.72)
    local rowScale = New("UIScale", {Parent = row, Scale = 1})
    local hoverEdge = New("Frame", {
        Parent = row, Position = UDim2.fromOffset(5, 10), Size = UDim2.fromOffset(2, (height or 44) - 20),
        BackgroundColor3 = T.Accent, BackgroundTransparency = 0.72,
        BorderSizePixel = 0, ZIndex = 2,
    })
    Corner(hoverEdge, 999)
    Gradient(hoverEdge, {"Accent3", "Accent", "Accent2"}, 90)
    local favoriteCount = (page.FavoriteCounts[label] or 0) + 1
    page.FavoriteCounts[label] = favoriteCount
    local favoriteKey = tostring(page.Name or "Page") .. "/" .. tostring(label) .. (favoriteCount > 1 and (" #" .. tostring(favoriteCount)) or "")
    local searchable = {Object = row, Text = string.lower(label), Label = label, Page = page.Name, Key = favoriteKey}
    table.insert(page.Searchables, searchable)
    if __KZ_QOL.RegisterFavoriteRow then __KZ_QOL.RegisterFavoriteRow(page, label, row, searchable) end
    row.MouseEnter:Connect(function()
        Tween(row, 0.16, {BackgroundColor3 = T.ElementHoverBG, BackgroundTransparency = math.max(.35, T.RowTransparency - .06)})
        Tween(rowScale, 0.18, {Scale = 1.004}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        Tween(hoverEdge, 0.18, {BackgroundTransparency = 0.03}, Enum.EasingStyle.Sine)
        Tween(rowGlint, 0.18, {BackgroundTransparency = 0.9}, Enum.EasingStyle.Sine)
    end)
    row.MouseLeave:Connect(function()
        Tween(row, 0.18, {BackgroundColor3 = T.ElementBG, BackgroundTransparency = T.RowTransparency})
        Tween(rowScale, 0.18, {Scale = 1}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        Tween(hoverEdge, 0.18, {BackgroundTransparency = 0.72}, Enum.EasingStyle.Sine)
        Tween(rowGlint, 0.18, {BackgroundTransparency = 0.94}, Enum.EasingStyle.Sine)
    end)
    BindTheme(function()
        if row.Parent then
            row.BackgroundColor3 = T.ElementBG
            row.BackgroundTransparency = T.RowTransparency
            rowGlint.BackgroundColor3 = Color3.new(1, 1, 1)
            outline.Color = T.Border
            hoverEdge.BackgroundColor3 = T.Accent
        end
    end)
    return row
end

local function Toggle(page, parentCard, label, default, onChanged)
    local state = default == true
    local row = ElementBase(page, parentCard, label, 44, "Toggle")
    local text = New("TextLabel", {
        Parent = row, Position = UDim2.fromOffset(13, 0), Size = UDim2.new(1, -72, 1, 0),
        BackgroundTransparency = 1, Text = label, Font = Enum.Font.Gotham,
        TextSize = 11, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    })
    local track = New("Frame", {
        Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.fromOffset(38, 20), BackgroundColor3 = state and T.Accent or T.ControlBG,
    })
    Corner(track, 10)
    Stroke(track, "Border", .25, 1)
    Gradient(track, {"Accent", "Accent2"}, 0)
    local knob = New("Frame", {
        Parent = track, AnchorPoint = Vector2.new(0, 0.5),
        Position = state and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
        Size = UDim2.fromOffset(15, 15), BackgroundColor3 = state and T.MainBG or T.TextSub,
    })
    Corner(knob, 8)
    local knobScale = New("UIScale", {Parent = knob, Scale = 1})
    local knobGlow = Stroke(knob, "Accent2", state and 0.28 or 1, 1.4)
    local click = New("TextButton", {
        Parent = row, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        Text = "", AutoButtonColor = false, ZIndex = 4,
    })
    local function Paint(animate)
        local duration = animate and 0.2 or 0
        Tween(track, duration, {BackgroundColor3 = state and T.Accent or T.ControlBG})
        Tween(knob, duration, {
            Position = state and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
            BackgroundColor3 = state and T.MainBG or T.TextSub,
        }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        Tween(knobGlow, duration, {Transparency = state and 0.28 or 1})
    end
    local function SetState(value, animate, fire)
        state = value == true
        Paint(animate)
        if fire and onChanged then
            task.spawn(function() pcall(onChanged, state) end)
        end
        if __KZ_QOL.UpdateActiveUI then task.defer(__KZ_QOL.UpdateActiveUI) end
    end
    click.MouseButton1Click:Connect(function()
        SetState(not state, true, true)
    end)
    click.MouseButton1Down:Connect(function()
        Tween(knobScale, 0.08, {Scale = 0.94}, Enum.EasingStyle.Quad)
    end)
    click.MouseButton1Up:Connect(function()
        Tween(knobScale, 0.16, {Scale = 1}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    end)
    BindTheme(function()
        if row.Parent then text.TextColor3 = T.TextMain; Paint(false) end
    end)
    local control = {
        Get = function() return state end,
        Set = function(value, fire) SetState(value, true, fire == nil and true or fire) end,
        __KZType = "toggle",
        __KZPage = page.Name,
        __KZLabel = label,
        __KZRow = row,
    }
    table.insert(__KZ_QOL.ToggleRegistry, control)
    if __KZ_QOL.UpdateActiveUI then task.defer(__KZ_QOL.UpdateActiveUI) end
    return control
end

local function Slider(page, parentCard, label, min, max, value, suffix, onChanged, increment)
    min = tonumber(min) or 0
    max = tonumber(max) or 100
    if min > max then min, max = max, min end

    local step = math.abs(tonumber(increment) or 0.1)
    if step <= 0 then step = 0.1 end

    local precision = 0
    for digits = 0, 6 do
        local scaled = step * (10 ^ digits)
        if math.abs(scaled - math.floor(scaled + 0.5)) < 0.000001 then
            precision = digits
            break
        end
        precision = digits
    end

    local function SnapValue(raw)
        local number = tonumber(raw) or min
        number = math.clamp(number, min, max)
        local snapped = min + (math.floor(((number - min) / step) + 0.5) * step)
        return math.clamp(snapped, min, max)
    end

    local function FormatNumber(number)
        local text = string.format('%.' .. tostring(precision) .. 'f', tonumber(number) or 0)
        if precision > 0 then
            text = text:gsub('(%..-)0+$', '%1'):gsub('%.$', '')
        end
        return text
    end

    local current = SnapValue(value or min)
    local editingValue = false
    local row = ElementBase(page, parentCard, label, 62, "Slider")
    local title = New("TextLabel", {
        Parent = row, Position = UDim2.fromOffset(13, 5), Size = UDim2.new(1, -104, 0, 22),
        BackgroundTransparency = 1, Text = label, Font = Enum.Font.Gotham,
        TextSize = 11, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    })
    local valueText = New("TextBox", {
        Parent = row, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 5),
        Size = UDim2.fromOffset(82, 23), BackgroundColor3 = T.ControlBG,
        BackgroundTransparency = 0.18, BorderSizePixel = 0,
        Text = FormatNumber(current) .. (suffix or ""), Font = Enum.Font.GothamSemibold,
        TextSize = 10, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Center,
        ClearTextOnFocus = false, MultiLine = false, ZIndex = 5,
    })
    Corner(valueText, 7)
    Stroke(valueText, "Border", 0.32)
    __KZ_QOL.ApplyGlassControl(valueText, 7)

    local track = New("TextButton", {
        Parent = row, Position = UDim2.new(0, 13, 1, -19), Size = UDim2.new(1, -26, 0, 7),
        BackgroundColor3 = T.ControlBG, Text = "", AutoButtonColor = false,
    })
    Corner(track, 4)
    local fill = New("Frame", {
        Parent = track, Size = UDim2.new((current - min) / math.max(max - min, 0.0001), 0, 1, 0),
        BackgroundColor3 = T.Accent, BorderSizePixel = 0,
    })
    Corner(fill, 4)
    Gradient(fill, {"Accent3", "Accent", "Accent2"}, 0)
    local knob = New("Frame", {
        Parent = fill, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5),
        Size = UDim2.fromOffset(13, 13), BackgroundColor3 = T.TextMain,
    })
    Corner(knob, 7)
    Stroke(knob, "Accent", 0, 2)

    local dragging = false

    local function RefreshValueText()
        valueText.Text = FormatNumber(current) .. (editingValue and "" or (suffix or ""))
    end

    local function SetValue(newValue, fire)
        current = SnapValue(newValue)
        local alpha = (current - min) / math.max(max - min, 0.0001)
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        RefreshValueText()
        if fire and onChanged then
            task.spawn(function() pcall(onChanged, current) end)
        end
    end

    local function Update(inputX)
        local width = math.max(track.AbsoluteSize.X, 1)
        local alpha = math.clamp((inputX - track.AbsolutePosition.X) / width, 0, 1)
        SetValue(min + ((max - min) * alpha), true)
    end

    -- Type exact value
    valueText.Focused:Connect(function()
        editingValue = true
        valueText.Text = FormatNumber(current)
        task.defer(function()
            if not valueText:IsFocused() then return end
            pcall(function()
                valueText.SelectionStart = 1
                valueText.CursorPosition = #valueText.Text + 1
            end)
        end)
    end)

    valueText.FocusLost:Connect(function()
        local typedText = tostring(valueText.Text or ''):gsub(',', '.')
        local typedNumber = tonumber(typedText)
        if not typedNumber then
            local numericPart = typedText:match('[-+]?%d*%.?%d+')
            typedNumber = tonumber(numericPart)
        end

        editingValue = false
        if typedNumber then
            SetValue(typedNumber, true)
        else
            RefreshValueText()
        end
    end)

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            Update(input.Position.X)
        end
    end)
    table.insert(connections, UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            Update(input.Position.X)
        end
    end))
    table.insert(connections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end))
    BindTheme(function()
        if row.Parent then
            title.TextColor3 = T.TextMain
            valueText.TextColor3 = T.TextMain
            valueText.BackgroundColor3 = T.ControlBG
            track.BackgroundColor3 = T.ControlBG
            fill.BackgroundColor3 = T.Accent
            knob.BackgroundColor3 = T.TextMain
        end
    end)
    return {
        Get = function() return current end,
        Set = function(v, fire) SetValue(v, fire == nil and true or fire) end,
    }
end

local function RangeSlider(page, parentCard, label, min, max, minValue, maxValue, suffix, onChanged, increment)
    min = tonumber(min) or 0
    max = tonumber(max) or 100
    if min > max then min, max = max, min end

    local step = math.abs(tonumber(increment) or 0.1)
    if step <= 0 then step = 0.1 end

    local precision = 0
    for digits = 0, 6 do
        local scaled = step * (10 ^ digits)
        if math.abs(scaled - math.floor(scaled + 0.5)) < 0.000001 then
            precision = digits
            break
        end
        precision = digits
    end

    local function Snap(raw)
        local number = math.clamp(tonumber(raw) or min, min, max)
        local snapped = min + (math.floor(((number - min) / step) + 0.5) * step)
        return math.clamp(snapped, min, max)
    end

    local function Format(number)
        local text = string.format('%.' .. tostring(precision) .. 'f', tonumber(number) or 0)
        if precision > 0 then
            text = text:gsub('(%..-)0+$', '%1'):gsub('%.$', '')
        end
        return text
    end

    local currentMin = Snap(minValue == nil and min or minValue)
    local currentMax = Snap(maxValue == nil and max or maxValue)
    if currentMin > currentMax then currentMin, currentMax = currentMax, currentMin end

    local row = ElementBase(page, parentCard, label, 76, "RangeSlider")
    local title = New("TextLabel", {
        Parent = row, Position = UDim2.fromOffset(13, 5), Size = UDim2.new(0.52, 0, 0, 22),
        BackgroundTransparency = 1, Text = label, Font = Enum.Font.Gotham,
        TextSize = 11, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    })
    local valueText = New("TextLabel", {
        Parent = row, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 5),
        Size = UDim2.fromOffset(128, 22), BackgroundTransparency = 1,
        Text = Format(currentMin) .. (suffix or "") .. "  –  " .. Format(currentMax) .. (suffix or ""),
        Font = Enum.Font.GothamSemibold, TextSize = 10, TextColor3 = T.TextMain,
        TextXAlignment = Enum.TextXAlignment.Right,
    })
    local track = New("TextButton", {
        Parent = row, Position = UDim2.new(0, 13, 1, -22), Size = UDim2.new(1, -26, 0, 7),
        BackgroundColor3 = T.ControlBG, Text = "", AutoButtonColor = false,
    })
    Corner(track, 4)
    local fill = New("Frame", {
        Parent = track, BackgroundColor3 = T.Accent, BorderSizePixel = 0,
    })
    Corner(fill, 4)
    Gradient(fill, {"Accent3", "Accent", "Accent2"}, 0)

    local minKnob = New("TextButton", {
        Parent = track, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14),
        BackgroundColor3 = T.TextMain, Text = "", AutoButtonColor = false, ZIndex = 5,
    })
    Corner(minKnob, 7)
    Stroke(minKnob, "Accent", 0, 2)
    local maxKnob = New("TextButton", {
        Parent = track, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14),
        BackgroundColor3 = T.TextMain, Text = "", AutoButtonColor = false, ZIndex = 5,
    })
    Corner(maxKnob, 7)
    Stroke(maxKnob, "Accent2", 0, 2)

    local dragging = nil
    local function Alpha(value)
        return (value - min) / math.max(max - min, 0.0001)
    end
    local function Refresh()
        local minAlpha = Alpha(currentMin)
        local maxAlpha = Alpha(currentMax)
        fill.Position = UDim2.new(minAlpha, 0, 0, 0)
        fill.Size = UDim2.new(math.max(maxAlpha - minAlpha, 0), 0, 1, 0)
        minKnob.Position = UDim2.new(minAlpha, 0, 0.5, 0)
        maxKnob.Position = UDim2.new(maxAlpha, 0, 0.5, 0)
        valueText.Text = Format(currentMin) .. (suffix or "") .. "  –  " .. Format(currentMax) .. (suffix or "")
    end
    local function SetValues(newMin, newMax, fire)
        local a = Snap(newMin)
        local b = Snap(newMax)
        if a > b then
            if dragging == 'min' then a = b else b = a end
        end
        currentMin, currentMax = a, b
        Refresh()
        if fire and onChanged then
            task.spawn(function() pcall(onChanged, currentMin, currentMax) end)
        end
    end
    local function Update(which, inputX)
        local alpha = math.clamp((inputX - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        local value = min + ((max - min) * alpha)
        if which == 'min' then
            SetValues(value, currentMax, true)
        else
            SetValues(currentMin, value, true)
        end
    end
    local function Begin(which, input)
        dragging = which
        Update(which, input.Position.X)
    end

    minKnob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            Begin('min', input)
        end
    end)
    maxKnob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            Begin('max', input)
        end
    end)
    track.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local alpha = math.clamp((input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        local value = min + ((max - min) * alpha)
        local which = math.abs(value - currentMin) <= math.abs(value - currentMax) and 'min' or 'max'
        Begin(which, input)
    end)

    table.insert(connections, UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            Update(dragging, input.Position.X)
        end
    end))
    table.insert(connections, UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = nil
        end
    end))

    BindTheme(function()
        if row.Parent then
            title.TextColor3 = T.TextMain
            valueText.TextColor3 = T.TextMain
            track.BackgroundColor3 = T.ControlBG
            fill.BackgroundColor3 = T.Accent
            minKnob.BackgroundColor3 = T.TextMain
            maxKnob.BackgroundColor3 = T.TextMain
            Refresh()
        end
    end)
    Refresh()

    return {
        Get = function() return {Min = currentMin, Max = currentMax} end,
        Set = function(value, fire)
            if type(value) ~= 'table' then return end
            SetValues(value.Min or value[1] or currentMin, value.Max or value[2] or currentMax, fire == nil and true or fire)
        end,
    }
end

local activeDropdown
local activeColorPopup
local function Dropdown(page, parentCard, label, options, default, onChanged)
    local selected = default or options[1]
    local row = ElementBase(page, parentCard, label, 44, "Dropdown")
    row.ClipsDescendants = false
    local title = New("TextLabel", {
        Parent = row, Position = UDim2.fromOffset(13, 0), Size = UDim2.new(0.48, 0, 1, 0),
        BackgroundTransparency = 1, Text = label, Font = Enum.Font.Gotham,
        TextSize = 11, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    })
    local box = New("TextButton", {
        Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(132, 28), BackgroundColor3 = T.ControlBG,
        BackgroundTransparency = 0.18,
        Text = selected, TextColor3 = T.TextMain, Font = Enum.Font.GothamMedium,
        TextSize = 10, AutoButtonColor = false, ZIndex = 10,
    })
    Corner(box, 9)
    Stroke(box, "Border", 0.35)
    __KZ_QOL.ApplyGlassControl(box, 9)

    local menuHeight = math.min(#options * 31 + 12, 205)
    local menu = New("ScrollingFrame", {
        Parent = DropdownLayer, Size = UDim2.fromOffset(170, menuHeight),
        BackgroundColor3 = T.SectionBG, Visible = false, ZIndex = 400,
        BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = T.Accent,
        CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Active = true, ScrollingEnabled = true, ScrollingDirection = Enum.ScrollingDirection.Y,
    })
    Corner(menu, 12)
    Stroke(menu, "Border", 0.08)
    New("UIPadding", {
        Parent = menu, PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6),
        PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6),
    })
    New("UIListLayout", {Parent = menu, Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder})

    local function PositionMenu()
        local windowPos = Window.AbsolutePosition
        local scale = math.max(Scale.Scale, .01)
        local layerSize = DropdownLayer.AbsoluteSize / scale
        local menuWidth = menu.AbsoluteSize.X > 0 and menu.AbsoluteSize.X / scale or 170
        local finalHeight = menuHeight
        local x = (box.AbsolutePosition.X - windowPos.X + box.AbsoluteSize.X) / scale - menuWidth
        local y = (box.AbsolutePosition.Y - windowPos.Y + box.AbsoluteSize.Y) / scale + 6
        if y + finalHeight > layerSize.Y - 8 then
            y = (box.AbsolutePosition.Y - windowPos.Y) / scale - finalHeight - 6
        end
        x = math.clamp(x, 8, math.max(8, layerSize.X - menuWidth - 8))
        y = math.clamp(y, 8, math.max(8, layerSize.Y - finalHeight - 8))
        menu.Position = UDim2.fromOffset(x, y)
    end

    for _, option in ipairs(options) do
        local item = New("TextButton", {
            Parent = menu, Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = T.ElementBG,
            BackgroundTransparency = 1, Text = option, TextColor3 = T.TextSub,
            Font = Enum.Font.Gotham, TextSize = 10, AutoButtonColor = false, ZIndex = 401,
        })
        Corner(item, 8)
        item.MouseEnter:Connect(function() Tween(item, 0.12, {BackgroundTransparency = 0, TextColor3 = T.TextMain}) end)
        item.MouseLeave:Connect(function() Tween(item, 0.12, {BackgroundTransparency = 1, TextColor3 = T.TextSub}) end)
        item.MouseButton1Click:Connect(function()
            selected = option; box.Text = option; menu.Visible = false; activeDropdown = nil; DropdownLayer.Visible = false
            if onChanged then onChanged(option) end
        end)
        BindTheme(function()
            if item.Parent then item.BackgroundColor3 = T.ElementBG; item.TextColor3 = T.TextSub end
        end)
    end
    box.MouseButton1Click:Connect(function()
        if activeDropdown and activeDropdown ~= menu then activeDropdown.Visible = false end
        if activeColorPopup then activeColorPopup.Visible = false; activeColorPopup = nil end
        PositionMenu()
        menu.Visible = not menu.Visible
        DropdownLayer.Visible = menu.Visible
        activeDropdown = menu.Visible and menu or nil
        if menu.Visible and not __KZ_Cozy.Reduced then
            menu.Size = UDim2.fromOffset(170, math.min(32, menuHeight))
            Tween(menu, .22, {Size = UDim2.fromOffset(170, menuHeight)}, Enum.EasingStyle.Quint)
        end
    end)
    BindTheme(function()
        if row.Parent then
            title.TextColor3 = T.TextMain; box.BackgroundColor3 = T.ControlBG
            box.TextColor3 = T.TextMain; menu.BackgroundColor3 = T.SectionBG
            menu.ScrollBarImageColor3 = T.Accent
        end
    end)
    local function SetSelected(value, fire)
        if label == "UI Theme" then value = __KZ_Cozy.ThemeName(value) end
        if label == "Cursor" and tostring(value):find("Hello Kitty", 1, true) then value = "Mochi Paw" end
        if value == nil then return end
        selected = value
        box.Text = tostring(value)
        if fire and onChanged then
            task.spawn(function() pcall(onChanged, selected) end)
        end
    end
    return {
        Get = function() return selected end,
        Set = function(value, fire) SetSelected(value, fire == nil and true or fire) end,
        Refresh = function(newOptions)
            if type(newOptions) ~= "table" then return end
            options = newOptions
            for _, child in ipairs(menu:GetChildren()) do
                if child:IsA("TextButton") then child:Destroy() end
            end
            for _, option in ipairs(options) do
                local optionButton = New("TextButton", {
                    Parent = menu, Size = UDim2.new(1, -8, 0, 28), BackgroundColor3 = T.ElementBG,
                    Text = "  " .. tostring(option), TextColor3 = T.TextMain, Font = Enum.Font.Gotham,
                    TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, ZIndex = 60,
                })
                Corner(optionButton, 8)
                optionButton.MouseButton1Click:Connect(function()
                    SetSelected(option, true)
                    menu.Visible = false
                    DropdownLayer.Visible = false
                    activeDropdown = nil
                end)
            end
            menu.CanvasSize = UDim2.new(0, 0, 0, #options * 32)
        end,
    }
end

local function Button(page, parentCard, label, emphasized, action)
    local row=ElementBase(page,parentCard,label,40,"Button")
    local text=New("TextLabel", {Parent=row,Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-46,1,0),
        BackgroundTransparency=1,Text=label,Font=Enum.Font.GothamSemibold,TextSize=11,
        TextColor3=emphasized and T.Accent3 or T.TextMain,TextXAlignment=Enum.TextXAlignment.Left})
    local arrow=New("TextLabel", {Parent=row,AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,-10,.5,0),
        Size=UDim2.fromOffset(18,24),BackgroundTransparency=1,Text="›",Font=Enum.Font.Gotham,
        TextSize=22,TextColor3=T.TextSub})
    local scale=New("UIScale", {Parent=row,Scale=1})
    local click=New("TextButton", {Parent=row,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
        Text="",AutoButtonColor=false,ZIndex=4})
    click.MouseButton1Down:Connect(function() Tween(scale,.08,{Scale=.985}) end)
    click.MouseButton1Up:Connect(function() Tween(scale,.18,{Scale=1}) end)
    row.MouseLeave:Connect(function() Tween(scale,.18,{Scale=1}) end)
    click.MouseButton1Click:Connect(function()
        if action then action() else Toast("Mochi Hub", "No action is assigned to " .. label .. ".") end
    end)
    BindTheme(function() if row.Parent then text.TextColor3=emphasized and T.Accent3 or T.TextMain;arrow.TextColor3=T.TextSub end end)
end

local function Textbox(page, parentCard, label, placeholder, default, onChanged)
    local row = ElementBase(page, parentCard, label, 50, "Textbox")
    local title = New("TextLabel", {
        Parent = row, Position = UDim2.fromOffset(13, 0), Size = UDim2.new(0.42, 0, 1, 0),
        BackgroundTransparency = 1, Text = label, Font = Enum.Font.Gotham,
        TextSize = 11, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    })
    local box = New("TextBox", {
        Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(150, 28), BackgroundColor3 = T.ControlBG,
        BackgroundTransparency = 0.18,
        Text = tostring(default or ""), PlaceholderText = placeholder or "Enter text...",
        PlaceholderColor3 = T.TextSub, TextColor3 = T.TextMain, Font = Enum.Font.Gotham,
        TextSize = 10, ClearTextOnFocus = false, ZIndex = 10,
    })
    Corner(box, 9)
    Stroke(box, "Border", 0.35)
    __KZ_QOL.ApplyGlassControl(box, 9)
    box.FocusLost:Connect(function(enterPressed)
        if onChanged then
            task.spawn(function() pcall(onChanged, box.Text, enterPressed) end)
        end
    end)
    BindTheme(function()
        if row.Parent then
            title.TextColor3 = T.TextMain
            box.BackgroundColor3 = T.ControlBG
            box.TextColor3 = T.TextMain
            box.PlaceholderColor3 = T.TextSub
        end
    end)
    return {
        Get = function() return box.Text end,
        Set = function(text, fire)
            box.Text = tostring(text or "")
            if fire and onChanged then
                task.spawn(function() pcall(onChanged, box.Text, false) end)
            end end,
    }
end

local function Keybind(page, parentCard, label, defaultKey, onChanged)
    local current
    if defaultKey == "None" or defaultKey == false then
        current = nil -- starts unbound; user can click the box to set one
    else
        current = defaultKey or Enum.KeyCode.E
        if typeof(current) == "string" then
            current = Enum.KeyCode[current] or Enum.KeyCode.E
        end
    end
    local listening = false
    local row = ElementBase(page, parentCard, label, 44, "Keybind")
    local title = New("TextLabel", {
        Parent = row, Position = UDim2.fromOffset(13, 0), Size = UDim2.new(0.48, 0, 1, 0),
        BackgroundTransparency = 1, Text = label, Font = Enum.Font.Gotham,
        TextSize = 11, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
    })
    local box = New("TextButton", {
        Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(110, 28), BackgroundColor3 = T.ControlBG,
        BackgroundTransparency = 0.18,
        Text = current and current.Name or "None", TextColor3 = T.TextMain, Font = Enum.Font.GothamMedium,
        TextSize = 10, AutoButtonColor = false, ZIndex = 10,
    })
    Corner(box, 9)
    local boxStroke = Stroke(box, "Border", 0.35)
    __KZ_QOL.ApplyGlassControl(box, 9)
    local control
    local function SetKey(key, fire)
        current = key
        box.Text = (key and key.Name) or "None"
        if fire and key then
            local conflictPage, conflictLabel
            if key == menuToggleKey then
                conflictPage, conflictLabel = "UI", "Menu Toggle"
            else
                for _, other in ipairs(__KZ_QOL.KeybindRegistry) do
                    if other ~= control and type(other.Get) == "function" then
                        local ok, otherKey = pcall(other.Get)
                        if ok and otherKey == key then
                            conflictPage = tostring(other.__KZPage or "Another tab")
                            conflictLabel = tostring(other.__KZLabel or "another feature")
                            break
                        end
                    end
                end
            end
            if conflictLabel then
                Toast("Duplicate keybind", key.Name .. " is already used by " .. conflictPage .. " / " .. conflictLabel .. ".", 4)
                Tween(boxStroke, 0.14, {Color = Color3.fromRGB(248, 113, 113), Transparency = 0})
                Tween(box, 0.14, {TextColor3 = Color3.fromRGB(248, 113, 113)})
                task.delay(1.35, function()
                    if boxStroke.Parent then Tween(boxStroke, 0.28, {Color = T.Border, Transparency = 0.35}) end
                    if box.Parent then Tween(box, 0.28, {TextColor3 = T.TextMain}) end
                end)
            end
        end
        if fire and onChanged then
            task.spawn(function() pcall(onChanged, current) end)
        end
    end
    box.MouseButton1Click:Connect(function()
        listening = true
        box.Text = "..."
    end)
    table.insert(connections, UserInputService.InputBegan:Connect(function(input, gpe)
        if not listening then return end
        if input.UserInputType == Enum.UserInputType.Keyboard or input.UserInputType == Enum.UserInputType.Gamepad1 then
            listening = false
            SetKey(input.KeyCode, true)
        end
    end))
    BindTheme(function()
        if row.Parent then
            title.TextColor3 = T.TextMain
            box.BackgroundColor3 = T.ControlBG
            box.TextColor3 = T.TextMain
        end
    end)
    control = {
        Get = function() return current end,
        Set = function(key, fire) SetKey(key, fire == nil and true or fire) end,
        __KZType = "keybind",
        __KZPage = page.Name,
        __KZLabel = label,
        __KZRow = row,
    }
    table.insert(__KZ_QOL.KeybindRegistry, control)
    return control
end

local function Colorpicker(page, parentCard, label, defaultColor, onChanged)
    local committedColor = defaultColor or Color3.fromRGB(255, 255, 255)
    local pendingHue, pendingSat, pendingVal = Color3.toHSV(committedColor)
    local rainbow = false
    local rainbowClock = 0

    local row = ElementBase(page, parentCard, label, 44, "Colorpicker")
    row.ClipsDescendants = false
    local title = New("TextLabel", {
        Parent = row, Position = UDim2.fromOffset(13, 0), Size = UDim2.new(0.48, 0, 1, 0),
        BackgroundTransparency = 1, Text = label, Font = Enum.Font.Gotham,
        TextSize = 11, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 2,
    })
    local swatch = New("TextButton", {
        Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(52, 24), BackgroundColor3 = committedColor, Text = "",
        AutoButtonColor = false, ZIndex = 10,
    })
    Corner(swatch, 8)
    Stroke(swatch, "Border", 0.2)

    local PANEL_W, PANEL_H = 252, 226
    local SV_X, SV_Y, SV_W, SV_H = 12, 36, 168, 124
    local HUE_X, HUE_W = 190, 16
    local panel = New("Frame", {
        Parent = DropdownLayer, Size = UDim2.fromOffset(PANEL_W, PANEL_H),
        BackgroundColor3 = T.SectionBG, BorderSizePixel = 0, Visible = false, ZIndex = 400,
    })
    Corner(panel, 12)
    Stroke(panel, "Border", 0.08)

    local panelTitle = New("TextLabel", {
        Parent = panel, Position = UDim2.fromOffset(13, 9), Size = UDim2.fromOffset(160, 20),
        BackgroundTransparency = 1, Text = label, Font = Enum.Font.GothamSemibold,
        TextSize = 13, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 401,
    })
    local preview = New("Frame", {
        Parent = panel, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -13, 0, 10),
        Size = UDim2.fromOffset(38, 20), BackgroundColor3 = committedColor, BorderSizePixel = 0, ZIndex = 401,
    })
    Corner(preview, 6)
    Stroke(preview, "Border", 0.35)

    -- Color square
    local svBox = New("TextButton", {
        Parent = panel, Position = UDim2.fromOffset(SV_X, SV_Y), Size = UDim2.fromOffset(SV_W, SV_H),
        BackgroundColor3 = Color3.fromHSV(pendingHue, 1, 1), Text = "",
        AutoButtonColor = false, ZIndex = 401,
    })
    Corner(svBox, 6)
    local whiteLayer = New("Frame", {
        Parent = svBox, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0, ZIndex = 402,
    })
    Corner(whiteLayer, 6)
    New("UIGradient", {
        Parent = whiteLayer,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1),
        }),
    })
    local blackLayer = New("Frame", {
        Parent = svBox, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
        BorderSizePixel = 0, ZIndex = 403,
    })
    Corner(blackLayer, 6)
    New("UIGradient", {
        Parent = blackLayer, Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0),
        }),
    })
    local svCursor = New("Frame", {
        Parent = svBox, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(11, 11),
        BackgroundColor3 = committedColor, BorderSizePixel = 0, ZIndex = 404,
    })
    Corner(svCursor, 6)
    New("UIStroke", {Parent = svCursor, Color = Color3.new(1, 1, 1), Thickness = 1.5})

    -- Hue strip
    local hueStrip = New("TextButton", {
        Parent = panel, Position = UDim2.fromOffset(HUE_X, SV_Y), Size = UDim2.fromOffset(HUE_W, SV_H),
        BackgroundColor3 = Color3.new(1, 1, 1), Text = "", AutoButtonColor = false, ZIndex = 401,
    })
    Corner(hueStrip, 6)
    local hueKeys = {}
    for i = 0, 6 do
        table.insert(hueKeys, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1)))
    end
    New("UIGradient", {Parent = hueStrip, Rotation = 90, Color = ColorSequence.new(hueKeys)})
    local hueMarker = New("Frame", {
        Parent = panel, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(HUE_W + 8, 3),
        BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 404,
    })
    Corner(hueMarker, 2)

    -- Rainbow toggle
    New("TextLabel", {
        Parent = panel, Position = UDim2.fromOffset(12, SV_Y + SV_H + 10), Size = UDim2.fromOffset(80, 18),
        BackgroundTransparency = 1, Text = "Rainbow", Font = Enum.Font.Gotham,
        TextSize = 11, TextColor3 = T.TextSub, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 401,
    })
    local rainbowTrack = New("Frame", {
        Parent = panel, Position = UDim2.fromOffset(86, SV_Y + SV_H + 11), Size = UDim2.fromOffset(30, 16),
        BackgroundColor3 = T.ControlBG, BorderSizePixel = 0, ZIndex = 401,
    })
    Corner(rainbowTrack, 8)
    local rainbowKnob = New("Frame", {
        Parent = rainbowTrack, AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(12, 12),
        BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 402,
    })
    Corner(rainbowKnob, 6)
    local rainbowClick = New("TextButton", {
        Parent = rainbowTrack, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        Text = "", AutoButtonColor = false, ZIndex = 403,
    })

    -- Color actions
    local cancelBtn = New("TextButton", {
        Parent = panel, Position = UDim2.fromOffset(12, PANEL_H - 28), Size = UDim2.fromOffset(108, 22),
        BackgroundColor3 = T.ControlBG, Text = "Cancel", Font = Enum.Font.GothamSemibold,
        TextSize = 11, TextColor3 = T.TextMain, AutoButtonColor = false, ZIndex = 401,
    })
    Corner(cancelBtn, 7)
    local applyBtn = New("TextButton", {
        Parent = panel, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, PANEL_H - 28),
        Size = UDim2.fromOffset(108, 22), BackgroundColor3 = T.Accent, Text = "Apply",
        Font = Enum.Font.GothamSemibold, TextSize = 11, TextColor3 = Color3.new(1, 1, 1),
        AutoButtonColor = false, ZIndex = 401,
    })
    Corner(applyBtn, 7)
    Gradient(applyBtn, {"Accent", "Accent3"}, 0)

    local function LiveColor()
        if rainbow then
            return Color3.fromHSV(rainbowClock % 1, 1, 1)
        end
        return committedColor
    end

    local function PaintPending()
        local pendingColor = Color3.fromHSV(pendingHue, pendingSat, pendingVal)
        preview.BackgroundColor3 = rainbow and LiveColor() or pendingColor
        svBox.BackgroundColor3 = Color3.fromHSV(pendingHue, 1, 1)
        svCursor.Position = UDim2.fromScale(pendingSat, 1 - pendingVal)
        svCursor.BackgroundColor3 = pendingColor
        hueMarker.Position = UDim2.new(0, HUE_X + HUE_W / 2, 0, SV_Y + math.clamp(pendingHue, 0, 0.99999) * SV_H)
    end

    local function Commit(newColor, fire)
        committedColor = newColor
        pendingHue, pendingSat, pendingVal = Color3.toHSV(newColor)
        swatch.BackgroundColor3 = LiveColor()
        PaintPending()
        if fire and onChanged then
            task.spawn(function() pcall(onChanged, LiveColor()) end)
        end
    end

    local function SetRainbow(on, fire)
        rainbow = on == true
        Tween(rainbowTrack, 0.15, {BackgroundColor3 = rainbow and T.Accent or T.ControlBG})
        Tween(rainbowKnob, 0.15, {
            Position = rainbow and UDim2.new(1, -15, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
        })
        if not rainbow then
            swatch.BackgroundColor3 = committedColor
            PaintPending()
            if fire and onChanged then
                task.spawn(function() pcall(onChanged, committedColor) end)
            end
        end
    end
    rainbowClick.MouseButton1Click:Connect(function()
        SetRainbow(not rainbow, true)
    end)

    local activeDrag = nil
    local function IsPress(input)
        return input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
    end
    local function HandleSV(x, y)
        local px, py = svBox.AbsolutePosition.X, svBox.AbsolutePosition.Y
        local sx, sy = math.max(svBox.AbsoluteSize.X, 1), math.max(svBox.AbsoluteSize.Y, 1)
        pendingSat = math.clamp((x - px) / sx, 0, 1)
        pendingVal = 1 - math.clamp((y - py) / sy, 0, 1)
        PaintPending()
    end
    local function HandleHue(y)
        local py = hueStrip.AbsolutePosition.Y
        local sy = math.max(hueStrip.AbsoluteSize.Y, 1)
        pendingHue = math.clamp((y - py) / sy, 0, 0.99999)
        PaintPending()
    end
    svBox.InputBegan:Connect(function(input)
        if IsPress(input) then
            activeDrag = "sv"
            HandleSV(input.Position.X, input.Position.Y)
        end
    end)
    hueStrip.InputBegan:Connect(function(input)
        if IsPress(input) then
            activeDrag = "hue"
            HandleHue(input.Position.Y)
        end
    end)
    table.insert(connections, UserInputService.InputChanged:Connect(function(input)
        if not activeDrag then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            if activeDrag == "sv" then
                HandleSV(input.Position.X, input.Position.Y)
            else
                HandleHue(input.Position.Y)
            end
        end
    end))
    table.insert(connections, UserInputService.InputEnded:Connect(function(input)
        if IsPress(input) then activeDrag = nil end
    end))

    -- Rainbow color loop
    local lastRainbowFire = 0
    task.spawn(function()
        while not destroyed and swatch and swatch.Parent do
            -- Smooth 30 FPS color update
            local dt = task.wait(rainbow and (1 / 30) or 0.15)
            if rainbow then
                rainbowClock = (rainbowClock + dt * 0.22) % 1
                local c = LiveColor()
                swatch.BackgroundColor3 = c
                if panel.Visible then
                    preview.BackgroundColor3 = c
                    hueMarker.Position = UDim2.new(0, HUE_X + HUE_W / 2, 0, SV_Y + rainbowClock * SV_H)
                    svBox.BackgroundColor3 = Color3.fromHSV(rainbowClock, 1, 1)
                end
                if tick() - lastRainbowFire >= 0.1 then
                    lastRainbowFire = tick()
                    if onChanged then task.spawn(function() pcall(onChanged, c) end) end
                end
            end
        end
    end)

    applyBtn.MouseButton1Click:Connect(function()
        Commit(Color3.fromHSV(pendingHue, pendingSat, pendingVal), true)
        panel.Visible = false
        activeColorPopup = nil
        DropdownLayer.Visible = false
    end)
    cancelBtn.MouseButton1Click:Connect(function()
        pendingHue, pendingSat, pendingVal = Color3.toHSV(committedColor)
        PaintPending()
        panel.Visible = false
        activeColorPopup = nil
        DropdownLayer.Visible = false
    end)

    local function PositionPanel()
        local windowPos = Window.AbsolutePosition
        local scale = math.max(Scale.Scale, .01)
        local layerSize = DropdownLayer.AbsoluteSize / scale
        local x = (swatch.AbsolutePosition.X - windowPos.X + swatch.AbsoluteSize.X) / scale - PANEL_W
        local y = (swatch.AbsolutePosition.Y - windowPos.Y + swatch.AbsoluteSize.Y) / scale + 6
        if y + PANEL_H > layerSize.Y - 8 then
            y = (swatch.AbsolutePosition.Y - windowPos.Y) / scale - PANEL_H - 6
        end
        x = math.clamp(x, 8, math.max(8, layerSize.X - PANEL_W - 8))
        y = math.clamp(y, 8, math.max(8, layerSize.Y - PANEL_H - 8))
        panel.Position = UDim2.fromOffset(x, y)
    end

    swatch.MouseButton1Click:Connect(function()
        if activeDropdown then activeDropdown.Visible = false; activeDropdown = nil end
        if activeColorPopup and activeColorPopup ~= panel then activeColorPopup.Visible = false end
        PositionPanel()
        panel.Visible = not panel.Visible
        if panel.Visible then
            pendingHue, pendingSat, pendingVal = Color3.toHSV(committedColor)
            PaintPending()
        end
        activeColorPopup = panel.Visible and panel or nil
        DropdownLayer.Visible = panel.Visible
    end)

    BindTheme(function()
        if row.Parent then
            title.TextColor3 = T.TextMain
            panel.BackgroundColor3 = T.SectionBG
            panelTitle.TextColor3 = T.TextMain
        end
    end)

    PaintPending()
    swatch.BackgroundColor3 = committedColor

    return {
        Get = function() return LiveColor() end,
        Set = function(value, fire)
            if typeof(value) == "Color3" then
                Commit(value, fire == nil and true or fire)
            end end,
    }
end

local function Divider(page, parentCard)
    local row = New("Frame", {
        Parent = parentCard, Size = UDim2.new(1, 0, 0, 12), BackgroundTransparency = 1,
    })
    local line = New("Frame", {
        Parent = row, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, -8, 0, 1), BackgroundColor3 = T.Border, BorderSizePixel = 0,
    })
    BindTheme(function()
        if line.Parent then line.BackgroundColor3 = T.Border end
    end)
    return row
end

local function StatGrid(page, stats)
    local grid = New("Frame", {
        Parent = page.Body, Size = UDim2.new(1, 0, 0, 92), BackgroundTransparency = 1,
    })
    local layout = New("UIGridLayout", {
        Parent = grid, CellPadding = UDim2.fromOffset(10, 0),
        CellSize = UDim2.new(0.25, -8, 1, 0), SortOrder = Enum.SortOrder.LayoutOrder,
    })
    for index, stat in ipairs(stats) do
        local card = New("Frame", {
            Parent = grid, LayoutOrder = index, BackgroundColor3 = T.SectionBG,
            BackgroundTransparency = 0.72,
        })
        Corner(card, 14); Gradient(card, {function(t) return Mix(t.SectionBG, t.Accent3, .12) end, function(t) return Mix(t.SectionBG, t.Accent2, .10) end}, 20); Stroke(card, "Border", 0.18)
        local value = New("TextLabel", {
            Parent = card, Position = UDim2.fromOffset(14, 14), Size = UDim2.new(1, -28, 0, 28),
            BackgroundTransparency = 1, Text = stat[2], Font = Enum.Font.GothamBold,
            TextSize = 21, TextColor3 = T.TextMain, TextXAlignment = Enum.TextXAlignment.Left,
        })
        local label = New("TextLabel", {
            Parent = card, Position = UDim2.fromOffset(14, 48), Size = UDim2.new(1, -28, 0, 18),
            BackgroundTransparency = 1, Text = stat[1], Font = Enum.Font.Gotham,
            TextSize = 9, TextColor3 = T.TextSub, TextXAlignment = Enum.TextXAlignment.Left,
        })
        BindTheme(function()
            if card.Parent then card.BackgroundColor3 = T.SectionBG; value.TextColor3 = T.TextMain; label.TextColor3 = T.TextSub end
        end)
    end
    return layout
end

local function TwoColumnRow(page)
    local row = New("Frame", {
        Parent = page.Body, Size = UDim2.new(1, 0, 0, 0),
        BackgroundTransparency = 1,
    })
    New("UIListLayout", {
        Parent = row, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 14),
        SortOrder = Enum.SortOrder.LayoutOrder,
    })
    local left = New("Frame", {
        Parent = row, Size = UDim2.new(0.5, -20, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
    })
    local leftLayout = New("UIListLayout", {Parent = left, Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder})
    local right = New("Frame", {
        Parent = row, Size = UDim2.new(0.5, -20, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
    })
    local rightLayout = New("UIListLayout", {Parent = right, Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder})

    local function UpdateRowHeight()
        local height = math.max(leftLayout.AbsoluteContentSize.Y, rightLayout.AbsoluteContentSize.Y)
        row.Size = UDim2.new(1, 0, 0, height)
    end
    UpdateRowHeight()
    table.insert(connections, leftLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateRowHeight))
    table.insert(connections, rightLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateRowHeight))

    return left, right
end

local function HomeInfoRow(parent, labelText, valueText, accentValue)
    local row = New("Frame", {
        Parent = parent, Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = T.ElementBG, BackgroundTransparency = T.RowTransparency,
    })
    Corner(row, 10)
    Gradient(row, {
        function(t) return Mix(t.ElementBG, t.Accent3, .06) end,
        "ElementBG",
        function(t) return Mix(t.ElementBG, t.Accent2, .05) end,
    }, 0)
    Stroke(row, "Border", 0.28)
    local label = New("TextLabel", {
        Parent = row, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0.42, 0, 1, 0),
        BackgroundTransparency = 1, Text = labelText, Font = Enum.Font.Gotham,
        TextSize = 10, TextColor3 = T.TextSub, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    local value = New("TextLabel", {
        Parent = row, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.new(0.55, 0, 1, 0), BackgroundTransparency = 1, Text = valueText,
        Font = Enum.Font.GothamSemibold, TextSize = 10,
        TextColor3 = accentValue and T.Accent or T.TextMain,
        TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
    })
    BindTheme(function()
        if row.Parent then
            row.BackgroundColor3 = T.ElementBG; row.BackgroundTransparency = T.RowTransparency
            label.TextColor3 = T.TextSub
            value.TextColor3 = accentValue and T.Accent or T.TextMain
        end
    end)
    return {Frame = row, Label = label, Value = value}
end

local function HomeStatCard(parent, order, titleText, valueText, accentValue)
    local card = New("Frame", {
        Parent = parent, LayoutOrder = order, BackgroundColor3 = T.SectionBG,
        BackgroundTransparency = 0.72,
    })
    Corner(card, 12)
    Gradient(card, {
        function(t) return Mix(t.SectionBG, t.Accent3, .12) end,
        function(t) return Mix(t.SectionBG, t.Accent2, .10) end,
    }, 20)
    local statStroke = Stroke(card, "Border", 0.25, 1)
    Gradient(statStroke, {"Accent", "Border", "Accent2"}, 45)
    local value = New("TextLabel", {
        Parent = card, Position = UDim2.fromOffset(14, 16), Size = UDim2.new(1, -28, 0, 28),
        BackgroundTransparency = 1, Text = valueText, Font = Enum.Font.GothamBold,
        TextSize = 16, TextColor3 = accentValue and T.Accent or T.TextMain,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    })
    local title = New("TextLabel", {
        Parent = card, Position = UDim2.fromOffset(14, 52), Size = UDim2.new(1, -28, 0, 18),
        BackgroundTransparency = 1, Text = titleText, Font = Enum.Font.Gotham,
        TextSize = 9, TextColor3 = T.TextSub, TextXAlignment = Enum.TextXAlignment.Left,
    })
    BindTheme(function()
        if card.Parent then
            card.BackgroundColor3 = T.SectionBG
            value.TextColor3 = accentValue and T.Accent or T.TextMain
            title.TextColor3 = T.TextSub
        end
    end)
    return {Frame = card, Title = title, Value = value}
end

local Home = CreatePage("Home")
local homeThemeStat, homeStatusStat -- Compatibility for the existing update hooks.
do
    local welcome = New("Frame", {
        Parent = Home.Body, Name = "MochiWelcome", LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 66), BackgroundColor3 = T.SectionBG,
        BackgroundTransparency = T.GlassTransparency, ClipsDescendants = true,
    })
    Corner(welcome, 14)
    Stroke(welcome, "Border", .65, 1)
    local portrait = New("ImageLabel", {
        Parent = welcome, Position = UDim2.fromOffset(12,11), Size = UDim2.fromOffset(44,44),
        BackgroundColor3 = T.ControlBG, BackgroundTransparency = .25,
        Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=150&h=150",
    })
    Corner(portrait, 12)
    local heading = New("TextLabel", {
        Parent = welcome, Position = UDim2.fromOffset(70,10), Size = UDim2.new(1,-84,0,25),
        BackgroundTransparency = 1, Text = "Welcome back, " .. tostring(LocalPlayer.DisplayName) .. " ♡",
        Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = T.TextMain,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    })
    __KZ_QOL.HomeGameLabel = New("TextLabel", {
        Parent = welcome, Position = UDim2.fromOffset(70,36), Size = UDim2.new(1,-84,0,18),
        BackgroundTransparency = 1, Text = tostring(__KZ_UI_OPTIONS.Game or __KZ_UI_OPTIONS.Subtitle or "Your game"),
        Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = T.TextSub,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    })
    BindTheme(function()
        if welcome.Parent then
            welcome.BackgroundColor3, welcome.BackgroundTransparency = T.SectionBG, T.GlassTransparency
            portrait.BackgroundColor3, heading.TextColor3 = T.ControlBG, T.TextMain
            __KZ_QOL.HomeGameLabel.TextColor3 = T.TextSub
        end
    end)
end
__KZ_QOL.FavoritesCard = Section(Home, "Favorite features", "Tap a star in any feature tab to pin it here.")
__KZ_QOL.FavoritesCard.LayoutOrder = 3
__KZ_QOL.FavoritePlaceholder = HomeInfoRow(__KZ_QOL.FavoritesCard, "No favorites yet", "Star a feature to get started", false)
__KZ_QOL.KeybindCard = Section(Home, "Keybind reminders", "Your menu key and assigned feature shortcuts.")
__KZ_QOL.KeybindCard.LayoutOrder = 4


-- The existing half-second render sampler feeds these badges; no extra render loop or network request.
function __KZ_QOL.FiniteMetric(value)
    local number = tonumber(value)
    return number and number == number and number >= 0 and number < math.huge and number or nil
end
function __KZ_QOL.ReadPingMillis()
    local ok, value = pcall(function()
        return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    local ping = ok and __KZ_QOL.FiniteMetric(value) or nil
    if not ping then
        ok, value = pcall(function() return LocalPlayer:GetNetworkPing() end)
        ping = ok and __KZ_QOL.FiniteMetric(value) or nil
        if ping then ping = __KZ_QOL.FiniteMetric(ping * 1000) end -- The engine method returns seconds.
    end
    return ping and math.floor(ping + .5) or nil
end
function __KZ_QOL.ServerPopulationText()
    local ok, list = pcall(function() return Players:GetPlayers() end)
    local count = ok and type(list) == "table" and #list or nil
    local gotMax, maximum = pcall(function() return Players.MaxPlayers end)
    maximum = gotMax and __KZ_QOL.FiniteMetric(maximum) or nil
    local capacity = maximum and maximum > 0 and tostring(math.floor(maximum)) or "--"
    return (count and tostring(count) or "--") .. "/" .. capacity
end
function __KZ_QOL.UpdateHeaderStats(fps, ping)
    if destroyed or not Window.Visible or __KZ_Cozy.Active then return end
    local stats = __KZ_QOL.HeaderStats
    if not stats or not stats.FPS.Label.Parent then return end
    fps, ping = __KZ_QOL.FiniteMetric(fps), __KZ_QOL.FiniteMetric(ping)
    local values = {FPS=(fps and tostring(math.floor(fps + .5)) or "--") .. " FPS",
        Ping=(ping and tostring(math.floor(ping + .5)) or "--") .. " ms", Players=__KZ_QOL.ServerPopulationText()}
    for name, text in pairs(values) do
        if stats[name].Label.Text ~= text then stats[name].Label.Text = text end
    end
end

local lastIteration = tick()
local frameCount = 0
local currentFPS = 60
local artworkMotionClock = 0

table.insert(connections, RunService.RenderStepped:Connect(function(delta)
    frameCount = frameCount + 1
    artworkMotionClock = artworkMotionClock + (delta or 0)
    -- Very slow parallax keeps the artwork alive without burning a frame on
    -- decorative effects. It automatically stops when the window is hidden.
    if not __KZ_Cozy.Reduced and Artwork and Artwork.Visible and Artwork.Parent and Window.Visible and artworkMotionClock >= 0.033 then
        artworkMotionClock = 0
        local t = tick()
        Artwork.Position = UDim2.new(0, -21 + math.sin(t * 0.22) * 3, 0, -21 + math.cos(t * 0.18) * 2)
        Artwork.Rotation = math.sin(t * 0.16) * 0.18
    end
    local now = tick()
    if now - lastIteration >= 0.5 then
        currentFPS = math.floor(frameCount / (now - lastIteration) + 0.5)
        frameCount = 0
        lastIteration = now

        local ping
        if Window.Visible or Watermark.Visible then ping=__KZ_QOL.ReadPingMillis() end
        __KZ_QOL.UpdateHeaderStats(currentFPS,ping)

        if __KZ_QOL.RefreshHomeState and Home.Group.Parent and Home.Group.Visible and Window.Visible and not __KZ_Cozy.Active then __KZ_QOL.RefreshHomeState() end
        if __KZ_QOL.TickSession then __KZ_QOL.TickSession() end

        if watermarkLabel and watermarkLabel.Parent then
            local activeCount = 0
            for _, control in ipairs(__KZ_QOL.ToggleRegistry) do
                local pageName = tostring(control.__KZPage or "")
                if pageName ~= "" and pageName ~= "Home" and pageName ~= "Settings" and control.__KZRow and control.__KZRow.Parent then
                    local ok, enabled = pcall(control.Get)
                    if ok and enabled == true then activeCount = activeCount + 1 end
                end
            end
            watermarkLabel.Text = string.format("Mochi Hub  |  %s  |  %d Active  |  %d FPS  |  %s ms", LocalPlayer.DisplayName, activeCount, currentFPS, ping and tostring(ping) or "--")
        end
    end

end))

BindTheme(function()
    if homeThemeStat and homeThemeStat.Value.Parent then homeThemeStat.Value.Text = themeName end
end)

local pageDefinitions = {}

-- Home favorites and reminders share the original controls rather than duplicating feature logic.
do
local FavoriteHttp = game:GetService("HttpService")
local FAVORITES_FILE = ConfigManager.Folder .. "/Favorites.json"
local favoriteKeys, favoriteRowsByKey, favoriteViews = {}, {}, {}
__KZ_QOL.HomeControls = {}

local function SaveFavoriteKeys()
    if typeof(writefile) ~= "function" then return false end
    local list = {}
    for key, enabled in pairs(favoriteKeys) do if enabled then table.insert(list,key) end end
    table.sort(list)
    local ok, raw = pcall(function() return FavoriteHttp:JSONEncode(list) end)
    return ok and pcall(writefile, FAVORITES_FILE, raw)
end
pcall(function()
    if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" or not isfile(FAVORITES_FILE) then return end
    local decoded = FavoriteHttp:JSONDecode(readfile(FAVORITES_FILE))
    if type(decoded) == "table" then
        for _, key in ipairs(decoded) do if type(key) == "string" then favoriteKeys[key] = true end end
    end
end)

function __KZ_QOL.BindHomeControl(name, control)
    if type(control.Get) ~= "function" or type(control.Set) ~= "function" then return end
    local meta = favoriteRowsByKey[name]
    if not meta then
        for _, candidate in pairs(favoriteRowsByKey) do
            if candidate.Row == control.__KZRow then meta = candidate; break end
        end
    end
    if not meta then
        local match,count=nil,0
        for _,candidate in pairs(favoriteRowsByKey) do
            if candidate.Label==name and not candidate.Control then match=candidate;count+=1 end
        end
        if count==1 then meta=match end
    end
    local page = (meta and meta.Page) or control.__KZPage or name:match("^([^/]+)/")
    if not page or page == "Home" or page == "Settings" then return end
    if meta then meta.Control = control end
    __KZ_QOL.HomeControls[name] = {Control=control,Row=(meta and meta.Row) or control.__KZRow,Page=page,Label=(meta and meta.Label) or control.__KZLabel or name}
    if favoriteKeys[meta and meta.Key or name] then task.defer(__KZ_QOL.RefreshFavorites) end
    if __KZ_QOL.OnSessionControl then __KZ_QOL.OnSessionControl(name) end
end

local function MakeFavoriteHomeRow(meta)
    local row = New("Frame", {
        Parent = __KZ_QOL.FavoritesCard, Name = "MochiFavoriteRow", Size = UDim2.new(1,0,0,46),
        BackgroundColor3 = T.ElementBG, BackgroundTransparency = T.RowTransparency,
    })
    Corner(row,10); Stroke(row,"Border",.72)
    local title = New("TextLabel", {
        Parent=row,Position=UDim2.fromOffset(12,5),Size=UDim2.new(1,-154,0,19),BackgroundTransparency=1,
        Text=meta.Label,Font=Enum.Font.GothamSemibold,TextSize=11,TextColor3=T.TextMain,
        TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
    })
    local sub = New("TextLabel", {
        Parent=row,Position=UDim2.fromOffset(12,25),Size=UDim2.new(1,-154,0,15),BackgroundTransparency=1,
        Text=meta.Page,Font=Enum.Font.Gotham,TextSize=9,TextColor3=T.TextSub,TextXAlignment=Enum.TextXAlignment.Left,
    })
    local jump = New("TextButton", {Parent=row,Size=UDim2.new(1,-142,1,0),BackgroundTransparency=1,Text="",ZIndex=6})
    local action = New("TextButton", {
        Parent=row,AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,-44,.5,0),Size=UDim2.fromOffset(76,28),
        BackgroundColor3=T.ControlBG,BackgroundTransparency=.12,Text="Open",Font=Enum.Font.GothamSemibold,
        TextSize=10,TextColor3=T.TextMain,AutoButtonColor=false,ZIndex=7,
    })
    Corner(action,9)
    local unpin = New("TextButton", {
        Parent=row,AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,-8,.5,0),Size=UDim2.fromOffset(28,28),
        BackgroundTransparency=1,Text="★",Font=Enum.Font.Gotham,TextSize=19,TextColor3=T.Accent3,
        AutoButtonColor=false,ZIndex=8,
    })
    local function OpenFeature()
        if __KZ_QOL.JumpToSearchable then __KZ_QOL.JumpToSearchable(meta.Page,meta.Searchable) end
    end
    local function Paint()
        if not row.Parent then return end
        local control = meta.Control
        local ok, value = false,nil
        if control and type(control.Get)=="function" then ok,value=pcall(control.Get) end
        local toggle = ok and type(value)=="boolean" and type(control.Set)=="function"
        action.Text = toggle and (value and "ON" or "OFF") or "Open"
        action.TextColor3=toggle and value and Color3.fromRGB(33,27,35) or T.TextMain
        local color=toggle and value and T.Accent or T.ControlBG
        if action.BackgroundColor3~=color then Tween(action,.16,{BackgroundColor3=color}) end
    end
    jump.MouseButton1Click:Connect(OpenFeature)
    action.MouseButton1Click:Connect(function()
        local control=meta.Control
        local ok,value=false,nil
        if control and type(control.Get)=="function" then ok,value=pcall(control.Get) end
        if ok and type(value)=="boolean" and type(control.Set)=="function" then
            local changed,problem=pcall(control.Set,not value,true)
            if not changed then Toast("Favorite feature",tostring(problem),3) end
            Paint()
        else OpenFeature() end
    end)
    unpin.MouseButton1Click:Connect(function() __KZ_QOL.ToggleFavorite(meta) end)
    BindTheme(function()
        if row.Parent then
            row.BackgroundColor3,row.BackgroundTransparency=T.ElementBG,T.RowTransparency
            title.TextColor3,sub.TextColor3,action.TextColor3,unpin.TextColor3=T.TextMain,T.TextSub,T.TextMain,T.Accent3
            Paint()
        end
    end)
    favoriteViews[meta.Key]={Row=row,Paint=Paint}
    Paint()
end

function __KZ_QOL.RefreshFavorites()
    for _, view in pairs(favoriteViews) do if view.Row.Parent then view.Row:Destroy() end end
    table.clear(favoriteViews)
    local metas={}
    for key,meta in pairs(favoriteRowsByKey) do
        if favoriteKeys[key] and meta.Row and meta.Row.Parent then table.insert(metas,meta) end
        if meta.Star and meta.Star.Parent then
            meta.Star.Text=favoriteKeys[key] and "★" or "☆"
            meta.Star.TextColor3=favoriteKeys[key] and T.Accent3 or T.TextSub
        end
    end
    table.sort(metas,function(a,b) if a.Page==b.Page then return a.Label<b.Label end; return a.Page<b.Page end)
    __KZ_QOL.FavoritePlaceholder.Frame.Visible=#metas==0
    for _,meta in ipairs(metas) do MakeFavoriteHomeRow(meta) end
end

function __KZ_QOL.ToggleFavorite(meta)
    if not meta or not meta.Key then return end
    favoriteKeys[meta.Key]=not favoriteKeys[meta.Key] or nil
    local saved=SaveFavoriteKeys()
    __KZ_QOL.RefreshFavorites()
    Toast("Favorites",meta.Label .. (favoriteKeys[meta.Key] and (saved and " pinned." or " pinned for this session.") or " unpinned."),2)
end

function __KZ_QOL.RegisterFavoriteRow(page,label,row,searchable)
    if not page or not row or not searchable or page.Name=="Home" or page.Name=="Settings" then return end
    local meta={Key=searchable.Key or(page.Name.."/"..tostring(label)),Page=page.Name,Label=tostring(label or"Feature"),Row=row,Searchable=searchable}
    favoriteRowsByKey[meta.Key]=meta
    local star=New("TextButton",{Parent=row,Name="MochiPin",Position=UDim2.new(0,8,.5,-12),Size=UDim2.fromOffset(22,24),
        BackgroundTransparency=1,Text=favoriteKeys[meta.Key] and "★" or "☆",Font=Enum.Font.Gotham,TextSize=18,
        TextColor3=favoriteKeys[meta.Key] and T.Accent3 or T.TextSub,AutoButtonColor=false,ZIndex=8})
    meta.Star=star
    star.MouseButton1Click:Connect(function() __KZ_QOL.ToggleFavorite(meta) end)
    row.InputBegan:Connect(function(input) if input.UserInputType==Enum.UserInputType.MouseButton2 then __KZ_QOL.ToggleFavorite(meta) end end)
    local listener
    local function ReserveTitle(child)
        if child:IsA("TextLabel") and child.Text==label and child.TextXAlignment==Enum.TextXAlignment.Left then
            child.Position=UDim2.new(child.Position.X.Scale,34,child.Position.Y.Scale,child.Position.Y.Offset)
            child.Size=UDim2.new(child.Size.X.Scale,child.Size.X.Offset-21,child.Size.Y.Scale,child.Size.Y.Offset)
            if listener then listener:Disconnect();listener=nil end
            return true
        end
    end
    local found=false
    for _,child in ipairs(row:GetChildren()) do if ReserveTitle(child) then found=true;break end end
    if not found then listener=row.ChildAdded:Connect(ReserveTitle);table.insert(connections,listener) end
    if favoriteKeys[meta.Key] then task.defer(__KZ_QOL.RefreshFavorites) end
end

function __KZ_QOL.RefreshKeybinds()
    local entries={{Label="Toggle menu",Key=menuToggleKey.Name}}
    for _,control in ipairs(__KZ_QOL.KeybindRegistry) do
        if control.__KZPage~="Home" and control.__KZPage~="Settings" and control.__KZRow and control.__KZRow.Parent then
            local ok,key=pcall(control.Get)
            local named,name=pcall(function() return ok and key and key.Name end)
            if not named then name=nil end
            if name and name~="Unknown" and name~="None" then
                table.insert(entries,{Label=tostring(control.__KZLabel).." · "..tostring(control.__KZPage),Key=name})
            end
        end
    end
    table.sort(entries,function(a,b)
        if a.Label==b.Label then return a.Key<b.Key end
        if a.Label=="Toggle menu" then return true end
        if b.Label=="Toggle menu" then return false end
        return a.Label<b.Label
    end)
    local signature={}
    for _,entry in ipairs(entries) do table.insert(signature,entry.Label.."\0"..entry.Key) end
    signature=table.concat(signature,"\n")
    if __KZ_QOL.KeybindSignature==signature then return end
    __KZ_QOL.KeybindSignature=signature
    for _,child in ipairs(__KZ_QOL.KeybindCard:GetChildren()) do if child.Name=="MochiKeybindRow" then child:Destroy() end end
    for index,entry in ipairs(entries) do
        local key=entry.Key:gsub("RightControl","Right Ctrl"):gsub("LeftControl","Left Ctrl"):gsub("RightShift","Right Shift"):gsub("LeftShift","Left Shift")
        local view=HomeInfoRow(__KZ_QOL.KeybindCard,entry.Label,key,false)
        view.Frame.Name,view.Frame.LayoutOrder="MochiKeybindRow",index
    end
end

function __KZ_QOL.RefreshHomeState()
    for _,view in pairs(favoriteViews) do view.Paint() end
    __KZ_QOL.RefreshKeybinds()
    local text=BrandSub and BrandSub.Text
    if text and text~="SOFT KITTY EDITION" and text~="UNIVERSAL HUB" then __KZ_QOL.HomeGameLabel.Text=text end
end
__KZ_QOL.RefreshFavorites()
__KZ_QOL.RefreshKeybinds()
end


-- Active features
__KZ_QOL.UpdateActiveUI = function()
    local total = 0
    local perPage = {}
    for _, control in ipairs(__KZ_QOL.ToggleRegistry) do
        local pageName = tostring(control.__KZPage or "")
        if pageName ~= "" and pageName ~= "Home" and pageName ~= "Settings" and control.__KZRow and control.__KZRow.Parent then
            local ok, enabled = pcall(control.Get)
            if ok and enabled == true then
                total = total + 1
                local parentPage = (pages[pageName] and pages[pageName].ParentTab) or pageName
                perPage[parentPage] = (perPage[parentPage] or 0) + 1
            end
        end
    end
    if homeStatusStat and homeStatusStat.Value and homeStatusStat.Value.Parent then
        homeStatusStat.Value.Text = tostring(total)
    end
    for pageName, item in pairs(navEntries) do
        local count = perPage[pageName] or 0
        item.ActiveCount = count
        if item.Badge and item.Badge.Parent then
            item.Badge.Text = tostring(count)
            item.Badge.Visible = sidebarExpanded and count > 0
        end
    end
end

__KZ_QOL.DisableAllFeatures = function()
    local disabled = 0
    for _, control in ipairs(__KZ_QOL.ToggleRegistry) do
        local pageName = tostring(control.__KZPage or "")
        if pageName ~= "" and pageName ~= "Home" and pageName ~= "Settings" and control.__KZRow and control.__KZRow.Parent then
            local ok, enabled = pcall(control.Get)
            if ok and enabled == true and type(control.Set) == "function" then
                disabled = disabled + 1
                pcall(function() control.Set(false, true) end)
            end
        end
    end
    task.defer(__KZ_QOL.UpdateActiveUI)
    Toast("Active Features", disabled > 0 and ("Disabled " .. tostring(disabled) .. " feature" .. (disabled == 1 and "." or "s.")) or "Nothing is enabled.", 3)
end

local function AddControl(page, card, definition)
    local control
    if definition[1] == "toggle" then
        control = Toggle(page, card, definition[2], definition[3], definition[4])
    elseif definition[1] == "slider" then
        control = Slider(page, card, definition[2], definition[3], definition[4], definition[5], definition[6], definition[7])
    elseif definition[1] == "dropdown" then
        control = Dropdown(page, card, definition[2], definition[3], definition[4], definition[5])
    elseif definition[1] == "button" then
        control = Button(page, card, definition[2], definition[3], definition[4])
    elseif definition[1] == "textbox" then
        control = Textbox(page, card, definition[2], definition[3], definition[4], definition[5])
    end
    if control and type(control) == "table" and definition[2] then
        ConfigManager.Register(definition[2], control)
    end
    return control
end

local Settings = CreatePage("Settings")
local appearance = Section(Settings, "Appearance")

-- The bow-cat mark and dreamscape supply the decorations without duplicate topbar stickers.

-- Sync picker colors
local AccentSyncPickers = {}

ConfigManager.Register("UI Theme", Dropdown(Settings, appearance, "UI Theme", {"Soft Kitty", "Moonlit Mochi"}, themeName, function(value)
    local selectedTheme = __KZ_Cozy.ThemeName(value)
    if selectedTheme == themeName then return end
    __KZ_QOL.PlayThemeTransition(function()
        themeName = selectedTheme
        __KZ_Cozy.Preferences.Theme = selectedTheme
        __KZ_Cozy.SavePreferences()
        for key in pairs(T) do T[key] = nil end
        for key, paletteValue in pairs(Themes[selectedTheme]) do T[key] = paletteValue end
        pcall(function()
            getgenv().__kzQBAccent = T.Accent
            getgenv().__kzQBAccent2 = T.Accent2
            getgenv().__kzQBAccent3 = T.Accent3
            getgenv().__kzQBBeamCustom = false
            getgenv().__kzQBBeamColor = T.Accent
            getgenv().__kzQBCardDecals = (selectedTheme == "Soft Kitty") and nil or nil
            getgenv().__kzQBCardStyle = (selectedTheme == "Soft Kitty") and {
                bg1 = Color3.fromRGB(255, 240, 246), bg2 = Color3.fromRGB(255, 224, 236),
                label = Color3.fromRGB(179, 110, 140), value = Color3.fromRGB(97, 42, 68),
            } or nil
        end)
        for _, picker in ipairs(AccentSyncPickers) do
            pcall(function() picker:Set(T.Accent) end)
        end
        UpdateThemeArt(selectedTheme, true)
        if homeThemeStat and homeThemeStat.Value.Parent then homeThemeStat.Value.Text = selectedTheme end
        for _, repaint in ipairs(themeBindings) do pcall(repaint) end
        if type(__KZ_ApplyTheme) == "function" then pcall(__KZ_ApplyTheme) end
        Toast("Theme changed", selectedTheme .. " palette applied.")
    end)
end))

-- Custom cursor
local CursorOptions = {"Default", "Mochi Paw"}
local CURSOR_IMAGE = __KZ_Cozy.Asset("mochi-paw-v2.png")
local CURSOR_SIZE = 24 -- pixels; tweak here if you want it bigger/smaller
local currentCursor = "Default"
local cursorGui, cursorDot, cursorConn
local function EnsureCursorDot()
    if cursorDot and cursorDot.Parent then return end
    cursorGui = New("ScreenGui", {
        Parent = parent, Name = "MochiHubCursor", ResetOnSpawn = false,
        IgnoreGuiInset = true, DisplayOrder = 2147483000,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    cursorDot = New("ImageLabel", {
        Parent = cursorGui, AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(CURSOR_SIZE, CURSOR_SIZE),
        BackgroundTransparency = 1, Image = CURSOR_IMAGE,
        ScaleType = Enum.ScaleType.Fit, ZIndex = 999999, Visible = false,
    })
end
local function ApplyCursor()
    pcall(function()
        if currentCursor == "Mochi Paw" and CURSOR_IMAGE ~= "" then
            EnsureCursorDot()
            UserInputService.MouseIconEnabled = false
            cursorDot.Visible = true
            if not cursorConn then
                cursorConn = RunService.RenderStepped:Connect(function()
                    if currentCursor ~= "Mochi Paw" or not (cursorDot and cursorDot.Parent) then return end
                    local pos = UserInputService:GetMouseLocation()
                    cursorDot.Position = UDim2.fromOffset(pos.X, pos.Y)
                end)
                table.insert(connections, cursorConn)
            end
        else
            UserInputService.MouseIconEnabled = true
            if cursorDot then cursorDot.Visible = false end
        end
    end)
end
ConfigManager.Register("Cursor", Dropdown(Settings, appearance, "Cursor", CursorOptions, currentCursor, function(value)
    -- Support old cursor names
    currentCursor = ((tostring(value):find("Hello Kitty") or value == "Mochi Paw") and "Mochi Paw") or "Default"
    ApplyCursor()
end))
table.insert(connections, LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    ApplyCursor()
end))
ConfigManager.Register("Window Scale", Slider(Settings, appearance, "Window Scale", 50, 150, 100, "%", function(value)
    uiScaleFactor = math.clamp(value / 100, 0.55, 1.25)
    task.defer(function()
        if Scale and GetTargetScale then
            Scale.Scale = GetTargetScale()
        end
    end)
end))
local behavior = Section(Settings, "Window & navigation")
ConfigManager.Register("Remember last session", Toggle(Settings, behavior, "Remember last session", __KZ_Cozy.Preferences.RememberFeatures ~= false, function(value)
    if __KZ_QOL.SetSessionMemory then __KZ_QOL.SetSessionMemory(value) end
end))
ConfigManager.Register("Reduced Motion", Toggle(Settings, behavior, "Reduced Motion", __KZ_Cozy.Reduced, function(value)
    __KZ_Cozy.Reduced = value
    __KZ_Cozy.Preferences.ReducedMotion = value
    __KZ_Cozy.SavePreferences()
    __KZ_BackgroundMotion.Build()
end))
ConfigManager.Register("Notifications", Toggle(Settings, behavior, "Notifications", true, function(value)
    notificationsEnabled = value
end))
ConfigManager.Register("Enable Watermark", Toggle(Settings, behavior, "Enable Watermark", true, function(value)
    watermarkEnabled = value
    if Watermark then Watermark.Visible = value and not __KZ_Cozy.Active end
end))
ConfigManager.Register("Show Player", Toggle(Settings, behavior, "Show Player", true, function(value)
    if Profile then Profile.Visible = value end
    if SideFooter then SideFooter.Visible = value end
end))
ConfigManager.Register("Show Logo", Toggle(Settings, behavior, "Show Logo", true, function(value)
    if BrandLogoShell then BrandLogoShell.Visible = value end
    if BrandLogo then BrandLogo.Visible = value end
    if OpenButton then OpenButton.ImageTransparency = value and 0 or 1 end
    if __KZ_Cozy.OpenFallback then __KZ_Cozy.OpenFallback.TextTransparency = value and 0 or 1 end
end))
ConfigManager.Register("Expand Sidebar on Hover", Toggle(Settings, behavior, "Expand Sidebar on Hover", false, function(value)
    sidebarHoverEnabled = value
    if __KZ_QOL.Pin then __KZ_QOL.Pin.Text = value and "+" or "−" end
    if SetSidebar then SetSidebar(not value) end
end))
ConfigManager.Register("Menu Keybind", Dropdown(Settings, behavior, "Menu Keybind", {"RightControl", "Insert", "Home", "F4"}, "RightControl", function(value)
    menuToggleKey = Enum.KeyCode[value] or Enum.KeyCode.RightControl
    for _, control in ipairs(__KZ_QOL.KeybindRegistry) do
        if type(control.Get) == "function" then
            local ok, featureKey = pcall(control.Get)
            if ok and featureKey == menuToggleKey then
                Toast("Duplicate keybind", value .. " is already used by " .. tostring(control.__KZPage or "Feature") .. " / " .. tostring(control.__KZLabel or "Keybind") .. ".", 4)
                break
            end
        end
    end
    notify("Menu Keybind", value, 2.5)
end))
Button(Settings, behavior, "Preview notification", true, function() notify("Mochi Hub UI", "UI Library is ready.", 3) end)
Button(Settings, behavior, "Unload Script", false, function()
    if __KZ_UniversalUnload then __KZ_UniversalUnload() end
end)

local configs = Section(Settings, "Configs")
local configName = "default"
local configNameBox = ConfigManager.Register("Config Name", Textbox(Settings, configs, "Config Name", "default", "default", function(text)
    configName = tostring(text or "default")
end))
local autoloadToggle
autoloadToggle = ConfigManager.Register("Autoload", Toggle(Settings, configs, "Autoload", ConfigManager.GetAutoload() ~= nil, function(state)
    if configNameBox and configNameBox.Get then configName = configNameBox.Get() end
    ConfigManager.SetAutoload(configName, state)
    notify("Autoload", state and ("Will load '" .. configName .. "' for " .. SCRIPT_ID) or "Autoload disabled", 3)
end))
local viewConfigs
local function refreshConfigDropdown()
    local list = ConfigManager.List()
    if #list == 0 then list = {"default"} end
    if viewConfigs and viewConfigs.Refresh then viewConfigs.Refresh(list) end
    return list
end
viewConfigs = ConfigManager.Register("View Configs", Dropdown(Settings, configs, "View Configs", refreshConfigDropdown(), "default", function(value)
    configName = value
    if configNameBox and configNameBox.Set then configNameBox.Set(value, false) end
    if autoloadToggle and autoloadToggle.Set then
        autoloadToggle.Set(ConfigManager.GetAutoload() == value, false)
    end
end))
Button(Settings, configs, "Save Config", true, function()
    if configNameBox and configNameBox.Get then configName = configNameBox.Get() end
    local ok, err = ConfigManager.Save(configName)
    refreshConfigDropdown()
    notify("Configs", ok and ("Saved '" .. configName .. "' → " .. ConfigManager.Folder) or tostring(err), 4)
end)
Button(Settings, configs, "Load Config", false, function()
    if configNameBox and configNameBox.Get then configName = configNameBox.Get() end
    local ok, res = ConfigManager.Load(configName)
    notify("Configs", ok and ("Loaded '" .. configName .. "' (" .. tostring(res) .. " flags)") or tostring(res), 4)
end)
Button(Settings, configs, "Delete Config", false, function()
    if configNameBox and configNameBox.Get then configName = configNameBox.Get() end
    local ok, err = ConfigManager.Delete(configName)
    refreshConfigDropdown()
    notify("Configs", ok and ("Deleted '" .. configName .. "'") or tostring(err), 3)
end)

-- Config import
__KZ_QOL.ConfigImportSection = Section(Settings, "Import Config", "Paste a shared JSON config and apply matching settings.")
__KZ_QOL.ConfigImportBox = Textbox(
    Settings,
    __KZ_QOL.ConfigImportSection,
    "JSON Config",
    "Paste JSON here...",
    "",
    function() end
)

Button(Settings, __KZ_QOL.ConfigImportSection, "Export Current Config", true, function()
    local ok, raw = ConfigManager.ExportJSON()
    if not ok then
        notify("Config Export", tostring(raw), 4)
        return
    end
    if __KZ_QOL.ConfigImportBox and __KZ_QOL.ConfigImportBox.Set then
        __KZ_QOL.ConfigImportBox.Set(raw, false)
    end
    local copied = false
    local clipboard = setclipboard or toclipboard
    if typeof(clipboard) == "function" then copied = pcall(clipboard, raw) end
    if not copied and typeof(writefile) == "function" then
        copied = pcall(writefile, ConfigManager.Folder .. "/ExportedConfig.json", raw)
    end
    notify("Config Export", copied and "Config copied or saved, and placed in the import box." or "Config placed in the import box.", 4)
end)

Button(Settings, __KZ_QOL.ConfigImportSection, "Import & Apply", true, function()
    local raw = (__KZ_QOL.ConfigImportBox and __KZ_QOL.ConfigImportBox.Get)
        and __KZ_QOL.ConfigImportBox.Get() or ""
    local ok, applied, skipped = ConfigManager.ImportJSON(raw)

    if ok then
        if __KZ_QOL.RefreshActiveCounts then __KZ_QOL.RefreshActiveCounts() end
        notify(
            "Config Import",
            "Applied " .. tostring(applied) .. " settings"
                .. ((skipped or 0) > 0 and (" | skipped " .. tostring(skipped) .. " unknown/invalid") or ""),
            4
        )
    else
        notify("Config Import", tostring(applied), 4)
    end
end)

Button(Settings, __KZ_QOL.ConfigImportSection, "Import, Apply & Save", false, function()
    local raw = (__KZ_QOL.ConfigImportBox and __KZ_QOL.ConfigImportBox.Get)
        and __KZ_QOL.ConfigImportBox.Get() or ""
    local ok, applied, skipped = ConfigManager.ImportJSON(raw)

    if not ok then
        notify("Config Import", tostring(applied), 4)
        return
    end

    if configNameBox and configNameBox.Get then configName = configNameBox.Get() end
    local saved, result = ConfigManager.Save(configName)
    refreshConfigDropdown()
    if __KZ_QOL.RefreshActiveCounts then __KZ_QOL.RefreshActiveCounts() end

    if saved then
        notify(
            "Config Import",
            "Applied " .. tostring(applied)
                .. " settings and saved as '" .. tostring(configName) .. "'"
                .. ((skipped or 0) > 0 and (" | skipped " .. tostring(skipped)) or ""),
            5
        )
    else
        notify("Config Import", "Applied, but save failed: " .. tostring(result), 5)
    end
end)

Button(Settings, __KZ_QOL.ConfigImportSection, "Clear Import Box", false, function()
    if __KZ_QOL.ConfigImportBox and __KZ_QOL.ConfigImportBox.Set then
        __KZ_QOL.ConfigImportBox.Set("", false)
    end
end)

notify = function(title, text, duration)
    if type(Toast) == "function" then
        Toast(tostring(title or "Notice"), tostring(text or ""), duration or 3)
    end
end



-- Tab and control bridge
__KZ_ApplyTheme = function()
    if destroyed then return end
    pcall(function()
        Window.BackgroundColor3 = T.MainBG
        Dim.BackgroundColor3 = T.MainBG
        Sidebar.BackgroundColor3 = T.SidebarBG
        sideLine.BackgroundColor3 = T.Border
        Topbar.BackgroundColor3 = T.TopbarBG
        Topbar.BackgroundTransparency = T.GlassTransparency
        topLine.BackgroundColor3 = T.Border
        BrandLogoShell.BackgroundColor3 = T.ElementBG
        BrandTitle.TextColor3 = T.TextMain
        BrandSub.TextColor3 = T.TextMain
        Profile.BackgroundColor3 = T.ElementBG
        Avatar.BackgroundColor3 = T.ControlBG
        ProfileName.TextColor3 = T.TextMain
        ProfileStatus.TextColor3 = T.TextMain
        PageTitle.TextColor3 = T.TextMain
        Breadcrumb.TextColor3 = T.TextSub
        SearchBox.BackgroundColor3 = T.ControlBG
        SearchIcon.ImageColor3 = T.TextSub
        SearchInput.TextColor3 = T.TextMain
        SearchInput.PlaceholderColor3 = T.TextSub
        MinimizeButton.BackgroundColor3 = T.ControlBG
        MinimizeButton.ImageColor3 = T.TextSub
        CloseButton.BackgroundColor3 = T.ControlBG
        CloseButton.ImageColor3 = T.TextSub
        OpenButton.BackgroundColor3 = T.MainBG
        windowStroke.Color = T.Border
        SearchResults.BackgroundColor3 = T.SectionBG
        SearchResults.ScrollBarImageColor3 = T.Accent
        searchResultsStroke.Color = T.Border
        Watermark.BackgroundColor3 = T.SidebarBG
        watermarkLabel.TextColor3 = T.TextMain
        watermarkStroke.Color = T.Border
        for _, item in pairs(navEntries) do
            item.Button.BackgroundColor3 = T.ElementBG
            item.Icon.ImageColor3 = T.TextSub
            item.Label.TextColor3 = T.TextSub
            item.Indicator.BackgroundColor3 = T.Accent
        end
    end)
end

local __KZ_UnloadHooks = {}
-- Previous-session consent. No restore callback or snapshot write happens before an answer.
do
local session={Previous=ConfigManager.ReadFeatureSession(),Decision=nil,Applied={},LastWrite=0,LastFlags=nil,PendingControls=0}
__KZ_QOL.Session=session
local function Enabled() return __KZ_Cozy.Preferences.RememberFeatures~=false end
local function Same(a,b)
    if type(a)~=type(b) then return false end
    if type(a)~="table" then return a==b end
    for key,value in pairs(a) do if not Same(value,b[key]) then return false end end
    for key in pairs(b) do if a[key]==nil then return false end end
    return true
end
function __KZ_QOL.CheckpointSession(force)
    if not Enabled() or (session.Previous and session.Decision==nil) then return false end
    if not __KZ_Cozy.Ready or __KZ_Cozy.Error then return false end
    if session.PendingControls>0 then return false end
    if not force and (destroyed or __KZ_Cozy.Active or not __KZ_Cozy.Ready) then return false end
    local data,count=ConfigManager.CaptureFeatureSession()
    if count==0 then return false end
    -- Keep entries for late-loaded modules after consent, until their controls register.
    if session.Decision==true and session.Previous then
        for name,value in pairs(session.Previous.Flags) do
            if not __KZ_QOL.HomeControls[name] then data.Flags[name]=value end
        end
    end
    if Same(data.Flags,session.LastFlags) then return true end
    local ok=ConfigManager.WriteFeatureSession(data)
    if ok then session.LastFlags=data.Flags end
    return ok
end
function __KZ_QOL.AnswerSession(restore)
    if session.Decision~=nil or not session.Previous then return end
    session.Decision=restore==true
    if session.Prompt then
        session.Prompt.Visible=false
        session.Prompt.Active=false
    end
    if session.Decision then
        local _,applied=ConfigManager.ApplyFeatureSession(session.Previous,nil,session.Applied)
        Toast("Previous session","Restored "..tostring(applied).." matching feature settings.",3)
    end
    if __KZ_QOL.RefreshHomeState then __KZ_QOL.RefreshHomeState() end
    session.LastWrite=tick()
    -- Capture the chosen current state on the next checkpoint; No never invokes Set.
end
local function BuildPrompt()
    local shield=New("TextButton",{
        Parent=Home.Group,Name="MochiSessionQuestion",Size=UDim2.fromScale(1,1),
        BackgroundColor3=T.MainBG,BackgroundTransparency=.52,Text="",AutoButtonColor=false,
        Active=true,Modal=true,ZIndex=600,
    })
    local card=New("CanvasGroup",{
        Parent=shield,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),
        Size=UDim2.fromOffset(392,174),BackgroundColor3=T.SectionBG,BackgroundTransparency=.03,
        GroupTransparency=1,BorderSizePixel=0,ZIndex=601,
    })
    Corner(card,18);Stroke(card,"Border",.3,1)
    local title=New("TextLabel",{
        Parent=card,Position=UDim2.fromOffset(22,19),Size=UDim2.new(1,-44,0,27),BackgroundTransparency=1,
        Text="Restore your last session?",Font=Enum.Font.GothamBold,TextSize=17,TextColor3=T.TextMain,ZIndex=602,
        TextXAlignment=Enum.TextXAlignment.Left,
    })
    local body=New("TextLabel",{
        Parent=card,Position=UDim2.fromOffset(22,53),Size=UDim2.new(1,-44,0,39),BackgroundTransparency=1,
        Text="Use the feature settings from your previous visit?",Font=Enum.Font.Gotham,TextSize=12,
        TextColor3=T.TextSub,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=602,
    })
    for index,label in ipairs({"Yes","No"}) do
        local button=New("TextButton",{
            Parent=card,Position=UDim2.fromOffset(22+(index-1)*178,115),Size=UDim2.fromOffset(170,37),
            BackgroundColor3=index==1 and T.Accent or T.ControlBG,Text=label,Font=Enum.Font.GothamSemibold,
            TextSize=12,TextColor3=index==1 and Color3.fromRGB(33,27,35) or T.TextMain,AutoButtonColor=false,ZIndex=602,
        })
        Corner(button,11)
        local scale=New("UIScale",{Parent=button,Scale=1})
        button.MouseEnter:Connect(function() Tween(scale,.16,{Scale=1.015}) end)
        button.MouseLeave:Connect(function() Tween(scale,.16,{Scale=1}) end)
        button.MouseButton1Click:Connect(function() __KZ_QOL.AnswerSession(label=="Yes") end)
        BindTheme(function() if button.Parent then button.BackgroundColor3=index==1 and T.Accent or T.ControlBG;button.TextColor3=index==1 and Color3.fromRGB(33,27,35) or T.TextMain end end)
    end
    BindTheme(function()
        if card.Parent then shield.BackgroundColor3=T.MainBG;card.BackgroundColor3=T.SectionBG;title.TextColor3=T.TextMain;body.TextColor3=T.TextSub end
    end)
    session.Prompt=shield
    local scale=New("UIScale",{Parent=card,Scale=__KZ_Cozy.Reduced and 1 or .97})
    Tween(card,.2,{GroupTransparency=0});Tween(scale,.25,{Scale=1})
end
function __KZ_QOL.ShowSessionPrompt()
    if destroyed or not Enabled() or not session.Previous or session.Decision~=nil or session.Prompt then return end
    if __KZ_Cozy.Active or not __KZ_Cozy.Ready or not Home.Group.Visible or not Window.Visible then return end
    local compatible=false
    for name in pairs(session.Previous.Flags) do if __KZ_QOL.HomeControls[name] then compatible=true;break end end
    if compatible then BuildPrompt() end
end
function __KZ_QOL.OnSessionControl(name)
    session.PendingControls+=1
    task.defer(function()
        session.PendingControls-=1
        if destroyed then return end
        if Enabled() and session.Decision==true and session.Previous then
            ConfigManager.ApplyFeatureSession(session.Previous,name,session.Applied)
        end
        __KZ_QOL.ShowSessionPrompt()
    end)
end
function __KZ_QOL.TickSession(force)
    __KZ_QOL.ShowSessionPrompt()
    if force or tick()-session.LastWrite>=2 then
        session.LastWrite=tick()
        __KZ_QOL.CheckpointSession(false)
    end
end
function __KZ_QOL.OnHomeReady()
    __KZ_QOL.RefreshHomeState()
    __KZ_QOL.TickSession(true)
end
function __KZ_QOL.SetSessionMemory(enabled)
    __KZ_Cozy.Preferences.RememberFeatures=enabled
    __KZ_Cozy.SavePreferences()
    if not enabled and session.Prompt then session.Prompt.Visible=false end
    if enabled then
        if session.Prompt and session.Decision==nil then session.Prompt.Visible=true end
        __KZ_QOL.ShowSessionPrompt()
    end
end
table.insert(__KZ_UnloadHooks or {},function() __KZ_QOL.CheckpointSession(true) end)
end


local __KZ_WindowGui = Window
local __KZ_WindowMethods = {}
local __KZ_TabCounter = 0
local __KZ_IconAliases = {
    swords = ICONS.Defense, target = ICONS.Defense, box = ICONS.Misc,
    layers = ICONS.Physics, settings = ICONS.Settings, defense = ICONS.Defense,
    speed = ICONS.Player, ball = ICONS.Catching, eye = ICONS.Visual,
    utility = ICONS.Misc, monitor = ICONS.Misc, atom = ICONS.Physics,
}

local function __KZ_ResolveIcon(icon)
    if type(icon) ~= "string" then return ICONS.Misc end
    if ICONS[icon] then return ICONS[icon] end
    if __KZ_IconAliases[string.lower(icon)] then return __KZ_IconAliases[string.lower(icon)] end
    if icon:match("^rbxasset") then return icon end
    return ICONS.Misc
end

local function __KZ_UpdateNavSelectionGlow(animate)
    local selectedNav = navEntries[(pages[currentPage] and pages[currentPage].ParentTab) or currentPage]
    local glow = __KZ_QOL.NavSelectionGlow
    if not selectedNav or not selectedNav.Button or not selectedNav.Button.Parent or not glow.Parent then
        glow.Visible = false
        return
    end
    -- Follow the button itself: scroll, scale and sidebar tweens cannot offset the selection.
    glow.Parent = selectedNav.Button
    glow.Position = UDim2.fromOffset(0, 0)
    glow.Size = UDim2.fromScale(1, 1)
    glow.Visible = true
    if animate then
        glow.BackgroundTransparency = 1
        Tween(glow, 0.18, {BackgroundTransparency = 0.88}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    else
        glow.BackgroundTransparency = 0.88
    end
end

local function __KZ_SelectPage(name)
    local targetPage = pages[name]
    if not targetPage then return end
    if currentPage == name and targetPage.Group.Visible then return end
    if activeDropdown then activeDropdown.Visible = false; activeDropdown = nil end
    if activeColorPopup then activeColorPopup.Visible = false; activeColorPopup = nil end
    DropdownLayer.Visible, SearchResults.Visible = false, false
    local previousName = currentPage
    local previousPage = previousName and pages[previousName]
    local c = __KZ_Cozy
    c.TabGeneration = (c.TabGeneration or 0) + 1
    local generation = c.TabGeneration
    local previousNav, nextNav = navEntries[previousName], navEntries[name]
    local direction = previousNav and nextNav and nextNav.Button.LayoutOrder < previousNav.Button.LayoutOrder and -1 or 1
    currentPage = name
    for pageName, page in pairs(pages) do
        if pageName ~= name and pageName ~= previousName then
            if c.CancelTweens then c.CancelTweens(page.Group) end
            page.Group.Visible, page.Group.GroupTransparency = false, 1
            page.Group.Position = UDim2.fromOffset(0, 0)
        end
    end
    targetPage.Group.Visible = true
    if c.Reduced or c.Active then
        if previousPage and previousPage ~= targetPage then previousPage.Group.Visible = false end
        targetPage.Group.GroupTransparency, targetPage.Group.Position = 0, UDim2.fromOffset(0, 0)
    else
        targetPage.Group.GroupTransparency = 1
        targetPage.Group.Position = UDim2.fromOffset(14 * direction, 0)
        Tween(targetPage.Group, .26, {Position = UDim2.fromOffset(0, 0), GroupTransparency = 0}, Enum.EasingStyle.Quint)
        if previousPage and previousPage ~= targetPage and previousPage.Group.Visible then
            Tween(previousPage.Group, .12, {Position = UDim2.fromOffset(-8 * direction, 0), GroupTransparency = 1}, Enum.EasingStyle.Sine)
            task.delay(.13, function()
                if not destroyed and generation == c.TabGeneration and currentPage ~= previousName and previousPage.Group.Parent then
                    previousPage.Group.Visible = false
                    previousPage.Group.Position = UDim2.fromOffset(0, 0)
                end
            end)
        end
    end
    if targetPage.Scroll then targetPage.Scroll.CanvasPosition = Vector2.new(0, 0) end
    if name == "Home" and __KZ_QOL.ShowSessionPrompt then task.defer(__KZ_QOL.ShowSessionPrompt) end
    if name == "Home" and __KZ_QOL.RefreshHomeState then task.defer(__KZ_QOL.RefreshHomeState) end
    PageTitle.Text = name == "Home" and "Home" or name
    Breadcrumb.Text = targetPage.ParentTab and ("MOCHI HUB  /  " .. string.upper(targetPage.ParentTab)) or "MOCHI HUB  /  WORKSPACE"
    SearchInput.Text = ""
    for navName, item in pairs(navEntries) do
        local selected = navName == (targetPage.ParentTab or name)
        Tween(item.Button, .18, {BackgroundTransparency = selected and .82 or 1, BackgroundColor3 = selected and T.Accent or T.SidebarBG})
        Tween(item.Icon, .18, {ImageColor3 = selected and T.TextMain or T.TextSub})
        Tween(item.Label, .18, {TextColor3 = selected and T.TextMain or T.TextSub})
        Tween(item.Indicator, .18, {BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0)})
    end
    if __KZ_QOL.UpdateSubDock then __KZ_QOL.UpdateSubDock(name) end
    if navEntries[targetPage.ParentTab or name] then task.defer(function() if generation == c.TabGeneration then __KZ_UpdateNavSelectionGlow(true) end end) end
end


NavScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
    __KZ_UpdateNavSelectionGlow(false)
end)

function __KZ_Cozy.ResolveTabIcon(name, icon)
    local c = __KZ_Cozy
    local system = c.IconSystem
    if system then
        local sourceIcon = icon
        for label, asset in pairs(ICONS) do if icon == asset then sourceIcon = label; break end end
        local asset, offset, size = system.Resolve(sourceIcon)
        if not asset then asset, offset, size = system.Resolve(name) end
        if asset then return asset, offset, size end
    end
    local stock
    for key, asset in pairs(ICONS) do if icon == asset then stock = key; break end end
    if type(icon) == "string" and icon:match("^rbxasset") and not stock then
        return icon, Vector2.new(0,0), Vector2.new(0,0)
    end
    local function key(value) return tostring(value or ""):lower():gsub("[^%w]", "") end
    local aliases = {main="Home",status="Home",quarterback="QB",aimbot="QB",aim="QB",target="QB",
        catch="Catching",catchassist="Catching",autocatch="Catching",kicking="Kicker",kick="Kicker",
        localplayer="Player",speed="Movement",move="Movement",teleports="Teleport",visual="Visual",
        graphics="Visuals",camera="Visuals",script="Scripts",code="Scripts",utility="Misc",other="Misc",
        auto="Automatics",automatic="Automatics",troll="Trolling",fun="Trolling",about="Info",information="Info",
        configuration="Config",environment="World",ball="Catching",swords="Combat",box="Misc",layers="Physics"}
    local lookup = c.IconLookup or {}
    local cell = lookup[key(name)] or lookup[key(aliases[key(name)])] or lookup[key(icon)]
        or lookup[key(aliases[key(icon)])] or lookup[key(stock)] or lookup.misc
    if c.IconAtlas and c.IconAtlas ~= "" and cell then
        return c.IconAtlas, cell, Vector2.new(64,64)
    end
    return __KZ_ResolveIcon(icon), Vector2.new(0,0), Vector2.new(0,0)
end
function __KZ_Cozy.SetIcon(object, name)
    if not object then return end
    local asset, offset, size = __KZ_Cozy.ResolveTabIcon(name)
    object.Image, object.ImageRectOffset, object.ImageRectSize = asset, offset, size
end

local function __KZ_AddNav(name, icon, order)
    if navEntries[name] then return navEntries[name] end
    __KZ_TabCounter = __KZ_TabCounter + 1
    local button = New("TextButton", {
        Parent = NavScroll, LayoutOrder = order or __KZ_TabCounter,
        Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = T.ElementBG,
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 23,
    })
    Corner(button, 11)
    Gradient(button, {function(t) return Mix(t.ElementBG, t.Accent3, .16) end, function(t) return Mix(t.ElementBG, t.Accent2, .13) end}, 0)
    local indicator = New("Frame", {
        Parent = button, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(0, 0), BackgroundColor3 = T.Accent,
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 24,
    })
    Corner(indicator, 3)
    Gradient(indicator, {"Accent3", "Accent", "Accent2"}, 90)
    local navImage, navOffset, navSize = __KZ_Cozy.ResolveTabIcon(name, icon)
    local image = New("ImageLabel", {
        Parent = button, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(22, 19), Size = UDim2.fromOffset(21, 21),
        BackgroundTransparency = 1, Image = navImage, ImageRectOffset = navOffset, ImageRectSize = navSize, ImageColor3 = T.TextSub, ZIndex = 24,
    })
    local label = New("TextLabel", {
        Parent = button, Position = UDim2.fromOffset(48, 0), Size = UDim2.new(1, -78, 1, 0),
        BackgroundTransparency = 1, Text = name, Font = Enum.Font.GothamMedium, TextSize = 11,
        TextColor3 = T.TextSub, TextXAlignment = Enum.TextXAlignment.Left,
        TextTransparency = 0, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 24,
    })
    local badge = New("TextLabel", {
        Parent = button, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.fromOffset(22, 18), BackgroundColor3 = T.Accent, BackgroundTransparency = 0.05,
        Text = "0", Font = Enum.Font.GothamBold, TextSize = 9, TextColor3 = T.TextMain,
        Visible = false, ZIndex = 25,
    })
    Corner(badge, 9)
    BindTheme(function() if badge.Parent then badge.BackgroundColor3 = T.Accent; badge.TextColor3 = T.TextMain end end)
    navEntries[name] = {Button = button, Icon = image, Label = label, Indicator = indicator, Badge = badge, ActiveCount = 0}
    button.MouseButton1Click:Connect(function() __KZ_SelectPage(name) end)
    if __KZ_QOL.UpdateActiveUI then task.defer(__KZ_QOL.UpdateActiveUI) end
    return navEntries[name]
end

SetSidebar = function(expanded)
    if sidebarExpanded == expanded then return end
    sidebarExpanded = expanded == true
    Tween(Sidebar, 0.28, {Size = UDim2.new(0, sidebarExpanded and SIDEBAR_OPEN or SIDEBAR_COMPACT, 1, -88)})
    ApplyContentLayout(sidebarExpanded, false)
    __KZ_QOL.SyncSidebarSearch(sidebarExpanded)
    Tween(BrandLogoShell, 0.28, {Position = sidebarExpanded and UDim2.fromOffset(12, 14) or UDim2.fromOffset(8, 14)})
    Tween(BrandTitle, 0.18, {TextTransparency = sidebarExpanded and 0 or 1})
    Tween(BrandSub, 0.18, {TextTransparency = sidebarExpanded and 0 or 1})
    Tween(ProfileName, 0.18, {TextTransparency = sidebarExpanded and 0 or 1})
    Tween(ProfileStatus, 0.18, {TextTransparency = sidebarExpanded and 0 or 1})
    -- The selection fills its button automatically as the sidebar changes width.
    for _, item in pairs(navEntries) do
        Tween(item.Label, 0.18, {TextTransparency = sidebarExpanded and 0 or 1})
        if item.Badge then item.Badge.Visible = sidebarExpanded and (item.ActiveCount or 0) > 0 end
    end
end

Sidebar.MouseEnter:Connect(function() if sidebarHoverEnabled then SetSidebar(true) end end)
Sidebar.MouseLeave:Connect(function() if sidebarHoverEnabled and not SearchInput:IsFocused() and not SearchResults.Visible then SetSidebar(false) end end)

-- Start compact, with hover expansion enabled unless the user pins navigation open.
SetSidebar(not sidebarHoverEnabled)

local function __KZ_DecorateControl(control, page, label, description)
    if type(control) ~= "table" then control = {} end
    local searchable = page.Searchables[#page.Searchables]
    local row = searchable and searchable.Object
    if searchable then
        searchable.Description = tostring(description or "")
        searchable.Text = string.lower(tostring(searchable.Label or label or "") .. " " .. searchable.Description)
    end
    control.GetValue = control.GetValue or function() return control.Get and control.Get() or control.Value end
    control.SetValue = control.SetValue or function(value, fire) if control.Set then control.Set(value, fire == nil and true or fire) end end
    control.Visible = control.Visible or function(value) if row then row.Visible = value end end
    control.Destroy = control.Destroy or function() if row and row.Parent then row:Destroy() end end
    control.__KZDescription = tostring(description or "")
    return control
end

local function __KZ_Label(sectionFrame, page, text)
    local row = New("Frame", {Parent = sectionFrame, Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1})
    local label = New("TextLabel", {
        Parent = row, Position = UDim2.fromOffset(4, 0), Size = UDim2.new(1, -8, 1, 0),
        BackgroundTransparency = 1, Text = tostring(text or ""), Font = Enum.Font.GothamMedium,
        TextSize = 10, TextColor3 = T.TextSub, TextXAlignment = Enum.TextXAlignment.Left,
    })
    table.insert(page.Searchables, {Object = row, Text = string.lower(tostring(text or "")), Label = tostring(text or "")})
    BindTheme(function() if row.Parent then label.TextColor3 = T.TextSub end end)
    return {
        Value = label,
        SetValue = function(_, value) label.Text = tostring(value or "") end,
        Visible = function(_, value) row.Visible = value end,
        Destroy = function() if row.Parent then row:Destroy() end end,
    }
end

local function __KZ_Divider(sectionFrame, page)
    local line = Divider(page, sectionFrame)
    return {
        SetColor = function(_, value) if value then local child = line:FindFirstChildWhichIsA("Frame", true); if child then child.BackgroundColor3 = value end end end,
        SetHeight = function() end,
        Visible = function(_, value) line.Visible = value end,
        Destroy = function() if line.Parent then line:Destroy() end end,
    }
end

local function __KZ_MakeSection(tab, page, frame)
    local section = {Frame = frame, Tab = tab}
    function section:AddToggle(o) o=o or {}; return tab:_addToggle(frame,o) end
    function section:AddSlider(o) o=o or {}; return tab:_addSlider(frame,o) end
    function section:AddRangeSlider(o) o=o or {}; return tab:_addRangeSlider(frame,o) end
    function section:AddDropdown(o) o=o or {}; return tab:_addDropdown(frame,o) end
    function section:AddButton(o) o=o or {}; return tab:_addButton(frame,o) end
    function section:AddInput(o) o=o or {}; return tab:_addTextbox(frame,o) end
    function section:AddTextbox(o) o=o or {}; return tab:_addTextbox(frame,o) end
    function section:AddKeybind(o) o=o or {}; return tab:_addKeybind(frame,o) end
    function section:AddColorpicker(o) o=o or {}; return tab:_addColorpicker(frame,o) end
    function section:AddColorPicker(o) o=o or {}; return tab:_addColorpicker(frame,o) end
    function section:AddLabel(text) return __KZ_Label(frame,page,text) end
    function section:AddDivider() return __KZ_Divider(frame,page) end
    return section
end

local function __KZ_MakeTab(name, page)
    local tab = {Name = name, Page = page.Scroll, _page = page, _current = nil, _keys = {}}
    local function keyFor(label)
        local key = name .. "/" .. tostring(label or "Control")
        local n = tab._keys[key] or 0
        tab._keys[key] = n + 1
        return n == 0 and key or key .. " #" .. tostring(n + 1)
    end
    function tab:CreateSection(title, subtitle, column)
        if type(title) == "table" then local o=title; title=o.Name; subtitle=o.Subtitle or o.SubTitle; column=o.Column or o.Side end
        local host = __KZ_QOL.SectionParent and __KZ_QOL.SectionParent(page, column) or page
        self._current = __KZ_MakeSection(self, page, Section(host, title or name, subtitle))
        return self._current
    end
    function tab:AddSection(o) o=o or {}; return self:CreateSection(o.Name or "Section", o.SubTitle or o.Subtitle, o.Column or o.Side) end
    function tab:_card() if not self._current then self:CreateSection(name) end; return self._current.Frame end
    function tab:_register(label, control) ConfigManager.Register(keyFor(label), control); return control end
    function tab:_addToggle(card,o)
        o=o or {}; local default=o.Default == true
        local control=__KZ_DecorateControl(Toggle(page,card,o.Name or "Toggle",default,o.Callback),page,o.Name,o.Description or o.Tooltip)
        return self:_register(o.Name,RegisterSectionControl(card,control,default))
    end
    function tab:_addSlider(card,o)
        o=o or {}; local inc=o.Increment or (1/(10^(tonumber(o.Round) or 0))); local default=o.Default or o.Min or 0
        local control=__KZ_DecorateControl(Slider(page,card,o.Name or "Slider",o.Min or 0,o.Max or 100,default,o.Suffix or o.Type or "",o.Callback,inc),page,o.Name,o.Description or o.Tooltip)
        return self:_register(o.Name,RegisterSectionControl(card,control,default))
    end
    function tab:_addRangeSlider(card,o)
        o=o or {}; local default={Min=o.DefaultMin or o.Min or 0,Max=o.DefaultMax or o.Max or 100}
        local control=__KZ_DecorateControl(RangeSlider(page,card,o.Name or "Range",o.Min or 0,o.Max or 100,default.Min,default.Max,o.Suffix or "",o.Callback,o.Increment or 1),page,o.Name,o.Description or o.Tooltip)
        return self:_register(o.Name,RegisterSectionControl(card,control,default))
    end
    function tab:_addDropdown(card,o)
        o=o or {}; local opts=o.Options or o.Values or {}; local default=o.Default or opts[1]
        local control=__KZ_DecorateControl(Dropdown(page,card,o.Name or "Dropdown",opts,default,o.Callback),page,o.Name,o.Description or o.Tooltip)
        return self:_register(o.Name,RegisterSectionControl(card,control,default))
    end
    function tab:_addButton(card,o)
        o=o or {}; Button(page,card,o.Name or "Button",o.Emphasized == true,function() if o.Callback then pcall(o.Callback,o) end end)
        return __KZ_DecorateControl({},page,o.Name,o.Description or o.Tooltip)
    end
    function tab:_addTextbox(card,o)
        o=o or {}; local default=o.Default or ""
        local control=__KZ_DecorateControl(Textbox(page,card,o.Name or "Input",o.Placeholder or "Type...",default,o.Callback),page,o.Name,o.Description or o.Tooltip)
        return self:_register(o.Name,RegisterSectionControl(card,control,default))
    end
    function tab:_addKeybind(card,o)
        o=o or {}; local default=o.Default or Enum.KeyCode.Unknown
        local control=__KZ_DecorateControl(Keybind(page,card,o.Name or "Keybind",default,o.Callback),page,o.Name,o.Description or o.Tooltip)
        return self:_register(o.Name,RegisterSectionControl(card,control,default))
    end
    function tab:_addColorpicker(card,o)
        o=o or {}; local default=o.Default or Color3.fromRGB(255,255,255)
        local control=__KZ_DecorateControl(Colorpicker(page,card,o.Name or "Color",default,o.Callback),page,o.Name,o.Description or o.Tooltip)
        return self:_register(o.Name,RegisterSectionControl(card,control,default))
    end
    function tab:CreateToggle(o) return self:_addToggle(self:_card(),o) end
    function tab:CreateSlider(o) return self:_addSlider(self:_card(),o) end
    function tab:CreateRangeSlider(o) return self:_addRangeSlider(self:_card(),o) end
    function tab:CreateDropdown(o) return self:_addDropdown(self:_card(),o) end
    function tab:CreateButton(o) return self:_addButton(self:_card(),o) end
    function tab:CreateTextbox(o) return self:_addTextbox(self:_card(),o) end
    function tab:CreateInput(o) return self:_addTextbox(self:_card(),o) end
    function tab:CreateKeybind(o) return self:_addKeybind(self:_card(),o) end
    function tab:CreateColorpicker(o) return self:_addColorpicker(self:_card(),o) end
    function tab:CreateColorPicker(o) return self:_addColorpicker(self:_card(),o) end
    function tab:CreateDivider() return __KZ_Divider(self:_card(),page) end
    function tab:CreateLabel(text) return __KZ_Label(self:_card(),page,text) end
    function tab:CreateSubTab(options)
        options = type(options) == "table" and options or {Name = tostring(options or "Subtab")}
        local rootName = page.ParentTab or name
        local key = rootName .. " / " .. tostring(options.Name or "Subtab")
        local subpage = pages[key] or CreatePage(key)
        subpage.ParentTab = rootName
        __KZ_QOL.Subtabs[rootName] = __KZ_QOL.Subtabs[rootName] or {{Name = "Overview", Page = rootName}}
        local exists = false
        for _, entry in ipairs(__KZ_QOL.Subtabs[rootName]) do if entry.Page == key then exists = true end end
        if not exists then table.insert(__KZ_QOL.Subtabs[rootName], {Name = tostring(options.Name or "Subtab"), Page = key}) end
        if not subpage.__KZTab then subpage.__KZTab = __KZ_MakeTab(key, subpage) end
        if currentPage == rootName or (pages[currentPage] and pages[currentPage].ParentTab == rootName) then __KZ_QOL.UpdateSubDock(currentPage) end
        return subpage.__KZTab
    end
    tab.AddSubTab = tab.CreateSubTab
    tab.SubTab = tab.CreateSubTab
    function tab:Select() __KZ_SelectPage(name) end
    return tab
end

local function __KZ_CreateTab(options)
    options = type(options) == "table" and options or {Name = tostring(options or "Tab")}
    local name = tostring(options.Name or "Tab")
    local page = pages[name] or CreatePage(name)
    if not page.__KZTab then page.__KZTab = __KZ_MakeTab(name,page) end
    __KZ_AddNav(name, options.Icon or ICONS.Misc, options.Order)
    return page.__KZTab
end

local __KZ_Window = setmetatable({Gui = __KZ_WindowGui, Screen = Screen}, {
    __index = function(object, key)
        if __KZ_WindowMethods[key] then return __KZ_WindowMethods[key] end
        return __KZ_WindowGui[key]
    end,
    __newindex = function(object, key, value)
        if __KZ_WindowMethods[key] then rawset(object,key,value) else pcall(function() __KZ_WindowGui[key] = value end) end
    end,
})
function __KZ_WindowMethods:CreateTab(options) return __KZ_CreateTab(options) end
function __KZ_WindowMethods:AddTab(options) return __KZ_CreateTab(options) end
function __KZ_WindowMethods:AddLabel(_) return nil end
function __KZ_WindowMethods:Notify(title,text,duration) return Toast(title,text,duration) end
function __KZ_WindowMethods:Unload()
    if destroyed then return end
    destroyed = true
    __KZ_Cozy.UIFont.Stop()
    __KZ_Cozy.Cleanup(false)
    __KZ_BackgroundMotion.Clear()
    for _, hook in ipairs(__KZ_UnloadHooks) do pcall(hook) end
    pcall(function() UserInputService.MouseIconEnabled = true end)
    pcall(function() if cursorGui and cursorGui.Parent then cursorGui:Destroy() end end)
    for _, connection in ipairs(connections) do pcall(function() connection:Disconnect() end) end
    if Screen and Screen.Parent then Screen:Destroy() end
end
function __KZ_WindowMethods:Destroy() return self:Unload() end

-- Shared unload function
__KZ_UniversalUnload = function() return __KZ_Window:Unload() end

-- Jump to search result
__KZ_QOL.JumpToSearchable = function(pageName, searchable)
    if not searchable or not searchable.Object then return end
    local ancestor = searchable.Object.Parent
    while ancestor and ancestor ~= PageHost do
        if __KZ_QOL.ExpandCard and __KZ_QOL.ExpandCard[ancestor] then __KZ_QOL.ExpandCard[ancestor]() end
        ancestor = ancestor.Parent
    end
    __KZ_SelectPage(pageName)
    task.defer(function()
        task.wait()
        local page = pages[pageName]
        local row = searchable.Object
        if not page or not page.Scroll or not row or not row.Parent then return end
        local scroll = page.Scroll
        local offset = (row.AbsolutePosition.Y - scroll.AbsolutePosition.Y) / math.max(Scale.Scale, .01)
        local desired = scroll.CanvasPosition.Y + offset - math.max(42, math.floor(scroll.AbsoluteSize.Y / math.max(Scale.Scale, .01) * 0.28))
        scroll.CanvasPosition = Vector2.new(0, math.max(0, desired))

        local old = row:FindFirstChild("_KZSearchHighlight")
        if old then old:Destroy() end
        local flash = New("UIStroke", {
            Parent = row, Name = "_KZSearchHighlight", Color = T.Accent, Transparency = 0,
            Thickness = 2.6, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        })
        local flashScale = New("UIScale", {Parent = row, Name = "_KZSearchPulse", Scale = 0.985})
        Tween(flashScale, 0.28, {Scale = 1.012}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        task.delay(0.3, function()
            if flashScale and flashScale.Parent then Tween(flashScale, 0.38, {Scale = 1}, Enum.EasingStyle.Quint) end
        end)
        task.delay(1.55, function()
            if flash and flash.Parent then Tween(flash, 1.05, {Transparency = 1, Thickness = 1}) end
        end)
        task.delay(2.65, function()
            if flash and flash.Parent then flash:Destroy() end
            if flashScale and flashScale.Parent then flashScale:Destroy() end
        end)
    end)
end

-- Search all tabs
SearchInput:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(SearchInput.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
    for _, child in ipairs(SearchResults:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
    __KZ_QOL.SearchEmpty.Visible = false
    if query == "" then SearchResults.Visible = false; DropdownLayer.Visible = false; return end
    local found = 0
    for pageName, page in pairs(pages) do
        for _, searchable in ipairs(page.Searchables or {}) do
            local description = tostring(searchable.Description or "")
            local haystack = tostring(searchable.Text or "") .. " " .. string.lower(description)
            if string.find(haystack, query, 1, true) then
                found = found + 1
                local item = New("TextButton", {
                    Parent = SearchResults, LayoutOrder = found, Size = UDim2.new(1, 0, 0, 48),
                    BackgroundColor3 = T.ElementBG, BackgroundTransparency = 0.14,
                    Text = "", AutoButtonColor = false, ZIndex = 501,
                })
                Corner(item, 9)
                local itemStroke = Stroke(item, "Border", 0.45)
                local itemTitle = New("TextLabel", {
                    Parent = item, Position = UDim2.fromOffset(10, 5), Size = UDim2.new(1, -20, 0, 17),
                    BackgroundTransparency = 1,
                    Text = tostring(searchable.Label or searchable.Text) .. "   •   " .. tostring(pageName),
                    Font = Enum.Font.GothamSemibold, TextSize = 10, TextColor3 = T.TextMain,
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    ZIndex = 502,
                })
                local itemDescription = New("TextLabel", {
                    Parent = item, Position = UDim2.fromOffset(10, 24), Size = UDim2.new(1, -20, 0, 16),
                    BackgroundTransparency = 1,
                    Text = description ~= "" and description or ("Open this control in " .. tostring(pageName)),
                    Font = Enum.Font.Gotham, TextSize = 9, TextColor3 = T.TextSub,
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    ZIndex = 502,
                })
                item.MouseEnter:Connect(function()
                    Tween(item, 0.14, {BackgroundTransparency = 0, BackgroundColor3 = T.ElementHoverBG})
                    Tween(itemStroke, 0.14, {Transparency = 0.1})
                end)
                item.MouseLeave:Connect(function()
                    Tween(item, 0.14, {BackgroundTransparency = 0.14, BackgroundColor3 = T.ElementBG})
                    Tween(itemStroke, 0.14, {Transparency = 0.45})
                end)
                BindTheme(function()
                    if item.Parent then
                        item.BackgroundColor3 = T.ElementBG
                        itemTitle.TextColor3 = T.TextMain
                        itemDescription.TextColor3 = T.TextSub
                        itemStroke.Color = T.Border
                    end
                end)
                local targetSearchable = searchable
                local targetPageName = pageName
                item.MouseButton1Click:Connect(function()
                    SearchResults.Visible = false
                    DropdownLayer.Visible = false
                    __KZ_QOL.JumpToSearchable(targetPageName, targetSearchable)
                end)
            end
        end
    end
    __KZ_QOL.SearchEmpty.Visible = found == 0
    PositionSearchResults()
    SearchResults.Visible = true
    DropdownLayer.Visible = true
end)

-- Window controls
local __KZ_AmbientTweens = {}
local __KZ_WindowOpen = true
local function __KZ_SetOpen(open)
    local c = __KZ_Cozy
    if not c.Ready or c.Active or destroyed or __KZ_QOL.Closing then return end
    if (open == true) == __KZ_WindowOpen and not c.WindowAnimating then return end
    local wasAnimating = c.WindowAnimating
    c.WindowGeneration = (c.WindowGeneration or 0) + 1
    local generation = c.WindowGeneration
    local wasOpen = __KZ_WindowOpen
    __KZ_WindowOpen = open == true
    c.WindowAnimating = true
    if __KZ_WindowOpen then
        Window.Visible, Dim.Visible, OpenButton.Visible = true, true, false
        local rest = c.WindowRestPosition or Window.Position
        if not wasOpen then
            Window.GroupTransparency = 1
            Window.Position = rest + UDim2.fromOffset(0, c.Reduced and 0 or 10)
            Scale.Scale = GetTargetScale() * (c.Reduced and 1 or .9)
        end
        Tween(Window, .3, {GroupTransparency = 0, Position = rest}, Enum.EasingStyle.Quint)
        Tween(Scale, .38, {Scale = GetTargetScale()}, Enum.EasingStyle.Quint)
        task.delay(c.Reduced and .09 or .39, function()
            if generation == c.WindowGeneration then c.WindowAnimating = false end
        end)
    else
        if wasOpen and not wasAnimating then c.WindowRestPosition = Window.Position end
        if activeDropdown then activeDropdown.Visible = false end
        if activeColorPopup then activeColorPopup.Visible = false end
        DropdownLayer.Visible = false
        Tween(Window, .2, {GroupTransparency = 1}, Enum.EasingStyle.Sine)
        Tween(Scale, .23, {Scale = GetTargetScale() * (c.Reduced and 1 or .96)}, Enum.EasingStyle.Quint)
        task.delay(c.Reduced and .09 or .24, function()
            if generation == c.WindowGeneration and not __KZ_WindowOpen and not destroyed and Window.Parent then
                Window.Visible, Dim.Visible, OpenButton.Visible = false, false, true
                c.WindowAnimating = false
            end
        end)
    end
end


MinimizeButton.MouseButton1Click:Connect(function() __KZ_SetOpen(false) end)
OpenButton.MouseButton1Click:Connect(function()
    -- Keep this flag until the next press: click may arrive after the drag's End event.
    if openButtonMoved then return end
    __KZ_SetOpen(true)
end)
CloseButton.MouseButton1Click:Connect(function()
    if destroyed or __KZ_QOL.Closing then return end
    __KZ_QOL.Closing = true
    __KZ_Cozy.WindowGeneration = (__KZ_Cozy.WindowGeneration or 0) + 1
    __KZ_Cozy.CancelTweens(Scale)
    Tween(Scale, __KZ_Cozy.Reduced and .08 or .22, {Scale = GetTargetScale() * (__KZ_Cozy.Reduced and 1 or .97)}, Enum.EasingStyle.Quint)
    Tween(Window, __KZ_Cozy.Reduced and .08 or .22, {GroupTransparency = 1}, Enum.EasingStyle.Sine)
    task.delay(__KZ_Cozy.Reduced and .08 or .23, function()
        if not destroyed then __KZ_Window:Unload() end
    end)
end)
table.insert(connections, UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == menuToggleKey then __KZ_SetOpen(not __KZ_WindowOpen) end
end))

local __KZ_Dragging, __KZ_DragStart, __KZ_StartPosition, __KZ_DragInput = false, nil, nil, nil
Topbar.InputBegan:Connect(function(input)
    if __KZ_Cozy.Active or __KZ_Cozy.WindowAnimating or __KZ_QOL.Closing then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        __KZ_Dragging, __KZ_DragStart, __KZ_StartPosition = true, input.Position, Window.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then __KZ_Dragging = false end end)
    end
end)
Topbar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then __KZ_DragInput = input end
end)
table.insert(connections, UserInputService.InputChanged:Connect(function(input)
    if __KZ_Dragging and input == __KZ_DragInput then
        local delta = input.Position - __KZ_DragStart
        local safe = Dim.AbsoluteSize
        local half = Window.AbsoluteSize / 2
        local x = __KZ_StartPosition.X.Scale * safe.X + __KZ_StartPosition.X.Offset + delta.X
        local y = __KZ_StartPosition.Y.Scale * safe.Y + __KZ_StartPosition.Y.Offset + delta.Y
        x = math.clamp(x, math.min(half.X, safe.X / 2), math.max(safe.X - half.X, safe.X / 2))
        y = math.clamp(y, math.min(half.Y, safe.Y / 2), math.max(safe.Y - half.Y, safe.Y / 2))
        Window.Position = UDim2.fromOffset(x, y)
    end
end))

local __KZ_BaseScale = 1
GetTargetScale = function() return math.min(uiScaleFactor, __KZ_BaseScale, 1.25) end
local function __KZ_UpdateResponsiveScale()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    local safe = Dim.AbsoluteSize
    if safe.X > 0 and safe.Y > 0 then viewport = safe end
    __KZ_BaseScale = math.max(.05, math.min((viewport.X - 24) / 1040, (viewport.Y - 24) / 650))
    if __KZ_WindowOpen then Scale.Scale = GetTargetScale() end
end
do
    local cameraConnection
    local function watchCamera()
        if cameraConnection then cameraConnection:Disconnect() end
        if workspace.CurrentCamera then
            cameraConnection = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(__KZ_UpdateResponsiveScale)
            table.insert(connections, cameraConnection)
        end
        __KZ_UpdateResponsiveScale()
    end
    table.insert(connections, workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera))
    table.insert(connections, Dim:GetPropertyChangedSignal("AbsoluteSize"):Connect(__KZ_UpdateResponsiveScale))
    watchCamera()
end
__KZ_UpdateResponsiveScale()

-- Animated background
-- Geometric ambient layer removed; theme artwork is the only background.

-- Mochi Atelier: detached navigation, floating header and an independent subtab dock.
-- Built on Mochi's original control/config API; local reference files inform presentation.
do
    Window.BackgroundTransparency = 1
    windowStroke.Enabled = false
    WindowFade.Visible, Artwork.Visible, ArtworkShade.Visible, ArtworkVignette.Visible = false, false, false, false
    if __KZ_BackgroundMotion.Layer then __KZ_BackgroundMotion.Layer.Visible = false end
    __KZ_Cozy.Shadow.Visible = false
    __KZ_Cozy.Shadow.BackgroundTransparency = 1
    Sidebar.Position = UDim2.fromOffset(0, 44)
    Sidebar.BackgroundTransparency = .035
    Corner(Sidebar, 18)
    Stroke(Sidebar, "Border", .3)
    sideLine.Visible = false
    Topbar.Size = UDim2.new(1, 0, 0, 68)
    Corner(Topbar, 17)
    Stroke(Topbar, "Border", .3)
    topLine.Visible = false
    PageTitle.Position = UDim2.fromOffset(20, 28)
    PageTitle.Size = UDim2.new(1, -370, 0, 26)
    PageTitle.TextSize = 20
    Breadcrumb.Position = UDim2.fromOffset(21, 10)
    Breadcrumb.Size = UDim2.new(1, -370, 0, 16)
    Breadcrumb.TextSize = 9
    PageHost.Position = UDim2.fromOffset(0, 84)
    PageHost.Size = UDim2.new(1, 0, 1, -144)
    BrandTitle.Text = "Mochi"
    BrandSub.Text = "YOUR LITTLE WORKSPACE"
    __KZ_QOL.NavCaption.Text = "EXPLORE"
    SearchInput.PlaceholderText = "Find a feature..."
    __KZ_QOL.Subtabs = {}
    __KZ_QOL.SubDock = New("Frame", {
        Parent = Content, Name = "FloatingSubtabs", AnchorPoint = Vector2.new(.5, 1),
        Position = UDim2.new(.5, 0, 1, 0), Size = UDim2.new(1, 0, 0, 44),
        BackgroundColor3 = T.SidebarBG, BackgroundTransparency = .035, ZIndex = 30,
    })
    Corner(__KZ_QOL.SubDock, 14)
    Stroke(__KZ_QOL.SubDock, "Border", .3)
    __KZ_QOL.SubScroll = New("ScrollingFrame", {
        Parent = __KZ_QOL.SubDock, Position = UDim2.fromOffset(8, 6), Size = UDim2.new(1, -16, 1, -12),
        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0,
        AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(),
        ScrollingDirection = Enum.ScrollingDirection.X, ZIndex = 31,
    })
    New("UIListLayout", {Parent = __KZ_QOL.SubScroll, FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})
    function __KZ_QOL.UpdateSubDock(name)
        local page = pages[name]
        local parentName = page and page.ParentTab or name
        for _, child in ipairs(__KZ_QOL.SubScroll:GetChildren()) do
            if child:IsA("GuiObject") then child:Destroy() end
        end
        local entries = __KZ_QOL.Subtabs[parentName] or {{Name = "All sections", Page = name}}
        for index, entry in ipairs(entries) do
            local active = entry.Page == name
            local button = New("TextButton", {
                Parent = __KZ_QOL.SubScroll, Name = entry.Name, LayoutOrder = index,
                Size = UDim2.fromOffset(math.clamp(#entry.Name * 7 + 32, 96, 200), 32),
                BackgroundColor3 = active and T.Accent or T.ControlBG,
                BackgroundTransparency = active and .06 or 1, Text = entry.Name,
                Font = Enum.Font.GothamSemibold, TextSize = 11,
                TextColor3 = active and T.MainBG or T.TextSub, AutoButtonColor = false, ZIndex = 32,
            })
            Corner(button, 9)
            button.MouseButton1Click:Connect(function() __KZ_SelectPage(entry.Page) end)
            button.MouseEnter:Connect(function() if not active then Tween(button, .12, {BackgroundTransparency = .1}) end end)
            button.MouseLeave:Connect(function() if not active then Tween(button, .12, {BackgroundTransparency = 1}) end end)
        end
    end
    BindTheme(function()
        Topbar.BackgroundTransparency = .035
        Sidebar.BackgroundTransparency = .035
        __KZ_QOL.SubDock.BackgroundColor3 = T.SidebarBG
        __KZ_QOL.UpdateSubDock(currentPage)
    end)
    -- A permanent pin removes the moving target created by hover-only navigation.
    __KZ_QOL.Pin = New("TextButton", {
        Parent = Sidebar, Position = UDim2.new(1, -29, 0, 7), Size = UDim2.fromOffset(22, 22),
        BackgroundTransparency = 1, Text = "+", TextColor3 = T.TextSub, TextSize = 16,
        Font = Enum.Font.GothamSemibold, ZIndex = 28,
    })
    __KZ_QOL.Pin.MouseButton1Click:Connect(function()
        local control = ConfigManager.Flags["Expand Sidebar on Hover"]
        if control and control.Set then control.Set(not sidebarHoverEnabled, true) end
    end)
    __KZ_QOL.Pin.Text = sidebarHoverEnabled and "+" or "−"
    BindTheme(function() __KZ_QOL.Pin.TextColor3 = T.TextSub end)
    -- Preserve visibility when a card is collapsed; rows added later are folded too.
    function __KZ_QOL.Collapsible(card, heading)
        local hidden, folded = {}, false
        local button = New("TextButton", {Parent = heading, Position = UDim2.new(1, -24, 0, 1),
            Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, Text = "−",
            Font = Enum.Font.GothamMedium, TextSize = 18, TextColor3 = T.TextSub})
        local function setFolded(value)
            folded = value == true
            card:SetAttribute("MochiCollapsed", folded)
            for _, child in ipairs(card:GetChildren()) do
                if child:IsA("GuiObject") and child ~= heading then
                    if folded then hidden[child] = child.Visible; child.Visible = false
                    elseif hidden[child] ~= nil then child.Visible = hidden[child]; hidden[child] = nil end
                end
            end
            button.Text = folded and "+" or "−"
        end
        button.MouseButton1Click:Connect(function() setFolded(not folded) end)
        card.ChildAdded:Connect(function(child)
            if folded and child:IsA("GuiObject") and child ~= heading then hidden[child] = child.Visible; child.Visible = false end
        end)
        __KZ_QOL.ExpandCard = __KZ_QOL.ExpandCard or setmetatable({}, {__mode = "k"})
        __KZ_QOL.ExpandCard[card] = function() if folded then setFolded(false) end end
        BindTheme(function() if button.Parent then button.TextColor3 = T.TextSub end end)
    end
    -- Controls in custom tabs can sit in independent columns, like the local references.
    function __KZ_QOL.SectionParent(page, column)
        if not page.MochiColumns then
            local row = New("Frame", {Parent = page.Scroll, Name = "SectionColumns",
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1})
            local layout = New("UIListLayout", {Parent = row, FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 16), SortOrder = Enum.SortOrder.LayoutOrder})
            page.MochiColumns = {}
            for index = 1, 2 do
                local col = New("Frame", {Parent = row, LayoutOrder = index, Size = UDim2.new(.5, -8, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1})
                New("UIListLayout", {Parent = col, Padding = UDim.new(0, 16), SortOrder = Enum.SortOrder.LayoutOrder})
                page.MochiColumns[index] = setmetatable({Body = col}, {__index = page})
            end
            local function reflow()
                local narrow = page.Scroll.AbsoluteSize.X / math.max(Scale.Scale, .01) < 640
                layout.FillDirection = narrow and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal
                for _, col in ipairs(page.MochiColumns) do col.Body.Size = UDim2.new(narrow and 1 or .5, narrow and 0 or -8, 0, 0) end
            end
            page.Scroll:GetPropertyChangedSignal("AbsoluteSize"):Connect(reflow)
            reflow()
        end
        page.MochiSectionCount = (page.MochiSectionCount or 0) + 1
        local index = column == "Right" and 2 or column == "Left" and 1 or ((page.MochiSectionCount - 1) % 2 + 1)
        return page.MochiColumns[index]
    end
    function __KZ_WindowMethods:ResetLayout()
        Window.Position = UDim2.fromScale(.5, .5)
        __KZ_Cozy.WindowRestPosition = Window.Position
        uiScaleFactor = 1
        __KZ_UpdateResponsiveScale()
    end
    function __KZ_WindowMethods:SetVisible(value) __KZ_SetOpen(value == true) end
end

for card in pairs(__KZ_SectionControls) do
    local heading = card:FindFirstChild("SectionHeading")
    if heading then __KZ_QOL.Collapsible(card, heading) end
end
do
    local tab = __KZ_CreateTab({Name = "Icons", Icon = "lucide:palette", Order = 998})
    local page = tab._page
    local system = __KZ_Cozy.IconSystem
    local card = Section(page, "Your icon shelf", "Pick a pack, search an icon, then select it to copy its name.")
    local provider, query = "lucide", ""
    local refresh
    local labels = {}
    for _, source in ipairs(system.Sources) do table.insert(labels, source.Name) end
    local chosen = "lucide:house"
    local selected = Textbox(page, card, "Selected icon", "provider:icon-name", chosen, function(value) chosen = value end)
    local sourceLabel = __KZ_Label(card, page, "")
    local status = __KZ_Label(card, page, "")
    Dropdown(page, card, "Icon collection", labels, "Lucide", function(value)
        for _, source in ipairs(system.Sources) do
            if source.Name == value then
                provider = source.Id
                sourceLabel.SetValue(nil, source.Mode .. " · " .. source.URL)
            end
        end
        if refresh then refresh() end
    end)
    Textbox(page, card, "Search icons", "Try heart, gear, or house...", "", function(value) query = value; if refresh then refresh() end end)
    local grid = New("Frame", {Parent = card, Name = "IconGrid", Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1})
    New("UIGridLayout", {Parent = grid, CellSize = UDim2.fromOffset(126, 78), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder})
    refresh = function()
        for _, child in ipairs(grid:GetChildren()) do if child:IsA("GuiObject") then child:Destroy() end end
        local icons = system.List(provider, query)
        status.SetValue(nil, #icons > 0 and (tostring(#icons) .. " icons · select to copy") or "No imported icons in this pack yet. Register a Roblox image with UI.IconRegistry.Register.")
        for index, key in ipairs(icons) do
            local tile = New("TextButton", {Parent = grid, LayoutOrder = index, BackgroundColor3 = T.ControlBG,
                BackgroundTransparency = .12, Text = "", AutoButtonColor = false})
            Corner(tile, 10)
            local image = New("ImageLabel", {Parent = tile, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(.5, 0, 0, 12),
                Size = UDim2.fromOffset(26, 26), BackgroundTransparency = 1, ImageColor3 = T.TextMain})
            local available = system.Apply(image, key)
            if not available then
                New("TextLabel", {Parent = image, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
                    Text = "◇", TextSize = 24, Font = Enum.Font.Gotham, TextColor3 = T.TextSub})
            end
            New("TextLabel", {Parent = tile, Position = UDim2.fromOffset(5, 46), Size = UDim2.new(1, -10, 0, 24),
                BackgroundTransparency = 1, Text = key:match(":(.+)$") or key, Font = Enum.Font.GothamMedium,
                TextSize = 10, TextColor3 = T.TextSub, TextTruncate = Enum.TextTruncate.AtEnd})
            tile.MouseButton1Click:Connect(function()
                chosen = key
                selected.Set(key, false)
                if type(setclipboard) == "function" then
                    local ok = pcall(setclipboard, key)
                    Toast(ok and "Icon copied" or "Icon selected", key, 2)
                else Toast("Icon selected", key .. " · copy it from the field above.", 3) end
            end)
            tile.MouseEnter:Connect(function() Tween(tile, .12, {BackgroundColor3 = T.ElementHoverBG}) end)
            tile.MouseLeave:Connect(function() Tween(tile, .12, {BackgroundColor3 = T.ControlBG}) end)
        end
    end
    sourceLabel.SetValue(nil, "Bundled · https://lucide.dev/icons/")
    Button(page, card, "Copy collection link", false, function()
        for _, source in ipairs(system.Sources) do if source.Id == provider then
            if type(setclipboard) == "function" then pcall(setclipboard, source.URL) end
            Toast(source.Name, source.URL, 5)
        end end
    end)
    local credits = Section(page, "Made with good company", "Icons keep their source names and creator credits.")
    __KZ_Label(credits, page, "Lucide contributors · ISC | Tailwind Labs / Heroicons · MIT")
    __KZ_Label(credits, page, "Font Awesome free solid icons · CC BY 4.0 | Iconsax sample via SVG Repo · CC0 listing")
    __KZ_Label(credits, page, "Flaticon, SVG Repo and ff0l: import your licensed image assets with their credits.")
    if system.Atlas == "" then __KZ_Label(credits, page, "For full icon rendering, supply UI options IconAtlas with the uploaded assets/mochi-icons.png image ID.") end
    refresh()
    BindTheme(function() if grid.Parent then refresh() end end)
end

-- Default pages
__KZ_Cozy.NavIcons, __KZ_Cozy.IconLookup = {}, {}
__KZ_Cozy.IconAtlas = __KZ_Cozy.Asset("mochi-lucide-v2.png")
if __KZ_Cozy.IconAtlas ~= "" then
    for index, name in ipairs({"Home", "QB", "Catching", "Kicker", "Player", "Physics", "Visual", "Defense", "Automatics", "Trolling", "Misc", "World", "Settings", "Search", "Close", "Minimize", "Chevron", "Paw", "Scripts", "Combat", "Players", "Visuals", "Movement", "Teleport", "ESP", "Main", "Config", "Info", "Favorites", "Active", "CatchingAssist", "Kicking"}) do
        local offset = Vector2.new(((index - 1) % 8) * 64, math.floor((index - 1) / 8) * 64)
        __KZ_Cozy.NavIcons[name] = offset
        __KZ_Cozy.IconLookup[name:lower():gsub("[^%w]", "")] = offset
    end
    __KZ_Cozy.IconLookup["house"] = __KZ_Cozy.NavIcons.Home
    __KZ_Cozy.IconLookup["crosshair"] = __KZ_Cozy.NavIcons.QB
    __KZ_Cozy.IconLookup["hand"] = __KZ_Cozy.NavIcons.Catching
    __KZ_Cozy.IconLookup["footprints"] = __KZ_Cozy.NavIcons.Kicker
    __KZ_Cozy.IconLookup["userround"] = __KZ_Cozy.NavIcons.Player
    __KZ_Cozy.IconLookup["atom"] = __KZ_Cozy.NavIcons.Physics
    __KZ_Cozy.IconLookup["eye"] = __KZ_Cozy.NavIcons.Visual
    __KZ_Cozy.IconLookup["shield"] = __KZ_Cozy.NavIcons.Defense
    __KZ_Cozy.IconLookup["zap"] = __KZ_Cozy.NavIcons.Automatics
    __KZ_Cozy.IconLookup["cat"] = __KZ_Cozy.NavIcons.Trolling
    __KZ_Cozy.IconLookup["boxes"] = __KZ_Cozy.NavIcons.Misc
    __KZ_Cozy.IconLookup["globe"] = __KZ_Cozy.NavIcons.World
    __KZ_Cozy.IconLookup["settings2"] = __KZ_Cozy.NavIcons.Settings
    __KZ_Cozy.IconLookup["search"] = __KZ_Cozy.NavIcons.Search
    __KZ_Cozy.IconLookup["x"] = __KZ_Cozy.NavIcons.Close
    __KZ_Cozy.IconLookup["minus"] = __KZ_Cozy.NavIcons.Minimize
    __KZ_Cozy.IconLookup["chevronright"] = __KZ_Cozy.NavIcons.Chevron
    __KZ_Cozy.IconLookup["pawprint"] = __KZ_Cozy.NavIcons.Paw
    __KZ_Cozy.IconLookup["codexml"] = __KZ_Cozy.NavIcons.Scripts
    __KZ_Cozy.IconLookup["swords"] = __KZ_Cozy.NavIcons.Combat
    __KZ_Cozy.IconLookup["users"] = __KZ_Cozy.NavIcons.Players
    __KZ_Cozy.IconLookup["scaneye"] = __KZ_Cozy.NavIcons.Visuals
    __KZ_Cozy.IconLookup["personstanding"] = __KZ_Cozy.NavIcons.Movement
    __KZ_Cozy.IconLookup["navigation"] = __KZ_Cozy.NavIcons.Teleport
    __KZ_Cozy.IconLookup["scaneye"] = __KZ_Cozy.NavIcons.ESP
    __KZ_Cozy.IconLookup["house"] = __KZ_Cozy.NavIcons.Main
    __KZ_Cozy.IconLookup["slidershorizontal"] = __KZ_Cozy.NavIcons.Config
    __KZ_Cozy.IconLookup["info"] = __KZ_Cozy.NavIcons.Info
    __KZ_Cozy.IconLookup["heart"] = __KZ_Cozy.NavIcons.Favorites
    __KZ_Cozy.IconLookup["activity"] = __KZ_Cozy.NavIcons.Active
    __KZ_Cozy.IconLookup["hand"] = __KZ_Cozy.NavIcons.CatchingAssist
    __KZ_Cozy.IconLookup["footprints"] = __KZ_Cozy.NavIcons.Kicking
    for _,stat in pairs(__KZ_QOL.HeaderStats) do __KZ_Cozy.SetIcon(stat.Icon,stat.IconName) end
    __KZ_Cozy.SetIcon(SearchIcon, "Search")
    __KZ_Cozy.SetIcon(CloseButton, "Close")
    __KZ_Cozy.SetIcon(MinimizeButton, "Minimize")
end

__KZ_AddNav("Home", ICONS.Home, 1)
__KZ_AddNav("Settings", ICONS.Settings, 999)
__KZ_ApplyTheme()
__KZ_SelectPage("Home")
Window.Visible = false
Window.Active = false
Window.GroupTransparency = 1
Scale.Scale = GetTargetScale()

-- Stage 3 follows creation of the interface and registered settings.
__KZ_Cozy.Progress(3, "Loading settings…")
__KZ_Cozy.RevealContent = function()
    Watermark.Visible = watermarkEnabled
    if __KZ_QOL.OnHomeReady then __KZ_QOL.OnHomeReady() end
    local page = pages[currentPage]
    if not page or not page.Group.Parent or __KZ_Cozy.Reduced then return end
    page.Group.GroupTransparency = 1
    page.Group.Position = UDim2.fromOffset(0, 8)
    Tween(page.Group, .32, {GroupTransparency = 0, Position = UDim2.fromOffset(0, 0)}, Enum.EasingStyle.Quint)
end

-- Legacy support
KZAdapter = {}
KZAdapter.Version = "Mochi Hub · Atelier 2.0"
KZAdapter.Theme = {Hightlight = T.Accent, Accent = T.Accent}
BindTheme(function() KZAdapter.Theme.Hightlight = T.Accent; KZAdapter.Theme.Accent = T.Accent end)
function KZAdapter:Track(connection) table.insert(connections, connection); return connection end
function KZAdapter:RandomString() return tostring(math.random(100000,999999)) end
function KZAdapter:CreateNotifier()
    local function call(a,b,c,d)
        if type(a) == "table" then return Toast(b,c,d) end
        return Toast(a,b,c)
    end
    return {new = call, Notify = call}
end
function KZAdapter:Unload() return __KZ_Window:Unload() end
function KZAdapter.new(config)
    config = config or {}
    pcall(function()
        if config.SubTitle and BrandSub and BrandSub.Parent then BrandSub.Text = string.upper(tostring(config.SubTitle)) end
        if config.SubTitle and ProfileStatus and ProfileStatus.Parent then ProfileStatus.Text = "●  " .. string.upper(tostring(config.SubTitle)) end
    end)
    return __KZ_Window
end
KZAdapter.ProtectGui = function(first, second)
    local gui = second or first
    pcall(function() if protect_gui then protect_gui(gui) elseif protectgui then protectgui(gui) elseif syn and syn.protect_gui then syn.protect_gui(gui) end end)
end

LyraZen = {}
LyraZen.Version = "Mochi Hub · Atelier 2.0"
LyraZen.Theme = T
function LyraZen:Track(connection) return KZAdapter:Track(connection) end
function LyraZen:RandomString() return KZAdapter:RandomString() end
function LyraZen:CreateNotifier() return KZAdapter:CreateNotifier() end
function LyraZen:Unload() return KZAdapter:Unload() end
function LyraZen.new(config) return KZAdapter.new(config) end
LyraZen.ProtectGui = KZAdapter.ProtectGui

-- Keep the final API on an existing table so this large one-file UI stays
-- below Luau's 200-local-register compilation limit.
KZAdapter.__KZ_UI_API = {
    Version = "MochiHub-Atelier-2.0",
    IconRegistry = __KZ_Cozy.IconSystem,
    SubtabDock = __KZ_QOL.SubDock,
    ResetLayout = function() __KZ_Window:ResetLayout() end,
    Window = __KZ_Window, WindowGui = Window, Screen = Screen,
    Theme = T, Themes = Themes, ThemeName = function() return themeName end,
    Icons = ICONS, pages = pages, navEntries = navEntries, AccentSyncPickers = AccentSyncPickers,
    JumpToSearchable = __KZ_QOL.JumpToSearchable, UpdateActiveUI = __KZ_QOL.UpdateActiveUI, DisableAllFeatures = __KZ_QOL.DisableAllFeatures,
    ConfigManager = ConfigManager, MochiAdapter = KZAdapter, KZAdapter = KZAdapter, LyraZen = LyraZen,
    New = New, Corner = Corner, Stroke = Stroke, Tween = Tween, Gradient = Gradient,
    BindTheme = BindTheme, Mix = Mix, themeBindings = themeBindings, connections = connections,
    Scale = Scale, Sidebar = Sidebar, NavScroll = NavScroll, Topbar = Topbar, PageHost = PageHost,
    PageTitle = PageTitle, Breadcrumb = Breadcrumb, SearchInput = SearchInput, SearchBox = SearchBox,
    SearchIcon = SearchIcon, SearchResults = SearchResults, DropdownLayer = DropdownLayer,
    Watermark = Watermark, watermarkLabel = watermarkLabel, Dim = Dim, OpenButton = OpenButton,
    CloseButton = CloseButton, MinimizeButton = MinimizeButton, BrandLogoShell = BrandLogoShell,
    Logo = BrandLogo, BrandTitle = BrandTitle, BrandSub = BrandSub, Profile = Profile,
    Avatar = Avatar, ProfileName = ProfileName, ProfileStatus = ProfileStatus, SideFooter = SideFooter,
    windowStroke = windowStroke, sideLine = sideLine, topLine = topLine,
    searchResultsStroke = searchResultsStroke, watermarkStroke = watermarkStroke,
    SIDEBAR_COMPACT = SIDEBAR_COMPACT, SIDEBAR_OPEN = SIDEBAR_OPEN,
    uiScaleFactor = uiScaleFactor, sidebarExpanded = sidebarExpanded, currentPage = currentPage,
    activeDropdown = activeDropdown, activeColorPopup = activeColorPopup,
    CreatePage = CreatePage, Section = Section, Toggle = Toggle, Slider = Slider,
    RangeSlider = RangeSlider, Dropdown = Dropdown, Button = Button, Textbox = Textbox,
    Keybind = Keybind, Colorpicker = Colorpicker, Divider = Divider, Toast = Toast,
    notify = notify, ApplyContentLayout = ApplyContentLayout, SetSidebar = SetSidebar,
    SelectPage = __KZ_SelectPage, SetOpen = __KZ_SetOpen, GetTargetScale = GetTargetScale,
    OnUnload = function(callback) if type(callback) == "function" then table.insert(__KZ_UnloadHooks, callback) end; return callback end,
    SetTheme = function(name) local control = ConfigManager.Flags["UI Theme"]; if control and control.Set then control.Set(name, true) end end,
    GetCursor = function() return currentCursor end,
    IsDestroyed = function() return destroyed end,
}
KZAdapter.__KZ_UI_API.CreateWindow = function(_) return __KZ_Window end
KZAdapter.__KZ_UI_API.ReportLoadingStage = __KZ_Cozy.Progress
KZAdapter.__KZ_UI_API.FinishLoading = function() __KZ_Cozy.Finish() end
KZAdapter.__KZ_UI_API.FailLoading = function(message)
    warn("Mochi Hub: " .. tostring(message))
    __KZ_Cozy.Finish(true)
end
if __KZ_UI_OPTIONS.ManualReady ~= true then __KZ_Cozy.Finish() end
return KZAdapter.__KZ_UI_API
end
