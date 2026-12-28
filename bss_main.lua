local Players    = game:GetService("Players")
local UIS        = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local VIM        = game:GetService("VirtualInputManager")
local player     = Players.LocalPlayer

-- ================= CONSTANTS =================
local PART_NAME = "HeadPlatform_" .. player.UserId
local CONFIG = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local COL_ON  = Color3.fromRGB(13,126,110)
local COL_OFF = Color3.fromRGB(40,57,78)
local COL_TOKEN_ACTIVE = Color3.fromRGB(0, 120, 180)
local COL_FIELD_ACTIVE = Color3.fromRGB(13,126,110)

-- ================= STATE =================
local state = {
	scriptEnabled = true,
	walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
	keepWalkSpeed = true, minimized = false, isAnimating = false,
	autoFarm = false, activeTab = "main", farmPanel = "token",
}


-- ================= TOKEN DATA =================
local ALL_TOKENS = {
    {id="rbxassetid://1472425802", name="Bear Morph", emoji="", priority=false},
    {id="rbxassetid://1442700745", name="Rage", emoji="", priority=false},
    {id="rbxassetid://2499514197", name="Honey Mark", emoji="", priority=false},
    {id="rbxassetid://2314214749", name="Stinger", emoji="", priority=false},
    {id="rbxassetid://2863122826", name="Micro Converter", emoji="", priority=false},
    {id="rbxassetid://2863468407", name="Field Dice", emoji="", priority=false},
    {id="rbxassetid://8277898895", name="Whirligig", emoji="", priority=false},
    {id="rbxassetid://2495936060", name="Blue Extract", emoji="", priority=false},
    {id="rbxassetid://2545746569", name="Oil", emoji="", priority=false},
    {id="rbxassetid://1952682401", name="Sunflower Seed", emoji="", priority=false},
    {id="rbxassetid://2306224708", name="Moon Charm", emoji="", priority=false},
    {id="rbxassetid://4483267595", name="Neonberry", emoji="", priority=false},
    {id="rbxassetid://8058047989", name="Red Balloon", emoji="", priority=false},
    {id="rbxassetid://2060626811", name="Ant Pass", emoji="", priority=false},
    {id="rbxassetid://13369738621", name="Broken Drive", emoji="", priority=false},
    {id="rbxassetid://1471848094", name="Silver Egg", emoji="", priority=false},
    {id="rbxassetid://1471849394", name="Gold Egg", emoji="", priority=false},
    {id="rbxassetid://1471850677", name="Diamond Egg", emoji="", priority=false},
    {id="rbxassetid://102919124614648", name="Bloom Shaker", emoji="", priority=false},
    {id="rbxassetid://109523888477729", name="ID 8477729", emoji="", priority=false},
    {id="rbxassetid://104576490572761", name="ID 0572761", emoji="", priority=false},
	-- ====== ITEMS TOKENs ======
	{ id = "rbxassetid://183390139",  name = "Cog",             emoji = "⚙️", priority = false },
	{ id = "rbxassetid://1674871631", name = "Ticket",          emoji = "🎫", priority = true },
	{ id = "rbxassetid://1838129169", name = "Gumdrop",         emoji = "", priority = false },
	{ id = "rbxassetid://3012679515", name = "Coconut",         emoji = "🥥", priority = false },
	{ id = "rbxassetid://6087969886", name = "Snow Flake",      emoji = "❄️", priority = true },

	{ id = "rbxassetid://8277901755", name = "Honey Suckle",    emoji = "", priority = false },


	{ id = "rbxassetid://8054996680", name = "Smooth Dice",     emoji = "🎲", priority = false },
	{ id = "rbxassetid://8055428094", name = "Loaded Dice",     emoji = "🎲", priority = false },
	{ id = "rbxassetid://3080740120", name = "Jelly Bean",      emoji = "🫘", priority = false },
	{ id = "rbxassetid://2495935291", name = "Red Extract",     emoji = "🧪", priority = false },

	{ id = "rbxassetid://2542899798", name = "Glitter",         emoji = "✨", priority = false },
	{ id = "rbxassetid://2504978518", name = "Glue",            emoji = "🧴", priority = false },

	{ id = "rbxassetid://2584584968", name = "Enzymes",         emoji = "🧪", priority = false },
	--Tropical Drink
	{ id = "rbxassetid://3030569073", name = "Cloud Vial",      emoji = "☁️", priority = false },
	{ id = "rbxassetid://3036899811", name = "Robo Pass",       emoji = "🤖", priority = false },
	{ id = "rbxassetid://2028574353", name = "Treat",           emoji = "🦴", priority = false },

	{ id = "rbxassetid://1952740625", name = "Strawberry",      emoji = "🍓", priority = false },
	{ id = "rbxassetid://1952796032", name = "Pineapple",       emoji = "🍍", priority = false },
	{ id = "rbxassetid://2028453802", name = "Blueberry",      emoji = "🫐", priority = true },
	{ id = "rbxassetid://4483236276", name = "Bitterberry",    emoji = "🫐", priority = false },

	{ id = "rbxassetid://6077173317", name = "Gingerbread Bear",emoji = "🍪", priority = true },

	{ id = "rbxassetid://1471882621", name = "Royal Jelly",     emoji = "🍯", priority = false },
	{ id = "rbxassetid://2319943273", name = "Star Jelly",      emoji = "⭐", priority = true },
	{ id = "rbxassetid://1472135114", name = "Honey",           emoji = "🍯", priority = false },

	-- ====== SKILL TOKENS ======
	{ id = "rbxassetid://1629547638", name = "Link",            emoji = "🔗", priority = true },
	{ id = "rbxassetid://65867881",   name = "Haste",           emoji = "💨", priority = false },
	{ id = "rbxassetid://1442859163", name = "Red Boost",       emoji = "🔴", priority = false },
	{ id = "rbxassetid://1442863423", name = "Blue Boost",      emoji = "🔵", priority = false },
	{ id = "rbxassetid://1442725244", name = "Bomb",            emoji = "💣", priority = false },
	{ id = "rbxassetid://1442764904", name = "Bomb Plus",       emoji = "💥", priority = false },
	{ id = "rbxassetid://1472256444", name = "Baby's Love",     emoji = "💖", priority = false },
	{ id = "rbxassetid://2499540966", name = "Pollen Mark",            emoji = "✏️", priority = false },
	{ id = "rbxassetid://253828517",  name = "Melody",          emoji = "🎵", priority = false },
	{ id = "rbxassetid://1629649299", name = "Focus",           emoji = "🔍", priority = false },
	{ id = "rbxassetid://8173559749", name = "Target Practice", emoji = "🎯", priority = false },
	{ id = "rbxassetid://2305425690", name = "Puppy's Love",    emoji = "🐶", priority = false },
	{ id = "rbxassetid://1671281844", name = "Beamstorm",       emoji = "⚡", priority = false },
	{ id = "rbxassetid://8083436978", name = "Blue Balloon",    emoji = "🎈", priority = false },
	{ id = "rbxassetid://2319100769", name = "Fetch",           emoji = "🦮", priority = false },
	{ id = "rbxassetid://4889322534", name = "Fuzz Bombs",      emoji = "🐝", priority = false },
	{ id = "rbxassetid://5877939956", name = "Glitch",          emoji = "👾", priority = false },
	{ id = "rbxassetid://177997841",  name = "Glob",            emoji = "🟢", priority = false },
	{ id = "rbxassetid://1839454544", name = "Gummy Storm",     emoji = "🍬", priority = false },
	{ id = "rbxassetid://2319083910", name = "Impale",          emoji = "🗡️", priority = false },
	{ id = "rbxassetid://4519549299", name = "Inferno",         emoji = "🔥", priority = false },
	{ id = "rbxassetid://2000457501", name = "Inspire",         emoji = "✨", priority = false },
	{ id = "rbxassetid://3080529618", name = "Jelly Bean",      emoji = "🫘", priority = false },
	{ id = "rbxassetid://4528379338", name = "Mark Surge",      emoji = "📈", priority = false },
	{ id = "rbxassetid://5877998606", name = "Mind Hack",       emoji = "🧠", priority = false },
	{ id = "rbxassetid://4889470194", name = "Pollen Haze",     emoji = "🌸", priority = false },
	{ id = "rbxassetid://1874564120", name = "Pulse",           emoji = "💫", priority = false },
	{ id = "rbxassetid://3582501342", name = "Rain Call",       emoji = "🌧️", priority = false },
	{ id = "rbxassetid://1104415222", name = "Scratch",         emoji = "🐾", priority = false },
	{ id = "rbxassetid://4528414666", name = "Summon Frog",     emoji = "🐸", priority = false },
	{ id = "rbxassetid://8083943936", name = "Surprise Party",  emoji = "🎉", priority = false },
	{ id = "rbxassetid://3582519526", name = "Tornado",         emoji = "🌪️", priority = false },
	{ id = "rbxassetid://4519523935", name = "Triangulate",     emoji = "🔺", priority = false },
}

-- BUG FIX 1: tokenPriorityMap[id] = false là falsy -> "if tokenPriorityMap[tex]" không phân biệt
-- được token priority=false với token không có trong map.
-- Fix: dùng tokenPriorityMap[id] = true/nil thay vì true/false
-- Chỉ insert vào map khi priority = true
local tokenPriorityMap, tokenNameMap = {}, {}
local catalog={byId={},extra={}}
function catalog.texture(raw)
    if type(raw)~="string" then return nil end
    local n=raw:match("[?&]id=(%d+)") or raw:match("^rbxassetid://(%d+)$") or raw:match("^(%d+)$")
    return n and n~="0" and "rbxassetid://"..n or nil
end
function catalog.insert(raw,name,priority,extra)
    local id=catalog.texture(raw)
    if not id then return end
    if catalog.byId[id] then return catalog.byId[id] end
    if extra and #ALL_TOKENS>=400 then return end
    local t={id=id,name=name or ("ID "..id:sub(-7)),priority=priority==true,emoji=""}
    table.insert(ALL_TOKENS,t)
    catalog.byId[id]=t
    if extra then catalog.extra[id]=t.name end
    tokenPriorityMap[id]=t.priority or nil
    if not extra then tokenNameMap[id]=t.name end
    if catalog.draw then catalog.draw(t,#ALL_TOKENS) end
    return t
end
function catalog.observe(x)
    if not state.scriptEnabled then return end
    if not x or not x.Parent or x.Name~="C" then return end
    local decal=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
    if not decal or not decal:IsA("Decal") then return end
    local id=catalog.texture(decal.Texture)
    if not id or catalog.byId[id] then return end
    local kind=x:GetAttribute("TokenType")
    if type(kind)~="string" or #kind>32 or kind=="" then kind=nil end
    catalog.insert(id,kind,false,true)
end

for _, t in ipairs(ALL_TOKENS) do
	if t.priority then
		tokenPriorityMap[t.id] = true  -- chỉ mark token ưu tiên, nil = không ưu tiên
	end
	tokenNameMap[t.id] = t.emoji .. " " .. t.name
end

-- ================= FIELD DATA =================
local FIELDS = {
	["Sunflower Field"]   = {pos = Vector3.new(-209.0, 1.5, 176.6),     sizeX = 95,  sizeZ = 145},
	["Dandelion Field"]   = {pos = Vector3.new(-30.7, 1.5, 220.6),      sizeX = 160, sizeZ = 90},
	["Mushroom Field"]    = {pos = Vector3.new(-89.7, 2.0, 111.7),      sizeX = 140, sizeZ = 105},
	["Blue Flower Field"] = {pos = Vector3.new(146.9, 2.1, 99.3),       sizeX = 185, sizeZ = 85},
	["Clover Field"]      = {pos = Vector3.new(157.5, 31.6, 196.4),     sizeX = 120, sizeZ = 130},
	["Spider Field"]      = {pos = Vector3.new(-43.5, 18.1, -13.6),     sizeX = 130, sizeZ = 125},
	["Strawberry Field"]  = {pos = Vector3.new(-178.2, 18.1, -9.9),     sizeX = 105, sizeZ = 120},
	["Bamboo Field"]      = {pos = Vector3.new(133.0, 18.2, -25.6),     sizeX = 170, sizeZ = 90},
	["Pineapple Patch"]   = {pos = Vector3.new(256.5, 66.1, -207.5),    sizeX = 150, sizeZ = 110},
	["Cactus Field"]      = {pos = Vector3.new(-188.5, 65.5, -101.6),   sizeX = 150, sizeZ = 80},
	["Pumpkin Patch"]     = {pos = Vector3.new(-138.5, 65.5, -183.8),   sizeX = 150, sizeZ = 85},
	["Pine Tree Forest"]  = {pos = Vector3.new(-328.7, 65.5, -187.3),   sizeX = 105, sizeZ = 135},
	["Rose Field"]        = {pos = Vector3.new(-327.5, 17.6, 129.5),    sizeX = 140, sizeZ = 100},
	["Mountain Top Field"]= {pos = Vector3.new(77.7, 173.5, -165.4),    sizeX = 110, sizeZ = 125},
	["Stump Field"]       = {pos = Vector3.new(424.5, 94.4, -174.8),    sizeX = 130, sizeZ = 130},
	["Coconut Field"]     = {pos = Vector3.new(-254.5, 69.0, 469.5),    sizeX = 125, sizeZ = 90},
	["Pepper Patch"]      = {pos = Vector3.new(-488.8, 120.7, 535.7),   sizeX = 100, sizeZ = 125},
	["Ant Field"]         = {pos = Vector3.new(95.9, 29.8, 594.6),      sizeX = 140, sizeZ = 60},
	["Hub Field"]         = {pos = Vector3.new(0.0, 0.6, -10000.0),     sizeX = 135, sizeZ = 135},
	["Mixed Brick Field"] = {pos = Vector3.new(-47118.9, 289.6, 209.9), sizeX = 85,  sizeZ = 85},
	["Blue Brick Field"]  = {pos = Vector3.new(-47004.1, 289.6, 90.2),  sizeX = 85,  sizeZ = 85},
	["Red Brick Field"]   = {pos = Vector3.new(-47104.9, 289.6, -31.8), sizeX = 85,  sizeZ = 85},
	["White Brick Field"] = {pos = Vector3.new(-47010.1, 289.6, -156.9),sizeX = 85,  sizeZ = 85},
}

local selectedFields = {}

local fieldNameList = {
	"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
	"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
	"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
	"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
	"Pepper Patch", "Ant Field", "Hub Field",
	"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}

-- ================= SERVICES =================
local WTsFolder  = workspace:WaitForChild("Particles"):WaitForChild("WTs")
local npcBee     = workspace:WaitForChild("NPCBees")
local monsters   = workspace:WaitForChild("Monsters")
local sticker    = workspace:WaitForChild("HiddenStickers")
local Collectibles = workspace:WaitForChild("Collectibles")

-- ================= UI HELPERS =================
local function createUICorner(parent, r)
	local c = Instance.new("UICorner", parent)
	c.CornerRadius = UDim.new(0, r or 5)
	return c
end

local function applyStyle(e, bgColor)
	e.BackgroundColor3 = bgColor or Color3.fromRGB(40,57,78)
	e.TextColor3 = Color3.new(1,1,1)
	e.Font = Enum.Font.Gotham
	e.TextSize = 14
	if e:IsA("TextLabel") then e.BackgroundTransparency = 1 end
	createUICorner(e)
end

-- BUG FIX 2: makeBoolBtn signature cũ có param "knobPosX" thừa gây nhầm lẫn khi gọi.
-- Xóa knobPosX, dùng AnchorPoint để định vị knob chính xác (như bool_btn_v2).
local function makeBoolBtn(parent, pos, size, defaultValue, onChange)
	local container = Instance.new("Frame")
	container.Position = pos
	container.Size = size
	container.BackgroundTransparency = 1
	container.Parent = parent

	local track = Instance.new("Frame")
	track.Size = UDim2.new(1, 0, 1, 0)
	track.Position = UDim2.new(0, 0, 0, 0)
	track.BorderSizePixel = 0
	track.BackgroundColor3 = defaultValue and Color3.fromRGB(13,126,110) or Color3.fromRGB(40,57,78)
	track.Parent = container
	Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

	local knob = Instance.new("Frame")
	-- AnchorPoint luôn là (0, 0.5), KHÔNG thay đổi
	knob.AnchorPoint = Vector2.new(0, 0.5)
	knob.Size = UDim2.new(0, 0, 1, -4)
	knob.BorderSizePixel = 0
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.Parent = track
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

	local arc = Instance.new("UIAspectRatioConstraint", knob)
	arc.AspectRatio = 1
	arc.AspectType = Enum.AspectType.ScaleWithParentSize
	arc.DominantAxis = Enum.DominantAxis.Height

	local value = defaultValue or false

	-- Tính vị trí X của knob dựa trên AbsoluteSize của track
	-- knobW = chiều cao track - 4px (do Size height = 1,-4)
	-- OFF: X = 2px từ trái
	-- ON:  X = trackWidth - knobW - 2px từ trái
	local function getKnobPos(on)
		local trackW = track.AbsoluteSize.X
		local knobW  = track.AbsoluteSize.Y - 4
		if on then
			return UDim2.new(0, trackW - knobW - 2, 0.5, 0)
		else
			return UDim2.new(0, 2, 0.5, 0)
		end
	end

	local function setToggle(on, animate)
		value = on
		local knobPos  = getKnobPos(on)
		local trackColor = on and Color3.fromRGB(13,126,110) or Color3.fromRGB(40,57,78)

		if animate then
			local info = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			TweenService:Create(knob,  info, {Position = knobPos}):Play()
			TweenService:Create(track, info, {BackgroundColor3 = trackColor}):Play()
		else
			knob.Position = knobPos
			track.BackgroundColor3 = trackColor
		end

		if onChange then onChange(value) end
	end

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 1, 0)
	btn.BackgroundTransparency = 1
	btn.Text = ""
	btn.Parent = container
	btn.MouseButton1Click:Connect(function()
		setToggle(not value, true)
	end)

	-- Đợi 1 frame để AbsoluteSize có giá trị thực
	task.defer(function()
		setToggle(value, false)
	end)

	return container, function(newVal) setToggle(newVal, true) end
end

local function makeBtn(parent, pos, size, text)
	local b = Instance.new("TextButton", parent)
	b.Position, b.Size, b.Text = pos, size, text
	applyStyle(b); return b
end

local function makeBox(parent, pos, size, ph)
	local b = Instance.new("TextBox", parent)
	b.Position, b.Size = pos, size
	b.PlaceholderText = ph
	b.ClearTextOnFocus = false
	b.Text = ""
	applyStyle(b); return b
end

local function makeLabel(parent, pos, size, text)
	local l = Instance.new("TextLabel", parent)
	l.Position, l.Size, l.Text = pos, size, text
	l.TextColor3 = Color3.new(1,1,1)
	l.BackgroundColor3 = Color3.fromRGB(12,22,37)
	l.Font = Enum.Font.GothamBold
	l.TextSize = 14
	l.TextXAlignment = Enum.TextXAlignment.Center
	applyStyle(l); return l
end

local function makeBeeFrame(parent, beeName)
	local frame = Instance.new("Frame", parent)
	frame.Size = UDim2.new(0,144,0,72)
	frame.BackgroundColor3 = Color3.fromRGB(40,57,78)
	frame.BorderSizePixel = 0
	frame.BackgroundTransparency = 0.5
	createUICorner(frame)
	local lbl = Instance.new("TextLabel", frame)
	lbl.Position = UDim2.new(0,6,0,4); lbl.Size = UDim2.new(0,96,0,30)
	lbl.BackgroundTransparency = 1; lbl.Text = beeName
	lbl.TextColor3 = Color3.new(1,1,1); lbl.Font = Enum.Font.Gotham
	lbl.TextSize = 14; lbl.TextXAlignment = Enum.TextXAlignment.Left
	local status = Instance.new("TextLabel", frame)
	status.Position = UDim2.new(1,-42,0,4); status.Size = UDim2.new(0,36,0,30)
	status.Text = ""; status.TextColor3 = Color3.new(1,1,1)
	status.Font = Enum.Font.GothamBold; status.TextSize = 14
	createUICorner(status)
	local locBtn = makeBtn(frame, UDim2.new(0,6,0,38), UDim2.new(1,-12,0,28), "Locate")
	return frame, status, locBtn
end

-- ================= GUI =================
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "PlayerControlUI"; gui.ResetOnSpawn = false
do
    local listeners,markers={},{}
    state.markers=markers
    function state.connect(event,callback)
        table.insert(listeners,event:Connect(callback))
    end
    local function shutdown()
        if state.closed then return end
        state.closed=true;state.autoFarm=false;state.scriptEnabled=false;state.keepWalkSpeed=false
        if state.stopDig then state.stopDig() end
        for _,c in ipairs(listeners) do c:Disconnect() end
        table.clear(listeners)
        for bb,record in pairs(markers) do
            record.conn:Disconnect();record.ind:Destroy();bb:Destroy()
        end
        table.clear(markers)
    end
    gui.Destroying:Connect(shutdown)
    gui:SetAttribute("BeeFieldManaged",true)
    for _,old in ipairs(gui.Parent:GetChildren()) do
        if old~=gui and old.Name==gui.Name and old:GetAttribute("BeeFieldManaged")==true then old:Destroy() end
    end
end

local frame0 = Instance.new("Frame", gui)
frame0.Size = UDim2.new(0,500,0,335)
frame0.Position = UDim2.fromScale(0.2, 0.075)
frame0.BackgroundTransparency = 1

local title = Instance.new("TextLabel", frame0)
title.Size = UDim2.new(1,0,0,35); title.Position = UDim2.new(0,0,0,0)
title.BackgroundColor3 = Color3.fromRGB(13,24,39)
title.Text = "   BEE   /   Field Assistant       ·       2.7"
title.TextColor3 = Color3.new(1,1,1); title.Font = Enum.Font.GothamBold
title.TextColor3=Color3.fromRGB(255,204,111)
title.TextSize = 16; title.TextTransparency = 0.2
title.TextXAlignment = Enum.TextXAlignment.Left
createUICorner(title)

local closeBtn = makeBtn(title, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
closeBtn.BackgroundColor3 = Color3.fromRGB(180,50,50); closeBtn.Font = Enum.Font.GothamBold

local minimizeBtn = makeBtn(title, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
minimizeBtn.BackgroundColor3 = Color3.fromRGB(100,100,100); minimizeBtn.Font = Enum.Font.GothamBold

local tabRow = Instance.new("Frame", frame0)
tabRow.Size = UDim2.new(1,0,0,30); tabRow.Position = UDim2.new(0,0,0,35)
tabRow.BackgroundColor3 = Color3.fromRGB(12,22,37); tabRow.BorderSizePixel = 0

local tabMainBtn = Instance.new("TextButton", tabRow)
tabMainBtn.Size = UDim2.new(0.25,0,1,0); tabMainBtn.Position = UDim2.new(0,0,0,0)
tabMainBtn.Text = "⚙ Main"; tabMainBtn.Font = Enum.Font.GothamBold
tabMainBtn.TextSize = 13; tabMainBtn.TextColor3 = Color3.new(1,1,1)
tabMainBtn.BackgroundColor3 = Color3.fromRGB(35,99,112); tabMainBtn.BorderSizePixel = 0

local tabFarmBtn = Instance.new("TextButton", tabRow)
tabFarmBtn.Size = UDim2.new(0.25,0,1,0); tabFarmBtn.Position = UDim2.new(0.25,0,0,0)
tabFarmBtn.Text = "🍯 Farm"; tabFarmBtn.Font = Enum.Font.GothamBold
tabFarmBtn.TextSize = 13; tabFarmBtn.TextColor3 = Color3.new(1,1,1)
tabFarmBtn.BackgroundColor3 = Color3.fromRGB(19,31,47); tabFarmBtn.BorderSizePixel = 0

local tabMiscBtn = Instance.new("TextButton", tabRow)
tabMiscBtn.Size = UDim2.new(0.25,0,1,0); tabMiscBtn.Position = UDim2.new(0.5,0,0,0)
tabMiscBtn.Text = "Misc"; tabMiscBtn.Font = Enum.Font.GothamBold
tabMiscBtn.TextSize = 13; tabMiscBtn.TextColor3 = Color3.new(1,1,1)
tabMiscBtn.BackgroundColor3 = Color3.fromRGB(19,31,47); tabMiscBtn.BorderSizePixel = 0

local tabSettingBtn = Instance.new("TextButton", tabRow)
tabSettingBtn.Size = UDim2.new(0.25,0,1,0); tabSettingBtn.Position = UDim2.new(0.75,0,0,0)
tabSettingBtn.Text = "Cấu hình"; tabSettingBtn.Font = Enum.Font.GothamBold
tabSettingBtn.TextSize = 13; tabSettingBtn.TextColor3 = Color3.new(1,1,1)
tabSettingBtn.BackgroundColor3 = Color3.fromRGB(19,31,47); tabSettingBtn.BorderSizePixel = 0

local contentFrame = Instance.new("Frame", frame0)
contentFrame.Size = UDim2.new(1,0,0,270); contentFrame.Position = UDim2.new(0,0,0,65)
contentFrame.BackgroundColor3 = Color3.fromRGB(19,31,47); contentFrame.BorderSizePixel = 0
contentFrame.BackgroundTransparency = 0.03; createUICorner(contentFrame)

-- ===== MAIN TAB =====
local mainTab = Instance.new("Frame", contentFrame)
mainTab.Size = UDim2.new(1,0,1,0); mainTab.BackgroundTransparency = 1; mainTab.Visible = true

local beeContainer = Instance.new("Frame", mainTab)
beeContainer.Name = "BeeContainer"
beeContainer.Position = UDim2.new(0,250,0,10); beeContainer.Size = UDim2.new(0,160,0,250)
beeContainer.BackgroundTransparency = 1
local beeList = Instance.new("UIListLayout", beeContainer)
beeList.Padding = UDim.new(0,8); beeList.HorizontalAlignment = Enum.HorizontalAlignment.Center
beeList.SortOrder = Enum.SortOrder.LayoutOrder

local wsBox  = makeBox(mainTab, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local wsBtn  = makeBtn(mainTab, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "OK")
local jpBox  = makeBox(mainTab, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local jpBtn  = makeBtn(mainTab, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "OK")
makeLabel(mainTab, UDim2.new(0,20,0,100), UDim2.new(0,225,0,35), "Bệ đứng  /  Độ cao")
local kcBox  = makeBox(mainTab, UDim2.new(0,20,0,140), UDim2.new(0,180,0,35), "Khoảng Cách")
local kcBtn  = makeBtn(mainTab, UDim2.new(0,205,0,140),UDim2.new(0,40,0,35),  "OK")
local createPartBtn = makeBtn(mainTab, UDim2.new(0,20,0,185), UDim2.new(0,220,0,30), "Tạo/TP")
local deletePartBtn = makeBtn(mainTab, UDim2.new(0,20,0,225), UDim2.new(0,220,0,30), "Xóa Part")

local _, vicBeeTF,    locateVicBtn     = makeBeeFrame(beeContainer, "Vicious Bee")
local _, windyBeeTF,  locateWindyBtn   = makeBeeFrame(beeContainer, "Windy Bee")
local _, stickerTF,   locateStickerBtn = makeBeeFrame(beeContainer, "Sticker")

-- ===== FARM TAB =====
local farmTab = Instance.new("Frame", contentFrame)
farmTab.Size = UDim2.new(1,0,1,0); farmTab.BackgroundTransparency = 1; farmTab.Visible = false

local farmStatusFrame = Instance.new("Frame", farmTab)
farmStatusFrame.Position = UDim2.new(0,253,0,10); farmStatusFrame.Size = UDim2.new(0.514,-20,0,40)
farmStatusFrame.BackgroundColor3 = Color3.fromRGB(40,57,78); farmStatusFrame.BorderSizePixel = 0
farmStatusFrame.BackgroundTransparency = 0.3; createUICorner(farmStatusFrame)

local farmLbl = Instance.new("TextLabel", farmStatusFrame)
farmLbl.Position = UDim2.new(0,10,0,0); farmLbl.Size = UDim2.new(0,120,1,0)
farmLbl.BackgroundTransparency = 1; farmLbl.Text = "🍯 Auto Farm"
farmLbl.TextColor3 = Color3.new(1,1,1); farmLbl.Font = Enum.Font.GothamBold
farmLbl.TextSize = 14; farmLbl.TextXAlignment = Enum.TextXAlignment.Left

local farmStatusBadge = Instance.new("TextLabel", farmStatusFrame)
farmStatusBadge.Position = UDim2.new(1,-80,0,5); farmStatusBadge.Size = UDim2.new(0,70,0,30)
farmStatusBadge.Text = "TẮT"; farmStatusBadge.TextColor3 = Color3.new(1,1,1)
farmStatusBadge.Font = Enum.Font.GothamBold; farmStatusBadge.TextSize = 13
farmStatusBadge.BackgroundColor3 = Color3.fromRGB(200,0,0); createUICorner(farmStatusBadge)

local toggleFarmBtn = makeBtn(farmTab, UDim2.new(0,10,0,15), UDim2.new(0.51,-20,0,30), "▶ Bật Auto Farm")
toggleFarmBtn.BackgroundColor3 = Color3.fromRGB(40,57,78); toggleFarmBtn.Font = Enum.Font.GothamBold

local chooseTokenBtn = Instance.new("TextButton", farmTab)
chooseTokenBtn.Position = UDim2.new(0,10,0,60); chooseTokenBtn.Size = UDim2.new(0.5,-14,0,26)
chooseTokenBtn.Text = "🍀 Token"; chooseTokenBtn.Font = Enum.Font.GothamBold
chooseTokenBtn.TextSize = 12; chooseTokenBtn.TextColor3 = Color3.new(1,1,1)
chooseTokenBtn.BackgroundColor3 = COL_TOKEN_ACTIVE; chooseTokenBtn.BorderSizePixel = 0
createUICorner(chooseTokenBtn, 5)

local chooseFieldBtn = Instance.new("TextButton", farmTab)
chooseFieldBtn.Position = UDim2.new(0.5,4,0,60); chooseFieldBtn.Size = UDim2.new(0.5,-14,0,26)
chooseFieldBtn.Text = "🌿 Field (0)"; chooseFieldBtn.Font = Enum.Font.GothamBold
chooseFieldBtn.TextSize = 12; chooseFieldBtn.TextColor3 = Color3.new(1,1,1)
chooseFieldBtn.BackgroundColor3 = COL_OFF; chooseFieldBtn.BorderSizePixel = 0
createUICorner(chooseFieldBtn, 5)

local targetLabel = Instance.new("TextLabel", farmTab)
targetLabel.Position = UDim2.new(0,10,0,92); targetLabel.Size = UDim2.new(1,-20,0,22)
targetLabel.BackgroundColor3 = Color3.fromRGB(13,24,39); targetLabel.BackgroundTransparency = 0.3
targetLabel.TextColor3 = Color3.fromRGB(180,180,180); targetLabel.Font = Enum.Font.Gotham
targetLabel.TextSize = 12; targetLabel.Text = "Mục tiêu: --"
targetLabel.TextXAlignment = Enum.TextXAlignment.Left; createUICorner(targetLabel)

local hotkeyHint = Instance.new("TextLabel", farmTab)
hotkeyHint.Position = UDim2.new(0,10,1,-20); hotkeyHint.Size = UDim2.new(1,-20,0,16)
hotkeyHint.BackgroundTransparency = 1; hotkeyHint.TextColor3 = Color3.fromRGB(169,192,211)
hotkeyHint.Font = Enum.Font.Gotham; hotkeyHint.TextSize = 11
hotkeyHint.Text = "Phím tắt: [T] Bật/Tắt Auto Farm"
hotkeyHint.TextXAlignment = Enum.TextXAlignment.Center

local PANEL_POS  = UDim2.new(0,10,0,120)
local PANEL_SIZE = UDim2.new(1,-20,0,128)

-- ===== TOKEN PANEL =====
local tokenPanel = Instance.new("Frame", farmTab)
tokenPanel.Position = PANEL_POS; tokenPanel.Size = PANEL_SIZE
tokenPanel.BackgroundTransparency = 1; tokenPanel.Visible = true

local tpTitle = Instance.new("TextLabel", tokenPanel)
tpTitle.Size = UDim2.new(1,0,0,16); tpTitle.BackgroundTransparency = 1
tpTitle.TextColor3 = Color3.fromRGB(255,200,50); tpTitle.Font = Enum.Font.GothamBold
tpTitle.TextSize = 11; tpTitle.TextXAlignment = Enum.TextXAlignment.Left
tpTitle.Text = "⭐ Token ưu tiên — xanh = ưu tiên"

local tokenScroll = Instance.new("ScrollingFrame", tokenPanel)
tokenScroll.Position = UDim2.new(0,0,0,18); tokenScroll.Size = UDim2.new(1,0,0,110)
tokenScroll.BackgroundColor3 = Color3.fromRGB(13,24,39); tokenScroll.BackgroundTransparency = 0.3
tokenScroll.BorderSizePixel = 0; tokenScroll.ScrollBarThickness = 4
tokenScroll.ScrollBarImageColor3 = Color3.fromRGB(100,100,100)
createUICorner(tokenScroll)

local tGrid = Instance.new("UIGridLayout", tokenScroll)
tGrid.CellSize = UDim2.new(0,150,0,28); tGrid.CellPadding = UDim2.new(0,4,0,4)
tGrid.HorizontalAlignment = Enum.HorizontalAlignment.Left
tGrid.SortOrder = Enum.SortOrder.LayoutOrder
local tPad = Instance.new("UIPadding", tokenScroll)
tPad.PaddingLeft = UDim.new(0,5); tPad.PaddingTop = UDim.new(0,4)

do
    local function titleCount()
        local count=0
        for _,t in ipairs(ALL_TOKENS) do if t.priority then count+=1 end end
        tpTitle.Text=string.format("Ưu tiên %d / %d    •    Chọn để bật hoặc tắt    •    Token mới ở cuối",count,#ALL_TOKENS)
    end
    catalog.refresh=titleCount
    function catalog.draw(t,i)
        local btn=Instance.new("TextButton",tokenScroll)
        btn.Name=t.name;btn.Text="";btn.LayoutOrder=i;btn.BorderSizePixel=0
        btn.BackgroundColor3=t.priority and COL_ON or COL_OFF
        createUICorner(btn,5)
        local image=Instance.new("ImageLabel",btn)
        image.BackgroundTransparency=1;image.Position=UDim2.fromOffset(4,3)
        image.Size=UDim2.fromOffset(22,22);image.Image=t.id
        local label=Instance.new("TextLabel",btn)
        label.BackgroundTransparency=1;label.Position=UDim2.fromOffset(30,0)
        label.Size=UDim2.new(1,-34,1,0);label.Text=t.name
        label.Font=Enum.Font.GothamMedium;label.TextSize=11
        label.TextColor3=Color3.new(1,1,1);label.TextXAlignment=Enum.TextXAlignment.Left
        label.TextTruncate=Enum.TextTruncate.AtEnd
        btn.Activated:Connect(function()
            t.priority=not t.priority
            tokenPriorityMap[t.id]=t.priority or nil
            btn.BackgroundColor3=t.priority and COL_ON or COL_OFF
            titleCount()
        end)
        btn.MouseEnter:Connect(function() tpTitle.Text=t.name.."   •   "..t.id.."   •   "..(t.priority and "Ưu tiên" or "Thường") end)
        btn.MouseLeave:Connect(titleCount)
        if i==#ALL_TOKENS then titleCount() end
    end
    local function resize()
        tokenScroll.CanvasSize=UDim2.fromOffset(0,math.ceil(#ALL_TOKENS/3)*32+6)
    end
    tGrid.FillDirectionMaxCells=3
    tGrid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(resize)
    for i,t in ipairs(ALL_TOKENS) do catalog.byId[t.id]=t;catalog.draw(t,i) end
    resize()
    local observed=Collectibles.DescendantAdded:Connect(function(x)
        if x.Name=="FrontDecal" or x.Name=="BackDecal" then
            local token=x.Parent
            task.defer(catalog.observe,token)
        elseif x.Name=="C" then task.defer(catalog.observe,x) end
    end)
    gui.Destroying:Connect(function() observed:Disconnect() end)
    for _,x in ipairs(Collectibles:GetChildren()) do catalog.observe(x) end
end

-- ===== FIELD PANEL =====
local fieldPanel = Instance.new("Frame", farmTab)
fieldPanel.Position = PANEL_POS; fieldPanel.Size = PANEL_SIZE
fieldPanel.BackgroundTransparency = 1; fieldPanel.Visible = false

local fpTitle = Instance.new("TextLabel", fieldPanel)
fpTitle.Size = UDim2.new(1,0,0,16); fpTitle.BackgroundTransparency = 1
fpTitle.TextColor3 = Color3.fromRGB(100,220,100); fpTitle.Font = Enum.Font.GothamBold
fpTitle.TextSize = 11; fpTitle.TextXAlignment = Enum.TextXAlignment.Left
fpTitle.Text = "🌿 Chọn field farm — xanh = đang chọn"

local fieldScroll = Instance.new("ScrollingFrame", fieldPanel)
fieldScroll.Position = UDim2.new(0,0,0,18); fieldScroll.Size = UDim2.new(1,0,0,110)
fieldScroll.BackgroundColor3 = Color3.fromRGB(13,24,39); fieldScroll.BackgroundTransparency = 0.3
fieldScroll.BorderSizePixel = 0; fieldScroll.ScrollBarThickness = 4
fieldScroll.ScrollBarImageColor3 = Color3.fromRGB(100,100,100)
createUICorner(fieldScroll)

local fGrid = Instance.new("UIGridLayout", fieldScroll)
fGrid.CellSize = UDim2.new(0,150,0,26); fGrid.CellPadding = UDim2.new(0,4,0,4)
fGrid.HorizontalAlignment = Enum.HorizontalAlignment.Left
fGrid.SortOrder = Enum.SortOrder.LayoutOrder
local fPad = Instance.new("UIPadding", fieldScroll)
fPad.PaddingLeft = UDim.new(0,5); fPad.PaddingTop = UDim.new(0,4)

local fieldBtnMap = {}

local function updateFieldTabLabel()
	chooseFieldBtn.Text = "🌿 Field (" .. #selectedFields .. ")"
end

local function isFieldSelected(name)
	for _, n in ipairs(selectedFields) do
		if n == name then return true end
	end
	return false
end

for i, name in ipairs(fieldNameList) do
	local btn = Instance.new("TextButton", fieldScroll)
	btn.Size = UDim2.new(0,150,0,26); btn.Font = Enum.Font.Gotham; btn.TextSize = 11
	btn.TextColor3 = Color3.new(1,1,1); btn.BorderSizePixel = 0
	btn.Text = name; btn.LayoutOrder = i
	btn.BackgroundColor3 = COL_OFF
	createUICorner(btn, 4)
	fieldBtnMap[name] = btn

	btn.MouseButton1Click:Connect(function()
		if isFieldSelected(name) then
			table.clear(selectedFields)
			btn.BackgroundColor3 = COL_OFF
		else
			for _, otherBtn in pairs(fieldBtnMap) do
				otherBtn.BackgroundColor3 = COL_OFF
			end
			table.clear(selectedFields)
			table.insert(selectedFields, name)
			btn.BackgroundColor3 = COL_ON
		end
		updateFieldTabLabel()
	end)
end

task.defer(function()
	fieldScroll.CanvasSize = UDim2.new(0,0,0, fGrid.AbsoluteContentSize.Y + 8)
end)

local function setFarmPanel(panel)
	state.farmPanel = panel
	tokenPanel.Visible = panel == "token"
	fieldPanel.Visible = panel == "field"
	chooseTokenBtn.BackgroundColor3 = panel == "token" and COL_TOKEN_ACTIVE or COL_OFF
	chooseFieldBtn.BackgroundColor3 = panel == "field" and COL_FIELD_ACTIVE or COL_OFF
end

chooseTokenBtn.MouseButton1Click:Connect(function() setFarmPanel("token") end)
chooseFieldBtn.MouseButton1Click:Connect(function() setFarmPanel("field") end)

-- ===== MISC TAB =====
local miscTab = Instance.new("Frame", contentFrame)
miscTab.Size = UDim2.new(1,0,1,0); miscTab.BackgroundTransparency = 1; miscTab.Visible = false
local opt = {hold=0.18,air=true,balloon=false,standalone=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function caption(parent,x,y,w,h,txt,accent)
    local l=makeLabel(parent,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),txt)
    l.TextXAlignment=Enum.TextXAlignment.Left
    l.Font=accent and Enum.Font.GothamBold or Enum.Font.GothamMedium
    l.TextSize=accent and 12 or 13
    l.TextColor3=accent and Color3.fromRGB(255,202,108) or Color3.fromRGB(223,234,246)
    return l
end
do
    local u=UDim2.fromOffset
    caption(miscTab,16,7,215,24,"NHẶT TRONG RUỘNG",true)
    caption(miscTab,260,7,216,24,"DI CHUYỂN",true)
    local function row(x,y,key,name)
        local card=Instance.new("Frame",miscTab)
        card.Position=u(x,y); card.Size=u(230,36); card.BorderSizePixel=0
        card.BackgroundColor3=COL_OFF; createUICorner(card,7)
        caption(card,10,0,165,36,name)
        if key then
            local _,set=makeBoolBtn(card,u(178,8),u(40,20),false,function(v) opt[key]=v end)
            ui.set[key]=set
        end
    end
    row(12,34,"petal","Nhặt Petal")
    row(12,76,"precise","Precise Bee · 3 ô")
    row(12,118,"bubble","Chạm Bubble")
    row(256,34,"mobs","Giữ khoảng cách quái")
    row(256,76,"red","Né vùng đỏ")
    row(256,118,nil,"")
    row(12,160,nil,"Vòi phun tự động")
    local function number(key,x,y,name,lo,hi)
        caption(miscTab,x+10,y,155,36,name)
        local box=makeBox(miscTab,u(x+160,y+4),u(60,28),"")
        box.BackgroundColor3=Color3.fromRGB(14,25,41)
        local function commit(value)
            local n=tonumber(value)
            if n and n==n then opt[key]=math.clamp(n,lo,hi) end
            box.Text=tostring(opt[key])
        end
        ui.boxes[key]=commit
        commit(opt[key])
        box.FocusLost:Connect(function() commit(box.Text) end)
    end
    number("gap",256,118,"Cách quái (stud)",6,36)
    number("radius",256,160,"Tầm nhặt (stud)",12,150)
    row(256,199,"balloon","Nộp cả Balloon")
    ui.live=caption(miscTab,16,235,470,17,"Chờ Auto Farm",true)
    ui.hint=caption(miscTab,16,251,470,17,"Để nhận diện Petal dạng token, trỏ chuột vào nó và nhấn P.")
end


local autoSp = false
local mySprinklers             = {} -- [fieldName] = { instance, ... }
local sprinklerRetryAt         = {} -- [fieldName] = os.clock() + cooldown
local sprinklerAttempts        = {} -- [fieldName] = số lần đặt thất bại liên tiếp
local MAX_SPRINKLER_ATTEMPTS   = 3
local SPRINKLER_RETRY_COOLDOWN = 8

local _, setUseSpToggle = makeBoolBtn(
	miscTab,
	UDim2.fromOffset(190,168),
	UDim2.new(0, 36, 0, 18),
	false,
	function(val)
		autoSp = val
		if val then
			table.clear(sprinklerRetryAt)
			table.clear(sprinklerAttempts)
		end
	end
)

do
    local collectorName = "Petal Wand"
    local label = Instance.new("TextLabel", miscTab)
    label.Size = UDim2.fromOffset(170,24)
    label.Position = UDim2.fromOffset(12,204)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1,1,1)
    label.TextSize = 12
    local function status(value)
        local title = "Auto Dig · " .. value
        if label.Text ~= title then label.Text = title end
    end
    local worker, release
    local function finishPress()
        local up = release
        if not up then return true end
        local ok = pcall(up)
        if ok then release = nil end
        return ok
    end
    local function stop()
        local old = worker
        worker = nil
        if old and old ~= coroutine.running() then pcall(task.cancel, old) end
        if not finishPress() then warn("Auto Dig: không nhả được input") end
        if label.Parent then status("Tắt") end
    end
    -- Read the live zone geometry, including rotated fields.
    local lastZone
    local function inside(zone, position)
        local offset = zone.CFrame:PointToObjectSpace(position)
        local half = zone.Size * 0.5
        return math.abs(offset.X) <= half.X and math.abs(offset.Z) <= half.Z
            and offset.Y >= -half.Y - 3 and offset.Y <= half.Y + 12
    end
    local function inFlowerZone(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        local zones = workspace:FindFirstChild("FlowerZones")
        if not root or not zones then status("Chờ vùng hoa") return false end
        local pos = root.Position
        if lastZone and lastZone.Parent == zones and inside(lastZone, pos) then return true end
        lastZone = nil
        for _, zone in ipairs(zones:GetChildren()) do
            if zone:IsA("BasePart") and inside(zone, pos) then
                lastZone = zone
                return true
            end
        end
        status("Ngoài ruộng")
        return false
    end
    local function dig()
        if not finishPress() then error("Input release failed") end
        local char = player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then status("Chờ hồi sinh") return end
        if not inFlowerZone(char) then return end
        if UIS:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
            or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            status("Tạm dừng")
            return
        end
        local wand = char:FindFirstChild(collectorName)
        if not wand then status("Chờ gậy") return end
        local held = char:FindFirstChildOfClass("Tool")
        if held and held ~= wand then status("Tool khác") return end
        if wand:IsA("Tool") then
            if not wand.Enabled then status("Chờ Tool") return end
            status("Tool")
            release = function() wand:Deactivate() end
            wand:Activate()
        elseif wand:IsA("Accessory") then
            if iswindowactive and not iswindowactive() then status("Tạm dừng") return end
            local pos = UIS:GetMouseLocation()
            local pg = player:FindFirstChildOfClass("PlayerGui")
            if not pg then return end
            for _, obj in ipairs(pg:GetGuiObjectsAtPosition(pos.X,pos.Y)) do
                if obj.Active or obj:IsA("GuiButton") or obj:IsDescendantOf(gui) then
                    status("Trỏ ra ngoài UI")
                    return
                end
            end
            status("Petal Click")
            if mouse1click then mouse1click() return end
            if mouse1press and mouse1release then
                release = mouse1release
                mouse1press()
            elseif click then
                click()
                return
            else
                release = function() VIM:SendMouseButtonEvent(pos.X,pos.Y,0,false,game,0) end
                VIM:SendMouseButtonEvent(pos.X,pos.Y,0,true,game,0)
            end
        else
            status("Sai loại gậy")
            return
        end
        task.wait(0.05)
        if not finishPress() then error("Input release failed") end
    end
    local function toggle(enabled)
        state.digEnabled=enabled
        stop()
        if not enabled or not state.scriptEnabled then return end
        status("Chuẩn bị")
        worker = task.defer(function()
            task.wait(0.4)
            while worker == coroutine.running() and state.scriptEnabled and gui.Parent do
                local started = os.clock()
                local ok = pcall(dig)
                if not ok then
                    finishPress()
                    status("Lỗi input")
                    task.wait(1)
                else
                    task.wait(math.max(0.03, opt.delay - (os.clock() - started)))
                end
            end
            if worker == coroutine.running() then stop() end
        end)
    end
    status("Tắt")
    state.stopDig = stop
    gui.Destroying:Connect(function()
        state.scriptEnabled = false
        state.autoFarm = false
        stop()
    end)
    local _,setDig=makeBoolBtn(miscTab, UDim2.fromOffset(190,206), UDim2.fromOffset(40,20), false, toggle)
    ui.dig=setDig
end

-- ===== SETTING TAB =====
local settingTab = Instance.new("Frame", contentFrame)
settingTab.Size = UDim2.new(1,0,1,0); settingTab.BackgroundTransparency = 1; settingTab.Visible = false

-- ================= TAB SWITCHING =================
local function setActiveTab(tabName)
	state.activeTab = tabName
	mainTab.Visible    = tabName == "main"
	farmTab.Visible    = tabName == "farm"
	miscTab.Visible    = tabName == "misc"
	settingTab.Visible = tabName == "setting"
	tabMainBtn.BackgroundColor3    = tabName == "main"    and Color3.fromRGB(35,99,112) or Color3.fromRGB(19,31,47)
	tabFarmBtn.BackgroundColor3    = tabName == "farm"    and Color3.fromRGB(35,99,112) or Color3.fromRGB(19,31,47)
	tabMiscBtn.BackgroundColor3    = tabName == "misc"    and Color3.fromRGB(35,99,112) or Color3.fromRGB(19,31,47)
	tabSettingBtn.BackgroundColor3 = tabName == "setting" and Color3.fromRGB(35,99,112) or Color3.fromRGB(19,31,47)
end

tabMainBtn.MouseButton1Click:Connect(function() setActiveTab("main") end)
tabFarmBtn.MouseButton1Click:Connect(function() setActiveTab("farm") end)
tabMiscBtn.MouseButton1Click:Connect(function() setActiveTab("misc") end)
tabSettingBtn.MouseButton1Click:Connect(function() setActiveTab("setting") end)

-- ================= DRAG =================
local dragging, dragStart, startPos
title.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true; dragStart = i.Position; startPos = frame0.Position
	end
end)
title.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)
state.connect(UIS.InputChanged,function(i)
	if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
		local d = i.Position - dragStart
		frame0.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+d.X, startPos.Y.Scale, startPos.Y.Offset+d.Y)
	end
end)

-- ================= UTILITY =================
local function getHumanoid()
	local c = player.Character or player.CharacterAdded:Wait()
	return c, c:WaitForChild("Humanoid")
end

local function updateBeeStatus(lbl, exists)
	lbl.Text = exists and "BẬT" or "TẮT"
	lbl.BackgroundColor3 = exists and Color3.fromRGB(13,126,110) or Color3.fromRGB(200,0,0)
end

local function checkViciousMob()
	for _, c in ipairs(monsters:GetChildren()) do
		if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
	end
	return false
end

local function checkWindyNPC()
	local w = npcBee:FindFirstChild("Windy")
	return w ~= nil and w:IsA("BasePart")
end

local function getBeePartFromModel(model)
	if not model:IsA("Model") then return nil end
	if model.PrimaryPart then return model.PrimaryPart end
	for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
		local p = model:FindFirstChild(n)
		if p and p:IsA("BasePart") then return p end
	end
	for _, c in ipairs(model:GetDescendants()) do
		if c:IsA("BasePart") then return c end
	end
end

local function removeLocate(parent)
	if not parent then return end
	local g = parent:FindFirstChild("LocateGui"); if g then g:Destroy() end
	local sg = player.PlayerGui:FindFirstChild("LocateIndicators")
	if sg then local i = sg:FindFirstChild("Indicator_"..tostring(parent)); if i then i:Destroy() end end
end

local function createLocate(parent, text, color)
	if not parent or parent:FindFirstChild("LocateGui") then return end
	local bb = Instance.new("BillboardGui")
	bb.Name = "LocateGui"; bb.Parent = parent
	bb.Size = UDim2.new(0,100,0,40); bb.StudsOffset = Vector3.new(0,3,0); bb.AlwaysOnTop = true
	local lbl = Instance.new("TextLabel", bb)
	lbl.Size = UDim2.new(1,0,1,0); lbl.BackgroundTransparency = 1
	lbl.Text = text or "📍"; lbl.TextColor3 = color or Color3.fromRGB(255,0,0); lbl.TextScaled = true

	local sg = player.PlayerGui:FindFirstChild("LocateIndicators")
	if not sg then
		sg = Instance.new("ScreenGui"); sg.Name = "LocateIndicators"
		sg.ResetOnSpawn = false; sg.Parent = player.PlayerGui
	end
	local ind = Instance.new("Frame", sg)
	ind.Name = "Indicator_"..tostring(parent)
	ind.Size = UDim2.new(0,150,0,50)
	ind.BackgroundColor3 = Color3.fromRGB(13,24,39); ind.BackgroundTransparency = 0.3
	ind.BorderSizePixel = 0; createUICorner(ind, 8)
	local stroke = Instance.new("UIStroke", ind); stroke.Color = color or Color3.fromRGB(255,0,0); stroke.Thickness = 2
	local arrow = Instance.new("TextLabel", ind)
	arrow.Size = UDim2.new(0,30,1,0); arrow.Position = UDim2.new(0,5,0,0)
	arrow.BackgroundTransparency = 1; arrow.Text = "➤"
	arrow.TextColor3 = color or Color3.fromRGB(255,0,0); arrow.Font = Enum.Font.GothamBold; arrow.TextSize = 24
	local tl = Instance.new("TextLabel", ind)
	tl.Size = UDim2.new(1,-40,0.5,0); tl.Position = UDim2.new(0,35,0,0)
	tl.BackgroundTransparency = 1; tl.Text = text or "📍"
	tl.TextColor3 = Color3.new(1,1,1); tl.Font = Enum.Font.GothamBold; tl.TextSize = 14
	tl.TextXAlignment = Enum.TextXAlignment.Left; tl.TextWrapped = true
	tl.TextTruncate = Enum.TextTruncate.None; tl.TextYAlignment = Enum.TextYAlignment.Top
	local dl = Instance.new("TextLabel", ind)
	dl.Size = UDim2.new(1,-40,0.5,0); dl.Position = UDim2.new(0,35,0.5,0)
	dl.BackgroundTransparency = 1; dl.Text = "..."
	dl.TextColor3 = Color3.fromRGB(200,200,200); dl.Font = Enum.Font.Gotham; dl.TextSize = 12
	dl.TextXAlignment = Enum.TextXAlignment.Left

	local conn
	local updated=0
    conn = RunService.RenderStepped:Connect(function()
        local now=os.clock()
        if now-updated<0.08 then return end
        updated=now
        if not bb.Parent or not state.scriptEnabled then
            conn:Disconnect();state.markers[bb]=nil;ind:Destroy();return
        end
		if not parent or not parent.Parent then state.markers[bb]=nil;ind:Destroy();conn:Disconnect();bb:Destroy();return end
		local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		dl.Text = string.format("%.1f studs", (parent.Position-hrp.Position).Magnitude)
		local sp, onScreen = workspace.CurrentCamera:WorldToViewportPoint(parent.Position)
		if onScreen then
			ind.Position = UDim2.new(0,sp.X-75,0,sp.Y-25)
			arrow.Text = "●"; stroke.Color = Color3.fromRGB(0,255,0)
		else
			local vs = workspace.CurrentCamera.ViewportSize
			local cx,cy = vs.X/2, vs.Y/2
			local a = math.atan2(sp.Y-cy, sp.X-cx)
			ind.Position = UDim2.new(0,cx+math.cos(a)*(vs.X/2-100)-75, 0, cy+math.sin(a)*(vs.Y/2-100)-25)
			arrow.Text = "➤"; arrow.Rotation = math.deg(a); stroke.Color = color or Color3.fromRGB(255,0,0)
		end
	end)
	state.markers[bb]={conn=conn,ind=ind}
    bb.Destroying:Connect(function() conn:Disconnect();state.markers[bb]=nil;ind:Destroy() end)
    bb.AncestryChanged:Connect(function() if not bb.Parent then state.markers[bb]=nil;ind:Destroy();conn:Disconnect() end end)
end

local function getWindyInfoFromMonsters()
	for _, c in ipairs(monsters:GetChildren()) do
		if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
			return string.match(c.Name,"%d+") or "?", c
		end
	end
	return nil, nil
end

local function updateWindyLocate()
	local wp = npcBee:FindFirstChild("Windy")
	if not wp or not wp:IsA("BasePart") or not wp:FindFirstChild("LocateGui") then return end
	removeLocate(wp)
	createLocate(wp, "📍 WINDY LV."..(getWindyInfoFromMonsters() or "?"), Color3.fromRGB(0,150,255))
end

-- ================= BEE MONITORING =================
local function checkBees()
	if not state.scriptEnabled then return end
	updateBeeStatus(vicBeeTF, WTsFolder:FindFirstChild("WaitingThorn") ~= nil or checkViciousMob())
	updateBeeStatus(windyBeeTF, checkWindyNPC())
	local count = 0
	for _, c in ipairs(sticker:GetChildren()) do if c.Name == "HiddenStickerPart" then count += 1 end end
	updateBeeStatus(stickerTF, count > 0)
	if count > 0 then stickerTF.Text = tostring(count) end
end
checkBees()

task.spawn(function()
	while state.scriptEnabled do
		if checkWindyNPC() then
			local wp = npcBee:FindFirstChild("Windy")
			if wp and wp:IsA("BasePart") then
				local loc = wp:FindFirstChild("LocateGui")
				if loc then
					local lv = getWindyInfoFromMonsters()
					local bl = loc:FindFirstChild("TextLabel")
					if bl and bl.Text ~= "📍 WINDY LV."..(lv or "?") then updateWindyLocate() end
				end
			end
		end
		task.wait(1)
	end
end)

local function updateStickerStatus()
	local count = 0
	for _, c in ipairs(sticker:GetChildren()) do if c.Name == "HiddenStickerPart" then count += 1 end end
	stickerTF.Text = count > 0 and tostring(count) or "0"
	stickerTF.BackgroundColor3 = count > 0 and Color3.fromRGB(13,126,110) or Color3.fromRGB(200,0,0)
end
updateStickerStatus()

state.connect(sticker.ChildAdded,function(c) if state.scriptEnabled and c.Name=="HiddenStickerPart" then updateStickerStatus() end end)
state.connect(sticker.ChildRemoved,function(c) if state.scriptEnabled and c.Name=="HiddenStickerPart" then updateStickerStatus(); removeLocate(c) end end)
state.connect(WTsFolder.ChildAdded,function(c) if state.scriptEnabled and c.Name=="WaitingThorn" then updateBeeStatus(vicBeeTF,true) end end)
state.connect(WTsFolder.ChildRemoved,function(c) if state.scriptEnabled and c.Name=="WaitingThorn" then removeLocate(c); updateBeeStatus(vicBeeTF,checkViciousMob()) end end)
state.connect(monsters.ChildAdded,function(c)
	if not state.scriptEnabled then return end
	if c:IsA("Model") then
		local ln = string.lower(c.Name)
		if string.find(ln,"vicious") and not WTsFolder:FindFirstChild("WaitingThorn") then updateBeeStatus(vicBeeTF,true) end
		if string.find(ln,"windy") then updateWindyLocate() end
	end
end)
state.connect(monsters.ChildRemoved,function(c)
	if not state.scriptEnabled then return end
	if c:IsA("Model") then
		local ln = string.lower(c.Name)
		if string.find(ln,"vicious") then
			local bp = getBeePartFromModel(c); if bp then removeLocate(bp) end
			updateBeeStatus(vicBeeTF, WTsFolder:FindFirstChild("WaitingThorn") ~= nil or checkViciousMob())
		end
		if string.find(ln,"windy") then updateWindyLocate() end
	end
end)
state.connect(npcBee.ChildAdded,function(c) if state.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then updateBeeStatus(windyBeeTF,true) end end)
state.connect(npcBee.ChildRemoved,function(c) if state.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then removeLocate(c); updateBeeStatus(windyBeeTF,false) end end)

-- ================= WALKSPEED KEEPER =================
task.spawn(function()
	while state.scriptEnabled do
		if state.keepWalkSpeed then
			local char = player.Character
			if char then
				local hum = char:FindFirstChild("Humanoid")
				if hum then
					if state.walkSpeed and hum.WalkSpeed < state.walkSpeed then hum.WalkSpeed = state.walkSpeed end
					if state.jumpPower and hum.JumpPower < state.jumpPower then hum.JumpPower = state.jumpPower end
				end
			end
		end
		task.wait(CONFIG.checkInterval)
	end
end)

-- ================= AUTO FARM =================
local function updateFarmStatus(on)
	if on then
		farmStatusBadge.Text = "BẬT"; farmStatusBadge.BackgroundColor3 = Color3.fromRGB(13,126,110)
		toggleFarmBtn.Text = "⏹ Tắt Auto Farm"; toggleFarmBtn.BackgroundColor3 = Color3.fromRGB(13,126,110)
	else
		farmStatusBadge.Text = "TẮT"; farmStatusBadge.BackgroundColor3 = Color3.fromRGB(200,0,0)
		toggleFarmBtn.Text = "▶ Bật Auto Farm"; toggleFarmBtn.BackgroundColor3 = Color3.fromRGB(40,57,78)
		targetLabel.Text = "Mục tiêu: --"
	end
end

local capFull = false
local WAYPOINT_SKIP_DIST = 30
local UNSET_POS = Vector3.new(0, -100000, 0)

-- ================= CAPACITY MONITOR =================
local coreStats   = player:WaitForChild("CoreStats")
local pollenVal   = coreStats:WaitForChild("Pollen")
local capacityVal = coreStats:WaitForChild("Capacity")

local function checkCapacity()
	if capacityVal.Value > 0 and pollenVal.Value >= capacityVal.Value then
		capFull = true
	elseif pollenVal.Value <= 0 then
		capFull = false
	end
end
state.connect(pollenVal:GetPropertyChangedSignal("Value"),checkCapacity)
state.connect(capacityVal:GetPropertyChangedSignal("Value"),checkCapacity)
checkCapacity()

-- =================================================================================
-- WAYPOINTS
-- =================================================================================
local WP = {
	gan_spawn_chung             = Vector3.new(-115.88,   4.689,    239.19),
	cong_1_sunflower            = Vector3.new(-220.835,  3.999,    258.015),
	nga_3_sun_dan_mush          = Vector3.new(-161.1,    3.999,    164.72),
	goc_rose_field              = Vector3.new(-262.91,   19.95,    171.096),
	dau_blue_flower_field       = Vector3.new(36.609,    3.999,    122.682),
	dau_cong_5                  = Vector3.new(-1.170,    4.052,    164.780),
	cong_5                      = Vector3.new(-1.28,     20,       12.3),
	chan_cau_thang_10           = Vector3.new(205.141,   20.006,   -21.036),
	giua_cau_thang_10           = Vector3.new(205.324,   41.280,   54.562),
	giua_cau_thang_10_2         = Vector3.new(230.166,   41.280,   53.612),
	cong_10                     = Vector3.new(231.594,   67.999,   -92.190),
	dau_cau_thang_strawberry    = Vector3.new(-140.49,   19.999,   56),
	giua_cau_thang_strawberry   = Vector3.new(-236,      34.53,    56),
	cong_15                     = Vector3.new(-238.598,  67.999,   -80.498),
	truoc_shop_badge            = Vector3.new(-339.087,  67.999,   -88.741),
	chan_doc_rose               = Vector3.new(-338.979,  19.950,   96.558),
	chan_doc_mountain           = Vector3.new(-242.973,  67.999,   -237.184),
	giua_doc_mountain           = Vector3.new(-103.570,  117.999,  -237.897),
	giua_doc_mountain_2         = Vector3.new(-95.638,   117.999,  -178.777),
	giua_doc_mountain_3         = Vector3.new(-83.285,   117.999,  -153.723),
	giua_doc_mountain_4         = Vector3.new(-82.178,   117.999,  -78.727),
	truoc_cong_25               = Vector3.new(-82.178,   117.999,  -78.727),
	sau_cong_25                 = Vector3.new(98.922,    175.999,  -118.626),
	red_cannon                  = Vector3.new(-239.72,   17.47,    344.65),
	mid_red_cannon              = Vector3.new(-79.25,    203.54,   72.44),
}

-- =================================================================================
-- FIELD_TO_FIELD_PATHS
-- =================================================================================
local FIELD_TO_FIELD_PATHS = {
	["Sunflower Field -> Dandelion Field"]  = { WP.nga_3_sun_dan_mush },
	["Sunflower Field -> Mushroom Field"]   = { WP.nga_3_sun_dan_mush },
	["Dandelion Field -> Mushroom Field"]   = {},

	["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
	["Sunflower Field -> Spider Field"]        = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },
	["Sunflower Field -> Bamboo Field"]        = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },
	["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, FIELDS["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
	["Dandelion Field -> Blue Flower Field"]   = { WP.dau_cong_5, WP.dau_blue_flower_field },
	["Dandelion Field -> Spider Field"]        = { WP.dau_cong_5, WP.cong_5 },
	["Dandelion Field -> Bamboo Field"]        = { WP.dau_cong_5, WP.cong_5 },
	["Dandelion Field -> Pineapple Patch"]     = { WP.dau_cong_5, WP.cong_5, FIELDS["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
	["Mushroom Field -> Blue Flower Field"]    = { WP.dau_cong_5, WP.dau_blue_flower_field },
	["Mushroom Field -> Spider Field"]         = { WP.dau_cong_5, WP.cong_5 },
	["Mushroom Field -> Bamboo Field"]         = { WP.dau_cong_5, WP.cong_5 },
	["Mushroom Field -> Pineapple Patch"]      = { WP.dau_cong_5, WP.cong_5, FIELDS["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },

	["Blue Flower Field -> Spider Field"]      = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },
	["Blue Flower Field -> Bamboo Field"]      = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },
	["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, FIELDS["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
	["Spider Field -> Bamboo Field"]           = {},
	["Spider Field -> Pineapple Patch"]        = { FIELDS["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
	["Bamboo Field -> Pineapple Patch"]        = { WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },

	["Blue Flower Field -> Strawberry Field"]  = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },
	["Spider Field -> Strawberry Field"]       = {},
	["Bamboo Field -> Strawberry Field"]       = {},
	["Pineapple Patch -> Strawberry Field"]    = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },

	["Strawberry Field -> Cactus Field"]       = { WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },
	["Strawberry Field -> Pumpkin Patch"]      = { WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },
	["Strawberry Field -> Pine Tree Forest"]   = { WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },
	["Strawberry Field -> Mountain Top Field"] = { WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },

	["Cactus Field -> Pumpkin Patch"]          = {},
	["Cactus Field -> Pine Tree Forest"]       = {},
	["Cactus Field -> Mountain Top Field"]     = { WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
	["Pumpkin Patch -> Pine Tree Forest"]      = {},
	["Pumpkin Patch -> Mountain Top Field"]    = { WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
	["Pine Tree Forest -> Mountain Top Field"] = { WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },

	["Rose Field -> Sunflower Field"]          = { WP.goc_rose_field },
	["Rose Field -> Dandelion Field"]          = { WP.goc_rose_field, WP.nga_3_sun_dan_mush },
	["Rose Field -> Mushroom Field"]           = { WP.goc_rose_field, WP.nga_3_sun_dan_mush },
	["Rose Field -> Blue Flower Field"]        = { WP.goc_rose_field, WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
	["Rose Field -> Spider Field"]             = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },
	["Rose Field -> Bamboo Field"]             = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },
	["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, FIELDS["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
	["Rose Field -> Strawberry Field"]         = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },
	["Rose Field -> Cactus Field"]             = { WP.chan_doc_rose, WP.truoc_shop_badge },
	["Rose Field -> Pumpkin Patch"]            = { WP.chan_doc_rose, WP.truoc_shop_badge },
	["Rose Field -> Pine Tree Forest"]         = { WP.chan_doc_rose, WP.truoc_shop_badge },
	["Rose Field -> Mountain Top Field"]       = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },

	["Sunflower Field -> Cactus Field"]        = { WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },
	["Sunflower Field -> Pumpkin Patch"]       = { WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },
	["Sunflower Field -> Pine Tree Forest"]    = { WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },
	["Dandelion Field -> Cactus Field"]        = { WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },
	["Dandelion Field -> Pumpkin Patch"]       = { WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },
	["Dandelion Field -> Pine Tree Forest"]    = { WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },
	["Mushroom Field -> Cactus Field"]         = { WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },
	["Mushroom Field -> Pumpkin Patch"]        = { WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },
	["Mushroom Field -> Pine Tree Forest"]     = { WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },

	["Sunflower Field -> Strawberry Field"]    = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },
	["Dandelion Field -> Strawberry Field"]    = { WP.dau_cong_5, WP.cong_5 },
	["Mushroom Field -> Strawberry Field"]     = { WP.dau_cong_5, WP.cong_5 },

	["Pineapple Patch -> Cactus Field"]        = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },
	["Pineapple Patch -> Pumpkin Patch"]       = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },
	["Pineapple Patch -> Pine Tree Forest"]    = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },

	["Stump Field -> Sunflower Field"]         = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Dandelion Field"]         = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Mushroom Field"]          = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Blue Flower Field"]       = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Spider Field"]            = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Bamboo Field"]            = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Strawberry Field"]        = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Pineapple Patch"]         = {},
	["Stump Field -> Cactus Field"]            = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Pumpkin Patch"]           = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Pine Tree Forest"]        = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Rose Field"]              = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Mountain Top Field"]      = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Coconut Field"]           = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },
	["Stump Field -> Pepper Patch"]            = { WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, FIELDS["Bamboo Field"].pos },

	["Coconut Field -> Pepper Patch"]          = {},
	["Sunflower Field -> Coconut Field"]       = {},
	["Dandelion Field -> Coconut Field"]       = {},
	["Mushroom Field -> Coconut Field"]        = {},
	["Rose Field -> Coconut Field"]            = {},
	["Spider Field -> Coconut Field"]          = {},
	["Sunflower Field -> Pepper Patch"]        = {},
	["Mushroom Field -> Pepper Patch"]         = {},
}

-- =================================================================================
-- FIELD_PATHS
-- =================================================================================
local FIELD_PATHS = {
	["Sunflower Field"]   = { WP.cong_1_sunflower },
	["Dandelion Field"]   = { WP.gan_spawn_chung },
	["Mushroom Field"]    = { WP.gan_spawn_chung },
	["Clover Field"]      = { WP.gan_spawn_chung, FIELDS["Dandelion Field"].pos },
	["Spider Field"]      = { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },
	["Strawberry Field"]  = { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },
	["Bamboo Field"]      = { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },
	["Pineapple Patch"]   = { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, FIELDS["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
	["Blue Flower Field"] = { WP.gan_spawn_chung, WP.dau_cong_5, WP.dau_blue_flower_field },
	["Cactus Field"]      = { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },
	["Pumpkin Patch"]     = { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },
	["Pine Tree Forest"]  = { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },
	["Rose Field"]        = { WP.cong_1_sunflower, WP.goc_rose_field },
	["Mountain Top Field"]= { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
	["Stump Field"]       = { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, FIELDS["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
	["Coconut Field"]     = {},
	["Pepper Patch"]      = {},
	["Ant Field"]         = {},
}

-- ================= PATH HELPERS =================

-- Tìm index của waypoint GẦN NHẤT với currentPos trong danh sách wps.
-- Trả về index đó để bắt đầu đi từ đó, bỏ qua các wp trước nó.
-- Nếu đã đứng gần dest hơn bất kỳ wp nào (tức giữa chừng) thì bỏ luôn path.
local function findNearestWaypointIndex(wps, currentPos, destPos)
	local bestIdx  = 1
	local bestDist = math.huge
	for i, pos in ipairs(wps) do
		local d = (pos - currentPos).Magnitude
		if d < bestDist then
			bestDist = d
			bestIdx  = i
		end
	end
	-- Nếu dest gần hơn wp gần nhất -> không cần đi qua wp nào nữa
	local distToDest = (currentPos - destPos).Magnitude
	if distToDest < bestDist then
		return #wps + 1  -- index vượt quá -> vòng lặp sẽ rỗng
	end
	return bestIdx
end

local function getFieldToFieldPath(fromField, toField, currentPos)
	local wps = FIELD_TO_FIELD_PATHS[fromField .. " -> " .. toField]
	if not wps then
		local rev = FIELD_TO_FIELD_PATHS[toField .. " -> " .. fromField]
		if rev then
			wps = {}
			for i = #rev, 1, -1 do table.insert(wps, rev[i]) end
		end
	end
	if not wps then return nil end
	if #wps == 0 then return {} end
	local destPos = FIELDS[toField] and FIELDS[toField].pos or currentPos
	local startIdx = findNearestWaypointIndex(wps, currentPos, destPos)
	local filtered = {}
	for i = startIdx, #wps do
		if (wps[i] - currentPos).Magnitude > WAYPOINT_SKIP_DIST then
			table.insert(filtered, wps[i])
		end
	end
	return filtered
end

local function getPathToField(fieldName, currentPos)
	local wps = FIELD_PATHS[fieldName]
	if not wps or #wps == 0 then return {} end
	local destPos  = FIELDS[fieldName] and FIELDS[fieldName].pos or currentPos
	local startIdx = findNearestWaypointIndex(wps, currentPos, destPos)
	local filtered = {}
	for i = startIdx, #wps do
		if (wps[i] - currentPos).Magnitude > WAYPOINT_SKIP_DIST then
			table.insert(filtered, wps[i])
		end
	end
	return filtered
end

local function getPathToHive(fieldName, currentPos)
	local wps = FIELD_PATHS[fieldName]
	if not wps or #wps == 0 then return {} end
	-- Đường về hive = đảo ngược FIELD_PATHS
	-- Tìm wp gần nhất (theo chiều ngược) rồi đi từ đó về spawn
	local reversed = {}
	for i = #wps, 1, -1 do reversed[#reversed+1] = wps[i] end
	local spawnPos = player:FindFirstChild("SpawnPos")
	local destPos  = spawnPos and spawnPos.Value.Position or currentPos
	local startIdx = findNearestWaypointIndex(reversed, currentPos, destPos)
	local filtered = {}
	for i = startIdx, #reversed do
		if (reversed[i] - currentPos).Magnitude > WAYPOINT_SKIP_DIST then
			table.insert(filtered, reversed[i])
		end
	end
	return filtered
end

-- ================= MOVE HELPERS =================
local function moveWithJump(hum, hrp, destPos, interruptCheck)
	hum:MoveTo(destPos)
	local lastPos = hrp.Position
	local stuckTimer = 0
    local closest,progressAt=math.huge,os.clock()
    local dodging=false
    while state.scriptEnabled and task.wait(0.05) do
        if not hrp.Parent or hum.Health <= 0 then return false end
		if interruptCheck and interruptCheck() then return false end
		if not state.autoFarm then return false end
        if state.avoidDuringMove and state.avoidDuringMove(hum,hrp) then dodging=true; continue end
        if dodging then hum:MoveTo(destPos); dodging=false end
        local remaining=(hrp.Position-destPos).Magnitude
        if remaining<6 then return true end
        if remaining<closest-1 then closest,progressAt=remaining,os.clock()
        elseif os.clock()-progressAt>5 then return false end
		local moved = (hrp.Position - lastPos).Magnitude
		if moved < 0.5 then
			stuckTimer += 0.05
			if stuckTimer >= 0.8 then
				hum.Jump = true; task.wait(0.1)
				hum:MoveTo(destPos); stuckTimer = 0
			end
		else
			stuckTimer = 0
		end
		lastPos = hrp.Position
	end
	return false
end

local function moveThroughPath(hum, hrp, pathPoints, destPos, label, interruptCheck)
	for _, pos in ipairs(pathPoints) do
		if interruptCheck and interruptCheck() then return false end
		if (hrp.Position - pos).Magnitude <= WAYPOINT_SKIP_DIST then continue end
		targetLabel.Text = label .. " ..."
		if not moveWithJump(hum, hrp, pos, interruptCheck) then return false end
	end
	if interruptCheck and interruptCheck() then return false end
	targetLabel.Text = label
	return moveWithJump(hum, hrp, destPos, interruptCheck)
end

-- ================= FIELD HELPERS =================
do
    local zones=workspace:FindFirstChild("FlowerZones")
    if zones then
        for _,zone in ipairs(zones:GetChildren()) do
            local f=FIELDS[zone.Name]
            if f and zone:IsA("BasePart") then f.zone=zone; f.pos=zone.Position end
        end
    end
end
local function isInField(pos, data)
	if not data then return false end
	if data.zone and data.zone.Parent then
        local zone=data.zone
        local p=zone.CFrame:PointToObjectSpace(pos)
        return math.abs(p.X)<=zone.Size.X/2 and math.abs(p.Z)<=zone.Size.Z/2 and math.abs(p.Y)<18
    end
    local rel = pos - data.pos
	return math.abs(rel.X) <= data.sizeX/2 and math.abs(rel.Z) <= data.sizeZ/2
end

local function getAnyCurrentField(hrp)
	for name, data in pairs(FIELDS) do
		if isInField(hrp.Position, data) then return name, data end
	end
	return nil, nil
end

local function getCurrentField(hrp)
	if #selectedFields == 0 then return nil, nil end
	local name = selectedFields[1]
	local data = FIELDS[name]
	if data and isInField(hrp.Position, data) then return name, data end
	return nil, nil
end

local function getSelectedFieldData()
	if #selectedFields == 0 then return nil, nil end
	local name = selectedFields[1]
	return name, FIELDS[name]
end

local function pressE()
	VIM:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
	task.wait(0.1)
	VIM:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end

-- Cách 3: mouse1click vào prompt trên screen nếu biết vị trí
-- (ít dùng vì cần tính toán WorldToViewport)

-- ================= DÙNG TRONG CLAIM HIVE / NỘP POLLEN =================
-- Di chuyển đến vị trí -> đợi dừng -> pressE
-- Không cần tìm ProximityPrompt nữa, chỉ cần đứng đúng chỗ

local function pressEWithRetry(times, interval)
	times    = times    or 3
	interval = interval or 0.3
	for i = 1, times do
		pressE()
		task.wait(interval)
	end
end

-- ================= CLAIM HIVE =================
local function claimHive(hum, hrp)
	local spawnPos = player:FindFirstChild("SpawnPos")
	if not spawnPos then return end
	if (spawnPos.Value.Position - UNSET_POS).Magnitude > 0.1 then return end

	local HivePlatforms = workspace:WaitForChild("HivePlatforms")

	for _, platform in ipairs(HivePlatforms:GetChildren()) do
        if not state.autoFarm then return end
		local playerRef = platform:FindFirstChild("PlayerRef")

		if playerRef and playerRef.Value == player.Name then
			local plat = platform:FindFirstChild("Platform")
			if plat then moveWithJump(hum, hrp, plat.Position, nil) end
			return
		end

		if playerRef and playerRef.Value ~= nil and playerRef.Value ~= "" then continue end

		local plat = platform:FindFirstChild("Platform")
		if not plat then continue end

		moveWithJump(hum, hrp, plat.Position, nil)
		task.wait(0.5)
        if not state.autoFarm then return end
		pressEWithRetry(1, 0.3)

		if (spawnPos.Value.Position - UNSET_POS).Magnitude > 0.1 then
			print("✅ Claimed:", platform.Name); return
		end
		if playerRef and playerRef.Value == player.Name then
			print("✅ Claimed (ref):", platform.Name); return
		end

	end
end

-- ================= SPRINKLER =================
local function getGadgetPos(obj)
	if obj:IsA("BasePart") then return obj.Position end
	if obj:IsA("Model") then
		if obj.PrimaryPart then return obj.PrimaryPart.Position end
		local bp = obj:FindFirstChildWhichIsA("BasePart", true)
		if bp then return bp.Position end
		local ok, pivot = pcall(function() return obj:GetPivot().Position end)
		return ok and pivot or nil
	end
	return nil
end

local function isOwnedByPlayer(obj)
	local ownerVal = obj:FindFirstChild("Owner") or obj:FindFirstChild("Player")
	if ownerVal then
		if ownerVal:IsA("ObjectValue") then return ownerVal.Value == player end
		if ownerVal:IsA("StringValue") then return ownerVal.Value == player.Name end
		if ownerVal:IsA("IntValue") or ownerVal:IsA("NumberValue") then return ownerVal.Value == player.UserId end
	end
	local attrOwner = obj:GetAttribute("Owner") or obj:GetAttribute("UserId")
	if attrOwner ~= nil then
		return attrOwner == player.Name or attrOwner == player.UserId
	end
	return nil -- không rõ chủ sở hữu
end

local function hasMySprinklerInField(fieldData, fieldName)
	local gadgets = workspace:FindFirstChild("Gadgets")
	if not gadgets then return false end

	-- 1) Kiểm tra các instance do script đã đặt vẫn còn tồn tại trong field
	local tracked = mySprinklers[fieldName]
	if tracked then
		for i = #tracked, 1, -1 do
			local inst = tracked[i]
			if not inst or not inst.Parent or inst.Parent ~= gadgets then
				table.remove(tracked, i)
			else
				local pos = getGadgetPos(inst)
				if pos and isInField(pos, fieldData) then
					return true
				end
			end
		end
		if #tracked == 0 then mySprinklers[fieldName] = nil end
	end

	-- 2) Nếu game gắn Owner khớp player thì nhận diện luôn (kể cả khi tự đặt tay)
	for _, s in ipairs(gadgets:GetChildren()) do
		if isOwnedByPlayer(s) == true then
			local pos = getGadgetPos(s)
			if pos and isInField(pos, fieldData) then
				mySprinklers[fieldName] = mySprinklers[fieldName] or {}
				if not table.find(mySprinklers[fieldName], s) then
					table.insert(mySprinklers[fieldName], s)
				end
				return true
			end
		end
	end

	return false
end

local function placeSprinkler(hum, hrp, fieldData, fieldName)
	if not autoSp then return end

	if hasMySprinklerInField(fieldData, fieldName) then
		sprinklerAttempts[fieldName] = 0
		sprinklerRetryAt[fieldName]  = nil
		return
	end

	if (sprinklerAttempts[fieldName] or 0) >= MAX_SPRINKLER_ATTEMPTS then return end
	local nextTry = sprinklerRetryAt[fieldName]
	if nextTry and os.clock() < nextTry then return end

	local gadgets = workspace:FindFirstChild("Gadgets")
	if not gadgets then return end

	local center = fieldData.pos
	if (hrp.Position - center).Magnitude > 8 then
		local arrived = moveWithJump(hum, hrp, center, function()
			return not state.autoFarm or not autoSp or capFull or hum.Health <= 0
		end)
		if not arrived then return end
	end

	-- Chụp snapshot trước khi bấm phím 1
	local before = {}
	for _, obj in ipairs(gadgets:GetChildren()) do
		before[obj] = true
	end

	VIM:SendKeyEvent(true, Enum.KeyCode.One, false, game)
	task.wait(0.1)
	VIM:SendKeyEvent(false, Enum.KeyCode.One, false, game)

	-- Chờ tối đa 1.0s để nhận gadget mới xuất hiện gần nhân vật
	local placed = {}
	local deadline = os.clock() + 1.0
	while os.clock() < deadline do
		task.wait(0.1)
		if not hrp or not hrp.Parent or not state.autoFarm then break end
        if state.avoidDuringMove and state.avoidDuringMove(hum,hrp) then break end
		for _, obj in ipairs(gadgets:GetChildren()) do
			if not before[obj] and isOwnedByPlayer(obj) ~= false then
				local pos = getGadgetPos(obj)
				if pos and isInField(pos, fieldData) and (pos - hrp.Position).Magnitude <= 18 then
					table.insert(placed, obj)
				end
			end
		end
		if #placed > 0 then break end
	end

	if #placed > 0 then
		mySprinklers[fieldName]      = placed
		sprinklerAttempts[fieldName] = 0
		sprinklerRetryAt[fieldName]  = nil
	else
		sprinklerAttempts[fieldName] = (sprinklerAttempts[fieldName] or 0) + 1
		sprinklerRetryAt[fieldName]  = os.clock() + SPRINKLER_RETRY_COOLDOWN
	end
end

local lastSelectedField
local nav={}
local function setupNavigation()
    local items,blocked,hazards={}, {}, {}
    local effects,meta={},{}
    local lastTick,nextUI=0,0
    local particles=workspace:WaitForChild("Particles")
    local current,progress,best,lastMove,lastGoal,visited,count,round=nil,0,math.huge,0,nil,{},0,0
    local nextScan,nextSp=0,0
    local function flat(p) return Vector3.new(p.X,0,p.Z) end
    local function dist(a,b)
        local dx,dz=a.X-b.X,a.Z-b.Z
        return math.sqrt(dx*dx+dz*dz)
    end
    local born,bursts,plants,nearAt={},{},{},{}
    local owner=setmetatable({},{__mode="k"})
    local active,interlude,patrol,previous
    local tokenGoal,tokenObject
    local checks={}
    local contact
    local function clearTurn()
        interlude=nil; tokenGoal=nil; tokenObject=nil
    end
    local function forget(x)
        if contact and contact.x==x then contact=nil end
        checks[x]=nil
        if current==x then current=nil end
    end
    local function burst(p,now,plant)
        for _,b in ipairs(bursts) do
            if plant and b.plant==plant then return b end
        end
        local b={p=p,t=now,plant=plant,seen=setmetatable({},{__mode="k"}),total=0}
        table.insert(bursts,b)
        return b
    end
    local function groupFor(x,p,explicit,now)
        if owner[x] then return owner[x] end
        local t=born[x] or now
        local nearest,score=nil,math.huge
        for _,b in ipairs(bursts) do
            if not explicit and not b.plant then continue end
            local d=dist(p,b.p)
            if t>=b.t-1.5 and t<=b.t+3.5 and d<=(b.plant and 45 or 22)
                and math.abs(p.Y-b.p.Y)<20 and d<score then
                nearest,score=b,d
            end
        end
        if explicit and not nearest then nearest=burst(p,now,nil) end
        owner[x]=nearest
        return nearest
    end
    local petals=setmetatable({},{__mode="k"})
    local nextBloomScan=0
    local function detached(now)
        for x,source in pairs(petals) do
            local origin=source.origin
            if not x.Parent then
                petals[x]=nil
            elseif dist(x.Position,origin)>3.5 then
                items[x]="petal"
                born[x]=now
                petals[x]=nil
                owner[x]=burst(source.center,now,source.plant)
            end
        end
    end

    local function observeBlooms(now)
        if now<nextBloomScan then return end
        nextBloomScan=now+0.10
        detached(now)
        for i=#bursts,1,-1 do
            if now-bursts[i].t>12 then table.remove(bursts,i) end
        end
        local happenings=workspace:FindFirstChild("Happenings")
        local group=happenings and happenings:FindFirstChild("PoppablePlants")
        if not group then return end
        for _,plant in ipairs(group:GetChildren()) do
            if plant.Name=="Bloom" then
                local center=plant:FindFirstChild("Pistil") or plant:FindFirstChild("Stem")
                if center and center:IsA("BasePart") then
                    plants[plant]=center.Position
                    for _,part in ipairs(plant:GetChildren()) do
                        if part.Name=="Petal" and part:IsA("BasePart") and not petals[part] and not items[part] then
                            petals[part]={origin=part.Position,center=center.Position,plant=plant}
                        end
                    end
                end
            end
        end
        for plant,p in pairs(plants) do
            if plant.Parent~=group or not (plant:FindFirstChild("Pistil") or plant:FindFirstChild("Stem")) then
                burst(p,now,plant)
                plants[plant]=nil
            end
        end
    end
    local function classify(x)
        if not x:IsA("BasePart") then return end
        local n=x.Name:lower():gsub("[%s_%-]","")
        if n=="c" and (x.Parent==Collectibles or x:IsDescendantOf(Collectibles)) then return "token" end
        if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
        if n=="bubble" or n=="bubblepart" then return "bubble" end
        if n=="petal" or n=="petaltoken" or n:find("bloompetal",1,true) or n=="petaldrop" then return "petal" end
        if x:IsDescendantOf(particles) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
    end
    local function add(x)
        local k=classify(x)
        if k=="effect" then effects[x]=true
        elseif k then items[x]=k; born[x]=os.clock() end
    end
    local function remove(x)
        if x==tokenObject and ((contact and contact.x==x) or (checks[x] and os.clock()-checks[x].at<0.8)) then clearTurn() end
        forget(x)
        meta[x]=nil;effects[x]=nil;owner[x]=nil;items[x]=nil; blocked[x]=nil; visited[x]=nil; born[x]=nil; nearAt[x]=nil
    end
    local connections={}
    local function watch(root)
        if not root then return end
        table.insert(connections,root.DescendantAdded:Connect(add))
        table.insert(connections,root.DescendantRemoving:Connect(remove))
        for _,x in ipairs(root:GetDescendants()) do add(x) end
    end
    watch(Collectibles); watch(particles)
    for _,name in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
        watch(workspace:FindFirstChild(name))
    end
    local happenings=workspace:FindFirstChild("Happenings")
    if happenings then
        local function loose(x)
            if not x:IsA("BasePart") then return end
            local parent=x.Parent
            while parent and parent~=happenings do
                if parent.Name=="Bloom" then return end
                parent=parent.Parent
            end
            add(x)
        end
        table.insert(connections,happenings.DescendantAdded:Connect(loose))
        table.insert(connections,happenings.DescendantRemoving:Connect(remove))
        for _,x in ipairs(happenings:GetDescendants()) do loose(x) end
    end
    table.insert(connections,workspace.ChildAdded:Connect(function(x)
        if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then watch(x)
        elseif x:IsA("BasePart") then add(x) end
    end))
    table.insert(connections,workspace.ChildRemoved:Connect(remove))
    for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then add(x) end end
    gui.Destroying:Connect(function()
        for _,c in ipairs(connections) do c:Disconnect() end
        table.clear(items);table.clear(effects);table.clear(meta);table.clear(checks);table.clear(blocked);table.clear(born);table.clear(plants);table.clear(bursts)
    end)
    local function learn()
        local cam=workspace.CurrentCamera
        if not cam then return end
        local mouse=UIS:GetMouseLocation()
        local nearest,distance=nil,45
        for x,k in pairs(items) do
            if k=="token" and x.Parent then
                local decal=x:FindFirstChild("FrontDecal")
                local id=decal and decal.Texture:match("%d+")
                if id and decal.Transparency<0.95 then
                    local p,onScreen=cam:WorldToViewportPoint(x.Position)
                    local d=(mouse-Vector2.new(p.X,p.Y)).Magnitude
                    if onScreen and d<distance then nearest,distance=id,d end
                end
            end
        end
        if nearest then
            local ids=opt.petalIds or {}
            ids[nearest]=not ids[nearest] or nil
            opt.petalIds=ids
            ui.hint.Text=(ids[nearest] and "Đã thêm Petal " or "Đã bỏ Petal ")..nearest.."   •   P để đổi"
        else
            ui.hint.Text="Chưa thấy token dưới chuột. Trỏ vào token rồi nhấn P."
        end
    end
    table.insert(connections,UIS.InputBegan:Connect(function(input,processed)
        if not processed and input.KeyCode==Enum.KeyCode.P and not UIS:GetFocusedTextBox()
            and state.activeTab=="misc" and not state.minimized then learn() end
    end))

    local function danger(p,r)
        table.insert(hazards,{p=flat(p),r=r})
    end
    local function scan(pos,now)
        if now<nextScan then return end
        nextScan=now+0.075
        table.clear(hazards)
        if opt.mobs then
            for _,m in ipairs(monsters:GetChildren()) do
                local part=m:IsA("BasePart") and m or getBeePartFromModel(m)
                local h=m:FindFirstChildOfClass("Humanoid")
                if part and (not h or h.Health>0) and math.abs(part.Position.Y-pos.Y)<20 and dist(part.Position,pos)<170 then
                    danger(part.Position,opt.gap+1.5)
                end
            end
        end
        if opt.red then
            for x in pairs(effects) do
                if not x.Parent then effects[x]=nil; continue end
                if x.Transparency>=0.99 or math.abs(x.Position.Y-pos.Y)>=9 then continue end
                local c,s=x.Color,x.Size
                local width=math.max(s.X,s.Z)
                if width<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
                local height=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
                if height<=3 then
                    danger(x.Position,width/2+2.5)
                end
            end
        end
    end
    local function margin(p)
        local v=math.huge
        for _,h in ipairs(hazards) do v=math.min(v,dist(p,h.p)-h.r) end
        return v
    end
    local function clear(a,b)
        if #hazards==0 then return true end
        local v=flat(b-a)
        local d=math.max(v:Dot(v),0.001)
        for _,h in ipairs(hazards) do
            local t=math.clamp(flat(h.p-a):Dot(v)/d,0,1)
            if dist(a+v*t,h.p)<h.r then return false end
        end
        return true
    end
    local function inside(p,f)
        if not f then return true end
        return math.abs(p.Y-f.pos.Y)<16 and isInField(p,f)
    end
    local function go(h,p,now)
        if not lastGoal or dist(lastGoal,p)>0.8 or now-lastMove>0.32 then
            h:MoveTo(p); lastMove=now; lastGoal=p
        end
    end
    state.avoidDuringMove=function(h,r)
        if not opt.mobs and not opt.red then return false end
        local _,f=getAnyCurrentField(r)
        return nav.escape(h,r,f)
    end
    function nav.reset()
        contact=nil
        current=nil; lastGoal=nil; nextSp=0; nextScan=0
        active=nil;interlude=nil;previous=nil;patrol=nil;tokenGoal=nil;tokenObject=nil;table.clear(blocked);table.clear(checks)
    end
    function nav.escape(h,root,f)
        local now,pos=os.clock(),root.Position
        scan(pos,now)
        if margin(pos)>=0 then return false end
        local choice,score=pos,margin(pos)
        for _,r in ipairs({6,12,20,30,42}) do
            for i=0,15 do
                local a=i*math.pi/8
                local p=pos+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
                if inside(p,f) then
                    local m=math.min(4,margin(p))-r*0.06
                    if m>score and margin(pos:Lerp(p,0.5))>=margin(pos)-0.1 then choice,score=p,m end
                end
            end
            if score>1 then break end
        end
        current=nil; go(h,choice,now)
        targetLabel.Text="Né nguy hiểm"
        ui.live.Text="Đang né  ·  "..#hazards.." vùng"
        return true
    end
    local function tokenInfo(x)
        local d=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
        if (d and d.Transparency>=0.95) or (not d and x.Transparency>=0.95) then return end
        local raw=d and d.Texture or ""
        local m=meta[x]
        if not m or m.raw~=raw then
            local tex=catalog.texture(raw) or ""
            local id=tex:match("%d+")
            if id and not catalog.byId[tex] then catalog.observe(x) end
            local name=tokenNameMap[tex] or "Token"
            if m then forget(x);blocked[x]=nil;owner[x]=nil end
            m={raw=raw,tex=tex,id=id,name=name,petal=name:lower():find("petal") or tostring(x:GetAttribute("TokenType") or ""):lower():find("petal")}
            meta[x]=m
        end
        if opt.petal and (m.petal or (m.id and opt.petalIds and opt.petalIds[m.id])) then return "petal","Petal" end
        return tokenPriorityMap[m.tex] and "priority" or "token",m.name
    end
    local rank={precise=0,bubble=1,priority=2,token=3}
    local labels={precise="Precise",petal="Petal",bubble="Bubble"}
    -- A crossed position is only an attempt. Recheck the same instance while moving.
    local function checkTouch(x,p,pos,now)
        local record=checks[x]
        if record and (dist(record.origin,p)>4 or now-record.at>3) then
            checks[x]=nil
            record=nil
        end
        if record and dist(pos,p)>2.5 then record.outside=true end
        if record and now-record.at<0.24 then return "waiting" end
        if record and record.n>=3 then
            blocked[x]=now+2
            forget(x)
            if tokenObject==x then tokenObject=nil;tokenGoal=nil end
            return "cooldown"
        end
        if record and not record.outside then
            -- Continue through the center before turning back.
            return "exit"
        end
        return record and "retry" or "new"
    end
    local function travel(h,pos,goal,f,now)
        local delta=flat(goal-pos)
        local d=delta.Magnitude
        if d>0.1 and d<8 then
            local through=goal+delta*(3/d)
            if inside(through,f) and clear(pos,through) then goal=through end
        end
        go(h,goal,now)
    end
    local function roam(h,pos,f,now,short)
        if short and lastGoal and dist(pos,lastGoal)>2 and inside(lastGoal,f) and clear(pos,lastGoal) then
            go(h,lastGoal,now)
            return
        end
        if not patrol or dist(pos,patrol)<(short and 1.5 or 5) or not inside(patrol,f) or not clear(pos,patrol) then
            patrol=nil
            local bestScore=-math.huge
            local direction=lastGoal and flat(lastGoal-pos) or Vector3.new(1,0,0)
            for i=0,11 do
                local a=i*math.pi/6
                local dir=Vector3.new(math.cos(a),0,math.sin(a))
                for _,length in ipairs(short and {6,4} or {15,7}) do
                    local p=pos+dir*length
                    if not inside(p,f) or not inside(p+dir*3,f) or not clear(pos,p) then continue end
                    local score=length+6*dir:Dot(direction)/math.max(1,direction.Magnitude)-dist(p,f.pos)*0.15
                    if score>bestScore then bestScore=score; patrol=p end
                end
            end
        end
        if patrol then go(h,patrol,now)
        elseif lastGoal then h:MoveTo(pos);lastGoal=nil end
    end
    function nav.step(h,root,f,field)
        local now,pos=os.clock(),root.Position
        if opt.petal then observeBlooms(now) else active=nil; interlude=nil end
        if nav.escape(h,root,f) then contact=nil;previous=nil;patrol=nil;return end
        local dt=math.max(0,now-lastTick)
        lastTick=now
        local prev=previous or pos
        previous=pos
        local segment=flat(pos-prev)
        local len2=segment:Dot(segment)
        -- Limit interpolation to plausible walking distances and reject teleports.
        local maxStep=math.clamp((h.WalkSpeed or 65)*dt+2,10,24)
        local function passed(p,r)
            if math.abs(pos.Y-p.Y)>5 then return false end
            local dx,dz=p.X-prev.X,p.Z-prev.Z
            if len2<0.01 or len2>maxStep*maxStep or dt>0.45 then return dist(pos,p)<=r end
            local t=math.clamp((dx*segment.X+dz*segment.Z)/len2,0,1)
            dx-=segment.X*t; dz-=segment.Z*t
            return dx*dx+dz*dz<=r*r
        end
        if count>0 and now-round>5 then table.clear(visited);count=0 end
        if interlude and tokenObject and tokenGoal then
            local x=tokenObject
            if not items[x] or not x.Parent or not tokenInfo(x) then
                if (contact and contact.x==x) or checks[x] or passed(tokenGoal,2.4) then clearTurn()
                else tokenGoal=nil;tokenObject=nil end
            end
        end
        -- Only consecutive samples at the token count toward dwell time.
        if contact then
            local x=contact.x
            local visible=items[x]=="token" and x.Parent and tokenInfo(x)
            if not visible or not contact or not inside(x.Position,f) or not clear(pos,x.Position)
                or dist(pos,x.Position)>1.25 or math.abs(pos.Y-x.Position.Y)>4.5 then
                contact=nil
            elseif now-contact.start < contact.duration then
                previous=pos
                return
            else
                checks[x]={origin=x.Position,at=now,n=contact.n,outside=false}
                contact=nil;current=nil;lastGoal=nil
            end
        end
        local waiting,locked=false,false
        local heading=segment
        if len2<0.01 or len2>100 then heading=lastGoal and flat(lastGoal-pos) or Vector3.new(0,0,0) end
        local headingLength=math.max(heading.Magnitude,0.001)
        local misc,token,petal,other
        local pending,bubbles,available=0,0,0
        local function better(old,x,p,label,k,cost,b)
            if old and old.cost<=cost then return old end
            return {x=x,p=p,label=label,k=k,cost=cost,b=b}
        end
        for x,k in pairs(items) do
            if not x.Parent then remove(x);continue end
            local p=x.Position
            if not inside(p,f) then continue end
            local d=dist(pos,p)
            local label=labels[k]
            if k=="token" then
                k,label=tokenInfo(x)
                if not k then forget(x);continue end
            elseif not opt[k] or (x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui")) then
                continue
            end
            local b
            if opt.petal and (k=="petal" or k=="token" and label=="Token") then
                b=groupFor(x,p,k=="petal",now)
                if b then
                    k,label="petal","Petal"
                    if not b.seen[x] then b.seen[x]=true;b.total+=1 end
                    if active==b then pending+=1 end
                end
            end
            if math.abs(pos.Y-p.Y)>10 or (blocked[x] or 0)>now then continue end
            local retry=false
            if items[x]=="token" then
                if math.abs(pos.Y-p.Y)>5 or (k=="petal" and p.Y-pos.Y>3) then continue end
                local status=checkTouch(x,p,pos,now)
                if status=="cooldown" then continue end
                if x==tokenObject then locked=true end
                if status=="waiting" or status=="exit" then
                    waiting=true
                    continue
                end
                retry=status=="retry"
            elseif k=="petal" then
                if p.Y-pos.Y>3 then continue end
                if items[x]~="token" and passed(p,1.65) then
                    -- Keep this petal in the batch until it disappears. Retry if still visible.
                    blocked[x]=now+0.38
                    continue
                end
            else
                if k=="precise" and (visited[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4)) then continue end
                if (k=="precise" or k=="bubble") and d>opt.radius then continue end
                if k=="bubble" then bubbles+=1 end
                if passed(p,k=="precise" and 1.8 or 2.2) then
                    if k=="precise" then
                        if count==3 then count=0 end
                        visited[x]=true; count+=1;round=now
                    end
                    blocked[x]=now+0.65
                    continue
                end
            end
            if x==current and now-progress>1.15 and d>=best-0.6 then
                blocked[x]=now+1.2; current=nil;continue
            end
            if not clear(pos,p) then continue end
            local cost=d-(x==current and 4 or 0)
            if k=="token" or k=="priority" then
                -- Prefer continuing straight over turning back for a slightly nearer token.
                local alignment=(heading.X*(p.X-pos.X)+heading.Z*(p.Z-pos.Z))/(headingLength*math.max(d,0.01))
                cost+=3*(1-math.clamp(alignment,-1,1))
                if x==current then cost-=math.max(0,7-d) end
                if retry then cost-=18 end
                if x==current and d<5 then cost-=600 end
            end
            if k=="petal" then
                available+=1
                if active and b==active then petal=better(petal,x,p,label,k,cost,b)
                else other=better(other,x,p,label,k,cost,b) end
            elseif k=="precise" or k=="bubble" then
                misc=better(misc,x,p,label,k,rank[k]*250+cost)
            else
                token=better(token,x,p,label,k,rank[k]*250+cost-(tokenObject==x and 1000 or 0))
            end
        end
        if active and now-active.t>12 and not petal then active=nil end
        if active then
            if pending>0 then active.empty=nil else active.empty=active.empty or now end
            if active.empty and (active.total>=3 or now-active.empty>=0.48) then
                active=nil;interlude=now;tokenGoal=nil;tokenObject=nil
            end
        end
        if interlude and not token and not locked and now-interlude>1.2 then clearTurn() end
        local pick
        if active then
            pick=petal
        elseif misc and misc.k=="precise" then pick=misc
        elseif other and not interlude then
            pick=other;active=other.b;active.empty=nil;pending=available
        elseif misc then pick=misc
        elseif token then
            pick=token
            if interlude and (not locked or tokenObject==token.x) then tokenGoal=token.p; tokenObject=token.x end
        end
        if now>=nextUI or count>0 then
            local line=string.format("Petal %d   •   Ô %d/3   •   Bubble %d",active and pending or available,count,bubbles)
            if ui.live.Text~=line then ui.live.Text=line end
            nextUI=now+0.18
        end
        if autoSp and not waiting and now>=nextSp and not active and not misc and not interlude and clear(pos,f.pos) then
            nextSp=now+2
            local before=os.clock()
            placeSprinkler(h,root,f,field)
            if os.clock()-before>0.03 then previous=nil;lastGoal=nil;return end
        end
        if not pick then
            current=nil
            targetLabel.Text=active and "Đang theo dõi Petal cùng cây" or "Di chuyển trong ruộng"
            if waiting then targetLabel.Text="Kiểm tra token vừa chạm" end
            roam(h,pos,f,now,waiting)
            return
        end
        patrol=nil
        local d=dist(pos,pick.p)
        if current~=pick.x or d<best-0.6 then current=pick.x;best=d;progress=now end
        if current~=state.lastPick or now>=(state.pickUI or 0) then
            state.lastPick=current;state.pickUI=now+0.12
            targetLabel.Text=field.."  ·  "..pick.label.."  ·  "..math.floor(d).." stud"
        if checks[pick.x] then targetLabel.Text="Nhặt lại  ·  "..pick.label.."  ·  lần "..checks[pick.x].n end
        end
        if items[pick.x]=="token" then
            if d<=1.15 and math.abs(pos.Y-pick.p.Y)<=4.5 then
                local record=checks[pick.x]
                local n=record and record.n+1 or 1
                local dwell=math.min(0.6,(opt.hold or 0.18)+0.06*(n-1))
                contact={x=pick.x,start=now,duration=dwell,n=n}
                lastGoal=nil
                h:MoveTo(pos)
                targetLabel.Text=string.format("Giữ token  ·  %s  ·  %.2f s",pick.label,dwell)
            else
                go(h,pick.p,now)
            end
        else
            travel(h,pos,pick.p,f,now)
        end
    end
end

setupNavigation()
-- Travel only. Field collection keeps its own movement controller.
local function setupAirRoutes()
    local nextTrip={}
    local function horizontal(v) return Vector3.new(v.X,0,v.Z) end
    local function selectRoute(p,dest,name)
        local rise=dest.Y-p.Y
        local range=horizontal(dest-p).Magnitude
        if range<45 or range>1100 then return nil end
        if rise<=-32 then return "Glide" end
        if name=="Hive" or rise<24 then return nil end
        local toys=workspace:FindFirstChild("Toys")
        if not toys then return nil end
        local best,platform,score=nil,nil,math.huge
        for _,color in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
            local toy=toys:FindFirstChild(color)
            local pad=toy and toy:FindFirstChild("Platform")
            if not pad or not pad:IsA("BasePart") then continue end
            local walk=horizontal(pad.Position-p).Magnitude
            local climb=pad.Position.Y-p.Y
            if climb>22 or climb< -32 or walk>330 then continue end
            local across=horizontal(dest-pad.Position).Magnitude
            local cost=walk+math.abs(climb)*2+across*0.18
            if name=="Mountain Top Field" and color=="Red Cannon" then cost-=80 end
            if cost<score and (walk<range or rise>70) then
                best,platform,score=color,pad,cost
            end
        end
        return best,platform
    end
    local function approach(h,r,pad,stop)
        local pos=pad.Position
        local points={}
        local ok,path=pcall(function()
            local path=game:GetService("PathfindingService"):CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=12})
            path:ComputeAsync(r.Position,pos)
            return path
        end)
        if ok and path.Status==Enum.PathStatus.Success then points=path:GetWaypoints() end
        local deadline=os.clock()+math.clamp((pos-r.Position).Magnitude/25+4,5,18)
        for i=2,#points+1 do
            if stop() or not pad.Parent then return false end
            local wp=points[i]
            local target=wp and wp.Position or pos
            if wp and wp.Action==Enum.PathWaypointAction.Jump then h.Jump=true end
            h:MoveTo(target)
            local start=os.clock()
            while horizontal(target-r.Position).Magnitude>(wp and 5 or 3) or math.abs(target.Y-r.Position.Y)>7 do
                if stop() or os.clock()>deadline or os.clock()-start>7 then return false end
                if #points==0 and target.Y>r.Position.Y+2 and h.FloorMaterial~=Enum.Material.Air then h.Jump=true end
                task.wait(0.04)
            end
        end
        h:Move(Vector3.zero)
        task.wait(0.15)
        return not stop() and pad.Parent and horizontal(pos-r.Position).Magnitude<6 and math.abs(pos.Y-r.Position.Y)<7
    end
    local function fly(h,r,dest,name,cannon,stop)
        local start=os.clock()
        local origin=r.Position
        local airborne,opened=false,false
        local grounded
        if cannon then pressE() else h:Move(horizontal(dest-origin).Unit,false);h.Jump=true end
        while not stop() and os.clock()-start<32 do
            local elapsed=os.clock()-start
            local p,v=r.Position,r.AssemblyLinearVelocity
            local delta=horizontal(dest-p)
            local air=h.FloorMaterial==Enum.Material.Air
            if air and (not cannon or p.Y-origin.Y>7 or v.Y>30) then airborne=true end
            if not airborne and elapsed>(cannon and 2.4 or 0.9) then break end
            if airborne and not air then
                grounded=grounded or os.clock()
                if os.clock()-grounded>0.12 then break end
            else grounded=nil end
            if airborne and air then
                local height=p.Y-dest.Y
                local speed=horizontal(v)
                local falling=v.Y< -1
                local time=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,height)))/workspace.Gravity
                local miss=(delta-speed*time).Magnitude
                local coast=cannon and height>0 and miss<27 and delta.Magnitude>12
                if not opened and falling and height>6 and not coast and not UIS:GetFocusedTextBox() then
                    opened=true
                    VIM:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
                    task.wait(0.055)
                    VIM:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
                    targetLabel.Text="Dù • "..name
                end
                if opened or not cannon then
                    local aim=delta-speed*0.14
                    h:Move(aim.Magnitude>2 and aim.Unit or Vector3.zero,false)
                end
            end
            task.wait(0.03)
        end
        if h.Parent then h:Move(Vector3.zero,false) end
        return airborne
    end
    function state.airTravel(h,r,dest,name,interrupt)
        if not opt.air or os.clock()<(nextTrip[name] or 0) then return end
        local function stop()
            return not state.scriptEnabled or not opt.air or not state.autoFarm or not r.Parent
                or h.Health<=0 or player.Character~=r.Parent or interrupt()
        end
        if stop() or UIS:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
        local mode,pad=selectRoute(r.Position,dest,name)
        if not mode then return end
        nextTrip[name]=os.clock()+25
        local ok,launched=pcall(function()
            targetLabel.Text=pad and ("Đến "..mode) or ("Bay về "..name)
            if pad and not approach(h,r,pad,stop) then return false end
            if stop() or UIS:GetFocusedTextBox() then return false end
            return fly(h,r,dest,name,pad~=nil,stop)
        end)
        nextTrip[name]=os.clock()+15
        if not ok then warn("Cannon / Glider",launched) end
        if not stop() and (not ok or not launched) then targetLabel.Text="Chuyển sang đường bộ" end
    end
end
setupAirRoutes()

-- ================= AUTO FARM LOOP =================
-- BUG FIX: capFull block chạy trong task.spawn riêng để không bị
-- "continue" của vòng lặp chính bỏ qua khi đang giữa hành trình về hive
local function hiveAmount(dest)
    local all=workspace:FindFirstChild("Balloons")
    local folder=all and all:FindFirstChild("HiveBalloons")
    if not folder then return nil end
    local sum,unresolved=0,false
    for _,b in ipairs(folder:GetChildren()) do
        local root=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
        if not root then unresolved=true; continue end
        local delta=root.Position-dest
        -- Adjacent hive lanes in this map are 36.6 studs apart.
        if math.abs(delta.X)>14 or math.abs(delta.Z)>28 then continue end
        local label=b
        for _,name in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
            label=label:FindFirstChild(name)
            if not label then return nil end
        end
        local raw=label.Text:gsub("<.->",""):match("^[^/]+") or ""
        local digits=raw:match("[%d%.,]+")
        if not digits then return nil end
        local amount=tonumber((digits:gsub("%D","")))
        if not amount then return nil end
        sum+=amount
    end
    if unresolved and sum==0 then return nil end
    return sum
end

local function doneConverting(pollen,enabled,amount,now,since)
    if pollen>0 then return false,nil end
    if not enabled then return true,nil end
    if amount~=0 then return false,nil end
    since=since or now
    return now-since>=3,since
end
local function hivePrompt()
    local pg=player:FindFirstChildOfClass("PlayerGui")
    local screen=pg and pg:FindFirstChild("ScreenGui")
    local button=screen and screen:FindFirstChild("ActivateButton")
    local box=button and button:FindFirstChild("TextBox")
    if not box or not button.Visible then return nil end
    local text=box.Text:lower()
    if text:find("stop making honey",1,true) then return "running" end
    if text:find("make honey",1,true) then return "start" end
end

local returningToHive = false
local trip=0
local hiveChecked = false

local function toggleFarm()
	state.autoFarm = not state.autoFarm
    trip+=1
    nav.reset()
    if not state.autoFarm then
        local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if h then h:Move(Vector3.zero) end
        ui.live.Text="Chờ Auto Farm"
    end
	if state.autoFarm then
		hiveChecked = false  -- cho phép check lại khi bật
	end
	updateFarmStatus(state.autoFarm)
end

task.spawn(function()
    while state.scriptEnabled do
        task.wait(state.autoFarm and (returningToHive and 0.15 or 0.025) or (opt.standalone and (opt.red or opt.mobs) and 0.08 or 0.3))
        if not state.scriptEnabled then break end
        if not state.autoFarm then
            if opt.standalone and (opt.red or opt.mobs) and not returningToHive then
                local c=player.Character
                local h=c and c:FindFirstChildOfClass("Humanoid")
                local r=c and c:FindFirstChild("HumanoidRootPart")
                if h and r and h.Health>0 and not UIS:GetFocusedTextBox() then
                    local _,f=getAnyCurrentField(r)
                    if not nav.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
                end
            end
            continue
        end
		local char = player.Character
		if not char then continue end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChild("Humanoid")
		if not hrp or not hum or hum.Health <= 0 then continue end

		-- Chỉ claim hive 1 lần duy nhất khi bật autoFarm
		if not hiveChecked then
			hiveChecked = true
			claimHive(hum, hrp)
		end

		-- ===== FULL POLLEN -> VỀ HIVE =====
		if capFull then
			if returningToHive then continue end
			returningToHive = true
            local ticket=trip

			task.spawn(function()
				local ok, err = pcall(function()
					local c2 = player.Character
					local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
					local hum2 = c2 and c2:FindFirstChild("Humanoid")
					if not h2 or not hum2 or hum2.Health <= 0 then return end

					local spawnPos = player:FindFirstChild("SpawnPos")
					if not spawnPos or (spawnPos.Value.Position - UNSET_POS).Magnitude < 1 then
						claimHive(hum2, h2)
						spawnPos = player:FindFirstChild("SpawnPos")
						if not spawnPos or (spawnPos.Value.Position - UNSET_POS).Magnitude < 1 then
							targetLabel.Text = "⚠️ Chưa nhận được hive"
							task.wait(1.5)
							return
						end
					end

					local dest = spawnPos.Value.Position
					local function stopReturn()
						local c = player.Character
						local hum = c and c:FindFirstChild("Humanoid")
						return ticket~=trip or not state.autoFarm or not state.scriptEnabled or (not capFull and not opt.balloon) or c~=c2 or not hum or hum.Health <= 0
					end

					local function buildHivePath()
						local c = player.Character
						local h = c and c:FindFirstChild("HumanoidRootPart")
						if not h then return {} end
						if (h.Position - dest).Magnitude <= 50 then return {} end
						local curFieldName = getAnyCurrentField(h) or (#selectedFields > 0 and selectedFields[1] or nil)
						return curFieldName and getPathToHive(curFieldName, h.Position) or {}
					end

					-- ① Di chuyển về hive theo waypoint (dừng sớm nếu tắt farm, chết hoặc hết đầy phấn)
					state.airTravel(hum2,h2,dest,"Hive",stopReturn)
                    if stopReturn() then return end
                    moveThroughPath(hum2, h2, buildHivePath(), dest, "🍯 Full → về hive", stopReturn)
					if stopReturn() then return end

					-- ② Áp sát hive (< 8 studs), nhảy mỗi 0.8s nếu bị kẹt
					local HIVE_DIST = 8
					targetLabel.Text = "🍯 Đang tiến đến hive..."
					local stuckTimer, totalWait = 0, 0
					local lastPos = h2.Position

					while task.wait(0.1) do
						if stopReturn() then break end
						local c3 = player.Character
						local h3 = c3 and c3:FindFirstChild("HumanoidRootPart")
						local hum3 = c3 and c3:FindFirstChild("Humanoid")
						if not h3 or not hum3 or hum3.Health <= 0 then return end

						if (h3.Position - dest).Magnitude <= HIVE_DIST then
							hum3:MoveTo(h3.Position)
							break
						end

						hum3:MoveTo(dest)
						totalWait += 0.1
						if (h3.Position - lastPos).Magnitude < 0.5 then
							stuckTimer += 0.1
							if stuckTimer >= 0.8 then
								hum3.Jump = true
								stuckTimer = 0
							end
						else
							stuckTimer = 0
						end
						lastPos = h3.Position

						if totalWait >= 15 then
							targetLabel.Text = "⚠️ Không tiếp cận được hive, thử lại..."
							task.wait(1)
							return
						end
					end

					if stopReturn() then return end

					-- ③ Bấm E 1 lần rồi theo dõi Pollen giảm thay vì spam E
					local INITIAL_WAIT  = 8 -- thời gian chờ ong bay từ field về tổ lần đầu
					local STALL_TIMEOUT = 6 -- thời gian chờ tối đa nếu pollen ngừng giảm
					local MAX_RETRY     = 3

					local lastPollen = pollenVal.Value
					local stallTimer = 0
					local waitLimit  = INITIAL_WAIT
					local retries    = 0

					targetLabel.Text = "Đang nộp phấn..."
                    task.wait(0.25)
                    if stopReturn() then return end
                    if hivePrompt()~="running" then pressE() end
                    local emptySince,previous
                    local lastPress=os.clock()
                    while task.wait(0.25) do
                        if ticket~=trip or not state.scriptEnabled or not state.autoFarm or player.Character~=c2
                            or not h2.Parent or hum2.Health<=0 then return end
                        if (h2.Position-dest).Magnitude>HIVE_DIST+2 then
                            emptySince=nil
                            hum2:MoveTo(dest)
                            targetLabel.Text="Quay lại tổ để nộp tiếp"
                            continue
                        end
                        local now=os.clock()
                        local pollen=pollenVal.Value
                        local amount
                        if opt.balloon then amount=hiveAmount(dest) end
                        local done
                        done,emptySince=doneConverting(pollen,opt.balloon,amount,now,emptySince)
                        if done then
                            capFull=false
                            targetLabel.Text="Đã nộp xong • Quay lại ruộng"
                            break
                        end
                        local progress=pollen<lastPollen or (amount and previous and amount<previous)
                        lastPollen,previous=pollen,amount
                        if progress then
                            stallTimer=0; retries=0; waitLimit=STALL_TIMEOUT
                        else
                            stallTimer+=0.25
                        end
                        local label="Phấn "..math.floor(pollen)
                        if opt.balloon then
                            label..="  •  Balloon "..(amount and tostring(amount) or "chưa đọc được")
                            if emptySince then label..="  •  Xác nhận hết" end
                        end
                        targetLabel.Text=label
                        if not emptySince and stallTimer>=waitLimit and now-lastPress>=8 then
                            local prompt=hivePrompt()
                            if prompt=="start" or (pollen>0 and prompt==nil and retries<MAX_RETRY) then
                                pressE(); lastPress=now; retries+=1; stallTimer=0
                            elseif prompt~="running" then
                                targetLabel.Text=label.."  •  Kiểm tra nút E"
                            end
                        end
                    end

				end)

				if not ok then
					warn("❌ Lỗi khi nộp phấn:", err)
				end
				returningToHive = false
			end)

			continue
		end

		if returningToHive then continue end

		-- ===== CHƯA CHỌN FIELD =====
		if #selectedFields == 0 then
			targetLabel.Text = "Chưa chọn field nào"
			hum:MoveTo(hrp.Position)
			continue
		end

		if selectedFields[1] ~= lastSelectedField then
			lastSelectedField = selectedFields[1]
            nav.reset()
			table.clear(sprinklerRetryAt)
			table.clear(sprinklerAttempts)
		end

		local fieldName, fieldData = getCurrentField(hrp)

		if not fieldName then
			local targetFieldName, targetFieldData = getSelectedFieldData()
			if not targetFieldName then
				targetLabel.Text = "Không tìm thấy field"
				continue
			end

			if isInField(hrp.Position, targetFieldData) then continue end

			local destPos   = targetFieldData.pos
			local interrupt = function() return not state.autoFarm or capFull or selectedFields[1]~=targetFieldName end
			state.airTravel(hum,hrp,destPos,targetFieldName,interrupt)
            if interrupt() or not hrp.Parent or hum.Health<=0 then continue end
            if isInField(hrp.Position,targetFieldData) then nav.reset();continue end
            local path      = nil

			-- Ưu tiên dùng field-to-field path nếu đang đứng trong field khác
			local fromField = getAnyCurrentField(hrp)
			if fromField and fromField ~= targetFieldName then
				path = getFieldToFieldPath(fromField, targetFieldName, hrp.Position)
			end

			-- Fallback: dùng FIELD_PATHS từ spawn, bắt đầu từ waypoint gần nhất
			if not path then
				path = getPathToField(targetFieldName, hrp.Position)
			end

			moveThroughPath(hum, hrp, path, destPos,
				"→ Đến field: " .. targetFieldName, interrupt)
			continue
		end
        nav.step(hum,hrp,fieldData,fieldName)
	end
end)

toggleFarmBtn.MouseButton1Click:Connect(toggleFarm)
state.connect(UIS.InputBegan,function(i, gp)
	if state.scriptEnabled and not gp and i.KeyCode == Enum.KeyCode.T then toggleFarm() end
end)

local SETTINGS_FILE="bss_field_v2.json"
local function saveSettings()
    if not writefile then return false end
    local data={version=2,walkSpeed=state.walkSpeed,jumpPower=state.jumpPower,
        khoangcachpart=state.khoangcachpart,autoSp=autoSp,autoDig=state.digEnabled,
        selectedField=selectedFields[1],discovered=table.clone(catalog.extra),tokenPriority={},misc=table.clone(opt),panel=state.farmPanel}
    for _,t in ipairs(ALL_TOKENS) do data.tokenPriority[t.id]=t.priority end
    local ok,err=pcall(function()
        local raw=HttpService:JSONEncode(data)
        if raw==state.savedRaw then return end
        writefile(SETTINGS_FILE,raw)
        state.savedRaw=raw
    end)
    if not ok then warn(err) end
    return ok
end
local function loadSettings()
    if not readfile or not isfile then return nil end
    local ok,data=pcall(function()
        local path=isfile(SETTINGS_FILE) and SETTINGS_FILE or "bss_settings.json"
        if isfile(path) then return HttpService:JSONDecode(readfile(path)) end
    end)
    if ok and type(data)=="table" then return data end
end
local function applySettings(data)
    if not data then return false end
    local function num(x,old,max)
        return type(x)=="number" and math.clamp(x,1,max) or old
    end
    state.walkSpeed=num(data.walkSpeed,state.walkSpeed,CONFIG.maxWalkSpeed)
    state.jumpPower=num(data.jumpPower,state.jumpPower,CONFIG.maxJumpPower)
    state.khoangcachpart=num(data.khoangcachpart,state.khoangcachpart,50)
    wsBox.Text=tostring(state.walkSpeed); jpBox.Text=tostring(state.jumpPower); kcBox.Text=tostring(state.khoangcachpart)
    local hum=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.UseJumpPower=true; hum.JumpPower=state.jumpPower; hum.WalkSpeed=state.walkSpeed end
    local misc=type(data.misc)=="table" and data.misc or {}
    opt.petalIds={}
    if type(misc.petalIds)=="table" then
        for id,v in pairs(misc.petalIds) do
            if type(id)=="string" and id:match("^%d+$") and v==true then opt.petalIds[id]=true end
        end
    end
    for k,set in pairs(ui.set) do set(misc[k]==true or (k=="air" and misc.air==nil)) end
    for k,commit in pairs(ui.boxes) do commit(misc[k]) end
    setUseSpToggle(data.autoSp==true)
    ui.dig(data.autoDig==true)
    table.clear(selectedFields)
    if FIELDS[data.selectedField] then table.insert(selectedFields,data.selectedField) end
    for name,b in pairs(fieldBtnMap) do b.BackgroundColor3=name==selectedFields[1] and COL_ON or COL_OFF end
    updateFieldTabLabel()
    if type(data.discovered)=="table" then
        for id,name in pairs(data.discovered) do
            if type(name)=="string" and #name<=32 then catalog.insert(id,name,false,true) end
        end
    end
    if type(data.tokenPriority)=="table" then
        for _,b in ipairs(tokenScroll:GetChildren()) do
            if not b:IsA("TextButton") then continue end
            local t=ALL_TOKENS[b.LayoutOrder]
            if t and type(data.tokenPriority[t.id])=="boolean" then
                t.priority=data.tokenPriority[t.id]
                tokenPriorityMap[t.id]=t.priority or nil
                b.BackgroundColor3=t.priority and COL_ON or COL_OFF
            end
        end
    end
    catalog.refresh()
    setFarmPanel(data.panel=="token" and "token" or "field")
    nav.reset()
    return true
end
do
    local u=UDim2.fromOffset
    caption(settingTab,18,10,460,24,"CẤU HÌNH  /  LƯU TRÊN MÁY",true)
    caption(settingTab,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
    local _,stand=makeBoolBtn(settingTab,u(435,225),u(40,20),false,function(v) opt.standalone=v end)
    ui.set.standalone=stand
    local delay=makeBox(settingTab,u(372,38),u(106,28),"0.20")
    ui.boxes.delay=function(v)
        opt.delay=math.clamp(tonumber(v) or opt.delay,0.12,1)
        delay.Text=string.format("%.2f",opt.delay)
    end
    ui.boxes.delay(opt.delay)
    delay.FocusLost:Connect(function() ui.boxes.delay(delay.Text) end)
    caption(settingTab,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
    local _,air=makeBoolBtn(settingTab,u(435,77),u(40,20),true,function(on) opt.air=on end)
    ui.set.air=air
    caption(settingTab,18,104,350,23,"Giữ khi chạm token (giây)    0.08 – 0.50")
    local hold=makeBox(settingTab,u(372,101),u(106,28),"0.18")
    ui.boxes.hold=function(value)
        local n=tonumber((tostring(value or ""):gsub(",",".")))
        opt.hold=math.clamp(n or opt.hold,0.08,0.50)
        hold.Text=string.format("%.2f",opt.hold)
    end
    ui.boxes.hold(opt.hold)
    hold.FocusLost:Connect(function() ui.boxes.hold(hold.Text) end)
    local save=makeBtn(settingTab,u(18,140),u(222,38),"Lưu cấu hình")
    save.BackgroundColor3=COL_ON
    local restore=makeBtn(settingTab,u(254,140),u(224,38),"Áp dụng bản đã lưu")
    local info=caption(settingTab,18,192,466,25,"",true)
    caption(settingTab,18,223,404,22,"Cho phép né khi tắt Auto Farm")
    local function restoreNow()
        local data=loadSettings()
        if data and state.autoFarm then toggleFarm() end
        info.Text=applySettings(data) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
    end
    save.Activated:Connect(function() info.Text=saveSettings() and "Đã lưu cấu hình" or "Không ghi được tệp" end)
    restore.Activated:Connect(restoreNow)
    setActiveTab("farm"); setFarmPanel("field"); updateFarmStatus(false)
    restoreNow()
    task.spawn(function()
        while state.scriptEnabled do
            task.wait(30)
            if state.scriptEnabled and not saveSettings() then info.Text="Tự lưu thất bại" end
        end
    end)
end
minimizeBtn.Activated:Connect(function()
    state.minimized=not state.minimized
    contentFrame.Visible=not state.minimized
    tabRow.Visible=not state.minimized
    minimizeBtn.Text=state.minimized and "+" or "–"
    frame0.Size=UDim2.fromOffset(500,state.minimized and 35 or 335)
end)

-- ================= BUTTON HANDLERS =================
closeBtn.MouseButton1Click:Connect(function()
    state.stopDig()
    saveSettings()
	state.scriptEnabled = false; state.keepWalkSpeed = false; state.autoFarm = false
	local p = workspace:FindFirstChild(PART_NAME); if p then p:Destroy() end
	gui:Destroy()
end)

wsBtn.MouseButton1Click:Connect(function()
	if state.minimized then return end
	local v = tonumber(wsBox.Text); if not v then return end
	state.walkSpeed = math.clamp(v,1,CONFIG.maxWalkSpeed); wsBox.Text = tostring(state.walkSpeed)
	state.keepWalkSpeed = true
	local _, hum = getHumanoid(); hum.WalkSpeed = state.walkSpeed
end)

jpBtn.MouseButton1Click:Connect(function()
	if state.minimized then return end
	local v = tonumber(jpBox.Text); if not v then return end
	state.jumpPower = math.clamp(v,1,CONFIG.maxJumpPower); jpBox.Text = tostring(state.jumpPower)
	local _, hum = getHumanoid(); hum.UseJumpPower = true; hum.JumpPower = state.jumpPower
end)

kcBtn.MouseButton1Click:Connect(function()
	if state.minimized then return end
	local v = tonumber(kcBox.Text); if not v then return end
	state.khoangcachpart = math.clamp(v,1,50); kcBox.Text = tostring(state.khoangcachpart)
	local p = workspace:FindFirstChild(PART_NAME)
	if p then
		local char = player.Character
		local head = char and char:FindFirstChild("Head")
		if head then p.CFrame = head.CFrame * CFrame.new(0,state.khoangcachpart,0) end
	end
end)

locateVicBtn.MouseButton1Click:Connect(function()
	if state.minimized then return end
	local wt = WTsFolder:FindFirstChild("WaitingThorn")
	if wt then
		if wt:FindFirstChild("LocateGui") then removeLocate(wt) else createLocate(wt,"📍 VICIOUS THORN",Color3.fromRGB(255,0,0)) end
		return
	end
	local hasAny = false
	for _, c in ipairs(monsters:GetChildren()) do
		if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then
			local bp = getBeePartFromModel(c); if bp and bp:FindFirstChild("LocateGui") then hasAny = true; break end
		end
	end
	for _, c in ipairs(monsters:GetChildren()) do
		if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then
			local bp = getBeePartFromModel(c); if bp then
				if hasAny then removeLocate(bp)
				else createLocate(bp,"📍 VICIOUS BEE LV."..(string.match(c.Name,"%d+") or "?"),Color3.fromRGB(255,0,0)) end
			end
		end
	end
end)

locateWindyBtn.MouseButton1Click:Connect(function()
	if state.minimized then return end
	local wp = npcBee:FindFirstChild("Windy")
	if not wp or not wp:IsA("BasePart") then return end
	if wp:FindFirstChild("LocateGui") then removeLocate(wp)
	else createLocate(wp,"📍 WINDY LV."..(getWindyInfoFromMonsters() or "?"),Color3.fromRGB(0,150,255)) end
end)

locateStickerBtn.MouseButton1Click:Connect(function()
	if state.minimized then return end
	local stickers = {}
	for _, c in ipairs(sticker:GetChildren()) do if c.Name=="HiddenStickerPart" then table.insert(stickers,c) end end
	if #stickers == 0 then return end
	local hasLoc = false
	for _, sp in ipairs(stickers) do if sp:FindFirstChild("LocateGui") then hasLoc = true; break end end
	for i, sp in ipairs(stickers) do
		if hasLoc then removeLocate(sp) else createLocate(sp,"📍 STICKER #"..i,Color3.fromRGB(255,215,0)) end
	end
end)

stickerTF:GetPropertyChangedSignal("Text"):Connect(function()
	if stickerTF.Text == "0" then
		for _, c in ipairs(sticker:GetChildren()) do if c.Name=="HiddenStickerPart" then removeLocate(c) end end
	end
end)
vicBeeTF:GetPropertyChangedSignal("Text"):Connect(function()
	if vicBeeTF.Text ~= "BẬT" then
		local wt = WTsFolder:FindFirstChild("WaitingThorn"); if wt then removeLocate(wt) end
		for _, c in ipairs(monsters:GetChildren()) do
			if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then
				local bp = getBeePartFromModel(c); if bp then removeLocate(bp) end
			end
		end
	end
end)
windyBeeTF:GetPropertyChangedSignal("Text"):Connect(function()
	if windyBeeTF.Text ~= "BẬT" then
		local wp = npcBee:FindFirstChild("Windy"); if wp and wp:IsA("BasePart") then removeLocate(wp) end
	end
end)

state.connect(player.CharacterAdded,function()
	task.wait(0.1)
    if not state.scriptEnabled then return end
    nav.reset()
	local _, hum = getHumanoid()
	if state.walkSpeed then hum.WalkSpeed = state.walkSpeed end
	if state.jumpPower then hum.UseJumpPower = true; hum.JumpPower = state.jumpPower end
end)

-- ================= PART MANAGEMENT =================
createPartBtn.MouseButton1Click:Connect(function()
	if state.minimized or workspace:FindFirstChild(PART_NAME) then return end
	local char = player.Character or player.CharacterAdded:Wait()
	local head = char:WaitForChild("Head"); local root = char:WaitForChild("HumanoidRootPart")
	local part = Instance.new("Part")
	part.Name = PART_NAME; part.Size = Vector3.new(6,0.5,6)
	part.Material = Enum.Material.Neon; part.Color = Color3.fromRGB(0,255,0)
	part.Anchored = true; part.CanCollide = true
	part.CFrame = head.CFrame * CFrame.new(0,state.khoangcachpart,0)
	part.Parent = workspace
	TweenService:Create(root, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
		CFrame = part.CFrame * CFrame.new(0,3,0)
	}):Play()
end)

deletePartBtn.MouseButton1Click:Connect(function()
	if state.minimized then return end
	local p = workspace:FindFirstChild(PART_NAME); if p then p:Destroy() end
end)
