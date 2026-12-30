local stage,pg,activeGui="Start"
local loading
local function clearLoading()
	if loading then loading:Destroy() loading=nil end
end
local function required(root,name)
	stage=name
	local child=root:FindFirstChild(name) or root:WaitForChild(name,15)
	if not child and pg then
		loading=Instance.new("ScreenGui")
		loading.Name="BeeFieldLoading"
		loading.ResetOnSpawn=false
		loading.DisplayOrder=500
		local label=Instance.new("TextLabel",loading)
		label.Size=UDim2.fromOffset(330,36)
		label.Position=UDim2.fromOffset(12,90)
		label.BackgroundColor3=Color3.fromRGB(17,45,78)
		label.TextColor3=Color3.fromRGB(249,247,247)
		label.Text="BeeField • Đang chờ "..name
		loading.Parent=pg
	end
	if not child then child=root:WaitForChild(name,75) end
	clearLoading()
	if not child then error("Thiếu "..name.." sau 90 giây",0) end
	return child
end
local function optional(root,name)
	local folder=root:FindFirstChild(name)
	if folder then return folder end
	warn("BeeField: missing "..name)
	return Instance.new("Folder")
end
local function start()
local Players    = game:GetService("Players")
local UIS        = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local VIM
pcall(function() VIM=game:GetService("VirtualInputManager") end)
local player=Players.LocalPlayer
stage="LocalPlayer"
if not player then
	local deadline=os.clock()+60
	repeat
		task.wait(0.1)
		player=Players.LocalPlayer
	until player or os.clock()>=deadline
	if not player then error("LocalPlayer unavailable",0) end
end
pg=required(player,"PlayerGui")
local previousError=pg:FindFirstChild("BeeFieldError")
if previousError and previousError:GetAttribute("BeeFieldManaged")==true then previousError:Destroy() end
local PART_NAME = "HeadPlatform_" .. player.UserId
local CONFIG = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local COL_ON  = Color3.fromRGB(63,114,175)
local COL_OFF = Color3.fromRGB(26,65,107)
local COL_TOKEN_ACTIVE = Color3.fromRGB(63,114,175)
local COL_FIELD_ACTIVE = Color3.fromRGB(63,114,175)
local state = {
	scriptEnabled = true,
	walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
	minimized = false,
	autoFarm = false, activeTab = "main", farmPanel = "token",
}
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
local CollectedFolder = required(workspace,"Collectibles")
local particlesRoot = required(workspace,"Particles")
local npcBee = optional(workspace,"NPCBees")
local sticker = optional(workspace,"HiddenStickers")
local WTsFolder = optional(particlesRoot,"WTs")
local monsters = optional(workspace,"Monsters")
local coreStats = required(player,"CoreStats")
local pollenVal = required(coreStats,"Pollen")
local capacityVal = required(coreStats,"Capacity")
stage="UI"
do
    local zones=workspace:FindFirstChild("FlowerZones")
    if zones then
        for name,data in pairs(FIELDS) do
            local zone=zones:FindFirstChild(name)
            if zone and zone:IsA("BasePart") then
                data.zone=zone
                data.pos=zone.Position
            end
        end
    end
end
local function isInField(pos, field)
	if not field then return false end
	if field.zone and field.zone.Parent then
        local zone=field.zone
        local p=zone.CFrame:PointToObjectSpace(pos)
        return math.abs(p.X)<=zone.Size.X/2 and math.abs(p.Z)<=zone.Size.Z/2 and math.abs(p.Y)<15
    end
    if math.abs(pos.Y-field.pos.Y)>=15 then return false end
    local xDist = math.abs(pos.X - field.pos.X)
	local zDist = math.abs(pos.Z - field.pos.Z)
	return xDist <= field.sizeX / 2 and zDist <= field.sizeZ / 2
end
local function getCurrentField(hrp)
	local pos = hrp.Position
	for name, data in pairs(FIELDS) do
		if isInField(pos, data) then return name, data end
	end
	return nil, nil
end
local function getAnyCurrentField(hrp)
	local n, _ = getCurrentField(hrp)
	return n
end
local function isInHive(pos)
	local hivePlatforms = workspace:WaitForChild("HivePlatforms")
	for _, platform in ipairs(hivePlatforms) do
		if platform:IsA("Part") then
			local size = platform.Size
			local pPos = platform.Position
			local xDist = math.abs(pos.X - pPos.X)
			local zDist = math.abs(pos.Z - pPos.Z)
			local yDist = math.abs(pos.Y - pPos.Y)
			if xDist <= size.X/2 and zDist <= size.Z/2 and yDist <= size.Y/2 + 10 then
				return true
			end
		end
	end
	return false
end
local SPRINKLER_POSITIONS = {
	["Sunflower Field"]   = Vector3.new(-212.69, 4.49, 182.31),
	["Dandelion Field"]   = Vector3.new(-117.69, 4.49, 225.31),
	["Mushroom Field"]    = Vector3.new(-14.69, 4.49, 301.31),
	["Blue Flower Field"] = Vector3.new(88.31, 4.49, 88.31),
	["Clover Field"]      = Vector3.new(-41.69, 33.49, 189.81),
	["Spider Field"]      = Vector3.new(-73.69, 20.49, 21.31),
	["Strawberry Field"]  = Vector3.new(-180.69, 20.49, -0.69),
	["Bamboo Field"]      = Vector3.new(99.81, 20.49, -1.69),
	["Pineapple Patch"]   = Vector3.new(265.31, 68.49, -193.19),
	["Stump Field"]       = Vector3.new(310.81, 96.49, -144.69),
	["Cactus Field"]      = Vector3.new(-201.69, 68.49, -104.69),
	["Pumpkin Patch"]     = Vector3.new(-191.69, 68.49, -193.19),
	["Pine Tree Forest"]  = Vector3.new(-313.69, 68.49, -145.19),
	["Rose Field"]        = Vector3.new(-317.69, 20.49, 124.31),
	["Mountain Top Field"]= Vector3.new(71.31, 176.49, -190.69),
	["Coconut Field"]     = Vector3.new(-151.69, 72.49, 541.31),
	["Pepper Patch"]      = Vector3.new(-491.69, 124.49, 515.31),
	["Ant Field"]         = Vector3.new(149.81, 32.99, 499.31),
}
local DISPENSERS = { "Strawberry Dispenser", "Blueberry Dispenser", "Treat Dispenser", "Coconut Dispenser", "Royal Jelly Dispenser", "Honey Dispenser", "Glue Dispenser" }
local function applyStyle(e)
	e.BackgroundColor3 = Color3.fromRGB(26,65,107); e.BorderSizePixel = 0
	e.Font = Enum.Font.Gotham; e.TextColor3 = Color3.fromRGB(249,247,247); e.TextSize = 14
end
local function createUICorner(e, r)
	local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function makeBoolBtn(parent, pos, size, defaultValue, onChange)
	local container = Instance.new("Frame")
	container.Size = size
	container.Position = pos
	container.BackgroundTransparency = 1
	container.Parent = parent
	local track = Instance.new("Frame")
	track.Size = UDim2.new(1, 0, 1, 0)
	track.BackgroundColor3 = Color3.fromRGB(52,94,142)
	track.BorderSizePixel = 0
	track.Parent = container
	createUICorner(track, 999)
	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(1, -4, 1, -4)
	knob.BackgroundColor3 = Color3.fromRGB(249,247,247)
	knob.BorderSizePixel = 0
	knob.AnchorPoint = Vector2.new(0, 0.5)
	knob.Parent = track
	createUICorner(knob, 999)
	local arc = Instance.new("UIAspectRatioConstraint", knob)
	arc.AspectRatio = 1
	arc.AspectType = Enum.AspectType.ScaleWithParentSize
	arc.DominantAxis = Enum.DominantAxis.Height
	local value = defaultValue or false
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
		local trackColor = on and Color3.fromRGB(63,114,175) or Color3.fromRGB(52,94,142)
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
	b.PlaceholderColor3 = Color3.fromRGB(219,226,239)
	b.PlaceholderText = ph
	b.ClearTextOnFocus = false
	b.Text = ""
	applyStyle(b); return b
end
local function makeLabel(parent, pos, size, text)
	local l = Instance.new("TextLabel", parent)
	l.Position, l.Size, l.Text = pos, size, text
	l.TextColor3 = Color3.fromRGB(249,247,247)
	l.BackgroundColor3 = Color3.fromRGB(26,65,107)
	l.Font = Enum.Font.GothamBold
	l.TextSize = 14
	l.TextXAlignment = Enum.TextXAlignment.Center
	applyStyle(l); return l
end
local function makeBeeFrame(parent, beeName)
    local u,c=UDim2.fromOffset,Color3.fromRGB
    local frame=Instance.new("Frame",parent)
    frame.Size=u(218,76)
    frame.BackgroundColor3=c(21,55,94)
    frame.BorderSizePixel=0
    createUICorner(frame,10)
    local accent=c(249,247,247)
    local function label(x,y,w,h,title,size,color)
        local l=Instance.new("TextLabel",frame)
        l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
        l.Text=title;l.TextColor3=color;l.TextSize=size;l.Font=Enum.Font.GothamMedium
        l.TextXAlignment=Enum.TextXAlignment.Left
        return l
    end
    label(13,6,130,28,beeName,15,accent)
    local status=label(142,10,64,21,"",11,c(249,247,247))
    status.TextXAlignment=Enum.TextXAlignment.Center
    status.BackgroundTransparency=0
    createUICorner(status,7)
    label(13,38,90,28,"Locate",13,c(219,226,239))
    local track=Instance.new("TextButton",frame)
    track.Size=u(48,24);track.Position=u(158,40)
    track.Text="";track.AutoButtonColor=false;track.BackgroundColor3=c(52,94,142)
    createUICorner(track,12)
    local knob=Instance.new("Frame",track)
    knob.Name="Thumb";knob.Size=u(18,18);knob.Position=u(3,3)
    knob.BackgroundColor3=c(249,247,247);knob.BorderSizePixel=0
    createUICorner(knob,9)
    return frame,status,track
end
local gui = Instance.new("ScreenGui", pg)
activeGui=gui
gui.Name = "PlayerControlUI"; gui.ResetOnSpawn = false
do
	local listeners,markers={},{}
	state.markers=markers
	function state.connect(event,callback)
		table.insert(listeners,event:Connect(callback))
	end
	local function shutdown()
		if state.closed then return end
		state.closed=true;state.autoFarm=false;state.scriptEnabled=false
        if state.releaseMovement then state.releaseMovement() end
		if state.stopDig then state.stopDig() end
		for _,c in ipairs(listeners) do c:Disconnect() end
		table.clear(listeners)
        for _,record in pairs(markers) do
            record.ind:Destroy()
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
frame0.Size = UDim2.fromOffset(500,35)
frame0.Position = UDim2.fromScale(0.2, 0.075)
frame0.BackgroundTransparency = 1
local title = Instance.new("TextLabel", frame0)
title.Size = UDim2.new(1,0,0,35); title.Position = UDim2.new(0,0,0,0)
title.BackgroundColor3 = Color3.fromRGB(21,55,94)
title.Text = "fnnguyen's Script - Bee Swarm Simulator  ·  Navy 54"
title.TextColor3 = Color3.fromRGB(249,247,247); title.Font = Enum.Font.GothamBold
title.TextSize = 16; title.TextTransparency = 0.2
title.TextXAlignment = Enum.TextXAlignment.Left
createUICorner(title)
local closeBtn = makeBtn(title, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
closeBtn.BackgroundColor3 = Color3.fromRGB(17,45,78); closeBtn.Font = Enum.Font.GothamBold; closeBtn.TextColor3=Color3.fromRGB(255,141,151)
local minimizeBtn = makeBtn(title, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
minimizeBtn.BackgroundColor3 = Color3.fromRGB(17,45,78); minimizeBtn.Font = Enum.Font.GothamBold; minimizeBtn.TextColor3=Color3.fromRGB(255,210,104)
-- Fixed layout below the draggable title. Only visibility changes on toggle.
state.body=Instance.new("Frame",frame0)
state.body.Name="WindowBody"
state.body.Position=UDim2.fromOffset(0,35)
state.body.Size=UDim2.fromOffset(500,300)
state.body.BackgroundTransparency=1
local tabRow = Instance.new("Frame", state.body)
tabRow.Size = UDim2.new(1,0,0,30); tabRow.Position = UDim2.fromOffset(0,0)
tabRow.BackgroundColor3 = Color3.fromRGB(21,55,94); tabRow.BorderSizePixel = 0
local tabMainBtn = Instance.new("TextButton", tabRow)
tabMainBtn.Size = UDim2.new(0.25,0,1,0); tabMainBtn.Position = UDim2.new(0,0,0,0)
tabMainBtn.Text = "⚙ Main"; tabMainBtn.Font = Enum.Font.GothamBold
tabMainBtn.TextSize = 13; tabMainBtn.TextColor3 = Color3.fromRGB(249,247,247)
tabMainBtn.BackgroundColor3 = Color3.fromRGB(63,114,175); tabMainBtn.BorderSizePixel = 0
local tabFarmBtn = Instance.new("TextButton", tabRow)
tabFarmBtn.Size = UDim2.new(0.25,0,1,0); tabFarmBtn.Position = UDim2.new(0.25,0,0,0)
tabFarmBtn.Text = "🍯 Farm"; tabFarmBtn.Font = Enum.Font.GothamBold
tabFarmBtn.TextSize = 13; tabFarmBtn.TextColor3 = Color3.fromRGB(249,247,247)
tabFarmBtn.BackgroundColor3 = Color3.fromRGB(17,45,78); tabFarmBtn.BorderSizePixel = 0
local tabMiscBtn = Instance.new("TextButton", tabRow)
tabMiscBtn.Size = UDim2.new(0.25,0,1,0); tabMiscBtn.Position = UDim2.new(0.5,0,0,0)
tabMiscBtn.Text = "Misc"; tabMiscBtn.Font = Enum.Font.GothamBold
tabMiscBtn.TextSize = 13; tabMiscBtn.TextColor3 = Color3.fromRGB(249,247,247)
tabMiscBtn.BackgroundColor3 = Color3.fromRGB(17,45,78); tabMiscBtn.BorderSizePixel = 0
local tabSettingBtn = Instance.new("TextButton", tabRow)
tabSettingBtn.Size = UDim2.new(0.25,0,1,0); tabSettingBtn.Position = UDim2.new(0.75,0,0,0)
tabSettingBtn.Text = "Setting"; tabSettingBtn.Font = Enum.Font.GothamBold
tabSettingBtn.TextSize = 13; tabSettingBtn.TextColor3 = Color3.fromRGB(249,247,247)
tabSettingBtn.BackgroundColor3 = Color3.fromRGB(17,45,78); tabSettingBtn.BorderSizePixel = 0
local contentFrame = Instance.new("Frame", state.body)
contentFrame.Size = UDim2.new(1,0,0,270); contentFrame.Position = UDim2.fromOffset(0,30)
contentFrame.BackgroundColor3 = Color3.fromRGB(17,45,78); contentFrame.BorderSizePixel = 0
contentFrame.BackgroundTransparency = 0; createUICorner(contentFrame)
local mainTab = Instance.new("Frame", contentFrame)
mainTab.Size=UDim2.fromScale(1,1);mainTab.BackgroundTransparency=1;mainTab.Visible=true
do
    local u=UDim2.fromOffset
    for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
        local card=Instance.new("Frame",mainTab)
        card.Size=u(246,v[2]);card.Position=u(12,v[1])
        card.BorderSizePixel=0;card.BackgroundColor3=Color3.fromRGB(21,55,94)
        createUICorner(card,10)
        local title=makeLabel(card,u(12,6),u(214,23),v[3])
        title.BackgroundTransparency=1;title.TextXAlignment=Enum.TextXAlignment.Left
        title.TextColor3=Color3.fromRGB(249,247,247);title.TextSize=14
    end
end
local beeContainer = Instance.new("Frame", mainTab)
beeContainer.Name = "BeeContainer"
beeContainer.Position=UDim2.fromOffset(270,12);beeContainer.Size=UDim2.fromOffset(218,246)
beeContainer.BackgroundTransparency = 1
local beeList = Instance.new("UIListLayout", beeContainer)
beeList.Padding=UDim.new(0,9);beeList.HorizontalAlignment=Enum.HorizontalAlignment.Center
beeList.SortOrder = Enum.SortOrder.LayoutOrder
local wsBox  = makeBox(mainTab, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local wsBtn  = makeBtn(mainTab, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local jpBox  = makeBox(mainTab, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local jpBtn  = makeBtn(mainTab, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
    local current,base,last,mode={},{},{},nil
    local function release(key)
        if last[key]~=nil and current.Parent and current[key]==last[key] then
            current[key]=base[key]
        end
        if key=="JumpPower" and mode~=nil then
            if current.Parent and current.UseJumpPower then current.UseJumpPower=mode end
            mode=nil
        end
        last[key],base[key]=nil,nil
    end
    function state.releaseMovement()
        release("WalkSpeed")
        release("JumpPower")
    end
    local function update(key,enabled,value,force)
        if not enabled then release(key);return end
        if key=="JumpPower" then
            if mode==nil then mode=current.UseJumpPower end
            if not current.UseJumpPower then current.UseJumpPower=true end
        end
        local actual=current[key]
        if actual~=last[key] then base[key]=actual;last[key]=nil end
        if force or actual<value then
            current[key]=value
            last[key]=current[key]
        end
    end
    function state.syncMovement(force)
        if not state.movementReady or not state.scriptEnabled then return end
        local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if not h then return end
        if h~=current then
            state.releaseMovement()
            current=h
        end
        local enabled=state.speedOn
        if enabled and state.outsideOnly then
            local root=player.Character:FindFirstChild("HumanoidRootPart")
            enabled=root~=nil and getCurrentField(root)==nil
        end
        update("WalkSpeed",enabled,state.walkSpeed,force=="WalkSpeed")
        update("JumpPower",state.jumpOn,state.jumpPower,force=="JumpPower")
    end
    local u=UDim2.fromOffset
    local function row(y,label,box,btn,key)
        local l=makeLabel(mainTab,u(22,y),u(53,35),label)
        l.BackgroundTransparency=1;l.TextSize=13
        box.Position=u(77,y);box.Size=u(70,35)
        btn.Position=u(151,y);btn.Size=u(48,35)
        local _,set=makeBoolBtn(mainTab,u(205,y+7),u(40,20),true,function(on)
            state[key]=on
            state.syncMovement()
        end)
        return set
    end
    state.speedOn,state.jumpOn=true,true
    state.setSpeed=row(46,"Speed",wsBox,wsBtn,"speedOn")
    state.setJump=row(88,"Jump",jpBox,jpBtn,"jumpOn")
    wsBox.Text=tostring(state.walkSpeed)
    jpBox.Text=tostring(state.jumpPower)
end

makeLabel(mainTab,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local kcBox=makeBox(mainTab,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
kcBox.Text=tostring(state.khoangcachpart)
local kcBtn=makeBtn(mainTab,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local createPartBtn=makeBtn(mainTab,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local deletePartBtn=makeBtn(mainTab,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({wsBox,jpBox,kcBox,wsBtn,jpBtn,kcBtn,createPartBtn,deletePartBtn}) do
    b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=Color3.fromRGB(249,247,247)
    b.BackgroundColor3=b:IsA("TextBox") and Color3.fromRGB(17,45,78) or Color3.fromRGB(26,65,107)
end
deletePartBtn.BackgroundColor3=Color3.fromRGB(17,45,78);deletePartBtn.TextColor3=Color3.fromRGB(255,141,151)
local _, vicBeeTF,    locateVicBtn     = makeBeeFrame(beeContainer, "Vicious Bee")
local _, windyBeeTF,  locateWindyBtn   = makeBeeFrame(beeContainer, "Windy Bee")
local _, stickerTF,   locateStickerBtn = makeBeeFrame(beeContainer, "Sticker")
local farmTab = Instance.new("Frame", contentFrame)
farmTab.Size = UDim2.new(1,0,1,0); farmTab.BackgroundTransparency = 1; farmTab.Visible = false
local farmStatusFrame = Instance.new("Frame", farmTab)
farmStatusFrame.Position = UDim2.fromOffset(253,10); farmStatusFrame.Size = UDim2.fromOffset(115,40)
farmStatusFrame.BackgroundColor3 = Color3.fromRGB(21,55,94); farmStatusFrame.BorderSizePixel = 0
farmStatusFrame.BackgroundTransparency = 0.3; createUICorner(farmStatusFrame)
local farmLbl = Instance.new("TextLabel", farmStatusFrame)
farmLbl.Position = UDim2.fromOffset(5,0); farmLbl.Size = UDim2.fromOffset(63,40)
farmLbl.BackgroundTransparency = 1; farmLbl.Text = "Auto Farm"
farmLbl.TextColor3 = Color3.fromRGB(249,247,247); farmLbl.Font = Enum.Font.GothamBold
farmLbl.TextSize = 11; farmLbl.TextXAlignment = Enum.TextXAlignment.Left
local farmStatusBadge = Instance.new("TextLabel", farmStatusFrame)
farmStatusBadge.Position = UDim2.fromOffset(69,7); farmStatusBadge.Size = UDim2.fromOffset(41,26)
farmStatusBadge.Text = "False"; farmStatusBadge.TextColor3 = Color3.fromRGB(249,247,247)
farmStatusBadge.Font = Enum.Font.GothamBold; farmStatusBadge.TextSize = 11
farmStatusBadge.BackgroundColor3 = Color3.fromRGB(17,45,78); farmStatusBadge.BorderSizePixel = 0
createUICorner(farmStatusBadge)
local toggleFarmBtn = makeBtn(farmTab, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
toggleFarmBtn.BackgroundColor3 = Color3.fromRGB(26,65,107)
local targetLabel = Instance.new("TextLabel", farmTab)
targetLabel.Position = UDim2.new(0,253,0,100); targetLabel.Size = UDim2.new(0.514,-20,0,25)
targetLabel.BackgroundColor3 = Color3.fromRGB(21,55,94); targetLabel.Text = "Mục tiêu: --"
targetLabel.TextColor3 = Color3.fromRGB(249,247,247); targetLabel.Font = Enum.Font.Gotham; targetLabel.TextSize = 12
createUICorner(targetLabel)
local leftColumn = Instance.new("Frame", farmTab)
leftColumn.Size = UDim2.new(0.486,0,1,0); leftColumn.BackgroundTransparency = 1
local topToggleRow = Instance.new("Frame", leftColumn)
topToggleRow.Size = UDim2.new(1,0,0,30); topToggleRow.Position = UDim2.new(0,10,0,10)
topToggleRow.BackgroundTransparency = 1
local tokenPanelBtn = Instance.new("TextButton", topToggleRow)
tokenPanelBtn.Size = UDim2.new(0.5,-5,1,0); tokenPanelBtn.Position = UDim2.new(0,0,0,0)
tokenPanelBtn.BackgroundColor3 = COL_TOKEN_ACTIVE; tokenPanelBtn.BorderSizePixel = 0
tokenPanelBtn.Text = "Token"; tokenPanelBtn.Font = Enum.Font.GothamBold
tokenPanelBtn.TextSize = 13; tokenPanelBtn.TextColor3 = Color3.fromRGB(249,247,247)
createUICorner(tokenPanelBtn, 6)
local fieldPanelBtn = Instance.new("TextButton", topToggleRow)
fieldPanelBtn.Size = UDim2.new(0.5,-5,1,0); fieldPanelBtn.Position = UDim2.new(0.5,5,0,0)
fieldPanelBtn.BackgroundColor3 = COL_OFF; fieldPanelBtn.BorderSizePixel = 0
fieldPanelBtn.Text = "Field"; fieldPanelBtn.Font = Enum.Font.GothamBold
fieldPanelBtn.TextSize = 13; fieldPanelBtn.TextColor3 = Color3.fromRGB(249,247,247)
createUICorner(fieldPanelBtn, 6)
local tokenScroll = Instance.new("ScrollingFrame", leftColumn)
tokenScroll.Size = UDim2.new(1,-20,0,210); tokenScroll.Position = UDim2.new(0,10,0,50)
tokenScroll.BackgroundColor3 = Color3.fromRGB(17,45,78); tokenScroll.BorderSizePixel = 0
tokenScroll.ScrollBarThickness = 6; tokenScroll.CanvasSize = UDim2.new(0,0,0,0)
createUICorner(tokenScroll)
local tokenGrid = Instance.new("UIGridLayout", tokenScroll)
tokenGrid.CellSize = UDim2.new(0,210,0,26)
tokenGrid.CellPadding = UDim2.new(0,4,0,4)
tokenGrid.HorizontalAlignment = Enum.HorizontalAlignment.Left
tokenGrid.SortOrder = Enum.SortOrder.LayoutOrder
local tPad = Instance.new("UIPadding", tokenScroll)
tPad.PaddingLeft = UDim.new(0,5); tPad.PaddingTop = UDim.new(0,4)
local fieldScroll = Instance.new("ScrollingFrame", leftColumn)
fieldScroll.Size = UDim2.new(1,-20,0,210); fieldScroll.Position = UDim2.new(0,10,0,50)
fieldScroll.BackgroundColor3 = Color3.fromRGB(17,45,78); fieldScroll.BorderSizePixel = 0
fieldScroll.ScrollBarThickness = 6; fieldScroll.CanvasSize = UDim2.new(0,0,0,0)
fieldScroll.Visible = false
createUICorner(fieldScroll)
local fieldGrid = Instance.new("UIGridLayout", fieldScroll)  -- đổi sang UIGridLayout
fieldGrid.CellSize = UDim2.new(0,210,0,32)  -- cao hơn token 1 chút cho dễ bấm
fieldGrid.CellPadding = UDim2.new(0,4,0,4)
fieldGrid.HorizontalAlignment = Enum.HorizontalAlignment.Left
fieldGrid.SortOrder = Enum.SortOrder.LayoutOrder
local fPad = Instance.new("UIPadding", fieldScroll)
fPad.PaddingLeft = UDim.new(0,5); fPad.PaddingTop = UDim.new(0,4)
function catalog.draw(t,i)
	local btn = Instance.new("TextButton", tokenScroll)
	btn.BackgroundColor3 = t.priority and COL_ON or COL_OFF
	btn.BorderSizePixel = 0
	btn.Text = t.name
	btn.Font = Enum.Font.Gotham
	btn.TextSize = 11
	btn.TextColor3 = Color3.fromRGB(249,247,247)
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.LayoutOrder = i
	createUICorner(btn, 4)
	local tPadBtn = Instance.new("UIPadding", btn)
	tPadBtn.PaddingLeft = UDim.new(0,29)
	tPadBtn.PaddingRight = UDim.new(0,4)
	btn.TextTruncate = Enum.TextTruncate.AtEnd
	local icon = Instance.new("ImageLabel")
	icon.Name = "TokenIcon"
	icon.BackgroundTransparency = 1
	icon.AnchorPoint = Vector2.new(0,0.5)
	icon.Position = UDim2.new(0,-25,0.5,0)
	icon.Size = UDim2.fromOffset(21,21)
	icon.ScaleType = Enum.ScaleType.Fit
	icon.Active = false
	icon.Image = t.id
	icon.Parent = btn
	btn.MouseButton1Click:Connect(function()
		t.priority = not t.priority
		tokenPriorityMap[t.id] = t.priority or nil
		btn.BackgroundColor3 = t.priority and COL_ON or COL_OFF
	end)
end
for i,t in ipairs(ALL_TOKENS) do catalog.byId[t.id]=t;catalog.draw(t,i) end
do
	local c=CollectedFolder.DescendantAdded:Connect(function(x)
		if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(catalog.observe,x.Parent)
		elseif x.Name=="C" then task.defer(catalog.observe,x) end
	end)
	gui.Destroying:Connect(function() c:Disconnect() end)
	for _,x in ipairs(CollectedFolder:GetChildren()) do catalog.observe(x) end
end
tokenGrid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	tokenScroll.CanvasSize = UDim2.new(0,0,0, tokenGrid.AbsoluteContentSize.Y + 10)
end)
local fieldNameList = {
	"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
	"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
	"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
	"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
	"Pepper Patch", "Ant Field", "Hub Field",
	"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local fieldBtnMap = {}
local function isFieldSelected(name)
	for _, n in ipairs(selectedFields) do
		if n == name then return true end
	end
	return false
end
for i, n in ipairs(fieldNameList) do
	local fb = Instance.new("TextButton", fieldScroll)
	fb.BorderSizePixel = 0
	fb.Text = n
	fb.Font = Enum.Font.Gotham
	fb.TextSize = 12
	fb.TextColor3 = Color3.fromRGB(249,247,247)
	fb.TextXAlignment = Enum.TextXAlignment.Left
	fb.BackgroundColor3 = COL_OFF
	fb.LayoutOrder = i
	createUICorner(fb, 4)
	local fbPad = Instance.new("UIPadding", fb)
	fbPad.PaddingLeft = UDim.new(0,33)
	fieldBtnMap[n] = fb
	fb.MouseButton1Click:Connect(function()
		if isFieldSelected(n) then
			table.clear(selectedFields)
			fb.BackgroundColor3 = COL_OFF
		else
			table.clear(selectedFields)
			table.insert(selectedFields, n)
			for name, btn in pairs(fieldBtnMap) do
				btn.BackgroundColor3 = name == n and COL_FIELD_ACTIVE or COL_OFF
			end
		end
	end)
end
do
	local flowers={
		["Mixed Brick Field"]="rbxassetid://4845911261",
		["Blue Brick Field"]="rbxassetid://4845899125",
		["Red Brick Field"]="rbxassetid://4845903593",
		["Pineapple Patch"]="rbxassetid://4845911261",
		["Dandelion Field"]="rbxassetid://4845910633",
		["Hub Field"]="rbxassetid://4845911261",
		["Clover Field"]="rbxassetid://4845911261",
		["Coconut Field"]="rbxassetid://4845911635",
		["Pepper Patch"]="rbxassetid://4845904033",
		["White Brick Field"]="rbxassetid://4845911261",
		["Ant Field"]="rbxassetid://4845898642",
		["Sunflower Field"]="rbxassetid://4845910633",
		["Pine Tree Forest"]="rbxassetid://4845899467",
		["Blue Flower Field"]="rbxassetid://4845898642",
		["Rose Field"]="rbxassetid://4845904033",
		["Pumpkin Patch"]="rbxassetid://4845911635",
		["Mountain Top Field"]="rbxassetid://4845904033",
		["Strawberry Field"]="rbxassetid://4845903593",
		["Mushroom Field"]="rbxassetid://4845903216",
		["Spider Field"]="rbxassetid://4845911261",
		["Bamboo Field"]="rbxassetid://4845899125",
		["Stump Field"]="rbxassetid://4845899467",
		["Cactus Field"]="rbxassetid://4845899467",
	}
	local images={}
	local zones=workspace:FindFirstChild("FlowerZones")
	for name,btn in pairs(fieldBtnMap) do
		local icon=Instance.new("ImageLabel")
		icon.Name="FieldIcon"
		icon.BackgroundTransparency=1
		icon.AnchorPoint=Vector2.new(0,0.5)
		icon.Position=UDim2.new(0,-29,0.5,0)
		icon.Size=UDim2.fromOffset(24,24)
		icon.ScaleType=Enum.ScaleType.Fit
		icon.Active=false
		icon.Image=flowers[name] or ""
		icon.Parent=btn
		images[name]=icon
	end
	task.defer(function()
		if not state.scriptEnabled then return end
		local function loadIcon(source,icon)
			if not source then return false end
			local image=source:FindFirstChild("FieldIcon") or source:FindFirstChild("Icon") or source
			local raw
			if image:IsA("ImageLabel") or image:IsA("ImageButton") then raw=image.Image
			elseif image:IsA("Decal") then raw=image.Texture
			elseif image:IsA("StringValue") then raw=image.Value end
			local id=raw and catalog.texture(raw)
			if not id then return false end
			icon.Image=id
			if image:IsA("ImageLabel") or image:IsA("ImageButton") then
				icon.ImageRectOffset=image.ImageRectOffset
				icon.ImageRectSize=image.ImageRectSize
			end
			return true
		end
		local storage=game:GetService("ReplicatedStorage")
		local folders={}
		for _,root in ipairs({storage,player.PlayerGui}) do
			local folder=root:FindFirstChild("FieldIcons",true)
			if folder then table.insert(folders,folder) end
		end
		for name,icon in pairs(images) do
			if loadIcon(zones and zones:FindFirstChild(name),icon) then continue end
			for _,folder in ipairs(folders) do
				if folder and loadIcon(folder:FindFirstChild(name),icon) then break end
			end
		end
	end)
end
fieldGrid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	fieldScroll.CanvasSize = UDim2.new(0,0,0, fieldGrid.AbsoluteContentSize.Y + 10)
end)
tokenPanelBtn.MouseButton1Click:Connect(function()
	state.farmPanel = "token"
	tokenScroll.Visible = true; fieldScroll.Visible = false
	tokenPanelBtn.BackgroundColor3 = COL_TOKEN_ACTIVE
	fieldPanelBtn.BackgroundColor3 = COL_OFF
end)
fieldPanelBtn.MouseButton1Click:Connect(function()
	state.farmPanel = "field"
	tokenScroll.Visible = false; fieldScroll.Visible = true
	tokenPanelBtn.BackgroundColor3 = COL_OFF
	fieldPanelBtn.BackgroundColor3 = COL_FIELD_ACTIVE
end)
local miscTab=Instance.new("ScrollingFrame",contentFrame)
miscTab.Size=UDim2.fromScale(1,1)
miscTab.BackgroundTransparency=1
miscTab.BorderSizePixel=0
miscTab.Visible=false
miscTab.Active=true
miscTab.ScrollingDirection=Enum.ScrollingDirection.X
miscTab.CanvasSize=UDim2.fromOffset(1000,0)
miscTab.ScrollBarThickness=6
miscTab.ScrollBarImageColor3=Color3.fromRGB(219,226,239)
local miscLeft=Instance.new("Frame",miscTab)
miscLeft.Size=UDim2.fromOffset(500,270)
miscLeft.BackgroundTransparency=1

local opt = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function caption(parent,x,y,w,h,txt,accent)
	local l=makeLabel(parent,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),txt)
	l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
	l.Font=accent and Enum.Font.GothamBold or Enum.Font.GothamMedium
	l.TextSize=accent and 12 or 13
	l.TextColor3=accent and Color3.fromRGB(219,226,239) or Color3.fromRGB(249,247,247)
	return l
end
do
	local u=UDim2.fromOffset


	local function row(x,y,key,name)
		local card=Instance.new("Frame",miscLeft)
		card.Position=u(x,y); card.Size=u(230,36); card.BorderSizePixel=0
		card.BackgroundTransparency=1;card.BackgroundColor3=COL_OFF; createUICorner(card,7)
		caption(card,10,0,key=="petal" and 88 or 165,36,name)
        if key=="petal" then
            local config=makeBtn(card,u(100,6),u(68,24),"config")
            config.TextSize=12
            createUICorner(config,5)
            ui.petalConfig=config
        end
		if key then
			local _,set=makeBoolBtn(card,u(178,8),u(40,20),false,function(v) opt[key]=v end)
			ui.set[key]=set
		end
	end
	row(12,7,"petal","Nhặt Petal")
    caption(miscLeft,36,42,152,20,"↳ Đào cây Petal")
    local _,digBloom=makeBoolBtn(miscLeft,u(193,44),u(34,17),false,function(v) opt.digBloom=v end)
    ui.set.digBloom=digBloom
    row(12,70,"precise","Precise Bee")
    caption(miscLeft,36,99,148,20,"↳ Chỉ ô cuối")
    local _,lastOnly=makeBoolBtn(miscLeft,u(193,101),u(34,17),false,function(v) opt.preciseLast=v end)
    ui.set.preciseLast=lastOnly
	row(12,118,"bubble","Chạm Bubble")
	row(256,7,"mobs","Giữ khoảng cách quái")
	row(256,49,"red","Né vùng đỏ")
	row(256,91,nil,"")
	row(12,160,nil,"Auto Sprinkler")
	local function number(key,x,y,name,lo,hi)
		caption(miscLeft,x+10,y,155,36,name)
		local box=makeBox(miscLeft,u(x+160,y+4),u(60,28),"")
		box.BackgroundColor3=Color3.fromRGB(26,65,107)
		local function commit(value)
			local n=tonumber(value)
			if n and n==n then opt[key]=math.clamp(n,lo,hi) end
			box.Text=tostring(opt[key])
		end
		ui.boxes[key]=commit
		commit(opt[key])
		box.FocusLost:Connect(function() commit(box.Text) end)
	end
	number("gap",256,91,"Cách quái (stud)",6,36)
	number("radius",256,133,"Tầm nhặt (stud)",12,150)
	row(256,172,"balloon","Nộp cả Balloon")
	ui.live=caption(miscLeft,16,229,264,17,"Chờ Auto Farm",true)
    local palette={
        {"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
        {"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
    }
    function ui.petalColor(c)
        local hue,sat,val=c:ToHSV()
        local deg=hue*360
        if val<=0.22 then return 11 end
        if sat<0.16 then return val>=0.72 and 1 or 10 end
        if deg<15 or deg>=345 then return 2 end
        if deg<43 then return 3 end
        if deg<72 then return 4 end
        if deg<158 then return 5 end
        if deg<195 then return 6 end
        if deg<253 then return 7 end
        if deg<292 then return 8 end
        return 9
    end
    local panel=Instance.new("Frame",miscLeft)
    panel.Size=UDim2.fromScale(1,1)
    panel.BackgroundColor3=Color3.fromRGB(17,45,78)
    panel.BorderSizePixel=0
    panel.Active=true
    panel.ZIndex=30
    panel.Visible=false
    local modes={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
    local buttons={}
    local mode=makeBtn(panel,u(16,12),u(320,32),"")
    local close=makeBtn(panel,u(346,12),u(136,32),"Xong")
    local hint=caption(panel,16,184,468,28,"")
    local summary=caption(panel,16,219,468,32,"",true)
    summary.TextWrapped=true
    mode.ZIndex=31;close.ZIndex=31;hint.ZIndex=31;summary.ZIndex=31
    local dismiss=makeBtn(panel,u(0,46),UDim2.new(1,0,1,-46),"")
    dismiss.BackgroundTransparency=1
    dismiss.AutoButtonColor=false
    dismiss.ZIndex=32
    dismiss.Visible=false
    local menu=Instance.new("Frame",panel)
    menu.Position=u(16,47)
    menu.Size=u(320,110)
    menu.BackgroundColor3=Color3.fromRGB(26,65,107)
    menu.BorderSizePixel=0
    menu.ZIndex=33
    menu.Visible=false
    createUICorner(menu,6)
    local rows={}
    local function setMenu(open)
        menu.Visible=open
        dismiss.Visible=open
        mode.Text="Chế độ: "..modes[opt.petalMode]..(open and "  ▲" or "  ▼")
        for i,row in ipairs(rows) do
            local selected=i==opt.petalMode
            row.Text=(selected and "   ✓   " or "         ")..modes[i]
            row.BackgroundColor3=selected and COL_ON or COL_OFF
        end
    end
    local function refresh()
        local chosen={}
        for i,b in ipairs(buttons) do
            local on=opt.petalColors[tostring(i)]
            b.Text=(on and "✓ " or "")..palette[i][1]
            b.BorderSizePixel=on and 3 or 0
            if on then table.insert(chosen,palette[i][1]) end
        end
        setMenu(false)
        hint.Text=opt.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
            or opt.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
            or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
        summary.Text=#chosen>0 and table.concat(chosen,", ") or "Chưa chọn màu"
    end
    function ui.setPetalFilter(data)
        opt.petalMode=(data.petalMode==2 or data.petalMode==3) and data.petalMode or 1
        opt.petalColors={}
        if type(data.petalColors)=="table" then
            for i=1,#palette do
                local key=tostring(i)
                if data.petalColors[key]==true then opt.petalColors[key]=true end
            end
        end
        refresh()
    end
    for i,c in ipairs(palette) do
        local b=makeBtn(panel,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
        b.TextSize=12
        b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
        b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
        b.BorderColor3=Color3.fromRGB(219,226,239)
        b.ZIndex=31
        buttons[i]=b
        b.Activated:Connect(function()
            local k=tostring(i)
            opt.petalColors[k]=not opt.petalColors[k] or nil
            refresh()
        end)
    end
    for i,label in ipairs(modes) do
        local row=makeBtn(menu,u(4,4+(i-1)*35),u(312,32),label)
        row.ZIndex=34
        row.TextXAlignment=Enum.TextXAlignment.Left
        createUICorner(row,4)
        rows[i]=row
        row.Activated:Connect(function()
            opt.petalMode=i
            refresh()
        end)
    end
    mode.Activated:Connect(function() setMenu(not menu.Visible) end)
    dismiss.Activated:Connect(function() setMenu(false) end)
    ui.petalConfig.Activated:Connect(function() setMenu(false);panel.Visible=true end)
    close.Activated:Connect(function() setMenu(false);panel.Visible=false end)
    ui.setPetalFilter({})
end
local autoSp = false
local mySprinklers             = {} -- [fieldName] = { instance, ... }
local sprinklerRetryAt         = {} -- [fieldName] = os.clock() + cooldown
local sprinklerAttempts        = {} -- [fieldName] = số lần đặt thất bại liên tiếp
local MAX_SPRINKLER_ATTEMPTS   = 3
local SPRINKLER_RETRY_COOLDOWN = 8
local _, setUseSpToggle = makeBoolBtn(
	miscLeft,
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
	local digFrame=Instance.new("Frame",farmTab)
	digFrame.Position=UDim2.new(1,-125,0,10)
	digFrame.Size=UDim2.fromOffset(115,40)
	digFrame.BackgroundColor3=farmStatusFrame.BackgroundColor3
	digFrame.BackgroundTransparency=0.3
	digFrame.BorderSizePixel=0
	createUICorner(digFrame)
	local heading=Instance.new("TextLabel",digFrame)
	heading.BackgroundTransparency=1
	heading.Size=UDim2.fromOffset(62,22)
	heading.Position=UDim2.fromOffset(5,1)
	heading.Text="Auto Dig"
	heading.Font=Enum.Font.GothamBold
	heading.TextSize=12
	heading.TextColor3=Color3.fromRGB(249,247,247)
	local label = Instance.new("TextLabel", digFrame)
	label.Size = UDim2.fromOffset(107,15)
	label.Position = UDim2.fromOffset(4,23)
	label.BackgroundTransparency = 1
	label.TextColor3 = Color3.fromRGB(249,247,247)
	label.TextSize = 11
	label.TextColor3=Color3.fromRGB(219,226,239)
	label.Text = "phím tắt P"
	local function status(value)
		state.digStatus = value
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
        if state.usingStation then status("Tạm dừng");return end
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
	local bloomBusy,nextBloomDig=false,0
    function state.digBloomOnce(now)
        if state.digEnabled or bloomBusy or now<nextBloomDig then return end
        bloomBusy=true
        nextBloomDig=now+math.max(0.15,opt.delay)
        task.spawn(function()
            local ok=pcall(dig)
            if not ok then finishPress() end
            bloomBusy=false
            if not state.digEnabled and state.scriptEnabled then status("Tắt") end
        end)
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
	local _,setDig=makeBoolBtn(digFrame, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, toggle)
	ui.dig=setDig
do
    local u=UDim2.fromOffset
    local page=Instance.new("Frame",miscTab)
    page.Size=u(500,262)
    page.Position=u(500,0)
    page.BackgroundTransparency=1
    local function arrow(parent,x,y,w,title,to)
        local b=makeBtn(parent,u(x,y),u(w,24),title); b.BackgroundColor3=Color3.fromRGB(63,114,175); b.TextColor3=Color3.fromRGB(249,247,247)
        b.TextSize=11
        createUICorner(b,5)
        b.Activated:Connect(function()
            TweenService:Create(miscTab,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
        end)
    end
    arrow(miscLeft,286,234,198,"Booster & Dispenser  ›",500)
    arrow(page,14,234,92,"‹  Misc",0)

    local specs={
        {"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
        {"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
        {"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
        {"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
        {"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
    }
    ui.stations={}
    local function switch(parent,x,y,key)
        local _,set=makeBoolBtn(parent,u(x,y),u(36,18),false,function(on)
            opt[key]=on
            if not on and key=="followBoost" then state.boost=nil end
            if ui.stationCounts then ui.stationCounts() end
        end)
        ui.set[key]=set
    end
    local function group(y,title,key,first,last,boost)
        local card=Instance.new("Frame",page)
        card.Size=u(468,36);card.Position=u(14,y)
        card.BackgroundColor3=Color3.fromRGB(21,55,94)
        card.BorderSizePixel=0;createUICorner(card,6)
        caption(card,10,0,122,36,title,true)
        local summary=caption(card,138,0,184,36,"")
        summary.TextSize=11
        local config=makeBtn(card,u(328,6),u(76,24),"config")
        createUICorner(config,5)
        switch(card,420,9,key)
        local panel=Instance.new("Frame",page)
        panel.Size=u(500,260);panel.BackgroundColor3=Color3.fromRGB(17,45,78)
        panel.Active=true;panel.BorderSizePixel=0;panel.Visible=false
        caption(panel,15,7,310,26,title.."  /  Chọn máy",true)
        local close=makeBtn(panel,u(395,7),u(88,26),"Xong")
        createUICorner(close,4)
        config.Activated:Connect(function()
            if ui.machinePanel then ui.machinePanel.Visible=false end
            ui.machinePanel=panel;panel.Visible=true
        end)
        close.Activated:Connect(function() panel.Visible=false end)
        for i=first,last do
            local s=specs[i]
            local x=(i-first)<5 and 12 or 260
            local top=40+((i-first)%5)*35
            local k="auto:"..s[1]
            caption(panel,x,top,115,26,s[2]).TextSize=12
            local clock=caption(panel,x+113,top,81,26,"Chưa rõ")
            clock.TextSize=11
            switch(panel,x+194,top+4,k)
            ui.stations[i]={name=s[1],short=s[2],key=k,clock=clock,booster=boost,master=key}
        end
        if boost then
            caption(panel,260,40,195,26,"Farm field được buff",true)
            switch(panel,454,44,"followBoost")
            local help=caption(panel,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
            help.TextWrapped=true;help.TextSize=12
        end
        for j,label in ipairs({"Chọn tất cả","Bỏ chọn"}) do
            local b=makeBtn(panel,u(14+(j-1)*126,222),u(118,28),label)
            createUICorner(b,4)
            b.Activated:Connect(function()
                for i=first,last do ui.set[ui.stations[i].key](j==1) end
            end)
        end
        -- Keep the whole overlay above both master switches.
        panel.ZIndex=40
        for _,x in ipairs(panel:GetDescendants()) do
            if x:IsA("GuiObject") then x.ZIndex+=40 end
        end
        return function()
            local n,ready=0,0
            for i=first,last do
                local e=ui.stations[i]
                if opt[e.key] then
                    n+=1
                    if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then ready+=1 end
                end
            end
            summary.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,last-first+1,ready)
        end
    end
    local boosters=group(44,"Auto Booster","autoBooster",1,3,true)
    local dispensers=group(86,"Auto Dispenser","autoDispenser",4,#specs,false)
    function ui.stationCounts() boosters();dispensers() end
    ui.stationCounts()
    ui.once=makeBtn(page,u(14,132),u(112,28),"Use All")
    ui.once.BackgroundColor3=COL_ON;createUICorner(ui.once,5)

    ui.stationInfo=caption(page,138,130,344,32,"Mở config để chọn máy",true)
    ui.stationInfo.TextWrapped=true
end

end
local settingTab = Instance.new("Frame", contentFrame)
settingTab.Size = UDim2.new(1,0,1,0); settingTab.BackgroundTransparency = 1; settingTab.Visible = false
local function setActiveTab(tabName)
	state.activeTab = tabName
	mainTab.Visible    = tabName == "main"
	farmTab.Visible    = tabName == "farm"
	miscTab.Visible    = tabName == "misc"
	settingTab.Visible = tabName == "setting"
	tabMainBtn.BackgroundColor3    = tabName == "main"    and Color3.fromRGB(63,114,175) or Color3.fromRGB(21,55,94)
	tabFarmBtn.BackgroundColor3    = tabName == "farm"    and Color3.fromRGB(63,114,175) or Color3.fromRGB(21,55,94)
	tabMiscBtn.BackgroundColor3    = tabName == "misc"    and Color3.fromRGB(63,114,175) or Color3.fromRGB(21,55,94)
	tabSettingBtn.BackgroundColor3 = tabName == "setting" and Color3.fromRGB(63,114,175) or Color3.fromRGB(21,55,94)
end
tabMainBtn.MouseButton1Click:Connect(function() setActiveTab("main") end)
tabFarmBtn.MouseButton1Click:Connect(function() setActiveTab("farm") end)
tabMiscBtn.MouseButton1Click:Connect(function() setActiveTab("misc") end)
tabSettingBtn.MouseButton1Click:Connect(function() setActiveTab("setting") end)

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
local function getHumanoid()
	local c = player.Character or player.CharacterAdded:Wait()
	return c, c:WaitForChild("Humanoid")
end
local function updateBeeStatus(lbl, exists)
    lbl.Text=exists and "Có mặt" or "Vắng"
    lbl.BackgroundColor3=exists and Color3.fromRGB(34,78,127) or Color3.fromRGB(26,65,107)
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
local function removeLocate(part)
    local record=state.markers[part]
    if record then
        state.markers[part]=nil
        record.ind:Destroy()
    end
end
local function createLocate(part,title,color)
    local existing=state.markers[part]
    if existing then
        if existing.name.Text~=title then existing.name.Text=title end
        return
    end
    local u=UDim2.fromOffset
    local ind=Instance.new("Frame",gui)
    ind.Name="LocateIndicator";ind.Size=u(144,40);ind.AnchorPoint=Vector2.new(0.5,0.5)
    ind.Visible=false;ind.BorderSizePixel=0;ind.BackgroundTransparency=0.08
    ind.BackgroundColor3=Color3.fromRGB(17,45,78)
    createUICorner(ind,10)
    local stroke=Instance.new("UIStroke",ind)
    stroke.Color=color;stroke.Transparency=0.58
    local function line(x,y,w,h,txt,size,tint)
        local l=Instance.new("TextLabel",ind)
        l.Position=u(x,y);l.Size=u(w,h);l.Text=txt;l.TextColor3=tint
        l.TextSize=size;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
        l.TextXAlignment=Enum.TextXAlignment.Left
        return l
    end
    local arrow=line(5,8,24,24,"●",16,color)
    arrow.TextXAlignment=Enum.TextXAlignment.Center
    local name=line(33,3,108,17,title,12,Color3.new(1,1,1))
    local distance=line(33,20,108,16,"",11,Color3.fromRGB(219,226,239))
    local scale=Instance.new("UIScale",ind);scale.Scale=0.82
    TweenService:Create(scale,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
    state.markers[part]={ind=ind,arrow=arrow,name=name,distance=distance,updated=0}
end
state.connect(RunService.RenderStepped,function(dt)
    if not next(state.markers) then return end
    local cam=workspace.CurrentCamera
    local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    local now=os.clock()
    for part,m in pairs(state.markers) do
        if not part.Parent then removeLocate(part);continue end
        if not cam or not root then m.ind.Visible=false;continue end
        local pt,visible=cam:WorldToScreenPoint(part.Position)
        local size=gui.AbsoluteSize
        local cx,cy=size.X/2,size.Y/2
        local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
        local dx,dy=pt.X-cx,pt.Y-cy
        if pt.Z<0 then dx,dy=-dx,-dy end
        if not visible then
            if dx==0 and dy==0 then dy=1 end
            local ratio=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
            dx,dy=dx/ratio,dy/ratio
        else dy-=36 end
        local goal=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
        m.pos=m.pos and m.pos:Lerp(goal,1-math.exp(-24*dt)) or goal
        m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
        m.ind.Visible=true
        m.arrow.Text=visible and "●" or "➤"
        m.arrow.Rotation=visible and 0 or math.deg(math.atan2(dy,dx))
        if now-m.updated>=0.15 then
            m.updated=now
            m.distance.Text=string.format("%.0f studs",(part.Position-root.Position).Magnitude)
        end
    end
end)
local function getWindyInfoFromMonsters()
	for _, c in ipairs(monsters:GetChildren()) do
		if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
			return string.match(c.Name,"%d+") or "?", c
		end
	end
	return nil, nil
end
local function updateWindyLocate()
    if state.refreshLocate then state.refreshLocate() end
end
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

local function updateStickerStatus()
	local count = 0
	for _, c in ipairs(sticker:GetChildren()) do if c.Name == "HiddenStickerPart" then count += 1 end end
	stickerTF.Text = count > 0 and tostring(count) or "0"
    stickerTF.BackgroundColor3=count>0 and Color3.fromRGB(34,78,127) or Color3.fromRGB(26,65,107)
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
task.spawn(function()
	while state.scriptEnabled do
        state.syncMovement()









		task.wait(CONFIG.checkInterval)
	end
end)
local function getTexture(child)
	local f=child:FindFirstChild("FrontDecal") or child:FindFirstChild("BackDecal")
	return f and catalog.texture(f.Texture) or nil
end
local function updateFarmStatus(on)
	if on then
		farmStatusBadge.Text = "True"; farmStatusBadge.BackgroundColor3 = Color3.fromRGB(34,78,127); farmStatusBadge.TextColor3=Color3.fromRGB(107,232,177)
		toggleFarmBtn.Text = "⏹ Tắt Auto Farm"; toggleFarmBtn.BackgroundColor3 = Color3.fromRGB(63,114,175)
	else
		farmStatusBadge.Text = "False"; farmStatusBadge.BackgroundColor3 = Color3.fromRGB(17,45,78); farmStatusBadge.TextColor3=Color3.fromRGB(255,141,151)
		toggleFarmBtn.Text = "▶ Bật Auto Farm"; toggleFarmBtn.BackgroundColor3 = Color3.fromRGB(26,65,107)
		targetLabel.Text = "Mục tiêu: --"
	end
end

local COLLECT_TIMEOUT = 2.5
local capFull = false
local WAYPOINT_SKIP_DIST = 6
local UNSET_POS = Vector3.new(0, -100000, 0)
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
local trip=0
local function travel(h,r,dest,stop,radius,manual,ramp,exitPoint,approachPoint)
    local ticket=trip
    local turn=1
    local function cancelled()
        return ticket~=trip or not state.scriptEnabled or (not state.autoFarm and not state.usingStation) or not r.Parent
            or player.Character~=r.Parent or h.Health<=0 or (stop and stop())
    end
    local function near(q,d)
        local v=q-r.Position
        return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
    end
    local function follow(points,path)
        local index,blocked=1,false
        local conn
        if path then
            conn=path.Blocked:Connect(function(i) if i>=index then blocked=true end end)
        end
        local function run()
            local dodgeAt
            local prior=r.Position
            local origin=prior
            local function jumpOnce(now)
                local prev=state.jumpOrigin
                local p=r.Position
                if prev and state.jumpBody==h then
                    if now-state.jumpTime<0.65 or (prev.X-p.X)^2+(prev.Z-p.Z)^2<9 then return end
                end
                state.jumpOrigin,state.jumpTime,state.jumpBody=p,now,h
                h.Jump=true
            end
            for i,wp in ipairs(points) do
                index=i
                local q=wp.Position
                local last=i==#points
                local jump=wp.Action==Enum.PathWaypointAction.Jump
                local best,progress,tries=math.huge,os.clock(),0
                local side,sideUntil=0,0
                local jumpPending=jump
                local landingAt
                local entry=q-r.Position
                local from=points[i-1] and points[i-1].Position or approachPoint or origin
                local nextPos=points[i+1] and points[i+1].Position or exitPoint
                local straight=false
                local incoming=q-from
                local length=math.sqrt(incoming.X^2+incoming.Z^2)
                if nextPos and length>0.5 and not jump and not ramp then
                    local out=nextPos-q
                    local dot=incoming.X*out.X+incoming.Z*out.Z
                    straight=dot>0.96*length*math.sqrt(out.X^2+out.Z^2) and math.abs(out.Y)<6
                end
                while true do
                    if cancelled() or blocked then return false end
                    if near(dest,radius) and h.FloorMaterial~=Enum.Material.Air then return true end
                    local now=os.clock()
                    if state.avoidDuringMove and state.avoidDuringMove(h,r) then
                        dodgeAt=dodgeAt or now
                        if now-dodgeAt>1.5 then return false end
                        RunService.PreSimulation:Wait()
                        continue
                    elseif dodgeAt then
                        return false
                    end
                    local pos=r.Position
                    local delta=q-pos
                    local d=math.sqrt(delta.X*delta.X+delta.Z*delta.Z)
                    local airborne=h.FloorMaterial==Enum.Material.Air
                    local limit=last and radius or math.clamp(h.WalkSpeed*0.05,1.6,4)
                    if straight and (airborne or math.abs(delta.Y)<5.5) and delta.Y<=3 then
                        local along=-(incoming.X*delta.X+incoming.Z*delta.Z)/length
                        local lateral=math.abs(incoming.X*delta.Z-incoming.Z*delta.X)/length
                        if along>=0 and along<24 and lateral<=4 then
                            h:MoveTo(nextPos)
                            if last then return true end
                            break
                        end
                    end
                    local passed=false
                    do
                        local dx,dz=pos.X-prior.X,pos.Z-prior.Z
                        local t=math.clamp(((q.X-prior.X)*dx+(q.Z-prior.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
                        local x,z=q.X-prior.X-t*dx,q.Z-prior.Z-t*dz
                        passed=x*x+z*z<=limit*limit and (math.abs(delta.Y)<=5.5 or (airborne and delta.Y<0))
                    end
                    local beyond=entry.X*delta.X+entry.Z*delta.Z<=0
                    if last and airborne and (landingAt or passed or d<=limit or (beyond and d<=limit+3)) then
                        landingAt=landingAt or now
                        if now-landingAt>2 then return false end
                        h:Move(Vector3.zero,false)
                        prior=pos
                        RunService.PreSimulation:Wait()
                        continue
                    end
                    if last and (landingAt or (passed and beyond)) then
                        if math.abs(delta.Y)<=5.5 and d<=limit+(ramp and 1.5 or 2) then return true end
                        landingAt=nil
                    end
                    if (not last and passed) or near(q,limit) then
                        if jumpPending and not airborne and not last then
                            h:MoveTo(points[i+1].Position)
                            jumpOnce(now)
                        end
                        break
                    end
                    if airborne then
                        side,sideUntil=0,0
                    elseif d<best-0.45 then
                        best,progress,tries=d,now,0
                    elseif now-progress>1.45 then
                        return false
                    elseif (tries==0 and now-progress>0.32) or (tries==1 and now-progress>0.88) then
                        side,sideUntil=(ramp or tries==0) and 0 or turn*0.6,now+0.25
                        turn=-turn
                        tries+=1
                        jumpPending=tries==1
                    end
                    if now>=sideUntil then side=0 end
                    local x,z=delta.X,delta.Z
                    if d<0.5 then
                        local nextPoint=points[i+1] and points[i+1].Position or dest
                        x,z=nextPoint.X-pos.X,nextPoint.Z-pos.Z
                        if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
                    end
                    local len=math.max(0.001,math.sqrt((x*x+z*z)*(1+side*side)))
                    local aim=Vector3.new((x-z*side)/len,0,(z+x*side)/len)
                    h:MoveTo((ramp or last or airborne) and side==0 and d>=0.5 and q or pos+aim*math.clamp(d,8,20))
                    if jumpPending and not airborne then
                        jumpOnce(now)
                        jumpPending=false
                    end
                    prior=pos
                    RunService.PreSimulation:Wait()
                end
            end
            if near(dest,radius) then h:MoveTo(dest);return true end
            return false
        end
        local ok,result=pcall(run)
        if (not ok or not result) and r.Parent and h.Health>0 and ticket==trip and player.Character==r.Parent then h:Move(Vector3.zero,false) end
        if conn then conn:Disconnect() end
        if not ok then warn("BeeField travel",result) end
        return ok and result
    end
    if cancelled() then return false end
    if near(dest,radius) and h.FloorMaterial~=Enum.Material.Air then return true end
    if not manual then
        for attempt=1,3 do
            if cancelled() then return false end
            local path
            local ok,points=pcall(function()
                path=game:GetService("PathfindingService"):CreatePath({
                    AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=attempt==1 and 8 or 5
                })
                path:ComputeAsync(r.Position,dest)
                if path.Status==Enum.PathStatus.Success then return path:GetWaypoints() end
            end)
            local success=false
            if ok and points and #points>0 and not cancelled() then
                if (points[#points].Position-dest).Magnitude>radius then table.insert(points,{Position=dest}) end
                success=follow(points,path)
            end
            if path then path:Destroy() end
            if success then return true end
            if cancelled() then return false end
            if not ok or not points or #points==0 then break end
        end
    end
    if cancelled() then return false end
    return follow({{Position=dest}},nil)
end
local function moveWithJump(h,r,dest,stop)
    return travel(h,r,dest,stop,4,false)
end
function state.climbStump(h,r,stop)
    local function leg(q,stage,approach)
        if stop() then return false end
        targetLabel.Text="Stump Field • "..stage
        return travel(h,r,q,stop,2.4,not approach,true)
    end
    local function lane(p)
        if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
        if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
        return 0
    end
    local function climb()
        local p=r.Position
        if p.Y>=63 and p.Z< -34 then return true end
        if lane(p)==0 then
            if not leg(WP.chan_cau_thang_10,"Chân dốc",true) then
                if stop() or lane(r.Position)==0 then return false end
            end
            p=r.Position
        end
        if lane(p)==1 then
            if not leg(WP.giua_cau_thang_10,"Dốc 1") then return false end
            p=r.Position
            if p.Y<39 or p.Z<49 then return false end
        end
        if p.Z>=48 or (lane(p)==2 and p.X<218 and p.Z>42) then
            if not leg(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
            p=r.Position
        end
        if lane(p)~=2 then return false end
        if not leg(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
        return r.Position.Y>=63
    end
    for attempt=1,2 do
        if stop() then return false end
        if climb() then return true end
        if stop() then return false end
        task.wait(0.2)
    end
    return false
end
function state.route35(h,r,name,dest,interrupt)
    local pepper=name=="Pepper Patch"
    local spirit=Vector3.new(-365.53,97.8,485.64)
    if not pepper and name~="Coconut Field" then return false end
    local ticket=trip
    local function stop()
        return trip~=ticket or interrupt() or not state.scriptEnabled or not r.Parent
            or player.Character~=r.Parent or h.Health<=0
    end
    local function leg(x,y,z,label)
        if stop() then return false end
        targetLabel.Text=name.." • "..label
        return travel(h,r,Vector3.new(x,y,z),stop,3,false,true)
    end
    local p=r.Position
    if state.middleRoot~=r or state.middleTrip~=trip or p.Y<76 then state.middleRoot=nil end
    if pepper and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
        state.middleRoot,state.middleTrip=r,trip
    end
    local function climbSteps()
        local steps={
            Vector3.new(-296,18.4,322),
            Vector3.new(-315,33,342),
            Vector3.new(-337,45.7,352),
            Vector3.new(-337,50,375)
        }
        local function landed(q)
            local v=r.Position-q
            return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
        end
        local first=1
        if h.FloorMaterial==Enum.Material.Air then return false end
        local pos=r.Position
        if pos.Y>=43 and pos.Z>=343 and pos.Z<=374 and pos.X< -325 and pos.X> -396 then first=4
        elseif pos.Y>=30 and pos.Z>=336 and pos.Z<=366 and pos.X< -306 and pos.X> -357 then first=3
        elseif pos.Y>=15 and pos.Z>=294 and pos.Z<=336 and pos.X< -270 and pos.X> -319 then first=2 end
        for i=first,#steps do
            local q=steps[i]
            if stop() then return false end
            targetLabel.Text=name.." • Bậc đá "..i.."/4"
            if not landed(q) then
                if i==1 and (r.Position-q).Magnitude>32 then
                    local foot=Vector3.new(-272,5,318)
                    if not leg(foot.X,foot.Y,foot.Z,"Chân đá") and (stop() or (r.Position-foot).Magnitude>9) then return false end
                    targetLabel.Text=name.." • Bậc đá 1/4"
                end
                local start,lastJump=os.clock(),-math.huge
                local best,lastAdvance=math.huge,start
                while not landed(q) do
                    if stop() then return false end
                    local now=os.clock()
                    if now-start>5 or (i>1 and r.Position.Y<steps[i-1].Y-6) then
                        h:Move(Vector3.zero,false)
                        return false
                    end
                    local delta=q-r.Position
                    local distance=math.sqrt(delta.X^2+delta.Z^2)
                    h:MoveTo(q)
                    if distance<best-0.5 then best,lastAdvance=distance,now end
                    local stalled=now-lastAdvance>=0.35
                    local close=distance<22 or (i==1 and distance<=28)
                    if delta.Y>3 and (close or (stalled and distance<=34))
                        and h.FloorMaterial~=Enum.Material.Air and now-lastJump>0.32 then
                        lastJump=now
                        h.Jump=true
                        if stalled then
                            targetLabel.Text=name.." • Nhảy bậc "..i.."/4"
                            if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
                            h:MoveTo(q)
                        end
                    end
                    RunService.PreSimulation:Wait()
                end
            end
        end
        return true
    end
    if p.Y<47 and p.Z<420 then
        if not climbSteps() or stop() then return false end
        p=r.Position
    end
    local function climbGap()
        if not leg(-328,50,398,"Đến khe đá") or stop() then return false end
        targetLabel.Text=name.." • Nhảy khe đá"
        local deep=Vector3.new(-339,81.5,455)
        local direction=Vector3.new(0,0,1)
        local key="BeeFieldGap_"..tostring(r)..tostring(os.clock())
        local function drive()
            if not stop() then h:Move(direction,false) end
        end
        local bound=pcall(function()
            RunService:BindToRenderStep(key,Enum.RenderPriority.Input.Value+1,drive)
        end)
        local ok,done=pcall(function()
            local start=os.clock()
            local lastJump=start-1
            local high,progress,forward=r.Position.Y,start,r.Position.Z
            while not stop() do
                local now,pos=os.clock(),r.Position
                local grounded=h.FloorMaterial~=Enum.Material.Air
                if grounded and pos.Z>=445 and pos.Y>=77 and pos.X< -318 and pos.X> -373 then return true end
                if pos.Y>high+1 then high,progress=pos.Y,now end
                if pos.Z>forward+0.8 then forward,progress=pos.Z,now end
                if now-start>9 or now-progress>3.2 or pos.Y<40 or pos.Z>465 then break end
                local x=-326.7-math.clamp((pos.Y-50)/27,0,1)*0.9
                if pos.Y>=80 or pos.Z>420 then x=-323 end
                local dx=math.clamp((x-pos.X)*0.5,-0.85,0.85)
                if pos.Z>=425 then
                    dx=math.clamp((deep.X-pos.X)/math.max(5,deep.Z-pos.Z),-0.85,0.85)
                elseif now-progress>0.45 then
                    dx=math.clamp(dx+0.35*math.sin((now-progress)*7),-0.95,0.95)
                end
                direction=Vector3.new(dx,0,1).Unit
                drive()
                if grounded and pos.Z>=403 and pos.Z<432 and now-lastJump>=0.23 then
                    lastJump=now
                    h.Jump=true
                end
                RunService.PreSimulation:Wait()
            end
            return false
        end)
        if bound then RunService:UnbindFromRenderStep(key) end
        if not ok then warn("BeeField gap",done) end
        if not stop() then h:Move(Vector3.zero,false) end
        return ok and done
    end
    local shortcut=false
    if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(state.gapRetry or 0)) then
        shortcut=climbGap()
        if stop() then return false end
        p=r.Position
        if not shortcut then state.gapRetry=os.clock()+20 end
    end
    if shortcut and pepper then state.middleRoot,state.middleTrip=r,trip end
    local onRight=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
    if not shortcut and not onRight and (p.Y<64 or p.Z<385) then
        if not leg(-368,50,385,"Cổng 35") then return false end
        if not leg(-399,50,406,"Qua cổng") then return false end
    end
    p=r.Position
    if p.Y<66 or p.Z<423 then
        if not onRight then
            if not leg(-423,50,405,"Chân bậc phải") then return false end
        end
        local function hop(x,y,z,label)
            targetLabel.Text=name.." • "..label
            local goal=Vector3.new(x,y,z)
            local start,lastJump=os.clock(),-math.huge
            while not stop() do
                local now=os.clock()
                local delta=goal-r.Position
                local ground=h.FloorMaterial~=Enum.Material.Air
                if ground and math.abs(delta.Y)<3 and delta.X^2+delta.Z^2<=12 then return true end
                if now-start>4 then h:Move(Vector3.zero,false);return false end
                h:MoveTo(goal)
                if ground and delta.Y>3 and now-lastJump>=0.3 then
                    lastJump=now
                    h.Jump=true
                end
                RunService.PreSimulation:Wait()
            end
            return false
        end
        if not hop(-427,59.6,419,"Bậc phải") then return false end
        if not hop(-425,71.5,435,"Bậc đầu") then return false end
        if not leg(-390,71.5,445,"Qua bậc đầu") then return false end
    end
    p=r.Position
    if pepper then
        if not state.middleRoot and p.Y<92 then
            if p.X> -318 and not leg(-315,71.5,512,"Mép Coconut") then return false end
            if not leg(-383,71.5,455,"Chân bậc") then return false end
            if not leg(-359,81.5,456,"Bậc giữa") then return false end
            state.middleRoot,state.middleTrip=r,trip
        end
        if state.middleRoot==r then
            if (r.Position-spirit).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
                if not leg(spirit.X,spirit.Y,spirit.Z,"Spirit Bear") then return false end
            end
            if stop() or h.FloorMaterial==Enum.Material.Air or (r.Position-spirit).Magnitude>6 then return false end
            state.middleRoot=nil
        end
        if r.Position.Y<105 and not leg(-411,111,535,"Bậc trên") then return false end
        if r.Position.Y<119 and not leg(-452,123.5,535,"Vào Pepper") then return false end
    elseif p.X< -318 and not shortcut then
        if p.Y>90 and not leg(-385,97.5,483,"Spirit Bear") then return false end
        if not leg(-381,71.5,453,"Xuống Coconut") then return false end
        if not leg(-332,81.5,452,"Mép bậc") then return false end
    end
    if stop() then return false end
    targetLabel.Text="→ "..name
    return travel(h,r,dest,stop,4,false)
end
local function moveThroughPath(h,r,points,dest,label,interrupt,stump)
    local ticket=trip
    local function stop()
        return ticket~=trip or (not state.autoFarm and not state.usingStation) or not state.scriptEnabled or not r.Parent
            or player.Character~=r.Parent or h.Health<=0 or (interrupt and interrupt())
    end
    targetLabel.Text=label
    if stump and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
        if not state.climbStump(h,r,stop) then
            if not stop() then task.wait(0.45) end
            return false
        end
        points={WP.cong_10}
    end
    if travel(h,r,dest,stop,4,false) then return true end
    if stop() then return false end
    targetLabel.Text=label.." • Đổi tuyến"
    local routeStart=r.Position
    for i,p in ipairs(points or {}) do
        if stop() then return false end
        if (r.Position-dest).Magnitude<6 then return true end
        if (r.Position-p).Magnitude<=WAYPOINT_SKIP_DIST then continue end
        if not travel(h,r,p,stop,4,true,false,points[i+1] or dest,points[i-1] or routeStart) and not travel(h,r,p,stop,4,false) then break end
    end
    if stop() then return false end
    local arrived=travel(h,r,dest,stop,4,false)
    if not arrived and not stop() then task.wait(0.4) end
    return arrived
end

function state.field()
    if state.autoQuest then return state.questField or selectedFields[1] end
    local b=state.boost
    if b and opt.followBoost and b.base==selectedFields[1] and b.untilTime>os.clock() then return b.name end
    return selectedFields[1]
end
local function getSelectedFieldData()
    local name=state.field()
    return name,FIELDS[name]
end
local function pressE()
	VIM:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
	task.wait(0.1)
	VIM:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function pressEWithRetry(times, interval)
	times    = times    or 3
	interval = interval or 0.3
	for i = 1, times do
		pressE()
		task.wait(interval)
	end
end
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
		if not moveWithJump(hum, hrp, plat.Position, nil) then continue end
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
			return not state.autoFarm or not autoSp or state.field()~=fieldName or capFull or hum.Health <= 0
		end)
		if not arrived then return end
	end
	local before = {}
	for _, obj in ipairs(gadgets:GetChildren()) do
		before[obj] = true
	end
	VIM:SendKeyEvent(true, Enum.KeyCode.One, false, game)
	task.wait(0.1)
	VIM:SendKeyEvent(false, Enum.KeyCode.One, false, game)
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
local tokenCache      = {}
local tokenCacheDirty = true
local lastSelectedField = nil
for _,t in ipairs(ALL_TOKENS) do if not catalog.extra[t.id] then tokenNameMap[t.id]=t.name end end
local Collectibles = CollectedFolder
local skip={}
do
    local records=setmetatable({},{__mode="k"})
    local delays={10,45,math.huge}
    local function record(t)
        local a=records[t]
        if a then
            local p=t.Position
            if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or getTexture(t)~=a.id then
                records[t]=nil
                return nil
            end
        end
        return a
    end
    function skip.allowed(t,now)
        if not t or t.Parent~=Collectibles or t.Name~="C" or not t:IsA("BasePart") then return false end
        local a=record(t)
        if a and now<a.untilTime then return false end
        local face=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
        if face and face:IsA("Decal") then
            if face.Transparency>=0.99 then
                local back=t:FindFirstChild("BackDecal")
                if not back or not back:IsA("Decal") or back.Transparency>=0.99 then return false end
            end
        elseif t.Transparency>=0.99 then return false end
        return true
    end
    function skip.mark(t,touched)
        if t.Parent~=Collectibles then return end
        local a=record(t) or {id=getTexture(t),p=t.Position,tries=0}
        a.tries+=1
        a.untilTime=touched and math.huge or os.clock()+delays[math.min(a.tries,3)]
        records[t]=a
    end
    function skip.remove(t) records[t]=nil end
end
local function rebuildTokenCache()
	tokenCache = {}
	local fieldName = state.field()
	if not fieldName then return end
	local fieldData = FIELDS[fieldName]
	if not fieldData then return end
	for _, child in ipairs(Collectibles:GetChildren()) do
		if child.Name == "C" and child:IsA("BasePart") and isInField(child.Position, fieldData) then
			tokenCache[child] = true
		end
	end
	tokenCacheDirty = false
end
state.connect(Collectibles.ChildAdded,function(child)
	if child.Name ~= "C" or not child:IsA("BasePart") then return end
	local fieldName = state.field()
	if not fieldName then return end
	local fieldData = FIELDS[fieldName]
	if fieldData and isInField(child.Position, fieldData) then
		tokenCache[child] = true
	end
end)
state.connect(Collectibles.ChildRemoved,function(child)
	tokenCache[child] = nil
	skip.remove(child)
end)
local nav={}
stage="Misc"
local function setupMisc()
	local items,blocked,hazards={}, {}, {}
	local effects,meta={},{}
	local lastTick=0
	local particles=particlesRoot
	local current,progress,best,lastMove,lastGoal,visited,count,round=nil,0,math.huge,0,nil,{},0,0
	local nextScan,nextSp=0,0
	local function flat(p) return Vector3.new(p.X,0,p.Z) end
	local function dist(a,b)
		local dx,dz=a.X-b.X,a.Z-b.Z
		return math.sqrt(dx*dx+dz*dz)
	end
    local born,bursts,plants={},{},{}
    local flights=setmetatable({},{__mode="k"})

	local owner=setmetatable({},{__mode="k"})
    local active,interlude
	local function burst(p,now,plant)
		for _,b in ipairs(bursts) do
			if plant and b.plant==plant then return b end
		end
		local b={p=p,t=now,plant=plant,seen=setmetatable({},{__mode="k"}),total=0}
		table.insert(bursts,b)
		return b
	end
    local function groupFor(x,p,now)
        if owner[x] then return owner[x] end
        local nearest,score=nil,math.huge
        for plant,center in pairs(plants) do
            local d=dist(p,center)
            if d<12 and d<score and math.abs(center.Y-p.Y)<40 then
                nearest,score=plant,d
            end
        end
        if nearest then owner[x]=burst(plants[nearest],now,nearest);return owner[x] end
        for _,b in ipairs(bursts) do
            local d=dist(p,b.p)
            if math.abs((born[x] or now)-b.t)<1.4 and d<score and d<(b.plant and 40 or 22) then
                nearest,score=b,d
            end
        end
        owner[x]=nearest or burst(p,now,nil)
        return owner[x]
    end
	local petals=setmetatable({},{__mode="k"})
	local nextBloomScan=0
	local function detached(now)
		for x,source in pairs(petals) do
			local origin=source.origin
			if not x.Parent then
				petals[x]=nil
            elseif not x:IsDescendantOf(source.plant) or dist(x.Position,origin)>3.5
                or x.Position.Y-origin.Y>3.5 then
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
					for _,part in ipairs(plant:GetDescendants()) do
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
        if x:IsDescendantOf(Collectibles) then return end
		if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
		if n=="bubble" or n=="bubblepart" then return "bubble" end
        if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
		if x:IsDescendantOf(particles) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
	end
    local cross=setmetatable({},{__mode="k"})
    local series={}
    local ownerKeys={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
    local function mine(x)
        local c=x.Color
        if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
        local node=x
        local found=false
        for _=1,4 do
            if not node or node==particles or node==workspace or node.Name=="Crosshairs" then break end
            for _,key in ipairs(ownerKeys) do
                local value=node:GetAttribute(key)
                local ref=node:FindFirstChild(key)
                if ref and ref:IsA("ValueBase") then
                    local v=ref.Value
                    if v==nil or not (v==player or v==player.Character or v==player.Name or tonumber(v)==player.UserId) then return false end
                    found=true
                end
                if value~=nil then
                    if value~=player.Name and tonumber(value)~=player.UserId then return false end
                    found=true
                end
            end
            if found then return true end
            node=node.Parent
        end
        return true
    end
    local function trackCross(x)
        if cross[x] then return end
        local now=os.clock()
        local field=getCurrentField(x) or "_"
        local group=series[field]
        local index=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
        if index~=1 and index~=2 and index~=3 then index=nil end
        if not group or now-group.time>1.5 or group.n>=3 or (index and group.used[index]) then
            group={time=now,n=0,used={}}
            series[field]=group
        end
        if not index then
            index=1
            while group.used[index] do index+=1 end
        end
        group.used[index]=true
        group.n+=1
        cross[x]={index=index,group=group}
    end
    local function add(x)
        local k=classify(x)
        if k=="effect" then effects[x]=true
        elseif k then
            if k=="precise" and mine(x) then trackCross(x) end
            items[x]=k;born[x]=os.clock()
        end
	end
	local function remove(x)
        meta[x]=nil;effects[x]=nil;items[x]=nil;blocked[x]=nil;visited[x]=nil;born[x]=nil;cross[x]=nil
	end
	local connections={}
	local function watch(root)
		if not root then return end
		table.insert(connections,root.DescendantAdded:Connect(add))
		table.insert(connections,root.DescendantRemoving:Connect(remove))
		for _,x in ipairs(root:GetDescendants()) do add(x) end
	end
    watch(particles)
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
		table.clear(items);table.clear(effects);table.clear(meta);table.clear(blocked);table.clear(born);table.clear(plants);table.clear(bursts)
	end)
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
	local previous,previousAt
    local function reset()
        previous=nil
		active=nil;interlude=nil;current=nil;lastGoal=nil;nextScan=0
		table.clear(blocked);table.clear(visited);count=0
	end
	nav.reset=reset
	state.avoidDuringMove=function(h,r)
		if not opt.mobs and not opt.red then return false end
		local _,field=getCurrentField(r)
		return nav.escape(h,r,field)
	end
	function nav.tokenTurn()
		if interlude then interlude=nil end
	end
	function nav.safe(pos,p)
		return not (opt.mobs or opt.red) or clear(pos,p)
	end
	local names={precise="Precise Bee",petal="Petal",bubble="Bubble"}
    -- Track actual part movement, including petals animated without physics.
    local function intercept(x,p,pos,ground,now)
        local a=flights[x]
        if not a then
            a={p=p,t=now,v=Vector3.new(0,0,0)}
            flights[x]=a
        end
        if a.done then return end
        local dt=now-a.t
        if dt>=0.015 then
            local v=(p-a.p)*(1/dt)
            if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
            a.p,a.t=p,now
        end
        local height=p.Y-ground
        -- Test the player's horizontal path against the previous landing estimate.
        -- A moving petal alone must not count as the player crossing the point.
        if a.landing and a.player and now-a.sampleTime<0.45 then
            local walk=flat(pos-a.player)
            local offset=flat(a.landing-a.player)
            local length2=walk:Dot(walk)
            if length2>0.0001 and length2<400 then
                local u=math.clamp(offset:Dot(walk)/length2,0,1)
                if (offset-walk*u).Magnitude<=2.2 then
                    a.done=true
                    return
                end
            end
        end
        local lead=math.clamp(height/math.max(12,-a.v.Y),0,0.42)
        local shift=flat(a.v)*lead
        if shift.Magnitude>9 then shift=shift*(9/shift.Magnitude) end
        return Vector3.new(p.X,pos.Y,p.Z)+shift,a.v.Y
    end
    function nav.step(h,r,f,exclude)
        nav.preferred=nil
		if not (opt.mobs or opt.red or opt.petal or opt.precise or opt.bubble) then
			if current or active then reset() end
			return false
		end
		local pos,now=r.Position,os.clock()
		local sampleStart=previousAt or now
        local from=previous and now-previousAt<0.25 and dist(pos,previous)<20 and previous or pos
        previous,previousAt=pos,now
        local walk=flat(pos-from)
        local function crossed(p,x)
            local start=math.clamp(((born[x] or sampleStart)-sampleStart)/math.max(0.001,now-sampleStart),0,1)
            local t=math.clamp(flat(p-from):Dot(walk)/math.max(0.001,walk:Dot(walk)),start,1)
            return dist(from+walk*t,p)<1.75
        end
        local function beyond(q,dir,allowed)
            local extra=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
            for _=1,4 do
                local finish=q+dir*extra
                if inside(finish,f) and clear(pos,finish) and (not allowed or allowed(pos,finish)) then return finish end
                extra*=0.5
            end
            return q
        end
        if opt.petal then observeBlooms(now) else active=nil;interlude=nil end
		if (opt.mobs or opt.red) and nav.escape(h,r,f) then return true end
		if not (opt.mobs or opt.red) then table.clear(hazards) end
		if not opt.precise and not opt.petal and not opt.bubble then return false end
		if count>0 and now-round>5 then table.clear(visited);count=0 end
		if interlude and now-interlude>1.2 then interlude=nil end
        local bestCost,choice,kind,batch=math.huge
        local left,goal=0,nil
        local bubble,bubbleDist=nil,math.huge
        local precise,preciseDist=nil,math.huge
        local preferredColor=false
        local avoid={}
        for x,k in pairs(items) do
            if not x.Parent then remove(x);continue end
            if k=="petal" then
                if not opt.petal or interlude or x.Transparency>=0.99 then continue end
                local p=x.Position
                local ground=f and f.pos.Y or pos.Y-3
                if p.Y<ground-5 or p.Y>ground+85 or not inside(Vector3.new(p.X,ground,p.Z),f) then continue end
                local selected=opt.petalMode~=1 and opt.petalColors[tostring(ui.petalColor(x.Color))]
                if opt.petalMode==3 and not selected then continue end
                local b=groupFor(x,p,now)
                if active and b~=active then continue end
                if not b.seen[x] then b.seen[x]=true;b.total+=1 end
                local q=intercept(x,p,pos,ground,now)
                if not q then continue end
                if not inside(q,f) then q=Vector3.new(p.X,pos.Y,p.Z) end
                local flight=flights[x]
                -- Commit only the selected petal. Never steer back across its approach line.
                if flight.axis then
                    local remaining=flat(flight.point-pos)
                    if remaining:Dot(flight.axis)<=0 or now>=flight.deadline then
                        flight.done=true
                        continue
                    end
                    if flight.refine and now>flight.started+0.015 then
                        flight.refine=false
                        local nextDir=flat(q-pos)
                        if now-flight.started<0.18 and remaining.Magnitude>3.5
                            and nextDir:Dot(flight.axis)>0.7*nextDir.Magnitude and clear(pos,q) then
                            flight.point=q
                            flight.axis=nextDir*(1/math.max(0.001,nextDir.Magnitude))
                        end
                    end
                    q=flight.point
                end
                if dist(pos,q)<=2.2 then
                    flight.done=true
                    continue
                end
                flight.landing,flight.player,flight.sampleTime=q,pos,now
                if active==b then left+=1 end
                if (blocked[x] or 0)>now then continue end
                if not clear(pos,q) then continue end
                local d=dist(pos,q)
                local priority=opt.petalMode==2 and selected==true
                if (priority and not preferredColor) or (priority==preferredColor and d<bestCost) then
                    bestCost,choice,kind,batch,preferredColor=d,x,k,b,priority
                    local dir=flight.axis or (flat(q-pos)*(1/d))
                    goal=beyond(q,dir)
                end
                continue
            end
            if not opt[k] then continue end
            local p=x.Position
            if not inside(p,f) or math.abs(p.Y-pos.Y)>10 then continue end
            if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
            local d=dist(pos,p)
            if k=="precise" then
                if not mine(x) then
                    table.insert(avoid,p)
                    continue
                end
                trackCross(x)
                if opt.preciseLast and cross[x].index~=3 then
                    table.insert(avoid,p)
                    continue
                end
                if visited[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
                if d>opt.radius and current~=x and not (count>0 and count<3) then continue end
            elseif k=="bubble" then
                if d>opt.radius then continue end
                
            else continue end
            if (blocked[x] or 0)>now then continue end
            if crossed(p,x) and math.abs(pos.Y-p.Y)<5 then
                if k=="precise" then
                    visited[x]=true;count=opt.preciseLast and 3 or count%3+1;round=now
                end
                blocked[x]=k=="bubble" and math.huge or now+0.45
                continue
            end
            if not clear(pos,p) then continue end
            if k=="precise" then
                if d<preciseDist then precise,preciseDist=x,d end
            elseif d<bubbleDist then bubble,bubbleDist=x,d end
		end
		if active then
			if left>0 then active.empty=nil else active.empty=active.empty or now end
			if (active.empty and now-active.empty>=0.38) or now-active.t>12 then
				active=nil;interlude=now;choice=nil
			end
		end
        if precise then
            choice,kind,batch,goal=precise,"precise",nil,precise.Position
            if #avoid>0 then
                local function misses(a,b)
                    local line=flat(b-a)
                    for _,p in ipairs(avoid) do
                        local u=math.clamp(flat(p-a):Dot(line)/math.max(0.001,line:Dot(line)),0,1)
                        if u>0 and dist(a+line*u,p)<3.2 then return false end
                    end
                    return true
                end
                if not misses(pos,goal) then
                    local line=flat(goal-pos)
                    local side=Vector3.new(-line.Z,0,line.X)*(1/math.max(1,line.Magnitude))
                    local via,shortest=nil,math.huge
                    for _,p in ipairs(avoid) do
                        for _,offset in ipairs({5,-5,8,-8,12,-12}) do
                            local q=Vector3.new(p.X,pos.Y,p.Z)+side*offset
                            local length=dist(pos,q)+dist(q,goal)
                            if length<shortest and inside(q,f) and clear(pos,q) and clear(q,goal)
                                and misses(pos,q) and misses(q,goal) then via,shortest=q,length end
                        end
                    end
                    if via then goal=via else current=nil;lastGoal=nil;return false end
                else
                    goal=beyond(goal,flat(goal-pos)*(1/math.max(0.001,preciseDist)),misses)
                end
            else
                goal=beyond(goal,flat(goal-pos)*(1/math.max(0.001,preciseDist)))
            end
        else
            if bubble and (not choice or bubbleDist<bestCost) then
                choice,kind,batch,goal,bestCost=bubble,"bubble",nil,beyond(bubble.Position,flat(bubble.Position-pos)*(1/math.max(0.001,bubbleDist))),bubbleDist
            end
            if choice or active then
                local token,n,priority=nav.bestToken(r,f,exclude)
                if priority and (not choice or dist(pos,token.Position)<=bestCost) then
                    nav.preferred={token,n}
                    current=nil;lastGoal=nil
                    return false
                end
            end
        end

			if ui.live.Text~="" then ui.live.Text="" end


		if not choice then
			current=nil
            if opt.petal and opt.digBloom and not active and not interlude and f then
                local plant,point,nearest=nil,nil,math.huge
                for tree,center in pairs(plants) do
                    local q=Vector3.new(center.X,pos.Y,center.Z)
                    local d=dist(pos,q)
                    if not tree.Parent or d>opt.radius or d>=nearest or not inside(q,f) or not clear(pos,q) then continue end
                    local spent=false
                    for _,b in ipairs(bursts) do if b.plant==tree then spent=true;break end end
                    if not spent and (blocked[tree] or 0)<=now then plant,point,nearest=tree,q,d end
                end
                if plant then
                    if nav.tree~=plant or nearest<nav.treeBest-0.6 then
                        nav.tree,nav.treeBest,nav.treeAt=plant,nearest,now
                    elseif now-nav.treeAt>(nearest<=4 and 12 or 2) then
                        blocked[plant]=now+5;nav.tree=nil;return false
                    end
                    targetLabel.Text="Đào cây Petal"
                    if nearest>4 then go(h,point,now)
                    else state.digBloomOnce(now) end
                    return true
                end
            end
            nav.tree=nil;lastGoal=nil
			return false
		end
		if batch then active=batch end
        if batch then
            local flight=flights[choice]
            if not flight.axis then
                local dir=flat(flight.landing-pos)
                flight.axis=dir*(1/math.max(0.001,dir.Magnitude))
                flight.point=flight.landing
                flight.started=now
                flight.refine=flight.v.Magnitude<0.01
                flight.deadline=now+math.clamp(dir.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
            end
            current=choice
            targetLabel.Text="Petal • "..math.floor(dist(pos,goal)).." stud"
            go(h,goal,now)
            return true
        end
		local d=dist(pos,choice.Position)
		if current~=choice or d<best-0.6 then current=choice;progress=now;best=d
		elseif now-progress>1.15 then blocked[choice]=now+1.2;current=nil;lastGoal=nil;return false end
		targetLabel.Text=names[kind].." • "..math.floor(d).." stud"
        go(h,goal,now)
		return true
	end
end
setupMisc()
do
    local route={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
    local field,goal,last,index,stamp,sent=nil,nil,nil,0,0,0
    local function distance(a,b)
        return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
    end
    function nav.stopPatrol()
        goal=nil
    end
    function nav.patrol(h,r,f)
        local p,now=r.Position,os.clock()
        if field~=f then field,goal,index=f,nil,0 end
        local turn=math.clamp(h.WalkSpeed*0.13,4,12)
        if goal then
            if distance(last,p)>1 then last,stamp=p,now end
            if distance(p,goal)>turn and now-stamp<0.65 and nav.safe(p,goal) then
                if now-sent>0.45 then h:MoveTo(goal);sent=now end
                return
            end
            goal=nil
        end
        for _,scale in ipairs({0.29,0.15}) do
            for _=1,#route do
                index=index%#route+1
                local offset=route[index]
                local q=Vector3.new(f.pos.X+offset[1]*f.sizeX*scale,p.Y,f.pos.Z+offset[2]*f.sizeZ*scale)
                if distance(p,q)>turn+1 and isInField(q,f) and nav.safe(p,q) then
                    goal,last,stamp,sent=q,p,now,now
                    h:MoveTo(q)
                    return
                end
            end
        end
        h:Move(Vector3.zero,false)
    end
end

local function findBestTokenFast(hrp, fieldData, excludeToken)
	if tokenCacheDirty then rebuildTokenCache() end
	local now=os.clock()
	local bPri, bPriD = nil, math.huge
	local bNor, bNorD = nil, math.huge
	for child in pairs(tokenCache) do
		if child ~= excludeToken and skip.allowed(child,now)
			and child.Parent and isInField(child.Position, fieldData) and nav.safe(hrp.Position,child.Position) then
            local ok, dist = pcall(function()
                local delta=hrp.Position-child.Position
                return math.sqrt(delta.X*delta.X+delta.Z*delta.Z)
            end)
			if ok then
				local tex = getTexture(child)
				if tex and tokenPriorityMap[tex] then
					if dist < bPriD then bPri, bPriD = child, dist end
				else
					if dist < bNorD then bNor, bNorD = child, dist end
				end
			end
		end
	end
	if bPri then local t = getTexture(bPri); return bPri, (t and tokenNameMap[t] or "⭐"), true end
	if bNor then local t = getTexture(bNor); return bNor, (t and tokenNameMap[t] or "🍯"), false end
	return nil, nil, false
end
nav.bestToken=findBestTokenFast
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
			if (name=="Mountain Top Field" or name=="Coconut Field" or name=="Pepper Patch") and color=="Red Cannon" then cost-=80 end
			if cost<score and (walk<range or rise>70) then
				best,platform,score=color,pad,cost
			end
		end
		return best,platform
	end
	local function approach(h,r,pad,stop)
        local function abort() return not pad.Parent or stop() end
        if not travel(h,r,pad.Position,abort,3,false) or abort() then return false end
        h:Move(Vector3.zero)
        task.wait(0.15)
        return not abort() and horizontal(pad.Position-r.Position).Magnitude<6 and math.abs(pad.Position.Y-r.Position.Y)<7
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
			return not state.scriptEnabled or not opt.air or (not state.autoFarm and not state.usingStation) or not r.Parent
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
local function hiveAmount(dest)
	local all=workspace:FindFirstChild("Balloons")
	local folder=all and all:FindFirstChild("HiveBalloons")
	if not folder then return nil end
	local sum,unresolved=0,false
	for _,b in ipairs(folder:GetChildren()) do
		local root=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
		if not root then unresolved=true; continue end
		local delta=root.Position-dest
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
do
    local replicated=game:GetService("ReplicatedStorage")
    local cache,tiles,records,loadedAt,tilesAt
    local function module(name)
        local obj=replicated:FindFirstChild(name) or replicated:FindFirstChild(name,true)
        if not obj or not obj:IsA("ModuleScript") then return end
        local ok,res=pcall(require,obj)
        if ok and type(res)=="table" then return res end
    end
    local function read(obj,method,key)
        if not obj or type(obj[method])~="function" then return end
        local ok,v
        if key==nil then ok,v=pcall(obj[method]) else ok,v=pcall(obj[method],key) end
        if ok and type(v)=="table" then return v end
        if key==nil then ok,v=pcall(obj[method],obj) else ok,v=pcall(obj[method],obj,key) end
        if ok and type(v)=="table" then return v end
    end
    local function serverNow()
        local value=workspace:FindFirstChild("OsTime")
        local n=value and tonumber(value.Value)
        if n and n>1000000000 then return n end
        return workspace:GetServerTimeNow()
    end
    local function refreshStats()
        local now=os.clock()
        if not loadedAt or now-loadedAt>15 then
            loadedAt=now
            cache=cache or module("ClientStatCache")
        end
        if opt.followBoost and not tiles and (not tilesAt or now-tilesAt>15) then
            tilesAt=now
            tiles=module("BuffTileModule")
        end
        local stats=read(cache,"Get") or (cache and cache.ToyTimes and cache) or {}
        local times=stats.ToyTimes
        if type(times)~="table" then times=read(cache,"Get","ToyTimes") end
        if type(times)=="table" and times.ToyTimes then times=times.ToyTimes end
        if type(times)=="table" and not times.CoreStats and not times.Eggs then records=times else records=nil end
        return stats
    end
    local function buttonState(e)
        if not e.pad then return end
        local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if not root or (root.Position-e.pad.Position).Magnitude>6 then return end
        local screen=pg:FindFirstChild("ScreenGui")
        local button=screen and screen:FindFirstChild("ActivateButton")
        local box=button and button:FindFirstChild("TextBox")
        if not box or not button.Visible then return end
        local text=box.Text:lower():gsub("<[^>]+>","")
        local name=e.name:lower()
        if not text:find(name,1,true) or text:find("ticket") or text:find("cost") or text:find("buy") then return end
        if name=="field booster" and (text:find("blue") or text:find("red")) then return end
        local h,m,s=text:match("(%d+):(%d%d):(%d%d)")
        if not h then m,s=text:match("(%d+):(%d%d)") end
        if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
        local hours,mins,secs=text:match("(%d+)%s*h"),text:match("(%d+)%s*m"),text:match("(%d+)%s*s")
        local duration=(tonumber(hours) or 0)*3600+(tonumber(mins) or 0)*60+(tonumber(secs) or 0)
        if duration>0 then return duration end
        if text:find("%d") or text:find("wait") or text:find("cooldown") or text:find("require") then return end
        if text:find("use "..name,1,true) or text:find("use the "..name,1,true) then return 0 end
    end
    local function wealthRemaining(entry,now)
        local seen=buttonState(entry)
        if seen and seen<=3600 then
            entry.wealthUntil=now+seen
        elseif not entry.wealthUntil then
            entry.wealthUntil=now+math.max(0,3600-time())
        end
        local stamp=records and records[entry.name]
        if type(stamp)=="table" then stamp=stamp.LastUse or stamp.Time or stamp.LastUsed end
        stamp=tonumber(stamp)
        if stamp and stamp>1e12 then stamp=stamp/1000 end
        if stamp and stamp>now-3600 and stamp<=now and stamp>(entry.wealthStamp or 0) then
            entry.wealthStamp=stamp
            if not seen then entry.wealthUntil=math.max(entry.wealthUntil,stamp+3600) end
        end
        return math.clamp(math.ceil(entry.wealthUntil-now),0,3600)
    end
    local function remaining(entry,toy,now)
        if entry.name=="Wealth Clock" then return wealthRemaining(entry,now) end
        if not toy or toy:FindFirstChild("CostType") or toy:FindFirstChild("CostAmount") then return end
        local cooldown=toy:FindFirstChild("Cooldown")
        local period=cooldown and tonumber(cooldown.Value)
        if not period or period<=0 then return end
        local seen=buttonState(entry)
        if seen and seen>0 and seen<=period+1 then entry.observedUntil=now+seen end
        if entry.observedUntil and entry.observedUntil>now then return math.ceil(entry.observedUntil-now) end
        local stamp=records and records[entry.name]
        if stamp==nil then
            local folder=player:FindFirstChild("ToyTimes")
            local v=folder and folder:FindFirstChild(entry.name)
            if v then stamp=v.Value elseif records then return 0
            elseif entry.knownUntil and entry.knownUntil>now then return math.ceil(entry.knownUntil-now)
            elseif seen==0 then return 0 else return end
        end
        if type(stamp)=="table" then stamp=stamp.LastUse or stamp.Time or stamp.LastUsed end
        stamp=tonumber(stamp)
        if not stamp then return end
        if stamp==0 then return 0 end
        if stamp>1e12 then stamp=stamp/1000 end
        if stamp<1000000000 or stamp>now+10 then return end
        entry.knownUntil=period+stamp
        return math.max(0,math.ceil(entry.knownUntil-now))
    end
    local function formatTime(n)
        if not n then return "Chưa rõ" end
        if n<=0 then return "Sẵn sàng" end
        return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
    end
    local function expiry(t,now)
        if type(t)~="table" then return end
        local finish=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
        local start=tonumber(t.TimerStart or t.StartTime or t.Start)
        local duration=tonumber(t.TimerDur or t.Duration or t.Dur)
        if not finish and start and duration then finish=start+duration end
        if finish and finish>now and finish<now+86400 then return finish end
        if start and duration and start>0 and start<1000000000 and duration>0 and duration<=86400 then
            local timer=workspace:FindFirstChild("ServerTime")
            local t0=timer and tonumber(timer.Value)
            if t0 and t0>=start and t0<start+duration then return now+start+duration-t0 end
        end
    end
    local function buffSnapshot(stats,now)
        local out={}
        for name in pairs(FIELDS) do
            local label=name.." Boost"
            local data=type(stats.FieldBoosts)=="table" and stats.FieldBoosts[name]
            local buffs=stats.ActiveBuffs or stats.Buffs
            local finish=expiry(data,now) or expiry(type(buffs)=="table" and buffs[label],now)
            if not finish and tiles then
                local tile=read(tiles,"GetBuffTile",label)
                finish=expiry(tile,now) or expiry(tile and tile.Timer,now)
            end
            if finish then out[name]=finish end
        end
        return out
    end
    local snapshot={}
    local function refresh()
        if not state.readingStats then
            state.readingStats=true
            task.spawn(function()
                local ok,data=pcall(refreshStats)
                if ok then state.machineStats=data else records=nil end
                state.readingStats=false
            end)
        end
        local stats=state.machineStats or {}
        local now=serverNow()
        local folder=workspace:FindFirstChild("Toys")
        local ready=false
        for _,entry in ipairs(ui.stations) do
            local toy=folder and folder:FindFirstChild(entry.name)
            local pad=toy and toy:FindFirstChild("Platform")
            entry.pad=pad and pad:IsA("BasePart") and pad or nil
            local cd=toy and toy:FindFirstChild("Cooldown")
            entry.free=toy and (entry.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not toy:FindFirstChild("CostType") and not toy:FindFirstChild("CostAmount")
            entry.left=remaining(entry,toy,now)
            entry.sample=os.clock()
            ready=ready or entry.left~=nil
            local status=formatTime(entry.left)
            if not entry.pad and entry.name~="Wealth Clock" then status="Thiếu máy"
            elseif entry.pad and not entry.free then status="Bỏ qua"
            elseif (entry.left or 0)==0 and (entry.retry or 0)>os.clock() then status="Thử lại sau"
            elseif entry.left==nil then status=state.usingStation==entry and "Đang kiểm tra" or "Cần đến máy" end
            entry.clock.Text=status
            entry.clock.TextColor3=status=="Sẵn sàng" and Color3.fromRGB(107,232,177) or Color3.fromRGB(219,226,239)
        end
        ui.stationCounts()
        if opt.followBoost then
            local ok,buffs=pcall(buffSnapshot,stats,now)
            if ok then snapshot=buffs end
        end
        if state.boost and (not opt.followBoost or state.boost.untilTime<=os.clock() or state.boost.expires<=now or state.boost.base~=selectedFields[1]) then state.boost=nil end
        if state.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..state.oneShot.ok.."/"..state.oneShot.total.."   "..(state.usingStation and state.usingStation.short or "")
        elseif state.boost then
            ui.stationInfo.Text="Buff • "..state.boost.name.."   "..formatTime(math.ceil(state.boost.expires-now))
        elseif state.note and os.clock()<state.noteUntil then ui.stationInfo.Text=state.note
        elseif not ready then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
        elseif not opt.autoBooster and not opt.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
        else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
    end
    local function note(text)
        state.note=text;state.noteUntil=os.clock()+6
        ui.stationInfo.Text=text
    end
    local function enabled()
        local screen=pg:FindFirstChild("ScreenGui")
        local button=screen and screen:FindFirstChild("ActivateButton")
        if button and button.Visible then return true end
        if (state.autoQuest and state.autoFarm) or state.oneShot or state.boost or state.usingStation then return true end
        if not state.minimized and state.activeTab=="misc" and os.clock()>=(state.resumeUI or 0) then return true end
        for _,e in ipairs(ui.stations) do if opt[e.key] and opt[e.master] then return true end end
        return false
    end
    task.spawn(function()
        while state.scriptEnabled do
            if enabled() then
                local ok,err=pcall(refresh)
                if not ok then
                    for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
                    note("Không đọc được cooldown")
                    if not state.stationError then warn(err);state.stationError=true end
                end
            end
            task.wait(1)
        end
    end)
    local nextCheck=0
    local function available(e)
        return opt[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
            and not UIS:GetFocusedTextBox() and buttonState(e)==0
            and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
    end
    local function eligible(e)
        if not available(e) then return false end
        if state.oneShot then return state.oneShot.pending[e]==true end
        return opt[e.master] and not (e.booster and state.boost and opt.followBoost)
    end
    local function endRun()
        local run=state.oneShot
        if not run then return end
        state.oneShot=nil
        ui.once.Text="Use All"
        note("Use All • Đã xác nhận "..run.ok.."/"..run.total.." máy")
    end
    ui.once.Activated:Connect(function()
        if state.oneShot then endRun();return end
        if state.usingStation then note("Đang sử dụng máy, hãy đợi hoàn tất");return end
        refresh()
        local run={pending={},total=0,ok=0}
        local chosen=0
        for _,e in ipairs(ui.stations) do
            if opt[e.key] then chosen+=1 end
            if available(e) then run.pending[e]=true;run.total+=1 end
        end
        if run.total==0 then
            note(chosen==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
            return
        end
        state.oneShot=run
        ui.once.Text="Dừng Use All"
        nextCheck=0
    end)
    local function nearest(r)
        if returningToHive or state.usingStation or os.clock()<nextCheck then return end
        if capFull and state.autoFarm then return end
        if not state.autoFarm and hivePrompt()=="running" then return end
        local best,distance=nil,math.huge
        for _,e in ipairs(ui.stations) do
            if eligible(e) then
                local d=(e.pad.Position-r.Position).Magnitude
                if d<distance then best,distance=e,d end
            end
        end
        if not best and state.oneShot then endRun() end
        return best
    end
    function state.stationDue(r)
        if os.clock()<(state.nextMachinePoll or 0) then return false end
        state.nextMachinePoll=os.clock()+0.5
        return nearest(r)~=nil
    end
    local function prompt(e)
        if UIS:GetFocusedTextBox() then return false end
        return buttonState(e)==0
    end
    function state.visitStation(h,r)
        local e=nearest(r)
        if not e then return false end
        local pad,ticket,base=e.pad,trip,selectedFields[1]
        local confirmed=false
        local run=state.oneShot
        local function cancel()
            return ticket~=trip or not state.scriptEnabled or returningToHive or (capFull and state.autoFarm)
                or state.oneShot~=run or (not run and not opt[e.master])
                or not opt[e.key] or not pad.Parent or not r.Parent or player.Character~=r.Parent or h.Health<=0
                or base~=selectedFields[1] or pad.Parent:FindFirstChild("CostType")~=nil or pad.Parent:FindFirstChild("CostAmount")~=nil
        end
        state.usingStation=e
        local function visit()
            if cancel() or not eligible(e) or e.pad~=pad or not prompt(e) then return end
            local before=snapshot
            local pressed=os.clock()
            pressE()
            repeat
                task.wait(0.2)
                if cancel() then return end
                if e.left and e.left>0 and e.sample>pressed then
                    confirmed=true
                    if e.booster and opt.followBoost then
                        for name,finish in pairs(snapshot) do
                            if finish>(before[name] or 0)+1 then
                                state.boost={name=name,expires=finish,base=base,untilTime=os.clock()+finish-serverNow()}
                                note("Buff • "..name)
                                return true
                            end
                        end
                    else
                        note("Đã dùng "..e.short)
                        return true
                    end
                end
            until os.clock()-pressed>5
            if confirmed then
                note("Đã dùng "..e.short.." • Chưa xác định được field buff")
                return true
            end
        end
        local ok,done=pcall(visit)
        state.usingStation=nil
        if run and run==state.oneShot then
            run.pending[e]=nil
            if ok and done then run.ok+=1 end
            if not next(run.pending) then endRun() end
        end
        nextCheck=os.clock()+1
        if not ok then warn("BeeField station",done) end
        if (not ok or not done) and (not run or run==state.oneShot or not next(run.pending)) then
            if not cancel() or confirmed or (run and not next(run.pending)) then e.retry=os.clock()+45 end
            if not cancel() then note("Chưa xác nhận "..e.short.." • Thử lại sau") end
        end
        return true
    end
end

local hiveChecked = false
local function toggleFarm()
	nav.stopPatrol()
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
	if not state.autoFarm then state.questField=nil;state.plannedQuest=nil;state.retryQuest=nil end
	updateFarmStatus(state.autoFarm)
end
local function setupQuests()
    local u,c=UDim2.fromOffset,Color3.fromRGB
    local function card(parent,x,y,w,h)
        local f=Instance.new("Frame",parent)
        f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
        f.BackgroundColor3=c(21,55,94);createUICorner(f,7)
        return f
    end
    local function label(parent,x,y,w,h,size,text,color)
        local l=Instance.new("TextLabel",parent)
        l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
        l.TextColor3=color or c(249,247,247);l.Font=Enum.Font.GothamMedium;l.TextSize=size
        l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
        l.Text=text
        return l
    end
    local panel=card(farmTab,253,231,237,32)
    label(panel,8,0,82,32,12,"Auto Quest")
    local open=makeBtn(panel,u(139,3),u(94,26),"Danh sách ›")
    open.TextSize=12;open.BackgroundColor3=c(63,114,175);createUICorner(open,5)
    local drawer=card(farmTab,510,-65,338,335)
    drawer.Visible=false
    local title=label(drawer,14,4,275,32,15,"Danh sách quest")
    local close=makeBtn(drawer,u(302,6),u(28,26),"×")
    close.TextSize=18;createUICorner(close,5)
    local function showList(on)
        drawer.Visible=on
        open.Text=on and "Thu gọn ‹" or "Danh sách ›"
    end
    open.Activated:Connect(function() showList(not drawer.Visible) end)
    close.Activated:Connect(function() showList(false) end)
    local note=label(drawer,12,305,314,26,12,"Mở Quests trong game để đồng bộ",c(219,226,239))
    local list=Instance.new("ScrollingFrame",drawer)
    list.Position=u(10,40);list.Size=u(318,263);list.BackgroundTransparency=1
    list.BorderSizePixel=0;list.ScrollBarThickness=4;list.CanvasSize=u(0,0)
    local stats=card(farmTab,253,99,237,127)
    targetLabel.Parent=stats
    targetLabel.Position=u(4,2);targetLabel.Size=u(229,19)
    targetLabel.TextSize=11;targetLabel.TextTruncate=Enum.TextTruncate.AtEnd
    targetLabel.BackgroundTransparency=1
    local line=card(stats,124,25,1,96);line.BackgroundColor3=c(52,94,142)
    local muted=c(219,226,239)
    local honeyGold=c(255,208,83)
    local ratePanel=card(stats,126,22,108,103)
    ratePanel.BackgroundColor3=c(17,45,78)
    local function metric(x,y,w,key,ink)
        label(stats,x,y,w,11,10,key,ink==honeyGold and honeyGold or (x>=126 and c(219,226,239) or muted))
        return label(stats,x,y+11,w,14,11,"—",ink)
    end
    local selected=metric(7,24,114,"Field đã chọn")
    local farming=metric(7,51,114,"Field đang farm",c(249,247,247))
    local current=metric(7,78,114,"Quest đang làm")
    local liveRate=label(stats,7,112,115,13,10,"P/s —  H/s —",c(249,247,247))
    liveRate.RichText=true
    liveRate.BackgroundTransparency=0
    liveRate.BackgroundColor3=c(17,45,78)
    liveRate.TextXAlignment=Enum.TextXAlignment.Center
    createUICorner(liveRate,4)
    current.Size=u(114,22);current.TextWrapped=true;current.TextYAlignment=Enum.TextYAlignment.Top
    local rates={}
    for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
        rates[i]=metric(131,24+(i-1)*25,104,k,i%2==0 and honeyGold or c(249,247,247))
    end
    local rows,chosen,blocked,repeatNpc={},{},{},{}
    state.questChoices=chosen
    local npcs={"Polar Bear","Bucko Bee","Riley Bee"}
    local zones={
        MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
        ["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
        ["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
        PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
        ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
        ["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
    }
    local function clean(s)
        return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
    end
    local function texts(node)
        local result={}
        local function add(x)
            if x:IsA("TextLabel") or x:IsA("TextButton") then
                local t=clean(x.Text)
                if t~="" then table.insert(result,t) end
            end
        end
        add(node)
        for _,x in ipairs(node:GetDescendants()) do add(x) end
        return result
    end
    local function screen() return pg:FindFirstChild("ScreenGui") end
    local function recurring(q)
        return q.npc~=nil and table.find(npcs,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
    end
    local function readQuests()
        local root=screen()
        local menus=root and root:FindFirstChild("Menus")
        local tab=menus and menus:FindFirstChild("Quests",true)
        local content=tab and (tab:FindFirstChild("Content",true) or tab)
        local out={}
        if not content then return out end
        local nodes=content:GetDescendants()
        local headers={}
        for _,bar in ipairs(nodes) do
            if bar.Name~="TitleBar" and not (bar.Name=="Title" and not bar.Parent:FindFirstChild("TitleBar") and bar.Parent.Name~="TitleBar") then continue end
            local card=bar.Parent
            local name=""
            for _,s in ipairs(texts(bar)) do if #s>#name then name=s end end
            if #name<3 or name=="Quests" or out[name] then continue end
            local q={name=name,tasks={}}
            if bar:IsA("GuiObject") then
                table.insert(headers,{y=bar.AbsolutePosition.Y,q=q})
            end
            for _,npc in ipairs(npcs) do if name:find(npc,1,true) then q.npc=npc end end
            if not q.npc then
                local giver=name:match("^(.-)'s ") or name:match("^(.-)’s ")
                local folder=giver and workspace:FindFirstChild("NPCs")
                if folder and folder:FindFirstChild(giver) then q.npc=giver end
            end
            local stats=state.machineStats
            local active=stats and type(stats.Quests)=="table" and stats.Quests.Active
            if type(active)=="table" then
                for key,item in pairs(active) do
                    if type(item)=="table" and (key==name or item.Name==name or item.Title==name) then
                        for _,npc in ipairs(npcs) do
                            if item.NPC==npc or item.Giver==npc then q.npc=npc end
                        end
                    end
                end
            end
            local seen,finished=0,0
            local processed={}
            for _,x in ipairs(card:GetDescendants()) do
                if x==bar or x:IsDescendantOf(bar) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
                local t=clean(x.Text):lower():gsub(",","")
                if t=="" then continue end
                local row=x.Parent
                if row~=card and not processed[row] then
                    local combined=table.concat(texts(row)," "):lower():gsub(",","")
                    local _,n=combined:gsub("%d+%s*/%s*%d+","")
                    if (n==1 and not combined:find("complete!",1,true)) or (n==0 and combined:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
                        t=combined;processed[row]=true
                    end
                elseif processed[row] then continue end
                local a,b=t:match("(%d+)%s*/%s*(%d+)")
                local done=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
                if t:find("talk to",1,true) or t:find("return to",1,true) then
                    for _,npc in ipairs(npcs) do
                        if t:find(npc:lower(),1,true) then q.npc=npc;q.ready=true end
                    end
                end
                if a or done or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
                    seen+=1
                    if done then finished+=1;continue end
                    local line=t
                    if a and not t:find("%a") and x.Parent~=card then line=table.concat(texts(x.Parent)," "):lower():gsub(",","") end
                    table.insert(q.tasks,line)
                end
            end
            q.ready=q.ready or (seen>0 and seen==finished) or name:lower():find("complete!",1,true)~=nil
            out[name]=q
        end
        -- Match rendered rows to title positions even when progress and title are siblings.
        table.sort(headers,function(a,b)return a.y<b.y end)
        if #headers>0 and (#headers==1 or headers[1].y<headers[#headers].y) then
            local lines={}
            for _,x in ipairs(nodes) do
                if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
                local t=clean(x.ContentText or x.Text):lower():gsub(",","")
                if t=="" then continue end
                local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
                local lo,hi=1,#headers
                while lo<hi do
                    local m=math.ceil((lo+hi)/2)
                    if headers[m].y<=y then lo=m else hi=m-1 end
                end
                local head=headers[lo]
                if y<=head.y or t==head.q.name:lower():gsub(",","") then continue end
                if t:find("talk to",1,true) or t:find("return to",1,true) then
                    for _,npc in ipairs(npcs) do
                        if t:find(npc:lower(),1,true) and (not head.q.npc or head.q.npc==npc) then
                            head.q.npc=npc;head.q.handIn=true;head.q.ready=true
                        end
                    end
                end
                local action=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ")
                if action or t:match("^%d+%s*/") or t=="complete!" then
                    lines[head]=lines[head] or {}
                    table.insert(lines[head],{y=y,t=t,action=action})
                end
            end
            for head,rows in pairs(lines) do
                table.sort(rows,function(a,b)return a.y<b.y end)
                local tasks={}
                local completed,unresolved=0,0
                local seen={}
                for _,row in ipairs(rows) do
                    local t=row.t
                    if not row.action then continue end
                    if not t:find("/") and not t:find("complete!",1,true) then
                        local best=24
                        local suffix=""
                        for _,other in ipairs(rows) do
                            local d=math.abs(other.y-row.y)
                            if not other.action and d<best then best=d;suffix=" "..other.t end
                        end
                        t=t..suffix
                    end
                    local a,b=t:match("(%d+)%s*/%s*(%d+)")
                    if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then completed+=1;continue end
                    if not a then unresolved+=1 end
                    if a and not seen[t] then seen[t]=true;table.insert(tasks,t) end
                end
                if head.q.handIn then table.clear(head.q.tasks);head.q.ready=true
                elseif #tasks==0 and completed>0 and unresolved==0 and #head.q.tasks==0 then
                    head.q.ready=true
                elseif #tasks>0 then
                    head.q.ready=false
                    for _,line in ipairs(head.q.tasks) do
                        if not seen[line] and not line:match("^%d+%s*/") and not line:find("complete!",1,true) and not line:match("^collect ") and not line:match("^defeat ") then
                            table.insert(tasks,line)
                        end
                    end
                    head.q.tasks=tasks
                end
            end
        end
        return out
    end
    local function timer(sp)
        local timerGui=sp:FindFirstChild("TimerGui",true)
        local label=timerGui and timerGui:FindFirstChild("TimerLabel",true)
        if timerGui and timerGui.Enabled and label and label.Visible then
            local t=clean(label.Text)
            local h,m,s=t:match("(%d+):(%d+):(%d+)")
            if not h then m,s=t:match("(%d+):(%d+)") end
            if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
        end
        local stats=state.machineStats
        local times=stats and stats.MonsterTimes
        local last=type(times)=="table" and tonumber(times[sp.Name])
        local cd=sp:FindFirstChild("Cooldown")
        if last and cd and last>1e9 then return math.max(0,math.ceil(last+cd.Value-workspace:GetServerTimeNow())) end
    end
    local respawns,checked,defer={},{},{}
    local probe
    local function species(id)
        if id:find("Mantis") then return "mantis" end
        if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
        if id:find("Rose") then return "scorpion" end
        if id=="Spider Cave" then return "spider" end
        return "ladybug"
    end
    local function mobs(all)
        local now=os.clock()
        local needed={}
        for name,q in pairs(all) do
            if not chosen[name] or q.ready then continue end
            for _,t in ipairs(q.tasks) do
                if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
                for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
                    if t:find(k,1,true) then needed[k=="rhino" and "rhino beetle" or k]=name end
                end
            end
        end
        local live,waits={},{}
        local function put(name,field,left)
            if not field or not left then return end
            if left==0 then
                live[name]=live[name] or {};live[name][field]=true
            else waits[name]=math.min(waits[name] or math.huge,left) end
        end
        local folder=workspace:FindFirstChild("MonsterSpawners")
        local nextProbe
        for id,field in pairs(zones) do
            local kind=species(id)
            local sp=folder and folder:FindFirstChild(id)
            local left=sp and timer(sp)
            if left and left>0 then
                respawns[id]=now+left
                checked[id]=nil
            elseif respawns[id] then
                left=math.max(0,math.ceil(respawns[id]-now))
            end
            put(kind,field,left)
            if not needed[kind] then checked[id]=nil;continue end
            if left~=nil or checked[id] or (defer[id] or 0)>now or (blocked[field] or 0)>now then continue end
            if probe and probe.id==id then
                if now-probe.start>75 then defer[id]=now+90 else nextProbe=probe end
            elseif not nextProbe and FIELDS[field] then
                nextProbe={id=id,field=field,start=now}
            end
        end
        probe=nextProbe
        if probe then probe.quest=needed[species(probe.id)] end
        for _,mob in ipairs(monsters:GetChildren()) do
            local part=getBeePartFromModel(mob)
            if part then
                for _,name in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
                    if mob.Name:lower():find(name,1,true) then
                        local field=getCurrentField(part)
                        put(name,field,0)
                    end
                end
            end
        end
        return live,waits
    end
    function state.checkSpawn(h,r,field)
        if not state.autoQuest or not probe or probe.field~=field then return false end
        local p=probe
        local folder=workspace:FindFirstChild("MonsterSpawners")
        local sp=folder and folder:FindFirstChild(p.id)
        local goal=FIELDS[field].pos
        if sp then
            local part=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
            if part then goal=part.Position end
        end
        local diff=goal-r.Position
        local d=Vector3.new(diff.X,0,diff.Z).Magnitude
        targetLabel.Text="Kiểm tra • "..p.id
        if d>14 then
            p.arrived=nil
            if not p.move or os.clock()-p.move>0.5 then
                p.move=os.clock()
                h:MoveTo(Vector3.new(goal.X,r.Position.Y,goal.Z))
            end
        else
            p.arrived=p.arrived or os.clock()
            if os.clock()-p.arrived>=3 then
                if sp then checked[p.id]=true else defer[p.id]=os.clock()+90 end
                probe=nil
            end
        end
        return true
    end
    local function plan(all,live,waits,now)
        local scores,progress={},{}
        local owners,owner={},nil
        local general=false
        local soon,turn
        local function offer(field,t,weight)
            if not field or not FIELDS[field] or (blocked[field] or 0)>now then return end
            scores[field]=(scores[field] or 0)+weight
            progress[field]=progress[field] or {}
            table.insert(progress[field],t)
            if not owners[field] or weight>owners[field].weight then owners[field]={name=owner,weight=weight} end
        end
        for name,q in pairs(all) do
            if not chosen[name] then continue end
            owner=name
            if q.ready and q.npc and (blocked[q.npc] or 0)<=now then turn=turn or q end
            for _,t in ipairs(q.tasks) do
                if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
                if t:find("defeat") or t:find("kill") then
                    for _,kind in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
                        if not t:find(kind,1,true) and not (kind=="rhino beetle" and t:find("rhino")) then continue end
                        for field in pairs(live[kind] or {}) do offer(field,t,3) end
                        if waits[kind] and (not soon or waits[kind]<soon.time) then soon={name=kind,time=waits[kind]} end
                    end
                elseif t:find("pollen") or t:find("goo ") or t:find("token") then
                    if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("goo ") or t:find("feed ") then continue end
                    local field
                    for f in pairs(FIELDS) do
                        if t:find(f:lower(),1,true) and (not field or #f>#field) then field=f end
                    end
                    if not field and not t:find(" from ") and not t:find(" in ") then
                        if t:find("red pollen") then field="Rose Field"
                        elseif t:find("blue pollen") then field="Pine Tree Forest"
                        elseif t:find("white pollen") then field="Spider Field"
                        elseif t:find("pollen") or t:find("collect %d+ tokens") then general=name end
                    end
                    offer(field,t,1)
                end
            end
        end
        local best,score=nil,0
        for field,n in pairs(scores) do
            if n>score or (n==score and field==state.questField) then best,score=field,n end
        end
        if best then table.sort(progress[best]) elseif general then return selectedFields[1],"general",turn,soon,general end
        return best,best and table.concat(progress[best],"|"),turn,soon,best and owners[best].name
    end
    local function inherit(all)
        for name,q in pairs(all) do
            local pending=q.npc and repeatNpc[q.npc]
            if not pending or not recurring(q) then continue end
            if os.clock()>pending.expires then repeatNpc[q.npc]=nil;continue end
            if (not all[pending.old] and not pending.before[name]) or (name==pending.old and pending.removed and not q.ready) then
                chosen[pending.old]=nil;chosen[name]=true;repeatNpc[q.npc]=nil
            end
        end
    end
    local function syncManual(all)
        for _,npc in ipairs(npcs) do
            local prefix=npc..":"
            local replacement
            for name,q in pairs(all) do
                if q.npc==npc and recurring(q) then
                    if replacement then replacement=nil;break end
                    replacement=name
                end
            end
            if replacement then
                local old={}
                for name,on in pairs(chosen) do
                    if on and not all[name] and name:sub(1,#prefix)==prefix then table.insert(old,name) end
                end
                if #old>0 then
                    for _,name in ipairs(old) do chosen[name]=nil end
                    chosen[replacement]=true
                    repeatNpc[npc]=nil
                end
            end
        end
    end
    local snapshot,turn,stamp,since={},nil,nil,0
    local rendered,resumeOpen
    local function refresh()
        if state.talking then return end
        local all=readQuests()
        snapshot=all
        state.plannedQuest=nil
        inherit(all)
        syncManual(all)
        local count=0
        for name in pairs(all) do if chosen[name] then count+=1 end end
        if not state.minimized and state.activeTab=="farm" and os.clock()>=(state.resumeUI or 0) then
            local names={}
            for name in pairs(all) do table.insert(names,name) end
            table.sort(names,function(a,b)
                if (chosen[a]==true)~=(chosen[b]==true) then return chosen[a]==true end
                return a<b
            end)
            local key=tostring(count).."|"..table.concat(names,"\n")
            if rendered~=key then
                for name,b in pairs(rows) do if not all[name] then b:Destroy();rows[name]=nil end end
                for i,name in ipairs(names) do
                    local b=rows[name]
                    if not b then
                        b=makeBtn(list,u(0,0),u(310,34),"")
                        rows[name]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
                        b.TextXAlignment=Enum.TextXAlignment.Left;createUICorner(b,5)
                        b.Activated:Connect(function()
                            chosen[name]=not chosen[name] or nil
                            if not chosen[name] and snapshot[name] and recurring(snapshot[name]) then repeatNpc[snapshot[name].npc]=nil end
                            state.questField=nil;turn=nil;stamp=nil;table.clear(blocked)
                        end)
                    end
                    b.Position=u(0,(i-1)*38)
                    b.BackgroundColor3=chosen[name] and c(63,114,175) or c(26,65,107)
                    b.Text=(chosen[name] and "  ✓  " or "  ○  ")..name
                end
                title.Text="Danh sách quest  ·  "..count.."/"..#names
                list.CanvasSize=u(0,#names*38)
                rendered=key
            end
        end
        if not state.autoQuest or not state.autoFarm or count==0 then
            turn=nil;state.questField=nil;stamp=nil
            note.Text=not next(all) and "Mở Quests trong game để đồng bộ" or count==0 and "Chọn một hoặc nhiều quest" or "Đang tắt"
            return
        end
        if returningToHive or capFull or state.talking then
            if returningToHive or capFull then note.Text="Đợi nộp phấn và Balloon" end
            since=os.clock();return
        end
        if resumeOpen and resumeOpen(all) then return end
        for name,q in pairs(all) do
            if chosen[name] and q.ready and q.npc and (blocked[q.npc] or 0)<=os.clock() then
                if not turn then trip+=1;nav.stopPatrol() end
                turn=q;state.questField=nil;stamp=nil
                note.Text="Chờ tới NPC • "..q.npc
                return
            end
        end
        local live,waits=mobs(all)
        if probe then
            state.questField=probe.field;turn=nil;stamp=nil
            state.plannedQuest=probe.quest
            note.Text="Dò • "..probe.id
            return
        end
        local now=os.clock()
        local field,sig,npc,soon,activeName=plan(all,live,waits,now)
        if field and (sig~=stamp or field~=state.questField) then stamp=sig;since=now end
        local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if field and (not root or not FIELDS[field] or not isInField(root.Position,FIELDS[field])) then since=now end
        if field and sig~="general" and now-since>90 then
            blocked[field]=now+120
            field,sig,npc,soon,activeName=plan(all,live,waits,now)
            stamp=sig;since=now
        end
        state.questField=field;turn=npc
        state.plannedQuest=field and activeName or nil
        local fallback=selectedFields[1] or "Chọn field dự phòng"
        note.Text=npc and ("Trả • "..npc.npc) or (field and ("Quest → "..field) or ("Dự phòng • "..fallback))
        if soon and not npc and not field then note.Text=string.format("%s %d:%02d · %s",soon.name,math.floor(soon.time/60),soon.time%60,field or fallback) end
    end
    -- Root-height centerlines measured in BeeSwarmMap. The NPC pad is resolved live.
    local v=Vector3.new
    local routes={
        ["Bucko Bee"]={
            v(244,4,97.5),v(269,4,97.5),v(300,4,91),v(334,4,82),
            v(349.8,5,82),v(349.8,14,104),v(349.8,24,135),
            v(339,24,138),v(306,40,138),v(275,55,138),
            v(264,58,138),v(264,58,106),v(287,58,105)
        },
        ["Riley Bee"]={
            v(-280,20,214),v(-309,20,214),v(-343,20,214),
            v(-367,20,225),v(-367,20,243),v(-367,46,252),v(-367,46,263),
            v(-367,46,271),v(-339.6,46,271),v(-339.6,68,259),v(-339.6,68,249),
            v(-339.6,68,231),v(-350,73,213)
        }
    }
    local function nearestLeg(route,p)
        local first,dist=1,math.huge
        for i=2,#route do
            local a=route[i-1]
            local d=route[i]-a
            local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
            local off=p-(a+d*t)
            local score=off.Magnitude+math.abs(off.Y)
            if score<dist then dist=score;first=i end
        end
        return first,dist
    end
    local function ladder(h,r,goal,stop)
        local untilTime=os.clock()+6
        local nextJump=0
        local lastHeight=-math.huge
        while not stop() and os.clock()<untilTime do
            local p=r.Position
            if math.abs(p.X-goal.X)>6 then return false end
            local grounded=h.FloorMaterial~=Enum.Material.Air
            if p.Y>=goal.Y-1 and math.abs(p.Z-goal.Z)<4 then return true end
            h:MoveTo(goal)
            if grounded and p.Y<goal.Y-1 and os.clock()>nextJump and p.Y>lastHeight+1 then
                lastHeight=p.Y;nextJump=os.clock()+0.5;h.Jump=true
            end
            RunService.PreSimulation:Wait()
        end
        return false
    end
    local function walkHQ(q,h,r,stop,out)
        local route=routes[q.npc]
        if not route then return true end
        local first,offset=nearestLeg(route,r.Position)
        if not out and (offset>13 or first==2 and (r.Position-route[1]).Magnitude<14) then
            targetLabel.Text="Đến cửa • "..q.npc
            if not travel(h,r,route[1],stop,3,false) then return false end
            first=2
        elseif out then
            if offset>24 then return false end
            if (r.Position-route[#route]).Magnitude<21 then first=#route else first-=1 end
        end
        local step=out and -1 or 1
        for i=first,out and 1 or #route,step do
            if stop() then return false end
            targetLabel.Text=(out and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#route
            local goal=route[i]
            local ok=false
            for attempt=1,2 do
                if stop() then return false end
                if not out and q.npc=="Riley Bee" and (i==6 or i==10) then
                    ok=ladder(h,r,goal,stop)
                else
                    ok=travel(h,r,goal,stop,2.5,true,true)
                end
                if ok then break end
                if not stop() then task.wait(0.15) end
            end
            if not ok then return false end
        end
        return true
    end
    local function active(q)
        return state.scriptEnabled and state.autoFarm and state.autoQuest and chosen[q.name] and not capFull and not returningToHive
    end
    local function polar(h,r,pad,stop)
        if (r.Position-pad.Position).Magnitude<7 then return true end
        if opt.air and r.Position.Y<95 then state.airTravel(h,r,pad.Position,"Polar Bear",stop) end
        if stop() then return false end
        if r.Position.Y<60 then
            if not travel(h,r,WP.cong_15,stop,4,false) then
                for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
                    if stop() or not travel(h,r,p,stop,3,false,true) then return false end
                end
            end
        end
        if r.Position.Y<111 then
            if not travel(h,r,WP.chan_doc_mountain,stop,4,false) then return false end
            if not travel(h,r,WP.giua_doc_mountain,stop,3,true,true) then return false end
        end
        if r.Position.Z< -162 and not travel(h,r,WP.giua_doc_mountain_2,stop,3,false,true) then return false end
        if r.Position.Z< -130 and not travel(h,r,WP.giua_doc_mountain_3,stop,3,false,true) then return false end
        if r.Position.Z< -100 and not travel(h,r,WP.giua_doc_mountain_4,stop,3,false,true) then return false end
        return travel(h,r,pad.Position,stop,3,false,true)
    end
    local function inspectPage(dialog,npc)
        if not dialog or not dialog:IsA("GuiObject") or not dialog.Visible then return end
        local prompt,matched,choice
        local lines={}
        for _,v in ipairs(dialog:GetDescendants()) do
            if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
            local node=v
            while node and node~=dialog and (not node:IsA("GuiObject") or node.Visible) do node=node.Parent end
            if node~=dialog then continue end
            local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
            if t=="" then continue end
            if t:lower():gsub("^gifted ",""):gsub(":$","")==npc:lower():gsub("^gifted ","") then matched=true end
            if t:lower():find("click to continue",1,true) then
                prompt=v
            else
                if v:IsA("TextButton") and v.Name~="ButtonOverlay" then choice=true end
                table.insert(lines,t)
            end
        end
        if #lines==0 and not prompt then return end
        local overlay=dialog:FindFirstChild("ButtonOverlay") or dialog:FindFirstChild("ButtonOverlay",true)
        if overlay and (not overlay:IsA("GuiButton") or not overlay.Visible) then overlay=nil end
        return dialog,matched and not choice and (prompt or overlay),table.concat(lines,"\n"),matched,overlay
    end
    local cachedDialog,scanAt=nil,0
    local function npcPage(root,npc)
        if not root then return end
        local direct=root:FindFirstChild("NPC")
        local d,p,line,m,o=inspectPage(direct,npc)
        if m and p then return d,p,line,m,o end
        if cachedDialog and cachedDialog.Parent then
            local node=cachedDialog
            while node and node:IsA("GuiObject") and node.Visible do
                local frame,btn,msg,ok,overlay=inspectPage(node,npc)
                if ok and btn then return frame,btn,msg,ok,overlay end
                node=node.Parent
            end
        end
        if not pg or not pg.GetDescendants or os.clock()<scanAt then return d,p,line,m,o end
        scanAt=os.clock()+1.2
        for _,v in ipairs(pg:GetDescendants()) do
            if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
            if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
            local node=v.Parent
            local visible=true
            while node and node~=pg do
                if (node:IsA("GuiObject") and not node.Visible) or (node:IsA("ScreenGui") and not node.Enabled) then visible=false;break end
                node=node.Parent
            end
            if not visible then continue end
            node=v.Parent
            while node and node:IsA("GuiObject") do
                local frame,btn,msg,ok,overlay=inspectPage(node,npc)
                if ok then
                    cachedDialog=node
                    return frame,btn,msg,ok,overlay
                end
                node=node.Parent
            end
            cachedDialog=v.Parent
            d=d or v.Parent
        end
        return d,p,line,m,o
    end
    local function advancePage(dialog,prompt,overlay,attempt,npc,page)
        if not VIM then return false,"Thiếu VIM" end
        local dx,dy=0,0
        pcall(function()
            local inset=game:GetService("GuiService"):GetGuiInset()
            dx,dy=inset.X or 0,inset.Y or 0
        end)
        local function check(x,y)
            for _,hit in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
                if hit==dialog or hit:IsDescendantOf(dialog) then return true end
                if hit.Active or hit:IsA("GuiButton") or hit:IsA("TextBox") then
                    return false,"Vướng "..hit.Name
                end
            end
            return false,"Chưa khớp tọa độ"
        end
        local function locate(target)
            if not target or target.AbsoluteSize.X<1 or target.AbsoluteSize.Y<1 then return end
            local p=target.AbsolutePosition+target.AbsoluteSize*0.5
            local x,y=math.round(p.X),math.round(p.Y)
            local ok,reason=check(x,y)
            if ok then
                if attempt==2 then return x,y,x,y end
                return x,y,x+dx,y+dy
            end
            if (dx~=0 or dy~=0) and reason=="Chưa khớp tọa độ" then
                local shifted,why=check(x+dx,y+dy)
                if shifted then return x+dx,y+dy,x+dx,y+dy end
                reason=why
            end
            return nil,reason
        end
        local first=(attempt~=1 and overlay) or prompt
        local x,y,mx,my=locate(first)
        if not x and overlay and overlay~=prompt then
            local ax,ay,bx,by=locate(first==prompt and overlay or prompt)
            if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
        end
        if not x then return false,y or "Nút chưa hiện" end
        pcall(function() VIM:SendMouseMoveEvent(mx,my,game) end)
        task.wait(0.08)
        if not state.autoQuest or not state.autoFarm or UIS:GetFocusedTextBox() then return false,"Chờ UI" end
        local ok,why=check(x,y)
        if not ok then return false,why end
        local live,button,current,matched=npcPage(screen(),npc)
        if current~=page or live~=dialog or not matched or not button then return false,"UI đã đổi" end
        VIM:SendMouseButtonEvent(mx,my,0,true,game,0)
        task.wait(0.07)
        VIM:SendMouseButtonEvent(mx,my,0,false,game,0)
        return true
    end
    local function talk(q,h,r)
        local opened,_,_,matched=npcPage(screen(),q.npc)
        local resume=opened and matched
        local folder=workspace:FindFirstChild("NPCs")
        local npc=folder and folder:FindFirstChild(q.npc)
        local pad=npc and npc:FindFirstChild("Platform")
        if pad and not pad:IsA("BasePart") then pad=nil end
        if not resume and not pad then note.Text="Thiếu bệ • "..q.npc;return end
        local deadline=os.clock()+120
        local locked=resume
        local absent
        local function stop()
            if not state.scriptEnabled or not state.autoQuest or not state.autoFarm or not chosen[q.name]
                or not r.Parent or player.Character~=r.Parent or h.Health<=0 then return true end
            if locked then return false end
            return not active(q) or (not resume and not pad.Parent) or os.clock()>deadline
        end
        local function status(msg)
            note.Text=msg
            targetLabel.Text=msg
        end
        status("Đến bệ • "..q.npc)
        if resume then
            status("Tiếp tục thoại • "..q.npc)
        elseif opened then
            note.Text="Chờ đúng NPC"
            return
        elseif q.npc=="Polar Bear" then
            if not polar(h,r,pad,stop) then return end
        elseif routes[q.npc] then
            if (r.Position-pad.Position).Magnitude>=7 then
                if not walkHQ(q,h,r,stop,false) or stop() then return end
                if not travel(h,r,pad.Position,stop,3,true,true) then return end
            end
        elseif not moveThroughPath(h,r,{},pad.Position,"Trả quest • "..q.npc,stop) then return end
        if stop() then return end
        if not resume then status("Kiểm tra E • "..q.npc) end
        deadline=os.clock()+40
        local renew=recurring(q)
        local before={}
        for name in pairs(readQuests()) do before[name]=true end
        local presses,again,retried=0,0,false
        local requesting=false
        local lastPage,retryAt,attempts=nil,0,0
        while not stop() do
            task.wait(0.35)
            if stop() then return end
            if UIS:GetFocusedTextBox() then status("Đang nhập chữ");continue end
            local root=screen()
            if not root then absent=nil;status("Chờ ScreenGui");continue end
            local button=root:FindFirstChild("ActivateButton")
            local box=button and button:FindFirstChild("TextBox",true)
            local dialog,prompt,page,matched,overlay=npcPage(root,q.npc)
            if locked and not dialog then
                local frame=root:FindFirstChild("NPC")
                if frame and frame:IsA("GuiObject") and frame.Visible then
                    absent=nil
                    status("Chờ câu tiếp • "..q.npc)
                    continue
                end
                absent=absent or os.clock()
                if os.clock()-absent<3 then
                    status("Xác nhận đóng • "..q.npc)
                    continue
                end
                locked=false
                if stop() then return end
            end
            if dialog then
                locked=true
                absent=nil
                deadline=os.clock()+40
                if not matched then
                    status("Chờ đóng hội thoại khác")
                    continue
                end
                if presses==0 then
                    presses=1
                    if renew then repeatNpc[q.npc]={old=q.name,before=before,expires=os.clock()+120} end
                end
                if renew and repeatNpc[q.npc] then repeatNpc[q.npc].expires=os.clock()+120 end
                again=os.clock()+1
                if page~=lastPage then
                    status("Đọc thoại • "..q.npc)
                    lastPage,retryAt,attempts=page,os.clock()+0.2,0
                    continue
                end
                if not prompt then status("Chờ nút • "..q.npc);continue end
                if attempts>=3 then
                    status("Thử lại thoại • "..q.npc)
                    if os.clock()<retryAt+2 then continue end
                    attempts=0
                end
                if os.clock()>=retryAt then
                    local ok,clicked,reason=pcall(advancePage,dialog,prompt,overlay,attempts,q.npc,page)
                    if ok and clicked then
                        attempts+=1
                        status("Click "..attempts.." • "..q.npc)
                    elseif not ok then
                        status("Lỗi click • "..q.npc)
                        warn("BeeField NPC click",clicked)
                        attempts+=1
                    else
                        status(reason.." • "..q.npc)
                    end
                    retryAt=os.clock()+1.5
                end
            elseif not pad or not pad.Parent or (r.Position-pad.Position).Magnitude>=8 then
                return
            elseif os.clock()>again then
                lastPage=nil
                local all=readQuests()
                if presses>0 then
                    if not renew and not all[q.name] then return end
                    if renew then
                        local pending=repeatNpc[q.npc]
                        if not all[q.name] and pending then pending.removed=true end
                        for name,nextQ in pairs(all) do
                            if nextQ.npc==q.npc and recurring(nextQ) and ((not before[name] and not all[q.name]) or
                                (name==q.name and pending and pending.removed and not nextQ.ready)) then
                                status("Đã nhận • "..q.npc)
                                return
                            end
                        end
                        if requesting then
                            status("Chờ quest mới • "..q.npc)
                            continue
                        end
                        if not all[q.name] then
                            status("Nhận tiếp • "..q.npc)
                        end
                    end
                    if all[q.name] or not renew then
                        status("Chưa thấy thoại • "..q.npc)
                        if presses>=2 or retried or not all[q.name] or not all[q.name].ready then continue end
                        if not box or not button.Visible or not box.Text:lower():find("talk") then continue end
                        retried=true;presses=0
                    end
                end
                if not button or not button.Visible then status("Chờ nút E • "..q.npc);continue end
                local text=box and box.Text:lower() or ""
                if not text:find(q.npc:lower(),1,true) and button.GetDescendants then
                    for _,v in ipairs(button:GetDescendants()) do
                        if v:IsA("TextLabel") or v:IsA("TextButton") then
                            local value=v.ContentText:lower()
                            if v.Visible and value:find(q.npc:lower(),1,true) then text=value;break end
                        end
                    end
                end
                if not text:find(q.npc:lower(),1,true) then status("Chưa đúng E • "..q.npc);continue end
                if not text:find("talk") or text:find("buy") or text:find("cost") then return end
                if presses>=2 then status("Chờ quest mới • "..q.npc);continue end
                if presses==0 then
                    if not all[q.name] or not all[q.name].ready then return end
                    if renew then repeatNpc[q.npc]={old=q.name,before=before,expires=os.clock()+120} end
                end
                requesting=presses>0 and renew
                status((requesting and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
                locked=true;absent=nil
                pressE();presses+=1;again=os.clock()+2
            end
        end
    end
    local failures={}
    function state.turnQuest(h,r)
        if state.talking then return true end
        local q=turn
        local retry=state.retryQuest
        if retry then
            if not active(retry) or not snapshot[retry.name] or not snapshot[retry.name].ready then
                state.retryQuest=nil
            elseif not q and os.clock()<(blocked[retry.npc] or 0) then
                note.Text="Thử lại • "..retry.npc
                task.wait(0.15)
                return true
            else
                state.retryQuest=nil
                q=q or retry
            end
        end
        if not q or not active(q) then return false end
        turn=nil;state.talking=true;state.dialogQuest=q.name
        local ok,err=pcall(talk,q,h,r)
        while not ok and state.scriptEnabled and state.autoFarm and state.autoQuest and chosen[q.name]
            and r.Parent and player.Character==r.Parent and h.Health>0 do
            local root=screen()
            local frame=root and root:FindFirstChild("NPC")
            if not frame or not frame:IsA("GuiObject") or not frame.Visible then break end
            note.Text="Khôi phục thoại • "..q.npc
            task.wait(1)
            if not state.autoQuest or not state.autoFarm then break end
            ok,err=pcall(talk,q,h,r)
        end
        local returned=false
        local readOK,after=pcall(readQuests)
        if readOK then
            local pending=repeatNpc[q.npc]
            returned=(not after[q.name] and (next(after)~=nil or (pending and pending.removed))) or
                (pending and pending.removed and after[q.name] and not after[q.name].ready)
        end
        if returned and routes[q.npc] and active(q) and player.Character==r.Parent and h.Health>0 then
            local deadline=os.clock()+45
            local function stopExit()
                return not active(q) or not r.Parent or player.Character~=r.Parent or h.Health<=0 or os.clock()>deadline
            end
            local exited,done=pcall(walkHQ,q,h,r,stopExit,true)
            if not exited or not done then note.Text="Chưa ra được HQ • "..q.npc end
        end
        state.talking=false;state.dialogQuest=nil
        if returned then
            failures[q.name]=nil
            blocked[q.npc]=nil
            inherit(after)
            pcall(refresh)
        elseif active(q) then
            failures[q.name]=(failures[q.name] or 0)+1
            if failures[q.name]>=3 then
                failures[q.name]=nil
                blocked[q.npc]=os.clock()+30
                note.Text="Chưa trả được • "..q.npc
            else
                blocked[q.npc]=os.clock()+4
                state.retryQuest=q
                note.Text="Thử lại • "..q.npc
            end
        end
        if not ok then warn("BeeField quest NPC",err) end
        return true
    end
    resumeOpen=function(all)
        if state.talking then return true end
        local root=screen()
        for name,q in pairs(all) do
            if not chosen[name] or not q.ready or not q.npc then continue end
            local dialog,_,_,matched=npcPage(root,q.npc)
            if not dialog or not matched then continue end
            local char=player.Character
            local h=char and char:FindFirstChildOfClass("Humanoid")
            local r=char and char:FindFirstChild("HumanoidRootPart")
            if not h or not r or h.Health<=0 then return false end
            trip+=1
            nav.stopPatrol()
            turn=q
            state.retryQuest=nil
            state.questField=nil
            return state.turnQuest(h,r)
        end
        return false
    end
    local _,set=makeBoolBtn(panel,u(92,6),u(40,19),false,function(on)
        state.autoQuest=on
        if on and not state.autoFarm and not state.restoringQuest then toggleFarm() end
        if not on then state.questField=nil;turn=nil;stamp=nil;state.retryQuest=nil end
    end)
    state.setQuest=set
    task.spawn(function()
        local function fmt(n)
            if not n then return "—" end
            for _,suffix in ipairs({"","K","M","B","T","Qa","Qi"}) do
                if n<1000 then return suffix=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,suffix) end
                n=n/1000
            end
            return "999+ Qi"
        end
        local function parseRate(text)
            local digits,unit=text:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
            local value=tonumber(digits)
            if value then return value*(({k=1e3,m=1e6,b=1e9,t=1e12})[unit] or 1) end
        end
        local bars,scanAt={},0
        local function sample(root,now)
            if not root or not root.Enabled then return end
            if now>=scanAt then
                scanAt=now+((bars[1] and bars[2]) and 10 or 2)
                local mid=root.AbsoluteSize.X/2
                for _,v in ipairs(root:GetDescendants()) do
                    if not v:IsA("TextLabel") and not v:IsA("TextButton") then continue end
                    local pos=v.AbsolutePosition
                    if pos.Y< -60 or pos.Y>100 or math.abs(pos.X-mid)>370 then continue end
                    if parseRate(v.ContentText) then
                        local index=pos.X+v.AbsoluteSize.X/2<mid and 2 or 1
                        bars[index]=v
                    end
                end
            end
            local function read(i)
                local v=bars[i]
                if not v or not v:IsDescendantOf(root) then bars[i]=nil;return nil end
                local node=v
                while node and node~=root do
                    if node:IsA("GuiObject") and not node.Visible then return 0 end
                    node=node.Parent
                end
                return parseRate(v.ContentText) or 0
            end
            return read(1),read(2)
        end
        local at=os.clock()
        local pRate,hRate
        local pTotal,hTotal,pTime,hTime=0,0,0,0
        while state.scriptEnabled do
            local now=os.clock()
            local elapsed=now-at
            if pRate then pTotal+=pRate*elapsed; pTime+=elapsed end
            if hRate then hTotal+=hRate*elapsed; hTime+=elapsed end
            at=now
            pRate,hRate=sample(screen(),now)
            if pRate then state.peakPollen=math.max(state.peakPollen or 0,pRate) end
            if hRate then state.peakHoney=math.max(state.peakHoney or 0,hRate) end
            if not state.minimized and state.activeTab=="farm" then
                local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                local here=root and getAnyCurrentField(root)
                local running=state.autoFarm and not returningToHive and not state.usingStation
                local field=running and not capFull and not state.talking and here==state.field() and here
                local doing
                if running and state.autoQuest then
                    if state.talking then doing=state.dialogQuest
                    elseif not capFull and state.questField and not turn then doing=state.plannedQuest end
                end
                selected.Text=selectedFields[1] or "Chưa chọn"
                farming.Text=field or "Không farm"
                current.Text=doing and chosen[doing] and doing or "Không làm"
                liveRate.Text='P/s '..fmt(pRate)..'  <font color="#FFD053">H/s '..fmt(hRate)..'</font>'
                rates[1].Text=fmt(pTime>0 and pTotal/pTime)
                rates[2].Text=fmt(hTime>0 and hTotal/hTime)
                rates[3].Text=fmt(state.peakPollen);rates[4].Text=fmt(state.peakHoney)
            end
            task.wait(0.25)
        end
    end)
    task.spawn(function()
        while state.scriptEnabled do
            if state.autoQuest or next(chosen) or (not state.minimized and state.activeTab=="farm" and os.clock()>=(state.resumeUI or 0)) then
                local ok,err=pcall(refresh)
                if not ok then
                    state.questField=nil;turn=nil;note.Text="Chưa đọc được quest"
                    if not state.questError then state.questError=true;warn("BeeField quest",err) end
                end
            end
            task.wait(1)
        end
    end)
end
setupQuests()
task.spawn(function()
	while state.scriptEnabled do
		task.wait(state.autoFarm and (returningToHive and 0.15 or 0.05) or (opt.standalone and (opt.red or opt.mobs) and 0.08 or 0.3))
		if not state.scriptEnabled then break end
		if not state.autoFarm then
            if state.oneShot or opt.autoBooster or opt.autoDispenser then
                local char=player.Character
                local h=char and char:FindFirstChildOfClass("Humanoid")
                local r=char and char:FindFirstChild("HumanoidRootPart")
                if h and r and h.Health>0 and state.visitStation(h,r) then continue end
            end
			if opt.standalone and (opt.red or opt.mobs) and not returningToHive then
				local c=player.Character
				local h=c and c:FindFirstChildOfClass("Humanoid")
				local r=c and c:FindFirstChild("HumanoidRootPart")
				if h and r and h.Health>0 and not UIS:GetFocusedTextBox() then
					local _,f=getCurrentField(r)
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
		if state.talking then continue end
		if not hiveChecked then
			hiveChecked = true
			claimHive(hum, hrp)
		end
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
						local curFieldName = getAnyCurrentField(h) or (#selectedFields > 0 and state.field() or nil)
						return curFieldName and getPathToHive(curFieldName, h.Position) or {}
					end
					state.airTravel(hum2,h2,dest,"Hive",stopReturn)
					if stopReturn() then return end
					if not moveThroughPath(hum2,h2,buildHivePath(),dest,"🍯 Full → về hive",stopReturn) then return end
                    if stopReturn() or (h2.Position-dest).Magnitude>8 then return end
                    hum2:MoveTo(h2.Position)
                    
                    local HIVE_DIST=8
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
        if state.turnQuest(hum,hrp) then continue end
        if state.visitStation(hum,hrp) then continue end
		if not state.field() then
			targetLabel.Text = "Chưa chọn field nào"
			hum:MoveTo(hrp.Position)
			continue
		end
		if state.field() ~= lastSelectedField then
			lastSelectedField = state.field();tokenCacheDirty=true;state.middleRoot=nil
			nav.reset()
			table.clear(sprinklerRetryAt)
			table.clear(sprinklerAttempts)
		end
		
		local fieldName, fieldData = getSelectedFieldData()
		if not isInField(hrp.Position,fieldData) then fieldName=nil end
        if fieldName then state.middleRoot=nil end
        if fieldName and state.checkSpawn(hum,hrp,fieldName) then continue end
		if not fieldName then
			local targetFieldName, targetFieldData = getSelectedFieldData()
			if not targetFieldName then
				targetLabel.Text = "Không tìm thấy field"
				continue
			end
			if isInField(hrp.Position, targetFieldData) then continue end
			local destPos   = targetFieldData.pos
			local interrupt = function() return not state.autoFarm or capFull or state.field()~=targetFieldName end
            if targetFieldName~="Pepper Patch" or state.middleRoot~=hrp or state.middleTrip~=trip then
                state.airTravel(hum,hrp,destPos,targetFieldName,interrupt)
            end
			if interrupt() or not hrp.Parent or hum.Health<=0 then continue end
			if isInField(hrp.Position,targetFieldData) then nav.reset();continue end
            if state.route35(hum,hrp,targetFieldName,destPos,interrupt) or interrupt() then continue end
            if (targetFieldName=="Pepper Patch" or targetFieldName=="Coconut Field") and (hrp.Position.Y<66 or hrp.Position.Z<423 or state.middleRoot==hrp) then task.wait(0.35);continue end
			local path      = nil
			local fromField = getAnyCurrentField(hrp)
			if fromField and fromField ~= targetFieldName then
				path = getFieldToFieldPath(fromField, targetFieldName, hrp.Position)
			end
			if not path then
				path = getPathToField(targetFieldName, hrp.Position)
			end
			moveThroughPath(hum, hrp, path, destPos,
				"→ Đến field: " .. targetFieldName, interrupt,targetFieldName=="Stump Field")
			continue
		end
		if nav.step(hum,hrp,fieldData) then nav.stopPatrol(); continue end
		placeSprinkler(hum, hrp, fieldData, fieldName)
		if not state.autoFarm or capFull or state.field()~=fieldName or not hrp.Parent or hum.Health<=0 then nav.stopPatrol();continue end
		local target, name, isP = findBestTokenFast(hrp, fieldData, nil)
		if not target then
			targetLabel.Text = "[" .. fieldName .. "] Đang di chuyển trong ruộng"
			nav.patrol(hum,hrp,fieldData)
			continue
		end
		nav.stopPatrol()
		                local ticket=trip
        local nextMisc,nextPriority,started=os.clock()+0.05,0,0
        local previous,best,progress,lastAim,aimAt
        local function aim(pos,q,now)
            local dx,dz=q.X-pos.X,q.Z-pos.Z
            local d=math.sqrt(dx*dx+dz*dz)
            local extra=math.clamp(hum.WalkSpeed*0.085,2,6)/math.max(d,0.01)
            local goal=Vector3.new(q.X+dx*extra,pos.Y,q.Z+dz*extra)
            if not isInField(goal,fieldData) or not nav.safe(pos,goal) then goal=q end
            hum:MoveTo(goal)
            lastAim,aimAt=q,now
        end
        local function pursue(t,n,priority)
            target,name,isP=t,n,priority
            started=os.clock()
            nextPriority=started+0.1
            previous,best,progress=hrp.Position,math.huge,started
            aim(previous,t.Position,started)
            targetLabel.Text="["..fieldName.."] "..n..(priority and " ?" or "")
        end
        pursue(target,name,isP)
        while state.scriptEnabled do
            RunService.Heartbeat:Wait()
            if not state.scriptEnabled or not state.autoFarm or trip~=ticket or capFull
                or state.field()~=fieldName or not hrp.Parent or hum.Health<=0 or player.Character~=char then break end
            if state.stationDue(hrp) then break end
            local now=os.clock()
            local pos=hrp.Position
            if not isInField(pos,fieldData) then break end
            local gone=not skip.allowed(target,now)
            local touched,unsafe=false,false
            if not gone then
                local q=target.Position
                local dx,dz=pos.X-previous.X,pos.Z-previous.Z
                local len=dx*dx+dz*dz
                local u=1
                if len>0.0001 and len<400 then
                    u=math.clamp(((q.X-previous.X)*dx+(q.Z-previous.Z)*dz)/len,0,1)
                end
                local x,z=previous.X+u*dx-q.X,previous.Z+u*dz-q.Z
                local y=previous.Y+u*(pos.Y-previous.Y)-q.Y
                local flat=x*x+z*z
                touched=flat+y*y<16 or (flat<2.25 and math.abs(y)<5)
                unsafe=not isInField(q,fieldData) or not nav.safe(pos,q)
                local d=math.sqrt((pos.X-q.X)^2+(pos.Z-q.Z)^2)
                if d<best-0.4 then best,progress=d,now end
                if not touched and not unsafe and now-aimAt>=0.14 and
                    ((lastAim-q).Magnitude>1.5 or now-progress>=0.14) then aim(pos,q,now) end
            end
            previous=pos
            local expired=now-started>COLLECT_TIMEOUT or now-progress>0.38
            local handoff=gone or touched or unsafe or expired
            if gone or touched then
                if touched then skip.mark(target,true) end
                nav.tokenTurn()
            end
            if expired and not (gone or touched or unsafe) then skip.mark(target,false) end
            local preferred
            if handoff or now>=nextMisc then
                nextMisc=now+0.05
                if nav.step(hum,hrp,fieldData,handoff and target or nil) then break end
                preferred=nav.preferred
            end
            if not handoff and preferred and preferred[1]~=target then
                pursue(preferred[1],preferred[2],true)
            elseif handoff then
                local t,n,p=findBestTokenFast(hrp,fieldData,target)
                if not t then
                    targetLabel.Text="["..fieldName.."] Đang di chuyển trong ruộng"
                    nav.patrol(hum,hrp,fieldData)
                    break
                end
                pursue(t,n,p)
            elseif not isP and now>=nextPriority then
                nextPriority=now+0.1
                local t,n,p=findBestTokenFast(hrp,fieldData,target)
                if t and p then pursue(t,n,p) end
            end
        end

	end
end)
toggleFarmBtn.MouseButton1Click:Connect(toggleFarm)
state.connect(UIS.InputBegan,function(i, gp)
	if not state.scriptEnabled or gp or UIS:GetFocusedTextBox() then return end
	if i.KeyCode == Enum.KeyCode.T then toggleFarm()
	elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not state.digEnabled) end
end)
stage="Settings"
local SETTINGS_FILE="bss_field_v3_"..tostring(player.UserId)..".json"
local restoreFailed=false
local function saveSettings(manual)
	if restoreFailed and not manual then return false end
	opt.hold=opt.hold or 0.18
	if not writefile then return false end
	local data={version=3,userId=player.UserId,autoQuest=state.autoQuest==true,peakPollen=state.peakPollen,peakHoney=state.peakHoney,walkSpeed=state.walkSpeed,jumpPower=state.jumpPower,speedOn=state.speedOn,jumpOn=state.jumpOn,outsideOnly=state.outsideOnly==true,
		khoangcachpart=state.khoangcachpart,autoSp=autoSp,autoDig=state.digEnabled,
		questChoices=table.clone(state.questChoices),selectedField=selectedFields[1],discovered=table.clone(catalog.extra),tokenPriority={},misc=table.clone(opt),panel=state.farmPanel}
	for _,t in ipairs(ALL_TOKENS) do data.tokenPriority[t.id]=t.priority end
	local ok,err=pcall(function()
		local raw=HttpService:JSONEncode(data)
		if not manual and raw==state.savedRaw then return end
		writefile(SETTINGS_FILE,raw)
		state.savedRaw=raw
	end)
	if not ok then warn(err) end
	return ok
end
local function loadSettings()
	if not readfile or not isfile then return nil end
	local ok,data=pcall(function()
		local path=isfile(SETTINGS_FILE) and SETTINGS_FILE or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
		if isfile(path) then return HttpService:JSONDecode(readfile(path)) end
	end)
	if not ok then error(data,0) end
	if data~=nil and type(data)~="table" then error("Invalid settings",0) end
	if data and data.userId and data.userId~=player.UserId then return nil end
	return data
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
    state.movementReady=false
    state.setOutsideOnly(data.outsideOnly==true)
    state.setSpeed(data.speedOn~=false)
    state.setJump(data.jumpOn~=false)
    state.movementReady=true
    state.syncMovement()

	local misc=type(data.misc)=="table" and data.misc or {}
	opt.hold=misc.hold or 0.18
    state.boost=nil
    ui.setPetalFilter(misc)
	for k,set in pairs(ui.set) do set(misc[k]==true or (k=="air" and misc.air==nil)) end
	for k,commit in pairs(ui.boxes) do commit(misc[k]) end
	setUseSpToggle(data.autoSp==true)
	ui.dig(data.autoDig==true)
    if data.userId==player.UserId and player.UserId then
        if type(data.peakPollen)=="number" then state.peakPollen=math.max(state.peakPollen or 0,data.peakPollen) end
        if type(data.peakHoney)=="number" then state.peakHoney=math.max(state.peakHoney or 0,data.peakHoney) end
    end
    state.restoringQuest=true
    state.setQuest(data.autoQuest==true)
    state.restoringQuest=false
    table.clear(state.questChoices)
    if type(data.questChoices)=="table" then
        for name,on in pairs(data.questChoices) do if type(name)=="string" and on==true then state.questChoices[name]=true end end
    end
	table.clear(selectedFields)
	if FIELDS[data.selectedField] then table.insert(selectedFields,data.selectedField) end
	for name,b in pairs(fieldBtnMap) do b.BackgroundColor3=name==selectedFields[1] and COL_ON or COL_OFF end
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
	local token=data.panel~="field"
	state.farmPanel=token and "token" or "field"
	tokenScroll.Visible=token;fieldScroll.Visible=not token
	tokenPanelBtn.BackgroundColor3=token and COL_TOKEN_ACTIVE or COL_OFF
	fieldPanelBtn.BackgroundColor3=token and COL_OFF or COL_FIELD_ACTIVE
	tokenCacheDirty=true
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
    caption(settingTab,18,106,400,22,"Speed chỉ ngoài field")
    local _,outside=makeBoolBtn(settingTab,u(435,107),u(40,20),false,function(on)
        state.outsideOnly=on
        state.syncMovement()
    end)
    state.setOutsideOnly=outside
	local save=makeBtn(settingTab,u(18,140),u(222,38),"Lưu cấu hình")
	save.BackgroundColor3=COL_ON
	local restore=makeBtn(settingTab,u(254,140),u(224,38),"Áp dụng bản đã lưu")
	local info=caption(settingTab,18,192,466,25,"",true)
	caption(settingTab,18,223,404,22,"Cho phép né khi tắt Auto Farm")
	local function restoreSettings()
		local data=loadSettings()
		if data and state.autoFarm then toggleFarm() end
		info.Text=applySettings(data) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
	end
	local function restoreNow()
		local ok,reason=pcall(restoreSettings)
		restoreFailed=not ok
		if not ok then
			info.Text="Lỗi cấu hình • Đã tắt tự lưu"
			warn("BeeField [Settings] "..tostring(reason))
		end
	end
	save.Activated:Connect(function()
		local saved=saveSettings(true)
		if saved then restoreFailed=false end
		info.Text=saved and "Đã lưu cấu hình" or "Không ghi được tệp"
	end)
	restore.Activated:Connect(restoreNow)
	restoreNow()
    state.movementReady=true
    state.syncMovement()
	task.spawn(function()
		while state.scriptEnabled do
			task.wait(10)
			if state.scriptEnabled and not restoreFailed and not saveSettings() then info.Text="Tự lưu thất bại" end
		end
	end)
end
state.connect(minimizeBtn.MouseButton1Click,function()
    state.minimized=not state.minimized
    state.body.Visible=not state.minimized
    minimizeBtn.Text=state.minimized and "+" or "-"
    state.resumeUI=os.clock()+0.25
end)
closeBtn.MouseButton1Click:Connect(function()
	saveSettings()
	state.stopDig()
	state.scriptEnabled = false; state.autoFarm = false
	local p = workspace:FindFirstChild(PART_NAME); if p then p:Destroy() end
	gui:Destroy()
end)
wsBtn.MouseButton1Click:Connect(function()
	if state.minimized then return end
	local v = tonumber(wsBox.Text); if not v then return end
	state.walkSpeed = math.clamp(v,1,CONFIG.maxWalkSpeed); wsBox.Text = tostring(state.walkSpeed)
    state.syncMovement("WalkSpeed")

end)
jpBtn.MouseButton1Click:Connect(function()
	if state.minimized then return end
	local v = tonumber(jpBox.Text); if not v then return end
	state.jumpPower = math.clamp(v,1,CONFIG.maxJumpPower); jpBox.Text = tostring(state.jumpPower)
    state.syncMovement("JumpPower")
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
do
    local active={}
    function state.refreshLocate()
        local wanted={}
        local function mark(part,title,tint)
            if not part or not part:IsA("BasePart") then return end
            wanted[part]=true
            createLocate(part,title,tint)
        end
        if active.vic then
            local tint=Color3.fromRGB(255,124,144)
            local thorn=WTsFolder:FindFirstChild("WaitingThorn")
            if thorn then mark(thorn,"Vicious Thorn",tint)
            else
                for _,mob in ipairs(monsters:GetChildren()) do
                    if mob:IsA("Model") and mob.Name:lower():find("vicious") then
                        mark(getBeePartFromModel(mob),"Vicious · Lv "..(mob.Name:match("%d+") or "?"),tint)
                    end
                end
            end
        end
        if active.windy then
            mark(npcBee:FindFirstChild("Windy"),"Windy · Lv "..(getWindyInfoFromMonsters() or "?"),Color3.fromRGB(103,202,255))
        end
        if active.stickers then
            local n=0
            for _,part in ipairs(sticker:GetChildren()) do
                if part.Name=="HiddenStickerPart" then
                    n+=1
                    mark(part,"Sticker #"..n,Color3.fromRGB(255,197,88))
                end
            end
        end
        for part in pairs(state.markers) do if not wanted[part] then removeLocate(part) end end
    end
    local function bind(track,key)
        local info=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
        track.Activated:Connect(function()
            if state.minimized then return end
            local on=not active[key]
            active[key]=on or nil
            TweenService:Create(track.Thumb,info,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
            TweenService:Create(track,info,{BackgroundColor3=on and Color3.fromRGB(63,114,175) or Color3.fromRGB(52,94,142)}):Play()
            state.refreshLocate()
        end)
    end
    bind(locateVicBtn,"vic")
    bind(locateWindyBtn,"windy")
    bind(locateStickerBtn,"stickers")
    task.spawn(function()
        while state.scriptEnabled do
            if next(active) then state.refreshLocate() end
            task.wait(0.6)
        end
    end)
end
state.connect(player.CharacterAdded,function()
	task.wait(0.1)
	if not state.scriptEnabled then return end
	nav.reset()
    state.syncMovement()


end)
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
end
local ok,err=pcall(start)
clearLoading()
if not ok then
	if activeGui then activeGui:Destroy() end
	local msg="BeeField ["..stage.."] "..tostring(err)
	warn(msg)
	if pg then
		local panel=Instance.new("ScreenGui",pg)
		panel.DisplayOrder=500
		local b=Instance.new("TextButton",panel)
		b.Size=UDim2.new(0.8,0,0,90)
		b.Position=UDim2.fromScale(0.1,0.12)
		b.BackgroundColor3=Color3.fromRGB(75,25,25)
		b.TextColor3=Color3.new(1,1,1)
		b.TextWrapped=true
		b.TextSize=16
		b.Text=msg
		b.Activated:Connect(function() panel:Destroy() end)
		panel.Name="BeeFieldError"
		panel:SetAttribute("BeeFieldManaged",true)
		panel.ResetOnSpawn=false
	end
end
