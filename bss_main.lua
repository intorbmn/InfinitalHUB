local R3,pg,x8="Start"
local x3
local function za()
if x3 then x3:Destroy() x3=nil end
end
local function X4(k0,d0)
R3=d0
local O0=k0:FindFirstChild(d0) or k0:WaitForChild(d0,15)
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
p0.Text="BeeField • Đang chờ "..d0
x3.Parent=pg
end
if not O0 then O0=k0:WaitForChild(d0,75) end
za()
if not O0 then error("Thiếu "..d0.." sau 90 giây",0) end
return O0
end
local function e7(k0,d0)
local W0=k0:FindFirstChild(d0)
if W0 then return W0 end
warn("BeeField: missing "..d0)
return Instance.new("Folder")
end
local function h1()
local Aa    = game:GetService("Players")
local t2        = game:GetService("UserInputService")
local p4 = game:GetService("TweenService")
local R2 = game:GetService("RunService")
local y8 = game:GetService("HttpService")
local w2
pcall(function() w2=game:GetService("VirtualInputManager") end)
local j0=Aa.LocalPlayer
R3="LocalPlayer"
if not j0 then
local y3=os.clock()+60
repeat
task.wait(0.1)
j0=Aa.LocalPlayer
until j0 or os.clock()>=y3
if not j0 then error("LocalPlayer unavailable",0) end
end
pg=X4(j0,"PlayerGui")
local z8=pg:FindFirstChild("BeeFieldError")
if z8 and z8:GetAttribute("BeeFieldManaged")==true then z8:Destroy() end
local P5 = "HeadPlatform_" .. j0.UserId
local Q5 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(17,45,78),Color3.fromRGB(249,247,247),Color3.fromRGB(63,114,175),Color3.fromRGB(26,65,107),Color3.fromRGB(52,94,142),Color3.fromRGB(219,226,239),Color3.fromRGB(21,55,94)}
local S3  = e0[3]
local n2 = e0[4]
local f7 = e0[3]
local g7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local T3 = {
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
local R5, h7 = {}, {}
local i1={byId={},extra={}}
function i1.texture(I1)
if type(I1)~="string" then return nil end
local n=I1:match("[?&]id=(%d+)") or I1:match("^rbxassetid://(%d+)$") or I1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function i1.insert(I1,d0,T1,z3)
local id=i1.texture(I1)
if not id then return end
if i1.byId[id] then return i1.byId[id] end
if z3 and #T3>=400 then return end
local t={id=id,name=d0 or ("ID "..id:sub(-7)),priority=T1==true,emoji=""}
table.insert(T3,t)
i1.byId[id]=t
if z3 then i1.extra[id]=t.name end
R5[id]=t.priority or nil
if not z3 then h7[id]=t.name end
if i1.draw then i1.draw(t,#T3) end
return t
end
function i1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local A8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not A8 or not A8:IsA("Decal") then return end
local id=i1.texture(A8.Texture)
if not id or i1.byId[id] then return end
local x1=x:GetAttribute("TokenType")
if type(x1)~="string" or #x1>32 or x1=="" then x1=nil end
i1.insert(id,x1,false,true)
end
for _, t in ipairs(T3) do
if t.priority then
R5[t.id] = true
end
h7[t.id] = t.emoji .. " " .. t.name
end
local a1 = {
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
local J1 = {}
local B8 = X4(workspace,"Collectibles")
local Ba = X4(workspace,"Particles")
local i7 = e7(workspace,"NPCBees")
local S5 = e7(workspace,"HiddenStickers")
local Y4 = e7(Ba,"WTs")
local q4 = e7(workspace,"Monsters")
local Ca = X4(j0,"CoreStats")
local T5 = X4(Ca,"Pollen")
local C8 = X4(Ca,"Capacity")
R3="UI"
do
local S2=workspace:FindFirstChild("FlowerZones")
if S2 then
for d0,o0 in pairs(a1) do
local o2=S2:FindFirstChild(d0)
if o2 and o2:IsA("BasePart") then
o0.zone=o2
o0.pos=o2.Position
end
end
end
end
local function b2(c0, h0)
if not h0 then return false end
if h0.zone and h0.zone.Parent then
local o2=h0.zone
local p=o2.CFrame:PointToObjectSpace(c0)
return math.abs(p.X)<=o2.Size.X/2 and math.abs(p.Z)<=o2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(c0.Y-h0.pos.Y)>=15 then return false end
local od = math.abs(c0.X - h0.pos.X)
local pd = math.abs(c0.Z - h0.pos.Z)
return od <= h0.sizeX / 2 and pd <= h0.sizeZ / 2
end
local function Z4(s0)
local c0 = s0.Position
for d0, o0 in pairs(a1) do
if b2(c0, o0) then return d0, o0 end
end
return nil, nil
end
local function D8(s0)
local n, _ = Z4(s0)
return n
end
local function m0(p0,K0)
if p0.Text~=K0 then p0.Text=K0 end
end
local function E8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function F0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function T2(g1, c0, d2, qd, Da)
local r4 = Instance.new("Frame")
r4.Size = d2
r4.Position = c0
r4.BackgroundTransparency = 1
r4.Parent = g1
local n1 = Instance.new("Frame")
n1.Size = UDim2.new(1, 0, 1, 0)
n1.BackgroundColor3 = e0[5]
n1.BorderSizePixel = 0
n1.Parent = r4
F0(n1, 999)
local e2 = Instance.new("Frame")
e2.Size = UDim2.new(1, -4, 1, -4)
e2.BackgroundColor3 = e0[2]
e2.BorderSizePixel = 0
e2.AnchorPoint = Vector2.new(0, 0.5)
e2.Parent = n1
F0(e2, 999)
local F8 = Instance.new("UIAspectRatioConstraint", e2)
F8.AspectRatio = 1
F8.AspectType = Enum.AspectType.ScaleWithParentSize
F8.DominantAxis = Enum.DominantAxis.Height
local K0 = qd or false
local function rd(on)
local sd = n1.AbsoluteSize.X
local td  = n1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, sd - td - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function G8(on, ud)
K0 = on
local Ea  = rd(on)
local Fa = on and e0[3] or e0[5]
if ud then
local d3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
p4:Create(e2,  d3, {Position = Ea}):Play()
p4:Create(n1, d3, {BackgroundColor3 = Fa}):Play()
else
e2.Position = Ea
n1.BackgroundColor3 = Fa
end
if Da then Da(K0) end
end
local T0 = Instance.new("TextButton")
T0.Size = UDim2.new(1, 0, 1, 0)
T0.BackgroundTransparency = 1
T0.Text = ""
T0.Parent = r4
T0.MouseButton1Click:Connect(function()
G8(not K0, true)
end)
task.defer(function()
G8(K0, false)
end)
return r4, function(vd) G8(vd, true) end
end
local function e1(g1, c0, d2, G0)
local b = Instance.new("TextButton", g1)
b.Position, b.Size, b.Text = c0, d2, G0
E8(b); return b
end
local function U5(g1, c0, d2, ph)
local b = Instance.new("TextBox", g1)
b.Position, b.Size = c0, d2
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
E8(b); return b
end
local function j7(g1, c0, d2, G0)
local l = Instance.new("TextLabel", g1)
l.Position, l.Size, l.Text = c0, d2, G0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
E8(l); return l
end
local function H8(g1, wd)
local u=UDim2.fromOffset
local K1=Instance.new("Frame",g1)
K1.Size=u(218,76)
K1.BackgroundColor3=e0[7]
K1.BorderSizePixel=0
F0(K1,10)
local V5=e0[2]
local function p0(x,y,w,h,M0,d2,f3)
local l=Instance.new("TextLabel",K1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=M0;l.TextColor3=f3;l.TextSize=d2;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
p0(13,6,130,28,wd,15,V5)
local r0=p0(142,10,64,21,"",11,e0[2])
r0.TextXAlignment=Enum.TextXAlignment.Center
r0.BackgroundTransparency=0
F0(r0,7)
p0(13,38,90,28,"Locate",13,e0[6])
local n1=Instance.new("TextButton",K1)
n1.Size=u(48,24);n1.Position=u(158,40)
n1.Text="";n1.AutoButtonColor=false;n1.BackgroundColor3=e0[5]
F0(n1,12)
local e2=Instance.new("Frame",n1)
e2.Name="Thumb";e2.Size=u(18,18);e2.Position=u(3,3)
e2.BackgroundColor3=e0[2];e2.BorderSizePixel=0
F0(e2,9)
return K1,r0,n1
end
local C1 = Instance.new("ScreenGui", pg)
x8=C1
C1.Name = "PlayerControlUI"; C1.ResetOnSpawn = false
do
local I8,J8={},{}
a0.markers=J8
function a0.connect(xd,yd)
table.insert(I8,xd:Connect(yd))
end
local function zd()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(I8) do c:Disconnect() end
table.clear(I8)
for _,s4 in pairs(J8) do
s4.ind:Destroy()
end
table.clear(J8)
end
C1.Destroying:Connect(zd)
C1:SetAttribute("BeeFieldManaged",true)
for _,f2 in ipairs(C1.Parent:GetChildren()) do
if f2~=C1 and f2.Name==C1.Name and f2:GetAttribute("BeeFieldManaged")==true then f2:Destroy() end
end
end
local A3 = Instance.new("Frame", C1)
A3.Size = UDim2.fromOffset(500,35)
A3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,Ad)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=Ad
a0.gradients[g]={a,b}
end
A3.BorderSizePixel=0
F0(A3)
a0.shade(A3,1,3,8)
local M0 = Instance.new("TextLabel", A3)
M0.Size = UDim2.new(1,0,0,35); M0.Position = UDim2.new(0,0,0,0)
M0.BackgroundTransparency=1
M0.Text = "fnnguyen's Script - Bee Swarm Simulator  ·  Navy 58"
M0.TextColor3 = e0[2]; M0.Font = Enum.Font.GothamBold
M0.TextSize = 16; M0.TextTransparency = 0
M0.TextXAlignment = Enum.TextXAlignment.Left
F0(M0)
local k7 = e1(M0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
k7.BackgroundColor3 = e0[1]; k7.Font = Enum.Font.GothamBold; k7.TextColor3=Color3.fromRGB(255,141,151)
local W5 = e1(M0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
W5.BackgroundColor3 = e0[1]; W5.Font = Enum.Font.GothamBold; W5.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",A3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local U3 = Instance.new("Frame", a0.body)
U3.Size = UDim2.new(1,0,0,30); U3.Position = UDim2.fromOffset(0,0)
U3.BackgroundColor3 = e0[7]; U3.BorderSizePixel = 0
local g3 = Instance.new("TextButton", U3)
g3.Size = UDim2.new(0.25,0,1,0); g3.Position = UDim2.new(0,0,0,0)
g3.Text = "⚙ Main"; g3.Font = Enum.Font.GothamBold
g3.TextSize = 13; g3.TextColor3 = e0[2]
g3.BackgroundColor3 = e0[3]; g3.BorderSizePixel = 0
local h3 = Instance.new("TextButton", U3)
h3.Size = UDim2.new(0.25,0,1,0); h3.Position = UDim2.new(0.25,0,0,0)
h3.Text = "🍯 Farm"; h3.Font = Enum.Font.GothamBold
h3.TextSize = 13; h3.TextColor3 = e0[2]
h3.BackgroundColor3 = e0[1]; h3.BorderSizePixel = 0
local i3 = Instance.new("TextButton", U3)
i3.Size = UDim2.new(0.25,0,1,0); i3.Position = UDim2.new(0.5,0,0,0)
i3.Text = "Misc"; i3.Font = Enum.Font.GothamBold
i3.TextSize = 13; i3.TextColor3 = e0[2]
i3.BackgroundColor3 = e0[1]; i3.BorderSizePixel = 0
local j3 = Instance.new("TextButton", U3)
j3.Size = UDim2.new(0.25,0,1,0); j3.Position = UDim2.new(0.75,0,0,0)
j3.Text = "Setting"; j3.Font = Enum.Font.GothamBold
j3.TextSize = 13; j3.TextColor3 = e0[2]
j3.BackgroundColor3 = e0[1]; j3.BorderSizePixel = 0
local k3 = Instance.new("Frame", a0.body)
k3.Size = UDim2.new(1,0,0,270); k3.Position = UDim2.fromOffset(0,30)
k3.BackgroundColor3 = e0[1]; k3.BorderSizePixel = 0
a0.shade(k3,7,1,78);F0(k3)
local U1 = Instance.new("Frame", k3)
U1.Size=UDim2.fromScale(1,1);U1.BackgroundTransparency=1;U1.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
local I0=Instance.new("Frame",U1)
I0.Size=u(246,v[2]);I0.Position=u(12,v[1])
I0.BorderSizePixel=0;I0.BackgroundColor3=e0[7]
F0(I0,10)
local M0=j7(I0,u(12,6),u(214,23),v[3])
M0.BackgroundTransparency=1;M0.TextXAlignment=Enum.TextXAlignment.Left
M0.TextColor3=e0[2];M0.TextSize=14
end
end
local V3 = Instance.new("Frame", U1)
V3.Name = "BeeContainer"
V3.Position=UDim2.fromOffset(270,12);V3.Size=UDim2.fromOffset(218,246)
V3.BackgroundTransparency = 1
local K8 = Instance.new("UIListLayout", V3)
K8.Padding=UDim.new(0,9);K8.HorizontalAlignment=Enum.HorizontalAlignment.Center
K8.SortOrder = Enum.SortOrder.LayoutOrder
local a5  = U5(U1, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local L8  = e1(U1, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local b5  = U5(U1, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local M8  = e1(U1, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local P0,c5,b1,g2={},{},{},nil
local function B3(l0)
if b1[l0]~=nil and P0.Parent and P0[l0]==b1[l0] then
P0[l0]=c5[l0]
end
if l0=="JumpPower" and g2~=nil then
if P0.Parent and P0.UseJumpPower then P0.UseJumpPower=g2 end
g2=nil
end
b1[l0],c5[l0]=nil,nil
end
function a0.releaseMovement()
B3("WalkSpeed")
B3("JumpPower")
end
local function Ga(l0,H2,K0,l7)
if not H2 then B3(l0);return end
if l0=="JumpPower" then
if g2==nil then g2=P0.UseJumpPower end
if not P0.UseJumpPower then P0.UseJumpPower=true end
end
local N8=P0[l0]
if N8~=b1[l0] then c5[l0]=N8;b1[l0]=nil end
if l7 or N8<K0 then
P0[l0]=K0
b1[l0]=P0[l0]
end
end
function a0.syncMovement(l7)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=j0.Character and j0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=P0 then
a0.releaseMovement()
P0=h
end
local H2=a0.speedOn
if H2 and a0.outsideOnly then
local k0=j0.Character:FindFirstChild("HumanoidRootPart")
H2=k0~=nil and Z4(k0)==nil
end
Ga("WalkSpeed",H2,a0.walkSpeed,l7=="WalkSpeed")
Ga("JumpPower",a0.jumpOn,a0.jumpPower,l7=="JumpPower")
end
local u=UDim2.fromOffset
local function V0(y,p0,N1,T0,l0)
local l=j7(U1,u(22,y),u(53,35),p0)
l.BackgroundTransparency=1;l.TextSize=13
N1.Position=u(77,y);N1.Size=u(70,35)
T0.Position=u(151,y);T0.Size=u(48,35)
local _,C3=T2(U1,u(205,y+7),u(40,20),true,function(on)
a0[l0]=on
a0.syncMovement()
end)
return C3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=V0(46,"Speed",a5,L8,"speedOn")
a0.setJump=V0(88,"Jump",b5,M8,"jumpOn")
a5.Text=tostring(a0.walkSpeed)
b5.Text=tostring(a0.jumpPower)
end
j7(U1,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local X5=U5(U1,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
X5.Text=tostring(a0.khoangcachpart)
local Ha=e1(U1,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local Ia=e1(U1,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local m7=e1(U1,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({a5,b5,X5,L8,M8,Ha,Ia,m7}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
m7.BackgroundColor3=e0[1];m7.TextColor3=Color3.fromRGB(255,141,151)
local _, Y5,    Bd     = H8(V3, "Vicious Bee")
local _, O8,  Cd   = H8(V3, "Windy Bee")
local _, n7,   Dd = H8(V3, "Sticker")
local I2 = Instance.new("Frame", k3)
I2.Size = UDim2.new(1,0,1,0); I2.BackgroundTransparency = 1; I2.Visible = false
local D3 = Instance.new("Frame", I2)
D3.Position = UDim2.fromOffset(253,10); D3.Size = UDim2.fromOffset(115,40)
D3.BackgroundColor3 = e0[7]; D3.BorderSizePixel = 0
D3.BackgroundTransparency = 0.3; F0(D3)
local W3 = Instance.new("TextLabel", D3)
W3.Position = UDim2.fromOffset(5,0); W3.Size = UDim2.fromOffset(63,40)
W3.BackgroundTransparency = 1; W3.Text = "Auto Farm"
W3.TextColor3 = e0[2]; W3.Font = Enum.Font.GothamBold
W3.TextSize = 11; W3.TextXAlignment = Enum.TextXAlignment.Left
local p2 = Instance.new("TextLabel", D3)
p2.Position = UDim2.fromOffset(69,7); p2.Size = UDim2.fromOffset(41,26)
p2.Text = "False"; p2.TextColor3 = e0[2]
p2.Font = Enum.Font.GothamBold; p2.TextSize = 11
p2.BackgroundColor3 = e0[1]; p2.BorderSizePixel = 0
F0(p2)
local d5 = e1(I2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
d5.BackgroundColor3 = e0[4]
local z0 = Instance.new("TextLabel", I2)
z0.Position = UDim2.new(0,253,0,100); z0.Size = UDim2.new(0.514,-20,0,25)
z0.BackgroundColor3 = e0[7]; z0.Text = "Mục tiêu: --"
z0.TextColor3 = e0[2]; z0.Font = Enum.Font.Gotham; z0.TextSize = 12
F0(z0)
local Z5 = Instance.new("Frame", I2)
Z5.Size = UDim2.new(0.486,0,1,0); Z5.BackgroundTransparency = 1
local a6 = Instance.new("Frame", Z5)
a6.Size = UDim2.new(1,0,0,30); a6.Position = UDim2.new(0,10,0,10)
a6.BackgroundTransparency = 1
local x2 = Instance.new("TextButton", a6)
x2.Size = UDim2.new(0.5,-5,1,0); x2.Position = UDim2.new(0,0,0,0)
x2.BackgroundColor3 = f7; x2.BorderSizePixel = 0
x2.Text = "Token"; x2.Font = Enum.Font.GothamBold
x2.TextSize = 13; x2.TextColor3 = e0[2]
F0(x2, 6)
local y2 = Instance.new("TextButton", a6)
y2.Size = UDim2.new(0.5,-5,1,0); y2.Position = UDim2.new(0.5,5,0,0)
y2.BackgroundColor3 = n2; y2.BorderSizePixel = 0
y2.Text = "Field"; y2.Font = Enum.Font.GothamBold
y2.TextSize = 13; y2.TextColor3 = e0[2]
F0(y2, 6)
local q2 = Instance.new("ScrollingFrame", Z5)
q2.Size = UDim2.new(1,-20,0,210); q2.Position = UDim2.new(0,10,0,50)
q2.BackgroundColor3 = e0[1]; q2.BorderSizePixel = 0
q2.ScrollBarThickness = 6; q2.CanvasSize = UDim2.new(0,0,0,0)
F0(q2)
local e5 = Instance.new("UIGridLayout", q2)
e5.CellSize = UDim2.new(0,210,0,26)
e5.CellPadding = UDim2.new(0,4,0,4)
e5.HorizontalAlignment = Enum.HorizontalAlignment.Left
e5.SortOrder = Enum.SortOrder.LayoutOrder
local Ja = Instance.new("UIPadding", q2)
Ja.PaddingLeft = UDim.new(0,5); Ja.PaddingTop = UDim.new(0,4)
local r2 = Instance.new("ScrollingFrame", Z5)
r2.Size = UDim2.new(1,-20,0,210); r2.Position = UDim2.new(0,10,0,50)
r2.BackgroundColor3 = e0[1]; r2.BorderSizePixel = 0
r2.ScrollBarThickness = 6; r2.CanvasSize = UDim2.new(0,0,0,0)
r2.Visible = false
F0(r2)
local f5 = Instance.new("UIGridLayout", r2)
f5.CellSize = UDim2.new(0,210,0,32)
f5.CellPadding = UDim2.new(0,4,0,4)
f5.HorizontalAlignment = Enum.HorizontalAlignment.Left
f5.SortOrder = Enum.SortOrder.LayoutOrder
local Ka = Instance.new("UIPadding", r2)
Ka.PaddingLeft = UDim.new(0,5); Ka.PaddingTop = UDim.new(0,4)
function i1.draw(t,i)
local T0 = Instance.new("TextButton", q2)
T0.BackgroundColor3 = t.priority and S3 or n2
T0.BorderSizePixel = 0
T0.Text = t.name
T0.Font = Enum.Font.Gotham
T0.TextSize = 11
T0.TextColor3 = e0[2]
T0.TextXAlignment = Enum.TextXAlignment.Left
T0.LayoutOrder = i
F0(T0, 4)
local La = Instance.new("UIPadding", T0)
La.PaddingLeft = UDim.new(0,29)
La.PaddingRight = UDim.new(0,4)
T0.TextTruncate = Enum.TextTruncate.AtEnd
local c1 = Instance.new("ImageLabel")
c1.Name = "TokenIcon"
c1.BackgroundTransparency = 1
c1.AnchorPoint = Vector2.new(0,0.5)
c1.Position = UDim2.new(0,-25,0.5,0)
c1.Size = UDim2.fromOffset(21,21)
c1.ScaleType = Enum.ScaleType.Fit
c1.Active = false
c1.Image = t.id
c1.Parent = T0
T0.MouseButton1Click:Connect(function()
t.priority = not t.priority
R5[t.id] = t.priority or nil
T0.BackgroundColor3 = t.priority and S3 or n2
end)
end
for i,t in ipairs(T3) do i1.byId[t.id]=t;i1.draw(t,i) end
do
local c=B8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(i1.observe,x.Parent)
elseif x.Name=="C" then task.defer(i1.observe,x) end
end)
C1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(B8:GetChildren()) do i1.observe(x) end
end
e5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
q2.CanvasSize = UDim2.new(0,0,0, e5.AbsoluteContentSize.Y + 10)
end)
local Ed = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local o7 = {}
local function Fd(d0)
for _, n in ipairs(J1) do
if n == d0 then return true end
end
return false
end
for i, n in ipairs(Ed) do
local fb = Instance.new("TextButton", r2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = n2
fb.LayoutOrder = i
F0(fb, 4)
local Gd = Instance.new("UIPadding", fb)
Gd.PaddingLeft = UDim.new(0,33)
o7[n] = fb
fb.MouseButton1Click:Connect(function()
if Fd(n) then
table.clear(J1)
fb.BackgroundColor3 = n2
else
table.clear(J1)
table.insert(J1, n)
for d0, T0 in pairs(o7) do
T0.BackgroundColor3 = d0 == n and g7 or n2
end
end
end)
end
do
local Hd={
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
local Ma={}
local S2=workspace:FindFirstChild("FlowerZones")
for d0,T0 in pairs(o7) do
local c1=Instance.new("ImageLabel")
c1.Name="FieldIcon"
c1.BackgroundTransparency=1
c1.AnchorPoint=Vector2.new(0,0.5)
c1.Position=UDim2.new(0,-29,0.5,0)
c1.Size=UDim2.fromOffset(24,24)
c1.ScaleType=Enum.ScaleType.Fit
c1.Active=false
c1.Image=Hd[d0] or ""
c1.Parent=T0
Ma[d0]=c1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function Na(E3,c1)
if not E3 then return false end
local U2=E3:FindFirstChild("FieldIcon") or E3:FindFirstChild("Icon") or E3
local I1
if U2:IsA("ImageLabel") or U2:IsA("ImageButton") then I1=U2.Image
elseif U2:IsA("Decal") then I1=U2.Texture
elseif U2:IsA("StringValue") then I1=U2.Value end
local id=I1 and i1.texture(I1)
if not id then return false end
c1.Image=id
if U2:IsA("ImageLabel") or U2:IsA("ImageButton") then
c1.ImageRectOffset=U2.ImageRectOffset
c1.ImageRectSize=U2.ImageRectSize
end
return true
end
local Id=game:GetService("ReplicatedStorage")
local Oa={}
for _,k0 in ipairs({Id,j0.PlayerGui}) do
local W0=k0:FindFirstChild("FieldIcons",true)
if W0 then table.insert(Oa,W0) end
end
for d0,c1 in pairs(Ma) do
if Na(S2 and S2:FindFirstChild(d0),c1) then continue end
for _,W0 in ipairs(Oa) do
if W0 and Na(W0:FindFirstChild(d0),c1) then break end
end
end
end)
end
f5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
r2.CanvasSize = UDim2.new(0,0,0, f5.AbsoluteContentSize.Y + 10)
end)
x2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
q2.Visible = true; r2.Visible = false
x2.BackgroundColor3 = f7
y2.BackgroundColor3 = n2
end)
y2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
q2.Visible = false; r2.Visible = true
x2.BackgroundColor3 = n2
y2.BackgroundColor3 = g7
end)
local z2=Instance.new("ScrollingFrame",k3)
z2.Size=UDim2.fromScale(1,1)
z2.BackgroundTransparency=1
z2.BorderSizePixel=0
z2.Visible=false
z2.Active=true
z2.ScrollingDirection=Enum.ScrollingDirection.X
z2.CanvasSize=UDim2.fromOffset(1000,0)
z2.ScrollBarThickness=6
z2.ScrollBarImageColor3=e0[6]
local A2=Instance.new("Frame",z2)
A2.Size=UDim2.fromOffset(500,270)
A2.BackgroundTransparency=1
local f0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function y1(g1,x,y,w,h,P8,V5)
local l=j7(g1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),P8)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=V5 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=V5 and 12 or 13
l.TextColor3=V5 and e0[6] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function V0(x,y,l0,d0)
local I0=Instance.new("Frame",A2)
I0.Position=u(x,y); I0.Size=u(230,36); I0.BorderSizePixel=0
I0.BackgroundTransparency=1;I0.BackgroundColor3=n2; F0(I0,7)
y1(I0,10,0,l0=="petal" and 88 or 165,36,d0)
if l0=="petal" then
local g5=e1(I0,u(100,6),u(68,24),"config")
g5.TextSize=12
F0(g5,5)
ui.petalConfig=g5
end
if l0 then
local _,C3=T2(I0,u(178,8),u(40,20),false,function(v) f0[l0]=v end)
ui.set[l0]=C3
end
end
V0(12,7,"petal","Nhặt Petal")
y1(A2,36,42,152,20,"↳ Đào cây Petal")
local _,Jd=T2(A2,u(193,44),u(34,17),false,function(v) f0.digBloom=v end)
ui.set.digBloom=Jd
V0(12,70,"precise","Precise Bee")
y1(A2,36,99,148,20,"↳ Chỉ ô cuối")
local _,Kd=T2(A2,u(193,101),u(34,17),false,function(v) f0.preciseLast=v end)
ui.set.preciseLast=Kd
V0(12,118,"bubble","Chạm Bubble")
V0(256,7,"mobs","Giữ khoảng cách quái")
V0(256,49,"red","Né vùng đỏ")
V0(256,91,nil,"")
V0(12,160,nil,"Auto Sprinkler")
local function Pa(l0,x,y,d0,lo,hi)
y1(A2,x+10,y,155,36,d0)
local N1=U5(A2,u(x+160,y+4),u(60,28),"")
N1.BackgroundColor3=e0[4]
local function b6(K0)
local n=tonumber(K0)
if n and n==n then f0[l0]=math.clamp(n,lo,hi) end
N1.Text=tostring(f0[l0])
end
ui.boxes[l0]=b6
b6(f0[l0])
N1.FocusLost:Connect(function() b6(N1.Text) end)
end
Pa("gap",256,91,"Cách quái (stud)",6,36)
Pa("radius",256,133,"Tầm nhặt (stud)",12,150)
V0(256,172,"balloon","Nộp cả Balloon")
ui.live=y1(A2,16,229,264,17,"Chờ Auto Farm",true)
local p7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local Ld,Md,c6=c:ToHSV()
local X3=Ld*360
if c6<=0.22 then return 11 end
if Md<0.16 then return c6>=0.72 and 1 or 10 end
if X3<15 or X3>=345 then return 2 end
if X3<43 then return 3 end
if X3<72 then return 4 end
if X3<158 then return 5 end
if X3<195 then return 6 end
if X3<253 then return 7 end
if X3<292 then return 8 end
return 9
end
local n0=Instance.new("Frame",A2)
n0.Size=UDim2.fromScale(1,1)
n0.BackgroundColor3=e0[1]
n0.BorderSizePixel=0
n0.Active=true
n0.ZIndex=30
n0.Visible=false
local Q8={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local d6={}
local g2=e1(n0,u(16,12),u(320,32),"")
local V2=e1(n0,u(346,12),u(136,32),"Xong")
local Sa=y1(n0,16,184,468,28,"")
local h5=y1(n0,16,219,468,32,"",true)
h5.TextWrapped=true
g2.ZIndex=31;V2.ZIndex=31;Sa.ZIndex=31;h5.ZIndex=31
local i5=e1(n0,u(0,46),UDim2.new(1,0,1,-46),"")
i5.BackgroundTransparency=1
i5.AutoButtonColor=false
i5.ZIndex=32
i5.Visible=false
local l3=Instance.new("Frame",n0)
l3.Position=u(16,47)
l3.Size=u(320,110)
l3.BackgroundColor3=e0[4]
l3.BorderSizePixel=0
l3.ZIndex=33
l3.Visible=false
F0(l3,6)
local W2={}
local function f6(F3)
l3.Visible=F3
i5.Visible=F3
g2.Text="Chế độ: "..Q8[f0.petalMode]..(F3 and "  ▲" or "  ▼")
for i,V0 in ipairs(W2) do
local t4=i==f0.petalMode
V0.Text=(t4 and "   ✓   " or "         ")..Q8[i]
V0.BackgroundColor3=t4 and S3 or n2
end
end
local function G3()
local U0={}
for i,b in ipairs(d6) do
local on=f0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..p7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(U0,p7[i][1]) end
end
f6(false)
Sa.Text=f0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or f0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
h5.Text=#U0>0 and table.concat(U0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(o0)
f0.petalMode=(o0.petalMode==2 or o0.petalMode==3) and o0.petalMode or 1
f0.petalColors={}
if type(o0.petalColors)=="table" then
for i=1,#p7 do
local l0=tostring(i)
if o0.petalColors[l0]==true then f0.petalColors[l0]=true end
end
end
G3()
end
for i,c in ipairs(p7) do
local b=e1(n0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
d6[i]=b
b.Activated:Connect(function()
local k=tostring(i)
f0.petalColors[k]=not f0.petalColors[k] or nil
G3()
end)
end
for i,p0 in ipairs(Q8) do
local V0=e1(l3,u(4,4+(i-1)*35),u(312,32),p0)
V0.ZIndex=34
V0.TextXAlignment=Enum.TextXAlignment.Left
F0(V0,4)
W2[i]=V0
V0.Activated:Connect(function()
f0.petalMode=i
G3()
end)
end
g2.Activated:Connect(function() f6(not l3.Visible) end)
i5.Activated:Connect(function() f6(false) end)
ui.petalConfig.Activated:Connect(function() f6(false);n0.Visible=true end)
V2.Activated:Connect(function() f6(false);n0.Visible=false end)
ui.setPetalFilter({})
end
local q7 = false
local u4             = {}
local j5         = {}
local v4        = {}
local Nd   = 3
local Od = 8
local _, Pd = T2(
A2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(c6)
q7 = c6
if c6 then
table.clear(j5)
table.clear(v4)
end
end
)
do
local Qd = "Petal Wand"
local H3=Instance.new("Frame",I2)
H3.Position=UDim2.new(1,-125,0,10)
H3.Size=UDim2.fromOffset(115,40)
H3.BackgroundColor3=D3.BackgroundColor3
H3.BackgroundTransparency=0.3
H3.BorderSizePixel=0
F0(H3)
local w4=Instance.new("TextLabel",H3)
w4.BackgroundTransparency=1
w4.Size=UDim2.fromOffset(62,22)
w4.Position=UDim2.fromOffset(5,1)
w4.Text="Auto Dig"
w4.Font=Enum.Font.GothamBold
w4.TextSize=12
w4.TextColor3=e0[2]
local p0 = Instance.new("TextLabel", H3)
p0.Size = UDim2.fromOffset(107,15)
p0.Position = UDim2.fromOffset(4,23)
p0.BackgroundTransparency = 1
p0.TextColor3 = e0[2]
p0.TextSize = 11
p0.TextColor3=e0[6]
p0.Text = "phím tắt P"
local function r0(K0)
a0.digStatus = K0
end
local g6, B3
local function h6()
local up = B3
if not up then return true end
local ok = pcall(up)
if ok then B3 = nil end
return ok
end
local function i0()
local f2 = g6
g6 = nil
if f2 and f2 ~= coroutine.running() then pcall(task.cancel, f2) end
if not h6() then warn("Auto Dig: không nhả được input") end
if p0.Parent then r0("Tắt") end
end
local i6
local function m3(o2, Rd)
local s2 = o2.CFrame:PointToObjectSpace(Rd)
local r7 = o2.Size * 0.5
return math.abs(s2.X) <= r7.X and math.abs(s2.Z) <= r7.Z
and s2.Y >= -r7.Y - 3 and s2.Y <= r7.Y + 12
end
local function Sd(X0)
local k0 = X0:FindFirstChild("HumanoidRootPart")
local S2 = workspace:FindFirstChild("FlowerZones")
if not k0 or not S2 then r0("Chờ vùng hoa") return false end
local c0 = k0.Position
if i6 and i6.Parent == S2 and m3(i6, c0) then return true end
i6 = nil
for _, o2 in ipairs(S2:GetChildren()) do
if o2:IsA("BasePart") and m3(o2, c0) then
i6 = o2
return true
end
end
r0("Ngoài ruộng")
return false
end
local function Ta()
if not h6() then error("Input release failed") end
if a0.usingStation then r0("Tạm dừng");return end
local X0 = j0.Character
local Q0 = X0 and X0:FindFirstChildOfClass("Humanoid")
if not Q0 or Q0.Health <= 0 then r0("Chờ hồi sinh") return end
if not Sd(X0) then return end
if t2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or t2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
r0("Tạm dừng")
return
end
local x4 = X0:FindFirstChild(Qd)
if not x4 then r0("Chờ gậy") return end
local Ua = X0:FindFirstChildOfClass("Tool")
if Ua and Ua ~= x4 then r0("Tool khác") return end
if x4:IsA("Tool") then
if not x4.Enabled then r0("Chờ Tool") return end
r0("Tool")
B3 = function() x4:Deactivate() end
x4:Activate()
elseif x4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then r0("Tạm dừng") return end
local c0 = t2:GetMouseLocation()
local pg = j0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, J0 in ipairs(pg:GetGuiObjectsAtPosition(c0.X,c0.Y)) do
if J0.Active or J0:IsA("GuiButton") or J0:IsDescendantOf(C1) then
r0("Trỏ ra ngoài UI")
return
end
end
r0("Petal Click")
if mouse1click then mouse1click() return end
if mouse1press and mouse1release then
B3 = mouse1release
mouse1press()
elseif click then
click()
return
else
B3 = function() w2:SendMouseButtonEvent(c0.X,c0.Y,0,false,game,0) end
w2:SendMouseButtonEvent(c0.X,c0.Y,0,true,game,0)
end
else
r0("Sai loại gậy")
return
end
task.wait(0.05)
if not h6() then error("Input release failed") end
end
local R8,Va=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or R8 or b0<Va then return end
R8=true
Va=b0+math.max(0.15,f0.delay)
task.spawn(function()
local ok=pcall(Ta)
if not ok then h6() end
R8=false
if not a0.digEnabled and a0.scriptEnabled then r0("Tắt") end
end)
end
local function Td(H2)
a0.digEnabled=H2
i0()
if not H2 or not a0.scriptEnabled then return end
r0("Chuẩn bị")
g6 = task.defer(function()
task.wait(0.4)
while g6 == coroutine.running() and a0.scriptEnabled and C1.Parent do
local y4 = os.clock()
local ok = pcall(Ta)
if not ok then
h6()
r0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, f0.delay - (os.clock() - y4)))
end
end
if g6 == coroutine.running() then i0() end
end)
end
r0("Tắt")
a0.stopDig = i0
C1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
i0()
end)
local _,Ud=T2(H3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, Td)
ui.dig=Ud
do
local u=UDim2.fromOffset
local u2=Instance.new("Frame",z2)
u2.Size=u(500,262)
u2.Position=u(500,0)
u2.BackgroundTransparency=1
local function j6(g1,x,y,w,M0,to)
local b=e1(g1,u(x,y),u(w,24),M0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
F0(b,5)
b.Activated:Connect(function()
p4:Create(z2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
j6(A2,286,234,198,"Booster & Dispenser  ›",500)
j6(u2,14,234,92,"‹  Misc",0)
local Wa={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function S8(g1,x,y,l0)
local _,C3=T2(g1,u(x,y),u(36,18),false,function(on)
f0[l0]=on
if not on and l0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[l0]=C3
end
local function V1(y,M0,l0,o1,b1,Xa)
local I0=Instance.new("Frame",u2)
I0.Size=u(468,36);I0.Position=u(14,y)
I0.BackgroundColor3=e0[7]
I0.BorderSizePixel=0;F0(I0,6)
y1(I0,10,0,122,36,M0,true)
local h5=y1(I0,138,0,184,36,"")
h5.TextSize=11
local g5=e1(I0,u(328,6),u(76,24),"config")
F0(g5,5)
S8(I0,420,9,l0)
local n0=Instance.new("Frame",u2)
n0.Size=u(500,260);n0.BackgroundColor3=e0[1]
n0.Active=true;n0.BorderSizePixel=0;n0.Visible=false
y1(n0,15,7,310,26,M0.."  /  Chọn máy",true)
local V2=e1(n0,u(395,7),u(88,26),"Xong")
F0(V2,4)
g5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=n0;n0.Visible=true
end)
V2.Activated:Connect(function() n0.Visible=false end)
for i=o1,b1 do
local s=Wa[i]
local x=(i-o1)<5 and 12 or 260
local T8=40+((i-o1)%5)*35
local k="auto:"..s[1]
y1(n0,x,T8,115,26,s[2]).TextSize=12
local Ya=y1(n0,x+113,T8,81,26,"Chưa rõ")
Ya.TextSize=11
S8(n0,x+194,T8+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=Ya,booster=Xa,master=l0}
end
if Xa then
y1(n0,260,40,195,26,"Farm field được buff",true)
S8(n0,454,44,"followBoost")
local Za=y1(n0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
Za.TextWrapped=true;Za.TextSize=12
end
for j,p0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=e1(n0,u(14+(j-1)*126,222),u(118,28),p0)
F0(b,4)
b.Activated:Connect(function()
for i=o1,b1 do ui.set[ui.stations[i].key](j==1) end
end)
end
n0.ZIndex=40
for _,x in ipairs(n0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,k5=0,0
for i=o1,b1 do
local e=ui.stations[i]
if f0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then k5+=1 end
end
end
h5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,b1-o1+1,k5)
end
end
local Vd=V1(44,"Auto Booster","autoBooster",1,3,true)
local Wd=V1(86,"Auto Dispenser","autoDispenser",4,#Wa,false)
function ui.stationCounts() Vd();Wd() end
ui.stationCounts()
ui.once=e1(u2,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=S3;F0(ui.once,5)
ui.stationInfo=y1(u2,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local O1 = Instance.new("Frame", k3)
O1.Size = UDim2.new(1,0,1,0); O1.BackgroundTransparency = 1; O1.Visible = false
local function s7(I3)
a0.activeTab = I3
U1.Visible    = I3 == "main"
I2.Visible    = I3 == "farm"
z2.Visible    = I3 == "misc"
O1.Visible = I3 == "setting"
g3.BackgroundColor3    = I3 == "main"    and e0[3] or e0[7]
h3.BackgroundColor3    = I3 == "farm"    and e0[3] or e0[7]
i3.BackgroundColor3    = I3 == "misc"    and e0[3] or e0[7]
j3.BackgroundColor3 = I3 == "setting" and e0[3] or e0[7]
end
g3.MouseButton1Click:Connect(function() s7("main") end)
h3.MouseButton1Click:Connect(function() s7("farm") end)
i3.MouseButton1Click:Connect(function() s7("misc") end)
j3.MouseButton1Click:Connect(function() s7("setting") end)
local U8, ab, k6
M0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
U8 = true; ab = i.Position; k6 = A3.Position
end
end)
M0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then U8 = false end
end)
a0.connect(t2.InputChanged,function(i)
if U8 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - ab
A3.Position = UDim2.new(k6.X.Scale, k6.X.Offset+d.X, k6.Y.Scale, k6.Y.Offset+d.Y)
end
end)
local function J3(bb, cb)
bb.Text=cb and "Có mặt" or "Vắng"
bb.BackgroundColor3=cb and Color3.fromRGB(34,78,127) or e0[4]
end
local function V8()
for _, c in ipairs(q4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function Xd()
local w = i7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function t7(l6)
if not l6:IsA("Model") then return nil end
if l6.PrimaryPart then return l6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = l6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(l6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function l5(u0)
local s4=a0.markers[u0]
if s4 then
a0.markers[u0]=nil
s4.ind:Destroy()
end
end
local function Yd(u0,M0,f3)
local W8=a0.markers[u0]
if W8 then
if W8.name.Text~=M0 then W8.name.Text=M0 end
return
end
local u=UDim2.fromOffset
local J2=Instance.new("Frame",C1)
J2.Name="LocateIndicator";J2.Size=u(144,40);J2.AnchorPoint=Vector2.new(0.5,0.5)
J2.Visible=false;J2.BorderSizePixel=0;J2.BackgroundTransparency=0.08
J2.BackgroundColor3=e0[1]
F0(J2,10)
local db=Instance.new("UIStroke",J2)
db.Color=f3;db.Transparency=0.58
local function Y0(x,y,w,h,P8,d2,m5)
local l=Instance.new("TextLabel",J2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=P8;l.TextColor3=m5
l.TextSize=d2;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local j6=Y0(5,8,24,24,"●",16,f3)
j6.TextXAlignment=Enum.TextXAlignment.Center
local d0=Y0(33,3,108,17,M0,12,Color3.new(1,1,1))
local P1=Y0(33,20,108,16,"",11,e0[6])
local m6=Instance.new("UIScale",J2);m6.Scale=0.82
p4:Create(m6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[u0]={ind=J2,arrow=j6,name=d0,distance=P1,updated=0}
end
a0.connect(R2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local eb=workspace.CurrentCamera
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for u0,m in pairs(a0.markers) do
if not u0.Parent then l5(u0);continue end
if not eb or not k0 then m.ind.Visible=false;continue end
local pt,n5=eb:WorldToScreenPoint(u0.Position)
local d2=C1.AbsoluteSize
local cx,cy=d2.X/2,d2.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not n5 then
if dx==0 and dy==0 then dy=1 end
local gb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/gb,dy/gb
else dy-=36 end
local q0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(q0,1-math.exp(-24*dt)) or q0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=n5 and "●" or "➤"
m.arrow.Rotation=n5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(u0.Position-k0.Position).Magnitude)
end
end
end)
local function Zd()
for _, c in ipairs(q4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function hb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function ae()
if not a0.scriptEnabled then return end
J3(Y5, Y4:FindFirstChild("WaitingThorn") ~= nil or V8())
J3(O8, Xd())
local p1 = 0
for _, c in ipairs(S5:GetChildren()) do if c.Name == "HiddenStickerPart" then p1 += 1 end end
J3(n7, p1 > 0)
if p1 > 0 then n7.Text = tostring(p1) end
end
ae()
local function X8()
local p1 = 0
for _, c in ipairs(S5:GetChildren()) do if c.Name == "HiddenStickerPart" then p1 += 1 end end
n7.Text = p1 > 0 and tostring(p1) or "0"
n7.BackgroundColor3=p1>0 and Color3.fromRGB(34,78,127) or e0[4]
end
X8()
a0.connect(S5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then X8() end end)
a0.connect(S5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then X8(); l5(c) end end)
a0.connect(Y4.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then J3(Y5,true) end end)
a0.connect(Y4.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then l5(c); J3(Y5,V8()) end end)
a0.connect(q4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not Y4:FindFirstChild("WaitingThorn") then J3(Y5,true) end
if string.find(ln,"windy") then hb() end
end
end)
a0.connect(q4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = t7(c); if bp then l5(bp) end
J3(Y5, Y4:FindFirstChild("WaitingThorn") ~= nil or V8())
end
if string.find(ln,"windy") then hb() end
end
end)
a0.connect(i7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then J3(O8,true) end end)
a0.connect(i7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then l5(c); J3(O8,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(Q5.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function Y8(O0)
local o5=a0.decals[O0]
if o5 and o5.part.Parent==O0 and o5.part.Name=="FrontDecal" and o5.part.Texture==o5.raw then return o5.id end
local f=O0:FindFirstChild("FrontDecal") or O0:FindFirstChild("BackDecal")
if not f then return nil end
local id=i1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[O0]={part=f,raw=f.Texture,id=id} end
return id
end
local function be(on)
if on then
p2.Text = "True"; p2.BackgroundColor3 = Color3.fromRGB(34,78,127); p2.TextColor3=Color3.fromRGB(107,232,177)
d5.Text = "⏹ Tắt Auto Farm"; d5.BackgroundColor3 = e0[3]
else
p2.Text = "False"; p2.BackgroundColor3 = e0[1]; p2.TextColor3=Color3.fromRGB(255,141,151)
d5.Text = "▶ Bật Auto Farm"; d5.BackgroundColor3 = e0[4]
m0(z0,"Mục tiêu: --")
end
end
local ce = 2.5
local i2 = false
local ib = 6
local u7 = Vector3.new(0, -100000, 0)
local function Z8()
if C8.Value > 0 and T5.Value >= C8.Value then
i2 = true
elseif T5.Value <= 0 then
i2 = false
end
end
a0.connect(T5:GetPropertyChangedSignal("Value"),Z8)
a0.connect(C8:GetPropertyChangedSignal("Value"),Z8)
Z8()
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
local g0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, a1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, a1["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, a1["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, a1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local jb = {
["Sunflower Field -> Dandelion Field"]  = g0[1],
["Sunflower Field -> Mushroom Field"]   = g0[1],
["Dandelion Field -> Mushroom Field"]   = g0[2],
["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Sunflower Field -> Spider Field"]        = g0[3],
["Sunflower Field -> Bamboo Field"]        = g0[3],
["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, a1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, a1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Spider Field -> Bamboo Field"]           = g0[2],
["Spider Field -> Pineapple Patch"]        = { a1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, a1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
local kb = {
["Sunflower Field"]   = { WP.cong_1_sunflower },
["Dandelion Field"]   = g0[17],
["Mushroom Field"]    = g0[17],
["Clover Field"]      = { WP.gan_spawn_chung, a1["Dandelion Field"].pos },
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
local function de(lb, mb, n6)
local nb  = 1
local a9 = math.huge
for i, c0 in ipairs(lb) do
local d = (c0 - mb).Magnitude
if d < a9 then
a9 = d
nb  = i
end
end
local ee = (mb - n6).Magnitude
if ee < a9 then
return #lb + 1
end
return nb
end
local function b9(R0,c0,q0,o6)
if not R0 or #R0==0 then return {} end
if o6 then
local z4={}
for i=#R0,1,-1 do z4[#z4+1]=R0[i] end
R0=z4
end
local n3={}
for i=de(R0,c0,q0 or c0),#R0 do
if (R0[i]-c0).Magnitude>ib then n3[#n3+1]=R0[i] end
end
return n3
end
local function fe(a,b,c0)
local R0=jb[a.." -> "..b]
local z4=not R0 and jb[b.." -> "..a]
if not R0 and not z4 then return nil end
return b9(R0 or z4,c0,a1[b] and a1[b].pos,z4)
end
local function ge(d0,c0)
return b9(kb[d0],c0,a1[d0] and a1[d0].pos)
end
local function he(d0,c0)
local B2=j0:FindFirstChild("SpawnPos")
return b9(kb[d0],c0,B2 and B2.Value.Position,true)
end
local v1=0
local function D1(h,r,E0,i0,p6,c9,v7,ie,je)
local C2=v1
local j1=1
local function p5()
return C2~=v1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (i0 and i0())
end
local function w7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function ob(q1,R0)
local w1,r1=1,false
local A4
if R0 then
A4=R0.Blocked:Connect(function(i) if i>=w1 then r1=true end end)
end
local function s1()
local x7
local K3=r.Position
local B4=K3
local function pb(b0)
local d9=a0.jumpOrigin
local p=r.Position
if d9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (d9.X-p.X)^2+(d9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(q1) do
w1=i
local q=wp.Position
local b1=i==#q1
local qb=wp.Action==Enum.PathWaypointAction.Jump
local C0,f1,q5=math.huge,os.clock(),0
local o3,f9=0,0
local y7=qb
local r5
local x0=q-r.Position
local q6=q1[i-1] and q1[i-1].Position or je or B4
local g9=q1[i+1] and q1[i+1].Position or ie
local rb=false
local Y3=q-q6
local C4=math.sqrt(Y3.X^2+Y3.Z^2)
if g9 and C4>0.5 and not qb and not v7 then
local z1=g9-q
local ke=Y3.X*z1.X+Y3.Z*z1.Z
rb=ke>0.96*C4*math.sqrt(z1.X^2+z1.Z^2) and math.abs(z1.Y)<6
end
while true do
if p5() or r1 then return false end
if w7(E0,p6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
x7=x7 or b0
if b0-x7>1.5 then return false end
R2.PreSimulation:Wait()
continue
elseif x7 then
return false
end
local c0=r.Position
local S0=q-c0
local d=math.sqrt(S0.X*S0.X+S0.Z*S0.Z)
local D2=h.FloorMaterial==Enum.Material.Air
local s5=b1 and p6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if rb and (D2 or math.abs(S0.Y)<5.5) and S0.Y<=3 then
local sb=-(Y3.X*S0.X+Y3.Z*S0.Z)/C4
local le=math.abs(Y3.X*S0.Z-Y3.Z*S0.X)/C4
if sb>=0 and sb<24 and le<=4 then
h:MoveTo(g9)
if b1 then return true end
break
end
end
local z7=false
do
local dx,dz=c0.X-K3.X,c0.Z-K3.Z
local t=math.clamp(((q.X-K3.X)*dx+(q.Z-K3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-K3.X-t*dx,q.Z-K3.Z-t*dz
z7=x*x+z*z<=s5*s5 and (math.abs(S0.Y)<=5.5 or (D2 and S0.Y<0))
end
local D4=x0.X*S0.X+x0.Z*S0.Z<=0
if b1 and D2 and (r5 or z7 or d<=s5 or (D4 and d<=s5+3)) then
r5=r5 or b0
if b0-r5>2 then return false end
h:Move(Vector3.zero,false)
K3=c0
R2.PreSimulation:Wait()
continue
end
if b1 and (r5 or (z7 and D4)) then
if math.abs(S0.Y)<=5.5 and d<=s5+(v7 and 1.5 or 2) then return true end
r5=nil
end
if (not b1 and z7) or w7(q,s5) then
if y7 and not D2 and not b1 then
h:MoveTo(q1[i+1].Position)
pb(b0)
end
break
end
if D2 then
o3,f9=0,0
elseif d<C0-0.45 then
C0,f1,q5=d,b0,0
elseif b0-f1>1.45 then
return false
elseif (q5==0 and b0-f1>0.32) or (q5==1 and b0-f1>0.88) then
o3,f9=(v7 or q5==0) and 0 or j1*0.6,b0+0.25
j1=-j1
q5+=1
y7=q5==1
end
if b0>=f9 then o3=0 end
local x,z=S0.X,S0.Z
if d<0.5 then
local tb=q1[i+1] and q1[i+1].Position or E0
x,z=tb.X-c0.X,tb.Z-c0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local t5=math.max(0.001,math.sqrt((x*x+z*z)*(1+o3*o3)))
local E4=Vector3.new((x-z*o3)/t5,0,(z+x*o3)/t5)
h:MoveTo((v7 or b1 or D2) and o3==0 and d>=0.5 and q or c0+E4*math.clamp(d,8,20))
if y7 and not D2 then
pb(b0)
y7=false
end
K3=c0
R2.PreSimulation:Wait()
end
end
if w7(E0,p6) then h:MoveTo(E0);return true end
return false
end
local ok,n3=pcall(s1)
if (not ok or not n3) and r.Parent and h.Health>0 and C2==v1 and j0.Character==r.Parent then h:Move(Vector3.zero,false) end
if A4 then A4:Disconnect() end
if not ok then warn("BeeField travel",n3) end
return ok and n3
end
if p5() then return false end
if w7(E0,p6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not c9 then
for u5=1,3 do
if p5() then return false end
local R0
local ok,q1=pcall(function()
R0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=u5==1 and 8 or 5
})
R0:ComputeAsync(r.Position,E0)
if R0.Status==Enum.PathStatus.Success then return R0:GetWaypoints() end
end)
local ub=false
if ok and q1 and #q1>0 and not p5() then
if (q1[#q1].Position-E0).Magnitude>p6 then table.insert(q1,{Position=E0}) end
ub=ob(q1,R0)
end
if R0 then R0:Destroy() end
if ub then return true end
if p5() then return false end
if not ok or not q1 or #q1==0 then break end
end
end
if p5() then return false end
return ob({{Position=E0}},nil)
end
local function h9(h,r,E0,i0)
return D1(h,r,E0,i0,4,false)
end
function a0.climbStump(h,r,i0)
local function E1(q,R3,i9)
if i0() then return false end
m0(z0,"Stump Field • "..R3)
return D1(h,r,q,i0,2.4,not i9,true)
end
local function r6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function s6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if r6(p)==0 then
if not E1(WP.chan_cau_thang_10,"Chân dốc",true) then
if i0() or r6(r.Position)==0 then return false end
end
p=r.Position
end
if r6(p)==1 then
if not E1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (r6(p)==2 and p.X<218 and p.Z>42) then
if not E1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if r6(p)~=2 then return false end
if not E1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for u5=1,2 do
if i0() then return false end
if s6() then return true end
if i0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,d0,E0,K2)
local A7=d0=="Pepper Patch"
local t6=Vector3.new(-365.53,97.8,485.64)
if not A7 and d0~="Coconut Field" then return false end
local C2=v1
local function i0()
return v1~=C2 or K2() or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0
end
local function E1(x,y,z,p0)
if i0() then return false end
m0(z0,d0.." • "..p0)
return D1(h,r,Vector3.new(x,y,z),i0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=v1 or p.Y<76 then a0.middleRoot=nil end
if A7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,v1
end
local function me()
local j9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function vb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local o1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local c0=r.Position
if c0.Y>=43 and c0.Z>=343 and c0.Z<=374 and c0.X< -325 and c0.X> -396 then o1=4
elseif c0.Y>=30 and c0.Z>=336 and c0.Z<=366 and c0.X< -306 and c0.X> -357 then o1=3
elseif c0.Y>=15 and c0.Z>=294 and c0.Z<=336 and c0.X< -270 and c0.X> -319 then o1=2 end
for i=o1,#j9 do
local q=j9[i]
if i0() then return false end
m0(z0,d0.." • Bậc đá "..i.."/4")
if not vb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local B7=Vector3.new(-272,5,318)
if not E1(B7.X,B7.Y,B7.Z,"Chân đá") and (i0() or (r.Position-B7).Magnitude>9) then return false end
m0(z0,d0.." • Bậc đá 1/4")
end
local h1,Z3=os.clock(),-math.huge
local C0,wb=math.huge,h1
while not vb(q) do
if i0() then return false end
local b0=os.clock()
if b0-h1>5 or (i>1 and r.Position.Y<j9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local S0=q-r.Position
local P1=math.sqrt(S0.X^2+S0.Z^2)
h:MoveTo(q)
if P1<C0-0.5 then C0,wb=P1,b0 end
local xb=b0-wb>=0.35
local V2=P1<22 or (i==1 and P1<=28)
if S0.Y>3 and (V2 or (xb and P1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-Z3>0.32 then
Z3=b0
h.Jump=true
if xb then
m0(z0,d0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
R2.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not me() or i0() then return false end
p=r.Position
end
local function ne()
if not E1(-328,50,398,"Đến khe đá") or i0() then return false end
m0(z0,d0.." • Nhảy khe đá")
local yb=Vector3.new(-339,81.5,455)
local zb=Vector3.new(0,0,1)
local l0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function Ab()
if not i0() then h:Move(zb,false) end
end
local oe=pcall(function()
R2:BindToRenderStep(l0,Enum.RenderPriority.Input.Value+1,Ab)
end)
local ok,v2=pcall(function()
local h1=os.clock()
local Z3=h1-1
local Bb,f1,Cb=r.Position.Y,h1,r.Position.Z
while not i0() do
local b0,c0=os.clock(),r.Position
local L3=h.FloorMaterial~=Enum.Material.Air
if L3 and c0.Z>=445 and c0.Y>=77 and c0.X< -318 and c0.X> -373 then return true end
if c0.Y>Bb+1 then Bb,f1=c0.Y,b0 end
if c0.Z>Cb+0.8 then Cb,f1=c0.Z,b0 end
if b0-h1>9 or b0-f1>3.2 or c0.Y<40 or c0.Z>465 then break end
local x=-326.7-math.clamp((c0.Y-50)/27,0,1)*0.9
if c0.Y>=80 or c0.Z>420 then x=-323 end
local dx=math.clamp((x-c0.X)*0.5,-0.85,0.85)
if c0.Z>=425 then
dx=math.clamp((yb.X-c0.X)/math.max(5,yb.Z-c0.Z),-0.85,0.85)
elseif b0-f1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-f1)*7),-0.95,0.95)
end
zb=Vector3.new(dx,0,1).Unit
Ab()
if L3 and c0.Z>=403 and c0.Z<432 and b0-Z3>=0.23 then
Z3=b0
h.Jump=true
end
R2.PreSimulation:Wait()
end
return false
end)
if oe then R2:UnbindFromRenderStep(l0) end
if not ok then warn("BeeField gap",v2) end
if not i0() then h:Move(Vector3.zero,false) end
return ok and v2
end
local u6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
u6=ne()
if i0() then return false end
p=r.Position
if not u6 then a0.gapRetry=os.clock()+20 end
end
if u6 and A7 then a0.middleRoot,a0.middleTrip=r,v1 end
local Db=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not u6 and not Db and (p.Y<64 or p.Z<385) then
if not E1(-368,50,385,"Cổng 35") then return false end
if not E1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Db then
if not E1(-423,50,405,"Chân bậc phải") then return false end
end
local function Eb(x,y,z,p0)
m0(z0,d0.." • "..p0)
local q0=Vector3.new(x,y,z)
local h1,Z3=os.clock(),-math.huge
while not i0() do
local b0=os.clock()
local S0=q0-r.Position
local M3=h.FloorMaterial~=Enum.Material.Air
if M3 and math.abs(S0.Y)<3 and S0.X^2+S0.Z^2<=12 then return true end
if b0-h1>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(q0)
if M3 and S0.Y>3 and b0-Z3>=0.3 then
Z3=b0
h.Jump=true
end
R2.PreSimulation:Wait()
end
return false
end
if not Eb(-427,59.6,419,"Bậc phải") then return false end
if not Eb(-425,71.5,435,"Bậc đầu") then return false end
if not E1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if A7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not E1(-315,71.5,512,"Mép Coconut") then return false end
if not E1(-383,71.5,455,"Chân bậc") then return false end
if not E1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,v1
end
if a0.middleRoot==r then
if (r.Position-t6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not E1(t6.X,t6.Y,t6.Z,"Spirit Bear") then return false end
end
if i0() or h.FloorMaterial==Enum.Material.Air or (r.Position-t6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not E1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not E1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not u6 then
if p.Y>90 and not E1(-385,97.5,483,"Spirit Bear") then return false end
if not E1(-381,71.5,453,"Xuống Coconut") then return false end
if not E1(-332,81.5,452,"Mép bậc") then return false end
end
if i0() then return false end
m0(z0,"→ "..d0)
return D1(h,r,E0,i0,4,false)
end
local function k9(h,r,q1,E0,p0,K2,pe)
local C2=v1
local function i0()
return C2~=v1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (K2 and K2())
end
m0(z0,p0)
if pe and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,i0) then
if not i0() then task.wait(0.45) end
return false
end
q1={WP.cong_10}
end
if D1(h,r,E0,i0,4,false) then return true end
if i0() then return false end
m0(z0,p0.." • Đổi tuyến")
local qe=r.Position
for i,p in ipairs(q1 or {}) do
if i0() then return false end
if (r.Position-E0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=ib then continue end
if not D1(h,r,p,i0,4,true,false,q1[i+1] or E0,q1[i-1] or qe) and not D1(h,r,p,i0,4,false) then break end
end
if i0() then return false end
local C7=D1(h,r,E0,i0,4,false)
if not C7 and not i0() then task.wait(0.4) end
return C7
end
function a0.field()
if a0.autoQuest then return a0.questField or J1[1] end
local b=a0.boost
if b and f0.followBoost and b.base==J1[1] and b.untilTime>os.clock() then return b.name end
return J1[1]
end
local function Fb()
local d0=a0.field()
return d0,a1[d0]
end
local function v5()
w2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
w2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function re(W1, l9)
W1    = W1    or 3
l9 = l9 or 0.3
for i = 1, W1 do
v5()
task.wait(l9)
end
end
local function Gb(Q0, s0)
local B2 = j0:FindFirstChild("SpawnPos")
if not B2 then return end
if (B2.Value.Position - u7).Magnitude > 0.1 then return end
local se = workspace:WaitForChild("HivePlatforms")
for _, a4 in ipairs(se:GetChildren()) do
if not a0.autoFarm then return end
local F4 = a4:FindFirstChild("PlayerRef")
if F4 and F4.Value == j0.Name then
local v6 = a4:FindFirstChild("Platform")
if v6 then h9(Q0, s0, v6.Position, nil) end
return
end
if F4 and F4.Value ~= nil and F4.Value ~= "" then continue end
local v6 = a4:FindFirstChild("Platform")
if not v6 then continue end
if not h9(Q0, s0, v6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
re(1, 0.3)
if (B2.Value.Position - u7).Magnitude > 0.1 then
print("✅ Claimed:", a4.Name); return
end
if F4 and F4.Value == j0.Name then
print("✅ Claimed (ref):", a4.Name); return
end
end
end
local function m9(J0)
if J0:IsA("BasePart") then return J0.Position end
if J0:IsA("Model") then
if J0.PrimaryPart then return J0.PrimaryPart.Position end
local bp = J0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, te = pcall(function() return J0:GetPivot().Position end)
return ok and te or nil
end
return nil
end
local function Hb(J0)
local b4 = J0:FindFirstChild("Owner") or J0:FindFirstChild("Player")
if b4 then
if b4:IsA("ObjectValue") then return b4.Value == j0 end
if b4:IsA("StringValue") then return b4.Value == j0.Name end
if b4:IsA("IntValue") or b4:IsA("NumberValue") then return b4.Value == j0.UserId end
end
local n9 = J0:GetAttribute("Owner") or J0:GetAttribute("UserId")
if n9 ~= nil then
return n9 == j0.Name or n9 == j0.UserId
end
return nil
end
local function ue(d1, H0)
local G4 = workspace:FindFirstChild("Gadgets")
if not G4 then return false end
local w6 = u4[H0]
if w6 then
for i = #w6, 1, -1 do
local D7 = w6[i]
if not D7 or not D7.Parent or D7.Parent ~= G4 then
table.remove(w6, i)
else
local c0 = m9(D7)
if c0 and b2(c0, d1) then
return true
end
end
end
if #w6 == 0 then u4[H0] = nil end
end
for _, s in ipairs(G4:GetChildren()) do
if Hb(s) == true then
local c0 = m9(s)
if c0 and b2(c0, d1) then
u4[H0] = u4[H0] or {}
if not table.find(u4[H0], s) then
table.insert(u4[H0], s)
end
return true
end
end
end
return false
end
local function ve(Q0, s0, d1, H0)
if not q7 then return end
if ue(d1, H0) then
v4[H0] = 0
j5[H0]  = nil
return
end
if (v4[H0] or 0) >= Nd then return end
local Ib = j5[H0]
if Ib and os.clock() < Ib then return end
local G4 = workspace:FindFirstChild("Gadgets")
if not G4 then return end
local E2 = d1.pos
if (s0.Position - E2).Magnitude > 8 then
local C7 = h9(Q0, s0, E2, function()
return not a0.autoFarm or not q7 or a0.field()~=H0 or i2 or Q0.Health <= 0
end)
if not C7 then return end
end
local N3 = {}
for _, J0 in ipairs(G4:GetChildren()) do
N3[J0] = true
end
w2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
w2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local E7 = {}
local y3 = os.clock() + 1.0
while os.clock() < y3 do
task.wait(0.1)
if not s0 or not s0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(Q0,s0) then break end
for _, J0 in ipairs(G4:GetChildren()) do
if not N3[J0] and Hb(J0) ~= false then
local c0 = m9(J0)
if c0 and b2(c0, d1) and (c0 - s0.Position).Magnitude <= 18 then
table.insert(E7, J0)
end
end
end
if #E7 > 0 then break end
end
if #E7 > 0 then
u4[H0]      = E7
v4[H0] = 0
j5[H0]  = nil
else
v4[H0] = (v4[H0] or 0) + 1
j5[H0]  = os.clock() + Od
end
end
local w5      = {}
local F7 = true
local Jb = nil
for _,t in ipairs(T3) do if not i1.extra[t.id] then h7[t.id]=t.name end end
local x5 = B8
local c4={}
do
local F2=setmetatable({},{__mode="k"})
local we={10,45,math.huge}
local function s4(t)
local a=F2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or Y8(t)~=a.id then
F2[t]=nil
return nil
end
end
return a
end
function c4.allowed(t,b0)
if not t or t.Parent~=x5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=s4(t)
if a and b0<a.untilTime then return false end
local o9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if o9 and o9:IsA("Decal") then
if o9.Transparency>=0.99 then
local o6=t:FindFirstChild("BackDecal")
if not o6 or not o6:IsA("Decal") or o6.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function c4.mark(t,d4)
if t.Parent~=x5 then return end
local a=s4(t) or {id=Y8(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=d4 and math.huge or os.clock()+we[math.min(a.tries,3)]
F2[t]=a
end
function c4.remove(t) F2[t]=nil end
end
local function xe()
table.clear(w5)
local H0 = a0.field()
if not H0 then return end
local d1 = a1[H0]
if not d1 then return end
for _, O0 in ipairs(x5:GetChildren()) do
if O0.Name == "C" and O0:IsA("BasePart") and b2(O0.Position, d1) then
w5[O0] = true
end
end
F7 = false
end
a0.connect(x5.ChildAdded,function(O0)
if O0.Name ~= "C" or not O0:IsA("BasePart") then return end
local H0 = a0.field()
if not H0 then return end
local d1 = a1[H0]
if d1 and b2(O0.Position, d1) then
w5[O0] = true
end
end)
a0.connect(x5.ChildRemoved,function(O0)
w5[O0] = nil
a0.decals[O0]=nil
c4.remove(O0)
end)
local A0={}
R3="Misc"
local function ye()
local y5,r1,H4={}, {}, {}
local x6,Kb={},{}
local p9=Ba
local P0,f1,C0,Lb,e4,y6,p1,Mb=nil,0,math.huge,0,nil,{},0,0
local G7=0
local function A1(p) return Vector3.new(p.X,0,p.Z) end
local function t1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local z5,f4,I4={},{},{}
local H7=setmetatable({},{__mode="k"})
local p3=setmetatable({},{__mode="k"})
local L0,X2
local function I7(p,b0,k1)
for _,b in ipairs(f4) do
if k1 and b.plant==k1 then return b end
end
local b={p=p,t=b0,plant=k1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(f4,b)
return b
end
local function ze(x,p,b0)
if p3[x] then return p3[x] end
local j2,Q1=nil,math.huge
for k1,E2 in pairs(I4) do
local d=t1(p,E2)
if d<12 and d<Q1 and math.abs(E2.Y-p.Y)<40 then
j2,Q1=k1,d
end
end
if j2 then p3[x]=I7(I4[j2],b0,j2);return p3[x] end
for _,b in ipairs(f4) do
local d=t1(p,b.p)
if math.abs((z5[x] or b0)-b.t)<1.4 and d<Q1 and d<(b.plant and 40 or 22) then
j2,Q1=b,d
end
end
p3[x]=j2 or I7(p,b0,nil)
return p3[x]
end
local z6=setmetatable({},{__mode="k"})
local Nb=0
local function Ae(b0)
for x,E3 in pairs(z6) do
local B4=E3.origin
if not x.Parent then
z6[x]=nil
elseif not x:IsDescendantOf(E3.plant) or t1(x.Position,B4)>3.5
or x.Position.Y-B4.Y>3.5 then
y5[x]="petal"
z5[x]=b0
z6[x]=nil
p3[x]=I7(E3.center,b0,E3.plant)
end
end
end
local function Be(b0)
if b0<Nb then return end
Nb=b0+0.10
Ae(b0)
for i=#f4,1,-1 do
if b0-f4[i].t>12 then table.remove(f4,i) end
end
local g4=workspace:FindFirstChild("Happenings")
local V1=g4 and g4:FindFirstChild("PoppablePlants")
if not V1 then return end
for _,k1 in ipairs(V1:GetChildren()) do
if k1.Name=="Bloom" then
local E2=k1:FindFirstChild("Pistil") or k1:FindFirstChild("Stem")
if E2 and E2:IsA("BasePart") then
I4[k1]=E2.Position
for _,u0 in ipairs(k1:GetDescendants()) do
if u0.Name=="Petal" and u0:IsA("BasePart") and not z6[u0] and not y5[u0] then
z6[u0]={origin=u0.Position,center=E2.Position,plant=k1}
end
end
end
end
end
for k1,p in pairs(I4) do
if k1.Parent~=V1 or not (k1:FindFirstChild("Pistil") or k1:FindFirstChild("Stem")) then
I7(p,b0,k1)
I4[k1]=nil
end
end
end
local function Ce(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(x5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(p9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local J7=setmetatable({},{__mode="k"})
local Ob={}
local De={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function Pb(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local v0=x
local J4=false
for _=1,4 do
if not v0 or v0==p9 or v0==workspace or v0.Name=="Crosshairs" then break end
for _,l0 in ipairs(De) do
local K0=v0:GetAttribute(l0)
local K4=v0:FindFirstChild(l0)
if K4 and K4:IsA("ValueBase") then
local v=K4.Value
if v==nil or not (v==j0 or v==j0.Character or v==j0.Name or tonumber(v)==j0.UserId) then return false end
J4=true
end
if K0~=nil then
if K0~=j0.Name and tonumber(K0)~=j0.UserId then return false end
J4=true
end
end
if J4 then return true end
v0=v0.Parent
end
return true
end
local function Qb(x)
if J7[x] then return end
local b0=os.clock()
local h0=Z4(x) or "_"
local V1=Ob[h0]
local w1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if w1~=1 and w1~=2 and w1~=3 then w1=nil end
if not V1 or b0-V1.time>1.5 or V1.n>=3 or (w1 and V1.used[w1]) then
V1={time=b0,n=0,used={}}
Ob[h0]=V1
end
if not w1 then
w1=1
while V1.used[w1] do w1+=1 end
end
V1.used[w1]=true
V1.n+=1
J7[x]={index=w1,group=V1}
end
local function h4(x)
local k=Ce(x)
if k=="effect" then x6[x]=true
elseif k then
if k=="precise" and Pb(x) then Qb(x) end
y5[x]=k;z5[x]=os.clock()
end
end
local function K7(x)
Kb[x]=nil;x6[x]=nil;y5[x]=nil;r1[x]=nil;y6[x]=nil;z5[x]=nil;J7[x]=nil
end
local L2={}
local function A5(k0)
if not k0 then return end
table.insert(L2,k0.DescendantAdded:Connect(h4))
table.insert(L2,k0.DescendantRemoving:Connect(K7))
for _,x in ipairs(k0:GetDescendants()) do h4(x) end
end
A5(p9)
for _,d0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
A5(workspace:FindFirstChild(d0))
end
local g4=workspace:FindFirstChild("Happenings")
if g4 then
local function Rb(x)
if not x:IsA("BasePart") then return end
local g1=x.Parent
while g1 and g1~=g4 do
if g1.Name=="Bloom" then return end
g1=g1.Parent
end
h4(x)
end
table.insert(L2,g4.DescendantAdded:Connect(Rb))
table.insert(L2,g4.DescendantRemoving:Connect(K7))
for _,x in ipairs(g4:GetDescendants()) do Rb(x) end
end
table.insert(L2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then A5(x)
elseif x:IsA("BasePart") then h4(x) end
end))
table.insert(L2,workspace.ChildRemoved:Connect(K7))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then h4(x) end end
C1.Destroying:Connect(function()
for _,c in ipairs(L2) do c:Disconnect() end
table.clear(y5);table.clear(x6);table.clear(Kb);table.clear(r1);table.clear(z5);table.clear(I4);table.clear(f4)
end)
local function Sb(p,r)
table.insert(H4,{p=A1(p),r=r})
end
local function Ee(c0,b0)
if b0<G7 then return end
G7=b0+0.075
table.clear(H4)
if f0.mobs then
for _,m in ipairs(q4:GetChildren()) do
local u0=m:IsA("BasePart") and m or t7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if u0 and (not h or h.Health>0) and math.abs(u0.Position.Y-c0.Y)<20 and t1(u0.Position,c0)<170 then
Sb(u0.Position,f0.gap+1.5)
end
end
end
if f0.red then
for x in pairs(x6) do
if not x.Parent then x6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-c0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local Tb=math.max(s.X,s.Z)
if Tb<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local L4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if L4<=3 then
Sb(x.Position,Tb/2+2.5)
end
end
end
end
local function A6(p)
local v=math.huge
for _,h in ipairs(H4) do v=math.min(v,t1(p,h.p)-h.r) end
return v
end
local function i4(a,b)
if #H4==0 then return true end
local v=A1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(H4) do
local t=math.clamp(A1(h.p-a):Dot(v)/d,0,1)
if t1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function m3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and b2(p,f)
end
local function go(h,p,b0)
if not e4 or t1(e4,p)>0.8 or b0-Lb>0.32 then
h:MoveTo(p); Lb=b0; e4=p
end
end
function A0.escape(h,k0,f)
local b0,c0=os.clock(),k0.Position
Ee(c0,b0)
if A6(c0)>=0 then return false end
local F1,Q1=c0,A6(c0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=c0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if m3(p,f) then
local m=math.min(4,A6(p))-r*0.06
if m>Q1 and A6(c0:Lerp(p,0.5))>=A6(c0)-0.1 then F1,Q1=p,m end
end
end
if Q1>1 then break end
end
P0=nil; go(h,F1,b0)
m0(z0,"Né nguy hiểm")
m0(ui.live,"Đang né  ·  "..#H4.." vùng")
return true
end
local B1,q9
local function Ub()
B1=nil
L0=nil;X2=nil;P0=nil;e4=nil;G7=0
table.clear(r1);table.clear(y6);p1=0
end
A0.reset=Ub
a0.avoidDuringMove=function(h,r)
if not f0.mobs and not f0.red then return false end
local _,h0=Z4(r)
return A0.escape(h,r,h0)
end
function A0.tokenTurn()
if X2 then X2=nil end
end
function A0.safe(c0,p)
return not (f0.mobs or f0.red) or i4(c0,p)
end
local j4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function Fe(x,p,c0,M3,b0)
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
local L4=p.Y-M3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local G2=A1(c0-a.player)
local s2=A1(a.landing-a.player)
local r9=G2:Dot(G2)
if r9>0.0001 and r9<400 then
local u=math.clamp(s2:Dot(G2)/r9,0,1)
if (s2-G2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local Ge=math.clamp(L4/math.max(12,-a.v.Y),0,0.42)
local B6=A1(a.v)*Ge
if B6.Magnitude>9 then B6=B6*(9/B6.Magnitude) end
return Vector3.new(p.X,c0.Y,p.Z)+B6,a.v.Y
end
local Vb
local function He(f)
local B5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if B5 and a0.questField==B5.field and f==a1[B5.field] then
return true,B5.mode,B5.colors,B5.key
end
return f0.petal,f0.petalMode,f0.petalColors,nil
end
function A0.step(h,r,f,Ie)
local C6,g2,q3,s9=He(f)
if s9~=Vb then
L0=nil;X2=nil;G7=0;Vb=s9
end
A0.preferred=nil
if not (f0.mobs or f0.red or C6 or f0.precise or f0.bubble) then
if P0 or L0 then Ub() end
return false
end
local c0,b0=r.Position,os.clock()
local t9=q9 or b0
local q6=B1 and b0-q9<0.25 and t1(c0,B1)<20 and B1 or c0
B1,q9=c0,b0
local G2=A1(c0-q6)
local function Je(p,x)
local h1=math.clamp(((z5[x] or t9)-t9)/math.max(0.001,b0-t9),0,1)
local t=math.clamp(A1(p-q6):Dot(G2)/math.max(0.001,G2:Dot(G2)),h1,1)
return t1(q6+G2*t,p)<1.75
end
local function D4(q,M4,Wb)
local z3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local G1=q+M4*z3
if m3(G1,f) and i4(c0,G1) and (not Wb or Wb(c0,G1)) then return G1 end
z3*=0.5
end
return q
end
if C6 then Be(b0) else L0=nil;X2=nil end
if (f0.mobs or f0.red) and A0.escape(h,r,f) then return true end
if not (f0.mobs or f0.red) then table.clear(H4) end
if not f0.precise and not C6 and not f0.bubble then return false end
if p1>0 and b0-Mb>5 then table.clear(y6);p1=0 end
if X2 and b0-X2>1.2 then X2=nil end
local D6,F1,x1,C5=math.huge
local k2,q0=0,nil
local E6,F6=nil,math.huge
local L7,M7=nil,math.huge
local u9=false
local G6={}
for x,k in pairs(y5) do
if not x.Parent then K7(x);continue end
if k=="petal" then
if not C6 or X2 or x.Transparency>=0.99 then continue end
local p=x.Position
local M3=f and f.pos.Y or c0.Y-3
if p.Y<M3-5 or p.Y>M3+85 or not m3(Vector3.new(p.X,M3,p.Z),f) then continue end
local t4=g2~=1 and q3[tostring(ui.petalColor(x.Color))]
if g2==3 and not t4 then continue end
local b=ze(x,p,b0)
if L0 and b~=L0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=Fe(x,p,c0,M3,b0)
if not q then continue end
if not m3(q,f) then q=Vector3.new(p.X,c0.Y,p.Z) end
local Z0=H7[x]
if Z0.axis then
local N7=A1(Z0.point-c0)
if N7:Dot(Z0.axis)<=0 or b0>=Z0.deadline then
Z0.done=true
continue
end
if Z0.refine and b0>Z0.started+0.015 then
Z0.refine=false
local O7=A1(q-c0)
if b0-Z0.started<0.18 and N7.Magnitude>3.5
and O7:Dot(Z0.axis)>0.7*O7.Magnitude and i4(c0,q) then
Z0.point=q
Z0.axis=O7*(1/math.max(0.001,O7.Magnitude))
end
end
q=Z0.point
end
if t1(c0,q)<=2.2 then
Z0.done=true
continue
end
Z0.landing,Z0.player,Z0.sampleTime=q,c0,b0
if L0==b then k2+=1 end
if (r1[x] or 0)>b0 then continue end
if not i4(c0,q) then continue end
local d=t1(c0,q)
local T1=g2==2 and t4==true
if (T1 and not u9) or (T1==u9 and d<D6) then
D6,F1,x1,C5,u9=d,x,k,b,T1
local M4=Z0.axis or (A1(q-c0)*(1/d))
q0=D4(q,M4)
end
continue
end
if not f0[k] then continue end
local p=x.Position
if not m3(p,f) or math.abs(p.Y-c0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=t1(c0,p)
if k=="precise" then
if not Pb(x) then
table.insert(G6,p)
continue
end
Qb(x)
if f0.preciseLast and J7[x].index~=3 then
table.insert(G6,p)
continue
end
if y6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>f0.radius and P0~=x and not (p1>0 and p1<3) then continue end
elseif k=="bubble" then
if d>f0.radius then continue end
else continue end
if (r1[x] or 0)>b0 then continue end
if Je(p,x) and math.abs(c0.Y-p.Y)<5 then
if k=="precise" then
y6[x]=true;p1=f0.preciseLast and 3 or p1%3+1;Mb=b0
end
r1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not i4(c0,p) then continue end
if k=="precise" then
if d<M7 then L7,M7=x,d end
elseif d<F6 then E6,F6=x,d end
end
if L0 then
if k2>0 then L0.empty=nil else L0.empty=L0.empty or b0 end
if (L0.empty and b0-L0.empty>=0.38) or b0-L0.t>12 then
L0=nil;X2=b0;F1=nil
end
end
if L7 then
F1,x1,C5,q0=L7,"precise",nil,L7.Position
if #G6>0 then
local function P7(a,b)
local Y0=A1(b-a)
for _,p in ipairs(G6) do
local u=math.clamp(A1(p-a):Dot(Y0)/math.max(0.001,Y0:Dot(Y0)),0,1)
if u>0 and t1(a+Y0*u,p)<3.2 then return false end
end
return true
end
if not P7(c0,q0) then
local Y0=A1(q0-c0)
local o3=Vector3.new(-Y0.Z,0,Y0.X)*(1/math.max(1,Y0.Magnitude))
local v9,Xb=nil,math.huge
for _,p in ipairs(G6) do
for _,s2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,c0.Y,p.Z)+o3*s2
local C4=t1(c0,q)+t1(q,q0)
if C4<Xb and m3(q,f) and i4(c0,q) and i4(q,q0)
and P7(c0,q) and P7(q,q0) then v9,Xb=q,C4 end
end
end
if v9 then q0=v9 else P0=nil;e4=nil;return false end
else
q0=D4(q0,A1(q0-c0)*(1/math.max(0.001,M7)),P7)
end
else
q0=D4(q0,A1(q0-c0)*(1/math.max(0.001,M7)))
end
else
if E6 and (not F1 or F6<D6) then
F1,x1,C5,q0,D6=E6,"bubble",nil,D4(E6.Position,A1(E6.Position-c0)*(1/math.max(0.001,F6))),F6
end
if F1 or L0 then
local k4,n,T1=A0.bestToken(r,f,Ie)
if T1 and (not F1 or t1(c0,k4.Position)<=D6) then
A0.preferred={k4,n}
P0=nil;e4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not F1 then
P0=nil
if C6 and (s9 or f0.digBloom) and not L0 and not X2 and f then
local k1,Yb,j2=nil,nil,math.huge
for Q7,E2 in pairs(I4) do
local q=Vector3.new(E2.X,c0.Y,E2.Z)
local d=t1(c0,q)
if not Q7.Parent or d>f0.radius or d>=j2 or not m3(q,f) or not i4(c0,q) then continue end
local Zb=false
for _,b in ipairs(f4) do if b.plant==Q7 then Zb=true;break end end
if not Zb and (r1[Q7] or 0)<=b0 then k1,Yb,j2=Q7,q,d end
end
if k1 then
if A0.tree~=k1 or j2<A0.treeBest-0.6 then
A0.tree,A0.treeBest,A0.treeAt=k1,j2,b0
elseif b0-A0.treeAt>(j2<=4 and 12 or 2) then
r1[k1]=b0+5;A0.tree=nil;return false
end
m0(z0,"Đào cây Petal")
if j2>4 then go(h,Yb,b0)
else a0.digBloomOnce(b0) end
return true
end
end
A0.tree=nil;e4=nil
return false
end
if C5 then L0=C5 end
if C5 then
local Z0=H7[F1]
if not Z0.axis then
local M4=A1(Z0.landing-c0)
Z0.axis=M4*(1/math.max(0.001,M4.Magnitude))
Z0.point=Z0.landing
Z0.started=b0
Z0.refine=Z0.v.Magnitude<0.01
Z0.deadline=b0+math.clamp(M4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
P0=F1
m0(z0,"Petal • "..math.floor(t1(c0,q0)).." stud")
go(h,q0,b0)
return true
end
local d=t1(c0,F1.Position)
if P0~=F1 or d<C0-0.6 then P0=F1;f1=b0;C0=d
elseif b0-f1>1.15 then r1[F1]=b0+1.2;P0=nil;e4=nil;return false end
m0(z0,j4[x1].." • "..math.floor(d).." stud")
go(h,q0,b0)
return true
end
end
ye()
do
local R1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local h0,q0,b1,w1,y0,w9=nil,nil,nil,0,0,0
local function P1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function A0.stopPatrol()
q0=nil
end
function A0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if h0~=f then h0,q0,w1=f,nil,0 end
local j1=math.clamp(h.WalkSpeed*0.13,4,12)
if q0 then
if P1(b1,p)>1 then b1,y0=p,b0 end
if P1(p,q0)>j1 and b0-y0<0.65 and A0.safe(p,q0) then
if b0-w9>0.45 then h:MoveTo(q0);w9=b0 end
return
end
q0=nil
end
for _,m6 in ipairs({0.29,0.15}) do
for _=1,#R1 do
w1=w1%#R1+1
local s2=R1[w1]
local q=Vector3.new(f.pos.X+s2[1]*f.sizeX*m6,p.Y,f.pos.Z+s2[2]*f.sizeZ*m6)
if P1(p,q)>j1+1 and b2(q,f) and A0.safe(p,q) then
q0,b1,y0,w9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function R7(s0,d1,Ke)
if F7 then xe() end
local b0,c0=os.clock(),s0.Position
local C0,ac,T1,P1=nil,nil,false,math.huge
for O0 in pairs(w5) do
if not O0.Parent then w5[O0]=nil;continue end
if O0==Ke or not c4.allowed(O0,b0) then continue end
local p=O0.Position
local d=(c0.X-p.X)^2+(c0.Z-p.Z)^2
if T1 and d>=P1 then continue end
local id=Y8(O0)
local x9=id~=nil and R5[id]==true
if (T1 and not x9) or (T1==x9 and d>=P1) then continue end
if b2(p,d1) and A0.safe(c0,p) then
C0,ac,T1,P1=O0,id,x9,d
end
end
if C0 then return C0,h7[ac] or (T1 and "⭐" or "🍯"),T1 end
return nil,nil,false
end
A0.bestToken=R7
local function Le()
local y9={}
local function N4(v) return Vector3.new(v.X,0,v.Z) end
local function Me(p,E0,d0)
local z9=E0.Y-p.Y
local A9=N4(E0-p).Magnitude
if A9<45 or A9>1100 then return nil end
if z9<=-32 then return "Glide" end
if d0=="Hive" or z9<24 then return nil end
local bc=workspace:FindFirstChild("Toys")
if not bc then return nil end
local C0,a4,Q1=nil,nil,math.huge
for _,f3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local l2=bc:FindFirstChild(f3)
local B0=l2 and l2:FindFirstChild("Platform")
if not B0 or not B0:IsA("BasePart") then continue end
local G2=N4(B0.Position-p).Magnitude
local s6=B0.Position.Y-p.Y
if s6>22 or s6< -32 or G2>330 then continue end
local Ne=N4(E0-B0.Position).Magnitude
local B9=G2+math.abs(s6)*2+Ne*0.18
if (d0=="Mountain Top Field" or d0=="Coconut Field" or d0=="Pepper Patch") and f3=="Red Cannon" then B9-=80 end
if B9<Q1 and (G2<A9 or z9>70) then
C0,a4,Q1=f3,B0,B9
end
end
return C0,a4
end
local function i9(h,r,B0,i0)
local function C9() return not B0.Parent or i0() end
if not D1(h,r,B0.Position,C9,3,false) or C9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not C9() and N4(B0.Position-r.Position).Magnitude<6 and math.abs(B0.Position.Y-r.Position.Y)<7
end
local function Oe(h,r,E0,d0,H6,i0)
local h1=os.clock()
local B4=r.Position
local D2,D5=false,false
local L3
if H6 then v5() else h:Move(N4(E0-B4).Unit,false);h.Jump=true end
while not i0() and os.clock()-h1<32 do
local E5=os.clock()-h1
local p,v=r.Position,r.AssemblyLinearVelocity
local S0=N4(E0-p)
local I6=h.FloorMaterial==Enum.Material.Air
if I6 and (not H6 or p.Y-B4.Y>7 or v.Y>30) then D2=true end
if not D2 and E5>(H6 and 2.4 or 0.9) then break end
if D2 and not I6 then
L3=L3 or os.clock()
if os.clock()-L3>0.12 then break end
else L3=nil end
if D2 and I6 then
local L4=p.Y-E0.Y
local cc=N4(v)
local Pe=v.Y< -1
local Qe=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,L4)))/workspace.Gravity
local Re=(S0-cc*Qe).Magnitude
local Se=H6 and L4>0 and Re<27 and S0.Magnitude>12
if not D5 and Pe and L4>6 and not Se and not t2:GetFocusedTextBox() then
D5=true
w2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
w2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
m0(z0,"Dù • "..d0)
end
if D5 or not H6 then
local E4=S0-cc*0.14
h:Move(E4.Magnitude>2 and E4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return D2
end
function a0.airTravel(h,r,E0,d0,K2)
if not f0.air or os.clock()<(y9[d0] or 0) then return end
local function i0()
return not a0.scriptEnabled or not f0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or j0.Character~=r.Parent or K2()
end
if i0() or t2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local g2,B0=Me(r.Position,E0,d0)
if not g2 then return end
y9[d0]=os.clock()+25
local ok,dc=pcall(function()
m0(z0,B0 and ("Đến "..g2) or ("Bay về "..d0))
if B0 and not i9(h,r,B0,i0) then return false end
if i0() or t2:GetFocusedTextBox() then return false end
return Oe(h,r,E0,d0,B0~=nil,i0)
end)
y9[d0]=os.clock()+15
if not ok then warn("Cannon / Glider",dc) end
if not i0() and (not ok or not dc) then z0.Text="Chuyển sang đường bộ" end
end
end
Le()
local function Te(E0)
local D0=workspace:FindFirstChild("Balloons")
local W0=D0 and D0:FindFirstChild("HiveBalloons")
if not W0 then return nil end
local D9,J6=0,false
for _,b in ipairs(W0:GetChildren()) do
local k0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not k0 then J6=true; continue end
local S0=k0.Position-E0
if math.abs(S0.X)>14 or math.abs(S0.Z)>28 then continue end
local p0=b
for _,d0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
p0=p0:FindFirstChild(d0)
if not p0 then return nil end
end
local I1=p0.Text:gsub("<.->",""):match("^[^/]+") or ""
local S7=I1:match("[%d%.,]+")
if not S7 then return nil end
local M2=tonumber((S7:gsub("%D","")))
if not M2 then return nil end
D9+=M2
end
if J6 and D9==0 then return nil end
return D9
end
local function Ue(O4,H2,M2,b0,r3)
if O4>0 then return false,nil end
if not H2 then return true,nil end
if M2~=0 then return false,nil end
r3=r3 or b0
return b0-r3>=3,r3
end
local function E9()
local pg=j0:FindFirstChildOfClass("PlayerGui")
local m2=pg and pg:FindFirstChild("ScreenGui")
local H1=m2 and m2:FindFirstChild("ActivateButton")
local N1=H1 and H1:FindFirstChild("TextBox")
if not N1 or not H1.Visible then return nil end
local G0=N1.Text:lower()
if G0:find("stop making honey",1,true) then return "running" end
if G0:find("make honey",1,true) then return "start" end
end
local N2 = false
do
local ec=game:GetService("ReplicatedStorage")
local P4,T7,F2,F9,G9
local function fc(d0)
local J0=ec:FindFirstChild(d0) or ec:FindFirstChild(d0,true)
if not J0 or not J0:IsA("ModuleScript") then return end
local ok,gc=pcall(require,J0)
if ok and type(gc)=="table" then return gc end
end
local function F5(J0,K6,l0)
if not J0 or type(J0[K6])~="function" then return end
local ok,v
if l0==nil then ok,v=pcall(J0[K6]) else ok,v=pcall(J0[K6],l0) end
if ok and type(v)=="table" then return v end
if l0==nil then ok,v=pcall(J0[K6],J0) else ok,v=pcall(J0[K6],J0,l0) end
if ok and type(v)=="table" then return v end
end
local function hc()
local K0=workspace:FindFirstChild("OsTime")
local n=K0 and tonumber(K0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function Ve()
local b0=os.clock()
if not F9 or b0-F9>15 then
F9=b0
P4=P4 or fc("ClientStatCache")
end
if f0.followBoost and not T7 and (not G9 or b0-G9>15) then
G9=b0
T7=fc("BuffTileModule")
end
local u1=F5(P4,"Get") or (P4 and P4.ToyTimes and P4) or {}
local W1=u1.ToyTimes
if type(W1)~="table" then W1=F5(P4,"Get","ToyTimes") end
if type(W1)=="table" and W1.ToyTimes then W1=W1.ToyTimes end
if type(W1)=="table" and not W1.CoreStats and not W1.Eggs then F2=W1 else F2=nil end
return u1
end
local function U7(e)
if not e.pad then return end
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if not k0 or (k0.Position-e.pad.Position).Magnitude>6 then return end
local m2=pg:FindFirstChild("ScreenGui")
local H1=m2 and m2:FindFirstChild("ActivateButton")
local N1=H1 and H1:FindFirstChild("TextBox")
if not N1 or not H1.Visible then return end
local G0=N1.Text:lower():gsub("<[^>]+>","")
local d0=e.name:lower()
if not G0:find(d0,1,true) or G0:find("ticket") or G0:find("cost") or G0:find("buy") then return end
if d0=="field booster" and (G0:find("blue") or G0:find("red")) then return end
local h,m,s=G0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=G0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local We,Xe,Ye=G0:match("(%d+)%s*h"),G0:match("(%d+)%s*m"),G0:match("(%d+)%s*s")
local s3=(tonumber(We) or 0)*3600+(tonumber(Xe) or 0)*60+(tonumber(Ye) or 0)
if s3>0 then return s3 end
if G0:find("%d") or G0:find("wait") or G0:find("cooldown") or G0:find("require") then return end
if G0:find("use "..d0,1,true) or G0:find("use the "..d0,1,true) then return 0 end
end
local function Ze(x0,b0)
local S1=U7(x0)
if S1 and S1<=3600 then
x0.wealthUntil=b0+S1
elseif not x0.wealthUntil then
x0.wealthUntil=b0+math.max(0,3600-time())
end
local y0=F2 and F2[x0.name]
if type(y0)=="table" then y0=y0.LastUse or y0.Time or y0.LastUsed end
y0=tonumber(y0)
if y0 and y0>1e12 then y0=y0/1000 end
if y0 and y0>b0-3600 and y0<=b0 and y0>(x0.wealthStamp or 0) then
x0.wealthStamp=y0
if not S1 then x0.wealthUntil=math.max(x0.wealthUntil,y0+3600) end
end
return math.clamp(math.ceil(x0.wealthUntil-b0),0,3600)
end
local function N7(x0,l2,b0)
if x0.name=="Wealth Clock" then return Ze(x0,b0) end
if not l2 or l2:FindFirstChild("CostType") or l2:FindFirstChild("CostAmount") then return end
local ic=l2:FindFirstChild("Cooldown")
local V7=ic and tonumber(ic.Value)
if not V7 or V7<=0 then return end
local S1=U7(x0)
if S1 and S1>0 and S1<=V7+1 then x0.observedUntil=b0+S1 end
if x0.observedUntil and x0.observedUntil>b0 then return math.ceil(x0.observedUntil-b0) end
local y0=F2 and F2[x0.name]
if y0==nil then
local W0=j0:FindFirstChild("ToyTimes")
local v=W0 and W0:FindFirstChild(x0.name)
if v then y0=v.Value elseif F2 then return 0
elseif x0.knownUntil and x0.knownUntil>b0 then return math.ceil(x0.knownUntil-b0)
elseif S1==0 then return 0 else return end
end
if type(y0)=="table" then y0=y0.LastUse or y0.Time or y0.LastUsed end
y0=tonumber(y0)
if not y0 then return end
if y0==0 then return 0 end
if y0>1e12 then y0=y0/1000 end
if y0<1000000000 or y0>b0+10 then return end
x0.knownUntil=V7+y0
return math.max(0,math.ceil(x0.knownUntil-b0))
end
local function jc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function W7(t,b0)
if type(t)~="table" then return end
local G1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local h1=tonumber(t.TimerStart or t.StartTime or t.Start)
local s3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not G1 and h1 and s3 then G1=h1+s3 end
if G1 and G1>b0 and G1<b0+86400 then return G1 end
if h1 and s3 and h1>0 and h1<1000000000 and s3>0 and s3<=86400 then
local X7=workspace:FindFirstChild("ServerTime")
local t0=X7 and tonumber(X7.Value)
if t0 and t0>=h1 and t0<h1+s3 then return b0+h1+s3-t0 end
end
end
local function af(u1,b0)
local z1={}
for d0 in pairs(a1) do
local p0=d0.." Boost"
local o0=type(u1.FieldBoosts)=="table" and u1.FieldBoosts[d0]
local Y7=u1.ActiveBuffs or u1.Buffs
local G1=W7(o0,b0) or W7(type(Y7)=="table" and Y7[p0],b0)
if not G1 and T7 then
local Y2=F5(T7,"GetBuffTile",p0)
G1=W7(Y2,b0) or W7(Y2 and Y2.Timer,b0)
end
if G1 then z1[d0]=G1 end
end
return z1
end
local t3={}
local function G3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,o0=pcall(Ve)
if ok then a0.machineStats=o0 else F2=nil end
a0.readingStats=false
end)
end
local u1=a0.machineStats or {}
local b0=hc()
local W0=workspace:FindFirstChild("Toys")
local k5=false
for _,x0 in ipairs(ui.stations) do
local l2=W0 and W0:FindFirstChild(x0.name)
local B0=l2 and l2:FindFirstChild("Platform")
x0.pad=B0 and B0:IsA("BasePart") and B0 or nil
local cd=l2 and l2:FindFirstChild("Cooldown")
x0.free=l2 and (x0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not l2:FindFirstChild("CostType") and not l2:FindFirstChild("CostAmount")
x0.left=N7(x0,l2,b0)
x0.sample=os.clock()
k5=k5 or x0.left~=nil
local r0=jc(x0.left)
if not x0.pad and x0.name~="Wealth Clock" then r0="Thiếu máy"
elseif x0.pad and not x0.free then r0="Bỏ qua"
elseif (x0.left or 0)==0 and (x0.retry or 0)>os.clock() then r0="Thử lại sau"
elseif x0.left==nil then r0=a0.usingStation==x0 and "Đang kiểm tra" or "Cần đến máy" end
m0(x0.clock,r0)
x0.clock.TextColor3=r0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if f0.followBoost then
local ok,Y7=pcall(af,u1,b0)
if ok then t3=Y7 end
end
if a0.boost and (not f0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=J1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..jc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not k5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not f0.autoBooster and not f0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function l1(G0)
a0.note=G0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=G0
end
local function H2()
local m2=pg:FindFirstChild("ScreenGui")
local H1=m2 and m2:FindFirstChild("ActivateButton")
if H1 and H1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if f0[e.key] and f0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if H2() then
local ok,O2=pcall(G3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
l1("Không đọc được cooldown")
if not a0.stationError then warn(O2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local H9=0
local function kc(e)
return f0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not t2:GetFocusedTextBox() and U7(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function lc(e)
if not kc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return f0[e.master] and not (e.booster and a0.boost and f0.followBoost)
end
local function I9()
local s1=a0.oneShot
if not s1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
l1("Use All • Đã xác nhận "..s1.ok.."/"..s1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then I9();return end
if a0.usingStation then l1("Đang sử dụng máy, hãy đợi hoàn tất");return end
G3()
local s1={pending={},total=0,ok=0}
local U0=0
for _,e in ipairs(ui.stations) do
if f0[e.key] then U0+=1 end
if kc(e) then s1.pending[e]=true;s1.total+=1 end
end
if s1.total==0 then
l1(U0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=s1
ui.once.Text="Dừng Use All"
H9=0
end)
local function j2(r)
if N2 or a0.usingStation or os.clock()<H9 then return end
if i2 and a0.autoFarm then return end
if not a0.autoFarm and E9()=="running" then return end
local C0,P1=nil,math.huge
for _,e in ipairs(ui.stations) do
if lc(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<P1 then C0,P1=e,d end
end
end
if not C0 and a0.oneShot then I9() end
return C0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return j2(r)~=nil
end
local function X1(e)
if t2:GetFocusedTextBox() then return false end
return U7(e)==0
end
function a0.visitStation(h,r)
local e=j2(r)
if not e then return false end
local B0,C2,c5=e.pad,v1,J1[1]
local J9=false
local s1=a0.oneShot
local function Z7()
return C2~=v1 or not a0.scriptEnabled or N2 or (i2 and a0.autoFarm)
or a0.oneShot~=s1 or (not s1 and not f0[e.master])
or not f0[e.key] or not B0.Parent or not r.Parent or j0.Character~=r.Parent or h.Health<=0
or c5~=J1[1] or B0.Parent:FindFirstChild("CostType")~=nil or B0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function bf()
if Z7() or not lc(e) or e.pad~=B0 or not X1(e) then return end
local N3=t3
local mc=os.clock()
v5()
repeat
task.wait(0.2)
if Z7() then return end
if e.left and e.left>0 and e.sample>mc then
J9=true
if e.booster and f0.followBoost then
for d0,G1 in pairs(t3) do
if G1>(N3[d0] or 0)+1 then
a0.boost={name=d0,expires=G1,base=c5,untilTime=os.clock()+G1-hc()}
l1("Buff • "..d0)
return true
end
end
else
l1("Đã dùng "..e.short)
return true
end
end
until os.clock()-mc>5
if J9 then
l1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,v2=pcall(bf)
a0.usingStation=nil
if s1 and s1==a0.oneShot then
s1.pending[e]=nil
if ok and v2 then s1.ok+=1 end
if not next(s1.pending) then I9() end
end
H9=os.clock()+1
if not ok then warn("BeeField station",v2) end
if (not ok or not v2) and (not s1 or s1==a0.oneShot or not next(s1.pending)) then
if not Z7() or J9 or (s1 and not next(s1.pending)) then e.retry=os.clock()+45 end
if not Z7() then l1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local K9 = false
local function a8()
A0.stopPatrol()
a0.autoFarm = not a0.autoFarm
v1+=1
A0.reset()
if not a0.autoFarm then
local h=j0.Character and j0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
m0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
K9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
be(a0.autoFarm)
end
local function cf()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function I0(g1,x,y,w,h)
local f=Instance.new("Frame",g1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];F0(f,7)
return f
end
local function p0(g1,x,y,w,h,d2,G0,f3)
local l=Instance.new("TextLabel",g1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=f3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=d2
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=G0
return l
end
local n0=I0(I2,253,231,237,32)
p0(n0,8,0,82,32,12,"Auto Quest")
local F3=e1(n0,u(139,3),u(94,26),"Danh sách ›")
F3.TextSize=12;F3.BackgroundColor3=e0[3];F0(F3,5)
local O3=I0(I2,510,-65,338,335)
a0.shade(O3,4,1,90)
O3.Visible=false
local M0=p0(O3,14,4,275,32,15,"Danh sách quest")
local V2=e1(O3,u(302,6),u(28,26),"×")
V2.TextSize=18;F0(V2,5)
local function nc(on)
O3.Visible=on
F3.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
F3.Activated:Connect(function() nc(not O3.Visible) end)
V2.Activated:Connect(function() nc(false) end)
local l1=p0(O3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local l4=Instance.new("ScrollingFrame",O3)
l4.Position=u(10,40);l4.Size=u(318,263);l4.BackgroundTransparency=1
l4.BorderSizePixel=0;l4.ScrollBarThickness=4;l4.CanvasSize=u(0,0)
local u1=I0(I2,253,99,237,127)
z0.Parent=u1
z0.Position=u(4,2);z0.Size=u(229,19)
z0.TextSize=11;z0.TextTruncate=Enum.TextTruncate.AtEnd
z0.BackgroundTransparency=1
local Y0=I0(u1,124,25,1,96);Y0.BackgroundColor3=e0[5]
local df=e0[6]
local L9=c(255,208,83)
local ef=I0(u1,126,22,108,103)
ef.BackgroundColor3=e0[1]
local function b8(x,y,w,l0,oc)
p0(u1,x,y,w,11,10,l0,oc==L9 and L9 or (x>=126 and e0[6] or df))
return p0(u1,x,y+11,w,14,11,"—",oc)
end
local t4=b8(7,24,114,"Field đã chọn")
local ff=b8(7,51,114,"Field đang farm",e0[2])
local P0=b8(7,78,114,"Quest đang làm")
local G5=p0(u1,7,112,115,13,10,"P/s —  H/s —",e0[2])
G5.RichText=true
G5.BackgroundTransparency=0
G5.BackgroundColor3=e0[1]
G5.TextXAlignment=Enum.TextXAlignment.Center
F0(G5,4)
P0.Size=u(114,22);P0.TextWrapped=true;P0.TextYAlignment=Enum.TextYAlignment.Top
local L6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
L6[i]=b8(131,24+(i-1)*25,104,k,i%2==0 and L9 or e0[2])
end
local W2,U0,r1,Z2={},{},{},{}
a0.questChoices=U0
local H5={"Polar Bear","Bucko Bee","Riley Bee"}
local S2={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function c8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function M9(v0)
local n3={}
local function h4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=c8(x.Text)
if t~="" then table.insert(n3,t) end
end
end
h4(v0)
for _,x in ipairs(v0:GetDescendants()) do h4(x) end
return n3
end
local function m2() return pg:FindFirstChild("ScreenGui") end
local function M6(q)
return q.npc~=nil and table.find(H5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local d8,e8,N9
local f8,Q4={},{}
local function O9() N9=true end
local function pc()
for _,A4 in ipairs(f8) do A4:Disconnect() end
table.clear(f8)
for _,A4 in pairs(Q4) do A4:Disconnect() end
table.clear(Q4)
end
local function A5(v)
O9()
if not Q4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
Q4[v]=v:GetPropertyChangedSignal("Text"):Connect(O9)
end
end
local function gf(v)
O9()
if Q4[v] then Q4[v]:Disconnect();Q4[v]=nil end
end
C1.Destroying:Connect(pc)
local function g8()
local k0=m2()
if e8 and d8 and k0 and d8:IsDescendantOf(k0) and not N9 then return e8 end
local qc=k0 and k0:FindFirstChild("Menus")
local P9=qc and qc:FindFirstChild("Quests",true)
local R4=P9 and (P9:FindFirstChild("Content",true) or P9)
local z1={}
local rc=R4~=d8
if rc then
pc()
d8=R4
e8=nil
if R4 then
f8[1]=R4.DescendantAdded:Connect(A5)
f8[2]=R4.DescendantRemoving:Connect(gf)
end
end
if not R4 then return z1 end
local Q9=R4:GetDescendants()
if rc then for _,v in ipairs(Q9) do A5(v) end end
local u3={}
for _,v3 in ipairs(Q9) do
if v3.Name~="TitleBar" and not (v3.Name=="Title" and not v3.Parent:FindFirstChild("TitleBar") and v3.Parent.Name~="TitleBar") then continue end
local I0=v3.Parent
local d0=""
for _,s in ipairs(M9(v3)) do if #s>#d0 then d0=s end end
if #d0<3 or d0=="Quests" or z1[d0] then continue end
local q={name=d0,tasks={}}
if v3:IsA("GuiObject") then
table.insert(u3,{y=v3.AbsolutePosition.Y,q=q})
end
for _,N0 in ipairs(H5) do if d0:find(N0,1,true) then q.npc=N0 end end
if not q.npc then
local R9=d0:match("^(.-)'s ") or d0:match("^(.-)’s ")
local W0=R9 and workspace:FindFirstChild("NPCs")
if W0 and W0:FindFirstChild(R9) then q.npc=R9 end
end
local u1=a0.machineStats
local L0=u1 and type(u1.Quests)=="table" and u1.Quests.Active
if type(L0)=="table" then
for l0,m4 in pairs(L0) do
if type(m4)=="table" and (l0==d0 or m4.Name==d0 or m4.Title==d0) then
for _,N0 in ipairs(H5) do
if m4.NPC==N0 or m4.Giver==N0 then q.npc=N0 end
end
end
end
end
local S1,sc=0,0
local S9={}
for _,x in ipairs(I0:GetDescendants()) do
if x==v3 or x:IsDescendantOf(v3) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=c8(x.Text):lower():gsub(",","")
if t=="" then continue end
local V0=x.Parent
if V0~=I0 and not S9[V0] then
local h8=table.concat(M9(V0)," "):lower():gsub(",","")
local _,n=h8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not h8:find("complete!",1,true)) or (n==0 and h8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=h8;S9[V0]=true
end
elseif S9[V0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local v2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,N0 in ipairs(H5) do
if t:find(N0:lower(),1,true) then q.npc=N0;q.ready=true end
end
end
if a or v2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
S1+=1
if v2 then sc+=1;continue end
local Y0=t
if a and not t:find("%a") and x.Parent~=I0 then Y0=table.concat(M9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,Y0)
end
end
q.ready=q.ready or (S1>0 and S1==sc) or d0:lower():find("complete!",1,true)~=nil
z1[d0]=q
end
table.sort(u3,function(a,b)return a.y<b.y end)
if #u3>0 and (#u3==1 or u3[1].y<u3[#u3].y) then
local n4={}
for _,x in ipairs(Q9) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=c8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#u3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if u3[m].y<=y then lo=m else hi=m-1 end
end
local m1=u3[lo]
if y<=m1.y or t==m1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,N0 in ipairs(H5) do
if t:find(N0:lower(),1,true) and (not m1.q.npc or m1.q.npc==N0) then
m1.q.npc=N0;m1.q.handIn=true;m1.q.ready=true
end
end
end
local tc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if tc or t:match("^%d+%s*/") or t=="complete!" then
n4[m1]=n4[m1] or {}
table.insert(n4[m1],{y=y,t=t,action=tc})
end
end
for m1,W2 in pairs(n4) do
table.sort(W2,function(a,b)return a.y<b.y end)
local N6={}
local uc,J6=0,0
local S1={}
for _,V0 in ipairs(W2) do
local t=V0.t
if not V0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local C0=24
local O6=""
for _,T9 in ipairs(W2) do
local d=math.abs(T9.y-V0.y)
if not T9.action and d<C0 then C0=d;O6=" "..T9.t end
end
t=t..O6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then uc+=1;continue end
if not a then J6+=1 end
if a and not S1[t] then S1[t]=true;table.insert(N6,t) end
end
if m1.q.handIn then table.clear(m1.q.tasks);m1.q.ready=true
elseif #N6==0 and uc>0 and J6==0 and #m1.q.tasks==0 then
m1.q.ready=true
elseif #N6>0 then
m1.q.ready=false
for _,Y0 in ipairs(m1.q.tasks) do
if not S1[Y0] and not Y0:match("^%d+%s*/") and not Y0:find("complete!",1,true) and not Y0:match("^collect ") and not Y0:match("^defeat ") then
table.insert(N6,Y0)
end
end
m1.q.tasks=N6
end
end
end
e8,N9=z1,false
return z1
end
local function X7(sp)
local i8=sp:FindFirstChild("TimerGui",true)
local p0=i8 and i8:FindFirstChild("TimerLabel",true)
if i8 and i8.Enabled and p0 and p0.Visible then
local t=c8(p0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local u1=a0.machineStats
local W1=u1 and u1.MonsterTimes
local b1=type(W1)=="table" and tonumber(W1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if b1 and cd and b1>1e9 then return math.max(0,math.ceil(b1+cd.Value-workspace:GetServerTimeNow())) end
end
local U9,j8,V9={},{},{}
local L1
local function W9(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local hf={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function jf(a3)
local J4=false
local function vc(K0)
return K0~=nil and (K0==j0 or K0==j0.Character or K0==j0.Name
or tonumber(K0)==j0.UserId or (typeof(K0)=="Instance" and j0.Character and K0:IsDescendantOf(j0.Character)))
end
for _,l0 in ipairs(hf) do
local K4=a3:FindFirstChild(l0)
if K4 and K4:IsA("ValueBase") then
if not vc(K4.Value) then return false end
J4=true
end
local v=a3:GetAttribute(l0)
if v~=nil then
if not vc(v) then return false end
J4=true
end
end
return J4
end
local function kf(D0)
local b0=os.clock()
local X9={}
for d0,q in pairs(D0) do
if not U0[d0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then X9[k=="rhino" and "rhino beetle" or k]=d0 end
end
end
end
local P2,w3={},{}
local function wc(d0,h0,k2)
if not h0 or not k2 then return end
if k2==0 then
P2[d0]=P2[d0] or {};P2[d0][h0]=true
else w3[d0]=math.min(w3[d0] or math.huge,k2) end
end
local W0=workspace:FindFirstChild("MonsterSpawners")
local k8
for id,h0 in pairs(S2) do
local x1=W9(id)
local sp=W0 and W0:FindFirstChild(id)
local k2=sp and X7(sp)
if k2 and k2>0 then
U9[id]=b0+k2
j8[id]=nil
elseif U9[id] then
k2=math.max(0,math.ceil(U9[id]-b0))
end
if k2 and k2>0 then wc(x1,h0,k2) end
if not X9[x1] then j8[id]=nil;continue end
if (k2 and k2>0) or j8[id] or (V9[id] or 0)>b0 or (r1[h0] or 0)>b0 then continue end
if L1 and L1.id==id then
if b0-L1.start>75 then V9[id]=b0+90 else k8=L1 end
elseif not k8 and a1[h0] then
k8={id=id,field=h0,start=b0}
end
end
L1=k8
if L1 then L1.quest=X9[W9(L1.id)] end
for _,a3 in ipairs(q4:GetChildren()) do
local u0=t7(a3)
if u0 and jf(a3) then
for _,d0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if a3.Name:lower():find(d0,1,true) then
local h0=Z4(u0)
wc(d0,h0,0)
end
end
end
end
if L1 and P2[W9(L1.id)] then L1=nil end
return P2,w3
end
function a0.checkSpawn(h,r,h0)
if not a0.autoQuest or not L1 or L1.field~=h0 then return false end
local p=L1
local W0=workspace:FindFirstChild("MonsterSpawners")
local sp=W0 and W0:FindFirstChild(p.id)
local q0=a1[h0].pos
if sp then
local u0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if u0 then q0=u0.Position end
end
local xc=q0-r.Position
local d=Vector3.new(xc.X,0,xc.Z).Magnitude
m0(z0,"Kiểm tra • "..p.id)
if d>14 then
p.arrived=nil
if not p.move or os.clock()-p.move>0.5 then
p.move=os.clock()
h:MoveTo(Vector3.new(q0.X,r.Position.Y,q0.Z))
end
else
p.arrived=p.arrived or os.clock()
if os.clock()-p.arrived>=3 then
if sp then j8[p.id]=true else V9[p.id]=os.clock()+90 end
L1=nil
end
end
return true
end
local lf={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function yc(t)
local h0
for f in pairs(a1) do
if t:find(f:lower(),1,true) and (not h0 or #f>#h0) then h0=f end
end
return h0
end
local function mf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local h0=yc(t)
if h0 then
local i,j=t:find(h0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local q3={}
for nf in t:gmatch("%a+") do
local id=lf[nf]
if id then q3[tostring(id)]=true end
end
return h0 or J1[1] or "Sunflower Field",q3
end
local function zc(D0,P2,w3,b0)
local P6={}
local Y9,f1={},{}
local l8,p3={},nil
local Z9=false
local b3,j1
local function aa(h0,t,ba)
if not h0 or not a1[h0] or (r1[h0] or 0)>b0 then return end
Y9[h0]=(Y9[h0] or 0)+ba
f1[h0]=f1[h0] or {}
table.insert(f1[h0],t)
if not l8[h0] or ba>l8[h0].weight then l8[h0]={name=p3,weight=ba} end
end
for d0,q in pairs(D0) do
if not U0[d0] then continue end
p3=d0
if q.ready and q.npc and (r1[q.npc] or 0)<=b0 then j1=j1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,x1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(x1,1,true) and not (x1=="rhino beetle" and t:find("rhino")) then continue end
for h0 in pairs(P2[x1] or {}) do aa(h0,t,3) end
if w3[x1] and (not b3 or w3[x1]<b3.time) then b3={name=x1,time=w3[x1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local h0,q3=mf(t)
if h0 then
P6[h0]=P6[h0] or {}
for k in pairs(q3) do P6[h0][k]=true end
aa(h0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local h0=yc(t)
if not h0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then h0="Rose Field"
elseif t:find("blue pollen") then h0="Pine Tree Forest"
elseif t:find("white pollen") then h0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then Z9=d0 end
end
aa(h0,t,1)
end
end
end
local C0,Q1=nil,0
for h0,n in pairs(Y9) do
if n>Q1 or (n==Q1 and h0==a0.questField) then C0,Q1=h0,n end
end
a0.questPetals=nil
if C0 and P6[C0] then
local q3=P6[C0]
local l0=C0
for i=1,11 do if q3[tostring(i)] then l0..=":"..i end end
a0.questPetals={field=C0,colors=q3,key=l0,mode=next(q3) and 3 or 1}
end
if C0 then table.sort(f1[C0]) elseif Z9 then return J1[1],"general",j1,b3,Z9 end
return C0,C0 and table.concat(f1[C0],"|"),j1,b3,C0 and l8[C0].name
end
local function Ac(D0)
for d0,q in pairs(D0) do
local Y1=q.npc and Z2[q.npc]
if not Y1 or not M6(q) then continue end
if os.clock()>Y1.expires then Z2[q.npc]=nil;continue end
if (not D0[Y1.old] and not Y1.before[d0]) or (d0==Y1.old and Y1.removed and not q.ready) then
U0[Y1.old]=nil;U0[d0]=true;Z2[q.npc]=nil
end
end
end
local function of(D0)
for _,N0 in ipairs(H5) do
local Bc=N0..":"
local Q6
for d0,q in pairs(D0) do
if q.npc==N0 and M6(q) then
if Q6 then Q6=nil;break end
Q6=d0
end
end
if Q6 then
local f2={}
for d0,on in pairs(U0) do
if on and not D0[d0] and d0:sub(1,#Bc)==Bc then table.insert(f2,d0) end
end
if #f2>0 then
for _,d0 in ipairs(f2) do U0[d0]=nil end
U0[Q6]=true
Z2[N0]=nil
end
end
end
end
local t3,j1,y0,r3={},nil,nil,0
local R6,ca,Cc
local function G3()
if a0.talking then return end
local D0=g8()
t3=D0
a0.plannedQuest=nil
a0.questPetals=nil
Ac(D0)
of(D0)
local p1=0
for d0 in pairs(D0) do if U0[d0] then p1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and O3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Cc~=D0 or not R6 then
Cc=D0
local j4={}
for d0 in pairs(D0) do table.insert(j4,d0) end
table.sort(j4,function(a,b)
if (U0[a]==true)~=(U0[b]==true) then return U0[a]==true end
return a<b
end)
local l0=tostring(p1).."|"..table.concat(j4,"\n")
if R6~=l0 then
for d0,b in pairs(W2) do if not D0[d0] then b:Destroy();W2[d0]=nil end end
for i,d0 in ipairs(j4) do
local b=W2[d0]
if not b then
b=e1(l4,u(0,0),u(310,34),"")
W2[d0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;F0(b,5)
b.Activated:Connect(function()
U0[d0]=not U0[d0] or nil
R6=nil
if not U0[d0] and t3[d0] and M6(t3[d0]) then Z2[t3[d0].npc]=nil end
a0.questField=nil;j1=nil;y0=nil;table.clear(r1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=U0[d0] and e0[3] or e0[4]
b.Text=(U0[d0] and "  ✓  " or "  ○  ")..d0
end
M0.Text="Danh sách quest  ·  "..p1.."/"..#j4
l4.CanvasSize=u(0,#j4*38)
R6=l0
end
end
end
if not a0.autoQuest or not a0.autoFarm or p1==0 then
j1=nil;a0.questField=nil;y0=nil
m0(l1,not next(D0) and "Mở Quests trong game để đồng bộ" or p1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if N2 or i2 or a0.talking then
if N2 or i2 then l1.Text="Đợi nộp phấn và Balloon" end
r3=os.clock();return
end
if ca and ca(D0) then return end
for d0,q in pairs(D0) do
if U0[d0] and q.ready and q.npc and (r1[q.npc] or 0)<=os.clock() then
if not j1 then v1+=1;A0.stopPatrol() end
j1=q;a0.questField=nil;y0=nil
m0(l1,"Chờ tới NPC • "..q.npc)
return
end
end
local P2,w3=kf(D0)
if L1 then
a0.questField=L1.field;j1=nil;y0=nil
a0.plannedQuest=L1.quest
m0(l1,"Dò • "..L1.id)
return
end
local b0=os.clock()
local h0,S6,N0,b3,Dc=zc(D0,P2,w3,b0)
if h0 and (S6~=y0 or h0~=a0.questField) then y0=S6;r3=b0 end
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if h0 and (not k0 or not a1[h0] or not b2(k0.Position,a1[h0])) then r3=b0 end
if h0 and S6~="general" and b0-r3>90 then
r1[h0]=b0+120
h0,S6,N0,b3,Dc=zc(D0,P2,w3,b0)
y0=S6;r3=b0
end
a0.questField=h0;j1=N0
a0.plannedQuest=h0 and Dc or nil
local Ec=J1[1] or "Chọn field dự phòng"
m0(l1,N0 and ("Trả • "..N0.npc) or (h0 and ("Quest → "..h0) or ("Dự phòng • "..Ec)))
if b3 and not N0 and not h0 then l1.Text=string.format("%s %d:%02d · %s",b3.name,math.floor(b3.time/60),b3.time%60,h0 or Ec) end
end
local v=Vector3.new
local da={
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
local function pf(R1,p)
local o1,t1=1,math.huge
for i=2,#R1 do
local a=R1[i-1]
local d=R1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local Fc=p-(a+d*t)
local Q1=Fc.Magnitude+math.abs(Fc.Y)
if Q1<t1 then t1=Q1;o1=i end
end
return o1,t1
end
local function qf(h,r,q0,i0)
local rf=os.clock()+6
local Gc=0
local Hc=-math.huge
while not i0() and os.clock()<rf do
local p=r.Position
if math.abs(p.X-q0.X)>6 then return false end
local L3=h.FloorMaterial~=Enum.Material.Air
if p.Y>=q0.Y-1 and math.abs(p.Z-q0.Z)<4 then return true end
h:MoveTo(q0)
if L3 and p.Y<q0.Y-1 and os.clock()>Gc and p.Y>Hc+1 then
Hc=p.Y;Gc=os.clock()+0.5;h.Jump=true
end
R2.PreSimulation:Wait()
end
return false
end
local function Ic(q,h,r,i0,z1)
local R1=da[q.npc]
if not R1 then return true end
local o1,s2=pf(R1,r.Position)
if not z1 and (s2>13 or o1==2 and (r.Position-R1[1]).Magnitude<14) then
m0(z0,"Đến cửa • "..q.npc)
if not D1(h,r,R1[1],i0,3,false) then return false end
o1=2
elseif z1 then
if s2>24 then return false end
if (r.Position-R1[#R1]).Magnitude<21 then o1=#R1 else o1-=1 end
end
local sf=z1 and -1 or 1
for i=o1,z1 and 1 or #R1,sf do
if i0() then return false end
m0(z0,(z1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#R1)
local q0=R1[i]
local ok=false
for u5=1,2 do
if i0() then return false end
if not z1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=qf(h,r,q0,i0)
else
ok=D1(h,r,q0,i0,2.5,true,true)
end
if ok then break end
if not i0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function L0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and U0[q.name] and not i2 and not N2
end
local function tf(h,r,B0,i0)
if (r.Position-B0.Position).Magnitude<7 then return true end
if f0.air and r.Position.Y<95 then a0.airTravel(h,r,B0.Position,"Polar Bear",i0) end
if i0() then return false end
if r.Position.Y<60 then
if not D1(h,r,WP.cong_15,i0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if i0() or not D1(h,r,p,i0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not D1(h,r,WP.chan_doc_mountain,i0,4,false) then return false end
if not D1(h,r,WP.giua_doc_mountain,i0,3,true,true) then return false end
end
if r.Position.Z< -162 and not D1(h,r,WP.giua_doc_mountain_2,i0,3,false,true) then return false end
if r.Position.Z< -130 and not D1(h,r,WP.giua_doc_mountain_3,i0,3,false,true) then return false end
if r.Position.Z< -100 and not D1(h,r,WP.giua_doc_mountain_4,i0,3,false,true) then return false end
return D1(h,r,B0.Position,i0,3,false,true)
end
local function ea(M1,N0)
if not M1 or not M1:IsA("GuiObject") or not M1.Visible then return end
local X1,c3,F1
local n4={}
for _,v in ipairs(M1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local v0=v
while v0 and v0~=M1 and (not v0:IsA("GuiObject") or v0.Visible) do v0=v0.Parent end
if v0~=M1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==N0:lower():gsub("^gifted ","") then c3=true end
if t:lower():find("click to continue",1,true) then
X1=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then F1=true end
table.insert(n4,t)
end
end
if #n4==0 and not X1 then return end
local Z1=M1:FindFirstChild("ButtonOverlay") or M1:FindFirstChild("ButtonOverlay",true)
if Z1 and (not Z1:IsA("GuiButton") or not Z1.Visible) then Z1=nil end
return M1,c3 and not F1 and (X1 or Z1),table.concat(n4,"\n"),c3,Z1
end
local T6,I5=nil,0
local function m8(k0,N0)
if not k0 then return end
local n8=k0:FindFirstChild("NPC")
local d,p,Y0,m,o=ea(n8,N0)
if m and p then return d,p,Y0,m,o end
if T6 and T6.Parent then
local v0=T6
while v0 and v0:IsA("GuiObject") and v0.Visible do
local K1,T0,P3,ok,Z1=ea(v0,N0)
if ok and T0 then return K1,T0,P3,ok,Z1 end
v0=v0.Parent
end
end
if (n8 and n8:IsA("GuiObject") and not n8.Visible and not a0.talking) or not k0.GetDescendants or os.clock()<I5 then return d,p,Y0,m,o end
I5=os.clock()+1.2
for _,v in ipairs(k0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local v0=v.Parent
local n5=true
while v0 and v0~=pg do
if (v0:IsA("GuiObject") and not v0.Visible) or (v0:IsA("ScreenGui") and not v0.Enabled) then n5=false;break end
v0=v0.Parent
end
if not n5 then continue end
v0=v.Parent
while v0 and v0:IsA("GuiObject") do
local K1,T0,P3,ok,Z1=ea(v0,N0)
if ok then
T6=v0
return K1,T0,P3,ok,Z1
end
v0=v0.Parent
end
T6=v.Parent
d=d or v.Parent
end
return d,p,Y0,m,o
end
local function uf(M1,X1,Z1,u5,N0,u2)
if not w2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local Jc=game:GetService("GuiService"):GetGuiInset()
dx,dy=Jc.X or 0,Jc.Y or 0
end)
local function fa(x,y)
for _,J5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if J5==M1 or J5:IsDescendantOf(M1) then return true end
if J5.Active or J5:IsA("GuiButton") or J5:IsA("TextBox") then
return false,"Vướng "..J5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function Kc(a2)
if not a2 or a2.AbsoluteSize.X<1 or a2.AbsoluteSize.Y<1 then return end
local p=a2.AbsolutePosition+a2.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,S4=fa(x,y)
if ok then
if u5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and S4=="Chưa khớp tọa độ" then
local vf,ga=fa(x+dx,y+dy)
if vf then return x+dx,y+dy,x+dx,y+dy end
S4=ga
end
return nil,S4
end
local o1=(u5~=1 and Z1) or X1
local x,y,mx,my=Kc(o1)
if not x and Z1 and Z1~=X1 then
local ax,ay,bx,by=Kc(o1==X1 and Z1 or X1)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() w2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or t2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,ga=fa(x,y)
if not ok then return false,ga end
local P2,H1,P0,c3=m8(m2(),N0)
if P0~=u2 or P2~=M1 or not c3 or not H1 then return false,"UI đã đổi" end
w2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
w2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function Lc(q,h,r)
local D5,_,_,c3=m8(m2(),q.npc)
local U6=D5 and c3
local W0=workspace:FindFirstChild("NPCs")
local N0=W0 and W0:FindFirstChild(q.npc)
local B0=N0 and N0:FindFirstChild("Platform")
if B0 and not B0:IsA("BasePart") then B0=nil end
if not U6 and not B0 then l1.Text="Thiếu bệ • "..q.npc;return end
local y3=os.clock()+120
local V6=U6
local T4
local function i0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not U0[q.name]
or not r.Parent or j0.Character~=r.Parent or h.Health<=0 then return true end
if V6 then return false end
return not L0(q) or (not U6 and not B0.Parent) or os.clock()>y3
end
local function r0(P3)
m0(l1,P3)
m0(z0,P3)
end
r0("Đến bệ • "..q.npc)
if U6 then
r0("Tiếp tục thoại • "..q.npc)
elseif D5 then
m0(l1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not tf(h,r,B0,i0) then return end
elseif da[q.npc] then
if (r.Position-B0.Position).Magnitude>=7 then
if not Ic(q,h,r,i0,false) or i0() then return end
if not D1(h,r,B0.Position,i0,3,true,true) then return end
end
elseif not k9(h,r,{},B0.Position,"Trả quest • "..q.npc,i0) then return end
if i0() then return end
if not U6 then r0("Kiểm tra E • "..q.npc) end
y3=os.clock()+40
local U4=M6(q)
local N3={}
for d0 in pairs(g8()) do N3[d0]=true end
local Q3,ha,Mc=0,0,false
local ia=false
local ja,o8,V4=nil,0,0
while not i0() do
task.wait(0.35)
if i0() then return end
if t2:GetFocusedTextBox() then r0("Đang nhập chữ");continue end
local k0=m2()
if not k0 then T4=nil;r0("Chờ ScreenGui");continue end
local H1=k0:FindFirstChild("ActivateButton")
local N1=H1 and H1:FindFirstChild("TextBox",true)
local M1,X1,u2,c3,Z1=m8(k0,q.npc)
if V6 and not M1 then
local K1=k0:FindFirstChild("NPC")
if K1 and K1:IsA("GuiObject") and K1.Visible then
T4=nil
r0("Chờ câu tiếp • "..q.npc)
continue
end
T4=T4 or os.clock()
if os.clock()-T4<3 then
r0("Xác nhận đóng • "..q.npc)
continue
end
V6=false
if i0() then return end
end
if M1 then
V6=true
T4=nil
y3=os.clock()+40
if not c3 then
r0("Chờ đóng hội thoại khác")
continue
end
if Q3==0 then
Q3=1
if U4 then Z2[q.npc]={old=q.name,before=N3,expires=os.clock()+120} end
end
if U4 and Z2[q.npc] then Z2[q.npc].expires=os.clock()+120 end
ha=os.clock()+1
if u2~=ja then
r0("Đọc thoại • "..q.npc)
ja,o8,V4=u2,os.clock()+0.2,0
continue
end
if not X1 then r0("Chờ nút • "..q.npc);continue end
if V4>=3 then
r0("Thử lại thoại • "..q.npc)
if os.clock()<o8+2 then continue end
V4=0
end
if os.clock()>=o8 then
local ok,Nc,S4=pcall(uf,M1,X1,Z1,V4,q.npc,u2)
if ok and Nc then
V4+=1
r0("Click "..V4.." • "..q.npc)
elseif not ok then
r0("Lỗi click • "..q.npc)
warn("BeeField NPC click",Nc)
V4+=1
else
r0(S4.." • "..q.npc)
end
o8=os.clock()+1.5
end
elseif not B0 or not B0.Parent or (r.Position-B0.Position).Magnitude>=8 then
return
elseif os.clock()>ha then
ja=nil
local D0=g8()
if Q3>0 then
if not U4 and not D0[q.name] then return end
if U4 then
local Y1=Z2[q.npc]
if not D0[q.name] and Y1 then Y1.removed=true end
for d0,ka in pairs(D0) do
if ka.npc==q.npc and M6(ka) and ((not N3[d0] and not D0[q.name]) or
(d0==q.name and Y1 and Y1.removed and not ka.ready)) then
r0("Đã nhận • "..q.npc)
return
end
end
if ia then
r0("Chờ quest mới • "..q.npc)
continue
end
if not D0[q.name] then
r0("Nhận tiếp • "..q.npc)
end
end
if D0[q.name] or not U4 then
r0("Chưa thấy thoại • "..q.npc)
if Q3>=2 or Mc or not D0[q.name] or not D0[q.name].ready then continue end
if not N1 or not H1.Visible or not N1.Text:lower():find("talk") then continue end
Mc=true;Q3=0
end
end
if not H1 or not H1.Visible then r0("Chờ nút E • "..q.npc);continue end
local G0=N1 and N1.Text:lower() or ""
if not G0:find(q.npc:lower(),1,true) and H1.GetDescendants then
for _,v in ipairs(H1:GetDescendants()) do
if v:IsA("TextLabel") or v:IsA("TextButton") then
local K0=v.ContentText:lower()
if v.Visible and K0:find(q.npc:lower(),1,true) then G0=K0;break end
end
end
end
if not G0:find(q.npc:lower(),1,true) then r0("Chưa đúng E • "..q.npc);continue end
if not G0:find("talk") or G0:find("buy") or G0:find("cost") then return end
if Q3>=2 then r0("Chờ quest mới • "..q.npc);continue end
if Q3==0 then
if not D0[q.name] or not D0[q.name].ready then return end
if U4 then Z2[q.npc]={old=q.name,before=N3,expires=os.clock()+120} end
end
ia=Q3>0 and U4
r0((ia and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
V6=true;T4=nil
v5();Q3+=1;ha=os.clock()+2
end
end
end
local W6={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=j1
local W4=a0.retryQuest
if W4 then
if not L0(W4) or not t3[W4.name] or not t3[W4.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(r1[W4.npc] or 0) then
m0(l1,"Thử lại • "..W4.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or W4
end
end
if not q or not L0(q) then return false end
j1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,O2=pcall(Lc,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and U0[q.name]
and r.Parent and j0.Character==r.Parent and h.Health>0 do
local k0=m2()
local K1=k0 and k0:FindFirstChild("NPC")
if not K1 or not K1:IsA("GuiObject") or not K1.Visible then break end
m0(l1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,O2=pcall(Lc,q,h,r)
end
local la=false
local wf,X6=pcall(g8)
if wf then
local Y1=Z2[q.npc]
la=(not X6[q.name] and (next(X6)~=nil or (Y1 and Y1.removed))) or
(Y1 and Y1.removed and X6[q.name] and not X6[q.name].ready)
end
if la and da[q.npc] and L0(q) and j0.Character==r.Parent and h.Health>0 then
local y3=os.clock()+45
local function xf()
return not L0(q) or not r.Parent or j0.Character~=r.Parent or h.Health<=0 or os.clock()>y3
end
local yf,v2=pcall(Ic,q,h,r,xf,true)
if not yf or not v2 then l1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if la then
W6[q.name]=nil
r1[q.npc]=nil
Ac(X6)
pcall(G3)
elseif L0(q) then
W6[q.name]=(W6[q.name] or 0)+1
if W6[q.name]>=3 then
W6[q.name]=nil
r1[q.npc]=os.clock()+30
m0(l1,"Chưa trả được • "..q.npc)
else
r1[q.npc]=os.clock()+4
a0.retryQuest=q
m0(l1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",O2) end
return true
end
ca=function(D0)
if a0.talking then return true end
local k0=m2()
for d0,q in pairs(D0) do
if not U0[d0] or not q.ready or not q.npc then continue end
local M1,_,_,c3=m8(k0,q.npc)
if not M1 or not c3 then continue end
local X0=j0.Character
local h=X0 and X0:FindFirstChildOfClass("Humanoid")
local r=X0 and X0:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
v1+=1
A0.stopPatrol()
j1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,C3=T2(n0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then a8() end
if not on then a0.questPetals=nil;a0.questField=nil;j1=nil;y0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) R6=nil;C3(on) end
task.spawn(function()
local function K5(n)
if not n then return "—" end
for _,O6 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return O6=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,O6) end
n=n/1000
end
return "999+ Qi"
end
local function Oc(G0)
local S7,zf=G0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local K0=tonumber(S7)
if K0 then return K0*(({k=1e3,m=1e6,b=1e9,t=1e12})[zf] or 1) end
end
local L5,I5={},0
local Pc,p8,L2=nil,{},{}
local function Qc()
for _,v in ipairs(L2) do v:Disconnect() end
table.clear(L2);table.clear(p8);table.clear(L5)
end
C1.Destroying:Connect(Qc)
local function Rc(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then p8[v]=true end
end
local function Af(k0,b0)
if not k0 or not k0.Enabled then return end
if k0~=Pc then
Qc()
Pc=k0;I5=0
L2[1]=k0.DescendantAdded:Connect(Rc)
L2[2]=k0.DescendantRemoving:Connect(function(v) p8[v]=nil end)
for _,v in ipairs(k0:GetDescendants()) do Rc(v) end
end
if (not L5[1] or not L5[2]) and b0>=I5 then
I5=b0+1
local Sc=k0.AbsoluteSize.X/2
for v in pairs(p8) do
local c0=v.AbsolutePosition
if c0.Y< -60 or c0.Y>100 or math.abs(c0.X-Sc)>370 then continue end
if Oc(v.ContentText) then
local w1=c0.X+v.AbsoluteSize.X/2<Sc and 2 or 1
L5[w1]=v
end
end
end
local function F5(i)
local v=L5[i]
if not v or not v:IsDescendantOf(k0) then L5[i]=nil;return nil end
local v0=v
while v0 and v0~=k0 do
if v0:IsA("GuiObject") and not v0.Visible then return 0 end
v0=v0.Parent
end
return Oc(v.ContentText) or 0
end
return F5(1),F5(2)
end
local at=os.clock()
local M5,N5
local Tc,Uc,ma,na=0,0,0,0
while a0.scriptEnabled do
local b0=os.clock()
local E5=b0-at
if M5 then Tc+=M5*E5; ma+=E5 end
if N5 then Uc+=N5*E5; na+=E5 end
at=b0
M5,N5=Af(m2(),b0)
if M5 then a0.peakPollen=math.max(a0.peakPollen or 0,M5) end
if N5 then a0.peakHoney=math.max(a0.peakHoney or 0,N5) end
if not a0.minimized and a0.activeTab=="farm" then
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local Vc=k0 and D8(k0)
local Wc=a0.autoFarm and not N2 and not a0.usingStation
local h0=Wc and not i2 and not a0.talking and Vc==a0.field() and Vc
local Y6
if Wc and a0.autoQuest then
if a0.talking then Y6=a0.dialogQuest
elseif not i2 and a0.questField and not j1 then Y6=a0.plannedQuest end
end
m0(t4,J1[1] or "Chưa chọn")
m0(ff,h0 or "Không farm")
m0(P0,Y6 and U0[Y6] and Y6 or "Không làm")
m0(G5,'P/s '..K5(M5)..'  <font color="#FFD053">H/s '..K5(N5)..'</font>')
m0(L6[1],K5(ma>0 and Tc/ma))
m0(L6[2],K5(na>0 and Uc/na))
m0(L6[3],K5(a0.peakPollen));m0(L6[4],K5(a0.peakHoney))
end
task.wait(0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(U0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,O2=pcall(G3)
if not ok then
a0.questField=nil;j1=nil;l1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",O2) end
end
end
task.wait(1)
end
end)
end
cf()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (N2 and 0.15 or 0.05) or (f0.standalone and (f0.red or f0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or f0.autoBooster or f0.autoDispenser then
local X0=j0.Character
local h=X0 and X0:FindFirstChildOfClass("Humanoid")
local r=X0 and X0:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if f0.standalone and (f0.red or f0.mobs) and not N2 then
local c=j0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not t2:GetFocusedTextBox() then
local _,f=Z4(r)
if not A0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local X0 = j0.Character
if not X0 then continue end
local s0 = X0:FindFirstChild("HumanoidRootPart")
local Q0 = X0:FindFirstChild("Humanoid")
if not s0 or not Q0 or Q0.Health <= 0 then continue end
if a0.talking then continue end
if not K9 then
K9 = true
Gb(Q0, s0)
end
if i2 then
if N2 then continue end
N2 = true
local C2=v1
task.spawn(function()
local ok, O2 = pcall(function()
local c2 = j0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local o4 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not o4 or o4.Health <= 0 then return end
local B2 = j0:FindFirstChild("SpawnPos")
if not B2 or (B2.Value.Position - u7).Magnitude < 1 then
Gb(o4, h2)
B2 = j0:FindFirstChild("SpawnPos")
if not B2 or (B2.Value.Position - u7).Magnitude < 1 then
m0(z0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local E0 = B2.Value.Position
local function Z6()
local c = j0.Character
local Q0 = c and c:FindFirstChild("Humanoid")
return C2~=v1 or not a0.autoFarm or not a0.scriptEnabled or (not i2 and not f0.balloon) or c~=c2 or not Q0 or Q0.Health <= 0
end
local function Bf()
local c = j0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - E0).Magnitude <= 50 then return {} end
local Xc = D8(h) or (#J1 > 0 and a0.field() or nil)
return Xc and he(Xc, h.Position) or {}
end
a0.airTravel(o4,h2,E0,"Hive",Z6)
if Z6() then return end
if not k9(o4,h2,Bf(),E0,"🍯 Full → về hive",Z6) then return end
if Z6() or (h2.Position-E0).Magnitude>8 then return end
o4:MoveTo(h2.Position)
local Cf=8
local Df  = 8
local Ef = 6
local Ff     = 3
local Yc = T5.Value
local q8 = 0
local Zc  = Df
local oa    = 0
m0(z0,"Đang nộp phấn...")
task.wait(0.25)
if Z6() then return end
if E9()~="running" then v5() end
local a7,B1
local ad=os.clock()
while task.wait(0.25) do
if C2~=v1 or not a0.scriptEnabled or not a0.autoFarm or j0.Character~=c2
or not h2.Parent or o4.Health<=0 then return end
if (h2.Position-E0).Magnitude>Cf+2 then
a7=nil
o4:MoveTo(E0)
m0(z0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local O4=T5.Value
local M2
if f0.balloon then M2=Te(E0) end
local v2
v2,a7=Ue(O4,f0.balloon,M2,b0,a7)
if v2 then
i2=false
m0(z0,"Đã nộp xong • Quay lại ruộng")
break
end
local f1=O4<Yc or (M2 and B1 and M2<B1)
Yc,B1=O4,M2
if f1 then
q8=0; oa=0; Zc=Ef
else
q8+=0.25
end
local p0="Phấn "..math.floor(O4)
if f0.balloon then
p0..="  •  Balloon "..(M2 and tostring(M2) or "chưa đọc được")
if a7 then p0..="  •  Xác nhận hết" end
end
m0(z0,p0)
if not a7 and q8>=Zc and b0-ad>=8 then
local X1=E9()
if X1=="start" or (O4>0 and X1==nil and oa<Ff) then
v5(); ad=b0; oa+=1; q8=0
elseif X1~="running" then
m0(z0,p0.."  •  Kiểm tra nút E")
end
end
end
end)
if not ok then
warn("❌ Lỗi khi nộp phấn:", O2)
end
N2 = false
end)
continue
end
if N2 then continue end
if a0.turnQuest(Q0,s0) then continue end
if a0.visitStation(Q0,s0) then continue end
if not a0.field() then
m0(z0,"Chưa chọn field nào")
Q0:MoveTo(s0.Position)
continue
end
if a0.field() ~= Jb then
Jb = a0.field();F7=true;a0.middleRoot=nil
A0.reset()
table.clear(j5)
table.clear(v4)
end
local H0, d1 = Fb()
if not b2(s0.Position,d1) then H0=nil end
if H0 then a0.middleRoot=nil end
if H0 and a0.checkSpawn(Q0,s0,H0) then continue end
if not H0 then
local Q2, pa = Fb()
if not Q2 then
m0(z0,"Không tìm thấy field")
continue
end
if b2(s0.Position, pa) then continue end
local n6   = pa.pos
local K2 = function() return not a0.autoFarm or i2 or a0.field()~=Q2 end
if Q2~="Pepper Patch" or a0.middleRoot~=s0 or a0.middleTrip~=v1 then
a0.airTravel(Q0,s0,n6,Q2,K2)
end
if K2() or not s0.Parent or Q0.Health<=0 then continue end
if b2(s0.Position,pa) then A0.reset();continue end
if a0.route35(Q0,s0,Q2,n6,K2) or K2() then continue end
if (Q2=="Pepper Patch" or Q2=="Coconut Field") and (s0.Position.Y<66 or s0.Position.Z<423 or a0.middleRoot==s0) then task.wait(0.35);continue end
local R0      = nil
local qa = D8(s0)
if qa and qa ~= Q2 then
R0 = fe(qa, Q2, s0.Position)
end
if not R0 then
R0 = ge(Q2, s0.Position)
end
k9(Q0, s0, R0, n6,
"→ Đến field: " .. Q2, K2,Q2=="Stump Field")
continue
end
if A0.step(Q0,s0,d1) then A0.stopPatrol(); continue end
ve(Q0, s0, d1, H0)
if not a0.autoFarm or i2 or a0.field()~=H0 or not s0.Parent or Q0.Health<=0 then A0.stopPatrol();continue end
local a2, d0, sa = R7(s0, d1, nil)
if not a2 then
m0(z0,"[" .. H0 .. "] Đang di chuyển trong ruộng")
A0.patrol(Q0,s0,d1)
continue
end
A0.stopPatrol()
local C2=v1
local bd,ta,y4=os.clock()+0.05,0,0
local B1,C0,f1,dd,ed
local function E4(c0,q,b0)
local dx,dz=q.X-c0.X,q.Z-c0.Z
local d=math.sqrt(dx*dx+dz*dz)
local z3=math.clamp(Q0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local q0=Vector3.new(q.X+dx*z3,c0.Y,q.Z+dz*z3)
if not b2(q0,d1) or not A0.safe(c0,q0) then q0=q end
Q0:MoveTo(q0)
dd,ed=q,b0
end
local function r8(t,n,T1)
a2,d0,sa=t,n,T1
y4=os.clock()
ta=y4+0.1
B1,C0,f1=s0.Position,math.huge,y4
E4(B1,t.Position,y4)
m0(z0,"["..H0.."] "..n..(T1 and " ?" or ""))
end
r8(a2,d0,sa)
while a0.scriptEnabled do
R2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or v1~=C2 or i2
or a0.field()~=H0 or not s0.Parent or Q0.Health<=0 or j0.Character~=X0 then break end
if a0.stationDue(s0) then break end
local b0=os.clock()
local c0=s0.Position
if not b2(c0,d1) then break end
local s8=not c4.allowed(a2,b0)
local d4,t8=false,false
if not s8 then
local q=a2.Position
local dx,dz=c0.X-B1.X,c0.Z-B1.Z
local t5=dx*dx+dz*dz
local u=1
if t5>0.0001 and t5<400 then
u=math.clamp(((q.X-B1.X)*dx+(q.Z-B1.Z)*dz)/t5,0,1)
end
local x,z=B1.X+u*dx-q.X,B1.Z+u*dz-q.Z
local y=B1.Y+u*(c0.Y-B1.Y)-q.Y
local A1=x*x+z*z
d4=A1+y*y<16 or (A1<2.25 and math.abs(y)<5)
t8=not b2(q,d1) or not A0.safe(c0,q)
local d=math.sqrt((c0.X-q.X)^2+(c0.Z-q.Z)^2)
if d<C0-0.4 then C0,f1=d,b0 end
if not d4 and not t8 and b0-ed>=0.14 and
((dd-q).Magnitude>1.5 or b0-f1>=0.14) then E4(c0,q,b0) end
end
B1=c0
local fd=b0-y4>ce or b0-f1>0.38
local u8=s8 or d4 or t8 or fd
if s8 or d4 then
if d4 then c4.mark(a2,true) end
A0.tokenTurn()
end
if fd and not (s8 or d4 or t8) then c4.mark(a2,false) end
local b7
if u8 or b0>=bd then
bd=b0+0.05
if A0.step(Q0,s0,d1,u8 and a2 or nil) then break end
b7=A0.preferred
end
if not u8 and b7 and b7[1]~=a2 then
r8(b7[1],b7[2],true)
elseif u8 then
local t,n,p=R7(s0,d1,a2)
if not t then
m0(z0,"["..H0.."] Đang di chuyển trong ruộng")
A0.patrol(Q0,s0,d1)
break
end
r8(t,n,p)
elseif not sa and b0>=ta then
ta=b0+0.1
local t,n,p=R7(s0,d1,a2)
if t and p then r8(t,n,p) end
end
end
end
end)
d5.MouseButton1Click:Connect(a8)
a0.connect(t2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or t2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then a8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
R3="Settings"
local c7="bss_field_v3_"..tostring(j0.UserId)..".json"
local v8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function ua(c9)
if v8 and not c9 then return false end
f0.hold=f0.hold or 0.18
if not writefile then return false end
local o0={version=3,theme=a0.theme,userId=j0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
khoangcachpart=a0.khoangcachpart,autoSp=q7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=J1[1],discovered=table.clone(i1.extra),tokenPriority={},misc=table.clone(f0),panel=a0.farmPanel}
for _,t in ipairs(T3) do o0.tokenPriority[t.id]=t.priority end
local ok,O2=pcall(function()
if a0.sameData(o0,a0.savedData) and isfile and isfile(c7) then return end
local I1=y8:JSONEncode(o0)
writefile(c7,I1)
a0.savedData=y8:JSONDecode(I1)
end)
if not ok then warn(O2) end
return ok
end
local function Gf()
if not readfile or not isfile then return nil end
local ok,o0=pcall(function()
local R0=isfile(c7) and c7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(R0) then
local I1=readfile(R0)
local gd=y8:JSONDecode(I1)
if R0==c7 then a0.savedData=gd end
return gd
end
end)
if not ok then error(o0,0) end
if o0~=nil and type(o0)~="table" then error("Invalid settings",0) end
if o0 and o0.userId and o0.userId~=j0.UserId then return nil end
return o0
end
local function Hf(o0)
if not o0 then return false end
a0.applyTheme(o0.theme)
local function va(x,f2,If)
return type(x)=="number" and math.clamp(x,1,If) or f2
end
a0.walkSpeed=va(o0.walkSpeed,a0.walkSpeed,Q5.maxWalkSpeed)
a0.jumpPower=va(o0.jumpPower,a0.jumpPower,Q5.maxJumpPower)
a0.khoangcachpart=va(o0.khoangcachpart,a0.khoangcachpart,50)
a5.Text=tostring(a0.walkSpeed); b5.Text=tostring(a0.jumpPower); X5.Text=tostring(a0.khoangcachpart)
a0.movementReady=false
a0.setOutsideOnly(o0.outsideOnly==true)
a0.setSpeed(o0.speedOn~=false)
a0.setJump(o0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local d7=type(o0.misc)=="table" and o0.misc or {}
f0.hold=d7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(d7)
for k,C3 in pairs(ui.set) do C3(d7[k]==true or (k=="air" and d7.air==nil)) end
for k,b6 in pairs(ui.boxes) do b6(d7[k]) end
Pd(o0.autoSp==true)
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
for d0,on in pairs(o0.questChoices) do if type(d0)=="string" and on==true then a0.questChoices[d0]=true end end
end
table.clear(J1)
if a1[o0.selectedField] then table.insert(J1,o0.selectedField) end
for d0,b in pairs(o7) do b.BackgroundColor3=d0==J1[1] and S3 or n2 end
if type(o0.discovered)=="table" then
for id,d0 in pairs(o0.discovered) do
if type(d0)=="string" and #d0<=32 then i1.insert(id,d0,false,true) end
end
end
if type(o0.tokenPriority)=="table" then
for _,b in ipairs(q2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=T3[b.LayoutOrder]
if t and type(o0.tokenPriority[t.id])=="boolean" then
t.priority=o0.tokenPriority[t.id]
R5[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and S3 or n2
end
end
end
local k4=o0.panel~="field"
a0.farmPanel=k4 and "token" or "field"
q2.Visible=k4;r2.Visible=not k4
x2.BackgroundColor3=k4 and f7 or n2
y2.BackgroundColor3=k4 and n2 or g7
F7=true
A0.reset()
return true
end
do
local u=UDim2.fromOffset
y1(O1,18,10,226,24,"CẤU HÌNH",true)
do
local w0=Color3.fromRGB
local O5={{"Navy · Mặc định",table.clone(e0)},
{"Biển sâu",{w0(11,19,43),w0(240,249,249),w0(47,66,92),w0(23,31,58),w0(54,102,118),w0(211,238,237),w0(16,25,50)}},
{"Thạch anh",{w0(41,0,68),w0(253,252,248),w0(116,32,108),w0(68,0,99),w0(146,95,139),w0(250,247,234),w0(53,0,82)}},
{"Ngọc bích",{w0(9,35,40),w0(245,249,245),w0(34,109,82),w0(15,68,67),w0(69,127,107),w0(224,237,226),w0(12,51,52)}},
{"Rượu vang",{w0(44,44,44),w0(254,254,254),w0(85,45,74),w0(105,53,71),w0(179,136,151),w0(252,252,252),w0(72,48,56)}},
{"Đồng cổ",{w0(15,48,64),w0(252,246,243),w0(131,97,91),w0(52,64,80),w0(132,107,104),w0(245,228,220),w0(33,56,72)}},
{"Rừng đêm",{w0(27,33,26),w0(253,251,247),w0(113,142,85),w0(75,98,53),w0(156,164,110),w0(250,244,232),w0(50,64,38)}},
{"Dung nham",{w0(40,9,5),w0(253,239,234),w0(159,15,10),w0(92,10,4),w0(164,39,13),w0(248,208,193),w0(64,9,4)}}}
local wa=e1(O1,u(254,6),u(224,30),"")
local n0=Instance.new("Frame",O1)
n0.Position=u(10,38)
n0.Size=u(476,222)
n0.ZIndex=50
n0.BorderSizePixel=0
n0.Active=true
n0.Visible=false
F0(n0)
a0.shade(n0,7,1,78)
local d6={}
function a0.applyTheme(id)
if type(id)~="number" or not O5[id] then id=1 end
n0.Visible=false
if a0.theme==id then return end
local p=O5[id][2]
if a0.theme or id~=1 then
local function m0(o,k)
local f2=o[k]
for i,v in ipairs(e0) do
if f2==v then o[k]=p[i];return end
end
end
for _,o in ipairs(C1:GetDescendants()) do
if o:IsA("GuiObject") then
m0(o,"BackgroundColor3")
if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then m0(o,"TextColor3") end
if o:IsA("TextBox") then m0(o,"PlaceholderColor3") end
if o:IsA("ScrollingFrame") then m0(o,"ScrollBarImageColor3") end
if o:IsA("ImageLabel") or o:IsA("ImageButton") then m0(o,"ImageColor3") end
elseif o:IsA("UIStroke") then m0(o,"Color") end
end
for i,v in ipairs(p) do e0[i]=v end
S3,n2,f7,g7=p[3],p[4],p[3],p[3]
for g,hd in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[hd[1]],p[hd[2]]) end
end
end
a0.theme=id
wa.Text="Màu giao diện  ·  "..O5[id][1].."  ▾"
wa.TextSize=13
for i,b in ipairs(d6) do
b.Text=(i==id and "✓  " or "")..O5[i][1]
b.TextColor3=O5[i][2][2]
end
end
for i,m4 in ipairs(O5) do
local k=i-1
local b=e1(n0,u(10+k%2*232,10+math.floor(k/2)*52),u(224,46),"")
d6[i]=b
b.ZIndex=51
b.TextSize=15
local Y2=Instance.new("Frame",n0)
Y2.Size=b.Size
Y2.Position=b.Position
Y2.ZIndex=51
Y2.BackgroundColor3=Color3.new(1,1,1)
Y2.BorderSizePixel=0
F0(Y2)
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",Y2)
g.Color=ColorSequence.new(m4[2][1],m4[2][3])
g.Rotation=8
b.Activated:Connect(function() a0.applyTheme(i) end)
end
wa.Activated:Connect(function() n0.Visible=not n0.Visible end)
a0.applyTheme(1)
end
y1(O1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,Jf=T2(O1,u(435,225),u(40,20),false,function(v) f0.standalone=v end)
ui.set.standalone=Jf
local xa=U5(O1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
f0.delay=math.clamp(tonumber(v) or f0.delay,0.12,1)
xa.Text=string.format("%.2f",f0.delay)
end
ui.boxes.delay(f0.delay)
xa.FocusLost:Connect(function() ui.boxes.delay(xa.Text) end)
y1(O1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,I6=T2(O1,u(435,77),u(40,20),true,function(on) f0.air=on end)
ui.set.air=I6
y1(O1,18,106,400,22,"Speed chỉ ngoài field")
local _,Kf=T2(O1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=Kf
local jd=e1(O1,u(18,140),u(222,38),"Lưu cấu hình")
jd.BackgroundColor3=S3
local Lf=e1(O1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local d3=y1(O1,18,192,466,25,"",true)
y1(O1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function Mf()
local o0=Gf()
if o0 and a0.autoFarm then a8() end
d3.Text=Hf(o0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function kd()
local ok,S4=pcall(Mf)
v8=not ok
if not ok then
d3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(S4))
end
end
jd.Activated:Connect(function()
local ld=ua(true)
if ld then v8=false end
d3.Text=ld and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
Lf.Activated:Connect(kd)
kd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not v8 and not ua() then d3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(W5.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
W5.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
k7.MouseButton1Click:Connect(function()
ua()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
local p = workspace:FindFirstChild(P5); if p then p:Destroy() end
C1:Destroy()
end)
L8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(a5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,Q5.maxWalkSpeed); a5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
M8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(b5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,Q5.maxJumpPower); b5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
Ha.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(X5.Text); if not v then return end
a0.khoangcachpart = math.clamp(v,1,50); X5.Text = tostring(a0.khoangcachpart)
local p = workspace:FindFirstChild(P5)
if p then
local X0 = j0.Character
local m1 = X0 and X0:FindFirstChild("Head")
if m1 then p.CFrame = m1.CFrame * CFrame.new(0,a0.khoangcachpart,0) end
end
end)
do
local L0={}
function a0.refreshLocate()
local md={}
local function w8(u0,M0,m5)
if not u0 or not u0:IsA("BasePart") then return end
md[u0]=true
Yd(u0,M0,m5)
end
if L0.vic then
local m5=Color3.fromRGB(255,124,144)
local nd=Y4:FindFirstChild("WaitingThorn")
if nd then w8(nd,"Vicious Thorn",m5)
else
for _,a3 in ipairs(q4:GetChildren()) do
if a3:IsA("Model") and a3.Name:lower():find("vicious") then
w8(t7(a3),"Vicious · Lv "..(a3.Name:match("%d+") or "?"),m5)
end
end
end
end
if L0.windy then
w8(i7:FindFirstChild("Windy"),"Windy · Lv "..(Zd() or "?"),Color3.fromRGB(103,202,255))
end
if L0.stickers then
local n=0
for _,u0 in ipairs(S5:GetChildren()) do
if u0.Name=="HiddenStickerPart" then
n+=1
w8(u0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for u0 in pairs(a0.markers) do if not md[u0] then l5(u0) end end
end
local function ya(n1,l0)
local d3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
n1.Activated:Connect(function()
if a0.minimized then return end
local on=not L0[l0]
L0[l0]=on or nil
p4:Create(n1.Thumb,d3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
p4:Create(n1,d3,{BackgroundColor3=on and e0[3] or e0[5]}):Play()
a0.refreshLocate()
end)
end
ya(Bd,"vic")
ya(Cd,"windy")
ya(Dd,"stickers")
task.spawn(function()
while a0.scriptEnabled do
if next(L0) then a0.refreshLocate() end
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
Ia.MouseButton1Click:Connect(function()
if a0.minimized or workspace:FindFirstChild(P5) then return end
local X0 = j0.Character or j0.CharacterAdded:Wait()
local m1 = X0:WaitForChild("Head"); local k0 = X0:WaitForChild("HumanoidRootPart")
local u0 = Instance.new("Part")
u0.Name = P5; u0.Size = Vector3.new(6,0.5,6)
u0.Material = Enum.Material.Neon; u0.Color = Color3.fromRGB(0,255,0)
u0.Anchored = true; u0.CanCollide = true
u0.CFrame = m1.CFrame * CFrame.new(0,a0.khoangcachpart,0)
u0.Parent = workspace
p4:Create(k0, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
CFrame = u0.CFrame * CFrame.new(0,3,0)
}):Play()
end)
m7.MouseButton1Click:Connect(function()
if a0.minimized then return end
local p = workspace:FindFirstChild(P5); if p then p:Destroy() end
end)
end
local ok,O2=pcall(h1)
za()
if not ok then
if x8 then x8:Destroy() end
local P3="BeeField ["..R3.."] "..tostring(O2)
warn(P3)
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
b.Text=P3
b.Activated:Connect(function() n0:Destroy() end)
n0.Name="BeeFieldError"
n0:SetAttribute("BeeFieldManaged",true)
n0.ResetOnSpawn=false
end
end
