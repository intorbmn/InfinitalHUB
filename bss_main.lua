local P3,pg,r8="Start"
local v3
local function va()
if v3 then v3:Destroy() v3=nil end
end
local function U4(k0,d0)
P3=d0
local N0=k0:FindFirstChild(d0) or k0:WaitForChild(d0,15)
if not N0 and pg then
v3=Instance.new("ScreenGui")
v3.Name="BeeFieldLoading"
v3.ResetOnSpawn=false
v3.DisplayOrder=500
local m0=Instance.new("TextLabel",v3)
m0.Size=UDim2.fromOffset(330,36)
m0.Position=UDim2.fromOffset(12,90)
m0.BackgroundColor3=Color3.fromRGB(17,45,78)
m0.TextColor3=Color3.fromRGB(249,247,247)
m0.Text="BeeField • Đang chờ "..d0
v3.Parent=pg
end
if not N0 then N0=k0:WaitForChild(d0,75) end
va()
if not N0 then error("Thiếu "..d0.." sau 90 giây",0) end
return N0
end
local function a7(k0,d0)
local V0=k0:FindFirstChild(d0)
if V0 then return V0 end
warn("BeeField: missing "..d0)
return Instance.new("Folder")
end
local function f1()
local wa    = game:GetService("Players")
local q2        = game:GetService("UserInputService")
local l4 = game:GetService("TweenService")
local Q2 = game:GetService("RunService")
local s8 = game:GetService("HttpService")
local v2
pcall(function() v2=game:GetService("VirtualInputManager") end)
local j0=wa.LocalPlayer
P3="LocalPlayer"
if not j0 then
local w3=os.clock()+60
repeat
task.wait(0.1)
j0=wa.LocalPlayer
until j0 or os.clock()>=w3
if not j0 then error("LocalPlayer unavailable",0) end
end
pg=U4(j0,"PlayerGui")
local t8=pg:FindFirstChild("BeeFieldError")
if t8 and t8:GetAttribute("BeeFieldManaged")==true then t8:Destroy() end
local L5 = "HeadPlatform_" .. j0.UserId
local M5 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(17,45,78),Color3.fromRGB(249,247,247),Color3.fromRGB(63,114,175),Color3.fromRGB(26,65,107),Color3.fromRGB(52,94,142),Color3.fromRGB(219,226,239),Color3.fromRGB(21,55,94)}
local m4  = e0[3]
local r2 = e0[4]
local u8 = e0[3]
local v8 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local Q3 = {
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
local N5, b7 = {}, {}
local g1={byId={},extra={}}
function g1.texture(G1)
if type(G1)~="string" then return nil end
local n=G1:match("[?&]id=(%d+)") or G1:match("^rbxassetid://(%d+)$") or G1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function g1.insert(G1,d0,R1,x3)
local id=g1.texture(G1)
if not id then return end
if g1.byId[id] then return g1.byId[id] end
if x3 and #Q3>=400 then return end
local t={id=id,name=d0 or ("ID "..id:sub(-7)),priority=R1==true,emoji=""}
table.insert(Q3,t)
g1.byId[id]=t
if x3 then g1.extra[id]=t.name end
N5[id]=t.priority or nil
if not x3 then b7[id]=t.name end
if g1.draw then g1.draw(t,#Q3) end
return t
end
function g1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local w8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not w8 or not w8:IsA("Decal") then return end
local id=g1.texture(w8.Texture)
if not id or g1.byId[id] then return end
local w1=x:GetAttribute("TokenType")
if type(w1)~="string" or #w1>32 or w1=="" then w1=nil end
g1.insert(id,w1,false,true)
end
for _, t in ipairs(Q3) do
if t.priority then
N5[t.id] = true
end
b7[t.id] = t.emoji .. " " .. t.name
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
local H1 = {}
local x8 = U4(workspace,"Collectibles")
local xa = U4(workspace,"Particles")
local c7 = a7(workspace,"NPCBees")
local O5 = a7(workspace,"HiddenStickers")
local V4 = a7(xa,"WTs")
local n4 = a7(workspace,"Monsters")
local ya = U4(j0,"CoreStats")
local P5 = U4(ya,"Pollen")
local y8 = U4(ya,"Capacity")
P3="UI"
do
local R2=workspace:FindFirstChild("FlowerZones")
if R2 then
for d0,n0 in pairs(Z0) do
local l2=R2:FindFirstChild(d0)
if l2 and l2:IsA("BasePart") then
n0.zone=l2
n0.pos=l2.Position
end
end
end
end
local function Z1(c0, h0)
if not h0 then return false end
if h0.zone and h0.zone.Parent then
local l2=h0.zone
local p=l2.CFrame:PointToObjectSpace(c0)
return math.abs(p.X)<=l2.Size.X/2 and math.abs(p.Z)<=l2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(c0.Y-h0.pos.Y)>=15 then return false end
local kd = math.abs(c0.X - h0.pos.X)
local ld = math.abs(c0.Z - h0.pos.Z)
return kd <= h0.sizeX / 2 and ld <= h0.sizeZ / 2
end
local function W4(r0)
local c0 = r0.Position
for d0, n0 in pairs(Z0) do
if Z1(c0, n0) then return d0, n0 end
end
return nil, nil
end
local function z8(r0)
local n, _ = W4(r0)
return n
end
local function p0(m0,J0)
if m0.Text~=J0 then m0.Text=J0 end
end
local function A8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function G0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function S2(e1, c0, a2, md, za)
local o4 = Instance.new("Frame")
o4.Size = a2
o4.Position = c0
o4.BackgroundTransparency = 1
o4.Parent = e1
local m1 = Instance.new("Frame")
m1.Size = UDim2.new(1, 0, 1, 0)
m1.BackgroundColor3 = e0[5]
m1.BorderSizePixel = 0
m1.Parent = o4
G0(m1, 999)
local b2 = Instance.new("Frame")
b2.Size = UDim2.new(1, -4, 1, -4)
b2.BackgroundColor3 = e0[2]
b2.BorderSizePixel = 0
b2.AnchorPoint = Vector2.new(0, 0.5)
b2.Parent = m1
G0(b2, 999)
local B8 = Instance.new("UIAspectRatioConstraint", b2)
B8.AspectRatio = 1
B8.AspectType = Enum.AspectType.ScaleWithParentSize
B8.DominantAxis = Enum.DominantAxis.Height
local J0 = md or false
local function nd(on)
local od = m1.AbsoluteSize.X
local pd  = m1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, od - pd - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function C8(on, qd)
J0 = on
local Aa  = nd(on)
local Ba = on and e0[3] or e0[5]
if qd then
local b3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
l4:Create(b2,  b3, {Position = Aa}):Play()
l4:Create(m1, b3, {BackgroundColor3 = Ba}):Play()
else
b2.Position = Aa
m1.BackgroundColor3 = Ba
end
if za then za(J0) end
end
local S0 = Instance.new("TextButton")
S0.Size = UDim2.new(1, 0, 1, 0)
S0.BackgroundTransparency = 1
S0.Text = ""
S0.Parent = o4
S0.MouseButton1Click:Connect(function()
C8(not J0, true)
end)
task.defer(function()
C8(J0, false)
end)
return o4, function(rd) C8(rd, true) end
end
local function h1(e1, c0, a2, E0)
local b = Instance.new("TextButton", e1)
b.Position, b.Size, b.Text = c0, a2, E0
A8(b); return b
end
local function Q5(e1, c0, a2, ph)
local b = Instance.new("TextBox", e1)
b.Position, b.Size = c0, a2
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
A8(b); return b
end
local function d7(e1, c0, a2, E0)
local l = Instance.new("TextLabel", e1)
l.Position, l.Size, l.Text = c0, a2, E0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
A8(l); return l
end
local function D8(e1, sd)
local u=UDim2.fromOffset
local I1=Instance.new("Frame",e1)
I1.Size=u(218,76)
I1.BackgroundColor3=e0[7]
I1.BorderSizePixel=0
G0(I1,10)
local R5=e0[2]
local function m0(x,y,w,h,L0,a2,c3)
local l=Instance.new("TextLabel",I1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=L0;l.TextColor3=c3;l.TextSize=a2;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
m0(13,6,130,28,sd,15,R5)
local q0=m0(142,10,64,21,"",11,e0[2])
q0.TextXAlignment=Enum.TextXAlignment.Center
q0.BackgroundTransparency=0
G0(q0,7)
m0(13,38,90,28,"Locate",13,e0[6])
local m1=Instance.new("TextButton",I1)
m1.Size=u(48,24);m1.Position=u(158,40)
m1.Text="";m1.AutoButtonColor=false;m1.BackgroundColor3=e0[5]
G0(m1,12)
local b2=Instance.new("Frame",m1)
b2.Name="Thumb";b2.Size=u(18,18);b2.Position=u(3,3)
b2.BackgroundColor3=e0[2];b2.BorderSizePixel=0
G0(b2,9)
return I1,q0,m1
end
local J1 = Instance.new("ScreenGui", pg)
r8=J1
J1.Name = "PlayerControlUI"; J1.ResetOnSpawn = false
do
local E8,F8={},{}
a0.markers=F8
function a0.connect(td,ud)
table.insert(E8,td:Connect(ud))
end
local function vd()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(E8) do c:Disconnect() end
table.clear(E8)
for _,p4 in pairs(F8) do
p4.ind:Destroy()
end
table.clear(F8)
end
J1.Destroying:Connect(vd)
J1:SetAttribute("BeeFieldManaged",true)
for _,s2 in ipairs(J1.Parent:GetChildren()) do
if s2~=J1 and s2.Name==J1.Name and s2:GetAttribute("BeeFieldManaged")==true then s2:Destroy() end
end
end
local y3 = Instance.new("Frame", J1)
y3.Size = UDim2.fromOffset(500,35)
y3.Position = UDim2.fromScale(0.2, 0.075)
function a0.shade(f,a,b,wd)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=wd
end
y3.BorderSizePixel=0
G0(y3)
a0.shade(y3,1,3,8)
local L0 = Instance.new("TextLabel", y3)
L0.Size = UDim2.new(1,0,0,35); L0.Position = UDim2.new(0,0,0,0)
L0.BackgroundTransparency=1
L0.Text = "fnnguyen's Script - Bee Swarm Simulator  ·  Navy 57"
L0.TextColor3 = e0[2]; L0.Font = Enum.Font.GothamBold
L0.TextSize = 16; L0.TextTransparency = 0
L0.TextXAlignment = Enum.TextXAlignment.Left
G0(L0)
local e7 = h1(L0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
e7.BackgroundColor3 = e0[1]; e7.Font = Enum.Font.GothamBold; e7.TextColor3=Color3.fromRGB(255,141,151)
local S5 = h1(L0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
S5.BackgroundColor3 = e0[1]; S5.Font = Enum.Font.GothamBold; S5.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",y3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local R3 = Instance.new("Frame", a0.body)
R3.Size = UDim2.new(1,0,0,30); R3.Position = UDim2.fromOffset(0,0)
R3.BackgroundColor3 = e0[7]; R3.BorderSizePixel = 0
local d3 = Instance.new("TextButton", R3)
d3.Size = UDim2.new(0.25,0,1,0); d3.Position = UDim2.new(0,0,0,0)
d3.Text = "⚙ Main"; d3.Font = Enum.Font.GothamBold
d3.TextSize = 13; d3.TextColor3 = e0[2]
d3.BackgroundColor3 = e0[3]; d3.BorderSizePixel = 0
local f3 = Instance.new("TextButton", R3)
f3.Size = UDim2.new(0.25,0,1,0); f3.Position = UDim2.new(0.25,0,0,0)
f3.Text = "🍯 Farm"; f3.Font = Enum.Font.GothamBold
f3.TextSize = 13; f3.TextColor3 = e0[2]
f3.BackgroundColor3 = e0[1]; f3.BorderSizePixel = 0
local g3 = Instance.new("TextButton", R3)
g3.Size = UDim2.new(0.25,0,1,0); g3.Position = UDim2.new(0.5,0,0,0)
g3.Text = "Misc"; g3.Font = Enum.Font.GothamBold
g3.TextSize = 13; g3.TextColor3 = e0[2]
g3.BackgroundColor3 = e0[1]; g3.BorderSizePixel = 0
local h3 = Instance.new("TextButton", R3)
h3.Size = UDim2.new(0.25,0,1,0); h3.Position = UDim2.new(0.75,0,0,0)
h3.Text = "Setting"; h3.Font = Enum.Font.GothamBold
h3.TextSize = 13; h3.TextColor3 = e0[2]
h3.BackgroundColor3 = e0[1]; h3.BorderSizePixel = 0
local i3 = Instance.new("Frame", a0.body)
i3.Size = UDim2.new(1,0,0,270); i3.Position = UDim2.fromOffset(0,30)
i3.BackgroundColor3 = e0[1]; i3.BorderSizePixel = 0
a0.shade(i3,7,1,78);G0(i3)
local S1 = Instance.new("Frame", i3)
S1.Size=UDim2.fromScale(1,1);S1.BackgroundTransparency=1;S1.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
local H0=Instance.new("Frame",S1)
H0.Size=u(246,v[2]);H0.Position=u(12,v[1])
H0.BorderSizePixel=0;H0.BackgroundColor3=e0[7]
G0(H0,10)
local L0=d7(H0,u(12,6),u(214,23),v[3])
L0.BackgroundTransparency=1;L0.TextXAlignment=Enum.TextXAlignment.Left
L0.TextColor3=e0[2];L0.TextSize=14
end
end
local S3 = Instance.new("Frame", S1)
S3.Name = "BeeContainer"
S3.Position=UDim2.fromOffset(270,12);S3.Size=UDim2.fromOffset(218,246)
S3.BackgroundTransparency = 1
local G8 = Instance.new("UIListLayout", S3)
G8.Padding=UDim.new(0,9);G8.HorizontalAlignment=Enum.HorizontalAlignment.Center
G8.SortOrder = Enum.SortOrder.LayoutOrder
local X4  = Q5(S1, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local H8  = h1(S1, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local Y4  = Q5(S1, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local I8  = h1(S1, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local O0,Z4,a1,d2={},{},{},nil
local function z3(l0)
if a1[l0]~=nil and O0.Parent and O0[l0]==a1[l0] then
O0[l0]=Z4[l0]
end
if l0=="JumpPower" and d2~=nil then
if O0.Parent and O0.UseJumpPower then O0.UseJumpPower=d2 end
d2=nil
end
a1[l0],Z4[l0]=nil,nil
end
function a0.releaseMovement()
z3("WalkSpeed")
z3("JumpPower")
end
local function Ca(l0,G2,J0,f7)
if not G2 then z3(l0);return end
if l0=="JumpPower" then
if d2==nil then d2=O0.UseJumpPower end
if not O0.UseJumpPower then O0.UseJumpPower=true end
end
local J8=O0[l0]
if J8~=a1[l0] then Z4[l0]=J8;a1[l0]=nil end
if f7 or J8<J0 then
O0[l0]=J0
a1[l0]=O0[l0]
end
end
function a0.syncMovement(f7)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=j0.Character and j0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=O0 then
a0.releaseMovement()
O0=h
end
local G2=a0.speedOn
if G2 and a0.outsideOnly then
local k0=j0.Character:FindFirstChild("HumanoidRootPart")
G2=k0~=nil and W4(k0)==nil
end
Ca("WalkSpeed",G2,a0.walkSpeed,f7=="WalkSpeed")
Ca("JumpPower",a0.jumpOn,a0.jumpPower,f7=="JumpPower")
end
local u=UDim2.fromOffset
local function U0(y,m0,M1,S0,l0)
local l=d7(S1,u(22,y),u(53,35),m0)
l.BackgroundTransparency=1;l.TextSize=13
M1.Position=u(77,y);M1.Size=u(70,35)
S0.Position=u(151,y);S0.Size=u(48,35)
local _,A3=S2(S1,u(205,y+7),u(40,20),true,function(on)
a0[l0]=on
a0.syncMovement()
end)
return A3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=U0(46,"Speed",X4,H8,"speedOn")
a0.setJump=U0(88,"Jump",Y4,I8,"jumpOn")
X4.Text=tostring(a0.walkSpeed)
Y4.Text=tostring(a0.jumpPower)
end
d7(S1,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local T5=Q5(S1,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
T5.Text=tostring(a0.khoangcachpart)
local Da=h1(S1,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local Ea=h1(S1,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local g7=h1(S1,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({X4,Y4,T5,H8,I8,Da,Ea,g7}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
g7.BackgroundColor3=e0[1];g7.TextColor3=Color3.fromRGB(255,141,151)
local _, U5,    xd     = D8(S3, "Vicious Bee")
local _, K8,  yd   = D8(S3, "Windy Bee")
local _, h7,   zd = D8(S3, "Sticker")
local H2 = Instance.new("Frame", i3)
H2.Size = UDim2.new(1,0,1,0); H2.BackgroundTransparency = 1; H2.Visible = false
local B3 = Instance.new("Frame", H2)
B3.Position = UDim2.fromOffset(253,10); B3.Size = UDim2.fromOffset(115,40)
B3.BackgroundColor3 = e0[7]; B3.BorderSizePixel = 0
B3.BackgroundTransparency = 0.3; G0(B3)
local T3 = Instance.new("TextLabel", B3)
T3.Position = UDim2.fromOffset(5,0); T3.Size = UDim2.fromOffset(63,40)
T3.BackgroundTransparency = 1; T3.Text = "Auto Farm"
T3.TextColor3 = e0[2]; T3.Font = Enum.Font.GothamBold
T3.TextSize = 11; T3.TextXAlignment = Enum.TextXAlignment.Left
local m2 = Instance.new("TextLabel", B3)
m2.Position = UDim2.fromOffset(69,7); m2.Size = UDim2.fromOffset(41,26)
m2.Text = "False"; m2.TextColor3 = e0[2]
m2.Font = Enum.Font.GothamBold; m2.TextSize = 11
m2.BackgroundColor3 = e0[1]; m2.BorderSizePixel = 0
G0(m2)
local a5 = h1(H2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
a5.BackgroundColor3 = e0[4]
local x0 = Instance.new("TextLabel", H2)
x0.Position = UDim2.new(0,253,0,100); x0.Size = UDim2.new(0.514,-20,0,25)
x0.BackgroundColor3 = e0[7]; x0.Text = "Mục tiêu: --"
x0.TextColor3 = e0[2]; x0.Font = Enum.Font.Gotham; x0.TextSize = 12
G0(x0)
local V5 = Instance.new("Frame", H2)
V5.Size = UDim2.new(0.486,0,1,0); V5.BackgroundTransparency = 1
local W5 = Instance.new("Frame", V5)
W5.Size = UDim2.new(1,0,0,30); W5.Position = UDim2.new(0,10,0,10)
W5.BackgroundTransparency = 1
local w2 = Instance.new("TextButton", W5)
w2.Size = UDim2.new(0.5,-5,1,0); w2.Position = UDim2.new(0,0,0,0)
w2.BackgroundColor3 = u8; w2.BorderSizePixel = 0
w2.Text = "Token"; w2.Font = Enum.Font.GothamBold
w2.TextSize = 13; w2.TextColor3 = e0[2]
G0(w2, 6)
local x2 = Instance.new("TextButton", W5)
x2.Size = UDim2.new(0.5,-5,1,0); x2.Position = UDim2.new(0.5,5,0,0)
x2.BackgroundColor3 = r2; x2.BorderSizePixel = 0
x2.Text = "Field"; x2.Font = Enum.Font.GothamBold
x2.TextSize = 13; x2.TextColor3 = e0[2]
G0(x2, 6)
local n2 = Instance.new("ScrollingFrame", V5)
n2.Size = UDim2.new(1,-20,0,210); n2.Position = UDim2.new(0,10,0,50)
n2.BackgroundColor3 = e0[1]; n2.BorderSizePixel = 0
n2.ScrollBarThickness = 6; n2.CanvasSize = UDim2.new(0,0,0,0)
G0(n2)
local b5 = Instance.new("UIGridLayout", n2)
b5.CellSize = UDim2.new(0,210,0,26)
b5.CellPadding = UDim2.new(0,4,0,4)
b5.HorizontalAlignment = Enum.HorizontalAlignment.Left
b5.SortOrder = Enum.SortOrder.LayoutOrder
local Fa = Instance.new("UIPadding", n2)
Fa.PaddingLeft = UDim.new(0,5); Fa.PaddingTop = UDim.new(0,4)
local o2 = Instance.new("ScrollingFrame", V5)
o2.Size = UDim2.new(1,-20,0,210); o2.Position = UDim2.new(0,10,0,50)
o2.BackgroundColor3 = e0[1]; o2.BorderSizePixel = 0
o2.ScrollBarThickness = 6; o2.CanvasSize = UDim2.new(0,0,0,0)
o2.Visible = false
G0(o2)
local c5 = Instance.new("UIGridLayout", o2)
c5.CellSize = UDim2.new(0,210,0,32)
c5.CellPadding = UDim2.new(0,4,0,4)
c5.HorizontalAlignment = Enum.HorizontalAlignment.Left
c5.SortOrder = Enum.SortOrder.LayoutOrder
local Ga = Instance.new("UIPadding", o2)
Ga.PaddingLeft = UDim.new(0,5); Ga.PaddingTop = UDim.new(0,4)
function g1.draw(t,i)
local S0 = Instance.new("TextButton", n2)
S0.BackgroundColor3 = t.priority and m4 or r2
S0.BorderSizePixel = 0
S0.Text = t.name
S0.Font = Enum.Font.Gotham
S0.TextSize = 11
S0.TextColor3 = e0[2]
S0.TextXAlignment = Enum.TextXAlignment.Left
S0.LayoutOrder = i
G0(S0, 4)
local Ha = Instance.new("UIPadding", S0)
Ha.PaddingLeft = UDim.new(0,29)
Ha.PaddingRight = UDim.new(0,4)
S0.TextTruncate = Enum.TextTruncate.AtEnd
local b1 = Instance.new("ImageLabel")
b1.Name = "TokenIcon"
b1.BackgroundTransparency = 1
b1.AnchorPoint = Vector2.new(0,0.5)
b1.Position = UDim2.new(0,-25,0.5,0)
b1.Size = UDim2.fromOffset(21,21)
b1.ScaleType = Enum.ScaleType.Fit
b1.Active = false
b1.Image = t.id
b1.Parent = S0
S0.MouseButton1Click:Connect(function()
t.priority = not t.priority
N5[t.id] = t.priority or nil
S0.BackgroundColor3 = t.priority and m4 or r2
end)
end
for i,t in ipairs(Q3) do g1.byId[t.id]=t;g1.draw(t,i) end
do
local c=x8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(g1.observe,x.Parent)
elseif x.Name=="C" then task.defer(g1.observe,x) end
end)
J1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(x8:GetChildren()) do g1.observe(x) end
end
b5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
n2.CanvasSize = UDim2.new(0,0,0, b5.AbsoluteContentSize.Y + 10)
end)
local Ad = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local i7 = {}
local function Bd(d0)
for _, n in ipairs(H1) do
if n == d0 then return true end
end
return false
end
for i, n in ipairs(Ad) do
local fb = Instance.new("TextButton", o2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = r2
fb.LayoutOrder = i
G0(fb, 4)
local Cd = Instance.new("UIPadding", fb)
Cd.PaddingLeft = UDim.new(0,33)
i7[n] = fb
fb.MouseButton1Click:Connect(function()
if Bd(n) then
table.clear(H1)
fb.BackgroundColor3 = r2
else
table.clear(H1)
table.insert(H1, n)
for d0, S0 in pairs(i7) do
S0.BackgroundColor3 = d0 == n and v8 or r2
end
end
end)
end
do
local Dd={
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
local Ia={}
local R2=workspace:FindFirstChild("FlowerZones")
for d0,S0 in pairs(i7) do
local b1=Instance.new("ImageLabel")
b1.Name="FieldIcon"
b1.BackgroundTransparency=1
b1.AnchorPoint=Vector2.new(0,0.5)
b1.Position=UDim2.new(0,-29,0.5,0)
b1.Size=UDim2.fromOffset(24,24)
b1.ScaleType=Enum.ScaleType.Fit
b1.Active=false
b1.Image=Dd[d0] or ""
b1.Parent=S0
Ia[d0]=b1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function Ja(C3,b1)
if not C3 then return false end
local T2=C3:FindFirstChild("FieldIcon") or C3:FindFirstChild("Icon") or C3
local G1
if T2:IsA("ImageLabel") or T2:IsA("ImageButton") then G1=T2.Image
elseif T2:IsA("Decal") then G1=T2.Texture
elseif T2:IsA("StringValue") then G1=T2.Value end
local id=G1 and g1.texture(G1)
if not id then return false end
b1.Image=id
if T2:IsA("ImageLabel") or T2:IsA("ImageButton") then
b1.ImageRectOffset=T2.ImageRectOffset
b1.ImageRectSize=T2.ImageRectSize
end
return true
end
local Ed=game:GetService("ReplicatedStorage")
local Ka={}
for _,k0 in ipairs({Ed,j0.PlayerGui}) do
local V0=k0:FindFirstChild("FieldIcons",true)
if V0 then table.insert(Ka,V0) end
end
for d0,b1 in pairs(Ia) do
if Ja(R2 and R2:FindFirstChild(d0),b1) then continue end
for _,V0 in ipairs(Ka) do
if V0 and Ja(V0:FindFirstChild(d0),b1) then break end
end
end
end)
end
c5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
o2.CanvasSize = UDim2.new(0,0,0, c5.AbsoluteContentSize.Y + 10)
end)
w2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
n2.Visible = true; o2.Visible = false
w2.BackgroundColor3 = u8
x2.BackgroundColor3 = r2
end)
x2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
n2.Visible = false; o2.Visible = true
w2.BackgroundColor3 = r2
x2.BackgroundColor3 = v8
end)
local y2=Instance.new("ScrollingFrame",i3)
y2.Size=UDim2.fromScale(1,1)
y2.BackgroundTransparency=1
y2.BorderSizePixel=0
y2.Visible=false
y2.Active=true
y2.ScrollingDirection=Enum.ScrollingDirection.X
y2.CanvasSize=UDim2.fromOffset(1000,0)
y2.ScrollBarThickness=6
y2.ScrollBarImageColor3=e0[6]
local z2=Instance.new("Frame",y2)
z2.Size=UDim2.fromOffset(500,270)
z2.BackgroundTransparency=1
local f0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function x1(e1,x,y,w,h,L8,R5)
local l=d7(e1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),L8)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=R5 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=R5 and 12 or 13
l.TextColor3=R5 and e0[6] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function U0(x,y,l0,d0)
local H0=Instance.new("Frame",z2)
H0.Position=u(x,y); H0.Size=u(230,36); H0.BorderSizePixel=0
H0.BackgroundTransparency=1;H0.BackgroundColor3=r2; G0(H0,7)
x1(H0,10,0,l0=="petal" and 88 or 165,36,d0)
if l0=="petal" then
local d5=h1(H0,u(100,6),u(68,24),"config")
d5.TextSize=12
G0(d5,5)
ui.petalConfig=d5
end
if l0 then
local _,A3=S2(H0,u(178,8),u(40,20),false,function(v) f0[l0]=v end)
ui.set[l0]=A3
end
end
U0(12,7,"petal","Nhặt Petal")
x1(z2,36,42,152,20,"↳ Đào cây Petal")
local _,Fd=S2(z2,u(193,44),u(34,17),false,function(v) f0.digBloom=v end)
ui.set.digBloom=Fd
U0(12,70,"precise","Precise Bee")
x1(z2,36,99,148,20,"↳ Chỉ ô cuối")
local _,Gd=S2(z2,u(193,101),u(34,17),false,function(v) f0.preciseLast=v end)
ui.set.preciseLast=Gd
U0(12,118,"bubble","Chạm Bubble")
U0(256,7,"mobs","Giữ khoảng cách quái")
U0(256,49,"red","Né vùng đỏ")
U0(256,91,nil,"")
U0(12,160,nil,"Auto Sprinkler")
local function La(l0,x,y,d0,lo,hi)
x1(z2,x+10,y,155,36,d0)
local M1=Q5(z2,u(x+160,y+4),u(60,28),"")
M1.BackgroundColor3=e0[4]
local function X5(J0)
local n=tonumber(J0)
if n and n==n then f0[l0]=math.clamp(n,lo,hi) end
M1.Text=tostring(f0[l0])
end
ui.boxes[l0]=X5
X5(f0[l0])
M1.FocusLost:Connect(function() X5(M1.Text) end)
end
La("gap",256,91,"Cách quái (stud)",6,36)
La("radius",256,133,"Tầm nhặt (stud)",12,150)
U0(256,172,"balloon","Nộp cả Balloon")
ui.live=x1(z2,16,229,264,17,"Chờ Auto Farm",true)
local j7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local Hd,Id,Y5=c:ToHSV()
local U3=Hd*360
if Y5<=0.22 then return 11 end
if Id<0.16 then return Y5>=0.72 and 1 or 10 end
if U3<15 or U3>=345 then return 2 end
if U3<43 then return 3 end
if U3<72 then return 4 end
if U3<158 then return 5 end
if U3<195 then return 6 end
if U3<253 then return 7 end
if U3<292 then return 8 end
return 9
end
local y0=Instance.new("Frame",z2)
y0.Size=UDim2.fromScale(1,1)
y0.BackgroundColor3=e0[1]
y0.BorderSizePixel=0
y0.Active=true
y0.ZIndex=30
y0.Visible=false
local M8={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local Ma={}
local d2=h1(y0,u(16,12),u(320,32),"")
local U2=h1(y0,u(346,12),u(136,32),"Xong")
local Na=x1(y0,16,184,468,28,"")
local e5=x1(y0,16,219,468,32,"",true)
e5.TextWrapped=true
d2.ZIndex=31;U2.ZIndex=31;Na.ZIndex=31;e5.ZIndex=31
local f5=h1(y0,u(0,46),UDim2.new(1,0,1,-46),"")
f5.BackgroundTransparency=1
f5.AutoButtonColor=false
f5.ZIndex=32
f5.Visible=false
local j3=Instance.new("Frame",y0)
j3.Position=u(16,47)
j3.Size=u(320,110)
j3.BackgroundColor3=e0[4]
j3.BorderSizePixel=0
j3.ZIndex=33
j3.Visible=false
G0(j3,6)
local V2={}
local function Z5(D3)
j3.Visible=D3
f5.Visible=D3
d2.Text="Chế độ: "..M8[f0.petalMode]..(D3 and "  ▲" or "  ▼")
for i,U0 in ipairs(V2) do
local q4=i==f0.petalMode
U0.Text=(q4 and "   ✓   " or "         ")..M8[i]
U0.BackgroundColor3=q4 and m4 or r2
end
end
local function E3()
local T0={}
for i,b in ipairs(Ma) do
local on=f0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..j7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(T0,j7[i][1]) end
end
Z5(false)
Na.Text=f0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or f0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
e5.Text=#T0>0 and table.concat(T0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(n0)
f0.petalMode=(n0.petalMode==2 or n0.petalMode==3) and n0.petalMode or 1
f0.petalColors={}
if type(n0.petalColors)=="table" then
for i=1,#j7 do
local l0=tostring(i)
if n0.petalColors[l0]==true then f0.petalColors[l0]=true end
end
end
E3()
end
for i,c in ipairs(j7) do
local b=h1(y0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
Ma[i]=b
b.Activated:Connect(function()
local k=tostring(i)
f0.petalColors[k]=not f0.petalColors[k] or nil
E3()
end)
end
for i,m0 in ipairs(M8) do
local U0=h1(j3,u(4,4+(i-1)*35),u(312,32),m0)
U0.ZIndex=34
U0.TextXAlignment=Enum.TextXAlignment.Left
G0(U0,4)
V2[i]=U0
U0.Activated:Connect(function()
f0.petalMode=i
E3()
end)
end
d2.Activated:Connect(function() Z5(not j3.Visible) end)
f5.Activated:Connect(function() Z5(false) end)
ui.petalConfig.Activated:Connect(function() Z5(false);y0.Visible=true end)
U2.Activated:Connect(function() Z5(false);y0.Visible=false end)
ui.setPetalFilter({})
end
local k7 = false
local r4             = {}
local g5         = {}
local s4        = {}
local Jd   = 3
local Kd = 8
local _, Ld = S2(
z2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(Y5)
k7 = Y5
if Y5 then
table.clear(g5)
table.clear(s4)
end
end
)
do
local Md = "Petal Wand"
local F3=Instance.new("Frame",H2)
F3.Position=UDim2.new(1,-125,0,10)
F3.Size=UDim2.fromOffset(115,40)
F3.BackgroundColor3=B3.BackgroundColor3
F3.BackgroundTransparency=0.3
F3.BorderSizePixel=0
G0(F3)
local t4=Instance.new("TextLabel",F3)
t4.BackgroundTransparency=1
t4.Size=UDim2.fromOffset(62,22)
t4.Position=UDim2.fromOffset(5,1)
t4.Text="Auto Dig"
t4.Font=Enum.Font.GothamBold
t4.TextSize=12
t4.TextColor3=e0[2]
local m0 = Instance.new("TextLabel", F3)
m0.Size = UDim2.fromOffset(107,15)
m0.Position = UDim2.fromOffset(4,23)
m0.BackgroundTransparency = 1
m0.TextColor3 = e0[2]
m0.TextSize = 11
m0.TextColor3=e0[6]
m0.Text = "phím tắt P"
local function q0(J0)
a0.digStatus = J0
end
local a6, z3
local function b6()
local up = z3
if not up then return true end
local ok = pcall(up)
if ok then z3 = nil end
return ok
end
local function i0()
local s2 = a6
a6 = nil
if s2 and s2 ~= coroutine.running() then pcall(task.cancel, s2) end
if not b6() then warn("Auto Dig: không nhả được input") end
if m0.Parent then q0("Tắt") end
end
local c6
local function k3(l2, Nd)
local p2 = l2.CFrame:PointToObjectSpace(Nd)
local l7 = l2.Size * 0.5
return math.abs(p2.X) <= l7.X and math.abs(p2.Z) <= l7.Z
and p2.Y >= -l7.Y - 3 and p2.Y <= l7.Y + 12
end
local function Od(W0)
local k0 = W0:FindFirstChild("HumanoidRootPart")
local R2 = workspace:FindFirstChild("FlowerZones")
if not k0 or not R2 then q0("Chờ vùng hoa") return false end
local c0 = k0.Position
if c6 and c6.Parent == R2 and k3(c6, c0) then return true end
c6 = nil
for _, l2 in ipairs(R2:GetChildren()) do
if l2:IsA("BasePart") and k3(l2, c0) then
c6 = l2
return true
end
end
q0("Ngoài ruộng")
return false
end
local function Oa()
if not b6() then error("Input release failed") end
if a0.usingStation then q0("Tạm dừng");return end
local W0 = j0.Character
local P0 = W0 and W0:FindFirstChildOfClass("Humanoid")
if not P0 or P0.Health <= 0 then q0("Chờ hồi sinh") return end
if not Od(W0) then return end
if q2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or q2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
q0("Tạm dừng")
return
end
local u4 = W0:FindFirstChild(Md)
if not u4 then q0("Chờ gậy") return end
local Pa = W0:FindFirstChildOfClass("Tool")
if Pa and Pa ~= u4 then q0("Tool khác") return end
if u4:IsA("Tool") then
if not u4.Enabled then q0("Chờ Tool") return end
q0("Tool")
z3 = function() u4:Deactivate() end
u4:Activate()
elseif u4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then q0("Tạm dừng") return end
local c0 = q2:GetMouseLocation()
local pg = j0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, I0 in ipairs(pg:GetGuiObjectsAtPosition(c0.X,c0.Y)) do
if I0.Active or I0:IsA("GuiButton") or I0:IsDescendantOf(J1) then
q0("Trỏ ra ngoài UI")
return
end
end
q0("Petal Click")
if mouse1click then mouse1click() return end
if mouse1press and mouse1release then
z3 = mouse1release
mouse1press()
elseif click then
click()
return
else
z3 = function() v2:SendMouseButtonEvent(c0.X,c0.Y,0,false,game,0) end
v2:SendMouseButtonEvent(c0.X,c0.Y,0,true,game,0)
end
else
q0("Sai loại gậy")
return
end
task.wait(0.05)
if not b6() then error("Input release failed") end
end
local N8,Sa=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or N8 or b0<Sa then return end
N8=true
Sa=b0+math.max(0.15,f0.delay)
task.spawn(function()
local ok=pcall(Oa)
if not ok then b6() end
N8=false
if not a0.digEnabled and a0.scriptEnabled then q0("Tắt") end
end)
end
local function Pd(G2)
a0.digEnabled=G2
i0()
if not G2 or not a0.scriptEnabled then return end
q0("Chuẩn bị")
a6 = task.defer(function()
task.wait(0.4)
while a6 == coroutine.running() and a0.scriptEnabled and J1.Parent do
local v4 = os.clock()
local ok = pcall(Oa)
if not ok then
b6()
q0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, f0.delay - (os.clock() - v4)))
end
end
if a6 == coroutine.running() then i0() end
end)
end
q0("Tắt")
a0.stopDig = i0
J1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
i0()
end)
local _,Qd=S2(F3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, Pd)
ui.dig=Qd
do
local u=UDim2.fromOffset
local t2=Instance.new("Frame",y2)
t2.Size=u(500,262)
t2.Position=u(500,0)
t2.BackgroundTransparency=1
local function d6(e1,x,y,w,L0,to)
local b=h1(e1,u(x,y),u(w,24),L0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
G0(b,5)
b.Activated:Connect(function()
l4:Create(y2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
d6(z2,286,234,198,"Booster & Dispenser  ›",500)
d6(t2,14,234,92,"‹  Misc",0)
local Ta={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function O8(e1,x,y,l0)
local _,A3=S2(e1,u(x,y),u(36,18),false,function(on)
f0[l0]=on
if not on and l0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[l0]=A3
end
local function T1(y,L0,l0,n1,a1,Ua)
local H0=Instance.new("Frame",t2)
H0.Size=u(468,36);H0.Position=u(14,y)
H0.BackgroundColor3=e0[7]
H0.BorderSizePixel=0;G0(H0,6)
x1(H0,10,0,122,36,L0,true)
local e5=x1(H0,138,0,184,36,"")
e5.TextSize=11
local d5=h1(H0,u(328,6),u(76,24),"config")
G0(d5,5)
O8(H0,420,9,l0)
local y0=Instance.new("Frame",t2)
y0.Size=u(500,260);y0.BackgroundColor3=e0[1]
y0.Active=true;y0.BorderSizePixel=0;y0.Visible=false
x1(y0,15,7,310,26,L0.."  /  Chọn máy",true)
local U2=h1(y0,u(395,7),u(88,26),"Xong")
G0(U2,4)
d5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=y0;y0.Visible=true
end)
U2.Activated:Connect(function() y0.Visible=false end)
for i=n1,a1 do
local s=Ta[i]
local x=(i-n1)<5 and 12 or 260
local P8=40+((i-n1)%5)*35
local k="auto:"..s[1]
x1(y0,x,P8,115,26,s[2]).TextSize=12
local Va=x1(y0,x+113,P8,81,26,"Chưa rõ")
Va.TextSize=11
O8(y0,x+194,P8+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=Va,booster=Ua,master=l0}
end
if Ua then
x1(y0,260,40,195,26,"Farm field được buff",true)
O8(y0,454,44,"followBoost")
local Wa=x1(y0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
Wa.TextWrapped=true;Wa.TextSize=12
end
for j,m0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=h1(y0,u(14+(j-1)*126,222),u(118,28),m0)
G0(b,4)
b.Activated:Connect(function()
for i=n1,a1 do ui.set[ui.stations[i].key](j==1) end
end)
end
y0.ZIndex=40
for _,x in ipairs(y0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,h5=0,0
for i=n1,a1 do
local e=ui.stations[i]
if f0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then h5+=1 end
end
end
e5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,a1-n1+1,h5)
end
end
local Rd=T1(44,"Auto Booster","autoBooster",1,3,true)
local Sd=T1(86,"Auto Dispenser","autoDispenser",4,#Ta,false)
function ui.stationCounts() Rd();Sd() end
ui.stationCounts()
ui.once=h1(t2,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=m4;G0(ui.once,5)
ui.stationInfo=x1(t2,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local e2 = Instance.new("Frame", i3)
e2.Size = UDim2.new(1,0,1,0); e2.BackgroundTransparency = 1; e2.Visible = false
local function m7(G3)
a0.activeTab = G3
S1.Visible    = G3 == "main"
H2.Visible    = G3 == "farm"
y2.Visible    = G3 == "misc"
e2.Visible = G3 == "setting"
d3.BackgroundColor3    = G3 == "main"    and e0[3] or e0[7]
f3.BackgroundColor3    = G3 == "farm"    and e0[3] or e0[7]
g3.BackgroundColor3    = G3 == "misc"    and e0[3] or e0[7]
h3.BackgroundColor3 = G3 == "setting" and e0[3] or e0[7]
end
d3.MouseButton1Click:Connect(function() m7("main") end)
f3.MouseButton1Click:Connect(function() m7("farm") end)
g3.MouseButton1Click:Connect(function() m7("misc") end)
h3.MouseButton1Click:Connect(function() m7("setting") end)
local Q8, Xa, f6
L0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
Q8 = true; Xa = i.Position; f6 = y3.Position
end
end)
L0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then Q8 = false end
end)
a0.connect(q2.InputChanged,function(i)
if Q8 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - Xa
y3.Position = UDim2.new(f6.X.Scale, f6.X.Offset+d.X, f6.Y.Scale, f6.Y.Offset+d.Y)
end
end)
local function H3(Ya, Za)
Ya.Text=Za and "Có mặt" or "Vắng"
Ya.BackgroundColor3=Za and Color3.fromRGB(34,78,127) or e0[4]
end
local function R8()
for _, c in ipairs(n4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function Td()
local w = c7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function n7(g6)
if not g6:IsA("Model") then return nil end
if g6.PrimaryPart then return g6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = g6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(g6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function i5(s0)
local p4=a0.markers[s0]
if p4 then
a0.markers[s0]=nil
p4.ind:Destroy()
end
end
local function Ud(s0,L0,c3)
local S8=a0.markers[s0]
if S8 then
if S8.name.Text~=L0 then S8.name.Text=L0 end
return
end
local u=UDim2.fromOffset
local I2=Instance.new("Frame",J1)
I2.Name="LocateIndicator";I2.Size=u(144,40);I2.AnchorPoint=Vector2.new(0.5,0.5)
I2.Visible=false;I2.BorderSizePixel=0;I2.BackgroundTransparency=0.08
I2.BackgroundColor3=e0[1]
G0(I2,10)
local ab=Instance.new("UIStroke",I2)
ab.Color=c3;ab.Transparency=0.58
local function X0(x,y,w,h,L8,a2,j5)
local l=Instance.new("TextLabel",I2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=L8;l.TextColor3=j5
l.TextSize=a2;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local d6=X0(5,8,24,24,"●",16,c3)
d6.TextXAlignment=Enum.TextXAlignment.Center
local d0=X0(33,3,108,17,L0,12,Color3.new(1,1,1))
local N1=X0(33,20,108,16,"",11,e0[6])
local h6=Instance.new("UIScale",I2);h6.Scale=0.82
l4:Create(h6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[s0]={ind=I2,arrow=d6,name=d0,distance=N1,updated=0}
end
a0.connect(Q2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local bb=workspace.CurrentCamera
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for s0,m in pairs(a0.markers) do
if not s0.Parent then i5(s0);continue end
if not bb or not k0 then m.ind.Visible=false;continue end
local pt,k5=bb:WorldToScreenPoint(s0.Position)
local a2=J1.AbsoluteSize
local cx,cy=a2.X/2,a2.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not k5 then
if dx==0 and dy==0 then dy=1 end
local cb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/cb,dy/cb
else dy-=36 end
local o0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(o0,1-math.exp(-24*dt)) or o0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=k5 and "●" or "➤"
m.arrow.Rotation=k5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(s0.Position-k0.Position).Magnitude)
end
end
end)
local function Vd()
for _, c in ipairs(n4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function db()
if a0.refreshLocate then a0.refreshLocate() end
end
local function Wd()
if not a0.scriptEnabled then return end
H3(U5, V4:FindFirstChild("WaitingThorn") ~= nil or R8())
H3(K8, Td())
local o1 = 0
for _, c in ipairs(O5:GetChildren()) do if c.Name == "HiddenStickerPart" then o1 += 1 end end
H3(h7, o1 > 0)
if o1 > 0 then h7.Text = tostring(o1) end
end
Wd()
local function T8()
local o1 = 0
for _, c in ipairs(O5:GetChildren()) do if c.Name == "HiddenStickerPart" then o1 += 1 end end
h7.Text = o1 > 0 and tostring(o1) or "0"
h7.BackgroundColor3=o1>0 and Color3.fromRGB(34,78,127) or e0[4]
end
T8()
a0.connect(O5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then T8() end end)
a0.connect(O5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then T8(); i5(c) end end)
a0.connect(V4.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then H3(U5,true) end end)
a0.connect(V4.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then i5(c); H3(U5,R8()) end end)
a0.connect(n4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not V4:FindFirstChild("WaitingThorn") then H3(U5,true) end
if string.find(ln,"windy") then db() end
end
end)
a0.connect(n4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = n7(c); if bp then i5(bp) end
H3(U5, V4:FindFirstChild("WaitingThorn") ~= nil or R8())
end
if string.find(ln,"windy") then db() end
end
end)
a0.connect(c7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then H3(K8,true) end end)
a0.connect(c7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then i5(c); H3(K8,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(M5.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function U8(N0)
local l5=a0.decals[N0]
if l5 and l5.part.Parent==N0 and l5.part.Name=="FrontDecal" and l5.part.Texture==l5.raw then return l5.id end
local f=N0:FindFirstChild("FrontDecal") or N0:FindFirstChild("BackDecal")
if not f then return nil end
local id=g1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[N0]={part=f,raw=f.Texture,id=id} end
return id
end
local function Xd(on)
if on then
m2.Text = "True"; m2.BackgroundColor3 = Color3.fromRGB(34,78,127); m2.TextColor3=Color3.fromRGB(107,232,177)
a5.Text = "⏹ Tắt Auto Farm"; a5.BackgroundColor3 = e0[3]
else
m2.Text = "False"; m2.BackgroundColor3 = e0[1]; m2.TextColor3=Color3.fromRGB(255,141,151)
a5.Text = "▶ Bật Auto Farm"; a5.BackgroundColor3 = e0[4]
p0(x0,"Mục tiêu: --")
end
end
local Yd = 2.5
local f2 = false
local eb = 6
local o7 = Vector3.new(0, -100000, 0)
local function V8()
if y8.Value > 0 and P5.Value >= y8.Value then
f2 = true
elseif P5.Value <= 0 then
f2 = false
end
end
a0.connect(P5:GetPropertyChangedSignal("Value"),V8)
a0.connect(y8:GetPropertyChangedSignal("Value"),V8)
V8()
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
local gb = {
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
local hb = {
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
local function Zd(ib, jb, i6)
local kb  = 1
local W8 = math.huge
for i, c0 in ipairs(ib) do
local d = (c0 - jb).Magnitude
if d < W8 then
W8 = d
kb  = i
end
end
local ae = (jb - i6).Magnitude
if ae < W8 then
return #ib + 1
end
return kb
end
local function X8(Q0,c0,o0,j6)
if not Q0 or #Q0==0 then return {} end
if j6 then
local w4={}
for i=#Q0,1,-1 do w4[#w4+1]=Q0[i] end
Q0=w4
end
local l3={}
for i=Zd(Q0,c0,o0 or c0),#Q0 do
if (Q0[i]-c0).Magnitude>eb then l3[#l3+1]=Q0[i] end
end
return l3
end
local function be(a,b,c0)
local Q0=gb[a.." -> "..b]
local w4=not Q0 and gb[b.." -> "..a]
if not Q0 and not w4 then return nil end
return X8(Q0 or w4,c0,Z0[b] and Z0[b].pos,w4)
end
local function ce(d0,c0)
return X8(hb[d0],c0,Z0[d0] and Z0[d0].pos)
end
local function de(d0,c0)
local A2=j0:FindFirstChild("SpawnPos")
return X8(hb[d0],c0,A2 and A2.Value.Position,true)
end
local u1=0
local function B1(h,r,D0,i0,k6,Y8,p7,ee,fe)
local B2=u1
local i1=1
local function m5()
return B2~=u1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (i0 and i0())
end
local function q7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function lb(p1,Q0)
local v1,q1=1,false
local x4
if Q0 then
x4=Q0.Blocked:Connect(function(i) if i>=v1 then q1=true end end)
end
local function r1()
local r7
local I3=r.Position
local y4=I3
local function mb(b0)
local Z8=a0.jumpOrigin
local p=r.Position
if Z8 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (Z8.X-p.X)^2+(Z8.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(p1) do
v1=i
local q=wp.Position
local a1=i==#p1
local nb=wp.Action==Enum.PathWaypointAction.Jump
local B0,d1,n5=math.huge,os.clock(),0
local m3,a9=0,0
local s7=nb
local o5
local v0=q-r.Position
local l6=p1[i-1] and p1[i-1].Position or fe or y4
local b9=p1[i+1] and p1[i+1].Position or ee
local ob=false
local V3=q-l6
local z4=math.sqrt(V3.X^2+V3.Z^2)
if b9 and z4>0.5 and not nb and not p7 then
local y1=b9-q
local ge=V3.X*y1.X+V3.Z*y1.Z
ob=ge>0.96*z4*math.sqrt(y1.X^2+y1.Z^2) and math.abs(y1.Y)<6
end
while true do
if m5() or q1 then return false end
if q7(D0,k6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
r7=r7 or b0
if b0-r7>1.5 then return false end
Q2.PreSimulation:Wait()
continue
elseif r7 then
return false
end
local c0=r.Position
local R0=q-c0
local d=math.sqrt(R0.X*R0.X+R0.Z*R0.Z)
local C2=h.FloorMaterial==Enum.Material.Air
local p5=a1 and k6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if ob and (C2 or math.abs(R0.Y)<5.5) and R0.Y<=3 then
local pb=-(V3.X*R0.X+V3.Z*R0.Z)/z4
local he=math.abs(V3.X*R0.Z-V3.Z*R0.X)/z4
if pb>=0 and pb<24 and he<=4 then
h:MoveTo(b9)
if a1 then return true end
break
end
end
local t7=false
do
local dx,dz=c0.X-I3.X,c0.Z-I3.Z
local t=math.clamp(((q.X-I3.X)*dx+(q.Z-I3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-I3.X-t*dx,q.Z-I3.Z-t*dz
t7=x*x+z*z<=p5*p5 and (math.abs(R0.Y)<=5.5 or (C2 and R0.Y<0))
end
local A4=v0.X*R0.X+v0.Z*R0.Z<=0
if a1 and C2 and (o5 or t7 or d<=p5 or (A4 and d<=p5+3)) then
o5=o5 or b0
if b0-o5>2 then return false end
h:Move(Vector3.zero,false)
I3=c0
Q2.PreSimulation:Wait()
continue
end
if a1 and (o5 or (t7 and A4)) then
if math.abs(R0.Y)<=5.5 and d<=p5+(p7 and 1.5 or 2) then return true end
o5=nil
end
if (not a1 and t7) or q7(q,p5) then
if s7 and not C2 and not a1 then
h:MoveTo(p1[i+1].Position)
mb(b0)
end
break
end
if C2 then
m3,a9=0,0
elseif d<B0-0.45 then
B0,d1,n5=d,b0,0
elseif b0-d1>1.45 then
return false
elseif (n5==0 and b0-d1>0.32) or (n5==1 and b0-d1>0.88) then
m3,a9=(p7 or n5==0) and 0 or i1*0.6,b0+0.25
i1=-i1
n5+=1
s7=n5==1
end
if b0>=a9 then m3=0 end
local x,z=R0.X,R0.Z
if d<0.5 then
local qb=p1[i+1] and p1[i+1].Position or D0
x,z=qb.X-c0.X,qb.Z-c0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local q5=math.max(0.001,math.sqrt((x*x+z*z)*(1+m3*m3)))
local B4=Vector3.new((x-z*m3)/q5,0,(z+x*m3)/q5)
h:MoveTo((p7 or a1 or C2) and m3==0 and d>=0.5 and q or c0+B4*math.clamp(d,8,20))
if s7 and not C2 then
mb(b0)
s7=false
end
I3=c0
Q2.PreSimulation:Wait()
end
end
if q7(D0,k6) then h:MoveTo(D0);return true end
return false
end
local ok,l3=pcall(r1)
if (not ok or not l3) and r.Parent and h.Health>0 and B2==u1 and j0.Character==r.Parent then h:Move(Vector3.zero,false) end
if x4 then x4:Disconnect() end
if not ok then warn("BeeField travel",l3) end
return ok and l3
end
if m5() then return false end
if q7(D0,k6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not Y8 then
for r5=1,3 do
if m5() then return false end
local Q0
local ok,p1=pcall(function()
Q0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=r5==1 and 8 or 5
})
Q0:ComputeAsync(r.Position,D0)
if Q0.Status==Enum.PathStatus.Success then return Q0:GetWaypoints() end
end)
local rb=false
if ok and p1 and #p1>0 and not m5() then
if (p1[#p1].Position-D0).Magnitude>k6 then table.insert(p1,{Position=D0}) end
rb=lb(p1,Q0)
end
if Q0 then Q0:Destroy() end
if rb then return true end
if m5() then return false end
if not ok or not p1 or #p1==0 then break end
end
end
if m5() then return false end
return lb({{Position=D0}},nil)
end
local function c9(h,r,D0,i0)
return B1(h,r,D0,i0,4,false)
end
function a0.climbStump(h,r,i0)
local function C1(q,P3,d9)
if i0() then return false end
p0(x0,"Stump Field • "..P3)
return B1(h,r,q,i0,2.4,not d9,true)
end
local function m6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function n6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if m6(p)==0 then
if not C1(WP.chan_cau_thang_10,"Chân dốc",true) then
if i0() or m6(r.Position)==0 then return false end
end
p=r.Position
end
if m6(p)==1 then
if not C1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (m6(p)==2 and p.X<218 and p.Z>42) then
if not C1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if m6(p)~=2 then return false end
if not C1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for r5=1,2 do
if i0() then return false end
if n6() then return true end
if i0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,d0,D0,J2)
local u7=d0=="Pepper Patch"
local o6=Vector3.new(-365.53,97.8,485.64)
if not u7 and d0~="Coconut Field" then return false end
local B2=u1
local function i0()
return u1~=B2 or J2() or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0
end
local function C1(x,y,z,m0)
if i0() then return false end
p0(x0,d0.." • "..m0)
return B1(h,r,Vector3.new(x,y,z),i0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=u1 or p.Y<76 then a0.middleRoot=nil end
if u7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,u1
end
local function ie()
local f9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function sb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local n1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local c0=r.Position
if c0.Y>=43 and c0.Z>=343 and c0.Z<=374 and c0.X< -325 and c0.X> -396 then n1=4
elseif c0.Y>=30 and c0.Z>=336 and c0.Z<=366 and c0.X< -306 and c0.X> -357 then n1=3
elseif c0.Y>=15 and c0.Z>=294 and c0.Z<=336 and c0.X< -270 and c0.X> -319 then n1=2 end
for i=n1,#f9 do
local q=f9[i]
if i0() then return false end
p0(x0,d0.." • Bậc đá "..i.."/4")
if not sb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local v7=Vector3.new(-272,5,318)
if not C1(v7.X,v7.Y,v7.Z,"Chân đá") and (i0() or (r.Position-v7).Magnitude>9) then return false end
p0(x0,d0.." • Bậc đá 1/4")
end
local f1,W3=os.clock(),-math.huge
local B0,tb=math.huge,f1
while not sb(q) do
if i0() then return false end
local b0=os.clock()
if b0-f1>5 or (i>1 and r.Position.Y<f9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local R0=q-r.Position
local N1=math.sqrt(R0.X^2+R0.Z^2)
h:MoveTo(q)
if N1<B0-0.5 then B0,tb=N1,b0 end
local ub=b0-tb>=0.35
local U2=N1<22 or (i==1 and N1<=28)
if R0.Y>3 and (U2 or (ub and N1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-W3>0.32 then
W3=b0
h.Jump=true
if ub then
p0(x0,d0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
Q2.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not ie() or i0() then return false end
p=r.Position
end
local function je()
if not C1(-328,50,398,"Đến khe đá") or i0() then return false end
p0(x0,d0.." • Nhảy khe đá")
local vb=Vector3.new(-339,81.5,455)
local wb=Vector3.new(0,0,1)
local l0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function xb()
if not i0() then h:Move(wb,false) end
end
local ke=pcall(function()
Q2:BindToRenderStep(l0,Enum.RenderPriority.Input.Value+1,xb)
end)
local ok,u2=pcall(function()
local f1=os.clock()
local W3=f1-1
local yb,d1,zb=r.Position.Y,f1,r.Position.Z
while not i0() do
local b0,c0=os.clock(),r.Position
local J3=h.FloorMaterial~=Enum.Material.Air
if J3 and c0.Z>=445 and c0.Y>=77 and c0.X< -318 and c0.X> -373 then return true end
if c0.Y>yb+1 then yb,d1=c0.Y,b0 end
if c0.Z>zb+0.8 then zb,d1=c0.Z,b0 end
if b0-f1>9 or b0-d1>3.2 or c0.Y<40 or c0.Z>465 then break end
local x=-326.7-math.clamp((c0.Y-50)/27,0,1)*0.9
if c0.Y>=80 or c0.Z>420 then x=-323 end
local dx=math.clamp((x-c0.X)*0.5,-0.85,0.85)
if c0.Z>=425 then
dx=math.clamp((vb.X-c0.X)/math.max(5,vb.Z-c0.Z),-0.85,0.85)
elseif b0-d1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-d1)*7),-0.95,0.95)
end
wb=Vector3.new(dx,0,1).Unit
xb()
if J3 and c0.Z>=403 and c0.Z<432 and b0-W3>=0.23 then
W3=b0
h.Jump=true
end
Q2.PreSimulation:Wait()
end
return false
end)
if ke then Q2:UnbindFromRenderStep(l0) end
if not ok then warn("BeeField gap",u2) end
if not i0() then h:Move(Vector3.zero,false) end
return ok and u2
end
local p6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
p6=je()
if i0() then return false end
p=r.Position
if not p6 then a0.gapRetry=os.clock()+20 end
end
if p6 and u7 then a0.middleRoot,a0.middleTrip=r,u1 end
local Ab=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not p6 and not Ab and (p.Y<64 or p.Z<385) then
if not C1(-368,50,385,"Cổng 35") then return false end
if not C1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Ab then
if not C1(-423,50,405,"Chân bậc phải") then return false end
end
local function Bb(x,y,z,m0)
p0(x0,d0.." • "..m0)
local o0=Vector3.new(x,y,z)
local f1,W3=os.clock(),-math.huge
while not i0() do
local b0=os.clock()
local R0=o0-r.Position
local K3=h.FloorMaterial~=Enum.Material.Air
if K3 and math.abs(R0.Y)<3 and R0.X^2+R0.Z^2<=12 then return true end
if b0-f1>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(o0)
if K3 and R0.Y>3 and b0-W3>=0.3 then
W3=b0
h.Jump=true
end
Q2.PreSimulation:Wait()
end
return false
end
if not Bb(-427,59.6,419,"Bậc phải") then return false end
if not Bb(-425,71.5,435,"Bậc đầu") then return false end
if not C1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if u7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not C1(-315,71.5,512,"Mép Coconut") then return false end
if not C1(-383,71.5,455,"Chân bậc") then return false end
if not C1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,u1
end
if a0.middleRoot==r then
if (r.Position-o6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not C1(o6.X,o6.Y,o6.Z,"Spirit Bear") then return false end
end
if i0() or h.FloorMaterial==Enum.Material.Air or (r.Position-o6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not C1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not C1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not p6 then
if p.Y>90 and not C1(-385,97.5,483,"Spirit Bear") then return false end
if not C1(-381,71.5,453,"Xuống Coconut") then return false end
if not C1(-332,81.5,452,"Mép bậc") then return false end
end
if i0() then return false end
p0(x0,"→ "..d0)
return B1(h,r,D0,i0,4,false)
end
local function g9(h,r,p1,D0,m0,J2,le)
local B2=u1
local function i0()
return B2~=u1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (J2 and J2())
end
p0(x0,m0)
if le and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,i0) then
if not i0() then task.wait(0.45) end
return false
end
p1={WP.cong_10}
end
if B1(h,r,D0,i0,4,false) then return true end
if i0() then return false end
p0(x0,m0.." • Đổi tuyến")
local me=r.Position
for i,p in ipairs(p1 or {}) do
if i0() then return false end
if (r.Position-D0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=eb then continue end
if not B1(h,r,p,i0,4,true,false,p1[i+1] or D0,p1[i-1] or me) and not B1(h,r,p,i0,4,false) then break end
end
if i0() then return false end
local w7=B1(h,r,D0,i0,4,false)
if not w7 and not i0() then task.wait(0.4) end
return w7
end
function a0.field()
if a0.autoQuest then return a0.questField or H1[1] end
local b=a0.boost
if b and f0.followBoost and b.base==H1[1] and b.untilTime>os.clock() then return b.name end
return H1[1]
end
local function Cb()
local d0=a0.field()
return d0,Z0[d0]
end
local function s5()
v2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
v2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function ne(U1, h9)
U1    = U1    or 3
h9 = h9 or 0.3
for i = 1, U1 do
s5()
task.wait(h9)
end
end
local function Db(P0, r0)
local A2 = j0:FindFirstChild("SpawnPos")
if not A2 then return end
if (A2.Value.Position - o7).Magnitude > 0.1 then return end
local oe = workspace:WaitForChild("HivePlatforms")
for _, X3 in ipairs(oe:GetChildren()) do
if not a0.autoFarm then return end
local C4 = X3:FindFirstChild("PlayerRef")
if C4 and C4.Value == j0.Name then
local q6 = X3:FindFirstChild("Platform")
if q6 then c9(P0, r0, q6.Position, nil) end
return
end
if C4 and C4.Value ~= nil and C4.Value ~= "" then continue end
local q6 = X3:FindFirstChild("Platform")
if not q6 then continue end
if not c9(P0, r0, q6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
ne(1, 0.3)
if (A2.Value.Position - o7).Magnitude > 0.1 then
print("✅ Claimed:", X3.Name); return
end
if C4 and C4.Value == j0.Name then
print("✅ Claimed (ref):", X3.Name); return
end
end
end
local function i9(I0)
if I0:IsA("BasePart") then return I0.Position end
if I0:IsA("Model") then
if I0.PrimaryPart then return I0.PrimaryPart.Position end
local bp = I0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, pe = pcall(function() return I0:GetPivot().Position end)
return ok and pe or nil
end
return nil
end
local function Eb(I0)
local Y3 = I0:FindFirstChild("Owner") or I0:FindFirstChild("Player")
if Y3 then
if Y3:IsA("ObjectValue") then return Y3.Value == j0 end
if Y3:IsA("StringValue") then return Y3.Value == j0.Name end
if Y3:IsA("IntValue") or Y3:IsA("NumberValue") then return Y3.Value == j0.UserId end
end
local j9 = I0:GetAttribute("Owner") or I0:GetAttribute("UserId")
if j9 ~= nil then
return j9 == j0.Name or j9 == j0.UserId
end
return nil
end
local function qe(c1, F0)
local D4 = workspace:FindFirstChild("Gadgets")
if not D4 then return false end
local r6 = r4[F0]
if r6 then
for i = #r6, 1, -1 do
local x7 = r6[i]
if not x7 or not x7.Parent or x7.Parent ~= D4 then
table.remove(r6, i)
else
local c0 = i9(x7)
if c0 and Z1(c0, c1) then
return true
end
end
end
if #r6 == 0 then r4[F0] = nil end
end
for _, s in ipairs(D4:GetChildren()) do
if Eb(s) == true then
local c0 = i9(s)
if c0 and Z1(c0, c1) then
r4[F0] = r4[F0] or {}
if not table.find(r4[F0], s) then
table.insert(r4[F0], s)
end
return true
end
end
end
return false
end
local function re(P0, r0, c1, F0)
if not k7 then return end
if qe(c1, F0) then
s4[F0] = 0
g5[F0]  = nil
return
end
if (s4[F0] or 0) >= Jd then return end
local Fb = g5[F0]
if Fb and os.clock() < Fb then return end
local D4 = workspace:FindFirstChild("Gadgets")
if not D4 then return end
local D2 = c1.pos
if (r0.Position - D2).Magnitude > 8 then
local w7 = c9(P0, r0, D2, function()
return not a0.autoFarm or not k7 or a0.field()~=F0 or f2 or P0.Health <= 0
end)
if not w7 then return end
end
local L3 = {}
for _, I0 in ipairs(D4:GetChildren()) do
L3[I0] = true
end
v2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
v2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local y7 = {}
local w3 = os.clock() + 1.0
while os.clock() < w3 do
task.wait(0.1)
if not r0 or not r0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(P0,r0) then break end
for _, I0 in ipairs(D4:GetChildren()) do
if not L3[I0] and Eb(I0) ~= false then
local c0 = i9(I0)
if c0 and Z1(c0, c1) and (c0 - r0.Position).Magnitude <= 18 then
table.insert(y7, I0)
end
end
end
if #y7 > 0 then break end
end
if #y7 > 0 then
r4[F0]      = y7
s4[F0] = 0
g5[F0]  = nil
else
s4[F0] = (s4[F0] or 0) + 1
g5[F0]  = os.clock() + Kd
end
end
local t5      = {}
local z7 = true
local Gb = nil
for _,t in ipairs(Q3) do if not g1.extra[t.id] then b7[t.id]=t.name end end
local u5 = x8
local Z3={}
do
local E2=setmetatable({},{__mode="k"})
local se={10,45,math.huge}
local function p4(t)
local a=E2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or U8(t)~=a.id then
E2[t]=nil
return nil
end
end
return a
end
function Z3.allowed(t,b0)
if not t or t.Parent~=u5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=p4(t)
if a and b0<a.untilTime then return false end
local k9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if k9 and k9:IsA("Decal") then
if k9.Transparency>=0.99 then
local j6=t:FindFirstChild("BackDecal")
if not j6 or not j6:IsA("Decal") or j6.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function Z3.mark(t,a4)
if t.Parent~=u5 then return end
local a=p4(t) or {id=U8(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=a4 and math.huge or os.clock()+se[math.min(a.tries,3)]
E2[t]=a
end
function Z3.remove(t) E2[t]=nil end
end
local function te()
table.clear(t5)
local F0 = a0.field()
if not F0 then return end
local c1 = Z0[F0]
if not c1 then return end
for _, N0 in ipairs(u5:GetChildren()) do
if N0.Name == "C" and N0:IsA("BasePart") and Z1(N0.Position, c1) then
t5[N0] = true
end
end
z7 = false
end
a0.connect(u5.ChildAdded,function(N0)
if N0.Name ~= "C" or not N0:IsA("BasePart") then return end
local F0 = a0.field()
if not F0 then return end
local c1 = Z0[F0]
if c1 and Z1(N0.Position, c1) then
t5[N0] = true
end
end)
a0.connect(u5.ChildRemoved,function(N0)
t5[N0] = nil
a0.decals[N0]=nil
Z3.remove(N0)
end)
local z0={}
P3="Misc"
local function ue()
local v5,q1,E4={}, {}, {}
local s6,Hb={},{}
local l9=xa
local O0,d1,B0,Ib,b4,t6,o1,Jb=nil,0,math.huge,0,nil,{},0,0
local A7=0
local function z1(p) return Vector3.new(p.X,0,p.Z) end
local function s1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local w5,c4,F4={},{},{}
local B7=setmetatable({},{__mode="k"})
local n3=setmetatable({},{__mode="k"})
local K0,W2
local function C7(p,b0,j1)
for _,b in ipairs(c4) do
if j1 and b.plant==j1 then return b end
end
local b={p=p,t=b0,plant=j1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(c4,b)
return b
end
local function ve(x,p,b0)
if n3[x] then return n3[x] end
local g2,O1=nil,math.huge
for j1,D2 in pairs(F4) do
local d=s1(p,D2)
if d<12 and d<O1 and math.abs(D2.Y-p.Y)<40 then
g2,O1=j1,d
end
end
if g2 then n3[x]=C7(F4[g2],b0,g2);return n3[x] end
for _,b in ipairs(c4) do
local d=s1(p,b.p)
if math.abs((w5[x] or b0)-b.t)<1.4 and d<O1 and d<(b.plant and 40 or 22) then
g2,O1=b,d
end
end
n3[x]=g2 or C7(p,b0,nil)
return n3[x]
end
local u6=setmetatable({},{__mode="k"})
local Kb=0
local function we(b0)
for x,C3 in pairs(u6) do
local y4=C3.origin
if not x.Parent then
u6[x]=nil
elseif not x:IsDescendantOf(C3.plant) or s1(x.Position,y4)>3.5
or x.Position.Y-y4.Y>3.5 then
v5[x]="petal"
w5[x]=b0
u6[x]=nil
n3[x]=C7(C3.center,b0,C3.plant)
end
end
end
local function xe(b0)
if b0<Kb then return end
Kb=b0+0.10
we(b0)
for i=#c4,1,-1 do
if b0-c4[i].t>12 then table.remove(c4,i) end
end
local d4=workspace:FindFirstChild("Happenings")
local T1=d4 and d4:FindFirstChild("PoppablePlants")
if not T1 then return end
for _,j1 in ipairs(T1:GetChildren()) do
if j1.Name=="Bloom" then
local D2=j1:FindFirstChild("Pistil") or j1:FindFirstChild("Stem")
if D2 and D2:IsA("BasePart") then
F4[j1]=D2.Position
for _,s0 in ipairs(j1:GetDescendants()) do
if s0.Name=="Petal" and s0:IsA("BasePart") and not u6[s0] and not v5[s0] then
u6[s0]={origin=s0.Position,center=D2.Position,plant=j1}
end
end
end
end
end
for j1,p in pairs(F4) do
if j1.Parent~=T1 or not (j1:FindFirstChild("Pistil") or j1:FindFirstChild("Stem")) then
C7(p,b0,j1)
F4[j1]=nil
end
end
end
local function ye(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(u5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(l9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local D7=setmetatable({},{__mode="k"})
local Lb={}
local ze={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function Mb(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local u0=x
local G4=false
for _=1,4 do
if not u0 or u0==l9 or u0==workspace or u0.Name=="Crosshairs" then break end
for _,l0 in ipairs(ze) do
local J0=u0:GetAttribute(l0)
local H4=u0:FindFirstChild(l0)
if H4 and H4:IsA("ValueBase") then
local v=H4.Value
if v==nil or not (v==j0 or v==j0.Character or v==j0.Name or tonumber(v)==j0.UserId) then return false end
G4=true
end
if J0~=nil then
if J0~=j0.Name and tonumber(J0)~=j0.UserId then return false end
G4=true
end
end
if G4 then return true end
u0=u0.Parent
end
return true
end
local function Nb(x)
if D7[x] then return end
local b0=os.clock()
local h0=W4(x) or "_"
local T1=Lb[h0]
local v1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if v1~=1 and v1~=2 and v1~=3 then v1=nil end
if not T1 or b0-T1.time>1.5 or T1.n>=3 or (v1 and T1.used[v1]) then
T1={time=b0,n=0,used={}}
Lb[h0]=T1
end
if not v1 then
v1=1
while T1.used[v1] do v1+=1 end
end
T1.used[v1]=true
T1.n+=1
D7[x]={index=v1,group=T1}
end
local function e4(x)
local k=ye(x)
if k=="effect" then s6[x]=true
elseif k then
if k=="precise" and Mb(x) then Nb(x) end
v5[x]=k;w5[x]=os.clock()
end
end
local function E7(x)
Hb[x]=nil;s6[x]=nil;v5[x]=nil;q1[x]=nil;t6[x]=nil;w5[x]=nil;D7[x]=nil
end
local K2={}
local function x5(k0)
if not k0 then return end
table.insert(K2,k0.DescendantAdded:Connect(e4))
table.insert(K2,k0.DescendantRemoving:Connect(E7))
for _,x in ipairs(k0:GetDescendants()) do e4(x) end
end
x5(l9)
for _,d0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
x5(workspace:FindFirstChild(d0))
end
local d4=workspace:FindFirstChild("Happenings")
if d4 then
local function Ob(x)
if not x:IsA("BasePart") then return end
local e1=x.Parent
while e1 and e1~=d4 do
if e1.Name=="Bloom" then return end
e1=e1.Parent
end
e4(x)
end
table.insert(K2,d4.DescendantAdded:Connect(Ob))
table.insert(K2,d4.DescendantRemoving:Connect(E7))
for _,x in ipairs(d4:GetDescendants()) do Ob(x) end
end
table.insert(K2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then x5(x)
elseif x:IsA("BasePart") then e4(x) end
end))
table.insert(K2,workspace.ChildRemoved:Connect(E7))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then e4(x) end end
J1.Destroying:Connect(function()
for _,c in ipairs(K2) do c:Disconnect() end
table.clear(v5);table.clear(s6);table.clear(Hb);table.clear(q1);table.clear(w5);table.clear(F4);table.clear(c4)
end)
local function Pb(p,r)
table.insert(E4,{p=z1(p),r=r})
end
local function Ae(c0,b0)
if b0<A7 then return end
A7=b0+0.075
table.clear(E4)
if f0.mobs then
for _,m in ipairs(n4:GetChildren()) do
local s0=m:IsA("BasePart") and m or n7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if s0 and (not h or h.Health>0) and math.abs(s0.Position.Y-c0.Y)<20 and s1(s0.Position,c0)<170 then
Pb(s0.Position,f0.gap+1.5)
end
end
end
if f0.red then
for x in pairs(s6) do
if not x.Parent then s6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-c0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local Qb=math.max(s.X,s.Z)
if Qb<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local I4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if I4<=3 then
Pb(x.Position,Qb/2+2.5)
end
end
end
end
local function v6(p)
local v=math.huge
for _,h in ipairs(E4) do v=math.min(v,s1(p,h.p)-h.r) end
return v
end
local function f4(a,b)
if #E4==0 then return true end
local v=z1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(E4) do
local t=math.clamp(z1(h.p-a):Dot(v)/d,0,1)
if s1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function k3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and Z1(p,f)
end
local function go(h,p,b0)
if not b4 or s1(b4,p)>0.8 or b0-Ib>0.32 then
h:MoveTo(p); Ib=b0; b4=p
end
end
function z0.escape(h,k0,f)
local b0,c0=os.clock(),k0.Position
Ae(c0,b0)
if v6(c0)>=0 then return false end
local D1,O1=c0,v6(c0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=c0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if k3(p,f) then
local m=math.min(4,v6(p))-r*0.06
if m>O1 and v6(c0:Lerp(p,0.5))>=v6(c0)-0.1 then D1,O1=p,m end
end
end
if O1>1 then break end
end
O0=nil; go(h,D1,b0)
p0(x0,"Né nguy hiểm")
p0(ui.live,"Đang né  ·  "..#E4.." vùng")
return true
end
local A1,m9
local function Rb()
A1=nil
K0=nil;W2=nil;O0=nil;b4=nil;A7=0
table.clear(q1);table.clear(t6);o1=0
end
z0.reset=Rb
a0.avoidDuringMove=function(h,r)
if not f0.mobs and not f0.red then return false end
local _,h0=W4(r)
return z0.escape(h,r,h0)
end
function z0.tokenTurn()
if W2 then W2=nil end
end
function z0.safe(c0,p)
return not (f0.mobs or f0.red) or f4(c0,p)
end
local g4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function Be(x,p,c0,K3,b0)
local a=B7[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
B7[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local I4=p.Y-K3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local F2=z1(c0-a.player)
local p2=z1(a.landing-a.player)
local n9=F2:Dot(F2)
if n9>0.0001 and n9<400 then
local u=math.clamp(p2:Dot(F2)/n9,0,1)
if (p2-F2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local Ce=math.clamp(I4/math.max(12,-a.v.Y),0,0.42)
local w6=z1(a.v)*Ce
if w6.Magnitude>9 then w6=w6*(9/w6.Magnitude) end
return Vector3.new(p.X,c0.Y,p.Z)+w6,a.v.Y
end
local Sb
local function De(f)
local y5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if y5 and a0.questField==y5.field and f==Z0[y5.field] then
return true,y5.mode,y5.colors,y5.key
end
return f0.petal,f0.petalMode,f0.petalColors,nil
end
function z0.step(h,r,f,Ee)
local x6,d2,o3,o9=De(f)
if o9~=Sb then
K0=nil;W2=nil;A7=0;Sb=o9
end
z0.preferred=nil
if not (f0.mobs or f0.red or x6 or f0.precise or f0.bubble) then
if O0 or K0 then Rb() end
return false
end
local c0,b0=r.Position,os.clock()
local p9=m9 or b0
local l6=A1 and b0-m9<0.25 and s1(c0,A1)<20 and A1 or c0
A1,m9=c0,b0
local F2=z1(c0-l6)
local function Fe(p,x)
local f1=math.clamp(((w5[x] or p9)-p9)/math.max(0.001,b0-p9),0,1)
local t=math.clamp(z1(p-l6):Dot(F2)/math.max(0.001,F2:Dot(F2)),f1,1)
return s1(l6+F2*t,p)<1.75
end
local function A4(q,J4,Tb)
local x3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local E1=q+J4*x3
if k3(E1,f) and f4(c0,E1) and (not Tb or Tb(c0,E1)) then return E1 end
x3*=0.5
end
return q
end
if x6 then xe(b0) else K0=nil;W2=nil end
if (f0.mobs or f0.red) and z0.escape(h,r,f) then return true end
if not (f0.mobs or f0.red) then table.clear(E4) end
if not f0.precise and not x6 and not f0.bubble then return false end
if o1>0 and b0-Jb>5 then table.clear(t6);o1=0 end
if W2 and b0-W2>1.2 then W2=nil end
local y6,D1,w1,z5=math.huge
local i2,o0=0,nil
local z6,A6=nil,math.huge
local F7,G7=nil,math.huge
local q9=false
local B6={}
for x,k in pairs(v5) do
if not x.Parent then E7(x);continue end
if k=="petal" then
if not x6 or W2 or x.Transparency>=0.99 then continue end
local p=x.Position
local K3=f and f.pos.Y or c0.Y-3
if p.Y<K3-5 or p.Y>K3+85 or not k3(Vector3.new(p.X,K3,p.Z),f) then continue end
local q4=d2~=1 and o3[tostring(ui.petalColor(x.Color))]
if d2==3 and not q4 then continue end
local b=ve(x,p,b0)
if K0 and b~=K0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=Be(x,p,c0,K3,b0)
if not q then continue end
if not k3(q,f) then q=Vector3.new(p.X,c0.Y,p.Z) end
local Y0=B7[x]
if Y0.axis then
local H7=z1(Y0.point-c0)
if H7:Dot(Y0.axis)<=0 or b0>=Y0.deadline then
Y0.done=true
continue
end
if Y0.refine and b0>Y0.started+0.015 then
Y0.refine=false
local I7=z1(q-c0)
if b0-Y0.started<0.18 and H7.Magnitude>3.5
and I7:Dot(Y0.axis)>0.7*I7.Magnitude and f4(c0,q) then
Y0.point=q
Y0.axis=I7*(1/math.max(0.001,I7.Magnitude))
end
end
q=Y0.point
end
if s1(c0,q)<=2.2 then
Y0.done=true
continue
end
Y0.landing,Y0.player,Y0.sampleTime=q,c0,b0
if K0==b then i2+=1 end
if (q1[x] or 0)>b0 then continue end
if not f4(c0,q) then continue end
local d=s1(c0,q)
local R1=d2==2 and q4==true
if (R1 and not q9) or (R1==q9 and d<y6) then
y6,D1,w1,z5,q9=d,x,k,b,R1
local J4=Y0.axis or (z1(q-c0)*(1/d))
o0=A4(q,J4)
end
continue
end
if not f0[k] then continue end
local p=x.Position
if not k3(p,f) or math.abs(p.Y-c0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=s1(c0,p)
if k=="precise" then
if not Mb(x) then
table.insert(B6,p)
continue
end
Nb(x)
if f0.preciseLast and D7[x].index~=3 then
table.insert(B6,p)
continue
end
if t6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>f0.radius and O0~=x and not (o1>0 and o1<3) then continue end
elseif k=="bubble" then
if d>f0.radius then continue end
else continue end
if (q1[x] or 0)>b0 then continue end
if Fe(p,x) and math.abs(c0.Y-p.Y)<5 then
if k=="precise" then
t6[x]=true;o1=f0.preciseLast and 3 or o1%3+1;Jb=b0
end
q1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not f4(c0,p) then continue end
if k=="precise" then
if d<G7 then F7,G7=x,d end
elseif d<A6 then z6,A6=x,d end
end
if K0 then
if i2>0 then K0.empty=nil else K0.empty=K0.empty or b0 end
if (K0.empty and b0-K0.empty>=0.38) or b0-K0.t>12 then
K0=nil;W2=b0;D1=nil
end
end
if F7 then
D1,w1,z5,o0=F7,"precise",nil,F7.Position
if #B6>0 then
local function J7(a,b)
local X0=z1(b-a)
for _,p in ipairs(B6) do
local u=math.clamp(z1(p-a):Dot(X0)/math.max(0.001,X0:Dot(X0)),0,1)
if u>0 and s1(a+X0*u,p)<3.2 then return false end
end
return true
end
if not J7(c0,o0) then
local X0=z1(o0-c0)
local m3=Vector3.new(-X0.Z,0,X0.X)*(1/math.max(1,X0.Magnitude))
local r9,Ub=nil,math.huge
for _,p in ipairs(B6) do
for _,p2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,c0.Y,p.Z)+m3*p2
local z4=s1(c0,q)+s1(q,o0)
if z4<Ub and k3(q,f) and f4(c0,q) and f4(q,o0)
and J7(c0,q) and J7(q,o0) then r9,Ub=q,z4 end
end
end
if r9 then o0=r9 else O0=nil;b4=nil;return false end
else
o0=A4(o0,z1(o0-c0)*(1/math.max(0.001,G7)),J7)
end
else
o0=A4(o0,z1(o0-c0)*(1/math.max(0.001,G7)))
end
else
if z6 and (not D1 or A6<y6) then
D1,w1,z5,o0,y6=z6,"bubble",nil,A4(z6.Position,z1(z6.Position-c0)*(1/math.max(0.001,A6))),A6
end
if D1 or K0 then
local h4,n,R1=z0.bestToken(r,f,Ee)
if R1 and (not D1 or s1(c0,h4.Position)<=y6) then
z0.preferred={h4,n}
O0=nil;b4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not D1 then
O0=nil
if x6 and (o9 or f0.digBloom) and not K0 and not W2 and f then
local j1,Vb,g2=nil,nil,math.huge
for K7,D2 in pairs(F4) do
local q=Vector3.new(D2.X,c0.Y,D2.Z)
local d=s1(c0,q)
if not K7.Parent or d>f0.radius or d>=g2 or not k3(q,f) or not f4(c0,q) then continue end
local Wb=false
for _,b in ipairs(c4) do if b.plant==K7 then Wb=true;break end end
if not Wb and (q1[K7] or 0)<=b0 then j1,Vb,g2=K7,q,d end
end
if j1 then
if z0.tree~=j1 or g2<z0.treeBest-0.6 then
z0.tree,z0.treeBest,z0.treeAt=j1,g2,b0
elseif b0-z0.treeAt>(g2<=4 and 12 or 2) then
q1[j1]=b0+5;z0.tree=nil;return false
end
p0(x0,"Đào cây Petal")
if g2>4 then go(h,Vb,b0)
else a0.digBloomOnce(b0) end
return true
end
end
z0.tree=nil;b4=nil
return false
end
if z5 then K0=z5 end
if z5 then
local Y0=B7[D1]
if not Y0.axis then
local J4=z1(Y0.landing-c0)
Y0.axis=J4*(1/math.max(0.001,J4.Magnitude))
Y0.point=Y0.landing
Y0.started=b0
Y0.refine=Y0.v.Magnitude<0.01
Y0.deadline=b0+math.clamp(J4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
O0=D1
p0(x0,"Petal • "..math.floor(s1(c0,o0)).." stud")
go(h,o0,b0)
return true
end
local d=s1(c0,D1.Position)
if O0~=D1 or d<B0-0.6 then O0=D1;d1=b0;B0=d
elseif b0-d1>1.15 then q1[D1]=b0+1.2;O0=nil;b4=nil;return false end
p0(x0,g4[w1].." • "..math.floor(d).." stud")
go(h,o0,b0)
return true
end
end
ue()
do
local P1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local h0,o0,a1,v1,w0,s9=nil,nil,nil,0,0,0
local function N1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function z0.stopPatrol()
o0=nil
end
function z0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if h0~=f then h0,o0,v1=f,nil,0 end
local i1=math.clamp(h.WalkSpeed*0.13,4,12)
if o0 then
if N1(a1,p)>1 then a1,w0=p,b0 end
if N1(p,o0)>i1 and b0-w0<0.65 and z0.safe(p,o0) then
if b0-s9>0.45 then h:MoveTo(o0);s9=b0 end
return
end
o0=nil
end
for _,h6 in ipairs({0.29,0.15}) do
for _=1,#P1 do
v1=v1%#P1+1
local p2=P1[v1]
local q=Vector3.new(f.pos.X+p2[1]*f.sizeX*h6,p.Y,f.pos.Z+p2[2]*f.sizeZ*h6)
if N1(p,q)>i1+1 and Z1(q,f) and z0.safe(p,q) then
o0,a1,w0,s9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function L7(r0,c1,Ge)
if z7 then te() end
local b0,c0=os.clock(),r0.Position
local B0,Xb,R1,N1=nil,nil,false,math.huge
for N0 in pairs(t5) do
if not N0.Parent then t5[N0]=nil;continue end
if N0==Ge or not Z3.allowed(N0,b0) then continue end
local p=N0.Position
local d=(c0.X-p.X)^2+(c0.Z-p.Z)^2
if R1 and d>=N1 then continue end
local id=U8(N0)
local t9=id~=nil and N5[id]==true
if (R1 and not t9) or (R1==t9 and d>=N1) then continue end
if Z1(p,c1) and z0.safe(c0,p) then
B0,Xb,R1,N1=N0,id,t9,d
end
end
if B0 then return B0,b7[Xb] or (R1 and "⭐" or "🍯"),R1 end
return nil,nil,false
end
z0.bestToken=L7
local function He()
local u9={}
local function K4(v) return Vector3.new(v.X,0,v.Z) end
local function Ie(p,D0,d0)
local v9=D0.Y-p.Y
local w9=K4(D0-p).Magnitude
if w9<45 or w9>1100 then return nil end
if v9<=-32 then return "Glide" end
if d0=="Hive" or v9<24 then return nil end
local Yb=workspace:FindFirstChild("Toys")
if not Yb then return nil end
local B0,X3,O1=nil,nil,math.huge
for _,c3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local j2=Yb:FindFirstChild(c3)
local A0=j2 and j2:FindFirstChild("Platform")
if not A0 or not A0:IsA("BasePart") then continue end
local F2=K4(A0.Position-p).Magnitude
local n6=A0.Position.Y-p.Y
if n6>22 or n6< -32 or F2>330 then continue end
local Je=K4(D0-A0.Position).Magnitude
local x9=F2+math.abs(n6)*2+Je*0.18
if (d0=="Mountain Top Field" or d0=="Coconut Field" or d0=="Pepper Patch") and c3=="Red Cannon" then x9-=80 end
if x9<O1 and (F2<w9 or v9>70) then
B0,X3,O1=c3,A0,x9
end
end
return B0,X3
end
local function d9(h,r,A0,i0)
local function y9() return not A0.Parent or i0() end
if not B1(h,r,A0.Position,y9,3,false) or y9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not y9() and K4(A0.Position-r.Position).Magnitude<6 and math.abs(A0.Position.Y-r.Position.Y)<7
end
local function Ke(h,r,D0,d0,C6,i0)
local f1=os.clock()
local y4=r.Position
local C2,A5=false,false
local J3
if C6 then s5() else h:Move(K4(D0-y4).Unit,false);h.Jump=true end
while not i0() and os.clock()-f1<32 do
local B5=os.clock()-f1
local p,v=r.Position,r.AssemblyLinearVelocity
local R0=K4(D0-p)
local D6=h.FloorMaterial==Enum.Material.Air
if D6 and (not C6 or p.Y-y4.Y>7 or v.Y>30) then C2=true end
if not C2 and B5>(C6 and 2.4 or 0.9) then break end
if C2 and not D6 then
J3=J3 or os.clock()
if os.clock()-J3>0.12 then break end
else J3=nil end
if C2 and D6 then
local I4=p.Y-D0.Y
local Zb=K4(v)
local Le=v.Y< -1
local Me=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,I4)))/workspace.Gravity
local Ne=(R0-Zb*Me).Magnitude
local Oe=C6 and I4>0 and Ne<27 and R0.Magnitude>12
if not A5 and Le and I4>6 and not Oe and not q2:GetFocusedTextBox() then
A5=true
v2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
v2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
p0(x0,"Dù • "..d0)
end
if A5 or not C6 then
local B4=R0-Zb*0.14
h:Move(B4.Magnitude>2 and B4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return C2
end
function a0.airTravel(h,r,D0,d0,J2)
if not f0.air or os.clock()<(u9[d0] or 0) then return end
local function i0()
return not a0.scriptEnabled or not f0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or j0.Character~=r.Parent or J2()
end
if i0() or q2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local d2,A0=Ie(r.Position,D0,d0)
if not d2 then return end
u9[d0]=os.clock()+25
local ok,ac=pcall(function()
p0(x0,A0 and ("Đến "..d2) or ("Bay về "..d0))
if A0 and not d9(h,r,A0,i0) then return false end
if i0() or q2:GetFocusedTextBox() then return false end
return Ke(h,r,D0,d0,A0~=nil,i0)
end)
u9[d0]=os.clock()+15
if not ok then warn("Cannon / Glider",ac) end
if not i0() and (not ok or not ac) then x0.Text="Chuyển sang đường bộ" end
end
end
He()
local function Pe(D0)
local C0=workspace:FindFirstChild("Balloons")
local V0=C0 and C0:FindFirstChild("HiveBalloons")
if not V0 then return nil end
local z9,E6=0,false
for _,b in ipairs(V0:GetChildren()) do
local k0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not k0 then E6=true; continue end
local R0=k0.Position-D0
if math.abs(R0.X)>14 or math.abs(R0.Z)>28 then continue end
local m0=b
for _,d0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
m0=m0:FindFirstChild(d0)
if not m0 then return nil end
end
local G1=m0.Text:gsub("<.->",""):match("^[^/]+") or ""
local M7=G1:match("[%d%.,]+")
if not M7 then return nil end
local L2=tonumber((M7:gsub("%D","")))
if not L2 then return nil end
z9+=L2
end
if E6 and z9==0 then return nil end
return z9
end
local function Qe(L4,G2,L2,b0,p3)
if L4>0 then return false,nil end
if not G2 then return true,nil end
if L2~=0 then return false,nil end
p3=p3 or b0
return b0-p3>=3,p3
end
local function A9()
local pg=j0:FindFirstChildOfClass("PlayerGui")
local k2=pg and pg:FindFirstChild("ScreenGui")
local F1=k2 and k2:FindFirstChild("ActivateButton")
local M1=F1 and F1:FindFirstChild("TextBox")
if not M1 or not F1.Visible then return nil end
local E0=M1.Text:lower()
if E0:find("stop making honey",1,true) then return "running" end
if E0:find("make honey",1,true) then return "start" end
end
local M2 = false
do
local bc=game:GetService("ReplicatedStorage")
local M4,N7,E2,B9,C9
local function cc(d0)
local I0=bc:FindFirstChild(d0) or bc:FindFirstChild(d0,true)
if not I0 or not I0:IsA("ModuleScript") then return end
local ok,dc=pcall(require,I0)
if ok and type(dc)=="table" then return dc end
end
local function C5(I0,F6,l0)
if not I0 or type(I0[F6])~="function" then return end
local ok,v
if l0==nil then ok,v=pcall(I0[F6]) else ok,v=pcall(I0[F6],l0) end
if ok and type(v)=="table" then return v end
if l0==nil then ok,v=pcall(I0[F6],I0) else ok,v=pcall(I0[F6],I0,l0) end
if ok and type(v)=="table" then return v end
end
local function ec()
local J0=workspace:FindFirstChild("OsTime")
local n=J0 and tonumber(J0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function Re()
local b0=os.clock()
if not B9 or b0-B9>15 then
B9=b0
M4=M4 or cc("ClientStatCache")
end
if f0.followBoost and not N7 and (not C9 or b0-C9>15) then
C9=b0
N7=cc("BuffTileModule")
end
local t1=C5(M4,"Get") or (M4 and M4.ToyTimes and M4) or {}
local U1=t1.ToyTimes
if type(U1)~="table" then U1=C5(M4,"Get","ToyTimes") end
if type(U1)=="table" and U1.ToyTimes then U1=U1.ToyTimes end
if type(U1)=="table" and not U1.CoreStats and not U1.Eggs then E2=U1 else E2=nil end
return t1
end
local function O7(e)
if not e.pad then return end
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if not k0 or (k0.Position-e.pad.Position).Magnitude>6 then return end
local k2=pg:FindFirstChild("ScreenGui")
local F1=k2 and k2:FindFirstChild("ActivateButton")
local M1=F1 and F1:FindFirstChild("TextBox")
if not M1 or not F1.Visible then return end
local E0=M1.Text:lower():gsub("<[^>]+>","")
local d0=e.name:lower()
if not E0:find(d0,1,true) or E0:find("ticket") or E0:find("cost") or E0:find("buy") then return end
if d0=="field booster" and (E0:find("blue") or E0:find("red")) then return end
local h,m,s=E0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=E0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local Se,Te,Ue=E0:match("(%d+)%s*h"),E0:match("(%d+)%s*m"),E0:match("(%d+)%s*s")
local q3=(tonumber(Se) or 0)*3600+(tonumber(Te) or 0)*60+(tonumber(Ue) or 0)
if q3>0 then return q3 end
if E0:find("%d") or E0:find("wait") or E0:find("cooldown") or E0:find("require") then return end
if E0:find("use "..d0,1,true) or E0:find("use the "..d0,1,true) then return 0 end
end
local function Ve(v0,b0)
local Q1=O7(v0)
if Q1 and Q1<=3600 then
v0.wealthUntil=b0+Q1
elseif not v0.wealthUntil then
v0.wealthUntil=b0+math.max(0,3600-time())
end
local w0=E2 and E2[v0.name]
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if w0 and w0>1e12 then w0=w0/1000 end
if w0 and w0>b0-3600 and w0<=b0 and w0>(v0.wealthStamp or 0) then
v0.wealthStamp=w0
if not Q1 then v0.wealthUntil=math.max(v0.wealthUntil,w0+3600) end
end
return math.clamp(math.ceil(v0.wealthUntil-b0),0,3600)
end
local function H7(v0,j2,b0)
if v0.name=="Wealth Clock" then return Ve(v0,b0) end
if not j2 or j2:FindFirstChild("CostType") or j2:FindFirstChild("CostAmount") then return end
local fc=j2:FindFirstChild("Cooldown")
local P7=fc and tonumber(fc.Value)
if not P7 or P7<=0 then return end
local Q1=O7(v0)
if Q1 and Q1>0 and Q1<=P7+1 then v0.observedUntil=b0+Q1 end
if v0.observedUntil and v0.observedUntil>b0 then return math.ceil(v0.observedUntil-b0) end
local w0=E2 and E2[v0.name]
if w0==nil then
local V0=j0:FindFirstChild("ToyTimes")
local v=V0 and V0:FindFirstChild(v0.name)
if v then w0=v.Value elseif E2 then return 0
elseif v0.knownUntil and v0.knownUntil>b0 then return math.ceil(v0.knownUntil-b0)
elseif Q1==0 then return 0 else return end
end
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if not w0 then return end
if w0==0 then return 0 end
if w0>1e12 then w0=w0/1000 end
if w0<1000000000 or w0>b0+10 then return end
v0.knownUntil=P7+w0
return math.max(0,math.ceil(v0.knownUntil-b0))
end
local function gc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function Q7(t,b0)
if type(t)~="table" then return end
local E1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local f1=tonumber(t.TimerStart or t.StartTime or t.Start)
local q3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not E1 and f1 and q3 then E1=f1+q3 end
if E1 and E1>b0 and E1<b0+86400 then return E1 end
if f1 and q3 and f1>0 and f1<1000000000 and q3>0 and q3<=86400 then
local R7=workspace:FindFirstChild("ServerTime")
local t0=R7 and tonumber(R7.Value)
if t0 and t0>=f1 and t0<f1+q3 then return b0+f1+q3-t0 end
end
end
local function We(t1,b0)
local y1={}
for d0 in pairs(Z0) do
local m0=d0.." Boost"
local n0=type(t1.FieldBoosts)=="table" and t1.FieldBoosts[d0]
local S7=t1.ActiveBuffs or t1.Buffs
local E1=Q7(n0,b0) or Q7(type(S7)=="table" and S7[m0],b0)
if not E1 and N7 then
local D9=C5(N7,"GetBuffTile",m0)
E1=Q7(D9,b0) or Q7(D9 and D9.Timer,b0)
end
if E1 then y1[d0]=E1 end
end
return y1
end
local r3={}
local function E3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,n0=pcall(Re)
if ok then a0.machineStats=n0 else E2=nil end
a0.readingStats=false
end)
end
local t1=a0.machineStats or {}
local b0=ec()
local V0=workspace:FindFirstChild("Toys")
local h5=false
for _,v0 in ipairs(ui.stations) do
local j2=V0 and V0:FindFirstChild(v0.name)
local A0=j2 and j2:FindFirstChild("Platform")
v0.pad=A0 and A0:IsA("BasePart") and A0 or nil
local cd=j2 and j2:FindFirstChild("Cooldown")
v0.free=j2 and (v0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not j2:FindFirstChild("CostType") and not j2:FindFirstChild("CostAmount")
v0.left=H7(v0,j2,b0)
v0.sample=os.clock()
h5=h5 or v0.left~=nil
local q0=gc(v0.left)
if not v0.pad and v0.name~="Wealth Clock" then q0="Thiếu máy"
elseif v0.pad and not v0.free then q0="Bỏ qua"
elseif (v0.left or 0)==0 and (v0.retry or 0)>os.clock() then q0="Thử lại sau"
elseif v0.left==nil then q0=a0.usingStation==v0 and "Đang kiểm tra" or "Cần đến máy" end
p0(v0.clock,q0)
v0.clock.TextColor3=q0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if f0.followBoost then
local ok,S7=pcall(We,t1,b0)
if ok then r3=S7 end
end
if a0.boost and (not f0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=H1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..gc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not h5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not f0.autoBooster and not f0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function k1(E0)
a0.note=E0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=E0
end
local function G2()
local k2=pg:FindFirstChild("ScreenGui")
local F1=k2 and k2:FindFirstChild("ActivateButton")
if F1 and F1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if f0[e.key] and f0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if G2() then
local ok,N2=pcall(E3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
k1("Không đọc được cooldown")
if not a0.stationError then warn(N2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local E9=0
local function hc(e)
return f0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not q2:GetFocusedTextBox() and O7(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function ic(e)
if not hc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return f0[e.master] and not (e.booster and a0.boost and f0.followBoost)
end
local function F9()
local r1=a0.oneShot
if not r1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
k1("Use All • Đã xác nhận "..r1.ok.."/"..r1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then F9();return end
if a0.usingStation then k1("Đang sử dụng máy, hãy đợi hoàn tất");return end
E3()
local r1={pending={},total=0,ok=0}
local T0=0
for _,e in ipairs(ui.stations) do
if f0[e.key] then T0+=1 end
if hc(e) then r1.pending[e]=true;r1.total+=1 end
end
if r1.total==0 then
k1(T0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=r1
ui.once.Text="Dừng Use All"
E9=0
end)
local function g2(r)
if M2 or a0.usingStation or os.clock()<E9 then return end
if f2 and a0.autoFarm then return end
if not a0.autoFarm and A9()=="running" then return end
local B0,N1=nil,math.huge
for _,e in ipairs(ui.stations) do
if ic(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<N1 then B0,N1=e,d end
end
end
if not B0 and a0.oneShot then F9() end
return B0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return g2(r)~=nil
end
local function V1(e)
if q2:GetFocusedTextBox() then return false end
return O7(e)==0
end
function a0.visitStation(h,r)
local e=g2(r)
if not e then return false end
local A0,B2,Z4=e.pad,u1,H1[1]
local G9=false
local r1=a0.oneShot
local function T7()
return B2~=u1 or not a0.scriptEnabled or M2 or (f2 and a0.autoFarm)
or a0.oneShot~=r1 or (not r1 and not f0[e.master])
or not f0[e.key] or not A0.Parent or not r.Parent or j0.Character~=r.Parent or h.Health<=0
or Z4~=H1[1] or A0.Parent:FindFirstChild("CostType")~=nil or A0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function Xe()
if T7() or not ic(e) or e.pad~=A0 or not V1(e) then return end
local L3=r3
local jc=os.clock()
s5()
repeat
task.wait(0.2)
if T7() then return end
if e.left and e.left>0 and e.sample>jc then
G9=true
if e.booster and f0.followBoost then
for d0,E1 in pairs(r3) do
if E1>(L3[d0] or 0)+1 then
a0.boost={name=d0,expires=E1,base=Z4,untilTime=os.clock()+E1-ec()}
k1("Buff • "..d0)
return true
end
end
else
k1("Đã dùng "..e.short)
return true
end
end
until os.clock()-jc>5
if G9 then
k1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,u2=pcall(Xe)
a0.usingStation=nil
if r1 and r1==a0.oneShot then
r1.pending[e]=nil
if ok and u2 then r1.ok+=1 end
if not next(r1.pending) then F9() end
end
E9=os.clock()+1
if not ok then warn("BeeField station",u2) end
if (not ok or not u2) and (not r1 or r1==a0.oneShot or not next(r1.pending)) then
if not T7() or G9 or (r1 and not next(r1.pending)) then e.retry=os.clock()+45 end
if not T7() then k1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local H9 = false
local function U7()
z0.stopPatrol()
a0.autoFarm = not a0.autoFarm
u1+=1
z0.reset()
if not a0.autoFarm then
local h=j0.Character and j0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
p0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
H9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
Xd(a0.autoFarm)
end
local function Ye()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function H0(e1,x,y,w,h)
local f=Instance.new("Frame",e1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];G0(f,7)
return f
end
local function m0(e1,x,y,w,h,a2,E0,c3)
local l=Instance.new("TextLabel",e1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=c3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=a2
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=E0
return l
end
local y0=H0(H2,253,231,237,32)
m0(y0,8,0,82,32,12,"Auto Quest")
local D3=h1(y0,u(139,3),u(94,26),"Danh sách ›")
D3.TextSize=12;D3.BackgroundColor3=e0[3];G0(D3,5)
local M3=H0(H2,510,-65,338,335)
a0.shade(M3,4,1,90)
M3.Visible=false
local L0=m0(M3,14,4,275,32,15,"Danh sách quest")
local U2=h1(M3,u(302,6),u(28,26),"×")
U2.TextSize=18;G0(U2,5)
local function kc(on)
M3.Visible=on
D3.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
D3.Activated:Connect(function() kc(not M3.Visible) end)
U2.Activated:Connect(function() kc(false) end)
local k1=m0(M3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local i4=Instance.new("ScrollingFrame",M3)
i4.Position=u(10,40);i4.Size=u(318,263);i4.BackgroundTransparency=1
i4.BorderSizePixel=0;i4.ScrollBarThickness=4;i4.CanvasSize=u(0,0)
local t1=H0(H2,253,99,237,127)
x0.Parent=t1
x0.Position=u(4,2);x0.Size=u(229,19)
x0.TextSize=11;x0.TextTruncate=Enum.TextTruncate.AtEnd
x0.BackgroundTransparency=1
local X0=H0(t1,124,25,1,96);X0.BackgroundColor3=e0[5]
local Ze=e0[6]
local I9=c(255,208,83)
local af=H0(t1,126,22,108,103)
af.BackgroundColor3=e0[1]
local function V7(x,y,w,l0,lc)
m0(t1,x,y,w,11,10,l0,lc==I9 and I9 or (x>=126 and e0[6] or Ze))
return m0(t1,x,y+11,w,14,11,"—",lc)
end
local q4=V7(7,24,114,"Field đã chọn")
local bf=V7(7,51,114,"Field đang farm",e0[2])
local O0=V7(7,78,114,"Quest đang làm")
local D5=m0(t1,7,112,115,13,10,"P/s —  H/s —",e0[2])
D5.RichText=true
D5.BackgroundTransparency=0
D5.BackgroundColor3=e0[1]
D5.TextXAlignment=Enum.TextXAlignment.Center
G0(D5,4)
O0.Size=u(114,22);O0.TextWrapped=true;O0.TextYAlignment=Enum.TextYAlignment.Top
local G6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
G6[i]=V7(131,24+(i-1)*25,104,k,i%2==0 and I9 or e0[2])
end
local V2,T0,q1,X2={},{},{},{}
a0.questChoices=T0
local E5={"Polar Bear","Bucko Bee","Riley Bee"}
local R2={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function W7(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function J9(u0)
local l3={}
local function e4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=W7(x.Text)
if t~="" then table.insert(l3,t) end
end
end
e4(u0)
for _,x in ipairs(u0:GetDescendants()) do e4(x) end
return l3
end
local function k2() return pg:FindFirstChild("ScreenGui") end
local function H6(q)
return q.npc~=nil and table.find(E5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local X7,Y7,K9
local Z7,N4={},{}
local function L9() K9=true end
local function mc()
for _,x4 in ipairs(Z7) do x4:Disconnect() end
table.clear(Z7)
for _,x4 in pairs(N4) do x4:Disconnect() end
table.clear(N4)
end
local function x5(v)
L9()
if not N4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
N4[v]=v:GetPropertyChangedSignal("Text"):Connect(L9)
end
end
local function cf(v)
L9()
if N4[v] then N4[v]:Disconnect();N4[v]=nil end
end
J1.Destroying:Connect(mc)
local function a8()
local k0=k2()
if Y7 and X7 and k0 and X7:IsDescendantOf(k0) and not K9 then return Y7 end
local nc=k0 and k0:FindFirstChild("Menus")
local M9=nc and nc:FindFirstChild("Quests",true)
local O4=M9 and (M9:FindFirstChild("Content",true) or M9)
local y1={}
local oc=O4~=X7
if oc then
mc()
X7=O4
Y7=nil
if O4 then
Z7[1]=O4.DescendantAdded:Connect(x5)
Z7[2]=O4.DescendantRemoving:Connect(cf)
end
end
if not O4 then return y1 end
local N9=O4:GetDescendants()
if oc then for _,v in ipairs(N9) do x5(v) end end
local s3={}
for _,t3 in ipairs(N9) do
if t3.Name~="TitleBar" and not (t3.Name=="Title" and not t3.Parent:FindFirstChild("TitleBar") and t3.Parent.Name~="TitleBar") then continue end
local H0=t3.Parent
local d0=""
for _,s in ipairs(J9(t3)) do if #s>#d0 then d0=s end end
if #d0<3 or d0=="Quests" or y1[d0] then continue end
local q={name=d0,tasks={}}
if t3:IsA("GuiObject") then
table.insert(s3,{y=t3.AbsolutePosition.Y,q=q})
end
for _,M0 in ipairs(E5) do if d0:find(M0,1,true) then q.npc=M0 end end
if not q.npc then
local O9=d0:match("^(.-)'s ") or d0:match("^(.-)’s ")
local V0=O9 and workspace:FindFirstChild("NPCs")
if V0 and V0:FindFirstChild(O9) then q.npc=O9 end
end
local t1=a0.machineStats
local K0=t1 and type(t1.Quests)=="table" and t1.Quests.Active
if type(K0)=="table" then
for l0,I6 in pairs(K0) do
if type(I6)=="table" and (l0==d0 or I6.Name==d0 or I6.Title==d0) then
for _,M0 in ipairs(E5) do
if I6.NPC==M0 or I6.Giver==M0 then q.npc=M0 end
end
end
end
end
local Q1,pc=0,0
local P9={}
for _,x in ipairs(H0:GetDescendants()) do
if x==t3 or x:IsDescendantOf(t3) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=W7(x.Text):lower():gsub(",","")
if t=="" then continue end
local U0=x.Parent
if U0~=H0 and not P9[U0] then
local b8=table.concat(J9(U0)," "):lower():gsub(",","")
local _,n=b8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not b8:find("complete!",1,true)) or (n==0 and b8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=b8;P9[U0]=true
end
elseif P9[U0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local u2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,M0 in ipairs(E5) do
if t:find(M0:lower(),1,true) then q.npc=M0;q.ready=true end
end
end
if a or u2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
Q1+=1
if u2 then pc+=1;continue end
local X0=t
if a and not t:find("%a") and x.Parent~=H0 then X0=table.concat(J9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,X0)
end
end
q.ready=q.ready or (Q1>0 and Q1==pc) or d0:lower():find("complete!",1,true)~=nil
y1[d0]=q
end
table.sort(s3,function(a,b)return a.y<b.y end)
if #s3>0 and (#s3==1 or s3[1].y<s3[#s3].y) then
local j4={}
for _,x in ipairs(N9) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=W7(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#s3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if s3[m].y<=y then lo=m else hi=m-1 end
end
local l1=s3[lo]
if y<=l1.y or t==l1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,M0 in ipairs(E5) do
if t:find(M0:lower(),1,true) and (not l1.q.npc or l1.q.npc==M0) then
l1.q.npc=M0;l1.q.handIn=true;l1.q.ready=true
end
end
end
local qc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if qc or t:match("^%d+%s*/") or t=="complete!" then
j4[l1]=j4[l1] or {}
table.insert(j4[l1],{y=y,t=t,action=qc})
end
end
for l1,V2 in pairs(j4) do
table.sort(V2,function(a,b)return a.y<b.y end)
local J6={}
local rc,E6=0,0
local Q1={}
for _,U0 in ipairs(V2) do
local t=U0.t
if not U0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local B0=24
local K6=""
for _,Q9 in ipairs(V2) do
local d=math.abs(Q9.y-U0.y)
if not Q9.action and d<B0 then B0=d;K6=" "..Q9.t end
end
t=t..K6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then rc+=1;continue end
if not a then E6+=1 end
if a and not Q1[t] then Q1[t]=true;table.insert(J6,t) end
end
if l1.q.handIn then table.clear(l1.q.tasks);l1.q.ready=true
elseif #J6==0 and rc>0 and E6==0 and #l1.q.tasks==0 then
l1.q.ready=true
elseif #J6>0 then
l1.q.ready=false
for _,X0 in ipairs(l1.q.tasks) do
if not Q1[X0] and not X0:match("^%d+%s*/") and not X0:find("complete!",1,true) and not X0:match("^collect ") and not X0:match("^defeat ") then
table.insert(J6,X0)
end
end
l1.q.tasks=J6
end
end
end
Y7,K9=y1,false
return y1
end
local function R7(sp)
local c8=sp:FindFirstChild("TimerGui",true)
local m0=c8 and c8:FindFirstChild("TimerLabel",true)
if c8 and c8.Enabled and m0 and m0.Visible then
local t=W7(m0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local t1=a0.machineStats
local U1=t1 and t1.MonsterTimes
local a1=type(U1)=="table" and tonumber(U1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if a1 and cd and a1>1e9 then return math.max(0,math.ceil(a1+cd.Value-workspace:GetServerTimeNow())) end
end
local R9,d8,S9={},{},{}
local K1
local function T9(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local df={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function ef(Y2)
local G4=false
local function sc(J0)
return J0~=nil and (J0==j0 or J0==j0.Character or J0==j0.Name
or tonumber(J0)==j0.UserId or (typeof(J0)=="Instance" and j0.Character and J0:IsDescendantOf(j0.Character)))
end
for _,l0 in ipairs(df) do
local H4=Y2:FindFirstChild(l0)
if H4 and H4:IsA("ValueBase") then
if not sc(H4.Value) then return false end
G4=true
end
local v=Y2:GetAttribute(l0)
if v~=nil then
if not sc(v) then return false end
G4=true
end
end
return G4
end
local function ff(C0)
local b0=os.clock()
local U9={}
for d0,q in pairs(C0) do
if not T0[d0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then U9[k=="rhino" and "rhino beetle" or k]=d0 end
end
end
end
local O2,u3={},{}
local function tc(d0,h0,i2)
if not h0 or not i2 then return end
if i2==0 then
O2[d0]=O2[d0] or {};O2[d0][h0]=true
else u3[d0]=math.min(u3[d0] or math.huge,i2) end
end
local V0=workspace:FindFirstChild("MonsterSpawners")
local e8
for id,h0 in pairs(R2) do
local w1=T9(id)
local sp=V0 and V0:FindFirstChild(id)
local i2=sp and R7(sp)
if i2 and i2>0 then
R9[id]=b0+i2
d8[id]=nil
elseif R9[id] then
i2=math.max(0,math.ceil(R9[id]-b0))
end
if i2 and i2>0 then tc(w1,h0,i2) end
if not U9[w1] then d8[id]=nil;continue end
if (i2 and i2>0) or d8[id] or (S9[id] or 0)>b0 or (q1[h0] or 0)>b0 then continue end
if K1 and K1.id==id then
if b0-K1.start>75 then S9[id]=b0+90 else e8=K1 end
elseif not e8 and Z0[h0] then
e8={id=id,field=h0,start=b0}
end
end
K1=e8
if K1 then K1.quest=U9[T9(K1.id)] end
for _,Y2 in ipairs(n4:GetChildren()) do
local s0=n7(Y2)
if s0 and ef(Y2) then
for _,d0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if Y2.Name:lower():find(d0,1,true) then
local h0=W4(s0)
tc(d0,h0,0)
end
end
end
end
if K1 and O2[T9(K1.id)] then K1=nil end
return O2,u3
end
function a0.checkSpawn(h,r,h0)
if not a0.autoQuest or not K1 or K1.field~=h0 then return false end
local p=K1
local V0=workspace:FindFirstChild("MonsterSpawners")
local sp=V0 and V0:FindFirstChild(p.id)
local o0=Z0[h0].pos
if sp then
local s0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if s0 then o0=s0.Position end
end
local uc=o0-r.Position
local d=Vector3.new(uc.X,0,uc.Z).Magnitude
p0(x0,"Kiểm tra • "..p.id)
if d>14 then
p.arrived=nil
if not p.move or os.clock()-p.move>0.5 then
p.move=os.clock()
h:MoveTo(Vector3.new(o0.X,r.Position.Y,o0.Z))
end
else
p.arrived=p.arrived or os.clock()
if os.clock()-p.arrived>=3 then
if sp then d8[p.id]=true else S9[p.id]=os.clock()+90 end
K1=nil
end
end
return true
end
local gf={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function vc(t)
local h0
for f in pairs(Z0) do
if t:find(f:lower(),1,true) and (not h0 or #f>#h0) then h0=f end
end
return h0
end
local function hf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local h0=vc(t)
if h0 then
local i,j=t:find(h0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local o3={}
for jf in t:gmatch("%a+") do
local id=gf[jf]
if id then o3[tostring(id)]=true end
end
return h0 or H1[1] or "Sunflower Field",o3
end
local function wc(C0,O2,u3,b0)
local L6={}
local V9,d1={},{}
local f8,n3={},nil
local W9=false
local Z2,i1
local function X9(h0,t,Y9)
if not h0 or not Z0[h0] or (q1[h0] or 0)>b0 then return end
V9[h0]=(V9[h0] or 0)+Y9
d1[h0]=d1[h0] or {}
table.insert(d1[h0],t)
if not f8[h0] or Y9>f8[h0].weight then f8[h0]={name=n3,weight=Y9} end
end
for d0,q in pairs(C0) do
if not T0[d0] then continue end
n3=d0
if q.ready and q.npc and (q1[q.npc] or 0)<=b0 then i1=i1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,w1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(w1,1,true) and not (w1=="rhino beetle" and t:find("rhino")) then continue end
for h0 in pairs(O2[w1] or {}) do X9(h0,t,3) end
if u3[w1] and (not Z2 or u3[w1]<Z2.time) then Z2={name=w1,time=u3[w1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local h0,o3=hf(t)
if h0 then
L6[h0]=L6[h0] or {}
for k in pairs(o3) do L6[h0][k]=true end
X9(h0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local h0=vc(t)
if not h0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then h0="Rose Field"
elseif t:find("blue pollen") then h0="Pine Tree Forest"
elseif t:find("white pollen") then h0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then W9=d0 end
end
X9(h0,t,1)
end
end
end
local B0,O1=nil,0
for h0,n in pairs(V9) do
if n>O1 or (n==O1 and h0==a0.questField) then B0,O1=h0,n end
end
a0.questPetals=nil
if B0 and L6[B0] then
local o3=L6[B0]
local l0=B0
for i=1,11 do if o3[tostring(i)] then l0..=":"..i end end
a0.questPetals={field=B0,colors=o3,key=l0,mode=next(o3) and 3 or 1}
end
if B0 then table.sort(d1[B0]) elseif W9 then return H1[1],"general",i1,Z2,W9 end
return B0,B0 and table.concat(d1[B0],"|"),i1,Z2,B0 and f8[B0].name
end
local function xc(C0)
for d0,q in pairs(C0) do
local W1=q.npc and X2[q.npc]
if not W1 or not H6(q) then continue end
if os.clock()>W1.expires then X2[q.npc]=nil;continue end
if (not C0[W1.old] and not W1.before[d0]) or (d0==W1.old and W1.removed and not q.ready) then
T0[W1.old]=nil;T0[d0]=true;X2[q.npc]=nil
end
end
end
local function kf(C0)
for _,M0 in ipairs(E5) do
local yc=M0..":"
local M6
for d0,q in pairs(C0) do
if q.npc==M0 and H6(q) then
if M6 then M6=nil;break end
M6=d0
end
end
if M6 then
local s2={}
for d0,on in pairs(T0) do
if on and not C0[d0] and d0:sub(1,#yc)==yc then table.insert(s2,d0) end
end
if #s2>0 then
for _,d0 in ipairs(s2) do T0[d0]=nil end
T0[M6]=true
X2[M0]=nil
end
end
end
end
local r3,i1,w0,p3={},nil,nil,0
local N6,Z9,zc
local function E3()
if a0.talking then return end
local C0=a8()
r3=C0
a0.plannedQuest=nil
a0.questPetals=nil
xc(C0)
kf(C0)
local o1=0
for d0 in pairs(C0) do if T0[d0] then o1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and M3.Visible and os.clock()>=(a0.resumeUI or 0) then
if zc~=C0 or not N6 then
zc=C0
local g4={}
for d0 in pairs(C0) do table.insert(g4,d0) end
table.sort(g4,function(a,b)
if (T0[a]==true)~=(T0[b]==true) then return T0[a]==true end
return a<b
end)
local l0=tostring(o1).."|"..table.concat(g4,"\n")
if N6~=l0 then
for d0,b in pairs(V2) do if not C0[d0] then b:Destroy();V2[d0]=nil end end
for i,d0 in ipairs(g4) do
local b=V2[d0]
if not b then
b=h1(i4,u(0,0),u(310,34),"")
V2[d0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;G0(b,5)
b.Activated:Connect(function()
T0[d0]=not T0[d0] or nil
N6=nil
if not T0[d0] and r3[d0] and H6(r3[d0]) then X2[r3[d0].npc]=nil end
a0.questField=nil;i1=nil;w0=nil;table.clear(q1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=T0[d0] and e0[3] or e0[4]
b.Text=(T0[d0] and "  ✓  " or "  ○  ")..d0
end
L0.Text="Danh sách quest  ·  "..o1.."/"..#g4
i4.CanvasSize=u(0,#g4*38)
N6=l0
end
end
end
if not a0.autoQuest or not a0.autoFarm or o1==0 then
i1=nil;a0.questField=nil;w0=nil
p0(k1,not next(C0) and "Mở Quests trong game để đồng bộ" or o1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if M2 or f2 or a0.talking then
if M2 or f2 then k1.Text="Đợi nộp phấn và Balloon" end
p3=os.clock();return
end
if Z9 and Z9(C0) then return end
for d0,q in pairs(C0) do
if T0[d0] and q.ready and q.npc and (q1[q.npc] or 0)<=os.clock() then
if not i1 then u1+=1;z0.stopPatrol() end
i1=q;a0.questField=nil;w0=nil
p0(k1,"Chờ tới NPC • "..q.npc)
return
end
end
local O2,u3=ff(C0)
if K1 then
a0.questField=K1.field;i1=nil;w0=nil
a0.plannedQuest=K1.quest
p0(k1,"Dò • "..K1.id)
return
end
local b0=os.clock()
local h0,O6,M0,Z2,Ac=wc(C0,O2,u3,b0)
if h0 and (O6~=w0 or h0~=a0.questField) then w0=O6;p3=b0 end
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if h0 and (not k0 or not Z0[h0] or not Z1(k0.Position,Z0[h0])) then p3=b0 end
if h0 and O6~="general" and b0-p3>90 then
q1[h0]=b0+120
h0,O6,M0,Z2,Ac=wc(C0,O2,u3,b0)
w0=O6;p3=b0
end
a0.questField=h0;i1=M0
a0.plannedQuest=h0 and Ac or nil
local Bc=H1[1] or "Chọn field dự phòng"
p0(k1,M0 and ("Trả • "..M0.npc) or (h0 and ("Quest → "..h0) or ("Dự phòng • "..Bc)))
if Z2 and not M0 and not h0 then k1.Text=string.format("%s %d:%02d · %s",Z2.name,math.floor(Z2.time/60),Z2.time%60,h0 or Bc) end
end
local v=Vector3.new
local aa={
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
local function lf(P1,p)
local n1,s1=1,math.huge
for i=2,#P1 do
local a=P1[i-1]
local d=P1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local Cc=p-(a+d*t)
local O1=Cc.Magnitude+math.abs(Cc.Y)
if O1<s1 then s1=O1;n1=i end
end
return n1,s1
end
local function mf(h,r,o0,i0)
local nf=os.clock()+6
local Dc=0
local Ec=-math.huge
while not i0() and os.clock()<nf do
local p=r.Position
if math.abs(p.X-o0.X)>6 then return false end
local J3=h.FloorMaterial~=Enum.Material.Air
if p.Y>=o0.Y-1 and math.abs(p.Z-o0.Z)<4 then return true end
h:MoveTo(o0)
if J3 and p.Y<o0.Y-1 and os.clock()>Dc and p.Y>Ec+1 then
Ec=p.Y;Dc=os.clock()+0.5;h.Jump=true
end
Q2.PreSimulation:Wait()
end
return false
end
local function Fc(q,h,r,i0,y1)
local P1=aa[q.npc]
if not P1 then return true end
local n1,p2=lf(P1,r.Position)
if not y1 and (p2>13 or n1==2 and (r.Position-P1[1]).Magnitude<14) then
p0(x0,"Đến cửa • "..q.npc)
if not B1(h,r,P1[1],i0,3,false) then return false end
n1=2
elseif y1 then
if p2>24 then return false end
if (r.Position-P1[#P1]).Magnitude<21 then n1=#P1 else n1-=1 end
end
local of=y1 and -1 or 1
for i=n1,y1 and 1 or #P1,of do
if i0() then return false end
p0(x0,(y1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#P1)
local o0=P1[i]
local ok=false
for r5=1,2 do
if i0() then return false end
if not y1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=mf(h,r,o0,i0)
else
ok=B1(h,r,o0,i0,2.5,true,true)
end
if ok then break end
if not i0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function K0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and T0[q.name] and not f2 and not M2
end
local function pf(h,r,A0,i0)
if (r.Position-A0.Position).Magnitude<7 then return true end
if f0.air and r.Position.Y<95 then a0.airTravel(h,r,A0.Position,"Polar Bear",i0) end
if i0() then return false end
if r.Position.Y<60 then
if not B1(h,r,WP.cong_15,i0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if i0() or not B1(h,r,p,i0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not B1(h,r,WP.chan_doc_mountain,i0,4,false) then return false end
if not B1(h,r,WP.giua_doc_mountain,i0,3,true,true) then return false end
end
if r.Position.Z< -162 and not B1(h,r,WP.giua_doc_mountain_2,i0,3,false,true) then return false end
if r.Position.Z< -130 and not B1(h,r,WP.giua_doc_mountain_3,i0,3,false,true) then return false end
if r.Position.Z< -100 and not B1(h,r,WP.giua_doc_mountain_4,i0,3,false,true) then return false end
return B1(h,r,A0.Position,i0,3,false,true)
end
local function ba(L1,M0)
if not L1 or not L1:IsA("GuiObject") or not L1.Visible then return end
local V1,a3,D1
local j4={}
for _,v in ipairs(L1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local u0=v
while u0 and u0~=L1 and (not u0:IsA("GuiObject") or u0.Visible) do u0=u0.Parent end
if u0~=L1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==M0:lower():gsub("^gifted ","") then a3=true end
if t:lower():find("click to continue",1,true) then
V1=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then D1=true end
table.insert(j4,t)
end
end
if #j4==0 and not V1 then return end
local X1=L1:FindFirstChild("ButtonOverlay") or L1:FindFirstChild("ButtonOverlay",true)
if X1 and (not X1:IsA("GuiButton") or not X1.Visible) then X1=nil end
return L1,a3 and not D1 and (V1 or X1),table.concat(j4,"\n"),a3,X1
end
local P6,F5=nil,0
local function g8(k0,M0)
if not k0 then return end
local h8=k0:FindFirstChild("NPC")
local d,p,X0,m,o=ba(h8,M0)
if m and p then return d,p,X0,m,o end
if P6 and P6.Parent then
local u0=P6
while u0 and u0:IsA("GuiObject") and u0.Visible do
local I1,S0,N3,ok,X1=ba(u0,M0)
if ok and S0 then return I1,S0,N3,ok,X1 end
u0=u0.Parent
end
end
if (h8 and h8:IsA("GuiObject") and not h8.Visible and not a0.talking) or not k0.GetDescendants or os.clock()<F5 then return d,p,X0,m,o end
F5=os.clock()+1.2
for _,v in ipairs(k0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local u0=v.Parent
local k5=true
while u0 and u0~=pg do
if (u0:IsA("GuiObject") and not u0.Visible) or (u0:IsA("ScreenGui") and not u0.Enabled) then k5=false;break end
u0=u0.Parent
end
if not k5 then continue end
u0=v.Parent
while u0 and u0:IsA("GuiObject") do
local I1,S0,N3,ok,X1=ba(u0,M0)
if ok then
P6=u0
return I1,S0,N3,ok,X1
end
u0=u0.Parent
end
P6=v.Parent
d=d or v.Parent
end
return d,p,X0,m,o
end
local function qf(L1,V1,X1,r5,M0,t2)
if not v2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local Gc=game:GetService("GuiService"):GetGuiInset()
dx,dy=Gc.X or 0,Gc.Y or 0
end)
local function ca(x,y)
for _,G5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if G5==L1 or G5:IsDescendantOf(L1) then return true end
if G5.Active or G5:IsA("GuiButton") or G5:IsA("TextBox") then
return false,"Vướng "..G5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function Hc(Y1)
if not Y1 or Y1.AbsoluteSize.X<1 or Y1.AbsoluteSize.Y<1 then return end
local p=Y1.AbsolutePosition+Y1.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,P4=ca(x,y)
if ok then
if r5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and P4=="Chưa khớp tọa độ" then
local rf,da=ca(x+dx,y+dy)
if rf then return x+dx,y+dy,x+dx,y+dy end
P4=da
end
return nil,P4
end
local n1=(r5~=1 and X1) or V1
local x,y,mx,my=Hc(n1)
if not x and X1 and X1~=V1 then
local ax,ay,bx,by=Hc(n1==V1 and X1 or V1)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() v2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or q2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,da=ca(x,y)
if not ok then return false,da end
local O2,F1,O0,a3=g8(k2(),M0)
if O0~=t2 or O2~=L1 or not a3 or not F1 then return false,"UI đã đổi" end
v2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
v2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function Ic(q,h,r)
local A5,_,_,a3=g8(k2(),q.npc)
local Q6=A5 and a3
local V0=workspace:FindFirstChild("NPCs")
local M0=V0 and V0:FindFirstChild(q.npc)
local A0=M0 and M0:FindFirstChild("Platform")
if A0 and not A0:IsA("BasePart") then A0=nil end
if not Q6 and not A0 then k1.Text="Thiếu bệ • "..q.npc;return end
local w3=os.clock()+120
local R6=Q6
local Q4
local function i0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not T0[q.name]
or not r.Parent or j0.Character~=r.Parent or h.Health<=0 then return true end
if R6 then return false end
return not K0(q) or (not Q6 and not A0.Parent) or os.clock()>w3
end
local function q0(N3)
p0(k1,N3)
p0(x0,N3)
end
q0("Đến bệ • "..q.npc)
if Q6 then
q0("Tiếp tục thoại • "..q.npc)
elseif A5 then
p0(k1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not pf(h,r,A0,i0) then return end
elseif aa[q.npc] then
if (r.Position-A0.Position).Magnitude>=7 then
if not Fc(q,h,r,i0,false) or i0() then return end
if not B1(h,r,A0.Position,i0,3,true,true) then return end
end
elseif not g9(h,r,{},A0.Position,"Trả quest • "..q.npc,i0) then return end
if i0() then return end
if not Q6 then q0("Kiểm tra E • "..q.npc) end
w3=os.clock()+40
local R4=H6(q)
local L3={}
for d0 in pairs(a8()) do L3[d0]=true end
local O3,ea,Jc=0,0,false
local fa=false
local ga,i8,S4=nil,0,0
while not i0() do
task.wait(0.35)
if i0() then return end
if q2:GetFocusedTextBox() then q0("Đang nhập chữ");continue end
local k0=k2()
if not k0 then Q4=nil;q0("Chờ ScreenGui");continue end
local F1=k0:FindFirstChild("ActivateButton")
local M1=F1 and F1:FindFirstChild("TextBox",true)
local L1,V1,t2,a3,X1=g8(k0,q.npc)
if R6 and not L1 then
local I1=k0:FindFirstChild("NPC")
if I1 and I1:IsA("GuiObject") and I1.Visible then
Q4=nil
q0("Chờ câu tiếp • "..q.npc)
continue
end
Q4=Q4 or os.clock()
if os.clock()-Q4<3 then
q0("Xác nhận đóng • "..q.npc)
continue
end
R6=false
if i0() then return end
end
if L1 then
R6=true
Q4=nil
w3=os.clock()+40
if not a3 then
q0("Chờ đóng hội thoại khác")
continue
end
if O3==0 then
O3=1
if R4 then X2[q.npc]={old=q.name,before=L3,expires=os.clock()+120} end
end
if R4 and X2[q.npc] then X2[q.npc].expires=os.clock()+120 end
ea=os.clock()+1
if t2~=ga then
q0("Đọc thoại • "..q.npc)
ga,i8,S4=t2,os.clock()+0.2,0
continue
end
if not V1 then q0("Chờ nút • "..q.npc);continue end
if S4>=3 then
q0("Thử lại thoại • "..q.npc)
if os.clock()<i8+2 then continue end
S4=0
end
if os.clock()>=i8 then
local ok,Kc,P4=pcall(qf,L1,V1,X1,S4,q.npc,t2)
if ok and Kc then
S4+=1
q0("Click "..S4.." • "..q.npc)
elseif not ok then
q0("Lỗi click • "..q.npc)
warn("BeeField NPC click",Kc)
S4+=1
else
q0(P4.." • "..q.npc)
end
i8=os.clock()+1.5
end
elseif not A0 or not A0.Parent or (r.Position-A0.Position).Magnitude>=8 then
return
elseif os.clock()>ea then
ga=nil
local C0=a8()
if O3>0 then
if not R4 and not C0[q.name] then return end
if R4 then
local W1=X2[q.npc]
if not C0[q.name] and W1 then W1.removed=true end
for d0,ha in pairs(C0) do
if ha.npc==q.npc and H6(ha) and ((not L3[d0] and not C0[q.name]) or
(d0==q.name and W1 and W1.removed and not ha.ready)) then
q0("Đã nhận • "..q.npc)
return
end
end
if fa then
q0("Chờ quest mới • "..q.npc)
continue
end
if not C0[q.name] then
q0("Nhận tiếp • "..q.npc)
end
end
if C0[q.name] or not R4 then
q0("Chưa thấy thoại • "..q.npc)
if O3>=2 or Jc or not C0[q.name] or not C0[q.name].ready then continue end
if not M1 or not F1.Visible or not M1.Text:lower():find("talk") then continue end
Jc=true;O3=0
end
end
if not F1 or not F1.Visible then q0("Chờ nút E • "..q.npc);continue end
local E0=M1 and M1.Text:lower() or ""
if not E0:find(q.npc:lower(),1,true) and F1.GetDescendants then
for _,v in ipairs(F1:GetDescendants()) do
if v:IsA("TextLabel") or v:IsA("TextButton") then
local J0=v.ContentText:lower()
if v.Visible and J0:find(q.npc:lower(),1,true) then E0=J0;break end
end
end
end
if not E0:find(q.npc:lower(),1,true) then q0("Chưa đúng E • "..q.npc);continue end
if not E0:find("talk") or E0:find("buy") or E0:find("cost") then return end
if O3>=2 then q0("Chờ quest mới • "..q.npc);continue end
if O3==0 then
if not C0[q.name] or not C0[q.name].ready then return end
if R4 then X2[q.npc]={old=q.name,before=L3,expires=os.clock()+120} end
end
fa=O3>0 and R4
q0((fa and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
R6=true;Q4=nil
s5();O3+=1;ea=os.clock()+2
end
end
end
local S6={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=i1
local T4=a0.retryQuest
if T4 then
if not K0(T4) or not r3[T4.name] or not r3[T4.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(q1[T4.npc] or 0) then
p0(k1,"Thử lại • "..T4.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or T4
end
end
if not q or not K0(q) then return false end
i1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,N2=pcall(Ic,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and T0[q.name]
and r.Parent and j0.Character==r.Parent and h.Health>0 do
local k0=k2()
local I1=k0 and k0:FindFirstChild("NPC")
if not I1 or not I1:IsA("GuiObject") or not I1.Visible then break end
p0(k1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,N2=pcall(Ic,q,h,r)
end
local ia=false
local sf,T6=pcall(a8)
if sf then
local W1=X2[q.npc]
ia=(not T6[q.name] and (next(T6)~=nil or (W1 and W1.removed))) or
(W1 and W1.removed and T6[q.name] and not T6[q.name].ready)
end
if ia and aa[q.npc] and K0(q) and j0.Character==r.Parent and h.Health>0 then
local w3=os.clock()+45
local function tf()
return not K0(q) or not r.Parent or j0.Character~=r.Parent or h.Health<=0 or os.clock()>w3
end
local uf,u2=pcall(Fc,q,h,r,tf,true)
if not uf or not u2 then k1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if ia then
S6[q.name]=nil
q1[q.npc]=nil
xc(T6)
pcall(E3)
elseif K0(q) then
S6[q.name]=(S6[q.name] or 0)+1
if S6[q.name]>=3 then
S6[q.name]=nil
q1[q.npc]=os.clock()+30
p0(k1,"Chưa trả được • "..q.npc)
else
q1[q.npc]=os.clock()+4
a0.retryQuest=q
p0(k1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",N2) end
return true
end
Z9=function(C0)
if a0.talking then return true end
local k0=k2()
for d0,q in pairs(C0) do
if not T0[d0] or not q.ready or not q.npc then continue end
local L1,_,_,a3=g8(k0,q.npc)
if not L1 or not a3 then continue end
local W0=j0.Character
local h=W0 and W0:FindFirstChildOfClass("Humanoid")
local r=W0 and W0:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
u1+=1
z0.stopPatrol()
i1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,A3=S2(y0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then U7() end
if not on then a0.questPetals=nil;a0.questField=nil;i1=nil;w0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) N6=nil;A3(on) end
task.spawn(function()
local function H5(n)
if not n then return "—" end
for _,K6 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return K6=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,K6) end
n=n/1000
end
return "999+ Qi"
end
local function Lc(E0)
local M7,vf=E0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local J0=tonumber(M7)
if J0 then return J0*(({k=1e3,m=1e6,b=1e9,t=1e12})[vf] or 1) end
end
local I5,F5={},0
local Mc,j8,K2=nil,{},{}
local function Nc()
for _,v in ipairs(K2) do v:Disconnect() end
table.clear(K2);table.clear(j8);table.clear(I5)
end
J1.Destroying:Connect(Nc)
local function Oc(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then j8[v]=true end
end
local function wf(k0,b0)
if not k0 or not k0.Enabled then return end
if k0~=Mc then
Nc()
Mc=k0;F5=0
K2[1]=k0.DescendantAdded:Connect(Oc)
K2[2]=k0.DescendantRemoving:Connect(function(v) j8[v]=nil end)
for _,v in ipairs(k0:GetDescendants()) do Oc(v) end
end
if (not I5[1] or not I5[2]) and b0>=F5 then
F5=b0+1
local Pc=k0.AbsoluteSize.X/2
for v in pairs(j8) do
local c0=v.AbsolutePosition
if c0.Y< -60 or c0.Y>100 or math.abs(c0.X-Pc)>370 then continue end
if Lc(v.ContentText) then
local v1=c0.X+v.AbsoluteSize.X/2<Pc and 2 or 1
I5[v1]=v
end
end
end
local function C5(i)
local v=I5[i]
if not v or not v:IsDescendantOf(k0) then I5[i]=nil;return nil end
local u0=v
while u0 and u0~=k0 do
if u0:IsA("GuiObject") and not u0.Visible then return 0 end
u0=u0.Parent
end
return Lc(v.ContentText) or 0
end
return C5(1),C5(2)
end
local at=os.clock()
local J5,K5
local Qc,Rc,ja,ka=0,0,0,0
while a0.scriptEnabled do
local b0=os.clock()
local B5=b0-at
if J5 then Qc+=J5*B5; ja+=B5 end
if K5 then Rc+=K5*B5; ka+=B5 end
at=b0
J5,K5=wf(k2(),b0)
if J5 then a0.peakPollen=math.max(a0.peakPollen or 0,J5) end
if K5 then a0.peakHoney=math.max(a0.peakHoney or 0,K5) end
if not a0.minimized and a0.activeTab=="farm" then
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local Sc=k0 and z8(k0)
local Tc=a0.autoFarm and not M2 and not a0.usingStation
local h0=Tc and not f2 and not a0.talking and Sc==a0.field() and Sc
local U6
if Tc and a0.autoQuest then
if a0.talking then U6=a0.dialogQuest
elseif not f2 and a0.questField and not i1 then U6=a0.plannedQuest end
end
p0(q4,H1[1] or "Chưa chọn")
p0(bf,h0 or "Không farm")
p0(O0,U6 and T0[U6] and U6 or "Không làm")
p0(D5,'P/s '..H5(J5)..'  <font color="#FFD053">H/s '..H5(K5)..'</font>')
p0(G6[1],H5(ja>0 and Qc/ja))
p0(G6[2],H5(ka>0 and Rc/ka))
p0(G6[3],H5(a0.peakPollen));p0(G6[4],H5(a0.peakHoney))
end
task.wait(0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(T0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,N2=pcall(E3)
if not ok then
a0.questField=nil;i1=nil;k1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",N2) end
end
end
task.wait(1)
end
end)
end
Ye()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (M2 and 0.15 or 0.05) or (f0.standalone and (f0.red or f0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or f0.autoBooster or f0.autoDispenser then
local W0=j0.Character
local h=W0 and W0:FindFirstChildOfClass("Humanoid")
local r=W0 and W0:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if f0.standalone and (f0.red or f0.mobs) and not M2 then
local c=j0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not q2:GetFocusedTextBox() then
local _,f=W4(r)
if not z0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local W0 = j0.Character
if not W0 then continue end
local r0 = W0:FindFirstChild("HumanoidRootPart")
local P0 = W0:FindFirstChild("Humanoid")
if not r0 or not P0 or P0.Health <= 0 then continue end
if a0.talking then continue end
if not H9 then
H9 = true
Db(P0, r0)
end
if f2 then
if M2 then continue end
M2 = true
local B2=u1
task.spawn(function()
local ok, N2 = pcall(function()
local c2 = j0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local k4 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not k4 or k4.Health <= 0 then return end
local A2 = j0:FindFirstChild("SpawnPos")
if not A2 or (A2.Value.Position - o7).Magnitude < 1 then
Db(k4, h2)
A2 = j0:FindFirstChild("SpawnPos")
if not A2 or (A2.Value.Position - o7).Magnitude < 1 then
p0(x0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local D0 = A2.Value.Position
local function V6()
local c = j0.Character
local P0 = c and c:FindFirstChild("Humanoid")
return B2~=u1 or not a0.autoFarm or not a0.scriptEnabled or (not f2 and not f0.balloon) or c~=c2 or not P0 or P0.Health <= 0
end
local function xf()
local c = j0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - D0).Magnitude <= 50 then return {} end
local Uc = z8(h) or (#H1 > 0 and a0.field() or nil)
return Uc and de(Uc, h.Position) or {}
end
a0.airTravel(k4,h2,D0,"Hive",V6)
if V6() then return end
if not g9(k4,h2,xf(),D0,"🍯 Full → về hive",V6) then return end
if V6() or (h2.Position-D0).Magnitude>8 then return end
k4:MoveTo(h2.Position)
local yf=8
local zf  = 8
local Af = 6
local Bf     = 3
local Vc = P5.Value
local k8 = 0
local Wc  = zf
local la    = 0
p0(x0,"Đang nộp phấn...")
task.wait(0.25)
if V6() then return end
if A9()~="running" then s5() end
local W6,A1
local Xc=os.clock()
while task.wait(0.25) do
if B2~=u1 or not a0.scriptEnabled or not a0.autoFarm or j0.Character~=c2
or not h2.Parent or k4.Health<=0 then return end
if (h2.Position-D0).Magnitude>yf+2 then
W6=nil
k4:MoveTo(D0)
p0(x0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local L4=P5.Value
local L2
if f0.balloon then L2=Pe(D0) end
local u2
u2,W6=Qe(L4,f0.balloon,L2,b0,W6)
if u2 then
f2=false
p0(x0,"Đã nộp xong • Quay lại ruộng")
break
end
local d1=L4<Vc or (L2 and A1 and L2<A1)
Vc,A1=L4,L2
if d1 then
k8=0; la=0; Wc=Af
else
k8+=0.25
end
local m0="Phấn "..math.floor(L4)
if f0.balloon then
m0..="  •  Balloon "..(L2 and tostring(L2) or "chưa đọc được")
if W6 then m0..="  •  Xác nhận hết" end
end
p0(x0,m0)
if not W6 and k8>=Wc and b0-Xc>=8 then
local V1=A9()
if V1=="start" or (L4>0 and V1==nil and la<Bf) then
s5(); Xc=b0; la+=1; k8=0
elseif V1~="running" then
p0(x0,m0.."  •  Kiểm tra nút E")
end
end
end
end)
if not ok then
warn("❌ Lỗi khi nộp phấn:", N2)
end
M2 = false
end)
continue
end
if M2 then continue end
if a0.turnQuest(P0,r0) then continue end
if a0.visitStation(P0,r0) then continue end
if not a0.field() then
p0(x0,"Chưa chọn field nào")
P0:MoveTo(r0.Position)
continue
end
if a0.field() ~= Gb then
Gb = a0.field();z7=true;a0.middleRoot=nil
z0.reset()
table.clear(g5)
table.clear(s4)
end
local F0, c1 = Cb()
if not Z1(r0.Position,c1) then F0=nil end
if F0 then a0.middleRoot=nil end
if F0 and a0.checkSpawn(P0,r0,F0) then continue end
if not F0 then
local P2, ma = Cb()
if not P2 then
p0(x0,"Không tìm thấy field")
continue
end
if Z1(r0.Position, ma) then continue end
local i6   = ma.pos
local J2 = function() return not a0.autoFarm or f2 or a0.field()~=P2 end
if P2~="Pepper Patch" or a0.middleRoot~=r0 or a0.middleTrip~=u1 then
a0.airTravel(P0,r0,i6,P2,J2)
end
if J2() or not r0.Parent or P0.Health<=0 then continue end
if Z1(r0.Position,ma) then z0.reset();continue end
if a0.route35(P0,r0,P2,i6,J2) or J2() then continue end
if (P2=="Pepper Patch" or P2=="Coconut Field") and (r0.Position.Y<66 or r0.Position.Z<423 or a0.middleRoot==r0) then task.wait(0.35);continue end
local Q0      = nil
local na = z8(r0)
if na and na ~= P2 then
Q0 = be(na, P2, r0.Position)
end
if not Q0 then
Q0 = ce(P2, r0.Position)
end
g9(P0, r0, Q0, i6,
"→ Đến field: " .. P2, J2,P2=="Stump Field")
continue
end
if z0.step(P0,r0,c1) then z0.stopPatrol(); continue end
re(P0, r0, c1, F0)
if not a0.autoFarm or f2 or a0.field()~=F0 or not r0.Parent or P0.Health<=0 then z0.stopPatrol();continue end
local Y1, d0, oa = L7(r0, c1, nil)
if not Y1 then
p0(x0,"[" .. F0 .. "] Đang di chuyển trong ruộng")
z0.patrol(P0,r0,c1)
continue
end
z0.stopPatrol()
local B2=u1
local Yc,pa,v4=os.clock()+0.05,0,0
local A1,B0,d1,Zc,ad
local function B4(c0,q,b0)
local dx,dz=q.X-c0.X,q.Z-c0.Z
local d=math.sqrt(dx*dx+dz*dz)
local x3=math.clamp(P0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local o0=Vector3.new(q.X+dx*x3,c0.Y,q.Z+dz*x3)
if not Z1(o0,c1) or not z0.safe(c0,o0) then o0=q end
P0:MoveTo(o0)
Zc,ad=q,b0
end
local function l8(t,n,R1)
Y1,d0,oa=t,n,R1
v4=os.clock()
pa=v4+0.1
A1,B0,d1=r0.Position,math.huge,v4
B4(A1,t.Position,v4)
p0(x0,"["..F0.."] "..n..(R1 and " ?" or ""))
end
l8(Y1,d0,oa)
while a0.scriptEnabled do
Q2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or u1~=B2 or f2
or a0.field()~=F0 or not r0.Parent or P0.Health<=0 or j0.Character~=W0 then break end
if a0.stationDue(r0) then break end
local b0=os.clock()
local c0=r0.Position
if not Z1(c0,c1) then break end
local m8=not Z3.allowed(Y1,b0)
local a4,n8=false,false
if not m8 then
local q=Y1.Position
local dx,dz=c0.X-A1.X,c0.Z-A1.Z
local q5=dx*dx+dz*dz
local u=1
if q5>0.0001 and q5<400 then
u=math.clamp(((q.X-A1.X)*dx+(q.Z-A1.Z)*dz)/q5,0,1)
end
local x,z=A1.X+u*dx-q.X,A1.Z+u*dz-q.Z
local y=A1.Y+u*(c0.Y-A1.Y)-q.Y
local z1=x*x+z*z
a4=z1+y*y<16 or (z1<2.25 and math.abs(y)<5)
n8=not Z1(q,c1) or not z0.safe(c0,q)
local d=math.sqrt((c0.X-q.X)^2+(c0.Z-q.Z)^2)
if d<B0-0.4 then B0,d1=d,b0 end
if not a4 and not n8 and b0-ad>=0.14 and
((Zc-q).Magnitude>1.5 or b0-d1>=0.14) then B4(c0,q,b0) end
end
A1=c0
local bd=b0-v4>Yd or b0-d1>0.38
local o8=m8 or a4 or n8 or bd
if m8 or a4 then
if a4 then Z3.mark(Y1,true) end
z0.tokenTurn()
end
if bd and not (m8 or a4 or n8) then Z3.mark(Y1,false) end
local X6
if o8 or b0>=Yc then
Yc=b0+0.05
if z0.step(P0,r0,c1,o8 and Y1 or nil) then break end
X6=z0.preferred
end
if not o8 and X6 and X6[1]~=Y1 then
l8(X6[1],X6[2],true)
elseif o8 then
local t,n,p=L7(r0,c1,Y1)
if not t then
p0(x0,"["..F0.."] Đang di chuyển trong ruộng")
z0.patrol(P0,r0,c1)
break
end
l8(t,n,p)
elseif not oa and b0>=pa then
pa=b0+0.1
local t,n,p=L7(r0,c1,Y1)
if t and p then l8(t,n,p) end
end
end
end
end)
a5.MouseButton1Click:Connect(U7)
a0.connect(q2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or q2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then U7()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
P3="Settings"
local Y6="bss_field_v3_"..tostring(j0.UserId)..".json"
local p8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function qa(Y8)
if p8 and not Y8 then return false end
f0.hold=f0.hold or 0.18
if not writefile then return false end
local n0={version=3,userId=j0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
khoangcachpart=a0.khoangcachpart,autoSp=k7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=H1[1],discovered=table.clone(g1.extra),tokenPriority={},misc=table.clone(f0),panel=a0.farmPanel}
for _,t in ipairs(Q3) do n0.tokenPriority[t.id]=t.priority end
local ok,N2=pcall(function()
if a0.sameData(n0,a0.savedData) and isfile and isfile(Y6) then return end
local G1=s8:JSONEncode(n0)
writefile(Y6,G1)
a0.savedData=s8:JSONDecode(G1)
end)
if not ok then warn(N2) end
return ok
end
local function Cf()
if not readfile or not isfile then return nil end
local ok,n0=pcall(function()
local Q0=isfile(Y6) and Y6 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(Q0) then
local G1=readfile(Q0)
local dd=s8:JSONDecode(G1)
if Q0==Y6 then a0.savedData=dd end
return dd
end
end)
if not ok then error(n0,0) end
if n0~=nil and type(n0)~="table" then error("Invalid settings",0) end
if n0 and n0.userId and n0.userId~=j0.UserId then return nil end
return n0
end
local function Df(n0)
if not n0 then return false end
local function sa(x,s2,Ef)
return type(x)=="number" and math.clamp(x,1,Ef) or s2
end
a0.walkSpeed=sa(n0.walkSpeed,a0.walkSpeed,M5.maxWalkSpeed)
a0.jumpPower=sa(n0.jumpPower,a0.jumpPower,M5.maxJumpPower)
a0.khoangcachpart=sa(n0.khoangcachpart,a0.khoangcachpart,50)
X4.Text=tostring(a0.walkSpeed); Y4.Text=tostring(a0.jumpPower); T5.Text=tostring(a0.khoangcachpart)
a0.movementReady=false
a0.setOutsideOnly(n0.outsideOnly==true)
a0.setSpeed(n0.speedOn~=false)
a0.setJump(n0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local Z6=type(n0.misc)=="table" and n0.misc or {}
f0.hold=Z6.hold or 0.18
a0.boost=nil
ui.setPetalFilter(Z6)
for k,A3 in pairs(ui.set) do A3(Z6[k]==true or (k=="air" and Z6.air==nil)) end
for k,X5 in pairs(ui.boxes) do X5(Z6[k]) end
Ld(n0.autoSp==true)
ui.dig(n0.autoDig==true)
if n0.userId==j0.UserId and j0.UserId then
if type(n0.peakPollen)=="number" then a0.peakPollen=math.max(a0.peakPollen or 0,n0.peakPollen) end
if type(n0.peakHoney)=="number" then a0.peakHoney=math.max(a0.peakHoney or 0,n0.peakHoney) end
end
a0.restoringQuest=true
a0.setQuest(n0.autoQuest==true)
a0.restoringQuest=false
table.clear(a0.questChoices)
if type(n0.questChoices)=="table" then
for d0,on in pairs(n0.questChoices) do if type(d0)=="string" and on==true then a0.questChoices[d0]=true end end
end
table.clear(H1)
if Z0[n0.selectedField] then table.insert(H1,n0.selectedField) end
for d0,b in pairs(i7) do b.BackgroundColor3=d0==H1[1] and m4 or r2 end
if type(n0.discovered)=="table" then
for id,d0 in pairs(n0.discovered) do
if type(d0)=="string" and #d0<=32 then g1.insert(id,d0,false,true) end
end
end
if type(n0.tokenPriority)=="table" then
for _,b in ipairs(n2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=Q3[b.LayoutOrder]
if t and type(n0.tokenPriority[t.id])=="boolean" then
t.priority=n0.tokenPriority[t.id]
N5[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and m4 or r2
end
end
end
local h4=n0.panel~="field"
a0.farmPanel=h4 and "token" or "field"
n2.Visible=h4;o2.Visible=not h4
w2.BackgroundColor3=h4 and u8 or r2
x2.BackgroundColor3=h4 and r2 or v8
z7=true
z0.reset()
return true
end
do
local u=UDim2.fromOffset
x1(e2,18,10,460,24,"CẤU HÌNH  /  LƯU TRÊN MÁY",true)
x1(e2,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,Ff=S2(e2,u(435,225),u(40,20),false,function(v) f0.standalone=v end)
ui.set.standalone=Ff
local ta=Q5(e2,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
f0.delay=math.clamp(tonumber(v) or f0.delay,0.12,1)
ta.Text=string.format("%.2f",f0.delay)
end
ui.boxes.delay(f0.delay)
ta.FocusLost:Connect(function() ui.boxes.delay(ta.Text) end)
x1(e2,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,D6=S2(e2,u(435,77),u(40,20),true,function(on) f0.air=on end)
ui.set.air=D6
x1(e2,18,106,400,22,"Speed chỉ ngoài field")
local _,Gf=S2(e2,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=Gf
local ed=h1(e2,u(18,140),u(222,38),"Lưu cấu hình")
ed.BackgroundColor3=m4
local Hf=h1(e2,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local b3=x1(e2,18,192,466,25,"",true)
x1(e2,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function If()
local n0=Cf()
if n0 and a0.autoFarm then U7() end
b3.Text=Df(n0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function fd()
local ok,P4=pcall(If)
p8=not ok
if not ok then
b3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(P4))
end
end
ed.Activated:Connect(function()
local gd=qa(true)
if gd then p8=false end
b3.Text=gd and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
Hf.Activated:Connect(fd)
fd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not p8 and not qa() then b3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(S5.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
S5.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
e7.MouseButton1Click:Connect(function()
qa()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
local p = workspace:FindFirstChild(L5); if p then p:Destroy() end
J1:Destroy()
end)
H8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(X4.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,M5.maxWalkSpeed); X4.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
I8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(Y4.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,M5.maxJumpPower); Y4.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
Da.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(T5.Text); if not v then return end
a0.khoangcachpart = math.clamp(v,1,50); T5.Text = tostring(a0.khoangcachpart)
local p = workspace:FindFirstChild(L5)
if p then
local W0 = j0.Character
local l1 = W0 and W0:FindFirstChild("Head")
if l1 then p.CFrame = l1.CFrame * CFrame.new(0,a0.khoangcachpart,0) end
end
end)
do
local K0={}
function a0.refreshLocate()
local hd={}
local function q8(s0,L0,j5)
if not s0 or not s0:IsA("BasePart") then return end
hd[s0]=true
Ud(s0,L0,j5)
end
if K0.vic then
local j5=Color3.fromRGB(255,124,144)
local jd=V4:FindFirstChild("WaitingThorn")
if jd then q8(jd,"Vicious Thorn",j5)
else
for _,Y2 in ipairs(n4:GetChildren()) do
if Y2:IsA("Model") and Y2.Name:lower():find("vicious") then
q8(n7(Y2),"Vicious · Lv "..(Y2.Name:match("%d+") or "?"),j5)
end
end
end
end
if K0.windy then
q8(c7:FindFirstChild("Windy"),"Windy · Lv "..(Vd() or "?"),Color3.fromRGB(103,202,255))
end
if K0.stickers then
local n=0
for _,s0 in ipairs(O5:GetChildren()) do
if s0.Name=="HiddenStickerPart" then
n+=1
q8(s0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for s0 in pairs(a0.markers) do if not hd[s0] then i5(s0) end end
end
local function ua(m1,l0)
local b3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
m1.Activated:Connect(function()
if a0.minimized then return end
local on=not K0[l0]
K0[l0]=on or nil
l4:Create(m1.Thumb,b3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
l4:Create(m1,b3,{BackgroundColor3=on and e0[3] or e0[5]}):Play()
a0.refreshLocate()
end)
end
ua(xd,"vic")
ua(yd,"windy")
ua(zd,"stickers")
task.spawn(function()
while a0.scriptEnabled do
if next(K0) then a0.refreshLocate() end
task.wait(0.6)
end
end)
end
a0.connect(j0.CharacterAdded,function()
task.wait(0.1)
if not a0.scriptEnabled then return end
z0.reset()
a0.syncMovement()
end)
Ea.MouseButton1Click:Connect(function()
if a0.minimized or workspace:FindFirstChild(L5) then return end
local W0 = j0.Character or j0.CharacterAdded:Wait()
local l1 = W0:WaitForChild("Head"); local k0 = W0:WaitForChild("HumanoidRootPart")
local s0 = Instance.new("Part")
s0.Name = L5; s0.Size = Vector3.new(6,0.5,6)
s0.Material = Enum.Material.Neon; s0.Color = Color3.fromRGB(0,255,0)
s0.Anchored = true; s0.CanCollide = true
s0.CFrame = l1.CFrame * CFrame.new(0,a0.khoangcachpart,0)
s0.Parent = workspace
l4:Create(k0, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
CFrame = s0.CFrame * CFrame.new(0,3,0)
}):Play()
end)
g7.MouseButton1Click:Connect(function()
if a0.minimized then return end
local p = workspace:FindFirstChild(L5); if p then p:Destroy() end
end)
end
local ok,N2=pcall(f1)
va()
if not ok then
if r8 then r8:Destroy() end
local N3="BeeField ["..P3.."] "..tostring(N2)
warn(N3)
if pg then
local y0=Instance.new("ScreenGui",pg)
y0.DisplayOrder=500
local b=Instance.new("TextButton",y0)
b.Size=UDim2.new(0.8,0,0,90)
b.Position=UDim2.fromScale(0.1,0.12)
b.BackgroundColor3=Color3.fromRGB(75,25,25)
b.TextColor3=Color3.new(1,1,1)
b.TextWrapped=true
b.TextSize=16
b.Text=N3
b.Activated:Connect(function() y0:Destroy() end)
y0.Name="BeeFieldError"
y0:SetAttribute("BeeFieldManaged",true)
y0.ResetOnSpawn=false
end
end
