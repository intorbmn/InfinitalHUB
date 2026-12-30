local P3,pg,x8="Start"
local x3
local function ya()
if x3 then x3:Destroy() x3=nil end
end
local function W4(l0,c0)
P3=c0
local O0=l0:FindFirstChild(c0) or l0:WaitForChild(c0,15)
if not O0 and pg then
x3=Instance.new("ScreenGui")
x3.Name="BeeFieldLoading"
x3.ResetOnSpawn=false
x3.DisplayOrder=500
local p0=Instance.new("TextLabel",x3)
p0.Size=UDim2.fromOffset(330,36)
p0.Position=UDim2.fromOffset(12,90)
p0.BackgroundColor3=Color3.fromRGB(17,45,78)
p0.TextColor3=Color3.fromRGB(249,247,247)
p0.Text="BeeField • Đang chờ "..c0
x3.Parent=pg
end
if not O0 then O0=l0:WaitForChild(c0,75) end
ya()
if not O0 then error("Thiếu "..c0.." sau 90 giây",0) end
return O0
end
local function h7(l0,c0)
local X0=l0:FindFirstChild(c0)
if X0 then return X0 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function Y0()
local za    = game:GetService("Players")
local w2        = game:GetService("UserInputService")
local n4 = game:GetService("TweenService")
local W2 = game:GetService("RunService")
local y8 = game:GetService("HttpService")
local A2
pcall(function() A2=game:GetService("VirtualInputManager") end)
local j0=za.LocalPlayer
P3="LocalPlayer"
if not j0 then
local y3=os.clock()+60
repeat
task.wait(0.1)
j0=za.LocalPlayer
until j0 or os.clock()>=y3
if not j0 then error("LocalPlayer unavailable",0) end
end
pg=W4(j0,"PlayerGui")
local z8=pg:FindFirstChild("BeeFieldError")
if z8 and z8:GetAttribute("BeeFieldManaged")==true then z8:Destroy() end
local Q5 = "HeadPlatform_" .. j0.UserId
local R5 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(17,45,78),Color3.fromRGB(249,247,247),Color3.fromRGB(63,114,175),Color3.fromRGB(26,65,107),Color3.fromRGB(52,94,142),Color3.fromRGB(219,226,239),Color3.fromRGB(21,55,94)}
local Q3  = e0[3]
local o2 = e0[4]
local i7 = e0[3]
local j7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local R3 = {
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
local S5, k7 = {}, {}
local i1={byId={},extra={}}
function i1.texture(J1)
if type(J1)~="string" then return nil end
local n=J1:match("[?&]id=(%d+)") or J1:match("^rbxassetid://(%d+)$") or J1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function i1.insert(J1,c0,V1,z3)
local id=i1.texture(J1)
if not id then return end
if i1.byId[id] then return i1.byId[id] end
if z3 and #R3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=V1==true,emoji=""}
table.insert(R3,t)
i1.byId[id]=t
if z3 then i1.extra[id]=t.name end
S5[id]=t.priority or nil
if not z3 then k7[id]=t.name end
if i1.draw then i1.draw(t,#R3) end
return t
end
function i1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local A8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not A8 or not A8:IsA("Decal") then return end
local id=i1.texture(A8.Texture)
if not id or i1.byId[id] then return end
local y1=x:GetAttribute("TokenType")
if type(y1)~="string" or #y1>32 or y1=="" then y1=nil end
i1.insert(id,y1,false,true)
end
for _, t in ipairs(R3) do
if t.priority then
S5[t.id] = true
end
k7[t.id] = t.emoji .. " " .. t.name
end
local Z0 = {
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
local K1 = {}
local B8 = W4(workspace,"Collectibles")
local Aa = W4(workspace,"Particles")
local l7 = h7(workspace,"NPCBees")
local T5 = h7(workspace,"HiddenStickers")
local X4 = h7(Aa,"WTs")
local o4 = h7(workspace,"Monsters")
local Ba = W4(j0,"CoreStats")
local U5 = W4(Ba,"Pollen")
local C8 = W4(Ba,"Capacity")
P3="UI"
do
local X2=workspace:FindFirstChild("FlowerZones")
if X2 then
for c0,o0 in pairs(Z0) do
local p2=X2:FindFirstChild(c0)
if p2 and p2:IsA("BasePart") then
o0.zone=p2
o0.pos=p2.Position
end
end
end
end
local function W1(d0, i0)
if not i0 then return false end
if i0.zone and i0.zone.Parent then
local p2=i0.zone
local p=p2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=p2.Size.X/2 and math.abs(p.Z)<=p2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-i0.pos.Y)>=15 then return false end
local pd = math.abs(d0.X - i0.pos.X)
local qd = math.abs(d0.Z - i0.pos.Z)
return pd <= i0.sizeX / 2 and qd <= i0.sizeZ / 2
end
local function Y4(u0)
local d0 = u0.Position
for c0, o0 in pairs(Z0) do
if W1(d0, o0) then return c0, o0 end
end
return nil, nil
end
local function D8(u0)
local n, _ = Y4(u0)
return n
end
local function m0(p0,L0)
if p0.Text~=L0 then p0.Text=L0 end
end
local function E8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function I0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function Y2(h1, d0, P1, rd, Ca)
local p4 = Instance.new("Frame")
p4.Size = P1
p4.Position = d0
p4.BackgroundTransparency = 1
p4.Parent = h1
local o1 = Instance.new("Frame")
o1.Size = UDim2.new(1, 0, 1, 0)
o1.BackgroundColor3 = e0[5]
o1.BorderSizePixel = 0
o1.Parent = p4
I0(o1, 999)
local f2 = Instance.new("Frame")
f2.Size = UDim2.new(1, -4, 1, -4)
f2.BackgroundColor3 = e0[2]
f2.BorderSizePixel = 0
f2.AnchorPoint = Vector2.new(0, 0.5)
f2.Parent = o1
I0(f2, 999)
local F8 = Instance.new("UIAspectRatioConstraint", f2)
F8.AspectRatio = 1
F8.AspectType = Enum.AspectType.ScaleWithParentSize
F8.DominantAxis = Enum.DominantAxis.Height
local L0 = rd or false
local function sd(on)
local td = o1.AbsoluteSize.X
local ud  = o1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, td - ud - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function G8(on, vd)
L0 = on
local Da  = sd(on)
local Ea = on and e0[3] or e0[5]
if vd then
local j3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
n4:Create(f2,  j3, {Position = Da}):Play()
n4:Create(o1, j3, {BackgroundColor3 = Ea}):Play()
else
f2.Position = Da
o1.BackgroundColor3 = Ea
end
if Ca then Ca(L0) end
end
local U0 = Instance.new("TextButton")
U0.Size = UDim2.new(1, 0, 1, 0)
U0.BackgroundTransparency = 1
U0.Text = ""
U0.Parent = p4
U0.MouseButton1Click:Connect(function()
G8(not L0, true)
end)
task.defer(function()
G8(L0, false)
end)
return p4, function(wd) G8(wd, true) end
end
local function d1(h1, d0, P1, G0)
local b = Instance.new("TextButton", h1)
b.Position, b.Size, b.Text = d0, P1, G0
E8(b); return b
end
local function V5(h1, d0, P1, ph)
local b = Instance.new("TextBox", h1)
b.Position, b.Size = d0, P1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
E8(b); return b
end
local function W5(h1, d0, P1, G0)
local l = Instance.new("TextLabel", h1)
l.Position, l.Size, l.Text = d0, P1, G0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
E8(l); return l
end
local function H8(h1, xd)
local u=UDim2.fromOffset
local L1=Instance.new("Frame",h1)
L1.Size=u(218,76)
L1.BackgroundColor3=e0[7]
L1.BorderSizePixel=0
I0(L1,10)
local X5=e0[2]
local function p0(x,y,w,h,P0,P1,k3)
local l=Instance.new("TextLabel",L1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=P0;l.TextColor3=k3;l.TextSize=P1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
p0(13,6,130,28,xd,15,X5)
local s0=p0(142,10,64,21,"",11,e0[2])
s0.TextXAlignment=Enum.TextXAlignment.Center
s0.BackgroundTransparency=0
I0(s0,7)
p0(13,38,90,28,"Locate",13,e0[6])
local o1=Instance.new("TextButton",L1)
o1.Size=u(48,24);o1.Position=u(158,40)
o1.Text="";o1.AutoButtonColor=false;o1.BackgroundColor3=e0[5]
I0(o1,12)
local f2=Instance.new("Frame",o1)
f2.Name="Thumb";f2.Size=u(18,18);f2.Position=u(3,3)
f2.BackgroundColor3=e0[2];f2.BorderSizePixel=0
I0(f2,9)
return L1,s0,o1
end
local D1 = Instance.new("ScreenGui", pg)
x8=D1
D1.Name = "PlayerControlUI"; D1.ResetOnSpawn = false
do
local I8,J8={},{}
a0.markers=J8
function a0.connect(yd,zd)
table.insert(I8,yd:Connect(zd))
end
local function Ad()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(I8) do c:Disconnect() end
table.clear(I8)
for _,q4 in pairs(J8) do
q4.ind:Destroy()
end
table.clear(J8)
end
D1.Destroying:Connect(Ad)
D1:SetAttribute("BeeFieldManaged",true)
for _,g2 in ipairs(D1.Parent:GetChildren()) do
if g2~=D1 and g2.Name==D1.Name and g2:GetAttribute("BeeFieldManaged")==true then g2:Destroy() end
end
end
local S3 = Instance.new("Frame", D1)
S3.Size = UDim2.fromOffset(500,35)
S3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,Bd)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=Bd
a0.gradients[g]={a,b}
end
S3.BorderSizePixel=0
a0.shade(S3,1,3,8)
local P0 = Instance.new("TextLabel", S3)
P0.Size = UDim2.new(1,0,0,35); P0.Position = UDim2.new(0,0,0,0)
P0.BackgroundTransparency=1
P0.Text = "fnnguyen's Script - Bee Swarm Simulator  ·  Navy 59"
P0.TextColor3 = e0[2]; P0.Font = Enum.Font.GothamBold
P0.TextSize = 16; P0.TextTransparency = 0
P0.TextXAlignment = Enum.TextXAlignment.Left
local m7 = d1(P0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
m7.BackgroundColor3 = e0[1]; m7.Font = Enum.Font.GothamBold; m7.TextColor3=Color3.fromRGB(255,141,151)
local Y5 = d1(P0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
Y5.BackgroundColor3 = e0[1]; Y5.Font = Enum.Font.GothamBold; Y5.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",S3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local Z5 = Instance.new("Frame", a0.body)
Z5.Size = UDim2.new(1,0,0,30); Z5.Position = UDim2.fromOffset(0,0)
Z5.BackgroundColor3 = e0[7]; Z5.BorderSizePixel = 0
local l3 = Instance.new("Frame", a0.body)
l3.Size = UDim2.new(1,0,0,270); l3.Position = UDim2.fromOffset(0,30)
l3.BackgroundColor3 = e0[1]; l3.BorderSizePixel = 0
a0.shade(l3,7,1,78)
local X1 = Instance.new("Frame", l3)
X1.Size=UDim2.fromScale(1,1);X1.BackgroundTransparency=1;X1.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
local E0=Instance.new("Frame",X1)
E0.Size=u(246,v[2]);E0.Position=u(12,v[1])
E0.BorderSizePixel=0;E0.BackgroundColor3=e0[7]
I0(E0,10)
local P0=W5(E0,u(12,6),u(214,23),v[3])
P0.BackgroundTransparency=1;P0.TextXAlignment=Enum.TextXAlignment.Left
P0.TextColor3=e0[2];P0.TextSize=14
end
end
local T3 = Instance.new("Frame", X1)
T3.Name = "BeeContainer"
T3.Position=UDim2.fromOffset(270,12);T3.Size=UDim2.fromOffset(218,246)
T3.BackgroundTransparency = 1
local K8 = Instance.new("UIListLayout", T3)
K8.Padding=UDim.new(0,9);K8.HorizontalAlignment=Enum.HorizontalAlignment.Center
K8.SortOrder = Enum.SortOrder.LayoutOrder
local Z4  = V5(X1, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local L8  = d1(X1, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local a5  = V5(X1, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local M8  = d1(X1, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local Q0,b5,V0,i2={},{},{},nil
local function A3(k0)
if V0[k0]~=nil and Q0.Parent and Q0[k0]==V0[k0] then
Q0[k0]=b5[k0]
end
if k0=="JumpPower" and i2~=nil then
if Q0.Parent and Q0.UseJumpPower then Q0.UseJumpPower=i2 end
i2=nil
end
V0[k0],b5[k0]=nil,nil
end
function a0.releaseMovement()
A3("WalkSpeed")
A3("JumpPower")
end
local function Fa(k0,M2,L0,c5)
if not M2 then A3(k0);return end
if k0=="JumpPower" then
if i2==nil then i2=Q0.UseJumpPower end
if not Q0.UseJumpPower then Q0.UseJumpPower=true end
end
local N8=Q0[k0]
if N8~=V0[k0] then b5[k0]=N8;V0[k0]=nil end
if c5 or N8<L0 then
Q0[k0]=L0
V0[k0]=Q0[k0]
end
end
function a0.syncMovement(c5)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=j0.Character and j0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=Q0 then
a0.releaseMovement()
Q0=h
end
local M2=a0.speedOn
if M2 and a0.outsideOnly then
local l0=j0.Character:FindFirstChild("HumanoidRootPart")
M2=l0~=nil and Y4(l0)==nil
end
Fa("WalkSpeed",M2,a0.walkSpeed,c5=="WalkSpeed")
Fa("JumpPower",a0.jumpOn,a0.jumpPower,c5=="JumpPower")
end
local u=UDim2.fromOffset
local function J0(y,p0,j1,U0,k0)
local l=W5(X1,u(22,y),u(53,35),p0)
l.BackgroundTransparency=1;l.TextSize=13
j1.Position=u(77,y);j1.Size=u(70,35)
U0.Position=u(151,y);U0.Size=u(48,35)
local _,B3=Y2(X1,u(205,y+7),u(40,20),true,function(on)
a0[k0]=on
a0.syncMovement()
end)
return B3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=J0(46,"Speed",Z4,L8,"speedOn")
a0.setJump=J0(88,"Jump",a5,M8,"jumpOn")
Z4.Text=tostring(a0.walkSpeed)
a5.Text=tostring(a0.jumpPower)
end
W5(X1,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local a6=V5(X1,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
a6.Text=tostring(a0.khoangcachpart)
local Ga=d1(X1,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local Ha=d1(X1,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local n7=d1(X1,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({Z4,a5,a6,L8,M8,Ga,Ha,n7}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
n7.BackgroundColor3=e0[1];n7.TextColor3=Color3.fromRGB(255,141,151)
local _, b6,    Cd     = H8(T3, "Vicious Bee")
local _, O8,  Dd   = H8(T3, "Windy Bee")
local _, o7,   Ed = H8(T3, "Sticker")
local N2 = Instance.new("Frame", l3)
N2.Size = UDim2.new(1,0,1,0); N2.BackgroundTransparency = 1; N2.Visible = false
local C3 = Instance.new("Frame", N2)
C3.Position = UDim2.fromOffset(253,10); C3.Size = UDim2.fromOffset(115,40)
C3.BackgroundColor3 = e0[7]; C3.BorderSizePixel = 0
C3.BackgroundTransparency = 0.3; I0(C3)
local U3 = Instance.new("TextLabel", C3)
U3.Position = UDim2.fromOffset(5,0); U3.Size = UDim2.fromOffset(63,40)
U3.BackgroundTransparency = 1; U3.Text = "Auto Farm"
U3.TextColor3 = e0[2]; U3.Font = Enum.Font.GothamBold
U3.TextSize = 11; U3.TextXAlignment = Enum.TextXAlignment.Left
local q2 = Instance.new("TextLabel", C3)
q2.Position = UDim2.fromOffset(69,7); q2.Size = UDim2.fromOffset(41,26)
q2.Text = "False"; q2.TextColor3 = e0[2]
q2.Font = Enum.Font.GothamBold; q2.TextSize = 11
q2.BackgroundColor3 = e0[1]; q2.BorderSizePixel = 0
I0(q2)
local d5 = d1(N2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
d5.BackgroundColor3 = e0[4]
local z0 = Instance.new("TextLabel", N2)
z0.Position = UDim2.new(0,253,0,100); z0.Size = UDim2.new(0.514,-20,0,25)
z0.BackgroundColor3 = e0[7]; z0.Text = "Mục tiêu: --"
z0.TextColor3 = e0[2]; z0.Font = Enum.Font.Gotham; z0.TextSize = 12
I0(z0)
local c6 = Instance.new("Frame", N2)
c6.Size = UDim2.new(0.486,0,1,0); c6.BackgroundTransparency = 1
local d6 = Instance.new("Frame", c6)
d6.Size = UDim2.new(1,0,0,30); d6.Position = UDim2.new(0,10,0,10)
d6.BackgroundTransparency = 1
local B2 = Instance.new("TextButton", d6)
B2.Size = UDim2.new(0.5,-5,1,0); B2.Position = UDim2.new(0,0,0,0)
B2.BackgroundColor3 = i7; B2.BorderSizePixel = 0
B2.Text = "Token"; B2.Font = Enum.Font.GothamBold
B2.TextSize = 13; B2.TextColor3 = e0[2]
I0(B2, 6)
local C2 = Instance.new("TextButton", d6)
C2.Size = UDim2.new(0.5,-5,1,0); C2.Position = UDim2.new(0.5,5,0,0)
C2.BackgroundColor3 = o2; C2.BorderSizePixel = 0
C2.Text = "Field"; C2.Font = Enum.Font.GothamBold
C2.TextSize = 13; C2.TextColor3 = e0[2]
I0(C2, 6)
local r2 = Instance.new("ScrollingFrame", c6)
r2.Size = UDim2.new(1,-20,0,210); r2.Position = UDim2.new(0,10,0,50)
r2.BackgroundColor3 = e0[1]; r2.BorderSizePixel = 0
r2.ScrollBarThickness = 6; r2.CanvasSize = UDim2.new(0,0,0,0)
I0(r2)
local e5 = Instance.new("UIGridLayout", r2)
e5.CellSize = UDim2.new(0,210,0,26)
e5.CellPadding = UDim2.new(0,4,0,4)
e5.HorizontalAlignment = Enum.HorizontalAlignment.Left
e5.SortOrder = Enum.SortOrder.LayoutOrder
local Ia = Instance.new("UIPadding", r2)
Ia.PaddingLeft = UDim.new(0,5); Ia.PaddingTop = UDim.new(0,4)
local s2 = Instance.new("ScrollingFrame", c6)
s2.Size = UDim2.new(1,-20,0,210); s2.Position = UDim2.new(0,10,0,50)
s2.BackgroundColor3 = e0[1]; s2.BorderSizePixel = 0
s2.ScrollBarThickness = 6; s2.CanvasSize = UDim2.new(0,0,0,0)
s2.Visible = false
I0(s2)
local f5 = Instance.new("UIGridLayout", s2)
f5.CellSize = UDim2.new(0,210,0,32)
f5.CellPadding = UDim2.new(0,4,0,4)
f5.HorizontalAlignment = Enum.HorizontalAlignment.Left
f5.SortOrder = Enum.SortOrder.LayoutOrder
local Ja = Instance.new("UIPadding", s2)
Ja.PaddingLeft = UDim.new(0,5); Ja.PaddingTop = UDim.new(0,4)
function i1.draw(t,i)
local U0 = Instance.new("TextButton", r2)
U0.BackgroundColor3 = t.priority and Q3 or o2
U0.BorderSizePixel = 0
U0.Text = t.name
U0.Font = Enum.Font.Gotham
U0.TextSize = 11
U0.TextColor3 = e0[2]
U0.TextXAlignment = Enum.TextXAlignment.Left
U0.LayoutOrder = i
I0(U0, 4)
local Ka = Instance.new("UIPadding", U0)
Ka.PaddingLeft = UDim.new(0,29)
Ka.PaddingRight = UDim.new(0,4)
U0.TextTruncate = Enum.TextTruncate.AtEnd
local e1 = Instance.new("ImageLabel")
e1.Name = "TokenIcon"
e1.BackgroundTransparency = 1
e1.AnchorPoint = Vector2.new(0,0.5)
e1.Position = UDim2.new(0,-25,0.5,0)
e1.Size = UDim2.fromOffset(21,21)
e1.ScaleType = Enum.ScaleType.Fit
e1.Active = false
e1.Image = t.id
e1.Parent = U0
U0.MouseButton1Click:Connect(function()
t.priority = not t.priority
S5[t.id] = t.priority or nil
U0.BackgroundColor3 = t.priority and Q3 or o2
end)
end
for i,t in ipairs(R3) do i1.byId[t.id]=t;i1.draw(t,i) end
do
local c=B8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(i1.observe,x.Parent)
elseif x.Name=="C" then task.defer(i1.observe,x) end
end)
D1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(B8:GetChildren()) do i1.observe(x) end
end
e5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
r2.CanvasSize = UDim2.new(0,0,0, e5.AbsoluteContentSize.Y + 10)
end)
local Fd = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local p7 = {}
local function Gd(c0)
for _, n in ipairs(K1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(Fd) do
local fb = Instance.new("TextButton", s2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = o2
fb.LayoutOrder = i
I0(fb, 4)
local Hd = Instance.new("UIPadding", fb)
Hd.PaddingLeft = UDim.new(0,33)
p7[n] = fb
fb.MouseButton1Click:Connect(function()
if Gd(n) then
table.clear(K1)
fb.BackgroundColor3 = o2
else
table.clear(K1)
table.insert(K1, n)
for c0, U0 in pairs(p7) do
U0.BackgroundColor3 = c0 == n and j7 or o2
end
end
end)
end
do
local Id={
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
local La={}
local X2=workspace:FindFirstChild("FlowerZones")
for c0,U0 in pairs(p7) do
local e1=Instance.new("ImageLabel")
e1.Name="FieldIcon"
e1.BackgroundTransparency=1
e1.AnchorPoint=Vector2.new(0,0.5)
e1.Position=UDim2.new(0,-29,0.5,0)
e1.Size=UDim2.fromOffset(24,24)
e1.ScaleType=Enum.ScaleType.Fit
e1.Active=false
e1.Image=Id[c0] or ""
e1.Parent=U0
La[c0]=e1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function Ma(D3,e1)
if not D3 then return false end
local Z2=D3:FindFirstChild("FieldIcon") or D3:FindFirstChild("Icon") or D3
local J1
if Z2:IsA("ImageLabel") or Z2:IsA("ImageButton") then J1=Z2.Image
elseif Z2:IsA("Decal") then J1=Z2.Texture
elseif Z2:IsA("StringValue") then J1=Z2.Value end
local id=J1 and i1.texture(J1)
if not id then return false end
e1.Image=id
if Z2:IsA("ImageLabel") or Z2:IsA("ImageButton") then
e1.ImageRectOffset=Z2.ImageRectOffset
e1.ImageRectSize=Z2.ImageRectSize
end
return true
end
local Jd=game:GetService("ReplicatedStorage")
local Na={}
for _,l0 in ipairs({Jd,j0.PlayerGui}) do
local X0=l0:FindFirstChild("FieldIcons",true)
if X0 then table.insert(Na,X0) end
end
for c0,e1 in pairs(La) do
if Ma(X2 and X2:FindFirstChild(c0),e1) then continue end
for _,X0 in ipairs(Na) do
if X0 and Ma(X0:FindFirstChild(c0),e1) then break end
end
end
end)
end
f5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
s2.CanvasSize = UDim2.new(0,0,0, f5.AbsoluteContentSize.Y + 10)
end)
B2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
r2.Visible = true; s2.Visible = false
B2.BackgroundColor3 = i7
C2.BackgroundColor3 = o2
end)
C2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
r2.Visible = false; s2.Visible = true
B2.BackgroundColor3 = o2
C2.BackgroundColor3 = j7
end)
local D2=Instance.new("ScrollingFrame",l3)
D2.Size=UDim2.fromScale(1,1)
D2.BackgroundTransparency=1
D2.BorderSizePixel=0
D2.Visible=false
D2.Active=true
D2.ScrollingDirection=Enum.ScrollingDirection.X
D2.CanvasSize=UDim2.fromOffset(1000,0)
D2.ScrollBarThickness=6
D2.ScrollBarImageColor3=e0[6]
local E2=Instance.new("Frame",D2)
E2.Size=UDim2.fromOffset(500,270)
E2.BackgroundTransparency=1
local f0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function z1(h1,x,y,w,h,a3,X5)
local l=W5(h1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),a3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=X5 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=X5 and 12 or 13
l.TextColor3=X5 and e0[6] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function J0(x,y,k0,c0)
local E0=Instance.new("Frame",E2)
E0.Position=u(x,y); E0.Size=u(230,36); E0.BorderSizePixel=0
E0.BackgroundTransparency=1;E0.BackgroundColor3=o2; I0(E0,7)
z1(E0,10,0,k0=="petal" and 88 or 165,36,c0)
if k0=="petal" then
local g5=d1(E0,u(100,6),u(68,24),"config")
g5.TextSize=12
I0(g5,5)
ui.petalConfig=g5
end
if k0 then
local _,B3=Y2(E0,u(178,8),u(40,20),false,function(v) f0[k0]=v end)
ui.set[k0]=B3
end
end
J0(12,7,"petal","Nhặt Petal")
z1(E2,36,42,152,20,"↳ Đào cây Petal")
local _,Kd=Y2(E2,u(193,44),u(34,17),false,function(v) f0.digBloom=v end)
ui.set.digBloom=Kd
J0(12,70,"precise","Precise Bee")
z1(E2,36,99,148,20,"↳ Chỉ ô cuối")
local _,Ld=Y2(E2,u(193,101),u(34,17),false,function(v) f0.preciseLast=v end)
ui.set.preciseLast=Ld
J0(12,118,"bubble","Chạm Bubble")
J0(256,7,"mobs","Giữ khoảng cách quái")
J0(256,49,"red","Né vùng đỏ")
J0(256,91,nil,"")
J0(12,160,nil,"Auto Sprinkler")
local function Oa(k0,x,y,c0,lo,hi)
z1(E2,x+10,y,155,36,c0)
local j1=V5(E2,u(x+160,y+4),u(60,28),"")
j1.BackgroundColor3=e0[4]
local function f6(L0)
local n=tonumber(L0)
if n and n==n then f0[k0]=math.clamp(n,lo,hi) end
j1.Text=tostring(f0[k0])
end
ui.boxes[k0]=f6
f6(f0[k0])
j1.FocusLost:Connect(function() f6(j1.Text) end)
end
Oa("gap",256,91,"Cách quái (stud)",6,36)
Oa("radius",256,133,"Tầm nhặt (stud)",12,150)
J0(256,172,"balloon","Nộp cả Balloon")
ui.live=z1(E2,16,229,264,17,"Chờ Auto Farm",true)
local q7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local Md,Nd,g6=c:ToHSV()
local V3=Md*360
if g6<=0.22 then return 11 end
if Nd<0.16 then return g6>=0.72 and 1 or 10 end
if V3<15 or V3>=345 then return 2 end
if V3<43 then return 3 end
if V3<72 then return 4 end
if V3<158 then return 5 end
if V3<195 then return 6 end
if V3<253 then return 7 end
if V3<292 then return 8 end
return 9
end
local n0=Instance.new("Frame",E2)
n0.Size=UDim2.fromScale(1,1)
n0.BackgroundColor3=e0[1]
n0.BorderSizePixel=0
n0.Active=true
n0.ZIndex=30
n0.Visible=false
local P8={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local W3={}
local i2=d1(n0,u(16,12),u(320,32),"")
local b3=d1(n0,u(346,12),u(136,32),"Xong")
local Pa=z1(n0,16,184,468,28,"")
local h5=z1(n0,16,219,468,32,"",true)
h5.TextWrapped=true
i2.ZIndex=31;b3.ZIndex=31;Pa.ZIndex=31;h5.ZIndex=31
local i5=d1(n0,u(0,46),UDim2.new(1,0,1,-46),"")
i5.BackgroundTransparency=1
i5.AutoButtonColor=false
i5.ZIndex=32
i5.Visible=false
local m3=Instance.new("Frame",n0)
m3.Position=u(16,47)
m3.Size=u(320,110)
m3.BackgroundColor3=e0[4]
m3.BorderSizePixel=0
m3.ZIndex=33
m3.Visible=false
I0(m3,6)
local x2={}
local function h6(E3)
m3.Visible=E3
i5.Visible=E3
i2.Text="Chế độ: "..P8[f0.petalMode]..(E3 and "  ▲" or "  ▼")
for i,J0 in ipairs(x2) do
local r4=i==f0.petalMode
J0.Text=(r4 and "   ✓   " or "         ")..P8[i]
J0.BackgroundColor3=r4 and Q3 or o2
end
end
local function F3()
local W0={}
for i,b in ipairs(W3) do
local on=f0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..q7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(W0,q7[i][1]) end
end
h6(false)
Pa.Text=f0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or f0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
h5.Text=#W0>0 and table.concat(W0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(o0)
f0.petalMode=(o0.petalMode==2 or o0.petalMode==3) and o0.petalMode or 1
f0.petalColors={}
if type(o0.petalColors)=="table" then
for i=1,#q7 do
local k0=tostring(i)
if o0.petalColors[k0]==true then f0.petalColors[k0]=true end
end
end
F3()
end
for i,c in ipairs(q7) do
local b=d1(n0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
W3[i]=b
b.Activated:Connect(function()
local k=tostring(i)
f0.petalColors[k]=not f0.petalColors[k] or nil
F3()
end)
end
for i,p0 in ipairs(P8) do
local J0=d1(m3,u(4,4+(i-1)*35),u(312,32),p0)
J0.ZIndex=34
J0.TextXAlignment=Enum.TextXAlignment.Left
I0(J0,4)
x2[i]=J0
J0.Activated:Connect(function()
f0.petalMode=i
F3()
end)
end
i2.Activated:Connect(function() h6(not m3.Visible) end)
i5.Activated:Connect(function() h6(false) end)
ui.petalConfig.Activated:Connect(function() h6(false);n0.Visible=true end)
b3.Activated:Connect(function() h6(false);n0.Visible=false end)
ui.setPetalFilter({})
end
local r7 = false
local s4             = {}
local j5         = {}
local t4        = {}
local Od   = 3
local Pd = 8
local _, Qd = Y2(
E2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(g6)
r7 = g6
if g6 then
table.clear(j5)
table.clear(t4)
end
end
)
do
local Rd = "Petal Wand"
local G3=Instance.new("Frame",N2)
G3.Position=UDim2.new(1,-125,0,10)
G3.Size=UDim2.fromOffset(115,40)
G3.BackgroundColor3=C3.BackgroundColor3
G3.BackgroundTransparency=0.3
G3.BorderSizePixel=0
I0(G3)
local u4=Instance.new("TextLabel",G3)
u4.BackgroundTransparency=1
u4.Size=UDim2.fromOffset(62,22)
u4.Position=UDim2.fromOffset(5,1)
u4.Text="Auto Dig"
u4.Font=Enum.Font.GothamBold
u4.TextSize=12
u4.TextColor3=e0[2]
local p0 = Instance.new("TextLabel", G3)
p0.Size = UDim2.fromOffset(107,15)
p0.Position = UDim2.fromOffset(4,23)
p0.BackgroundTransparency = 1
p0.TextColor3 = e0[2]
p0.TextSize = 11
p0.TextColor3=e0[6]
p0.Text = "phím tắt P"
local function s0(L0)
a0.digStatus = L0
end
local i6, A3
local function j6()
local up = A3
if not up then return true end
local ok = pcall(up)
if ok then A3 = nil end
return ok
end
local function h0()
local g2 = i6
i6 = nil
if g2 and g2 ~= coroutine.running() then pcall(task.cancel, g2) end
if not j6() then warn("Auto Dig: không nhả được input") end
if p0.Parent then s0("Tắt") end
end
local k6
local function n3(p2, Sd)
local t2 = p2.CFrame:PointToObjectSpace(Sd)
local s7 = p2.Size * 0.5
return math.abs(t2.X) <= s7.X and math.abs(t2.Z) <= s7.Z
and t2.Y >= -s7.Y - 3 and t2.Y <= s7.Y + 12
end
local function Td(a1)
local l0 = a1:FindFirstChild("HumanoidRootPart")
local X2 = workspace:FindFirstChild("FlowerZones")
if not l0 or not X2 then s0("Chờ vùng hoa") return false end
local d0 = l0.Position
if k6 and k6.Parent == X2 and n3(k6, d0) then return true end
k6 = nil
for _, p2 in ipairs(X2:GetChildren()) do
if p2:IsA("BasePart") and n3(p2, d0) then
k6 = p2
return true
end
end
s0("Ngoài ruộng")
return false
end
local function Sa()
if not j6() then error("Input release failed") end
if a0.usingStation then s0("Tạm dừng");return end
local a1 = j0.Character
local R0 = a1 and a1:FindFirstChildOfClass("Humanoid")
if not R0 or R0.Health <= 0 then s0("Chờ hồi sinh") return end
if not Td(a1) then return end
if w2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or w2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
s0("Tạm dừng")
return
end
local v4 = a1:FindFirstChild(Rd)
if not v4 then s0("Chờ gậy") return end
local Ta = a1:FindFirstChildOfClass("Tool")
if Ta and Ta ~= v4 then s0("Tool khác") return end
if v4:IsA("Tool") then
if not v4.Enabled then s0("Chờ Tool") return end
s0("Tool")
A3 = function() v4:Deactivate() end
v4:Activate()
elseif v4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then s0("Tạm dừng") return end
local d0 = w2:GetMouseLocation()
local pg = j0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, K0 in ipairs(pg:GetGuiObjectsAtPosition(d0.X,d0.Y)) do
if K0.Active or K0:IsA("GuiButton") or K0:IsDescendantOf(D1) then
s0("Trỏ ra ngoài UI")
return
end
end
s0("Petal Click")
if mouse1click then mouse1click() return end
if mouse1press and mouse1release then
A3 = mouse1release
mouse1press()
elseif click then
click()
return
else
A3 = function() A2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
A2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
end
else
s0("Sai loại gậy")
return
end
task.wait(0.05)
if not j6() then error("Input release failed") end
end
local Q8,Ua=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or Q8 or b0<Ua then return end
Q8=true
Ua=b0+math.max(0.15,f0.delay)
task.spawn(function()
local ok=pcall(Sa)
if not ok then j6() end
Q8=false
if not a0.digEnabled and a0.scriptEnabled then s0("Tắt") end
end)
end
local function Ud(M2)
a0.digEnabled=M2
h0()
if not M2 or not a0.scriptEnabled then return end
s0("Chuẩn bị")
i6 = task.defer(function()
task.wait(0.4)
while i6 == coroutine.running() and a0.scriptEnabled and D1.Parent do
local w4 = os.clock()
local ok = pcall(Sa)
if not ok then
j6()
s0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, f0.delay - (os.clock() - w4)))
end
end
if i6 == coroutine.running() then h0() end
end)
end
s0("Tắt")
a0.stopDig = h0
D1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
h0()
end)
local _,Vd=Y2(G3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, Ud)
ui.dig=Vd
do
local u=UDim2.fromOffset
local M1=Instance.new("Frame",D2)
M1.Size=u(500,262)
M1.Position=u(500,0)
M1.BackgroundTransparency=1
local function l6(h1,x,y,w,P0,to)
local b=d1(h1,u(x,y),u(w,24),P0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
I0(b,5)
b.Activated:Connect(function()
n4:Create(D2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
l6(E2,286,234,198,"Booster & Dispenser  ›",500)
l6(M1,14,234,92,"‹  Misc",0)
local Va={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function R8(h1,x,y,k0)
local _,B3=Y2(h1,u(x,y),u(36,18),false,function(on)
f0[k0]=on
if not on and k0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[k0]=B3
end
local function Y1(y,P0,k0,p1,V0,Wa)
local E0=Instance.new("Frame",M1)
E0.Size=u(468,36);E0.Position=u(14,y)
E0.BackgroundColor3=e0[7]
E0.BorderSizePixel=0;I0(E0,6)
z1(E0,10,0,122,36,P0,true)
local h5=z1(E0,138,0,184,36,"")
h5.TextSize=11
local g5=d1(E0,u(328,6),u(76,24),"config")
I0(g5,5)
R8(E0,420,9,k0)
local n0=Instance.new("Frame",M1)
n0.Size=u(500,260);n0.BackgroundColor3=e0[1]
n0.Active=true;n0.BorderSizePixel=0;n0.Visible=false
z1(n0,15,7,310,26,P0.."  /  Chọn máy",true)
local b3=d1(n0,u(395,7),u(88,26),"Xong")
I0(b3,4)
g5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=n0;n0.Visible=true
end)
b3.Activated:Connect(function() n0.Visible=false end)
for i=p1,V0 do
local s=Va[i]
local x=(i-p1)<5 and 12 or 260
local S8=40+((i-p1)%5)*35
local k="auto:"..s[1]
z1(n0,x,S8,115,26,s[2]).TextSize=12
local k5=z1(n0,x+113,S8,81,26,"Chưa rõ")
k5.TextSize=11
R8(n0,x+194,S8+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=k5,booster=Wa,master=k0}
end
if Wa then
z1(n0,260,40,195,26,"Farm field được buff",true)
R8(n0,454,44,"followBoost")
local Xa=z1(n0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
Xa.TextWrapped=true;Xa.TextSize=12
end
for j,p0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=d1(n0,u(14+(j-1)*126,222),u(118,28),p0)
I0(b,4)
b.Activated:Connect(function()
for i=p1,V0 do ui.set[ui.stations[i].key](j==1) end
end)
end
n0.ZIndex=40
for _,x in ipairs(n0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,l5=0,0
for i=p1,V0 do
local e=ui.stations[i]
if f0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then l5+=1 end
end
end
h5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,V0-p1+1,l5)
end
end
local Wd=Y1(44,"Auto Booster","autoBooster",1,3,true)
local Xd=Y1(86,"Auto Dispenser","autoDispenser",4,#Va,false)
function ui.stationCounts() Wd();Xd() end
ui.stationCounts()
ui.once=d1(M1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=Q3;I0(ui.once,5)
ui.stationInfo=z1(M1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local Q1 = Instance.new("Frame", l3)
Q1.Size = UDim2.new(1,0,1,0); Q1.BackgroundTransparency = 1; Q1.Visible = false
a0.statsPage=Instance.new("Frame",l3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local Yd={main=X1,farm=N2,stats=a0.statsPage,misc=D2,setting=Q1}
local W3={}
local function Ya(c0)
a0.activeTab=c0
for k0,M1 in pairs(Yd) do
M1.Visible=k0==c0
W3[k0].BackgroundColor3=k0==c0 and e0[3] or e0[7]
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local k0=c0:lower()
local b=d1(Z5,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
W3[k0]=b
b.MouseButton1Click:Connect(function() Ya(k0) end)
end
Ya("main")
end
local T8, Za, m6
P0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
T8 = true; Za = i.Position; m6 = S3.Position
end
end)
P0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then T8 = false end
end)
a0.connect(w2.InputChanged,function(i)
if T8 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - Za
S3.Position = UDim2.new(m6.X.Scale, m6.X.Offset+d.X, m6.Y.Scale, m6.Y.Offset+d.Y)
end
end)
local function H3(ab, bb)
ab.Text=bb and "Có mặt" or "Vắng"
ab.BackgroundColor3=bb and Color3.fromRGB(34,78,127) or e0[4]
end
local function U8()
for _, c in ipairs(o4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function Zd()
local w = l7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function t7(n6)
if not n6:IsA("Model") then return nil end
if n6.PrimaryPart then return n6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = n6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(n6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function m5(v0)
local q4=a0.markers[v0]
if q4 then
a0.markers[v0]=nil
q4.ind:Destroy()
end
end
local function ae(v0,P0,k3)
local V8=a0.markers[v0]
if V8 then
if V8.name.Text~=P0 then V8.name.Text=P0 end
return
end
local u=UDim2.fromOffset
local O2=Instance.new("Frame",D1)
O2.Name="LocateIndicator";O2.Size=u(144,40);O2.AnchorPoint=Vector2.new(0.5,0.5)
O2.Visible=false;O2.BorderSizePixel=0;O2.BackgroundTransparency=0.08
O2.BackgroundColor3=e0[1]
I0(O2,10)
local cb=Instance.new("UIStroke",O2)
cb.Color=k3;cb.Transparency=0.58
local function b1(x,y,w,h,a3,P1,n5)
local l=Instance.new("TextLabel",O2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=a3;l.TextColor3=n5
l.TextSize=P1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local l6=b1(5,8,24,24,"●",16,k3)
l6.TextXAlignment=Enum.TextXAlignment.Center
local c0=b1(33,3,108,17,P0,12,Color3.new(1,1,1))
local R1=b1(33,20,108,16,"",11,e0[6])
local o6=Instance.new("UIScale",O2);o6.Scale=0.82
n4:Create(o6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[v0]={ind=O2,arrow=l6,name=c0,distance=R1,updated=0}
end
a0.connect(W2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local db=workspace.CurrentCamera
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for v0,m in pairs(a0.markers) do
if not v0.Parent then m5(v0);continue end
if not db or not l0 then m.ind.Visible=false;continue end
local pt,o5=db:WorldToScreenPoint(v0.Position)
local P1=D1.AbsoluteSize
local cx,cy=P1.X/2,P1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not o5 then
if dx==0 and dy==0 then dy=1 end
local eb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/eb,dy/eb
else dy-=36 end
local r0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(r0,1-math.exp(-24*dt)) or r0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=o5 and "●" or "➤"
m.arrow.Rotation=o5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(v0.Position-l0.Position).Magnitude)
end
end
end)
local function be()
for _, c in ipairs(o4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function gb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function ce()
if not a0.scriptEnabled then return end
H3(b6, X4:FindFirstChild("WaitingThorn") ~= nil or U8())
H3(O8, Zd())
local q1 = 0
for _, c in ipairs(T5:GetChildren()) do if c.Name == "HiddenStickerPart" then q1 += 1 end end
H3(o7, q1 > 0)
if q1 > 0 then o7.Text = tostring(q1) end
end
ce()
local function W8()
local q1 = 0
for _, c in ipairs(T5:GetChildren()) do if c.Name == "HiddenStickerPart" then q1 += 1 end end
o7.Text = q1 > 0 and tostring(q1) or "0"
o7.BackgroundColor3=q1>0 and Color3.fromRGB(34,78,127) or e0[4]
end
W8()
a0.connect(T5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then W8() end end)
a0.connect(T5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then W8(); m5(c) end end)
a0.connect(X4.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then H3(b6,true) end end)
a0.connect(X4.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then m5(c); H3(b6,U8()) end end)
a0.connect(o4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not X4:FindFirstChild("WaitingThorn") then H3(b6,true) end
if string.find(ln,"windy") then gb() end
end
end)
a0.connect(o4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = t7(c); if bp then m5(bp) end
H3(b6, X4:FindFirstChild("WaitingThorn") ~= nil or U8())
end
if string.find(ln,"windy") then gb() end
end
end)
a0.connect(l7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then H3(O8,true) end end)
a0.connect(l7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then m5(c); H3(O8,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(R5.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function X8(O0)
local p5=a0.decals[O0]
if p5 and p5.part.Parent==O0 and p5.part.Name=="FrontDecal" and p5.part.Texture==p5.raw then return p5.id end
local f=O0:FindFirstChild("FrontDecal") or O0:FindFirstChild("BackDecal")
if not f then return nil end
local id=i1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[O0]={part=f,raw=f.Texture,id=id} end
return id
end
local function de(on)
if on then
q2.Text = "True"; q2.BackgroundColor3 = Color3.fromRGB(34,78,127); q2.TextColor3=Color3.fromRGB(107,232,177)
d5.Text = "⏹ Tắt Auto Farm"; d5.BackgroundColor3 = e0[3]
else
q2.Text = "False"; q2.BackgroundColor3 = e0[1]; q2.TextColor3=Color3.fromRGB(255,141,151)
d5.Text = "▶ Bật Auto Farm"; d5.BackgroundColor3 = e0[4]
m0(z0,"Mục tiêu: --")
end
end
local ee = 2.5
local j2 = false
local hb = 6
local u7 = Vector3.new(0, -100000, 0)
local function Y8()
if C8.Value > 0 and U5.Value >= C8.Value then
j2 = true
elseif U5.Value <= 0 then
j2 = false
end
end
a0.connect(U5:GetPropertyChangedSignal("Value"),Y8)
a0.connect(C8:GetPropertyChangedSignal("Value"),Y8)
Y8()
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
local g0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, Z0["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, Z0["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local ib = {
["Sunflower Field -> Dandelion Field"]  = g0[1],
["Sunflower Field -> Mushroom Field"]   = g0[1],
["Dandelion Field -> Mushroom Field"]   = g0[2],
["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Sunflower Field -> Spider Field"]        = g0[3],
["Sunflower Field -> Bamboo Field"]        = g0[3],
["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Dandelion Field -> Blue Flower Field"]   = g0[4],
["Dandelion Field -> Spider Field"]        = g0[5],
["Dandelion Field -> Bamboo Field"]        = g0[5],
["Dandelion Field -> Pineapple Patch"]     = g0[6],
["Mushroom Field -> Blue Flower Field"]    = g0[4],
["Mushroom Field -> Spider Field"]         = g0[5],
["Mushroom Field -> Bamboo Field"]         = g0[5],
["Mushroom Field -> Pineapple Patch"]      = g0[6],
["Blue Flower Field -> Spider Field"]      = g0[7],
["Blue Flower Field -> Bamboo Field"]      = g0[7],
["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Spider Field -> Bamboo Field"]           = g0[2],
["Spider Field -> Pineapple Patch"]        = { Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Bamboo Field -> Pineapple Patch"]        = { WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Blue Flower Field -> Strawberry Field"]  = g0[7],
["Spider Field -> Strawberry Field"]       = g0[2],
["Bamboo Field -> Strawberry Field"]       = g0[2],
["Pineapple Patch -> Strawberry Field"]    = g0[8],
["Strawberry Field -> Cactus Field"]       = g0[9],
["Strawberry Field -> Pumpkin Patch"]      = g0[9],
["Strawberry Field -> Pine Tree Forest"]   = g0[9],
["Strawberry Field -> Mountain Top Field"] = { WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
["Cactus Field -> Pumpkin Patch"]          = g0[2],
["Cactus Field -> Pine Tree Forest"]       = g0[2],
["Cactus Field -> Mountain Top Field"]     = g0[10],
["Pumpkin Patch -> Pine Tree Forest"]      = g0[2],
["Pumpkin Patch -> Mountain Top Field"]    = g0[10],
["Pine Tree Forest -> Mountain Top Field"] = g0[10],
["Rose Field -> Sunflower Field"]          = { WP.goc_rose_field },
["Rose Field -> Dandelion Field"]          = g0[11],
["Rose Field -> Mushroom Field"]           = g0[11],
["Rose Field -> Blue Flower Field"]        = { WP.goc_rose_field, WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Rose Field -> Spider Field"]             = g0[12],
["Rose Field -> Bamboo Field"]             = g0[12],
["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Rose Field -> Strawberry Field"]         = g0[12],
["Rose Field -> Cactus Field"]             = g0[13],
["Rose Field -> Pumpkin Patch"]            = g0[13],
["Rose Field -> Pine Tree Forest"]         = g0[13],
["Rose Field -> Mountain Top Field"]       = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
["Sunflower Field -> Cactus Field"]        = g0[14],
["Sunflower Field -> Pumpkin Patch"]       = g0[14],
["Sunflower Field -> Pine Tree Forest"]    = g0[14],
["Dandelion Field -> Cactus Field"]        = g0[15],
["Dandelion Field -> Pumpkin Patch"]       = g0[15],
["Dandelion Field -> Pine Tree Forest"]    = g0[15],
["Mushroom Field -> Cactus Field"]         = g0[15],
["Mushroom Field -> Pumpkin Patch"]        = g0[15],
["Mushroom Field -> Pine Tree Forest"]     = g0[15],
["Sunflower Field -> Strawberry Field"]    = g0[3],
["Dandelion Field -> Strawberry Field"]    = g0[5],
["Mushroom Field -> Strawberry Field"]     = g0[5],
["Pineapple Patch -> Cactus Field"]        = g0[16],
["Pineapple Patch -> Pumpkin Patch"]       = g0[16],
["Pineapple Patch -> Pine Tree Forest"]    = g0[16],
["Stump Field -> Sunflower Field"]         = g0[8],
["Stump Field -> Dandelion Field"]         = g0[8],
["Stump Field -> Mushroom Field"]          = g0[8],
["Stump Field -> Blue Flower Field"]       = g0[8],
["Stump Field -> Spider Field"]            = g0[8],
["Stump Field -> Bamboo Field"]            = g0[8],
["Stump Field -> Strawberry Field"]        = g0[8],
["Stump Field -> Pineapple Patch"]         = g0[2],
["Stump Field -> Cactus Field"]            = g0[8],
["Stump Field -> Pumpkin Patch"]           = g0[8],
["Stump Field -> Pine Tree Forest"]        = g0[8],
["Stump Field -> Rose Field"]              = g0[8],
["Stump Field -> Mountain Top Field"]      = g0[8],
["Stump Field -> Coconut Field"]           = g0[8],
["Stump Field -> Pepper Patch"]            = g0[8],
["Coconut Field -> Pepper Patch"]          = g0[2],
["Sunflower Field -> Coconut Field"]       = g0[2],
["Dandelion Field -> Coconut Field"]       = g0[2],
["Mushroom Field -> Coconut Field"]        = g0[2],
["Rose Field -> Coconut Field"]            = g0[2],
["Spider Field -> Coconut Field"]          = g0[2],
["Sunflower Field -> Pepper Patch"]        = g0[2],
["Mushroom Field -> Pepper Patch"]         = g0[2],
}
local jb = {
["Sunflower Field"]   = { WP.cong_1_sunflower },
["Dandelion Field"]   = g0[17],
["Mushroom Field"]    = g0[17],
["Clover Field"]      = { WP.gan_spawn_chung, Z0["Dandelion Field"].pos },
["Spider Field"]      = g0[18],
["Strawberry Field"]  = g0[18],
["Bamboo Field"]      = g0[18],
["Pineapple Patch"]   = g0[19],
["Blue Flower Field"] = { WP.gan_spawn_chung, WP.dau_cong_5, WP.dau_blue_flower_field },
["Cactus Field"]      = g0[20],
["Pumpkin Patch"]     = g0[20],
["Pine Tree Forest"]  = g0[20],
["Rose Field"]        = { WP.cong_1_sunflower, WP.goc_rose_field },
["Mountain Top Field"]= { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
["Stump Field"]       = g0[19],
["Coconut Field"]     = g0[2],
["Pepper Patch"]      = g0[2],
["Ant Field"]         = g0[2],
}
local function fe(kb, lb, p6)
local mb  = 1
local Z8 = math.huge
for i, d0 in ipairs(kb) do
local d = (d0 - lb).Magnitude
if d < Z8 then
Z8 = d
mb  = i
end
end
local ge = (lb - p6).Magnitude
if ge < Z8 then
return #kb + 1
end
return mb
end
local function a9(S0,d0,r0,q6)
if not S0 or #S0==0 then return {} end
if q6 then
local x4={}
for i=#S0,1,-1 do x4[#x4+1]=S0[i] end
S0=x4
end
local o3={}
for i=fe(S0,d0,r0 or d0),#S0 do
if (S0[i]-d0).Magnitude>hb then o3[#o3+1]=S0[i] end
end
return o3
end
local function he(a,b,d0)
local S0=ib[a.." -> "..b]
local x4=not S0 and ib[b.." -> "..a]
if not S0 and not x4 then return nil end
return a9(S0 or x4,d0,Z0[b] and Z0[b].pos,x4)
end
local function ie(c0,d0)
return a9(jb[c0],d0,Z0[c0] and Z0[c0].pos)
end
local function je(c0,d0)
local F2=j0:FindFirstChild("SpawnPos")
return a9(jb[c0],d0,F2 and F2.Value.Position,true)
end
local w1=0
local function E1(h,r,F0,h0,r6,b9,v7,ke,le)
local G2=w1
local k1=1
local function q5()
return G2~=w1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (h0 and h0())
end
local function w7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function nb(r1,S0)
local x1,s1=1,false
local y4
if S0 then
y4=S0.Blocked:Connect(function(i) if i>=x1 then s1=true end end)
end
local function t1()
local x7
local I3=r.Position
local z4=I3
local function ob(b0)
local P2=a0.jumpOrigin
local p=r.Position
if P2 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (P2.X-p.X)^2+(P2.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(r1) do
x1=i
local q=wp.Position
local V0=i==#r1
local pb=wp.Action==Enum.PathWaypointAction.Jump
local C0,g1,r5=math.huge,os.clock(),0
local p3,c9=0,0
local y7=pb
local s5
local x0=q-r.Position
local s6=r1[i-1] and r1[i-1].Position or le or z4
local d9=r1[i+1] and r1[i+1].Position or ke
local qb=false
local X3=q-s6
local A4=math.sqrt(X3.X^2+X3.Z^2)
if d9 and A4>0.5 and not pb and not v7 then
local A1=d9-q
local me=X3.X*A1.X+X3.Z*A1.Z
qb=me>0.96*A4*math.sqrt(A1.X^2+A1.Z^2) and math.abs(A1.Y)<6
end
while true do
if q5() or s1 then return false end
if w7(F0,r6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
x7=x7 or b0
if b0-x7>1.5 then return false end
W2.PreSimulation:Wait()
continue
elseif x7 then
return false
end
local d0=r.Position
local T0=q-d0
local d=math.sqrt(T0.X*T0.X+T0.Z*T0.Z)
local H2=h.FloorMaterial==Enum.Material.Air
local t5=V0 and r6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if qb and (H2 or math.abs(T0.Y)<5.5) and T0.Y<=3 then
local rb=-(X3.X*T0.X+X3.Z*T0.Z)/A4
local ne=math.abs(X3.X*T0.Z-X3.Z*T0.X)/A4
if rb>=0 and rb<24 and ne<=4 then
h:MoveTo(d9)
if V0 then return true end
break
end
end
local z7=false
do
local dx,dz=d0.X-I3.X,d0.Z-I3.Z
local t=math.clamp(((q.X-I3.X)*dx+(q.Z-I3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-I3.X-t*dx,q.Z-I3.Z-t*dz
z7=x*x+z*z<=t5*t5 and (math.abs(T0.Y)<=5.5 or (H2 and T0.Y<0))
end
local B4=x0.X*T0.X+x0.Z*T0.Z<=0
if V0 and H2 and (s5 or z7 or d<=t5 or (B4 and d<=t5+3)) then
s5=s5 or b0
if b0-s5>2 then return false end
h:Move(Vector3.zero,false)
I3=d0
W2.PreSimulation:Wait()
continue
end
if V0 and (s5 or (z7 and B4)) then
if math.abs(T0.Y)<=5.5 and d<=t5+(v7 and 1.5 or 2) then return true end
s5=nil
end
if (not V0 and z7) or w7(q,t5) then
if y7 and not H2 and not V0 then
h:MoveTo(r1[i+1].Position)
ob(b0)
end
break
end
if H2 then
p3,c9=0,0
elseif d<C0-0.45 then
C0,g1,r5=d,b0,0
elseif b0-g1>1.45 then
return false
elseif (r5==0 and b0-g1>0.32) or (r5==1 and b0-g1>0.88) then
p3,c9=(v7 or r5==0) and 0 or k1*0.6,b0+0.25
k1=-k1
r5+=1
y7=r5==1
end
if b0>=c9 then p3=0 end
local x,z=T0.X,T0.Z
if d<0.5 then
local sb=r1[i+1] and r1[i+1].Position or F0
x,z=sb.X-d0.X,sb.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local u5=math.max(0.001,math.sqrt((x*x+z*z)*(1+p3*p3)))
local C4=Vector3.new((x-z*p3)/u5,0,(z+x*p3)/u5)
h:MoveTo((v7 or V0 or H2) and p3==0 and d>=0.5 and q or d0+C4*math.clamp(d,8,20))
if y7 and not H2 then
ob(b0)
y7=false
end
I3=d0
W2.PreSimulation:Wait()
end
end
if w7(F0,r6) then h:MoveTo(F0);return true end
return false
end
local ok,o3=pcall(t1)
if (not ok or not o3) and r.Parent and h.Health>0 and G2==w1 and j0.Character==r.Parent then h:Move(Vector3.zero,false) end
if y4 then y4:Disconnect() end
if not ok then warn("BeeField travel",o3) end
return ok and o3
end
if q5() then return false end
if w7(F0,r6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not b9 then
for v5=1,3 do
if q5() then return false end
local S0
local ok,r1=pcall(function()
S0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=v5==1 and 8 or 5
})
S0:ComputeAsync(r.Position,F0)
if S0.Status==Enum.PathStatus.Success then return S0:GetWaypoints() end
end)
local tb=false
if ok and r1 and #r1>0 and not q5() then
if (r1[#r1].Position-F0).Magnitude>r6 then table.insert(r1,{Position=F0}) end
tb=nb(r1,S0)
end
if S0 then S0:Destroy() end
if tb then return true end
if q5() then return false end
if not ok or not r1 or #r1==0 then break end
end
end
if q5() then return false end
return nb({{Position=F0}},nil)
end
local function f9(h,r,F0,h0)
return E1(h,r,F0,h0,4,false)
end
function a0.climbStump(h,r,h0)
local function F1(q,P3,g9)
if h0() then return false end
m0(z0,"Stump Field • "..P3)
return E1(h,r,q,h0,2.4,not g9,true)
end
local function t6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function u6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if t6(p)==0 then
if not F1(WP.chan_cau_thang_10,"Chân dốc",true) then
if h0() or t6(r.Position)==0 then return false end
end
p=r.Position
end
if t6(p)==1 then
if not F1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (t6(p)==2 and p.X<218 and p.Z>42) then
if not F1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if t6(p)~=2 then return false end
if not F1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for v5=1,2 do
if h0() then return false end
if u6() then return true end
if h0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,F0,Q2)
local A7=c0=="Pepper Patch"
local v6=Vector3.new(-365.53,97.8,485.64)
if not A7 and c0~="Coconut Field" then return false end
local G2=w1
local function h0()
return w1~=G2 or Q2() or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0
end
local function F1(x,y,z,p0)
if h0() then return false end
m0(z0,c0.." • "..p0)
return E1(h,r,Vector3.new(x,y,z),h0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=w1 or p.Y<76 then a0.middleRoot=nil end
if A7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,w1
end
local function oe()
local h9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function ub(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local p1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then p1=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then p1=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then p1=2 end
for i=p1,#h9 do
local q=h9[i]
if h0() then return false end
m0(z0,c0.." • Bậc đá "..i.."/4")
if not ub(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local B7=Vector3.new(-272,5,318)
if not F1(B7.X,B7.Y,B7.Z,"Chân đá") and (h0() or (r.Position-B7).Magnitude>9) then return false end
m0(z0,c0.." • Bậc đá 1/4")
end
local Y0,Y3=os.clock(),-math.huge
local C0,vb=math.huge,Y0
while not ub(q) do
if h0() then return false end
local b0=os.clock()
if b0-Y0>5 or (i>1 and r.Position.Y<h9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local T0=q-r.Position
local R1=math.sqrt(T0.X^2+T0.Z^2)
h:MoveTo(q)
if R1<C0-0.5 then C0,vb=R1,b0 end
local wb=b0-vb>=0.35
local b3=R1<22 or (i==1 and R1<=28)
if T0.Y>3 and (b3 or (wb and R1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-Y3>0.32 then
Y3=b0
h.Jump=true
if wb then
m0(z0,c0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
W2.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not oe() or h0() then return false end
p=r.Position
end
local function pe()
if not F1(-328,50,398,"Đến khe đá") or h0() then return false end
m0(z0,c0.." • Nhảy khe đá")
local xb=Vector3.new(-339,81.5,455)
local yb=Vector3.new(0,0,1)
local k0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function zb()
if not h0() then h:Move(yb,false) end
end
local qe=pcall(function()
W2:BindToRenderStep(k0,Enum.RenderPriority.Input.Value+1,zb)
end)
local ok,y2=pcall(function()
local Y0=os.clock()
local Y3=Y0-1
local Ab,g1,Bb=r.Position.Y,Y0,r.Position.Z
while not h0() do
local b0,d0=os.clock(),r.Position
local J3=h.FloorMaterial~=Enum.Material.Air
if J3 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>Ab+1 then Ab,g1=d0.Y,b0 end
if d0.Z>Bb+0.8 then Bb,g1=d0.Z,b0 end
if b0-Y0>9 or b0-g1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((xb.X-d0.X)/math.max(5,xb.Z-d0.Z),-0.85,0.85)
elseif b0-g1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-g1)*7),-0.95,0.95)
end
yb=Vector3.new(dx,0,1).Unit
zb()
if J3 and d0.Z>=403 and d0.Z<432 and b0-Y3>=0.23 then
Y3=b0
h.Jump=true
end
W2.PreSimulation:Wait()
end
return false
end)
if qe then W2:UnbindFromRenderStep(k0) end
if not ok then warn("BeeField gap",y2) end
if not h0() then h:Move(Vector3.zero,false) end
return ok and y2
end
local w6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
w6=pe()
if h0() then return false end
p=r.Position
if not w6 then a0.gapRetry=os.clock()+20 end
end
if w6 and A7 then a0.middleRoot,a0.middleTrip=r,w1 end
local Cb=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not w6 and not Cb and (p.Y<64 or p.Z<385) then
if not F1(-368,50,385,"Cổng 35") then return false end
if not F1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Cb then
if not F1(-423,50,405,"Chân bậc phải") then return false end
end
local function Db(x,y,z,p0)
m0(z0,c0.." • "..p0)
local r0=Vector3.new(x,y,z)
local Y0,Y3=os.clock(),-math.huge
while not h0() do
local b0=os.clock()
local T0=r0-r.Position
local K3=h.FloorMaterial~=Enum.Material.Air
if K3 and math.abs(T0.Y)<3 and T0.X^2+T0.Z^2<=12 then return true end
if b0-Y0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(r0)
if K3 and T0.Y>3 and b0-Y3>=0.3 then
Y3=b0
h.Jump=true
end
W2.PreSimulation:Wait()
end
return false
end
if not Db(-427,59.6,419,"Bậc phải") then return false end
if not Db(-425,71.5,435,"Bậc đầu") then return false end
if not F1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if A7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not F1(-315,71.5,512,"Mép Coconut") then return false end
if not F1(-383,71.5,455,"Chân bậc") then return false end
if not F1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,w1
end
if a0.middleRoot==r then
if (r.Position-v6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not F1(v6.X,v6.Y,v6.Z,"Spirit Bear") then return false end
end
if h0() or h.FloorMaterial==Enum.Material.Air or (r.Position-v6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not F1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not F1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not w6 then
if p.Y>90 and not F1(-385,97.5,483,"Spirit Bear") then return false end
if not F1(-381,71.5,453,"Xuống Coconut") then return false end
if not F1(-332,81.5,452,"Mép bậc") then return false end
end
if h0() then return false end
m0(z0,"→ "..c0)
return E1(h,r,F0,h0,4,false)
end
local function i9(h,r,r1,F0,p0,Q2,re)
local G2=w1
local function h0()
return G2~=w1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (Q2 and Q2())
end
m0(z0,p0)
if re and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,h0) then
if not h0() then task.wait(0.45) end
return false
end
r1={WP.cong_10}
end
if E1(h,r,F0,h0,4,false) then return true end
if h0() then return false end
m0(z0,p0.." • Đổi tuyến")
local se=r.Position
for i,p in ipairs(r1 or {}) do
if h0() then return false end
if (r.Position-F0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=hb then continue end
if not E1(h,r,p,h0,4,true,false,r1[i+1] or F0,r1[i-1] or se) and not E1(h,r,p,h0,4,false) then break end
end
if h0() then return false end
local C7=E1(h,r,F0,h0,4,false)
if not C7 and not h0() then task.wait(0.4) end
return C7
end
function a0.field()
if a0.autoQuest then return a0.questField or K1[1] end
local b=a0.boost
if b and f0.followBoost and b.base==K1[1] and b.untilTime>os.clock() then return b.name end
return K1[1]
end
local function Eb()
local c0=a0.field()
return c0,Z0[c0]
end
local function w5()
A2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
A2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function te(Z1, j9)
Z1    = Z1    or 3
j9 = j9 or 0.3
for i = 1, Z1 do
w5()
task.wait(j9)
end
end
local function Fb(R0, u0)
local F2 = j0:FindFirstChild("SpawnPos")
if not F2 then return end
if (F2.Value.Position - u7).Magnitude > 0.1 then return end
local ue = workspace:WaitForChild("HivePlatforms")
for _, Z3 in ipairs(ue:GetChildren()) do
if not a0.autoFarm then return end
local D4 = Z3:FindFirstChild("PlayerRef")
if D4 and D4.Value == j0.Name then
local x6 = Z3:FindFirstChild("Platform")
if x6 then f9(R0, u0, x6.Position, nil) end
return
end
if D4 and D4.Value ~= nil and D4.Value ~= "" then continue end
local x6 = Z3:FindFirstChild("Platform")
if not x6 then continue end
if not f9(R0, u0, x6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
te(1, 0.3)
if (F2.Value.Position - u7).Magnitude > 0.1 then
print("✅ Claimed:", Z3.Name); return
end
if D4 and D4.Value == j0.Name then
print("✅ Claimed (ref):", Z3.Name); return
end
end
end
local function k9(K0)
if K0:IsA("BasePart") then return K0.Position end
if K0:IsA("Model") then
if K0.PrimaryPart then return K0.PrimaryPart.Position end
local bp = K0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, ve = pcall(function() return K0:GetPivot().Position end)
return ok and ve or nil
end
return nil
end
local function Gb(K0)
local a4 = K0:FindFirstChild("Owner") or K0:FindFirstChild("Player")
if a4 then
if a4:IsA("ObjectValue") then return a4.Value == j0 end
if a4:IsA("StringValue") then return a4.Value == j0.Name end
if a4:IsA("IntValue") or a4:IsA("NumberValue") then return a4.Value == j0.UserId end
end
local l9 = K0:GetAttribute("Owner") or K0:GetAttribute("UserId")
if l9 ~= nil then
return l9 == j0.Name or l9 == j0.UserId
end
return nil
end
local function we(f1, H0)
local E4 = workspace:FindFirstChild("Gadgets")
if not E4 then return false end
local y6 = s4[H0]
if y6 then
for i = #y6, 1, -1 do
local D7 = y6[i]
if not D7 or not D7.Parent or D7.Parent ~= E4 then
table.remove(y6, i)
else
local d0 = k9(D7)
if d0 and W1(d0, f1) then
return true
end
end
end
if #y6 == 0 then s4[H0] = nil end
end
for _, s in ipairs(E4:GetChildren()) do
if Gb(s) == true then
local d0 = k9(s)
if d0 and W1(d0, f1) then
s4[H0] = s4[H0] or {}
if not table.find(s4[H0], s) then
table.insert(s4[H0], s)
end
return true
end
end
end
return false
end
local function xe(R0, u0, f1, H0)
if not r7 then return end
if we(f1, H0) then
t4[H0] = 0
j5[H0]  = nil
return
end
if (t4[H0] or 0) >= Od then return end
local Hb = j5[H0]
if Hb and os.clock() < Hb then return end
local E4 = workspace:FindFirstChild("Gadgets")
if not E4 then return end
local I2 = f1.pos
if (u0.Position - I2).Magnitude > 8 then
local C7 = f9(R0, u0, I2, function()
return not a0.autoFarm or not r7 or a0.field()~=H0 or j2 or R0.Health <= 0
end)
if not C7 then return end
end
local L3 = {}
for _, K0 in ipairs(E4:GetChildren()) do
L3[K0] = true
end
A2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
A2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local E7 = {}
local y3 = os.clock() + 1.0
while os.clock() < y3 do
task.wait(0.1)
if not u0 or not u0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(R0,u0) then break end
for _, K0 in ipairs(E4:GetChildren()) do
if not L3[K0] and Gb(K0) ~= false then
local d0 = k9(K0)
if d0 and W1(d0, f1) and (d0 - u0.Position).Magnitude <= 18 then
table.insert(E7, K0)
end
end
end
if #E7 > 0 then break end
end
if #E7 > 0 then
s4[H0]      = E7
t4[H0] = 0
j5[H0]  = nil
else
t4[H0] = (t4[H0] or 0) + 1
j5[H0]  = os.clock() + Pd
end
end
local x5      = {}
local F7 = true
local Ib = nil
for _,t in ipairs(R3) do if not i1.extra[t.id] then k7[t.id]=t.name end end
local y5 = B8
local b4={}
do
local J2=setmetatable({},{__mode="k"})
local ye={10,45,math.huge}
local function q4(t)
local a=J2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or X8(t)~=a.id then
J2[t]=nil
return nil
end
end
return a
end
function b4.allowed(t,b0)
if not t or t.Parent~=y5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=q4(t)
if a and b0<a.untilTime then return false end
local m9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if m9 and m9:IsA("Decal") then
if m9.Transparency>=0.99 then
local q6=t:FindFirstChild("BackDecal")
if not q6 or not q6:IsA("Decal") or q6.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function b4.mark(t,c4)
if t.Parent~=y5 then return end
local a=q4(t) or {id=X8(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=c4 and math.huge or os.clock()+ye[math.min(a.tries,3)]
J2[t]=a
end
function b4.remove(t) J2[t]=nil end
end
local function ze()
table.clear(x5)
local H0 = a0.field()
if not H0 then return end
local f1 = Z0[H0]
if not f1 then return end
for _, O0 in ipairs(y5:GetChildren()) do
if O0.Name == "C" and O0:IsA("BasePart") and W1(O0.Position, f1) then
x5[O0] = true
end
end
F7 = false
end
a0.connect(y5.ChildAdded,function(O0)
if O0.Name ~= "C" or not O0:IsA("BasePart") then return end
local H0 = a0.field()
if not H0 then return end
local f1 = Z0[H0]
if f1 and W1(O0.Position, f1) then
x5[O0] = true
end
end)
a0.connect(y5.ChildRemoved,function(O0)
x5[O0] = nil
a0.decals[O0]=nil
b4.remove(O0)
end)
local A0={}
P3="Misc"
local function Ae()
local z5,s1,F4={}, {}, {}
local z6,Jb={},{}
local n9=Aa
local Q0,g1,C0,Kb,d4,A6,q1,Lb=nil,0,math.huge,0,nil,{},0,0
local G7=0
local function B1(p) return Vector3.new(p.X,0,p.Z) end
local function u1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local A5,e4,G4={},{},{}
local H7=setmetatable({},{__mode="k"})
local q3=setmetatable({},{__mode="k"})
local M0,c3
local function I7(p,b0,l1)
for _,b in ipairs(e4) do
if l1 and b.plant==l1 then return b end
end
local b={p=p,t=b0,plant=l1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(e4,b)
return b
end
local function Be(x,p,b0)
if q3[x] then return q3[x] end
local k2,S1=nil,math.huge
for l1,I2 in pairs(G4) do
local d=u1(p,I2)
if d<12 and d<S1 and math.abs(I2.Y-p.Y)<40 then
k2,S1=l1,d
end
end
if k2 then q3[x]=I7(G4[k2],b0,k2);return q3[x] end
for _,b in ipairs(e4) do
local d=u1(p,b.p)
if math.abs((A5[x] or b0)-b.t)<1.4 and d<S1 and d<(b.plant and 40 or 22) then
k2,S1=b,d
end
end
q3[x]=k2 or I7(p,b0,nil)
return q3[x]
end
local B6=setmetatable({},{__mode="k"})
local Mb=0
local function Ce(b0)
for x,D3 in pairs(B6) do
local z4=D3.origin
if not x.Parent then
B6[x]=nil
elseif not x:IsDescendantOf(D3.plant) or u1(x.Position,z4)>3.5
or x.Position.Y-z4.Y>3.5 then
z5[x]="petal"
A5[x]=b0
B6[x]=nil
q3[x]=I7(D3.center,b0,D3.plant)
end
end
end
local function De(b0)
if b0<Mb then return end
Mb=b0+0.10
Ce(b0)
for i=#e4,1,-1 do
if b0-e4[i].t>12 then table.remove(e4,i) end
end
local f4=workspace:FindFirstChild("Happenings")
local Y1=f4 and f4:FindFirstChild("PoppablePlants")
if not Y1 then return end
for _,l1 in ipairs(Y1:GetChildren()) do
if l1.Name=="Bloom" then
local I2=l1:FindFirstChild("Pistil") or l1:FindFirstChild("Stem")
if I2 and I2:IsA("BasePart") then
G4[l1]=I2.Position
for _,v0 in ipairs(l1:GetDescendants()) do
if v0.Name=="Petal" and v0:IsA("BasePart") and not B6[v0] and not z5[v0] then
B6[v0]={origin=v0.Position,center=I2.Position,plant=l1}
end
end
end
end
end
for l1,p in pairs(G4) do
if l1.Parent~=Y1 or not (l1:FindFirstChild("Pistil") or l1:FindFirstChild("Stem")) then
I7(p,b0,l1)
G4[l1]=nil
end
end
end
local function Ee(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(y5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(n9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local J7=setmetatable({},{__mode="k"})
local Nb={}
local Fe={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function Ob(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local w0=x
local H4=false
for _=1,4 do
if not w0 or w0==n9 or w0==workspace or w0.Name=="Crosshairs" then break end
for _,k0 in ipairs(Fe) do
local L0=w0:GetAttribute(k0)
local I4=w0:FindFirstChild(k0)
if I4 and I4:IsA("ValueBase") then
local v=I4.Value
if v==nil or not (v==j0 or v==j0.Character or v==j0.Name or tonumber(v)==j0.UserId) then return false end
H4=true
end
if L0~=nil then
if L0~=j0.Name and tonumber(L0)~=j0.UserId then return false end
H4=true
end
end
if H4 then return true end
w0=w0.Parent
end
return true
end
local function Pb(x)
if J7[x] then return end
local b0=os.clock()
local i0=Y4(x) or "_"
local Y1=Nb[i0]
local x1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if x1~=1 and x1~=2 and x1~=3 then x1=nil end
if not Y1 or b0-Y1.time>1.5 or Y1.n>=3 or (x1 and Y1.used[x1]) then
Y1={time=b0,n=0,used={}}
Nb[i0]=Y1
end
if not x1 then
x1=1
while Y1.used[x1] do x1+=1 end
end
Y1.used[x1]=true
Y1.n+=1
J7[x]={index=x1,group=Y1}
end
local function g4(x)
local k=Ee(x)
if k=="effect" then z6[x]=true
elseif k then
if k=="precise" and Ob(x) then Pb(x) end
z5[x]=k;A5[x]=os.clock()
end
end
local function K7(x)
Jb[x]=nil;z6[x]=nil;z5[x]=nil;s1[x]=nil;A6[x]=nil;A5[x]=nil;J7[x]=nil
end
local R2={}
local function B5(l0)
if not l0 then return end
table.insert(R2,l0.DescendantAdded:Connect(g4))
table.insert(R2,l0.DescendantRemoving:Connect(K7))
for _,x in ipairs(l0:GetDescendants()) do g4(x) end
end
B5(n9)
for _,c0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
B5(workspace:FindFirstChild(c0))
end
local f4=workspace:FindFirstChild("Happenings")
if f4 then
local function Qb(x)
if not x:IsA("BasePart") then return end
local h1=x.Parent
while h1 and h1~=f4 do
if h1.Name=="Bloom" then return end
h1=h1.Parent
end
g4(x)
end
table.insert(R2,f4.DescendantAdded:Connect(Qb))
table.insert(R2,f4.DescendantRemoving:Connect(K7))
for _,x in ipairs(f4:GetDescendants()) do Qb(x) end
end
table.insert(R2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then B5(x)
elseif x:IsA("BasePart") then g4(x) end
end))
table.insert(R2,workspace.ChildRemoved:Connect(K7))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then g4(x) end end
D1.Destroying:Connect(function()
for _,c in ipairs(R2) do c:Disconnect() end
table.clear(z5);table.clear(z6);table.clear(Jb);table.clear(s1);table.clear(A5);table.clear(G4);table.clear(e4)
end)
local function Rb(p,r)
table.insert(F4,{p=B1(p),r=r})
end
local function Ge(d0,b0)
if b0<G7 then return end
G7=b0+0.075
table.clear(F4)
if f0.mobs then
for _,m in ipairs(o4:GetChildren()) do
local v0=m:IsA("BasePart") and m or t7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if v0 and (not h or h.Health>0) and math.abs(v0.Position.Y-d0.Y)<20 and u1(v0.Position,d0)<170 then
Rb(v0.Position,f0.gap+1.5)
end
end
end
if f0.red then
for x in pairs(z6) do
if not x.Parent then z6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local C5=math.max(s.X,s.Z)
if C5<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local J4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if J4<=3 then
Rb(x.Position,C5/2+2.5)
end
end
end
end
local function C6(p)
local v=math.huge
for _,h in ipairs(F4) do v=math.min(v,u1(p,h.p)-h.r) end
return v
end
local function h4(a,b)
if #F4==0 then return true end
local v=B1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(F4) do
local t=math.clamp(B1(h.p-a):Dot(v)/d,0,1)
if u1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function n3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and W1(p,f)
end
local function go(h,p,b0)
if not d4 or u1(d4,p)>0.8 or b0-Kb>0.32 then
h:MoveTo(p); Kb=b0; d4=p
end
end
function A0.escape(h,l0,f)
local b0,d0=os.clock(),l0.Position
Ge(d0,b0)
if C6(d0)>=0 then return false end
local G1,S1=d0,C6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if n3(p,f) then
local m=math.min(4,C6(p))-r*0.06
if m>S1 and C6(d0:Lerp(p,0.5))>=C6(d0)-0.1 then G1,S1=p,m end
end
end
if S1>1 then break end
end
Q0=nil; go(h,G1,b0)
m0(z0,"Né nguy hiểm")
m0(ui.live,"Đang né  ·  "..#F4.." vùng")
return true
end
local C1,o9
local function Sb()
C1=nil
M0=nil;c3=nil;Q0=nil;d4=nil;G7=0
table.clear(s1);table.clear(A6);q1=0
end
A0.reset=Sb
a0.avoidDuringMove=function(h,r)
if not f0.mobs and not f0.red then return false end
local _,i0=Y4(r)
return A0.escape(h,r,i0)
end
function A0.tokenTurn()
if c3 then c3=nil end
end
function A0.safe(d0,p)
return not (f0.mobs or f0.red) or h4(d0,p)
end
local d3={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function He(x,p,d0,K3,b0)
local a=H7[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
H7[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local J4=p.Y-K3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local K2=B1(d0-a.player)
local t2=B1(a.landing-a.player)
local p9=K2:Dot(K2)
if p9>0.0001 and p9<400 then
local u=math.clamp(t2:Dot(K2)/p9,0,1)
if (t2-K2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local Ie=math.clamp(J4/math.max(12,-a.v.Y),0,0.42)
local D6=B1(a.v)*Ie
if D6.Magnitude>9 then D6=D6*(9/D6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+D6,a.v.Y
end
local Tb
local function Je(f)
local D5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if D5 and a0.questField==D5.field and f==Z0[D5.field] then
return true,D5.mode,D5.colors,D5.key
end
return f0.petal,f0.petalMode,f0.petalColors,nil
end
function A0.step(h,r,f,Ke)
local E6,i2,u2,q9=Je(f)
if q9~=Tb then
M0=nil;c3=nil;G7=0;Tb=q9
end
A0.preferred=nil
if not (f0.mobs or f0.red or E6 or f0.precise or f0.bubble) then
if Q0 or M0 then Sb() end
return false
end
local d0,b0=r.Position,os.clock()
local r9=o9 or b0
local s6=C1 and b0-o9<0.25 and u1(d0,C1)<20 and C1 or d0
C1,o9=d0,b0
local K2=B1(d0-s6)
local function Le(p,x)
local Y0=math.clamp(((A5[x] or r9)-r9)/math.max(0.001,b0-r9),0,1)
local t=math.clamp(B1(p-s6):Dot(K2)/math.max(0.001,K2:Dot(K2)),Y0,1)
return u1(s6+K2*t,p)<1.75
end
local function B4(q,K4,Ub)
local z3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local H1=q+K4*z3
if n3(H1,f) and h4(d0,H1) and (not Ub or Ub(d0,H1)) then return H1 end
z3*=0.5
end
return q
end
if E6 then De(b0) else M0=nil;c3=nil end
if (f0.mobs or f0.red) and A0.escape(h,r,f) then return true end
if not (f0.mobs or f0.red) then table.clear(F4) end
if not f0.precise and not E6 and not f0.bubble then return false end
if q1>0 and b0-Lb>5 then table.clear(A6);q1=0 end
if c3 and b0-c3>1.2 then c3=nil end
local F6,G1,y1,E5=math.huge
local l2,r0=0,nil
local G6,H6=nil,math.huge
local L7,M7=nil,math.huge
local s9=false
local I6={}
for x,k in pairs(z5) do
if not x.Parent then K7(x);continue end
if k=="petal" then
if not E6 or c3 or x.Transparency>=0.99 then continue end
local p=x.Position
local K3=f and f.pos.Y or d0.Y-3
if p.Y<K3-5 or p.Y>K3+85 or not n3(Vector3.new(p.X,K3,p.Z),f) then continue end
local r4=i2~=1 and u2[tostring(ui.petalColor(x.Color))]
if i2==3 and not r4 then continue end
local b=Be(x,p,b0)
if M0 and b~=M0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=He(x,p,d0,K3,b0)
if not q then continue end
if not n3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local c1=H7[x]
if c1.axis then
local N7=B1(c1.point-d0)
if N7:Dot(c1.axis)<=0 or b0>=c1.deadline then
c1.done=true
continue
end
if c1.refine and b0>c1.started+0.015 then
c1.refine=false
local O7=B1(q-d0)
if b0-c1.started<0.18 and N7.Magnitude>3.5
and O7:Dot(c1.axis)>0.7*O7.Magnitude and h4(d0,q) then
c1.point=q
c1.axis=O7*(1/math.max(0.001,O7.Magnitude))
end
end
q=c1.point
end
if u1(d0,q)<=2.2 then
c1.done=true
continue
end
c1.landing,c1.player,c1.sampleTime=q,d0,b0
if M0==b then l2+=1 end
if (s1[x] or 0)>b0 then continue end
if not h4(d0,q) then continue end
local d=u1(d0,q)
local V1=i2==2 and r4==true
if (V1 and not s9) or (V1==s9 and d<F6) then
F6,G1,y1,E5,s9=d,x,k,b,V1
local K4=c1.axis or (B1(q-d0)*(1/d))
r0=B4(q,K4)
end
continue
end
if not f0[k] then continue end
local p=x.Position
if not n3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=u1(d0,p)
if k=="precise" then
if not Ob(x) then
table.insert(I6,p)
continue
end
Pb(x)
if f0.preciseLast and J7[x].index~=3 then
table.insert(I6,p)
continue
end
if A6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>f0.radius and Q0~=x and not (q1>0 and q1<3) then continue end
elseif k=="bubble" then
if d>f0.radius then continue end
else continue end
if (s1[x] or 0)>b0 then continue end
if Le(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
A6[x]=true;q1=f0.preciseLast and 3 or q1%3+1;Lb=b0
end
s1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not h4(d0,p) then continue end
if k=="precise" then
if d<M7 then L7,M7=x,d end
elseif d<H6 then G6,H6=x,d end
end
if M0 then
if l2>0 then M0.empty=nil else M0.empty=M0.empty or b0 end
if (M0.empty and b0-M0.empty>=0.38) or b0-M0.t>12 then
M0=nil;c3=b0;G1=nil
end
end
if L7 then
G1,y1,E5,r0=L7,"precise",nil,L7.Position
if #I6>0 then
local function P7(a,b)
local b1=B1(b-a)
for _,p in ipairs(I6) do
local u=math.clamp(B1(p-a):Dot(b1)/math.max(0.001,b1:Dot(b1)),0,1)
if u>0 and u1(a+b1*u,p)<3.2 then return false end
end
return true
end
if not P7(d0,r0) then
local b1=B1(r0-d0)
local p3=Vector3.new(-b1.Z,0,b1.X)*(1/math.max(1,b1.Magnitude))
local t9,Vb=nil,math.huge
for _,p in ipairs(I6) do
for _,t2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+p3*t2
local A4=u1(d0,q)+u1(q,r0)
if A4<Vb and n3(q,f) and h4(d0,q) and h4(q,r0)
and P7(d0,q) and P7(q,r0) then t9,Vb=q,A4 end
end
end
if t9 then r0=t9 else Q0=nil;d4=nil;return false end
else
r0=B4(r0,B1(r0-d0)*(1/math.max(0.001,M7)),P7)
end
else
r0=B4(r0,B1(r0-d0)*(1/math.max(0.001,M7)))
end
else
if G6 and (not G1 or H6<F6) then
G1,y1,E5,r0,F6=G6,"bubble",nil,B4(G6.Position,B1(G6.Position-d0)*(1/math.max(0.001,H6))),H6
end
if G1 or M0 then
local i4,n,V1=A0.bestToken(r,f,Ke)
if V1 and (not G1 or u1(d0,i4.Position)<=F6) then
A0.preferred={i4,n}
Q0=nil;d4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not G1 then
Q0=nil
if E6 and (q9 or f0.digBloom) and not M0 and not c3 and f then
local l1,Wb,k2=nil,nil,math.huge
for Q7,I2 in pairs(G4) do
local q=Vector3.new(I2.X,d0.Y,I2.Z)
local d=u1(d0,q)
if not Q7.Parent or d>f0.radius or d>=k2 or not n3(q,f) or not h4(d0,q) then continue end
local Xb=false
for _,b in ipairs(e4) do if b.plant==Q7 then Xb=true;break end end
if not Xb and (s1[Q7] or 0)<=b0 then l1,Wb,k2=Q7,q,d end
end
if l1 then
if A0.tree~=l1 or k2<A0.treeBest-0.6 then
A0.tree,A0.treeBest,A0.treeAt=l1,k2,b0
elseif b0-A0.treeAt>(k2<=4 and 12 or 2) then
s1[l1]=b0+5;A0.tree=nil;return false
end
m0(z0,"Đào cây Petal")
if k2>4 then go(h,Wb,b0)
else a0.digBloomOnce(b0) end
return true
end
end
A0.tree=nil;d4=nil
return false
end
if E5 then M0=E5 end
if E5 then
local c1=H7[G1]
if not c1.axis then
local K4=B1(c1.landing-d0)
c1.axis=K4*(1/math.max(0.001,K4.Magnitude))
c1.point=c1.landing
c1.started=b0
c1.refine=c1.v.Magnitude<0.01
c1.deadline=b0+math.clamp(K4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
Q0=G1
m0(z0,"Petal • "..math.floor(u1(d0,r0)).." stud")
go(h,r0,b0)
return true
end
local d=u1(d0,G1.Position)
if Q0~=G1 or d<C0-0.6 then Q0=G1;g1=b0;C0=d
elseif b0-g1>1.15 then s1[G1]=b0+1.2;Q0=nil;d4=nil;return false end
m0(z0,d3[y1].." • "..math.floor(d).." stud")
go(h,r0,b0)
return true
end
end
Ae()
do
local T1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local i0,r0,V0,x1,y0,u9=nil,nil,nil,0,0,0
local function R1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function A0.stopPatrol()
r0=nil
end
function A0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if i0~=f then i0,r0,x1=f,nil,0 end
local k1=math.clamp(h.WalkSpeed*0.13,4,12)
if r0 then
if R1(V0,p)>1 then V0,y0=p,b0 end
if R1(p,r0)>k1 and b0-y0<0.65 and A0.safe(p,r0) then
if b0-u9>0.45 then h:MoveTo(r0);u9=b0 end
return
end
r0=nil
end
for _,o6 in ipairs({0.29,0.15}) do
for _=1,#T1 do
x1=x1%#T1+1
local t2=T1[x1]
local q=Vector3.new(f.pos.X+t2[1]*f.sizeX*o6,p.Y,f.pos.Z+t2[2]*f.sizeZ*o6)
if R1(p,q)>k1+1 and W1(q,f) and A0.safe(p,q) then
r0,V0,y0,u9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function R7(u0,f1,Me)
if F7 then ze() end
local b0,d0=os.clock(),u0.Position
local C0,Yb,V1,R1=nil,nil,false,math.huge
for O0 in pairs(x5) do
if not O0.Parent then x5[O0]=nil;continue end
if O0==Me or not b4.allowed(O0,b0) then continue end
local p=O0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if V1 and d>=R1 then continue end
local id=X8(O0)
local v9=id~=nil and S5[id]==true
if (V1 and not v9) or (V1==v9 and d>=R1) then continue end
if W1(p,f1) and A0.safe(d0,p) then
C0,Yb,V1,R1=O0,id,v9,d
end
end
if C0 then return C0,k7[Yb] or (V1 and "⭐" or "🍯"),V1 end
return nil,nil,false
end
A0.bestToken=R7
local function Ne()
local w9={}
local function L4(v) return Vector3.new(v.X,0,v.Z) end
local function Oe(p,F0,c0)
local x9=F0.Y-p.Y
local y9=L4(F0-p).Magnitude
if y9<45 or y9>1100 then return nil end
if x9<=-32 then return "Glide" end
if c0=="Hive" or x9<24 then return nil end
local Zb=workspace:FindFirstChild("Toys")
if not Zb then return nil end
local C0,Z3,S1=nil,nil,math.huge
for _,k3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local m2=Zb:FindFirstChild(k3)
local B0=m2 and m2:FindFirstChild("Platform")
if not B0 or not B0:IsA("BasePart") then continue end
local K2=L4(B0.Position-p).Magnitude
local u6=B0.Position.Y-p.Y
if u6>22 or u6< -32 or K2>330 then continue end
local Pe=L4(F0-B0.Position).Magnitude
local z9=K2+math.abs(u6)*2+Pe*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and k3=="Red Cannon" then z9-=80 end
if z9<S1 and (K2<y9 or x9>70) then
C0,Z3,S1=k3,B0,z9
end
end
return C0,Z3
end
local function g9(h,r,B0,h0)
local function A9() return not B0.Parent or h0() end
if not E1(h,r,B0.Position,A9,3,false) or A9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not A9() and L4(B0.Position-r.Position).Magnitude<6 and math.abs(B0.Position.Y-r.Position.Y)<7
end
local function Qe(h,r,F0,c0,J6,h0)
local Y0=os.clock()
local z4=r.Position
local H2,F5=false,false
local J3
if J6 then w5() else h:Move(L4(F0-z4).Unit,false);h.Jump=true end
while not h0() and os.clock()-Y0<32 do
local v2=os.clock()-Y0
local p,v=r.Position,r.AssemblyLinearVelocity
local T0=L4(F0-p)
local K6=h.FloorMaterial==Enum.Material.Air
if K6 and (not J6 or p.Y-z4.Y>7 or v.Y>30) then H2=true end
if not H2 and v2>(J6 and 2.4 or 0.9) then break end
if H2 and not K6 then
J3=J3 or os.clock()
if os.clock()-J3>0.12 then break end
else J3=nil end
if H2 and K6 then
local J4=p.Y-F0.Y
local ac=L4(v)
local Re=v.Y< -1
local Se=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,J4)))/workspace.Gravity
local Te=(T0-ac*Se).Magnitude
local Ue=J6 and J4>0 and Te<27 and T0.Magnitude>12
if not F5 and Re and J4>6 and not Ue and not w2:GetFocusedTextBox() then
F5=true
A2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
A2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
m0(z0,"Dù • "..c0)
end
if F5 or not J6 then
local C4=T0-ac*0.14
h:Move(C4.Magnitude>2 and C4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return H2
end
function a0.airTravel(h,r,F0,c0,Q2)
if not f0.air or os.clock()<(w9[c0] or 0) then return end
local function h0()
return not a0.scriptEnabled or not f0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or j0.Character~=r.Parent or Q2()
end
if h0() or w2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local i2,B0=Oe(r.Position,F0,c0)
if not i2 then return end
w9[c0]=os.clock()+25
local ok,bc=pcall(function()
m0(z0,B0 and ("Đến "..i2) or ("Bay về "..c0))
if B0 and not g9(h,r,B0,h0) then return false end
if h0() or w2:GetFocusedTextBox() then return false end
return Qe(h,r,F0,c0,B0~=nil,h0)
end)
w9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",bc) end
if not h0() and (not ok or not bc) then z0.Text="Chuyển sang đường bộ" end
end
end
Ne()
local function Ve(F0)
local D0=workspace:FindFirstChild("Balloons")
local X0=D0 and D0:FindFirstChild("HiveBalloons")
if not X0 then return nil end
local B9,L6=0,false
for _,b in ipairs(X0:GetChildren()) do
local l0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not l0 then L6=true; continue end
local T0=l0.Position-F0
if math.abs(T0.X)>14 or math.abs(T0.Z)>28 then continue end
local p0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
p0=p0:FindFirstChild(c0)
if not p0 then return nil end
end
local J1=p0.Text:gsub("<.->",""):match("^[^/]+") or ""
local S7=J1:match("[%d%.,]+")
if not S7 then return nil end
local S2=tonumber((S7:gsub("%D","")))
if not S2 then return nil end
B9+=S2
end
if L6 and B9==0 then return nil end
return B9
end
local function We(M4,M2,S2,b0,r3)
if M4>0 then return false,nil end
if not M2 then return true,nil end
if S2~=0 then return false,nil end
r3=r3 or b0
return b0-r3>=3,r3
end
local function C9()
local pg=j0:FindFirstChildOfClass("PlayerGui")
local n2=pg and pg:FindFirstChild("ScreenGui")
local I1=n2 and n2:FindFirstChild("ActivateButton")
local j1=I1 and I1:FindFirstChild("TextBox")
if not j1 or not I1.Visible then return nil end
local G0=j1.Text:lower()
if G0:find("stop making honey",1,true) then return "running" end
if G0:find("make honey",1,true) then return "start" end
end
local L2 = false
do
local cc=game:GetService("ReplicatedStorage")
local N4,O4,J2,D9,E9
local function dc(c0)
local K0=cc:FindFirstChild(c0) or cc:FindFirstChild(c0,true)
if not K0 or not K0:IsA("ModuleScript") then return end
local ok,ec=pcall(require,K0)
if ok and type(ec)=="table" then return ec end
end
local function G5(K0,M6,k0)
if not K0 or type(K0[M6])~="function" then return end
local ok,v
if k0==nil then ok,v=pcall(K0[M6]) else ok,v=pcall(K0[M6],k0) end
if ok and type(v)=="table" then return v end
if k0==nil then ok,v=pcall(K0[M6],K0) else ok,v=pcall(K0[M6],K0,k0) end
if ok and type(v)=="table" then return v end
end
local function fc()
local L0=workspace:FindFirstChild("OsTime")
local n=L0 and tonumber(L0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function Xe()
local b0=os.clock()
if not D9 or b0-D9>15 then
D9=b0
N4=N4 or dc("ClientStatCache")
end
if f0.followBoost and not O4 and (not E9 or b0-E9>15) then
E9=b0
O4=dc("BuffTileModule")
end
local v1=G5(N4,"Get") or (N4 and N4.ToyTimes and N4) or {}
local Z1=v1.ToyTimes
if type(Z1)~="table" then Z1=G5(N4,"Get","ToyTimes") end
if type(Z1)=="table" and Z1.ToyTimes then Z1=Z1.ToyTimes end
if type(Z1)=="table" and not Z1.CoreStats and not Z1.Eggs then J2=Z1 else J2=nil end
return v1
end
local function T7(e)
if not e.pad then return end
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if not l0 or (l0.Position-e.pad.Position).Magnitude>6 then return end
local n2=pg:FindFirstChild("ScreenGui")
local I1=n2 and n2:FindFirstChild("ActivateButton")
local j1=I1 and I1:FindFirstChild("TextBox")
if not j1 or not I1.Visible then return end
local G0=j1.Text:lower():gsub("<[^>]+>","")
local c0=e.name:lower()
if not G0:find(c0,1,true) or G0:find("ticket") or G0:find("cost") or G0:find("buy") then return end
if c0=="field booster" and (G0:find("blue") or G0:find("red")) then return end
local h,m,s=G0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=G0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local Ye,Ze,af=G0:match("(%d+)%s*h"),G0:match("(%d+)%s*m"),G0:match("(%d+)%s*s")
local s3=(tonumber(Ye) or 0)*3600+(tonumber(Ze) or 0)*60+(tonumber(af) or 0)
if s3>0 then return s3 end
if G0:find("%d") or G0:find("wait") or G0:find("cooldown") or G0:find("require") then return end
if G0:find("use "..c0,1,true) or G0:find("use the "..c0,1,true) then return 0 end
end
local function bf(x0,b0)
local U1=T7(x0)
if U1 and U1<=3600 then
x0.wealthUntil=b0+U1
elseif not x0.wealthUntil then
x0.wealthUntil=b0+math.max(0,3600-time())
end
local y0=J2 and J2[x0.name]
if type(y0)=="table" then y0=y0.LastUse or y0.Time or y0.LastUsed end
y0=tonumber(y0)
if y0 and y0>1e12 then y0=y0/1000 end
if y0 and y0>b0-3600 and y0<=b0 and y0>(x0.wealthStamp or 0) then
x0.wealthStamp=y0
if not U1 then x0.wealthUntil=math.max(x0.wealthUntil,y0+3600) end
end
return math.clamp(math.ceil(x0.wealthUntil-b0),0,3600)
end
local function N7(x0,m2,b0)
if x0.name=="Wealth Clock" then return bf(x0,b0) end
if not m2 or m2:FindFirstChild("CostType") or m2:FindFirstChild("CostAmount") then return end
local gc=m2:FindFirstChild("Cooldown")
local U7=gc and tonumber(gc.Value)
if not U7 or U7<=0 then return end
local U1=T7(x0)
if U1 and U1>0 and U1<=U7+1 then x0.observedUntil=b0+U1 end
if x0.observedUntil and x0.observedUntil>b0 then return math.ceil(x0.observedUntil-b0) end
local y0=J2 and J2[x0.name]
if y0==nil then
local X0=j0:FindFirstChild("ToyTimes")
local v=X0 and X0:FindFirstChild(x0.name)
if v then y0=v.Value elseif J2 then return 0
elseif x0.knownUntil and x0.knownUntil>b0 then return math.ceil(x0.knownUntil-b0)
elseif U1==0 then return 0 else return end
end
if type(y0)=="table" then y0=y0.LastUse or y0.Time or y0.LastUsed end
y0=tonumber(y0)
if not y0 then return end
if y0==0 then return 0 end
if y0>1e12 then y0=y0/1000 end
if y0<1000000000 or y0>b0+10 then return end
x0.knownUntil=U7+y0
return math.max(0,math.ceil(x0.knownUntil-b0))
end
local function hc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function V7(t,b0)
if type(t)~="table" then return end
local H1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local Y0=tonumber(t.TimerStart or t.StartTime or t.Start)
local s3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not H1 and Y0 and s3 then H1=Y0+s3 end
if H1 and H1>b0 and H1<b0+86400 then return H1 end
if Y0 and s3 and Y0>0 and Y0<1000000000 and s3>0 and s3<=86400 then
local W7=workspace:FindFirstChild("ServerTime")
local t0=W7 and tonumber(W7.Value)
if t0 and t0>=Y0 and t0<Y0+s3 then return b0+Y0+s3-t0 end
end
end
local function cf(v1,b0)
local A1={}
for c0 in pairs(Z0) do
local p0=c0.." Boost"
local o0=type(v1.FieldBoosts)=="table" and v1.FieldBoosts[c0]
local X7=v1.ActiveBuffs or v1.Buffs
local H1=V7(o0,b0) or V7(type(X7)=="table" and X7[p0],b0)
if not H1 and O4 then
local z2=G5(O4,"GetBuffTile",p0)
H1=V7(z2,b0) or V7(z2 and z2.Timer,b0)
end
if H1 then A1[c0]=H1 end
end
return A1
end
local t3={}
local function F3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,o0=pcall(Xe)
if ok then a0.machineStats=o0 else J2=nil end
a0.readingStats=false
end)
end
local v1=a0.machineStats or {}
local b0=fc()
local X0=workspace:FindFirstChild("Toys")
local l5=false
for _,x0 in ipairs(ui.stations) do
local m2=X0 and X0:FindFirstChild(x0.name)
local B0=m2 and m2:FindFirstChild("Platform")
x0.pad=B0 and B0:IsA("BasePart") and B0 or nil
local cd=m2 and m2:FindFirstChild("Cooldown")
x0.free=m2 and (x0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not m2:FindFirstChild("CostType") and not m2:FindFirstChild("CostAmount")
x0.left=N7(x0,m2,b0)
x0.sample=os.clock()
l5=l5 or x0.left~=nil
local s0=hc(x0.left)
if not x0.pad and x0.name~="Wealth Clock" then s0="Thiếu máy"
elseif x0.pad and not x0.free then s0="Bỏ qua"
elseif (x0.left or 0)==0 and (x0.retry or 0)>os.clock() then s0="Thử lại sau"
elseif x0.left==nil then s0=a0.usingStation==x0 and "Đang kiểm tra" or "Cần đến máy" end
m0(x0.clock,s0)
x0.clock.TextColor3=s0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if f0.followBoost then
local ok,X7=pcall(cf,v1,b0)
if ok then t3=X7 end
end
if a0.boost and (not f0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=K1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..hc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not l5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not f0.autoBooster and not f0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function m1(G0)
a0.note=G0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=G0
end
local function M2()
local n2=pg:FindFirstChild("ScreenGui")
local I1=n2 and n2:FindFirstChild("ActivateButton")
if I1 and I1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if f0[e.key] and f0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if M2() then
local ok,T2=pcall(F3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
m1("Không đọc được cooldown")
if not a0.stationError then warn(T2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local F9=0
local function ic(e)
return f0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not w2:GetFocusedTextBox() and T7(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function jc(e)
if not ic(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return f0[e.master] and not (e.booster and a0.boost and f0.followBoost)
end
local function G9()
local t1=a0.oneShot
if not t1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
m1("Use All • Đã xác nhận "..t1.ok.."/"..t1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then G9();return end
if a0.usingStation then m1("Đang sử dụng máy, hãy đợi hoàn tất");return end
F3()
local t1={pending={},total=0,ok=0}
local W0=0
for _,e in ipairs(ui.stations) do
if f0[e.key] then W0+=1 end
if ic(e) then t1.pending[e]=true;t1.total+=1 end
end
if t1.total==0 then
m1(W0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=t1
ui.once.Text="Dừng Use All"
F9=0
end)
local function k2(r)
if L2 or a0.usingStation or os.clock()<F9 then return end
if j2 and a0.autoFarm then return end
if not a0.autoFarm and C9()=="running" then return end
local C0,R1=nil,math.huge
for _,e in ipairs(ui.stations) do
if jc(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<R1 then C0,R1=e,d end
end
end
if not C0 and a0.oneShot then G9() end
return C0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return k2(r)~=nil
end
local function a2(e)
if w2:GetFocusedTextBox() then return false end
return T7(e)==0
end
function a0.visitStation(h,r)
local e=k2(r)
if not e then return false end
local B0,G2,b5=e.pad,w1,K1[1]
local H9=false
local t1=a0.oneShot
local function Y7()
return G2~=w1 or not a0.scriptEnabled or L2 or (j2 and a0.autoFarm)
or a0.oneShot~=t1 or (not t1 and not f0[e.master])
or not f0[e.key] or not B0.Parent or not r.Parent or j0.Character~=r.Parent or h.Health<=0
or b5~=K1[1] or B0.Parent:FindFirstChild("CostType")~=nil or B0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function df()
if Y7() or not jc(e) or e.pad~=B0 or not a2(e) then return end
local L3=t3
local kc=os.clock()
w5()
repeat
task.wait(0.2)
if Y7() then return end
if e.left and e.left>0 and e.sample>kc then
H9=true
if e.booster and f0.followBoost then
for c0,H1 in pairs(t3) do
if H1>(L3[c0] or 0)+1 then
a0.boost={name=c0,expires=H1,base=b5,untilTime=os.clock()+H1-fc()}
m1("Buff • "..c0)
return true
end
end
else
m1("Đã dùng "..e.short)
return true
end
end
until os.clock()-kc>5
if H9 then
m1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,y2=pcall(df)
a0.usingStation=nil
if t1 and t1==a0.oneShot then
t1.pending[e]=nil
if ok and y2 then t1.ok+=1 end
if not next(t1.pending) then G9() end
end
F9=os.clock()+1
if not ok then warn("BeeField station",y2) end
if (not ok or not y2) and (not t1 or t1==a0.oneShot or not next(t1.pending)) then
if not Y7() or H9 or (t1 and not next(t1.pending)) then e.retry=os.clock()+45 end
if not Y7() then m1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local I9 = false
local function Z7()
A0.stopPatrol()
a0.autoFarm = not a0.autoFarm
w1+=1
A0.reset()
if not a0.autoFarm then
local h=j0.Character and j0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
m0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
I9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
de(a0.autoFarm)
end
local function ef()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function E0(h1,x,y,w,h)
local f=Instance.new("Frame",h1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];I0(f,7)
return f
end
local function p0(h1,x,y,w,h,P1,G0,k3)
local l=Instance.new("TextLabel",h1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=k3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=P1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=G0
return l
end
local n0=E0(N2,253,231,237,32)
p0(n0,8,0,82,32,12,"Auto Quest")
local E3=d1(n0,u(139,3),u(94,26),"Danh sách ›")
E3.TextSize=12;E3.BackgroundColor3=e0[3];I0(E3,5)
local M3=E0(N2,510,-65,338,335)
a0.shade(M3,4,1,90)
M3.Visible=false
local P0=p0(M3,14,4,275,32,15,"Danh sách quest")
local b3=d1(M3,u(302,6),u(28,26),"×")
b3.TextSize=18;I0(b3,5)
local function lc(on)
M3.Visible=on
E3.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
E3.Activated:Connect(function() lc(not M3.Visible) end)
b3.Activated:Connect(function() lc(false) end)
local m1=p0(M3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local j4=Instance.new("ScrollingFrame",M3)
j4.Position=u(10,40);j4.Size=u(318,263);j4.BackgroundTransparency=1
j4.BorderSizePixel=0;j4.ScrollBarThickness=4;j4.CanvasSize=u(0,0)
local v1=E0(N2,253,99,237,127)
z0.Parent=v1
z0.Position=u(4,2);z0.Size=u(229,19)
z0.TextSize=11;z0.TextTruncate=Enum.TextTruncate.AtEnd
z0.BackgroundTransparency=1
local b1=E0(v1,124,25,1,96);b1.BackgroundColor3=e0[5]
local ff=e0[6]
local J9=c(255,208,83)
local gf=E0(v1,126,22,108,103)
gf.BackgroundColor3=e0[1]
local function a8(x,y,w,k0,mc)
p0(v1,x,y,w,11,10,k0,mc==J9 and J9 or (x>=126 and e0[6] or ff))
return p0(v1,x,y+11,w,14,11,"—",mc)
end
local r4=a8(7,24,114,"Field đã chọn")
local hf=a8(7,51,114,"Field đang farm",e0[2])
local Q0=a8(7,78,114,"Quest đang làm")
local H5=p0(v1,7,112,115,13,10,"P/s —  H/s —",e0[2])
H5.RichText=true
H5.BackgroundTransparency=0
H5.BackgroundColor3=e0[1]
H5.TextXAlignment=Enum.TextXAlignment.Center
I0(H5,4)
Q0.Size=u(114,22);Q0.TextWrapped=true;Q0.TextYAlignment=Enum.TextYAlignment.Top
local N6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
N6[i]=a8(131,24+(i-1)*25,104,k,i%2==0 and J9 or e0[2])
end
local x2,W0,s1,f3={},{},{},{}
a0.questChoices=W0
local I5={"Polar Bear","Bucko Bee","Riley Bee"}
local X2={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function b8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function K9(w0)
local o3={}
local function g4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=b8(x.Text)
if t~="" then table.insert(o3,t) end
end
end
g4(w0)
for _,x in ipairs(w0:GetDescendants()) do g4(x) end
return o3
end
local function n2() return pg:FindFirstChild("ScreenGui") end
local function O6(q)
return q.npc~=nil and table.find(I5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local c8,d8,L9
local e8,P4={},{}
local function M9() L9=true end
local function nc()
for _,y4 in ipairs(e8) do y4:Disconnect() end
table.clear(e8)
for _,y4 in pairs(P4) do y4:Disconnect() end
table.clear(P4)
end
local function B5(v)
M9()
if not P4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
P4[v]=v:GetPropertyChangedSignal("Text"):Connect(M9)
end
end
local function jf(v)
M9()
if P4[v] then P4[v]:Disconnect();P4[v]=nil end
end
D1.Destroying:Connect(nc)
local function f8()
local l0=n2()
if d8 and c8 and l0 and c8:IsDescendantOf(l0) and not L9 then return d8 end
local oc=l0 and l0:FindFirstChild("Menus")
local N9=oc and oc:FindFirstChild("Quests",true)
local Q4=N9 and (N9:FindFirstChild("Content",true) or N9)
local A1={}
local pc=Q4~=c8
if pc then
nc()
c8=Q4
d8=nil
if Q4 then
e8[1]=Q4.DescendantAdded:Connect(B5)
e8[2]=Q4.DescendantRemoving:Connect(jf)
end
end
if not Q4 then return A1 end
local O9=Q4:GetDescendants()
if pc then for _,v in ipairs(O9) do B5(v) end end
local u3={}
for _,v3 in ipairs(O9) do
if v3.Name~="TitleBar" and not (v3.Name=="Title" and not v3.Parent:FindFirstChild("TitleBar") and v3.Parent.Name~="TitleBar") then continue end
local E0=v3.Parent
local c0=""
for _,s in ipairs(K9(v3)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or A1[c0] then continue end
local q={name=c0,tasks={}}
if v3:IsA("GuiObject") then
table.insert(u3,{y=v3.AbsolutePosition.Y,q=q})
end
for _,N0 in ipairs(I5) do if c0:find(N0,1,true) then q.npc=N0 end end
if not q.npc then
local P9=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local X0=P9 and workspace:FindFirstChild("NPCs")
if X0 and X0:FindFirstChild(P9) then q.npc=P9 end
end
local v1=a0.machineStats
local M0=v1 and type(v1.Quests)=="table" and v1.Quests.Active
if type(M0)=="table" then
for k0,k4 in pairs(M0) do
if type(k4)=="table" and (k0==c0 or k4.Name==c0 or k4.Title==c0) then
for _,N0 in ipairs(I5) do
if k4.NPC==N0 or k4.Giver==N0 then q.npc=N0 end
end
end
end
end
local U1,qc=0,0
local Q9={}
for _,x in ipairs(E0:GetDescendants()) do
if x==v3 or x:IsDescendantOf(v3) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=b8(x.Text):lower():gsub(",","")
if t=="" then continue end
local J0=x.Parent
if J0~=E0 and not Q9[J0] then
local g8=table.concat(K9(J0)," "):lower():gsub(",","")
local _,n=g8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not g8:find("complete!",1,true)) or (n==0 and g8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=g8;Q9[J0]=true
end
elseif Q9[J0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local y2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,N0 in ipairs(I5) do
if t:find(N0:lower(),1,true) then q.npc=N0;q.ready=true end
end
end
if a or y2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
U1+=1
if y2 then qc+=1;continue end
local b1=t
if a and not t:find("%a") and x.Parent~=E0 then b1=table.concat(K9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,b1)
end
end
q.ready=q.ready or (U1>0 and U1==qc) or c0:lower():find("complete!",1,true)~=nil
A1[c0]=q
end
table.sort(u3,function(a,b)return a.y<b.y end)
if #u3>0 and (#u3==1 or u3[1].y<u3[#u3].y) then
local l4={}
for _,x in ipairs(O9) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=b8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#u3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if u3[m].y<=y then lo=m else hi=m-1 end
end
local n1=u3[lo]
if y<=n1.y or t==n1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,N0 in ipairs(I5) do
if t:find(N0:lower(),1,true) and (not n1.q.npc or n1.q.npc==N0) then
n1.q.npc=N0;n1.q.handIn=true;n1.q.ready=true
end
end
end
local rc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if rc or t:match("^%d+%s*/") or t=="complete!" then
l4[n1]=l4[n1] or {}
table.insert(l4[n1],{y=y,t=t,action=rc})
end
end
for n1,x2 in pairs(l4) do
table.sort(x2,function(a,b)return a.y<b.y end)
local P6={}
local sc,L6=0,0
local U1={}
for _,J0 in ipairs(x2) do
local t=J0.t
if not J0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local C0=24
local Q6=""
for _,R9 in ipairs(x2) do
local d=math.abs(R9.y-J0.y)
if not R9.action and d<C0 then C0=d;Q6=" "..R9.t end
end
t=t..Q6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then sc+=1;continue end
if not a then L6+=1 end
if a and not U1[t] then U1[t]=true;table.insert(P6,t) end
end
if n1.q.handIn then table.clear(n1.q.tasks);n1.q.ready=true
elseif #P6==0 and sc>0 and L6==0 and #n1.q.tasks==0 then
n1.q.ready=true
elseif #P6>0 then
n1.q.ready=false
for _,b1 in ipairs(n1.q.tasks) do
if not U1[b1] and not b1:match("^%d+%s*/") and not b1:find("complete!",1,true) and not b1:match("^collect ") and not b1:match("^defeat ") then
table.insert(P6,b1)
end
end
n1.q.tasks=P6
end
end
end
d8,L9=A1,false
return A1
end
local function W7(sp)
local h8=sp:FindFirstChild("TimerGui",true)
local p0=h8 and h8:FindFirstChild("TimerLabel",true)
if h8 and h8.Enabled and p0 and p0.Visible then
local t=b8(p0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local v1=a0.machineStats
local Z1=v1 and v1.MonsterTimes
local V0=type(Z1)=="table" and tonumber(Z1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if V0 and cd and V0>1e9 then return math.max(0,math.ceil(V0+cd.Value-workspace:GetServerTimeNow())) end
end
local S9,i8,T9={},{},{}
local N1
local function U9(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local kf={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function lf(g3)
local H4=false
local function tc(L0)
return L0~=nil and (L0==j0 or L0==j0.Character or L0==j0.Name
or tonumber(L0)==j0.UserId or (typeof(L0)=="Instance" and j0.Character and L0:IsDescendantOf(j0.Character)))
end
for _,k0 in ipairs(kf) do
local I4=g3:FindFirstChild(k0)
if I4 and I4:IsA("ValueBase") then
if not tc(I4.Value) then return false end
H4=true
end
local v=g3:GetAttribute(k0)
if v~=nil then
if not tc(v) then return false end
H4=true
end
end
return H4
end
local function mf(D0)
local b0=os.clock()
local V9={}
for c0,q in pairs(D0) do
if not W0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then V9[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local U2,w3={},{}
local function uc(c0,i0,l2)
if not i0 or not l2 then return end
if l2==0 then
U2[c0]=U2[c0] or {};U2[c0][i0]=true
else w3[c0]=math.min(w3[c0] or math.huge,l2) end
end
local X0=workspace:FindFirstChild("MonsterSpawners")
local j8
for id,i0 in pairs(X2) do
local y1=U9(id)
local sp=X0 and X0:FindFirstChild(id)
local l2=sp and W7(sp)
if l2 and l2>0 then
S9[id]=b0+l2
i8[id]=nil
elseif S9[id] then
l2=math.max(0,math.ceil(S9[id]-b0))
end
if l2 and l2>0 then uc(y1,i0,l2) end
if not V9[y1] then i8[id]=nil;continue end
if (l2 and l2>0) or i8[id] or (T9[id] or 0)>b0 or (s1[i0] or 0)>b0 then continue end
if N1 and N1.id==id then
if b0-N1.start>75 then T9[id]=b0+90 else j8=N1 end
elseif not j8 and Z0[i0] then
j8={id=id,field=i0,start=b0}
end
end
N1=j8
if N1 then N1.quest=V9[U9(N1.id)] end
for _,g3 in ipairs(o4:GetChildren()) do
local v0=t7(g3)
if v0 and lf(g3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if g3.Name:lower():find(c0,1,true) then
local i0=Y4(v0)
uc(c0,i0,0)
end
end
end
end
if N1 and U2[U9(N1.id)] then N1=nil end
return U2,w3
end
function a0.checkSpawn(h,r,i0)
if not a0.autoQuest or not N1 or N1.field~=i0 then return false end
local p=N1
local X0=workspace:FindFirstChild("MonsterSpawners")
local sp=X0 and X0:FindFirstChild(p.id)
local r0=Z0[i0].pos
if sp then
local v0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if v0 then r0=v0.Position end
end
local vc=r0-r.Position
local d=Vector3.new(vc.X,0,vc.Z).Magnitude
m0(z0,"Kiểm tra • "..p.id)
if d>14 then
p.arrived=nil
if not p.move or os.clock()-p.move>0.5 then
p.move=os.clock()
h:MoveTo(Vector3.new(r0.X,r.Position.Y,r0.Z))
end
else
p.arrived=p.arrived or os.clock()
if os.clock()-p.arrived>=3 then
if sp then i8[p.id]=true else T9[p.id]=os.clock()+90 end
N1=nil
end
end
return true
end
local nf={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function wc(t)
local i0
for f in pairs(Z0) do
if t:find(f:lower(),1,true) and (not i0 or #f>#i0) then i0=f end
end
return i0
end
local function of(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local i0=wc(t)
if i0 then
local i,j=t:find(i0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local u2={}
for pf in t:gmatch("%a+") do
local id=nf[pf]
if id then u2[tostring(id)]=true end
end
return i0 or K1[1] or "Sunflower Field",u2
end
local function xc(D0,U2,w3,b0)
local R6={}
local W9,g1={},{}
local k8,q3={},nil
local X9=false
local h3,k1
local function Y9(i0,t,Z9)
if not i0 or not Z0[i0] or (s1[i0] or 0)>b0 then return end
W9[i0]=(W9[i0] or 0)+Z9
g1[i0]=g1[i0] or {}
table.insert(g1[i0],t)
if not k8[i0] or Z9>k8[i0].weight then k8[i0]={name=q3,weight=Z9} end
end
for c0,q in pairs(D0) do
if not W0[c0] then continue end
q3=c0
if q.ready and q.npc and (s1[q.npc] or 0)<=b0 then k1=k1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,y1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(y1,1,true) and not (y1=="rhino beetle" and t:find("rhino")) then continue end
for i0 in pairs(U2[y1] or {}) do Y9(i0,t,3) end
if w3[y1] and (not h3 or w3[y1]<h3.time) then h3={name=y1,time=w3[y1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local i0,u2=of(t)
if i0 then
R6[i0]=R6[i0] or {}
for k in pairs(u2) do R6[i0][k]=true end
Y9(i0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local i0=wc(t)
if not i0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then i0="Rose Field"
elseif t:find("blue pollen") then i0="Pine Tree Forest"
elseif t:find("white pollen") then i0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then X9=c0 end
end
Y9(i0,t,1)
end
end
end
local C0,S1=nil,0
for i0,n in pairs(W9) do
if n>S1 or (n==S1 and i0==a0.questField) then C0,S1=i0,n end
end
a0.questPetals=nil
if C0 and R6[C0] then
local u2=R6[C0]
local k0=C0
for i=1,11 do if u2[tostring(i)] then k0..=":"..i end end
a0.questPetals={field=C0,colors=u2,key=k0,mode=next(u2) and 3 or 1}
end
if C0 then table.sort(g1[C0]) elseif X9 then return K1[1],"general",k1,h3,X9 end
return C0,C0 and table.concat(g1[C0],"|"),k1,h3,C0 and k8[C0].name
end
local function yc(D0)
for c0,q in pairs(D0) do
local b2=q.npc and f3[q.npc]
if not b2 or not O6(q) then continue end
if os.clock()>b2.expires then f3[q.npc]=nil;continue end
if (not D0[b2.old] and not b2.before[c0]) or (c0==b2.old and b2.removed and not q.ready) then
W0[b2.old]=nil;W0[c0]=true;f3[q.npc]=nil
end
end
end
local function qf(D0)
for _,N0 in ipairs(I5) do
local zc=N0..":"
local S6
for c0,q in pairs(D0) do
if q.npc==N0 and O6(q) then
if S6 then S6=nil;break end
S6=c0
end
end
if S6 then
local g2={}
for c0,on in pairs(W0) do
if on and not D0[c0] and c0:sub(1,#zc)==zc then table.insert(g2,c0) end
end
if #g2>0 then
for _,c0 in ipairs(g2) do W0[c0]=nil end
W0[S6]=true
f3[N0]=nil
end
end
end
end
local t3,k1,y0,r3={},nil,nil,0
local T6,aa,Ac
local function F3()
if a0.talking then return end
local D0=f8()
t3=D0
a0.plannedQuest=nil
a0.questPetals=nil
yc(D0)
qf(D0)
local q1=0
for c0 in pairs(D0) do if W0[c0] then q1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and M3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Ac~=D0 or not T6 then
Ac=D0
local d3={}
for c0 in pairs(D0) do table.insert(d3,c0) end
table.sort(d3,function(a,b)
if (W0[a]==true)~=(W0[b]==true) then return W0[a]==true end
return a<b
end)
local k0=tostring(q1).."|"..table.concat(d3,"\n")
if T6~=k0 then
for c0,b in pairs(x2) do if not D0[c0] then b:Destroy();x2[c0]=nil end end
for i,c0 in ipairs(d3) do
local b=x2[c0]
if not b then
b=d1(j4,u(0,0),u(310,34),"")
x2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;I0(b,5)
b.Activated:Connect(function()
W0[c0]=not W0[c0] or nil
T6=nil
if not W0[c0] and t3[c0] and O6(t3[c0]) then f3[t3[c0].npc]=nil end
a0.questField=nil;k1=nil;y0=nil;table.clear(s1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=W0[c0] and e0[3] or e0[4]
b.Text=(W0[c0] and "  ✓  " or "  ○  ")..c0
end
P0.Text="Danh sách quest  ·  "..q1.."/"..#d3
j4.CanvasSize=u(0,#d3*38)
T6=k0
end
end
end
if not a0.autoQuest or not a0.autoFarm or q1==0 then
k1=nil;a0.questField=nil;y0=nil
m0(m1,not next(D0) and "Mở Quests trong game để đồng bộ" or q1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if L2 or j2 or a0.talking then
if L2 or j2 then m1.Text="Đợi nộp phấn và Balloon" end
r3=os.clock();return
end
if aa and aa(D0) then return end
for c0,q in pairs(D0) do
if W0[c0] and q.ready and q.npc and (s1[q.npc] or 0)<=os.clock() then
if not k1 then w1+=1;A0.stopPatrol() end
k1=q;a0.questField=nil;y0=nil
m0(m1,"Chờ tới NPC • "..q.npc)
return
end
end
local U2,w3=mf(D0)
if N1 then
a0.questField=N1.field;k1=nil;y0=nil
a0.plannedQuest=N1.quest
m0(m1,"Dò • "..N1.id)
return
end
local b0=os.clock()
local i0,U6,N0,h3,Bc=xc(D0,U2,w3,b0)
if i0 and (U6~=y0 or i0~=a0.questField) then y0=U6;r3=b0 end
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if i0 and (not l0 or not Z0[i0] or not W1(l0.Position,Z0[i0])) then r3=b0 end
if i0 and U6~="general" and b0-r3>90 then
s1[i0]=b0+120
i0,U6,N0,h3,Bc=xc(D0,U2,w3,b0)
y0=U6;r3=b0
end
a0.questField=i0;k1=N0
a0.plannedQuest=i0 and Bc or nil
local Cc=K1[1] or "Chọn field dự phòng"
m0(m1,N0 and ("Trả • "..N0.npc) or (i0 and ("Quest → "..i0) or ("Dự phòng • "..Cc)))
if h3 and not N0 and not i0 then m1.Text=string.format("%s %d:%02d · %s",h3.name,math.floor(h3.time/60),h3.time%60,i0 or Cc) end
end
local v=Vector3.new
local ba={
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
local function rf(T1,p)
local p1,u1=1,math.huge
for i=2,#T1 do
local a=T1[i-1]
local d=T1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local Dc=p-(a+d*t)
local S1=Dc.Magnitude+math.abs(Dc.Y)
if S1<u1 then u1=S1;p1=i end
end
return p1,u1
end
local function sf(h,r,r0,h0)
local tf=os.clock()+6
local Ec=0
local Fc=-math.huge
while not h0() and os.clock()<tf do
local p=r.Position
if math.abs(p.X-r0.X)>6 then return false end
local J3=h.FloorMaterial~=Enum.Material.Air
if p.Y>=r0.Y-1 and math.abs(p.Z-r0.Z)<4 then return true end
h:MoveTo(r0)
if J3 and p.Y<r0.Y-1 and os.clock()>Ec and p.Y>Fc+1 then
Fc=p.Y;Ec=os.clock()+0.5;h.Jump=true
end
W2.PreSimulation:Wait()
end
return false
end
local function Gc(q,h,r,h0,A1)
local T1=ba[q.npc]
if not T1 then return true end
local p1,t2=rf(T1,r.Position)
if not A1 and (t2>13 or p1==2 and (r.Position-T1[1]).Magnitude<14) then
m0(z0,"Đến cửa • "..q.npc)
if not E1(h,r,T1[1],h0,3,false) then return false end
p1=2
elseif A1 then
if t2>24 then return false end
if (r.Position-T1[#T1]).Magnitude<21 then p1=#T1 else p1-=1 end
end
local uf=A1 and -1 or 1
for i=p1,A1 and 1 or #T1,uf do
if h0() then return false end
m0(z0,(A1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#T1)
local r0=T1[i]
local ok=false
for v5=1,2 do
if h0() then return false end
if not A1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=sf(h,r,r0,h0)
else
ok=E1(h,r,r0,h0,2.5,true,true)
end
if ok then break end
if not h0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function M0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and W0[q.name] and not j2 and not L2
end
local function vf(h,r,B0,h0)
if (r.Position-B0.Position).Magnitude<7 then return true end
if f0.air and r.Position.Y<95 then a0.airTravel(h,r,B0.Position,"Polar Bear",h0) end
if h0() then return false end
if r.Position.Y<60 then
if not E1(h,r,WP.cong_15,h0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if h0() or not E1(h,r,p,h0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not E1(h,r,WP.chan_doc_mountain,h0,4,false) then return false end
if not E1(h,r,WP.giua_doc_mountain,h0,3,true,true) then return false end
end
if r.Position.Z< -162 and not E1(h,r,WP.giua_doc_mountain_2,h0,3,false,true) then return false end
if r.Position.Z< -130 and not E1(h,r,WP.giua_doc_mountain_3,h0,3,false,true) then return false end
if r.Position.Z< -100 and not E1(h,r,WP.giua_doc_mountain_4,h0,3,false,true) then return false end
return E1(h,r,B0.Position,h0,3,false,true)
end
local function ca(O1,N0)
if not O1 or not O1:IsA("GuiObject") or not O1.Visible then return end
local a2,i3,G1
local l4={}
for _,v in ipairs(O1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local w0=v
while w0 and w0~=O1 and (not w0:IsA("GuiObject") or w0.Visible) do w0=w0.Parent end
if w0~=O1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==N0:lower():gsub("^gifted ","") then i3=true end
if t:lower():find("click to continue",1,true) then
a2=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then G1=true end
table.insert(l4,t)
end
end
if #l4==0 and not a2 then return end
local d2=O1:FindFirstChild("ButtonOverlay") or O1:FindFirstChild("ButtonOverlay",true)
if d2 and (not d2:IsA("GuiButton") or not d2.Visible) then d2=nil end
return O1,i3 and not G1 and (a2 or d2),table.concat(l4,"\n"),i3,d2
end
local V6,J5=nil,0
local function l8(l0,N0)
if not l0 then return end
local m8=l0:FindFirstChild("NPC")
local d,p,b1,m,o=ca(m8,N0)
if m and p then return d,p,b1,m,o end
if V6 and V6.Parent then
local w0=V6
while w0 and w0:IsA("GuiObject") and w0.Visible do
local L1,U0,N3,ok,d2=ca(w0,N0)
if ok and U0 then return L1,U0,N3,ok,d2 end
w0=w0.Parent
end
end
if (m8 and m8:IsA("GuiObject") and not m8.Visible and not a0.talking) or not l0.GetDescendants or os.clock()<J5 then return d,p,b1,m,o end
J5=os.clock()+1.2
for _,v in ipairs(l0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local w0=v.Parent
local o5=true
while w0 and w0~=pg do
if (w0:IsA("GuiObject") and not w0.Visible) or (w0:IsA("ScreenGui") and not w0.Enabled) then o5=false;break end
w0=w0.Parent
end
if not o5 then continue end
w0=v.Parent
while w0 and w0:IsA("GuiObject") do
local L1,U0,N3,ok,d2=ca(w0,N0)
if ok then
V6=w0
return L1,U0,N3,ok,d2
end
w0=w0.Parent
end
V6=v.Parent
d=d or v.Parent
end
return d,p,b1,m,o
end
local function wf(O1,a2,d2,v5,N0,M1)
if not A2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local Hc=game:GetService("GuiService"):GetGuiInset()
dx,dy=Hc.X or 0,Hc.Y or 0
end)
local function da(x,y)
for _,K5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if K5==O1 or K5:IsDescendantOf(O1) then return true end
if K5.Active or K5:IsA("GuiButton") or K5:IsA("TextBox") then
return false,"Vướng "..K5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function Ic(e2)
if not e2 or e2.AbsoluteSize.X<1 or e2.AbsoluteSize.Y<1 then return end
local p=e2.AbsolutePosition+e2.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,R4=da(x,y)
if ok then
if v5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and R4=="Chưa khớp tọa độ" then
local xf,ea=da(x+dx,y+dy)
if xf then return x+dx,y+dy,x+dx,y+dy end
R4=ea
end
return nil,R4
end
local p1=(v5~=1 and d2) or a2
local x,y,mx,my=Ic(p1)
if not x and d2 and d2~=a2 then
local ax,ay,bx,by=Ic(p1==a2 and d2 or a2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() A2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or w2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,ea=da(x,y)
if not ok then return false,ea end
local U2,I1,Q0,i3=l8(n2(),N0)
if Q0~=M1 or U2~=O1 or not i3 or not I1 then return false,"UI đã đổi" end
A2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
A2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function Jc(q,h,r)
local F5,_,_,i3=l8(n2(),q.npc)
local W6=F5 and i3
local X0=workspace:FindFirstChild("NPCs")
local N0=X0 and X0:FindFirstChild(q.npc)
local B0=N0 and N0:FindFirstChild("Platform")
if B0 and not B0:IsA("BasePart") then B0=nil end
if not W6 and not B0 then m1.Text="Thiếu bệ • "..q.npc;return end
local y3=os.clock()+120
local X6=W6
local S4
local function h0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not W0[q.name]
or not r.Parent or j0.Character~=r.Parent or h.Health<=0 then return true end
if X6 then return false end
return not M0(q) or (not W6 and not B0.Parent) or os.clock()>y3
end
local function s0(N3)
m0(m1,N3)
m0(z0,N3)
end
s0("Đến bệ • "..q.npc)
if W6 then
s0("Tiếp tục thoại • "..q.npc)
elseif F5 then
m0(m1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not vf(h,r,B0,h0) then return end
elseif ba[q.npc] then
if (r.Position-B0.Position).Magnitude>=7 then
if not Gc(q,h,r,h0,false) or h0() then return end
if not E1(h,r,B0.Position,h0,3,true,true) then return end
end
elseif not i9(h,r,{},B0.Position,"Trả quest • "..q.npc,h0) then return end
if h0() then return end
if not W6 then s0("Kiểm tra E • "..q.npc) end
y3=os.clock()+40
local T4=O6(q)
local L3={}
for c0 in pairs(f8()) do L3[c0]=true end
local O3,fa,Kc=0,0,false
local ga=false
local ha,n8,U4=nil,0,0
while not h0() do
task.wait(0.35)
if h0() then return end
if w2:GetFocusedTextBox() then s0("Đang nhập chữ");continue end
local l0=n2()
if not l0 then S4=nil;s0("Chờ ScreenGui");continue end
local I1=l0:FindFirstChild("ActivateButton")
local j1=I1 and I1:FindFirstChild("TextBox",true)
local O1,a2,M1,i3,d2=l8(l0,q.npc)
if X6 and not O1 then
local L1=l0:FindFirstChild("NPC")
if L1 and L1:IsA("GuiObject") and L1.Visible then
S4=nil
s0("Chờ câu tiếp • "..q.npc)
continue
end
S4=S4 or os.clock()
if os.clock()-S4<3 then
s0("Xác nhận đóng • "..q.npc)
continue
end
X6=false
if h0() then return end
end
if O1 then
X6=true
S4=nil
y3=os.clock()+40
if not i3 then
s0("Chờ đóng hội thoại khác")
continue
end
if O3==0 then
O3=1
if T4 then f3[q.npc]={old=q.name,before=L3,expires=os.clock()+120} end
end
if T4 and f3[q.npc] then f3[q.npc].expires=os.clock()+120 end
fa=os.clock()+1
if M1~=ha then
s0("Đọc thoại • "..q.npc)
ha,n8,U4=M1,os.clock()+0.2,0
continue
end
if not a2 then s0("Chờ nút • "..q.npc);continue end
if U4>=3 then
s0("Thử lại thoại • "..q.npc)
if os.clock()<n8+2 then continue end
U4=0
end
if os.clock()>=n8 then
local ok,Lc,R4=pcall(wf,O1,a2,d2,U4,q.npc,M1)
if ok and Lc then
U4+=1
s0("Click "..U4.." • "..q.npc)
elseif not ok then
s0("Lỗi click • "..q.npc)
warn("BeeField NPC click",Lc)
U4+=1
else
s0(R4.." • "..q.npc)
end
n8=os.clock()+1.5
end
elseif not B0 or not B0.Parent or (r.Position-B0.Position).Magnitude>=8 then
return
elseif os.clock()>fa then
ha=nil
local D0=f8()
if O3>0 then
if not T4 and not D0[q.name] then return end
if T4 then
local b2=f3[q.npc]
if not D0[q.name] and b2 then b2.removed=true end
for c0,ia in pairs(D0) do
if ia.npc==q.npc and O6(ia) and ((not L3[c0] and not D0[q.name]) or
(c0==q.name and b2 and b2.removed and not ia.ready)) then
s0("Đã nhận • "..q.npc)
return
end
end
if ga then
s0("Chờ quest mới • "..q.npc)
continue
end
if not D0[q.name] then
s0("Nhận tiếp • "..q.npc)
end
end
if D0[q.name] or not T4 then
s0("Chưa thấy thoại • "..q.npc)
if O3>=2 or Kc or not D0[q.name] or not D0[q.name].ready then continue end
if not j1 or not I1.Visible or not j1.Text:lower():find("talk") then continue end
Kc=true;O3=0
end
end
if not I1 or not I1.Visible then s0("Chờ nút E • "..q.npc);continue end
local G0=j1 and j1.Text:lower() or ""
if not G0:find(q.npc:lower(),1,true) and I1.GetDescendants then
for _,v in ipairs(I1:GetDescendants()) do
if v:IsA("TextLabel") or v:IsA("TextButton") then
local L0=v.ContentText:lower()
if v.Visible and L0:find(q.npc:lower(),1,true) then G0=L0;break end
end
end
end
if not G0:find(q.npc:lower(),1,true) then s0("Chưa đúng E • "..q.npc);continue end
if not G0:find("talk") or G0:find("buy") or G0:find("cost") then return end
if O3>=2 then s0("Chờ quest mới • "..q.npc);continue end
if O3==0 then
if not D0[q.name] or not D0[q.name].ready then return end
if T4 then f3[q.npc]={old=q.name,before=L3,expires=os.clock()+120} end
end
ga=O3>0 and T4
s0((ga and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
X6=true;S4=nil
w5();O3+=1;fa=os.clock()+2
end
end
end
local Y6={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=k1
local V4=a0.retryQuest
if V4 then
if not M0(V4) or not t3[V4.name] or not t3[V4.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(s1[V4.npc] or 0) then
m0(m1,"Thử lại • "..V4.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or V4
end
end
if not q or not M0(q) then return false end
k1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,T2=pcall(Jc,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and W0[q.name]
and r.Parent and j0.Character==r.Parent and h.Health>0 do
local l0=n2()
local L1=l0 and l0:FindFirstChild("NPC")
if not L1 or not L1:IsA("GuiObject") or not L1.Visible then break end
m0(m1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,T2=pcall(Jc,q,h,r)
end
local ja=false
local yf,Z6=pcall(f8)
if yf then
local b2=f3[q.npc]
ja=(not Z6[q.name] and (next(Z6)~=nil or (b2 and b2.removed))) or
(b2 and b2.removed and Z6[q.name] and not Z6[q.name].ready)
end
if ja and ba[q.npc] and M0(q) and j0.Character==r.Parent and h.Health>0 then
local y3=os.clock()+45
local function zf()
return not M0(q) or not r.Parent or j0.Character~=r.Parent or h.Health<=0 or os.clock()>y3
end
local Af,y2=pcall(Gc,q,h,r,zf,true)
if not Af or not y2 then m1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if ja then
Y6[q.name]=nil
s1[q.npc]=nil
yc(Z6)
pcall(F3)
elseif M0(q) then
Y6[q.name]=(Y6[q.name] or 0)+1
if Y6[q.name]>=3 then
Y6[q.name]=nil
s1[q.npc]=os.clock()+30
m0(m1,"Chưa trả được • "..q.npc)
else
s1[q.npc]=os.clock()+4
a0.retryQuest=q
m0(m1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",T2) end
return true
end
aa=function(D0)
if a0.talking then return true end
local l0=n2()
for c0,q in pairs(D0) do
if not W0[c0] or not q.ready or not q.npc then continue end
local O1,_,_,i3=l8(l0,q.npc)
if not O1 or not i3 then continue end
local a1=j0.Character
local h=a1 and a1:FindFirstChildOfClass("Humanoid")
local r=a1 and a1:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
w1+=1
A0.stopPatrol()
k1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,B3=Y2(n0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then Z7() end
if not on then a0.questPetals=nil;a0.questField=nil;k1=nil;y0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) T6=nil;B3(on) end
task.spawn(function()
local function L5(n)
if not n then return "—" end
for _,Q6 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return Q6=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,Q6) end
n=n/1000
end
return "999+ Qi"
end
local function Mc(G0)
local S7,Bf=G0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local L0=tonumber(S7)
if L0 then return L0*(({k=1e3,m=1e6,b=1e9,t=1e12})[Bf] or 1) end
end
local M5,J5={},0
local Nc,o8,R2=nil,{},{}
local function Oc()
for _,v in ipairs(R2) do v:Disconnect() end
table.clear(R2);table.clear(o8);table.clear(M5)
end
D1.Destroying:Connect(Oc)
local function Pc(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then o8[v]=true end
end
local function Cf(l0,b0)
if not l0 or not l0.Enabled then return end
if l0~=Nc then
Oc()
Nc=l0;J5=0
R2[1]=l0.DescendantAdded:Connect(Pc)
R2[2]=l0.DescendantRemoving:Connect(function(v) o8[v]=nil end)
for _,v in ipairs(l0:GetDescendants()) do Pc(v) end
end
if (not M5[1] or not M5[2]) and b0>=J5 then
J5=b0+1
local Qc=l0.AbsoluteSize.X/2
for v in pairs(o8) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-Qc)>370 then continue end
if Mc(v.ContentText) then
local x1=d0.X+v.AbsoluteSize.X/2<Qc and 2 or 1
M5[x1]=v
end
end
end
local function G5(i)
local v=M5[i]
if not v or not v:IsDescendantOf(l0) then M5[i]=nil;return nil end
local w0=v
while w0 and w0~=l0 do
if w0:IsA("GuiObject") and not w0.Visible then return 0 end
w0=w0.Parent
end
return Mc(v.ContentText) or 0
end
return G5(1),G5(2)
end
local at=os.clock()
local N5,O5
local Rc,Sc,ka,la=0,0,0,0
while a0.scriptEnabled do
local b0=os.clock()
local v2=b0-at
if N5 then Rc+=N5*v2; ka+=v2 end
if O5 then Sc+=O5*v2; la+=v2 end
at=b0
if a0.updateStats then a0.updateStats() end
N5,O5=Cf(n2(),b0)
if N5 then a0.peakPollen=math.max(a0.peakPollen or 0,N5) end
if O5 then a0.peakHoney=math.max(a0.peakHoney or 0,O5) end
if not a0.minimized and a0.activeTab=="farm" then
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local Tc=l0 and D8(l0)
local Uc=a0.autoFarm and not L2 and not a0.usingStation
local i0=Uc and not j2 and not a0.talking and Tc==a0.field() and Tc
local a7
if Uc and a0.autoQuest then
if a0.talking then a7=a0.dialogQuest
elseif not j2 and a0.questField and not k1 then a7=a0.plannedQuest end
end
m0(r4,K1[1] or "Chưa chọn")
m0(hf,i0 or "Không farm")
m0(Q0,a7 and W0[a7] and a7 or "Không làm")
m0(H5,'P/s '..L5(N5)..'  <font color="#FFD053">H/s '..L5(O5)..'</font>')
m0(N6[1],L5(ka>0 and Rc/ka))
m0(N6[2],L5(la>0 and Sc/la))
m0(N6[3],L5(a0.peakPollen));m0(N6[4],L5(a0.peakHoney))
end
task.wait(0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(W0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,T2=pcall(F3)
if not ok then
a0.questField=nil;k1=nil;m1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",T2) end
end
end
task.wait(1)
end
end)
end
ef()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (L2 and 0.15 or 0.05) or (f0.standalone and (f0.red or f0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or f0.autoBooster or f0.autoDispenser then
local a1=j0.Character
local h=a1 and a1:FindFirstChildOfClass("Humanoid")
local r=a1 and a1:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if f0.standalone and (f0.red or f0.mobs) and not L2 then
local c=j0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not w2:GetFocusedTextBox() then
local _,f=Y4(r)
if not A0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local a1 = j0.Character
if not a1 then continue end
local u0 = a1:FindFirstChild("HumanoidRootPart")
local R0 = a1:FindFirstChild("Humanoid")
if not u0 or not R0 or R0.Health <= 0 then continue end
if a0.talking then continue end
if not I9 then
I9 = true
Fb(R0, u0)
end
if j2 then
if L2 then continue end
L2 = true
local G2=w1
task.spawn(function()
local ok, T2 = pcall(function()
local c2 = j0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local m4 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not m4 or m4.Health <= 0 then return end
local F2 = j0:FindFirstChild("SpawnPos")
if not F2 or (F2.Value.Position - u7).Magnitude < 1 then
Fb(m4, h2)
F2 = j0:FindFirstChild("SpawnPos")
if not F2 or (F2.Value.Position - u7).Magnitude < 1 then
m0(z0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local F0 = F2.Value.Position
local function b7()
local c = j0.Character
local R0 = c and c:FindFirstChild("Humanoid")
return G2~=w1 or not a0.autoFarm or not a0.scriptEnabled or (not j2 and not f0.balloon) or c~=c2 or not R0 or R0.Health <= 0
end
local function Df()
local c = j0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - F0).Magnitude <= 50 then return {} end
local Vc = D8(h) or (#K1 > 0 and a0.field() or nil)
return Vc and je(Vc, h.Position) or {}
end
a0.airTravel(m4,h2,F0,"Hive",b7)
if b7() then return end
if not i9(m4,h2,Df(),F0,"🍯 Full → về hive",b7) then return end
if b7() or (h2.Position-F0).Magnitude>8 then return end
m4:MoveTo(h2.Position)
a0.depositing=true
local Ef=8
local Ff  = 8
local Gf = 6
local Hf     = 3
local Wc = U5.Value
local p8 = 0
local Xc  = Ff
local ma    = 0
m0(z0,"Đang nộp phấn...")
task.wait(0.25)
if b7() then return end
if C9()~="running" then w5() end
local c7,C1
local Yc=os.clock()
while task.wait(0.25) do
if G2~=w1 or not a0.scriptEnabled or not a0.autoFarm or j0.Character~=c2
or not h2.Parent or m4.Health<=0 then return end
if (h2.Position-F0).Magnitude>Ef+2 then
c7=nil
m4:MoveTo(F0)
m0(z0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local M4=U5.Value
local S2
if f0.balloon then S2=Ve(F0) end
local y2
y2,c7=We(M4,f0.balloon,S2,b0,c7)
if y2 then
j2=false
m0(z0,"Đã nộp xong • Quay lại ruộng")
break
end
local g1=M4<Wc or (S2 and C1 and S2<C1)
Wc,C1=M4,S2
if g1 then
p8=0; ma=0; Xc=Gf
else
p8+=0.25
end
local p0="Phấn "..math.floor(M4)
if f0.balloon then
p0..="  •  Balloon "..(S2 and tostring(S2) or "chưa đọc được")
if c7 then p0..="  •  Xác nhận hết" end
end
m0(z0,p0)
if not c7 and p8>=Xc and b0-Yc>=8 then
local a2=C9()
if a2=="start" or (M4>0 and a2==nil and ma<Hf) then
w5(); Yc=b0; ma+=1; p8=0
elseif a2~="running" then
m0(z0,p0.."  •  Kiểm tra nút E")
end
end
end
end)
if not ok then
warn("❌ Lỗi khi nộp phấn:", T2)
end
a0.depositing=false
L2 = false
end)
continue
end
if L2 then continue end
if a0.turnQuest(R0,u0) then continue end
if a0.visitStation(R0,u0) then continue end
if not a0.field() then
m0(z0,"Chưa chọn field nào")
R0:MoveTo(u0.Position)
continue
end
if a0.field() ~= Ib then
Ib = a0.field();F7=true;a0.middleRoot=nil
A0.reset()
table.clear(j5)
table.clear(t4)
end
local H0, f1 = Eb()
if not W1(u0.Position,f1) then H0=nil end
if H0 then a0.middleRoot=nil end
if H0 and a0.checkSpawn(R0,u0,H0) then continue end
if not H0 then
local V2, na = Eb()
if not V2 then
m0(z0,"Không tìm thấy field")
continue
end
if W1(u0.Position, na) then continue end
local p6   = na.pos
local Q2 = function() return not a0.autoFarm or j2 or a0.field()~=V2 end
if V2~="Pepper Patch" or a0.middleRoot~=u0 or a0.middleTrip~=w1 then
a0.airTravel(R0,u0,p6,V2,Q2)
end
if Q2() or not u0.Parent or R0.Health<=0 then continue end
if W1(u0.Position,na) then A0.reset();continue end
if a0.route35(R0,u0,V2,p6,Q2) or Q2() then continue end
if (V2=="Pepper Patch" or V2=="Coconut Field") and (u0.Position.Y<66 or u0.Position.Z<423 or a0.middleRoot==u0) then task.wait(0.35);continue end
local S0      = nil
local oa = D8(u0)
if oa and oa ~= V2 then
S0 = he(oa, V2, u0.Position)
end
if not S0 then
S0 = ie(V2, u0.Position)
end
i9(R0, u0, S0, p6,
"→ Đến field: " .. V2, Q2,V2=="Stump Field")
continue
end
if A0.step(R0,u0,f1) then A0.stopPatrol(); continue end
xe(R0, u0, f1, H0)
if not a0.autoFarm or j2 or a0.field()~=H0 or not u0.Parent or R0.Health<=0 then A0.stopPatrol();continue end
local e2, c0, pa = R7(u0, f1, nil)
if not e2 then
m0(z0,"[" .. H0 .. "] Đang di chuyển trong ruộng")
A0.patrol(R0,u0,f1)
continue
end
A0.stopPatrol()
local G2=w1
local Zc,qa,w4=os.clock()+0.05,0,0
local C1,C0,g1,ad,bd
local function C4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local z3=math.clamp(R0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local r0=Vector3.new(q.X+dx*z3,d0.Y,q.Z+dz*z3)
if not W1(r0,f1) or not A0.safe(d0,r0) then r0=q end
R0:MoveTo(r0)
ad,bd=q,b0
end
local function q8(t,n,V1)
e2,c0,pa=t,n,V1
w4=os.clock()
qa=w4+0.1
C1,C0,g1=u0.Position,math.huge,w4
C4(C1,t.Position,w4)
m0(z0,"["..H0.."] "..n..(V1 and " ?" or ""))
end
q8(e2,c0,pa)
while a0.scriptEnabled do
W2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or w1~=G2 or j2
or a0.field()~=H0 or not u0.Parent or R0.Health<=0 or j0.Character~=a1 then break end
if a0.stationDue(u0) then break end
local b0=os.clock()
local d0=u0.Position
if not W1(d0,f1) then break end
local r8=not b4.allowed(e2,b0)
local c4,s8=false,false
if not r8 then
local q=e2.Position
local dx,dz=d0.X-C1.X,d0.Z-C1.Z
local u5=dx*dx+dz*dz
local u=1
if u5>0.0001 and u5<400 then
u=math.clamp(((q.X-C1.X)*dx+(q.Z-C1.Z)*dz)/u5,0,1)
end
local x,z=C1.X+u*dx-q.X,C1.Z+u*dz-q.Z
local y=C1.Y+u*(d0.Y-C1.Y)-q.Y
local B1=x*x+z*z
c4=B1+y*y<16 or (B1<2.25 and math.abs(y)<5)
s8=not W1(q,f1) or not A0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<C0-0.4 then C0,g1=d,b0 end
if not c4 and not s8 and b0-bd>=0.14 and
((ad-q).Magnitude>1.5 or b0-g1>=0.14) then C4(d0,q,b0) end
end
C1=d0
local dd=b0-w4>ee or b0-g1>0.38
local t8=r8 or c4 or s8 or dd
if r8 or c4 then
if c4 then b4.mark(e2,true) end
A0.tokenTurn()
end
if dd and not (r8 or c4 or s8) then b4.mark(e2,false) end
local d7
if t8 or b0>=Zc then
Zc=b0+0.05
if A0.step(R0,u0,f1,t8 and e2 or nil) then break end
d7=A0.preferred
end
if not t8 and d7 and d7[1]~=e2 then
q8(d7[1],d7[2],true)
elseif t8 then
local t,n,p=R7(u0,f1,e2)
if not t then
m0(z0,"["..H0.."] Đang di chuyển trong ruộng")
A0.patrol(R0,u0,f1)
break
end
q8(t,n,p)
elseif not pa and b0>=qa then
qa=b0+0.1
local t,n,p=R7(u0,f1,e2)
if t and p then q8(t,n,p) end
end
end
end
end)
d5.MouseButton1Click:Connect(Z7)
a0.connect(w2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or w2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then Z7()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local M1=a0.statsPage
local u=UDim2.fromOffset
local d3={"Farm tại field","Nộp phấn / Balloon","Di chuyển","NPC / Máy","Tắt Auto Farm"}
local q0=Color3.fromRGB
local u2={q0(87,218,173),q0(255,208,83),q0(104,188,255),q0(209,159,255),q0(149,163,186)}
local function j1(x,y,w,h,c)
local b=Instance.new("Frame",M1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function a3(x,y,w,h,t,P1,c)
local b=W5(M1,u(x,y),u(w,h),t)
b.BackgroundTransparency=1
b.TextSize=P1;b.TextColor3=c or e0[2]
b.Font=Enum.Font.GothamBold
return b
end
local u8,x2,e7,sa,O4={0,0,0,0,0},{},{},{},{}
for i,c0 in ipairs({"THỜI GIAN PHIÊN","AUTO FARM","HIỆN TẠI"}) do
local x=12+161*(i-1)
local E0=j1(x,10,154,54)
I0(E0,7)
a0.shade(E0,4,7,70)
a3(x,14,154,16,c0,10,e0[6])
e7[i]=a3(x,30,154,28,"",i==3 and 13 or 19)
end
for i,c0 in ipairs(d3) do
local y=73+(i-1)*26
j1(16,y+6,4,10,u2[i])
a3(27,y,139,22,c0,12).TextXAlignment=Enum.TextXAlignment.Left
j1(170,y+8,157,6)
x2[i]={j1(170,y+8,0,6,u2[i]),a3(334,y,86,22,"",13),a3(420,y,68,22,"",12,e0[6])}
end
a3(16,207,280,20,"HOẠT ĐỘNG  /  60 PHÚT GẦN NHẤT",11,e0[6]).TextXAlignment=Enum.TextXAlignment.Left
a3(371,207,114,20,"1 ô = 1 phút",11,e0[6]).TextXAlignment=Enum.TextXAlignment.Right
for i=1,60 do O4[i]=j1(11+8*(i-1),234,6,21) end
local function k5(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local function ed()
if not a0.autoFarm then return 5 end
if L2 then return a0.depositing and 2 or 3 end
if a0.talking or a0.usingStation then return 4 end
local r=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local f=Z0[a0.field()]
return r and f and W1(r.Position,f) and 1 or 3
end
local Y0=os.clock()
local V0,P2=Y0,ed()
function a0.updateStats(c5)
local b0=os.clock()
if not c5 and b0-V0<1 then return end
local v2=b0-Y0
u8[P2]+=b0-V0
local t=math.max(V0-Y0,v2-3600)
while t<v2 do
local m=math.floor(t/60)
local fd=m%60+1
local b=sa[fd]
if not b or b.minute~=m then b={minute=m};sa[fd]=b end
local h0=math.min(v2,(m+1)*60)
b[P2]=(b[P2] or 0)+(h0-t)
if not b.top or b[P2]>b[b.top] then b.top=P2 end
t=h0
end
V0,P2=b0,ed()
if a0.minimized or a0.activeTab~="stats" then return end
m0(e7[1],k5(v2))
m0(e7[2],k5(math.max(0,v2-u8[5])))
m0(e7[3],d3[P2])
e7[3].TextColor3=u2[P2]
for i,J0 in ipairs(x2) do
local gd=v2>0 and u8[i]/v2 or 0
local C5=math.floor(157*gd+0.5)
if J0.width~=C5 then J0[1].Size=u(C5,6);J0.width=C5 end
m0(J0[2],k5(u8[i]))
m0(J0[3],string.format("%.1f%%",gd*100))
end
for i,z2 in ipairs(O4) do
local m=math.floor(v2/60)-60+i
local b=sa[m%60+1]
local c=b and b.minute==m and u2[b.top] or e0[4]
if z2.BackgroundColor3~=c then z2.BackgroundColor3=c end
end
end
end
P3="Settings"
local f7="bss_field_v3_"..tostring(j0.UserId)..".json"
local v8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function ta(b9)
if v8 and not b9 then return false end
f0.hold=f0.hold or 0.18
if not writefile then return false end
local o0={version=3,theme=a0.theme,userId=j0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
khoangcachpart=a0.khoangcachpart,autoSp=r7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=K1[1],discovered=table.clone(i1.extra),tokenPriority={},misc=table.clone(f0),panel=a0.farmPanel}
for _,t in ipairs(R3) do o0.tokenPriority[t.id]=t.priority end
local ok,T2=pcall(function()
if a0.sameData(o0,a0.savedData) and isfile and isfile(f7) then return end
local J1=y8:JSONEncode(o0)
writefile(f7,J1)
a0.savedData=y8:JSONDecode(J1)
end)
if not ok then warn(T2) end
return ok
end
local function If()
if not readfile or not isfile then return nil end
local ok,o0=pcall(function()
local S0=isfile(f7) and f7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(S0) then
local J1=readfile(S0)
local hd=y8:JSONDecode(J1)
if S0==f7 then a0.savedData=hd end
return hd
end
end)
if not ok then error(o0,0) end
if o0~=nil and type(o0)~="table" then error("Invalid settings",0) end
if o0 and o0.userId and o0.userId~=j0.UserId then return nil end
return o0
end
local function Jf(o0)
if not o0 then return false end
a0.applyTheme(o0.theme)
local function ua(x,g2,Kf)
return type(x)=="number" and math.clamp(x,1,Kf) or g2
end
a0.walkSpeed=ua(o0.walkSpeed,a0.walkSpeed,R5.maxWalkSpeed)
a0.jumpPower=ua(o0.jumpPower,a0.jumpPower,R5.maxJumpPower)
a0.khoangcachpart=ua(o0.khoangcachpart,a0.khoangcachpart,50)
Z4.Text=tostring(a0.walkSpeed); a5.Text=tostring(a0.jumpPower); a6.Text=tostring(a0.khoangcachpart)
a0.movementReady=false
a0.setOutsideOnly(o0.outsideOnly==true)
a0.setSpeed(o0.speedOn~=false)
a0.setJump(o0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local g7=type(o0.misc)=="table" and o0.misc or {}
f0.hold=g7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(g7)
for k,B3 in pairs(ui.set) do B3(g7[k]==true or (k=="air" and g7.air==nil)) end
for k,f6 in pairs(ui.boxes) do f6(g7[k]) end
Qd(o0.autoSp==true)
ui.dig(o0.autoDig==true)
if o0.userId==j0.UserId and j0.UserId then
if type(o0.peakPollen)=="number" then a0.peakPollen=math.max(a0.peakPollen or 0,o0.peakPollen) end
if type(o0.peakHoney)=="number" then a0.peakHoney=math.max(a0.peakHoney or 0,o0.peakHoney) end
end
a0.restoringQuest=true
a0.setQuest(o0.autoQuest==true)
a0.restoringQuest=false
table.clear(a0.questChoices)
if type(o0.questChoices)=="table" then
for c0,on in pairs(o0.questChoices) do if type(c0)=="string" and on==true then a0.questChoices[c0]=true end end
end
table.clear(K1)
if Z0[o0.selectedField] then table.insert(K1,o0.selectedField) end
for c0,b in pairs(p7) do b.BackgroundColor3=c0==K1[1] and Q3 or o2 end
if type(o0.discovered)=="table" then
for id,c0 in pairs(o0.discovered) do
if type(c0)=="string" and #c0<=32 then i1.insert(id,c0,false,true) end
end
end
if type(o0.tokenPriority)=="table" then
for _,b in ipairs(r2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=R3[b.LayoutOrder]
if t and type(o0.tokenPriority[t.id])=="boolean" then
t.priority=o0.tokenPriority[t.id]
S5[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and Q3 or o2
end
end
end
local i4=o0.panel~="field"
a0.farmPanel=i4 and "token" or "field"
r2.Visible=i4;s2.Visible=not i4
B2.BackgroundColor3=i4 and i7 or o2
C2.BackgroundColor3=i4 and o2 or j7
F7=true
A0.reset()
return true
end
do
local u=UDim2.fromOffset
z1(Q1,18,10,226,24,"CẤU HÌNH",true)
do
local q0=Color3.fromRGB
local P5={{"Navy · Mặc định",table.clone(e0)},
{"Biển sâu",{q0(11,19,43),q0(240,249,249),q0(47,66,92),q0(23,31,58),q0(54,102,118),q0(211,238,237),q0(16,25,50)}},
{"Thạch anh",{q0(41,0,68),q0(253,252,248),q0(116,32,108),q0(68,0,99),q0(146,95,139),q0(250,247,234),q0(53,0,82)}},
{"Ngọc bích",{q0(9,35,40),q0(245,249,245),q0(34,109,82),q0(15,68,67),q0(69,127,107),q0(224,237,226),q0(12,51,52)}},
{"Rượu vang",{q0(44,44,44),q0(254,254,254),q0(85,45,74),q0(105,53,71),q0(179,136,151),q0(252,252,252),q0(72,48,56)}},
{"Đồng cổ",{q0(15,48,64),q0(252,246,243),q0(131,97,91),q0(52,64,80),q0(132,107,104),q0(245,228,220),q0(33,56,72)}},
{"Rừng đêm",{q0(27,33,26),q0(253,251,247),q0(113,142,85),q0(75,98,53),q0(156,164,110),q0(250,244,232),q0(50,64,38)}},
{"Dung nham",{q0(40,9,5),q0(253,239,234),q0(159,15,10),q0(92,10,4),q0(164,39,13),q0(248,208,193),q0(64,9,4)}}}
local va=d1(Q1,u(254,6),u(224,30),"")
local n0=Instance.new("Frame",Q1)
n0.Position=u(10,38)
n0.Size=u(476,222)
n0.ZIndex=50
n0.BorderSizePixel=0
n0.Active=true
n0.Visible=false
I0(n0)
a0.shade(n0,7,1,78)
local W3={}
function a0.applyTheme(id)
if type(id)~="number" or not P5[id] then id=1 end
n0.Visible=false
if a0.theme==id then return end
local p=P5[id][2]
if a0.theme or id~=1 then
local function m0(o,k)
local g2=o[k]
for i,v in ipairs(e0) do
if g2==v then o[k]=p[i];return end
end
end
for _,o in ipairs(D1:GetDescendants()) do
if o:IsA("GuiObject") then
m0(o,"BackgroundColor3")
if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then m0(o,"TextColor3") end
if o:IsA("TextBox") then m0(o,"PlaceholderColor3") end
if o:IsA("ScrollingFrame") then m0(o,"ScrollBarImageColor3") end
if o:IsA("ImageLabel") or o:IsA("ImageButton") then m0(o,"ImageColor3") end
elseif o:IsA("UIStroke") then m0(o,"Color") end
end
for i,v in ipairs(p) do e0[i]=v end
Q3,o2,i7,j7=p[3],p[4],p[3],p[3]
for g,jd in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[jd[1]],p[jd[2]]) end
end
end
a0.theme=id
va.Text="Màu giao diện  ·  "..P5[id][1].."  ▾"
va.TextSize=13
for i,b in ipairs(W3) do
b.Text=(i==id and "✓  " or "")..P5[i][1]
b.TextColor3=P5[i][2][2]
end
end
for i,k4 in ipairs(P5) do
local k=i-1
local b=d1(n0,u(10+k%2*232,10+math.floor(k/2)*52),u(224,46),"")
W3[i]=b
b.ZIndex=51
b.TextSize=15
local z2=Instance.new("Frame",n0)
z2.Size=b.Size
z2.Position=b.Position
z2.ZIndex=51
z2.BackgroundColor3=Color3.new(1,1,1)
z2.BorderSizePixel=0
I0(z2)
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",z2)
g.Color=ColorSequence.new(k4[2][1],k4[2][3])
g.Rotation=8
b.Activated:Connect(function() a0.applyTheme(i) end)
end
va.Activated:Connect(function() n0.Visible=not n0.Visible end)
a0.applyTheme(1)
end
z1(Q1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,Lf=Y2(Q1,u(435,225),u(40,20),false,function(v) f0.standalone=v end)
ui.set.standalone=Lf
local wa=V5(Q1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
f0.delay=math.clamp(tonumber(v) or f0.delay,0.12,1)
wa.Text=string.format("%.2f",f0.delay)
end
ui.boxes.delay(f0.delay)
wa.FocusLost:Connect(function() ui.boxes.delay(wa.Text) end)
z1(Q1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,K6=Y2(Q1,u(435,77),u(40,20),true,function(on) f0.air=on end)
ui.set.air=K6
z1(Q1,18,106,400,22,"Speed chỉ ngoài field")
local _,Mf=Y2(Q1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=Mf
local kd=d1(Q1,u(18,140),u(222,38),"Lưu cấu hình")
kd.BackgroundColor3=Q3
local Nf=d1(Q1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local j3=z1(Q1,18,192,466,25,"",true)
z1(Q1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function Of()
local o0=If()
if o0 and a0.autoFarm then Z7() end
j3.Text=Jf(o0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function ld()
local ok,R4=pcall(Of)
v8=not ok
if not ok then
j3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(R4))
end
end
kd.Activated:Connect(function()
local md=ta(true)
if md then v8=false end
j3.Text=md and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
Nf.Activated:Connect(ld)
ld()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not v8 and not ta() then j3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(Y5.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
Y5.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
m7.MouseButton1Click:Connect(function()
ta()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
local p = workspace:FindFirstChild(Q5); if p then p:Destroy() end
D1:Destroy()
end)
L8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(Z4.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,R5.maxWalkSpeed); Z4.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
M8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(a5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,R5.maxJumpPower); a5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
Ga.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(a6.Text); if not v then return end
a0.khoangcachpart = math.clamp(v,1,50); a6.Text = tostring(a0.khoangcachpart)
local p = workspace:FindFirstChild(Q5)
if p then
local a1 = j0.Character
local n1 = a1 and a1:FindFirstChild("Head")
if n1 then p.CFrame = n1.CFrame * CFrame.new(0,a0.khoangcachpart,0) end
end
end)
do
local M0={}
function a0.refreshLocate()
local nd={}
local function w8(v0,P0,n5)
if not v0 or not v0:IsA("BasePart") then return end
nd[v0]=true
ae(v0,P0,n5)
end
if M0.vic then
local n5=Color3.fromRGB(255,124,144)
local od=X4:FindFirstChild("WaitingThorn")
if od then w8(od,"Vicious Thorn",n5)
else
for _,g3 in ipairs(o4:GetChildren()) do
if g3:IsA("Model") and g3.Name:lower():find("vicious") then
w8(t7(g3),"Vicious · Lv "..(g3.Name:match("%d+") or "?"),n5)
end
end
end
end
if M0.windy then
w8(l7:FindFirstChild("Windy"),"Windy · Lv "..(be() or "?"),Color3.fromRGB(103,202,255))
end
if M0.stickers then
local n=0
for _,v0 in ipairs(T5:GetChildren()) do
if v0.Name=="HiddenStickerPart" then
n+=1
w8(v0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for v0 in pairs(a0.markers) do if not nd[v0] then m5(v0) end end
end
local function xa(o1,k0)
local j3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
o1.Activated:Connect(function()
if a0.minimized then return end
local on=not M0[k0]
M0[k0]=on or nil
n4:Create(o1.Thumb,j3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
n4:Create(o1,j3,{BackgroundColor3=on and e0[3] or e0[5]}):Play()
a0.refreshLocate()
end)
end
xa(Cd,"vic")
xa(Dd,"windy")
xa(Ed,"stickers")
task.spawn(function()
while a0.scriptEnabled do
if next(M0) then a0.refreshLocate() end
task.wait(0.6)
end
end)
end
a0.connect(j0.CharacterAdded,function()
task.wait(0.1)
if not a0.scriptEnabled then return end
A0.reset()
a0.syncMovement()
end)
Ha.MouseButton1Click:Connect(function()
if a0.minimized or workspace:FindFirstChild(Q5) then return end
local a1 = j0.Character or j0.CharacterAdded:Wait()
local n1 = a1:WaitForChild("Head"); local l0 = a1:WaitForChild("HumanoidRootPart")
local v0 = Instance.new("Part")
v0.Name = Q5; v0.Size = Vector3.new(6,0.5,6)
v0.Material = Enum.Material.Neon; v0.Color = Color3.fromRGB(0,255,0)
v0.Anchored = true; v0.CanCollide = true
v0.CFrame = n1.CFrame * CFrame.new(0,a0.khoangcachpart,0)
v0.Parent = workspace
n4:Create(l0, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
CFrame = v0.CFrame * CFrame.new(0,3,0)
}):Play()
end)
n7.MouseButton1Click:Connect(function()
if a0.minimized then return end
local p = workspace:FindFirstChild(Q5); if p then p:Destroy() end
end)
end
local ok,T2=pcall(Y0)
ya()
if not ok then
if x8 then x8:Destroy() end
local N3="BeeField ["..P3.."] "..tostring(T2)
warn(N3)
if pg then
local n0=Instance.new("ScreenGui",pg)
n0.DisplayOrder=500
local b=Instance.new("TextButton",n0)
b.Size=UDim2.new(0.8,0,0,90)
b.Position=UDim2.fromScale(0.1,0.12)
b.BackgroundColor3=Color3.fromRGB(75,25,25)
b.TextColor3=Color3.new(1,1,1)
b.TextWrapped=true
b.TextSize=16
b.Text=N3
b.Activated:Connect(function() n0:Destroy() end)
n0.Name="BeeFieldError"
n0:SetAttribute("BeeFieldManaged",true)
n0.ResetOnSpawn=false
end
end
