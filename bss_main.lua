local N3,pg,k8="Start"
local t3
local function na()
if t3 then t3:Destroy() t3=nil end
end
local function R4(k0,d0)
N3=d0
local M0=k0:FindFirstChild(d0) or k0:WaitForChild(d0,15)
if not M0 and pg then
t3=Instance.new("ScreenGui")
t3.Name="BeeFieldLoading"
t3.ResetOnSpawn=false
t3.DisplayOrder=500
local m0=Instance.new("TextLabel",t3)
m0.Size=UDim2.fromOffset(330,36)
m0.Position=UDim2.fromOffset(12,90)
m0.BackgroundColor3=Color3.fromRGB(17,45,78)
m0.TextColor3=Color3.fromRGB(249,247,247)
m0.Text="BeeField • Đang chờ "..d0
t3.Parent=pg
end
if not M0 then M0=k0:WaitForChild(d0,75) end
na()
if not M0 then error("Thiếu "..d0.." sau 90 giây",0) end
return M0
end
local function U6(k0,d0)
local U0=k0:FindFirstChild(d0)
if U0 then return U0 end
warn("BeeField: missing "..d0)
return Instance.new("Folder")
end
local function f1()
local oa    = game:GetService("Players")
local o2        = game:GetService("UserInputService")
local j4 = game:GetService("TweenService")
local P2 = game:GetService("RunService")
local l8 = game:GetService("HttpService")
local t2
pcall(function() t2=game:GetService("VirtualInputManager") end)
local j0=oa.LocalPlayer
N3="LocalPlayer"
if not j0 then
local u3=os.clock()+60
repeat
task.wait(0.1)
j0=oa.LocalPlayer
until j0 or os.clock()>=u3
if not j0 then error("LocalPlayer unavailable",0) end
end
pg=R4(j0,"PlayerGui")
local m8=pg:FindFirstChild("BeeFieldError")
if m8 and m8:GetAttribute("BeeFieldManaged")==true then m8:Destroy() end
local H5 = "HeadPlatform_" .. j0.UserId
local I5 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(17,45,78),Color3.fromRGB(249,247,247),Color3.fromRGB(63,114,175),Color3.fromRGB(26,65,107),Color3.fromRGB(52,94,142),Color3.fromRGB(219,226,239),Color3.fromRGB(21,55,94)}
local k4  = e0[3]
local p2 = e0[4]
local n8 = e0[3]
local o8 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local O3 = {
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
local J5, V6 = {}, {}
local g1={byId={},extra={}}
function g1.texture(G1)
if type(G1)~="string" then return nil end
local n=G1:match("[?&]id=(%d+)") or G1:match("^rbxassetid://(%d+)$") or G1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function g1.insert(G1,d0,Q1,v3)
local id=g1.texture(G1)
if not id then return end
if g1.byId[id] then return g1.byId[id] end
if v3 and #O3>=400 then return end
local t={id=id,name=d0 or ("ID "..id:sub(-7)),priority=Q1==true,emoji=""}
table.insert(O3,t)
g1.byId[id]=t
if v3 then g1.extra[id]=t.name end
J5[id]=t.priority or nil
if not v3 then V6[id]=t.name end
if g1.draw then g1.draw(t,#O3) end
return t
end
function g1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local p8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not p8 or not p8:IsA("Decal") then return end
local id=g1.texture(p8.Texture)
if not id or g1.byId[id] then return end
local w1=x:GetAttribute("TokenType")
if type(w1)~="string" or #w1>32 or w1=="" then w1=nil end
g1.insert(id,w1,false,true)
end
for _, t in ipairs(O3) do
if t.priority then
J5[t.id] = true
end
V6[t.id] = t.emoji .. " " .. t.name
end
local c1 = {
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
local q8 = R4(workspace,"Collectibles")
local pa = R4(workspace,"Particles")
local W6 = U6(workspace,"NPCBees")
local K5 = U6(workspace,"HiddenStickers")
local S4 = U6(pa,"WTs")
local l4 = U6(workspace,"Monsters")
local qa = R4(j0,"CoreStats")
local L5 = R4(qa,"Pollen")
local r8 = R4(qa,"Capacity")
N3="UI"
do
local Q2=workspace:FindFirstChild("FlowerZones")
if Q2 then
for d0,n0 in pairs(c1) do
local j2=Q2:FindFirstChild(d0)
if j2 and j2:IsA("BasePart") then
n0.zone=j2
n0.pos=j2.Position
end
end
end
end
local function Y1(c0, i0)
if not i0 then return false end
if i0.zone and i0.zone.Parent then
local j2=i0.zone
local p=j2.CFrame:PointToObjectSpace(c0)
return math.abs(p.X)<=j2.Size.X/2 and math.abs(p.Z)<=j2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(c0.Y-i0.pos.Y)>=15 then return false end
local ad = math.abs(c0.X - i0.pos.X)
local bd = math.abs(c0.Z - i0.pos.Z)
return ad <= i0.sizeX / 2 and bd <= i0.sizeZ / 2
end
local function T4(r0)
local c0 = r0.Position
for d0, n0 in pairs(c1) do
if Y1(c0, n0) then return d0, n0 end
end
return nil, nil
end
local function s8(r0)
local n, _ = T4(r0)
return n
end
local function p0(m0,Y0)
if m0.Text~=Y0 then m0.Text=Y0 end
end
local function t8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function F0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function R2(e1, c0, Z1, dd, sa)
local m4 = Instance.new("Frame")
m4.Size = Z1
m4.Position = c0
m4.BackgroundTransparency = 1
m4.Parent = e1
local m1 = Instance.new("Frame")
m1.Size = UDim2.new(1, 0, 1, 0)
m1.BackgroundColor3 = e0[5]
m1.BorderSizePixel = 0
m1.Parent = m4
F0(m1, 999)
local a2 = Instance.new("Frame")
a2.Size = UDim2.new(1, -4, 1, -4)
a2.BackgroundColor3 = e0[2]
a2.BorderSizePixel = 0
a2.AnchorPoint = Vector2.new(0, 0.5)
a2.Parent = m1
F0(a2, 999)
local u8 = Instance.new("UIAspectRatioConstraint", a2)
u8.AspectRatio = 1
u8.AspectType = Enum.AspectType.ScaleWithParentSize
u8.DominantAxis = Enum.DominantAxis.Height
local Y0 = dd or false
local function ed(on)
local fd = m1.AbsoluteSize.X
local gd  = m1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, fd - gd - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function v8(on, hd)
Y0 = on
local ta  = ed(on)
local ua = on and e0[3] or e0[5]
if hd then
local Z2 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
j4:Create(a2,  Z2, {Position = ta}):Play()
j4:Create(m1, Z2, {BackgroundColor3 = ua}):Play()
else
a2.Position = ta
m1.BackgroundColor3 = ua
end
if sa then sa(Y0) end
end
local R0 = Instance.new("TextButton")
R0.Size = UDim2.new(1, 0, 1, 0)
R0.BackgroundTransparency = 1
R0.Text = ""
R0.Parent = m4
R0.MouseButton1Click:Connect(function()
v8(not Y0, true)
end)
task.defer(function()
v8(Y0, false)
end)
return m4, function(jd) v8(jd, true) end
end
local function h1(e1, c0, Z1, D0)
local b = Instance.new("TextButton", e1)
b.Position, b.Size, b.Text = c0, Z1, D0
t8(b); return b
end
local function M5(e1, c0, Z1, ph)
local b = Instance.new("TextBox", e1)
b.Position, b.Size = c0, Z1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
t8(b); return b
end
local function X6(e1, c0, Z1, D0)
local l = Instance.new("TextLabel", e1)
l.Position, l.Size, l.Text = c0, Z1, D0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
t8(l); return l
end
local function w8(e1, kd)
local u=UDim2.fromOffset
local H1=Instance.new("Frame",e1)
H1.Size=u(218,76)
H1.BackgroundColor3=e0[7]
H1.BorderSizePixel=0
F0(H1,10)
local N5=e0[2]
local function m0(x,y,w,h,J0,Z1,a3)
local l=Instance.new("TextLabel",H1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=J0;l.TextColor3=a3;l.TextSize=Z1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
m0(13,6,130,28,kd,15,N5)
local q0=m0(142,10,64,21,"",11,e0[2])
q0.TextXAlignment=Enum.TextXAlignment.Center
q0.BackgroundTransparency=0
F0(q0,7)
m0(13,38,90,28,"Locate",13,e0[6])
local m1=Instance.new("TextButton",H1)
m1.Size=u(48,24);m1.Position=u(158,40)
m1.Text="";m1.AutoButtonColor=false;m1.BackgroundColor3=e0[5]
F0(m1,12)
local a2=Instance.new("Frame",m1)
a2.Name="Thumb";a2.Size=u(18,18);a2.Position=u(3,3)
a2.BackgroundColor3=e0[2];a2.BorderSizePixel=0
F0(a2,9)
return H1,q0,m1
end
local I1 = Instance.new("ScreenGui", pg)
k8=I1
I1.Name = "PlayerControlUI"; I1.ResetOnSpawn = false
do
local x8,y8={},{}
a0.markers=y8
function a0.connect(ld,md)
table.insert(x8,ld:Connect(md))
end
local function nd()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(x8) do c:Disconnect() end
table.clear(x8)
for _,n4 in pairs(y8) do
n4.ind:Destroy()
end
table.clear(y8)
end
I1.Destroying:Connect(nd)
I1:SetAttribute("BeeFieldManaged",true)
for _,q2 in ipairs(I1.Parent:GetChildren()) do
if q2~=I1 and q2.Name==I1.Name and q2:GetAttribute("BeeFieldManaged")==true then q2:Destroy() end
end
end
local w3 = Instance.new("Frame", I1)
w3.Size = UDim2.fromOffset(500,35)
w3.Position = UDim2.fromScale(0.2, 0.075)
function a0.shade(f,a,b,od)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=od
end
w3.BorderSizePixel=0
F0(w3)
a0.shade(w3,1,3,8)
local J0 = Instance.new("TextLabel", w3)
J0.Size = UDim2.new(1,0,0,35); J0.Position = UDim2.new(0,0,0,0)
J0.BackgroundTransparency=1
J0.Text = "fnnguyen's Script - Bee Swarm Simulator  ·  Navy 55"
J0.TextColor3 = e0[2]; J0.Font = Enum.Font.GothamBold
J0.TextSize = 16; J0.TextTransparency = 0
J0.TextXAlignment = Enum.TextXAlignment.Left
F0(J0)
local Y6 = h1(J0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
Y6.BackgroundColor3 = e0[1]; Y6.Font = Enum.Font.GothamBold; Y6.TextColor3=Color3.fromRGB(255,141,151)
local O5 = h1(J0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
O5.BackgroundColor3 = e0[1]; O5.Font = Enum.Font.GothamBold; O5.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",w3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local P3 = Instance.new("Frame", a0.body)
P3.Size = UDim2.new(1,0,0,30); P3.Position = UDim2.fromOffset(0,0)
P3.BackgroundColor3 = e0[7]; P3.BorderSizePixel = 0
local b3 = Instance.new("TextButton", P3)
b3.Size = UDim2.new(0.25,0,1,0); b3.Position = UDim2.new(0,0,0,0)
b3.Text = "⚙ Main"; b3.Font = Enum.Font.GothamBold
b3.TextSize = 13; b3.TextColor3 = e0[2]
b3.BackgroundColor3 = e0[3]; b3.BorderSizePixel = 0
local c3 = Instance.new("TextButton", P3)
c3.Size = UDim2.new(0.25,0,1,0); c3.Position = UDim2.new(0.25,0,0,0)
c3.Text = "🍯 Farm"; c3.Font = Enum.Font.GothamBold
c3.TextSize = 13; c3.TextColor3 = e0[2]
c3.BackgroundColor3 = e0[1]; c3.BorderSizePixel = 0
local d3 = Instance.new("TextButton", P3)
d3.Size = UDim2.new(0.25,0,1,0); d3.Position = UDim2.new(0.5,0,0,0)
d3.Text = "Misc"; d3.Font = Enum.Font.GothamBold
d3.TextSize = 13; d3.TextColor3 = e0[2]
d3.BackgroundColor3 = e0[1]; d3.BorderSizePixel = 0
local f3 = Instance.new("TextButton", P3)
f3.Size = UDim2.new(0.25,0,1,0); f3.Position = UDim2.new(0.75,0,0,0)
f3.Text = "Setting"; f3.Font = Enum.Font.GothamBold
f3.TextSize = 13; f3.TextColor3 = e0[2]
f3.BackgroundColor3 = e0[1]; f3.BorderSizePixel = 0
local g3 = Instance.new("Frame", a0.body)
g3.Size = UDim2.new(1,0,0,270); g3.Position = UDim2.fromOffset(0,30)
g3.BackgroundColor3 = e0[1]; g3.BorderSizePixel = 0
a0.shade(g3,7,1,78);F0(g3)
local R1 = Instance.new("Frame", g3)
R1.Size=UDim2.fromScale(1,1);R1.BackgroundTransparency=1;R1.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
local G0=Instance.new("Frame",R1)
G0.Size=u(246,v[2]);G0.Position=u(12,v[1])
G0.BorderSizePixel=0;G0.BackgroundColor3=e0[7]
F0(G0,10)
local J0=X6(G0,u(12,6),u(214,23),v[3])
J0.BackgroundTransparency=1;J0.TextXAlignment=Enum.TextXAlignment.Left
J0.TextColor3=e0[2];J0.TextSize=14
end
end
local Q3 = Instance.new("Frame", R1)
Q3.Name = "BeeContainer"
Q3.Position=UDim2.fromOffset(270,12);Q3.Size=UDim2.fromOffset(218,246)
Q3.BackgroundTransparency = 1
local z8 = Instance.new("UIListLayout", Q3)
z8.Padding=UDim.new(0,9);z8.HorizontalAlignment=Enum.HorizontalAlignment.Center
z8.SortOrder = Enum.SortOrder.LayoutOrder
local U4  = M5(R1, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local A8  = h1(R1, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local V4  = M5(R1, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local B8  = h1(R1, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local N0,W4,Z0,F2={},{},{},nil
local function x3(l0)
if Z0[l0]~=nil and N0.Parent and N0[l0]==Z0[l0] then
N0[l0]=W4[l0]
end
if l0=="JumpPower" and F2~=nil then
if N0.Parent and N0.UseJumpPower then N0.UseJumpPower=F2 end
F2=nil
end
Z0[l0],W4[l0]=nil,nil
end
function a0.releaseMovement()
x3("WalkSpeed")
x3("JumpPower")
end
local function va(l0,G2,Y0,Z6)
if not G2 then x3(l0);return end
if l0=="JumpPower" then
if F2==nil then F2=N0.UseJumpPower end
if not N0.UseJumpPower then N0.UseJumpPower=true end
end
local C8=N0[l0]
if C8~=Z0[l0] then W4[l0]=C8;Z0[l0]=nil end
if Z6 or C8<Y0 then
N0[l0]=Y0
Z0[l0]=N0[l0]
end
end
function a0.syncMovement(Z6)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=j0.Character and j0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=N0 then
a0.releaseMovement()
N0=h
end
local G2=a0.speedOn
if G2 and a0.outsideOnly then
local k0=j0.Character:FindFirstChild("HumanoidRootPart")
G2=k0~=nil and T4(k0)==nil
end
va("WalkSpeed",G2,a0.walkSpeed,Z6=="WalkSpeed")
va("JumpPower",a0.jumpOn,a0.jumpPower,Z6=="JumpPower")
end
local u=UDim2.fromOffset
local function T0(y,m0,L1,R0,l0)
local l=X6(R1,u(22,y),u(53,35),m0)
l.BackgroundTransparency=1;l.TextSize=13
L1.Position=u(77,y);L1.Size=u(70,35)
R0.Position=u(151,y);R0.Size=u(48,35)
local _,y3=R2(R1,u(205,y+7),u(40,20),true,function(on)
a0[l0]=on
a0.syncMovement()
end)
return y3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=T0(46,"Speed",U4,A8,"speedOn")
a0.setJump=T0(88,"Jump",V4,B8,"jumpOn")
U4.Text=tostring(a0.walkSpeed)
V4.Text=tostring(a0.jumpPower)
end
X6(R1,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local P5=M5(R1,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
P5.Text=tostring(a0.khoangcachpart)
local wa=h1(R1,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local xa=h1(R1,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local a7=h1(R1,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({U4,V4,P5,A8,B8,wa,xa,a7}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
a7.BackgroundColor3=e0[1];a7.TextColor3=Color3.fromRGB(255,141,151)
local _, Q5,    pd     = w8(Q3, "Vicious Bee")
local _, D8,  qd   = w8(Q3, "Windy Bee")
local _, b7,   rd = w8(Q3, "Sticker")
local H2 = Instance.new("Frame", g3)
H2.Size = UDim2.new(1,0,1,0); H2.BackgroundTransparency = 1; H2.Visible = false
local z3 = Instance.new("Frame", H2)
z3.Position = UDim2.fromOffset(253,10); z3.Size = UDim2.fromOffset(115,40)
z3.BackgroundColor3 = e0[7]; z3.BorderSizePixel = 0
z3.BackgroundTransparency = 0.3; F0(z3)
local R3 = Instance.new("TextLabel", z3)
R3.Position = UDim2.fromOffset(5,0); R3.Size = UDim2.fromOffset(63,40)
R3.BackgroundTransparency = 1; R3.Text = "Auto Farm"
R3.TextColor3 = e0[2]; R3.Font = Enum.Font.GothamBold
R3.TextSize = 11; R3.TextXAlignment = Enum.TextXAlignment.Left
local k2 = Instance.new("TextLabel", z3)
k2.Position = UDim2.fromOffset(69,7); k2.Size = UDim2.fromOffset(41,26)
k2.Text = "False"; k2.TextColor3 = e0[2]
k2.Font = Enum.Font.GothamBold; k2.TextSize = 11
k2.BackgroundColor3 = e0[1]; k2.BorderSizePixel = 0
F0(k2)
local X4 = h1(H2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
X4.BackgroundColor3 = e0[4]
local x0 = Instance.new("TextLabel", H2)
x0.Position = UDim2.new(0,253,0,100); x0.Size = UDim2.new(0.514,-20,0,25)
x0.BackgroundColor3 = e0[7]; x0.Text = "Mục tiêu: --"
x0.TextColor3 = e0[2]; x0.Font = Enum.Font.Gotham; x0.TextSize = 12
F0(x0)
local R5 = Instance.new("Frame", H2)
R5.Size = UDim2.new(0.486,0,1,0); R5.BackgroundTransparency = 1
local S5 = Instance.new("Frame", R5)
S5.Size = UDim2.new(1,0,0,30); S5.Position = UDim2.new(0,10,0,10)
S5.BackgroundTransparency = 1
local u2 = Instance.new("TextButton", S5)
u2.Size = UDim2.new(0.5,-5,1,0); u2.Position = UDim2.new(0,0,0,0)
u2.BackgroundColor3 = n8; u2.BorderSizePixel = 0
u2.Text = "Token"; u2.Font = Enum.Font.GothamBold
u2.TextSize = 13; u2.TextColor3 = e0[2]
F0(u2, 6)
local v2 = Instance.new("TextButton", S5)
v2.Size = UDim2.new(0.5,-5,1,0); v2.Position = UDim2.new(0.5,5,0,0)
v2.BackgroundColor3 = p2; v2.BorderSizePixel = 0
v2.Text = "Field"; v2.Font = Enum.Font.GothamBold
v2.TextSize = 13; v2.TextColor3 = e0[2]
F0(v2, 6)
local l2 = Instance.new("ScrollingFrame", R5)
l2.Size = UDim2.new(1,-20,0,210); l2.Position = UDim2.new(0,10,0,50)
l2.BackgroundColor3 = e0[1]; l2.BorderSizePixel = 0
l2.ScrollBarThickness = 6; l2.CanvasSize = UDim2.new(0,0,0,0)
F0(l2)
local Y4 = Instance.new("UIGridLayout", l2)
Y4.CellSize = UDim2.new(0,210,0,26)
Y4.CellPadding = UDim2.new(0,4,0,4)
Y4.HorizontalAlignment = Enum.HorizontalAlignment.Left
Y4.SortOrder = Enum.SortOrder.LayoutOrder
local ya = Instance.new("UIPadding", l2)
ya.PaddingLeft = UDim.new(0,5); ya.PaddingTop = UDim.new(0,4)
local m2 = Instance.new("ScrollingFrame", R5)
m2.Size = UDim2.new(1,-20,0,210); m2.Position = UDim2.new(0,10,0,50)
m2.BackgroundColor3 = e0[1]; m2.BorderSizePixel = 0
m2.ScrollBarThickness = 6; m2.CanvasSize = UDim2.new(0,0,0,0)
m2.Visible = false
F0(m2)
local Z4 = Instance.new("UIGridLayout", m2)
Z4.CellSize = UDim2.new(0,210,0,32)
Z4.CellPadding = UDim2.new(0,4,0,4)
Z4.HorizontalAlignment = Enum.HorizontalAlignment.Left
Z4.SortOrder = Enum.SortOrder.LayoutOrder
local za = Instance.new("UIPadding", m2)
za.PaddingLeft = UDim.new(0,5); za.PaddingTop = UDim.new(0,4)
function g1.draw(t,i)
local R0 = Instance.new("TextButton", l2)
R0.BackgroundColor3 = t.priority and k4 or p2
R0.BorderSizePixel = 0
R0.Text = t.name
R0.Font = Enum.Font.Gotham
R0.TextSize = 11
R0.TextColor3 = e0[2]
R0.TextXAlignment = Enum.TextXAlignment.Left
R0.LayoutOrder = i
F0(R0, 4)
local Aa = Instance.new("UIPadding", R0)
Aa.PaddingLeft = UDim.new(0,29)
Aa.PaddingRight = UDim.new(0,4)
R0.TextTruncate = Enum.TextTruncate.AtEnd
local a1 = Instance.new("ImageLabel")
a1.Name = "TokenIcon"
a1.BackgroundTransparency = 1
a1.AnchorPoint = Vector2.new(0,0.5)
a1.Position = UDim2.new(0,-25,0.5,0)
a1.Size = UDim2.fromOffset(21,21)
a1.ScaleType = Enum.ScaleType.Fit
a1.Active = false
a1.Image = t.id
a1.Parent = R0
R0.MouseButton1Click:Connect(function()
t.priority = not t.priority
J5[t.id] = t.priority or nil
R0.BackgroundColor3 = t.priority and k4 or p2
end)
end
for i,t in ipairs(O3) do g1.byId[t.id]=t;g1.draw(t,i) end
do
local c=q8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(g1.observe,x.Parent)
elseif x.Name=="C" then task.defer(g1.observe,x) end
end)
I1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(q8:GetChildren()) do g1.observe(x) end
end
Y4:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
l2.CanvasSize = UDim2.new(0,0,0, Y4.AbsoluteContentSize.Y + 10)
end)
local sd = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local c7 = {}
local function td(d0)
for _, n in ipairs(K1) do
if n == d0 then return true end
end
return false
end
for i, n in ipairs(sd) do
local fb = Instance.new("TextButton", m2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = p2
fb.LayoutOrder = i
F0(fb, 4)
local ud = Instance.new("UIPadding", fb)
ud.PaddingLeft = UDim.new(0,33)
c7[n] = fb
fb.MouseButton1Click:Connect(function()
if td(n) then
table.clear(K1)
fb.BackgroundColor3 = p2
else
table.clear(K1)
table.insert(K1, n)
for d0, R0 in pairs(c7) do
R0.BackgroundColor3 = d0 == n and o8 or p2
end
end
end)
end
do
local vd={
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
local Ba={}
local Q2=workspace:FindFirstChild("FlowerZones")
for d0,R0 in pairs(c7) do
local a1=Instance.new("ImageLabel")
a1.Name="FieldIcon"
a1.BackgroundTransparency=1
a1.AnchorPoint=Vector2.new(0,0.5)
a1.Position=UDim2.new(0,-29,0.5,0)
a1.Size=UDim2.fromOffset(24,24)
a1.ScaleType=Enum.ScaleType.Fit
a1.Active=false
a1.Image=vd[d0] or ""
a1.Parent=R0
Ba[d0]=a1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function Ca(A3,a1)
if not A3 then return false end
local S2=A3:FindFirstChild("FieldIcon") or A3:FindFirstChild("Icon") or A3
local G1
if S2:IsA("ImageLabel") or S2:IsA("ImageButton") then G1=S2.Image
elseif S2:IsA("Decal") then G1=S2.Texture
elseif S2:IsA("StringValue") then G1=S2.Value end
local id=G1 and g1.texture(G1)
if not id then return false end
a1.Image=id
if S2:IsA("ImageLabel") or S2:IsA("ImageButton") then
a1.ImageRectOffset=S2.ImageRectOffset
a1.ImageRectSize=S2.ImageRectSize
end
return true
end
local wd=game:GetService("ReplicatedStorage")
local Da={}
for _,k0 in ipairs({wd,j0.PlayerGui}) do
local U0=k0:FindFirstChild("FieldIcons",true)
if U0 then table.insert(Da,U0) end
end
for d0,a1 in pairs(Ba) do
if Ca(Q2 and Q2:FindFirstChild(d0),a1) then continue end
for _,U0 in ipairs(Da) do
if U0 and Ca(U0:FindFirstChild(d0),a1) then break end
end
end
end)
end
Z4:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
m2.CanvasSize = UDim2.new(0,0,0, Z4.AbsoluteContentSize.Y + 10)
end)
u2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
l2.Visible = true; m2.Visible = false
u2.BackgroundColor3 = n8
v2.BackgroundColor3 = p2
end)
v2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
l2.Visible = false; m2.Visible = true
u2.BackgroundColor3 = p2
v2.BackgroundColor3 = o8
end)
local w2=Instance.new("ScrollingFrame",g3)
w2.Size=UDim2.fromScale(1,1)
w2.BackgroundTransparency=1
w2.BorderSizePixel=0
w2.Visible=false
w2.Active=true
w2.ScrollingDirection=Enum.ScrollingDirection.X
w2.CanvasSize=UDim2.fromOffset(1000,0)
w2.ScrollBarThickness=6
w2.ScrollBarImageColor3=e0[6]
local x2=Instance.new("Frame",w2)
x2.Size=UDim2.fromOffset(500,270)
x2.BackgroundTransparency=1
local f0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function x1(e1,x,y,w,h,E8,N5)
local l=X6(e1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),E8)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=N5 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=N5 and 12 or 13
l.TextColor3=N5 and e0[6] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function T0(x,y,l0,d0)
local G0=Instance.new("Frame",x2)
G0.Position=u(x,y); G0.Size=u(230,36); G0.BorderSizePixel=0
G0.BackgroundTransparency=1;G0.BackgroundColor3=p2; F0(G0,7)
x1(G0,10,0,l0=="petal" and 88 or 165,36,d0)
if l0=="petal" then
local a5=h1(G0,u(100,6),u(68,24),"config")
a5.TextSize=12
F0(a5,5)
ui.petalConfig=a5
end
if l0 then
local _,y3=R2(G0,u(178,8),u(40,20),false,function(v) f0[l0]=v end)
ui.set[l0]=y3
end
end
T0(12,7,"petal","Nhặt Petal")
x1(x2,36,42,152,20,"↳ Đào cây Petal")
local _,xd=R2(x2,u(193,44),u(34,17),false,function(v) f0.digBloom=v end)
ui.set.digBloom=xd
T0(12,70,"precise","Precise Bee")
x1(x2,36,99,148,20,"↳ Chỉ ô cuối")
local _,yd=R2(x2,u(193,101),u(34,17),false,function(v) f0.preciseLast=v end)
ui.set.preciseLast=yd
T0(12,118,"bubble","Chạm Bubble")
T0(256,7,"mobs","Giữ khoảng cách quái")
T0(256,49,"red","Né vùng đỏ")
T0(256,91,nil,"")
T0(12,160,nil,"Auto Sprinkler")
local function Ea(l0,x,y,d0,lo,hi)
x1(x2,x+10,y,155,36,d0)
local L1=M5(x2,u(x+160,y+4),u(60,28),"")
L1.BackgroundColor3=e0[4]
local function T5(Y0)
local n=tonumber(Y0)
if n and n==n then f0[l0]=math.clamp(n,lo,hi) end
L1.Text=tostring(f0[l0])
end
ui.boxes[l0]=T5
T5(f0[l0])
L1.FocusLost:Connect(function() T5(L1.Text) end)
end
Ea("gap",256,91,"Cách quái (stud)",6,36)
Ea("radius",256,133,"Tầm nhặt (stud)",12,150)
T0(256,172,"balloon","Nộp cả Balloon")
ui.live=x1(x2,16,229,264,17,"Chờ Auto Farm",true)
local d7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local zd,Ad,U5=c:ToHSV()
local S3=zd*360
if U5<=0.22 then return 11 end
if Ad<0.16 then return U5>=0.72 and 1 or 10 end
if S3<15 or S3>=345 then return 2 end
if S3<43 then return 3 end
if S3<72 then return 4 end
if S3<158 then return 5 end
if S3<195 then return 6 end
if S3<253 then return 7 end
if S3<292 then return 8 end
return 9
end
local y0=Instance.new("Frame",x2)
y0.Size=UDim2.fromScale(1,1)
y0.BackgroundColor3=e0[1]
y0.BorderSizePixel=0
y0.Active=true
y0.ZIndex=30
y0.Visible=false
local F8={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local Fa={}
local F2=h1(y0,u(16,12),u(320,32),"")
local T2=h1(y0,u(346,12),u(136,32),"Xong")
local Ga=x1(y0,16,184,468,28,"")
local b5=x1(y0,16,219,468,32,"",true)
b5.TextWrapped=true
F2.ZIndex=31;T2.ZIndex=31;Ga.ZIndex=31;b5.ZIndex=31
local c5=h1(y0,u(0,46),UDim2.new(1,0,1,-46),"")
c5.BackgroundTransparency=1
c5.AutoButtonColor=false
c5.ZIndex=32
c5.Visible=false
local h3=Instance.new("Frame",y0)
h3.Position=u(16,47)
h3.Size=u(320,110)
h3.BackgroundColor3=e0[4]
h3.BorderSizePixel=0
h3.ZIndex=33
h3.Visible=false
F0(h3,6)
local U2={}
local function V5(B3)
h3.Visible=B3
c5.Visible=B3
F2.Text="Chế độ: "..F8[f0.petalMode]..(B3 and "  ▲" or "  ▼")
for i,T0 in ipairs(U2) do
local o4=i==f0.petalMode
T0.Text=(o4 and "   ✓   " or "         ")..F8[i]
T0.BackgroundColor3=o4 and k4 or p2
end
end
local function C3()
local S0={}
for i,b in ipairs(Fa) do
local on=f0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..d7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(S0,d7[i][1]) end
end
V5(false)
Ga.Text=f0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or f0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
b5.Text=#S0>0 and table.concat(S0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(n0)
f0.petalMode=(n0.petalMode==2 or n0.petalMode==3) and n0.petalMode or 1
f0.petalColors={}
if type(n0.petalColors)=="table" then
for i=1,#d7 do
local l0=tostring(i)
if n0.petalColors[l0]==true then f0.petalColors[l0]=true end
end
end
C3()
end
for i,c in ipairs(d7) do
local b=h1(y0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
Fa[i]=b
b.Activated:Connect(function()
local k=tostring(i)
f0.petalColors[k]=not f0.petalColors[k] or nil
C3()
end)
end
for i,m0 in ipairs(F8) do
local T0=h1(h3,u(4,4+(i-1)*35),u(312,32),m0)
T0.ZIndex=34
T0.TextXAlignment=Enum.TextXAlignment.Left
F0(T0,4)
U2[i]=T0
T0.Activated:Connect(function()
f0.petalMode=i
C3()
end)
end
F2.Activated:Connect(function() V5(not h3.Visible) end)
c5.Activated:Connect(function() V5(false) end)
ui.petalConfig.Activated:Connect(function() V5(false);y0.Visible=true end)
T2.Activated:Connect(function() V5(false);y0.Visible=false end)
ui.setPetalFilter({})
end
local e7 = false
local p4             = {}
local d5         = {}
local q4        = {}
local Bd   = 3
local Cd = 8
local _, Dd = R2(
x2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(U5)
e7 = U5
if U5 then
table.clear(d5)
table.clear(q4)
end
end
)
do
local Ed = "Petal Wand"
local D3=Instance.new("Frame",H2)
D3.Position=UDim2.new(1,-125,0,10)
D3.Size=UDim2.fromOffset(115,40)
D3.BackgroundColor3=z3.BackgroundColor3
D3.BackgroundTransparency=0.3
D3.BorderSizePixel=0
F0(D3)
local r4=Instance.new("TextLabel",D3)
r4.BackgroundTransparency=1
r4.Size=UDim2.fromOffset(62,22)
r4.Position=UDim2.fromOffset(5,1)
r4.Text="Auto Dig"
r4.Font=Enum.Font.GothamBold
r4.TextSize=12
r4.TextColor3=e0[2]
local m0 = Instance.new("TextLabel", D3)
m0.Size = UDim2.fromOffset(107,15)
m0.Position = UDim2.fromOffset(4,23)
m0.BackgroundTransparency = 1
m0.TextColor3 = e0[2]
m0.TextSize = 11
m0.TextColor3=e0[6]
m0.Text = "phím tắt P"
local function q0(Y0)
a0.digStatus = Y0
end
local W5, x3
local function X5()
local up = x3
if not up then return true end
local ok = pcall(up)
if ok then x3 = nil end
return ok
end
local function h0()
local q2 = W5
W5 = nil
if q2 and q2 ~= coroutine.running() then pcall(task.cancel, q2) end
if not X5() then warn("Auto Dig: không nhả được input") end
if m0.Parent then q0("Tắt") end
end
local Y5
local function i3(j2, Fd)
local n2 = j2.CFrame:PointToObjectSpace(Fd)
local f7 = j2.Size * 0.5
return math.abs(n2.X) <= f7.X and math.abs(n2.Z) <= f7.Z
and n2.Y >= -f7.Y - 3 and n2.Y <= f7.Y + 12
end
local function Gd(V0)
local k0 = V0:FindFirstChild("HumanoidRootPart")
local Q2 = workspace:FindFirstChild("FlowerZones")
if not k0 or not Q2 then q0("Chờ vùng hoa") return false end
local c0 = k0.Position
if Y5 and Y5.Parent == Q2 and i3(Y5, c0) then return true end
Y5 = nil
for _, j2 in ipairs(Q2:GetChildren()) do
if j2:IsA("BasePart") and i3(j2, c0) then
Y5 = j2
return true
end
end
q0("Ngoài ruộng")
return false
end
local function Ha()
if not X5() then error("Input release failed") end
if a0.usingStation then q0("Tạm dừng");return end
local V0 = j0.Character
local O0 = V0 and V0:FindFirstChildOfClass("Humanoid")
if not O0 or O0.Health <= 0 then q0("Chờ hồi sinh") return end
if not Gd(V0) then return end
if o2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or o2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
q0("Tạm dừng")
return
end
local s4 = V0:FindFirstChild(Ed)
if not s4 then q0("Chờ gậy") return end
local Ia = V0:FindFirstChildOfClass("Tool")
if Ia and Ia ~= s4 then q0("Tool khác") return end
if s4:IsA("Tool") then
if not s4.Enabled then q0("Chờ Tool") return end
q0("Tool")
x3 = function() s4:Deactivate() end
s4:Activate()
elseif s4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then q0("Tạm dừng") return end
local c0 = o2:GetMouseLocation()
local pg = j0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, H0 in ipairs(pg:GetGuiObjectsAtPosition(c0.X,c0.Y)) do
if H0.Active or H0:IsA("GuiButton") or H0:IsDescendantOf(I1) then
q0("Trỏ ra ngoài UI")
return
end
end
q0("Petal Click")
if mouse1click then mouse1click() return end
if mouse1press and mouse1release then
x3 = mouse1release
mouse1press()
elseif click then
click()
return
else
x3 = function() t2:SendMouseButtonEvent(c0.X,c0.Y,0,false,game,0) end
t2:SendMouseButtonEvent(c0.X,c0.Y,0,true,game,0)
end
else
q0("Sai loại gậy")
return
end
task.wait(0.05)
if not X5() then error("Input release failed") end
end
local G8,Ja=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or G8 or b0<Ja then return end
G8=true
Ja=b0+math.max(0.15,f0.delay)
task.spawn(function()
local ok=pcall(Ha)
if not ok then X5() end
G8=false
if not a0.digEnabled and a0.scriptEnabled then q0("Tắt") end
end)
end
local function Hd(G2)
a0.digEnabled=G2
h0()
if not G2 or not a0.scriptEnabled then return end
q0("Chuẩn bị")
W5 = task.defer(function()
task.wait(0.4)
while W5 == coroutine.running() and a0.scriptEnabled and I1.Parent do
local t4 = os.clock()
local ok = pcall(Ha)
if not ok then
X5()
q0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, f0.delay - (os.clock() - t4)))
end
end
if W5 == coroutine.running() then h0() end
end)
end
q0("Tắt")
a0.stopDig = h0
I1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
h0()
end)
local _,Id=R2(D3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, Hd)
ui.dig=Id
do
local u=UDim2.fromOffset
local r2=Instance.new("Frame",w2)
r2.Size=u(500,262)
r2.Position=u(500,0)
r2.BackgroundTransparency=1
local function Z5(e1,x,y,w,J0,to)
local b=h1(e1,u(x,y),u(w,24),J0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
F0(b,5)
b.Activated:Connect(function()
j4:Create(w2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
Z5(x2,286,234,198,"Booster & Dispenser  ›",500)
Z5(r2,14,234,92,"‹  Misc",0)
local Ka={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function H8(e1,x,y,l0)
local _,y3=R2(e1,u(x,y),u(36,18),false,function(on)
f0[l0]=on
if not on and l0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[l0]=y3
end
local function S1(y,J0,l0,n1,Z0,La)
local G0=Instance.new("Frame",r2)
G0.Size=u(468,36);G0.Position=u(14,y)
G0.BackgroundColor3=e0[7]
G0.BorderSizePixel=0;F0(G0,6)
x1(G0,10,0,122,36,J0,true)
local b5=x1(G0,138,0,184,36,"")
b5.TextSize=11
local a5=h1(G0,u(328,6),u(76,24),"config")
F0(a5,5)
H8(G0,420,9,l0)
local y0=Instance.new("Frame",r2)
y0.Size=u(500,260);y0.BackgroundColor3=e0[1]
y0.Active=true;y0.BorderSizePixel=0;y0.Visible=false
x1(y0,15,7,310,26,J0.."  /  Chọn máy",true)
local T2=h1(y0,u(395,7),u(88,26),"Xong")
F0(T2,4)
a5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=y0;y0.Visible=true
end)
T2.Activated:Connect(function() y0.Visible=false end)
for i=n1,Z0 do
local s=Ka[i]
local x=(i-n1)<5 and 12 or 260
local I8=40+((i-n1)%5)*35
local k="auto:"..s[1]
x1(y0,x,I8,115,26,s[2]).TextSize=12
local Ma=x1(y0,x+113,I8,81,26,"Chưa rõ")
Ma.TextSize=11
H8(y0,x+194,I8+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=Ma,booster=La,master=l0}
end
if La then
x1(y0,260,40,195,26,"Farm field được buff",true)
H8(y0,454,44,"followBoost")
local Na=x1(y0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
Na.TextWrapped=true;Na.TextSize=12
end
for j,m0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=h1(y0,u(14+(j-1)*126,222),u(118,28),m0)
F0(b,4)
b.Activated:Connect(function()
for i=n1,Z0 do ui.set[ui.stations[i].key](j==1) end
end)
end
y0.ZIndex=40
for _,x in ipairs(y0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,e5=0,0
for i=n1,Z0 do
local e=ui.stations[i]
if f0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then e5+=1 end
end
end
b5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,Z0-n1+1,e5)
end
end
local Jd=S1(44,"Auto Booster","autoBooster",1,3,true)
local Kd=S1(86,"Auto Dispenser","autoDispenser",4,#Ka,false)
function ui.stationCounts() Jd();Kd() end
ui.stationCounts()
ui.once=h1(r2,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=k4;F0(ui.once,5)
ui.stationInfo=x1(r2,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local b2 = Instance.new("Frame", g3)
b2.Size = UDim2.new(1,0,1,0); b2.BackgroundTransparency = 1; b2.Visible = false
local function g7(E3)
a0.activeTab = E3
R1.Visible    = E3 == "main"
H2.Visible    = E3 == "farm"
w2.Visible    = E3 == "misc"
b2.Visible = E3 == "setting"
b3.BackgroundColor3    = E3 == "main"    and e0[3] or e0[7]
c3.BackgroundColor3    = E3 == "farm"    and e0[3] or e0[7]
d3.BackgroundColor3    = E3 == "misc"    and e0[3] or e0[7]
f3.BackgroundColor3 = E3 == "setting" and e0[3] or e0[7]
end
b3.MouseButton1Click:Connect(function() g7("main") end)
c3.MouseButton1Click:Connect(function() g7("farm") end)
d3.MouseButton1Click:Connect(function() g7("misc") end)
f3.MouseButton1Click:Connect(function() g7("setting") end)
local J8, Oa, a6
J0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
J8 = true; Oa = i.Position; a6 = w3.Position
end
end)
J0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then J8 = false end
end)
a0.connect(o2.InputChanged,function(i)
if J8 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - Oa
w3.Position = UDim2.new(a6.X.Scale, a6.X.Offset+d.X, a6.Y.Scale, a6.Y.Offset+d.Y)
end
end)
local function F3(Pa, Sa)
Pa.Text=Sa and "Có mặt" or "Vắng"
Pa.BackgroundColor3=Sa and Color3.fromRGB(34,78,127) or e0[4]
end
local function K8()
for _, c in ipairs(l4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function Ld()
local w = W6:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function h7(b6)
if not b6:IsA("Model") then return nil end
if b6.PrimaryPart then return b6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = b6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(b6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function f5(s0)
local n4=a0.markers[s0]
if n4 then
a0.markers[s0]=nil
n4.ind:Destroy()
end
end
local function Md(s0,J0,a3)
local L8=a0.markers[s0]
if L8 then
if L8.name.Text~=J0 then L8.name.Text=J0 end
return
end
local u=UDim2.fromOffset
local I2=Instance.new("Frame",I1)
I2.Name="LocateIndicator";I2.Size=u(144,40);I2.AnchorPoint=Vector2.new(0.5,0.5)
I2.Visible=false;I2.BorderSizePixel=0;I2.BackgroundTransparency=0.08
I2.BackgroundColor3=e0[1]
F0(I2,10)
local Ta=Instance.new("UIStroke",I2)
Ta.Color=a3;Ta.Transparency=0.58
local function W0(x,y,w,h,E8,Z1,g5)
local l=Instance.new("TextLabel",I2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=E8;l.TextColor3=g5
l.TextSize=Z1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local Z5=W0(5,8,24,24,"●",16,a3)
Z5.TextXAlignment=Enum.TextXAlignment.Center
local d0=W0(33,3,108,17,J0,12,Color3.new(1,1,1))
local M1=W0(33,20,108,16,"",11,e0[6])
local c6=Instance.new("UIScale",I2);c6.Scale=0.82
j4:Create(c6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[s0]={ind=I2,arrow=Z5,name=d0,distance=M1,updated=0}
end
a0.connect(P2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local Ua=workspace.CurrentCamera
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for s0,m in pairs(a0.markers) do
if not s0.Parent then f5(s0);continue end
if not Ua or not k0 then m.ind.Visible=false;continue end
local pt,h5=Ua:WorldToScreenPoint(s0.Position)
local Z1=I1.AbsoluteSize
local cx,cy=Z1.X/2,Z1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not h5 then
if dx==0 and dy==0 then dy=1 end
local Va=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/Va,dy/Va
else dy-=36 end
local o0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(o0,1-math.exp(-24*dt)) or o0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=h5 and "●" or "➤"
m.arrow.Rotation=h5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(s0.Position-k0.Position).Magnitude)
end
end
end)
local function Nd()
for _, c in ipairs(l4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function Wa()
if a0.refreshLocate then a0.refreshLocate() end
end
local function Od()
if not a0.scriptEnabled then return end
F3(Q5, S4:FindFirstChild("WaitingThorn") ~= nil or K8())
F3(D8, Ld())
local o1 = 0
for _, c in ipairs(K5:GetChildren()) do if c.Name == "HiddenStickerPart" then o1 += 1 end end
F3(b7, o1 > 0)
if o1 > 0 then b7.Text = tostring(o1) end
end
Od()
local function M8()
local o1 = 0
for _, c in ipairs(K5:GetChildren()) do if c.Name == "HiddenStickerPart" then o1 += 1 end end
b7.Text = o1 > 0 and tostring(o1) or "0"
b7.BackgroundColor3=o1>0 and Color3.fromRGB(34,78,127) or e0[4]
end
M8()
a0.connect(K5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then M8() end end)
a0.connect(K5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then M8(); f5(c) end end)
a0.connect(S4.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then F3(Q5,true) end end)
a0.connect(S4.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then f5(c); F3(Q5,K8()) end end)
a0.connect(l4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not S4:FindFirstChild("WaitingThorn") then F3(Q5,true) end
if string.find(ln,"windy") then Wa() end
end
end)
a0.connect(l4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = h7(c); if bp then f5(bp) end
F3(Q5, S4:FindFirstChild("WaitingThorn") ~= nil or K8())
end
if string.find(ln,"windy") then Wa() end
end
end)
a0.connect(W6.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then F3(D8,true) end end)
a0.connect(W6.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then f5(c); F3(D8,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(I5.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function N8(M0)
local i5=a0.decals[M0]
if i5 and i5.part.Parent==M0 and i5.part.Name=="FrontDecal" and i5.part.Texture==i5.raw then return i5.id end
local f=M0:FindFirstChild("FrontDecal") or M0:FindFirstChild("BackDecal")
if not f then return nil end
local id=g1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[M0]={part=f,raw=f.Texture,id=id} end
return id
end
local function Pd(on)
if on then
k2.Text = "True"; k2.BackgroundColor3 = Color3.fromRGB(34,78,127); k2.TextColor3=Color3.fromRGB(107,232,177)
X4.Text = "⏹ Tắt Auto Farm"; X4.BackgroundColor3 = e0[3]
else
k2.Text = "False"; k2.BackgroundColor3 = e0[1]; k2.TextColor3=Color3.fromRGB(255,141,151)
X4.Text = "▶ Bật Auto Farm"; X4.BackgroundColor3 = e0[4]
p0(x0,"Mục tiêu: --")
end
end
local Qd = 2.5
local d2 = false
local Xa = 6
local i7 = Vector3.new(0, -100000, 0)
local function O8()
if r8.Value > 0 and L5.Value >= r8.Value then
d2 = true
elseif L5.Value <= 0 then
d2 = false
end
end
a0.connect(L5:GetPropertyChangedSignal("Value"),O8)
a0.connect(r8:GetPropertyChangedSignal("Value"),O8)
O8()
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
local g0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, c1["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, c1["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local Ya = {
["Sunflower Field -> Dandelion Field"]  = g0[1],
["Sunflower Field -> Mushroom Field"]   = g0[1],
["Dandelion Field -> Mushroom Field"]   = g0[2],
["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Sunflower Field -> Spider Field"]        = g0[3],
["Sunflower Field -> Bamboo Field"]        = g0[3],
["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Spider Field -> Bamboo Field"]           = g0[2],
["Spider Field -> Pineapple Patch"]        = { c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
local Za = {
["Sunflower Field"]   = { WP.cong_1_sunflower },
["Dandelion Field"]   = g0[17],
["Mushroom Field"]    = g0[17],
["Clover Field"]      = { WP.gan_spawn_chung, c1["Dandelion Field"].pos },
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
local function Rd(ab, bb, d6)
local cb  = 1
local P8 = math.huge
for i, c0 in ipairs(ab) do
local d = (c0 - bb).Magnitude
if d < P8 then
P8 = d
cb  = i
end
end
local Sd = (bb - d6).Magnitude
if Sd < P8 then
return #ab + 1
end
return cb
end
local function Q8(P0,c0,o0,f6)
if not P0 or #P0==0 then return {} end
if f6 then
local u4={}
for i=#P0,1,-1 do u4[#u4+1]=P0[i] end
P0=u4
end
local j3={}
for i=Rd(P0,c0,o0 or c0),#P0 do
if (P0[i]-c0).Magnitude>Xa then j3[#j3+1]=P0[i] end
end
return j3
end
local function Td(a,b,c0)
local P0=Ya[a.." -> "..b]
local u4=not P0 and Ya[b.." -> "..a]
if not P0 and not u4 then return nil end
return Q8(P0 or u4,c0,c1[b] and c1[b].pos,u4)
end
local function Ud(d0,c0)
return Q8(Za[d0],c0,c1[d0] and c1[d0].pos)
end
local function Vd(d0,c0)
local y2=j0:FindFirstChild("SpawnPos")
return Q8(Za[d0],c0,y2 and y2.Value.Position,true)
end
local u1=0
local function B1(h,r,C0,h0,g6,R8,j7,Wd,Xd)
local z2=u1
local i1=1
local function j5()
return z2~=u1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (h0 and h0())
end
local function k7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function db(p1,P0)
local v1,q1=1,false
local v4
if P0 then
v4=P0.Blocked:Connect(function(i) if i>=v1 then q1=true end end)
end
local function r1()
local l7
local G3=r.Position
local w4=G3
local function eb(b0)
local S8=a0.jumpOrigin
local p=r.Position
if S8 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (S8.X-p.X)^2+(S8.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(p1) do
v1=i
local q=wp.Position
local Z0=i==#p1
local gb=wp.Action==Enum.PathWaypointAction.Jump
local I0,d1,k5=math.huge,os.clock(),0
local k3,T8=0,0
local m7=gb
local l5
local v0=q-r.Position
local h6=p1[i-1] and p1[i-1].Position or Xd or w4
local U8=p1[i+1] and p1[i+1].Position or Wd
local hb=false
local T3=q-h6
local x4=math.sqrt(T3.X^2+T3.Z^2)
if U8 and x4>0.5 and not gb and not j7 then
local y1=U8-q
local Yd=T3.X*y1.X+T3.Z*y1.Z
hb=Yd>0.96*x4*math.sqrt(y1.X^2+y1.Z^2) and math.abs(y1.Y)<6
end
while true do
if j5() or q1 then return false end
if k7(C0,g6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
l7=l7 or b0
if b0-l7>1.5 then return false end
P2.PreSimulation:Wait()
continue
elseif l7 then
return false
end
local c0=r.Position
local Q0=q-c0
local d=math.sqrt(Q0.X*Q0.X+Q0.Z*Q0.Z)
local A2=h.FloorMaterial==Enum.Material.Air
local m5=Z0 and g6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if hb and (A2 or math.abs(Q0.Y)<5.5) and Q0.Y<=3 then
local ib=-(T3.X*Q0.X+T3.Z*Q0.Z)/x4
local Zd=math.abs(T3.X*Q0.Z-T3.Z*Q0.X)/x4
if ib>=0 and ib<24 and Zd<=4 then
h:MoveTo(U8)
if Z0 then return true end
break
end
end
local n7=false
do
local dx,dz=c0.X-G3.X,c0.Z-G3.Z
local t=math.clamp(((q.X-G3.X)*dx+(q.Z-G3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-G3.X-t*dx,q.Z-G3.Z-t*dz
n7=x*x+z*z<=m5*m5 and (math.abs(Q0.Y)<=5.5 or (A2 and Q0.Y<0))
end
local y4=v0.X*Q0.X+v0.Z*Q0.Z<=0
if Z0 and A2 and (l5 or n7 or d<=m5 or (y4 and d<=m5+3)) then
l5=l5 or b0
if b0-l5>2 then return false end
h:Move(Vector3.zero,false)
G3=c0
P2.PreSimulation:Wait()
continue
end
if Z0 and (l5 or (n7 and y4)) then
if math.abs(Q0.Y)<=5.5 and d<=m5+(j7 and 1.5 or 2) then return true end
l5=nil
end
if (not Z0 and n7) or k7(q,m5) then
if m7 and not A2 and not Z0 then
h:MoveTo(p1[i+1].Position)
eb(b0)
end
break
end
if A2 then
k3,T8=0,0
elseif d<I0-0.45 then
I0,d1,k5=d,b0,0
elseif b0-d1>1.45 then
return false
elseif (k5==0 and b0-d1>0.32) or (k5==1 and b0-d1>0.88) then
k3,T8=(j7 or k5==0) and 0 or i1*0.6,b0+0.25
i1=-i1
k5+=1
m7=k5==1
end
if b0>=T8 then k3=0 end
local x,z=Q0.X,Q0.Z
if d<0.5 then
local jb=p1[i+1] and p1[i+1].Position or C0
x,z=jb.X-c0.X,jb.Z-c0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local n5=math.max(0.001,math.sqrt((x*x+z*z)*(1+k3*k3)))
local z4=Vector3.new((x-z*k3)/n5,0,(z+x*k3)/n5)
h:MoveTo((j7 or Z0 or A2) and k3==0 and d>=0.5 and q or c0+z4*math.clamp(d,8,20))
if m7 and not A2 then
eb(b0)
m7=false
end
G3=c0
P2.PreSimulation:Wait()
end
end
if k7(C0,g6) then h:MoveTo(C0);return true end
return false
end
local ok,j3=pcall(r1)
if (not ok or not j3) and r.Parent and h.Health>0 and z2==u1 and j0.Character==r.Parent then h:Move(Vector3.zero,false) end
if v4 then v4:Disconnect() end
if not ok then warn("BeeField travel",j3) end
return ok and j3
end
if j5() then return false end
if k7(C0,g6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not R8 then
for o5=1,3 do
if j5() then return false end
local P0
local ok,p1=pcall(function()
P0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=o5==1 and 8 or 5
})
P0:ComputeAsync(r.Position,C0)
if P0.Status==Enum.PathStatus.Success then return P0:GetWaypoints() end
end)
local kb=false
if ok and p1 and #p1>0 and not j5() then
if (p1[#p1].Position-C0).Magnitude>g6 then table.insert(p1,{Position=C0}) end
kb=db(p1,P0)
end
if P0 then P0:Destroy() end
if kb then return true end
if j5() then return false end
if not ok or not p1 or #p1==0 then break end
end
end
if j5() then return false end
return db({{Position=C0}},nil)
end
local function V8(h,r,C0,h0)
return B1(h,r,C0,h0,4,false)
end
function a0.climbStump(h,r,h0)
local function C1(q,N3,W8)
if h0() then return false end
p0(x0,"Stump Field • "..N3)
return B1(h,r,q,h0,2.4,not W8,true)
end
local function i6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function j6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if i6(p)==0 then
if not C1(WP.chan_cau_thang_10,"Chân dốc",true) then
if h0() or i6(r.Position)==0 then return false end
end
p=r.Position
end
if i6(p)==1 then
if not C1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (i6(p)==2 and p.X<218 and p.Z>42) then
if not C1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if i6(p)~=2 then return false end
if not C1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for o5=1,2 do
if h0() then return false end
if j6() then return true end
if h0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,d0,C0,J2)
local o7=d0=="Pepper Patch"
local k6=Vector3.new(-365.53,97.8,485.64)
if not o7 and d0~="Coconut Field" then return false end
local z2=u1
local function h0()
return u1~=z2 or J2() or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0
end
local function C1(x,y,z,m0)
if h0() then return false end
p0(x0,d0.." • "..m0)
return B1(h,r,Vector3.new(x,y,z),h0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=u1 or p.Y<76 then a0.middleRoot=nil end
if o7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,u1
end
local function ae()
local X8={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function lb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local n1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local c0=r.Position
if c0.Y>=43 and c0.Z>=343 and c0.Z<=374 and c0.X< -325 and c0.X> -396 then n1=4
elseif c0.Y>=30 and c0.Z>=336 and c0.Z<=366 and c0.X< -306 and c0.X> -357 then n1=3
elseif c0.Y>=15 and c0.Z>=294 and c0.Z<=336 and c0.X< -270 and c0.X> -319 then n1=2 end
for i=n1,#X8 do
local q=X8[i]
if h0() then return false end
p0(x0,d0.." • Bậc đá "..i.."/4")
if not lb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local p7=Vector3.new(-272,5,318)
if not C1(p7.X,p7.Y,p7.Z,"Chân đá") and (h0() or (r.Position-p7).Magnitude>9) then return false end
p0(x0,d0.." • Bậc đá 1/4")
end
local f1,U3=os.clock(),-math.huge
local I0,mb=math.huge,f1
while not lb(q) do
if h0() then return false end
local b0=os.clock()
if b0-f1>5 or (i>1 and r.Position.Y<X8[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local Q0=q-r.Position
local M1=math.sqrt(Q0.X^2+Q0.Z^2)
h:MoveTo(q)
if M1<I0-0.5 then I0,mb=M1,b0 end
local nb=b0-mb>=0.35
local T2=M1<22 or (i==1 and M1<=28)
if Q0.Y>3 and (T2 or (nb and M1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-U3>0.32 then
U3=b0
h.Jump=true
if nb then
p0(x0,d0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
P2.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not ae() or h0() then return false end
p=r.Position
end
local function be()
if not C1(-328,50,398,"Đến khe đá") or h0() then return false end
p0(x0,d0.." • Nhảy khe đá")
local ob=Vector3.new(-339,81.5,455)
local pb=Vector3.new(0,0,1)
local l0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function qb()
if not h0() then h:Move(pb,false) end
end
local ce=pcall(function()
P2:BindToRenderStep(l0,Enum.RenderPriority.Input.Value+1,qb)
end)
local ok,s2=pcall(function()
local f1=os.clock()
local U3=f1-1
local rb,d1,sb=r.Position.Y,f1,r.Position.Z
while not h0() do
local b0,c0=os.clock(),r.Position
local H3=h.FloorMaterial~=Enum.Material.Air
if H3 and c0.Z>=445 and c0.Y>=77 and c0.X< -318 and c0.X> -373 then return true end
if c0.Y>rb+1 then rb,d1=c0.Y,b0 end
if c0.Z>sb+0.8 then sb,d1=c0.Z,b0 end
if b0-f1>9 or b0-d1>3.2 or c0.Y<40 or c0.Z>465 then break end
local x=-326.7-math.clamp((c0.Y-50)/27,0,1)*0.9
if c0.Y>=80 or c0.Z>420 then x=-323 end
local dx=math.clamp((x-c0.X)*0.5,-0.85,0.85)
if c0.Z>=425 then
dx=math.clamp((ob.X-c0.X)/math.max(5,ob.Z-c0.Z),-0.85,0.85)
elseif b0-d1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-d1)*7),-0.95,0.95)
end
pb=Vector3.new(dx,0,1).Unit
qb()
if H3 and c0.Z>=403 and c0.Z<432 and b0-U3>=0.23 then
U3=b0
h.Jump=true
end
P2.PreSimulation:Wait()
end
return false
end)
if ce then P2:UnbindFromRenderStep(l0) end
if not ok then warn("BeeField gap",s2) end
if not h0() then h:Move(Vector3.zero,false) end
return ok and s2
end
local l6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
l6=be()
if h0() then return false end
p=r.Position
if not l6 then a0.gapRetry=os.clock()+20 end
end
if l6 and o7 then a0.middleRoot,a0.middleTrip=r,u1 end
local tb=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not l6 and not tb and (p.Y<64 or p.Z<385) then
if not C1(-368,50,385,"Cổng 35") then return false end
if not C1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not tb then
if not C1(-423,50,405,"Chân bậc phải") then return false end
end
local function ub(x,y,z,m0)
p0(x0,d0.." • "..m0)
local o0=Vector3.new(x,y,z)
local f1,U3=os.clock(),-math.huge
while not h0() do
local b0=os.clock()
local Q0=o0-r.Position
local I3=h.FloorMaterial~=Enum.Material.Air
if I3 and math.abs(Q0.Y)<3 and Q0.X^2+Q0.Z^2<=12 then return true end
if b0-f1>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(o0)
if I3 and Q0.Y>3 and b0-U3>=0.3 then
U3=b0
h.Jump=true
end
P2.PreSimulation:Wait()
end
return false
end
if not ub(-427,59.6,419,"Bậc phải") then return false end
if not ub(-425,71.5,435,"Bậc đầu") then return false end
if not C1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if o7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not C1(-315,71.5,512,"Mép Coconut") then return false end
if not C1(-383,71.5,455,"Chân bậc") then return false end
if not C1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,u1
end
if a0.middleRoot==r then
if (r.Position-k6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not C1(k6.X,k6.Y,k6.Z,"Spirit Bear") then return false end
end
if h0() or h.FloorMaterial==Enum.Material.Air or (r.Position-k6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not C1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not C1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not l6 then
if p.Y>90 and not C1(-385,97.5,483,"Spirit Bear") then return false end
if not C1(-381,71.5,453,"Xuống Coconut") then return false end
if not C1(-332,81.5,452,"Mép bậc") then return false end
end
if h0() then return false end
p0(x0,"→ "..d0)
return B1(h,r,C0,h0,4,false)
end
local function Y8(h,r,p1,C0,m0,J2,de)
local z2=u1
local function h0()
return z2~=u1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (J2 and J2())
end
p0(x0,m0)
if de and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,h0) then
if not h0() then task.wait(0.45) end
return false
end
p1={WP.cong_10}
end
if B1(h,r,C0,h0,4,false) then return true end
if h0() then return false end
p0(x0,m0.." • Đổi tuyến")
local ee=r.Position
for i,p in ipairs(p1 or {}) do
if h0() then return false end
if (r.Position-C0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=Xa then continue end
if not B1(h,r,p,h0,4,true,false,p1[i+1] or C0,p1[i-1] or ee) and not B1(h,r,p,h0,4,false) then break end
end
if h0() then return false end
local q7=B1(h,r,C0,h0,4,false)
if not q7 and not h0() then task.wait(0.4) end
return q7
end
function a0.field()
if a0.autoQuest then return a0.questField or K1[1] end
local b=a0.boost
if b and f0.followBoost and b.base==K1[1] and b.untilTime>os.clock() then return b.name end
return K1[1]
end
local function vb()
local d0=a0.field()
return d0,c1[d0]
end
local function p5()
t2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
t2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function fe(T1, Z8)
T1    = T1    or 3
Z8 = Z8 or 0.3
for i = 1, T1 do
p5()
task.wait(Z8)
end
end
local function wb(O0, r0)
local y2 = j0:FindFirstChild("SpawnPos")
if not y2 then return end
if (y2.Value.Position - i7).Magnitude > 0.1 then return end
local ge = workspace:WaitForChild("HivePlatforms")
for _, V3 in ipairs(ge:GetChildren()) do
if not a0.autoFarm then return end
local A4 = V3:FindFirstChild("PlayerRef")
if A4 and A4.Value == j0.Name then
local m6 = V3:FindFirstChild("Platform")
if m6 then V8(O0, r0, m6.Position, nil) end
return
end
if A4 and A4.Value ~= nil and A4.Value ~= "" then continue end
local m6 = V3:FindFirstChild("Platform")
if not m6 then continue end
if not V8(O0, r0, m6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
fe(1, 0.3)
if (y2.Value.Position - i7).Magnitude > 0.1 then
print("✅ Claimed:", V3.Name); return
end
if A4 and A4.Value == j0.Name then
print("✅ Claimed (ref):", V3.Name); return
end
end
end
local function a9(H0)
if H0:IsA("BasePart") then return H0.Position end
if H0:IsA("Model") then
if H0.PrimaryPart then return H0.PrimaryPart.Position end
local bp = H0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, he = pcall(function() return H0:GetPivot().Position end)
return ok and he or nil
end
return nil
end
local function xb(H0)
local W3 = H0:FindFirstChild("Owner") or H0:FindFirstChild("Player")
if W3 then
if W3:IsA("ObjectValue") then return W3.Value == j0 end
if W3:IsA("StringValue") then return W3.Value == j0.Name end
if W3:IsA("IntValue") or W3:IsA("NumberValue") then return W3.Value == j0.UserId end
end
local b9 = H0:GetAttribute("Owner") or H0:GetAttribute("UserId")
if b9 ~= nil then
return b9 == j0.Name or b9 == j0.UserId
end
return nil
end
local function ie(b1, E0)
local B4 = workspace:FindFirstChild("Gadgets")
if not B4 then return false end
local n6 = p4[E0]
if n6 then
for i = #n6, 1, -1 do
local r7 = n6[i]
if not r7 or not r7.Parent or r7.Parent ~= B4 then
table.remove(n6, i)
else
local c0 = a9(r7)
if c0 and Y1(c0, b1) then
return true
end
end
end
if #n6 == 0 then p4[E0] = nil end
end
for _, s in ipairs(B4:GetChildren()) do
if xb(s) == true then
local c0 = a9(s)
if c0 and Y1(c0, b1) then
p4[E0] = p4[E0] or {}
if not table.find(p4[E0], s) then
table.insert(p4[E0], s)
end
return true
end
end
end
return false
end
local function je(O0, r0, b1, E0)
if not e7 then return end
if ie(b1, E0) then
q4[E0] = 0
d5[E0]  = nil
return
end
if (q4[E0] or 0) >= Bd then return end
local yb = d5[E0]
if yb and os.clock() < yb then return end
local B4 = workspace:FindFirstChild("Gadgets")
if not B4 then return end
local B2 = b1.pos
if (r0.Position - B2).Magnitude > 8 then
local q7 = V8(O0, r0, B2, function()
return not a0.autoFarm or not e7 or a0.field()~=E0 or d2 or O0.Health <= 0
end)
if not q7 then return end
end
local J3 = {}
for _, H0 in ipairs(B4:GetChildren()) do
J3[H0] = true
end
t2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
t2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local s7 = {}
local u3 = os.clock() + 1.0
while os.clock() < u3 do
task.wait(0.1)
if not r0 or not r0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(O0,r0) then break end
for _, H0 in ipairs(B4:GetChildren()) do
if not J3[H0] and xb(H0) ~= false then
local c0 = a9(H0)
if c0 and Y1(c0, b1) and (c0 - r0.Position).Magnitude <= 18 then
table.insert(s7, H0)
end
end
end
if #s7 > 0 then break end
end
if #s7 > 0 then
p4[E0]      = s7
q4[E0] = 0
d5[E0]  = nil
else
q4[E0] = (q4[E0] or 0) + 1
d5[E0]  = os.clock() + Cd
end
end
local q5      = {}
local t7 = true
local zb = nil
for _,t in ipairs(O3) do if not g1.extra[t.id] then V6[t.id]=t.name end end
local r5 = q8
local X3={}
do
local C2=setmetatable({},{__mode="k"})
local ke={10,45,math.huge}
local function n4(t)
local a=C2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or N8(t)~=a.id then
C2[t]=nil
return nil
end
end
return a
end
function X3.allowed(t,b0)
if not t or t.Parent~=r5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=n4(t)
if a and b0<a.untilTime then return false end
local c9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if c9 and c9:IsA("Decal") then
if c9.Transparency>=0.99 then
local f6=t:FindFirstChild("BackDecal")
if not f6 or not f6:IsA("Decal") or f6.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function X3.mark(t,Y3)
if t.Parent~=r5 then return end
local a=n4(t) or {id=N8(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=Y3 and math.huge or os.clock()+ke[math.min(a.tries,3)]
C2[t]=a
end
function X3.remove(t) C2[t]=nil end
end
local function le()
table.clear(q5)
local E0 = a0.field()
if not E0 then return end
local b1 = c1[E0]
if not b1 then return end
for _, M0 in ipairs(r5:GetChildren()) do
if M0.Name == "C" and M0:IsA("BasePart") and Y1(M0.Position, b1) then
q5[M0] = true
end
end
t7 = false
end
a0.connect(r5.ChildAdded,function(M0)
if M0.Name ~= "C" or not M0:IsA("BasePart") then return end
local E0 = a0.field()
if not E0 then return end
local b1 = c1[E0]
if b1 and Y1(M0.Position, b1) then
q5[M0] = true
end
end)
a0.connect(r5.ChildRemoved,function(M0)
q5[M0] = nil
a0.decals[M0]=nil
X3.remove(M0)
end)
local z0={}
N3="Misc"
local function me()
local s5,q1,C4={}, {}, {}
local o6,Ab={},{}
local d9=pa
local N0,d1,I0,Bb,Z3,p6,o1,Cb=nil,0,math.huge,0,nil,{},0,0
local f9=0
local function z1(p) return Vector3.new(p.X,0,p.Z) end
local function s1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local t5,a4,D4={},{},{}
local u7=setmetatable({},{__mode="k"})
local l3=setmetatable({},{__mode="k"})
local K0,m3
local function v7(p,b0,j1)
for _,b in ipairs(a4) do
if j1 and b.plant==j1 then return b end
end
local b={p=p,t=b0,plant=j1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(a4,b)
return b
end
local function ne(x,p,b0)
if l3[x] then return l3[x] end
local e2,N1=nil,math.huge
for j1,B2 in pairs(D4) do
local d=s1(p,B2)
if d<12 and d<N1 and math.abs(B2.Y-p.Y)<40 then
e2,N1=j1,d
end
end
if e2 then l3[x]=v7(D4[e2],b0,e2);return l3[x] end
for _,b in ipairs(a4) do
local d=s1(p,b.p)
if math.abs((t5[x] or b0)-b.t)<1.4 and d<N1 and d<(b.plant and 40 or 22) then
e2,N1=b,d
end
end
l3[x]=e2 or v7(p,b0,nil)
return l3[x]
end
local q6=setmetatable({},{__mode="k"})
local Db=0
local function oe(b0)
for x,A3 in pairs(q6) do
local w4=A3.origin
if not x.Parent then
q6[x]=nil
elseif not x:IsDescendantOf(A3.plant) or s1(x.Position,w4)>3.5
or x.Position.Y-w4.Y>3.5 then
s5[x]="petal"
t5[x]=b0
q6[x]=nil
l3[x]=v7(A3.center,b0,A3.plant)
end
end
end
local function pe(b0)
if b0<Db then return end
Db=b0+0.10
oe(b0)
for i=#a4,1,-1 do
if b0-a4[i].t>12 then table.remove(a4,i) end
end
local b4=workspace:FindFirstChild("Happenings")
local S1=b4 and b4:FindFirstChild("PoppablePlants")
if not S1 then return end
for _,j1 in ipairs(S1:GetChildren()) do
if j1.Name=="Bloom" then
local B2=j1:FindFirstChild("Pistil") or j1:FindFirstChild("Stem")
if B2 and B2:IsA("BasePart") then
D4[j1]=B2.Position
for _,s0 in ipairs(j1:GetDescendants()) do
if s0.Name=="Petal" and s0:IsA("BasePart") and not q6[s0] and not s5[s0] then
q6[s0]={origin=s0.Position,center=B2.Position,plant=j1}
end
end
end
end
end
for j1,p in pairs(D4) do
if j1.Parent~=S1 or not (j1:FindFirstChild("Pistil") or j1:FindFirstChild("Stem")) then
v7(p,b0,j1)
D4[j1]=nil
end
end
end
local function qe(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(r5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(d9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local w7=setmetatable({},{__mode="k"})
local Eb={}
local re={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function Fb(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local u0=x
local g9=false
for _=1,4 do
if not u0 or u0==d9 or u0==workspace or u0.Name=="Crosshairs" then break end
for _,l0 in ipairs(re) do
local Y0=u0:GetAttribute(l0)
local h9=u0:FindFirstChild(l0)
if h9 and h9:IsA("ValueBase") then
local v=h9.Value
if v==nil or not (v==j0 or v==j0.Character or v==j0.Name or tonumber(v)==j0.UserId) then return false end
g9=true
end
if Y0~=nil then
if Y0~=j0.Name and tonumber(Y0)~=j0.UserId then return false end
g9=true
end
end
if g9 then return true end
u0=u0.Parent
end
return true
end
local function Gb(x)
if w7[x] then return end
local b0=os.clock()
local i0=T4(x) or "_"
local S1=Eb[i0]
local v1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if v1~=1 and v1~=2 and v1~=3 then v1=nil end
if not S1 or b0-S1.time>1.5 or S1.n>=3 or (v1 and S1.used[v1]) then
S1={time=b0,n=0,used={}}
Eb[i0]=S1
end
if not v1 then
v1=1
while S1.used[v1] do v1+=1 end
end
S1.used[v1]=true
S1.n+=1
w7[x]={index=v1,group=S1}
end
local function c4(x)
local k=qe(x)
if k=="effect" then o6[x]=true
elseif k then
if k=="precise" and Fb(x) then Gb(x) end
s5[x]=k;t5[x]=os.clock()
end
end
local function x7(x)
Ab[x]=nil;o6[x]=nil;s5[x]=nil;q1[x]=nil;p6[x]=nil;t5[x]=nil;w7[x]=nil
end
local K2={}
local function u5(k0)
if not k0 then return end
table.insert(K2,k0.DescendantAdded:Connect(c4))
table.insert(K2,k0.DescendantRemoving:Connect(x7))
for _,x in ipairs(k0:GetDescendants()) do c4(x) end
end
u5(d9)
for _,d0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
u5(workspace:FindFirstChild(d0))
end
local b4=workspace:FindFirstChild("Happenings")
if b4 then
local function Hb(x)
if not x:IsA("BasePart") then return end
local e1=x.Parent
while e1 and e1~=b4 do
if e1.Name=="Bloom" then return end
e1=e1.Parent
end
c4(x)
end
table.insert(K2,b4.DescendantAdded:Connect(Hb))
table.insert(K2,b4.DescendantRemoving:Connect(x7))
for _,x in ipairs(b4:GetDescendants()) do Hb(x) end
end
table.insert(K2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then u5(x)
elseif x:IsA("BasePart") then c4(x) end
end))
table.insert(K2,workspace.ChildRemoved:Connect(x7))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then c4(x) end end
I1.Destroying:Connect(function()
for _,c in ipairs(K2) do c:Disconnect() end
table.clear(s5);table.clear(o6);table.clear(Ab);table.clear(q1);table.clear(t5);table.clear(D4);table.clear(a4)
end)
local function Ib(p,r)
table.insert(C4,{p=z1(p),r=r})
end
local function se(c0,b0)
if b0<f9 then return end
f9=b0+0.075
table.clear(C4)
if f0.mobs then
for _,m in ipairs(l4:GetChildren()) do
local s0=m:IsA("BasePart") and m or h7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if s0 and (not h or h.Health>0) and math.abs(s0.Position.Y-c0.Y)<20 and s1(s0.Position,c0)<170 then
Ib(s0.Position,f0.gap+1.5)
end
end
end
if f0.red then
for x in pairs(o6) do
if not x.Parent then o6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-c0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local Jb=math.max(s.X,s.Z)
if Jb<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local E4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if E4<=3 then
Ib(x.Position,Jb/2+2.5)
end
end
end
end
local function r6(p)
local v=math.huge
for _,h in ipairs(C4) do v=math.min(v,s1(p,h.p)-h.r) end
return v
end
local function d4(a,b)
if #C4==0 then return true end
local v=z1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(C4) do
local t=math.clamp(z1(h.p-a):Dot(v)/d,0,1)
if s1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function i3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and Y1(p,f)
end
local function go(h,p,b0)
if not Z3 or s1(Z3,p)>0.8 or b0-Bb>0.32 then
h:MoveTo(p); Bb=b0; Z3=p
end
end
function z0.escape(h,k0,f)
local b0,c0=os.clock(),k0.Position
se(c0,b0)
if r6(c0)>=0 then return false end
local D1,N1=c0,r6(c0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=c0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if i3(p,f) then
local m=math.min(4,r6(p))-r*0.06
if m>N1 and r6(c0:Lerp(p,0.5))>=r6(c0)-0.1 then D1,N1=p,m end
end
end
if N1>1 then break end
end
N0=nil; go(h,D1,b0)
p0(x0,"Né nguy hiểm")
p0(ui.live,"Đang né  ·  "..#C4.." vùng")
return true
end
local A1,i9
local function Kb()
A1=nil
K0=nil;m3=nil;N0=nil;Z3=nil;f9=0
table.clear(q1);table.clear(p6);o1=0
end
z0.reset=Kb
a0.avoidDuringMove=function(h,r)
if not f0.mobs and not f0.red then return false end
local _,i0=T4(r)
return z0.escape(h,r,i0)
end
function z0.tokenTurn()
if m3 then m3=nil end
end
function z0.safe(c0,p)
return not (f0.mobs or f0.red) or d4(c0,p)
end
local e4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function te(x,p,c0,I3,b0)
local a=u7[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
u7[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local E4=p.Y-I3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local D2=z1(c0-a.player)
local n2=z1(a.landing-a.player)
local j9=D2:Dot(D2)
if j9>0.0001 and j9<400 then
local u=math.clamp(n2:Dot(D2)/j9,0,1)
if (n2-D2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local ue=math.clamp(E4/math.max(12,-a.v.Y),0,0.42)
local s6=z1(a.v)*ue
if s6.Magnitude>9 then s6=s6*(9/s6.Magnitude) end
return Vector3.new(p.X,c0.Y,p.Z)+s6,a.v.Y
end
function z0.step(h,r,f,ve)
z0.preferred=nil
if not (f0.mobs or f0.red or f0.petal or f0.precise or f0.bubble) then
if N0 or K0 then Kb() end
return false
end
local c0,b0=r.Position,os.clock()
local k9=i9 or b0
local h6=A1 and b0-i9<0.25 and s1(c0,A1)<20 and A1 or c0
A1,i9=c0,b0
local D2=z1(c0-h6)
local function we(p,x)
local f1=math.clamp(((t5[x] or k9)-k9)/math.max(0.001,b0-k9),0,1)
local t=math.clamp(z1(p-h6):Dot(D2)/math.max(0.001,D2:Dot(D2)),f1,1)
return s1(h6+D2*t,p)<1.75
end
local function y4(q,F4,Lb)
local v3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local E1=q+F4*v3
if i3(E1,f) and d4(c0,E1) and (not Lb or Lb(c0,E1)) then return E1 end
v3*=0.5
end
return q
end
if f0.petal then pe(b0) else K0=nil;m3=nil end
if (f0.mobs or f0.red) and z0.escape(h,r,f) then return true end
if not (f0.mobs or f0.red) then table.clear(C4) end
if not f0.precise and not f0.petal and not f0.bubble then return false end
if o1>0 and b0-Cb>5 then table.clear(p6);o1=0 end
if m3 and b0-m3>1.2 then m3=nil end
local t6,D1,w1,v5=math.huge
local E2,o0=0,nil
local u6,v6=nil,math.huge
local y7,z7=nil,math.huge
local l9=false
local w6={}
for x,k in pairs(s5) do
if not x.Parent then x7(x);continue end
if k=="petal" then
if not f0.petal or m3 or x.Transparency>=0.99 then continue end
local p=x.Position
local I3=f and f.pos.Y or c0.Y-3
if p.Y<I3-5 or p.Y>I3+85 or not i3(Vector3.new(p.X,I3,p.Z),f) then continue end
local o4=f0.petalMode~=1 and f0.petalColors[tostring(ui.petalColor(x.Color))]
if f0.petalMode==3 and not o4 then continue end
local b=ne(x,p,b0)
if K0 and b~=K0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=te(x,p,c0,I3,b0)
if not q then continue end
if not i3(q,f) then q=Vector3.new(p.X,c0.Y,p.Z) end
local X0=u7[x]
if X0.axis then
local A7=z1(X0.point-c0)
if A7:Dot(X0.axis)<=0 or b0>=X0.deadline then
X0.done=true
continue
end
if X0.refine and b0>X0.started+0.015 then
X0.refine=false
local B7=z1(q-c0)
if b0-X0.started<0.18 and A7.Magnitude>3.5
and B7:Dot(X0.axis)>0.7*B7.Magnitude and d4(c0,q) then
X0.point=q
X0.axis=B7*(1/math.max(0.001,B7.Magnitude))
end
end
q=X0.point
end
if s1(c0,q)<=2.2 then
X0.done=true
continue
end
X0.landing,X0.player,X0.sampleTime=q,c0,b0
if K0==b then E2+=1 end
if (q1[x] or 0)>b0 then continue end
if not d4(c0,q) then continue end
local d=s1(c0,q)
local Q1=f0.petalMode==2 and o4==true
if (Q1 and not l9) or (Q1==l9 and d<t6) then
t6,D1,w1,v5,l9=d,x,k,b,Q1
local F4=X0.axis or (z1(q-c0)*(1/d))
o0=y4(q,F4)
end
continue
end
if not f0[k] then continue end
local p=x.Position
if not i3(p,f) or math.abs(p.Y-c0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=s1(c0,p)
if k=="precise" then
if not Fb(x) then
table.insert(w6,p)
continue
end
Gb(x)
if f0.preciseLast and w7[x].index~=3 then
table.insert(w6,p)
continue
end
if p6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>f0.radius and N0~=x and not (o1>0 and o1<3) then continue end
elseif k=="bubble" then
if d>f0.radius then continue end
else continue end
if (q1[x] or 0)>b0 then continue end
if we(p,x) and math.abs(c0.Y-p.Y)<5 then
if k=="precise" then
p6[x]=true;o1=f0.preciseLast and 3 or o1%3+1;Cb=b0
end
q1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not d4(c0,p) then continue end
if k=="precise" then
if d<z7 then y7,z7=x,d end
elseif d<v6 then u6,v6=x,d end
end
if K0 then
if E2>0 then K0.empty=nil else K0.empty=K0.empty or b0 end
if (K0.empty and b0-K0.empty>=0.38) or b0-K0.t>12 then
K0=nil;m3=b0;D1=nil
end
end
if y7 then
D1,w1,v5,o0=y7,"precise",nil,y7.Position
if #w6>0 then
local function C7(a,b)
local W0=z1(b-a)
for _,p in ipairs(w6) do
local u=math.clamp(z1(p-a):Dot(W0)/math.max(0.001,W0:Dot(W0)),0,1)
if u>0 and s1(a+W0*u,p)<3.2 then return false end
end
return true
end
if not C7(c0,o0) then
local W0=z1(o0-c0)
local k3=Vector3.new(-W0.Z,0,W0.X)*(1/math.max(1,W0.Magnitude))
local m9,Mb=nil,math.huge
for _,p in ipairs(w6) do
for _,n2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,c0.Y,p.Z)+k3*n2
local x4=s1(c0,q)+s1(q,o0)
if x4<Mb and i3(q,f) and d4(c0,q) and d4(q,o0)
and C7(c0,q) and C7(q,o0) then m9,Mb=q,x4 end
end
end
if m9 then o0=m9 else N0=nil;Z3=nil;return false end
else
o0=y4(o0,z1(o0-c0)*(1/math.max(0.001,z7)),C7)
end
else
o0=y4(o0,z1(o0-c0)*(1/math.max(0.001,z7)))
end
else
if u6 and (not D1 or v6<t6) then
D1,w1,v5,o0,t6=u6,"bubble",nil,y4(u6.Position,z1(u6.Position-c0)*(1/math.max(0.001,v6))),v6
end
if D1 or K0 then
local f4,n,Q1=z0.bestToken(r,f,ve)
if Q1 and (not D1 or s1(c0,f4.Position)<=t6) then
z0.preferred={f4,n}
N0=nil;Z3=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not D1 then
N0=nil
if f0.petal and f0.digBloom and not K0 and not m3 and f then
local j1,Nb,e2=nil,nil,math.huge
for D7,B2 in pairs(D4) do
local q=Vector3.new(B2.X,c0.Y,B2.Z)
local d=s1(c0,q)
if not D7.Parent or d>f0.radius or d>=e2 or not i3(q,f) or not d4(c0,q) then continue end
local Ob=false
for _,b in ipairs(a4) do if b.plant==D7 then Ob=true;break end end
if not Ob and (q1[D7] or 0)<=b0 then j1,Nb,e2=D7,q,d end
end
if j1 then
if z0.tree~=j1 or e2<z0.treeBest-0.6 then
z0.tree,z0.treeBest,z0.treeAt=j1,e2,b0
elseif b0-z0.treeAt>(e2<=4 and 12 or 2) then
q1[j1]=b0+5;z0.tree=nil;return false
end
p0(x0,"Đào cây Petal")
if e2>4 then go(h,Nb,b0)
else a0.digBloomOnce(b0) end
return true
end
end
z0.tree=nil;Z3=nil
return false
end
if v5 then K0=v5 end
if v5 then
local X0=u7[D1]
if not X0.axis then
local F4=z1(X0.landing-c0)
X0.axis=F4*(1/math.max(0.001,F4.Magnitude))
X0.point=X0.landing
X0.started=b0
X0.refine=X0.v.Magnitude<0.01
X0.deadline=b0+math.clamp(F4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
N0=D1
p0(x0,"Petal • "..math.floor(s1(c0,o0)).." stud")
go(h,o0,b0)
return true
end
local d=s1(c0,D1.Position)
if N0~=D1 or d<I0-0.6 then N0=D1;d1=b0;I0=d
elseif b0-d1>1.15 then q1[D1]=b0+1.2;N0=nil;Z3=nil;return false end
p0(x0,e4[w1].." • "..math.floor(d).." stud")
go(h,o0,b0)
return true
end
end
me()
do
local O1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local i0,o0,Z0,v1,w0,n9=nil,nil,nil,0,0,0
local function M1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function z0.stopPatrol()
o0=nil
end
function z0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if i0~=f then i0,o0,v1=f,nil,0 end
local i1=math.clamp(h.WalkSpeed*0.13,4,12)
if o0 then
if M1(Z0,p)>1 then Z0,w0=p,b0 end
if M1(p,o0)>i1 and b0-w0<0.65 and z0.safe(p,o0) then
if b0-n9>0.45 then h:MoveTo(o0);n9=b0 end
return
end
o0=nil
end
for _,c6 in ipairs({0.29,0.15}) do
for _=1,#O1 do
v1=v1%#O1+1
local n2=O1[v1]
local q=Vector3.new(f.pos.X+n2[1]*f.sizeX*c6,p.Y,f.pos.Z+n2[2]*f.sizeZ*c6)
if M1(p,q)>i1+1 and Y1(q,f) and z0.safe(p,q) then
o0,Z0,w0,n9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function E7(r0,b1,xe)
if t7 then le() end
local b0,c0=os.clock(),r0.Position
local I0,Pb,Q1,M1=nil,nil,false,math.huge
for M0 in pairs(q5) do
if not M0.Parent then q5[M0]=nil;continue end
if M0==xe or not X3.allowed(M0,b0) then continue end
local p=M0.Position
local d=(c0.X-p.X)^2+(c0.Z-p.Z)^2
if Q1 and d>=M1 then continue end
local id=N8(M0)
local o9=id~=nil and J5[id]==true
if (Q1 and not o9) or (Q1==o9 and d>=M1) then continue end
if Y1(p,b1) and z0.safe(c0,p) then
I0,Pb,Q1,M1=M0,id,o9,d
end
end
if I0 then return I0,V6[Pb] or (Q1 and "⭐" or "🍯"),Q1 end
return nil,nil,false
end
z0.bestToken=E7
local function ye()
local p9={}
local function G4(v) return Vector3.new(v.X,0,v.Z) end
local function ze(p,C0,d0)
local q9=C0.Y-p.Y
local r9=G4(C0-p).Magnitude
if r9<45 or r9>1100 then return nil end
if q9<=-32 then return "Glide" end
if d0=="Hive" or q9<24 then return nil end
local Qb=workspace:FindFirstChild("Toys")
if not Qb then return nil end
local I0,V3,N1=nil,nil,math.huge
for _,a3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local f2=Qb:FindFirstChild(a3)
local A0=f2 and f2:FindFirstChild("Platform")
if not A0 or not A0:IsA("BasePart") then continue end
local D2=G4(A0.Position-p).Magnitude
local j6=A0.Position.Y-p.Y
if j6>22 or j6< -32 or D2>330 then continue end
local Ae=G4(C0-A0.Position).Magnitude
local s9=D2+math.abs(j6)*2+Ae*0.18
if (d0=="Mountain Top Field" or d0=="Coconut Field" or d0=="Pepper Patch") and a3=="Red Cannon" then s9-=80 end
if s9<N1 and (D2<r9 or q9>70) then
I0,V3,N1=a3,A0,s9
end
end
return I0,V3
end
local function W8(h,r,A0,h0)
local function t9() return not A0.Parent or h0() end
if not B1(h,r,A0.Position,t9,3,false) or t9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not t9() and G4(A0.Position-r.Position).Magnitude<6 and math.abs(A0.Position.Y-r.Position.Y)<7
end
local function Be(h,r,C0,d0,x6,h0)
local f1=os.clock()
local w4=r.Position
local A2,w5=false,false
local H3
if x6 then p5() else h:Move(G4(C0-w4).Unit,false);h.Jump=true end
while not h0() and os.clock()-f1<32 do
local x5=os.clock()-f1
local p,v=r.Position,r.AssemblyLinearVelocity
local Q0=G4(C0-p)
local y6=h.FloorMaterial==Enum.Material.Air
if y6 and (not x6 or p.Y-w4.Y>7 or v.Y>30) then A2=true end
if not A2 and x5>(x6 and 2.4 or 0.9) then break end
if A2 and not y6 then
H3=H3 or os.clock()
if os.clock()-H3>0.12 then break end
else H3=nil end
if A2 and y6 then
local E4=p.Y-C0.Y
local Rb=G4(v)
local Ce=v.Y< -1
local De=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,E4)))/workspace.Gravity
local Ee=(Q0-Rb*De).Magnitude
local Fe=x6 and E4>0 and Ee<27 and Q0.Magnitude>12
if not w5 and Ce and E4>6 and not Fe and not o2:GetFocusedTextBox() then
w5=true
t2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
t2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
p0(x0,"Dù • "..d0)
end
if w5 or not x6 then
local z4=Q0-Rb*0.14
h:Move(z4.Magnitude>2 and z4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return A2
end
function a0.airTravel(h,r,C0,d0,J2)
if not f0.air or os.clock()<(p9[d0] or 0) then return end
local function h0()
return not a0.scriptEnabled or not f0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or j0.Character~=r.Parent or J2()
end
if h0() or o2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local F2,A0=ze(r.Position,C0,d0)
if not F2 then return end
p9[d0]=os.clock()+25
local ok,Sb=pcall(function()
p0(x0,A0 and ("Đến "..F2) or ("Bay về "..d0))
if A0 and not W8(h,r,A0,h0) then return false end
if h0() or o2:GetFocusedTextBox() then return false end
return Be(h,r,C0,d0,A0~=nil,h0)
end)
p9[d0]=os.clock()+15
if not ok then warn("Cannon / Glider",Sb) end
if not h0() and (not ok or not Sb) then x0.Text="Chuyển sang đường bộ" end
end
end
ye()
local function Ge(C0)
local B0=workspace:FindFirstChild("Balloons")
local U0=B0 and B0:FindFirstChild("HiveBalloons")
if not U0 then return nil end
local u9,z6=0,false
for _,b in ipairs(U0:GetChildren()) do
local k0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not k0 then z6=true; continue end
local Q0=k0.Position-C0
if math.abs(Q0.X)>14 or math.abs(Q0.Z)>28 then continue end
local m0=b
for _,d0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
m0=m0:FindFirstChild(d0)
if not m0 then return nil end
end
local G1=m0.Text:gsub("<.->",""):match("^[^/]+") or ""
local F7=G1:match("[%d%.,]+")
if not F7 then return nil end
local L2=tonumber((F7:gsub("%D","")))
if not L2 then return nil end
u9+=L2
end
if z6 and u9==0 then return nil end
return u9
end
local function He(H4,G2,L2,b0,n3)
if H4>0 then return false,nil end
if not G2 then return true,nil end
if L2~=0 then return false,nil end
n3=n3 or b0
return b0-n3>=3,n3
end
local function v9()
local pg=j0:FindFirstChildOfClass("PlayerGui")
local g2=pg and pg:FindFirstChild("ScreenGui")
local F1=g2 and g2:FindFirstChild("ActivateButton")
local L1=F1 and F1:FindFirstChild("TextBox")
if not L1 or not F1.Visible then return nil end
local D0=L1.Text:lower()
if D0:find("stop making honey",1,true) then return "running" end
if D0:find("make honey",1,true) then return "start" end
end
local M2 = false
do
local Tb=game:GetService("ReplicatedStorage")
local I4,G7,C2,w9,x9
local function Ub(d0)
local H0=Tb:FindFirstChild(d0) or Tb:FindFirstChild(d0,true)
if not H0 or not H0:IsA("ModuleScript") then return end
local ok,Vb=pcall(require,H0)
if ok and type(Vb)=="table" then return Vb end
end
local function y5(H0,A6,l0)
if not H0 or type(H0[A6])~="function" then return end
local ok,v
if l0==nil then ok,v=pcall(H0[A6]) else ok,v=pcall(H0[A6],l0) end
if ok and type(v)=="table" then return v end
if l0==nil then ok,v=pcall(H0[A6],H0) else ok,v=pcall(H0[A6],H0,l0) end
if ok and type(v)=="table" then return v end
end
local function Wb()
local Y0=workspace:FindFirstChild("OsTime")
local n=Y0 and tonumber(Y0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function Ie()
local b0=os.clock()
if not w9 or b0-w9>15 then
w9=b0
I4=I4 or Ub("ClientStatCache")
end
if f0.followBoost and not G7 and (not x9 or b0-x9>15) then
x9=b0
G7=Ub("BuffTileModule")
end
local t1=y5(I4,"Get") or (I4 and I4.ToyTimes and I4) or {}
local T1=t1.ToyTimes
if type(T1)~="table" then T1=y5(I4,"Get","ToyTimes") end
if type(T1)=="table" and T1.ToyTimes then T1=T1.ToyTimes end
if type(T1)=="table" and not T1.CoreStats and not T1.Eggs then C2=T1 else C2=nil end
return t1
end
local function H7(e)
if not e.pad then return end
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if not k0 or (k0.Position-e.pad.Position).Magnitude>6 then return end
local g2=pg:FindFirstChild("ScreenGui")
local F1=g2 and g2:FindFirstChild("ActivateButton")
local L1=F1 and F1:FindFirstChild("TextBox")
if not L1 or not F1.Visible then return end
local D0=L1.Text:lower():gsub("<[^>]+>","")
local d0=e.name:lower()
if not D0:find(d0,1,true) or D0:find("ticket") or D0:find("cost") or D0:find("buy") then return end
if d0=="field booster" and (D0:find("blue") or D0:find("red")) then return end
local h,m,s=D0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=D0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local Je,Ke,Le=D0:match("(%d+)%s*h"),D0:match("(%d+)%s*m"),D0:match("(%d+)%s*s")
local o3=(tonumber(Je) or 0)*3600+(tonumber(Ke) or 0)*60+(tonumber(Le) or 0)
if o3>0 then return o3 end
if D0:find("%d") or D0:find("wait") or D0:find("cooldown") or D0:find("require") then return end
if D0:find("use "..d0,1,true) or D0:find("use the "..d0,1,true) then return 0 end
end
local function Me(v0,b0)
local P1=H7(v0)
if P1 and P1<=3600 then
v0.wealthUntil=b0+P1
elseif not v0.wealthUntil then
v0.wealthUntil=b0+math.max(0,3600-time())
end
local w0=C2 and C2[v0.name]
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if w0 and w0>1e12 then w0=w0/1000 end
if w0 and w0>b0-3600 and w0<=b0 and w0>(v0.wealthStamp or 0) then
v0.wealthStamp=w0
if not P1 then v0.wealthUntil=math.max(v0.wealthUntil,w0+3600) end
end
return math.clamp(math.ceil(v0.wealthUntil-b0),0,3600)
end
local function A7(v0,f2,b0)
if v0.name=="Wealth Clock" then return Me(v0,b0) end
if not f2 or f2:FindFirstChild("CostType") or f2:FindFirstChild("CostAmount") then return end
local Xb=f2:FindFirstChild("Cooldown")
local I7=Xb and tonumber(Xb.Value)
if not I7 or I7<=0 then return end
local P1=H7(v0)
if P1 and P1>0 and P1<=I7+1 then v0.observedUntil=b0+P1 end
if v0.observedUntil and v0.observedUntil>b0 then return math.ceil(v0.observedUntil-b0) end
local w0=C2 and C2[v0.name]
if w0==nil then
local U0=j0:FindFirstChild("ToyTimes")
local v=U0 and U0:FindFirstChild(v0.name)
if v then w0=v.Value elseif C2 then return 0
elseif v0.knownUntil and v0.knownUntil>b0 then return math.ceil(v0.knownUntil-b0)
elseif P1==0 then return 0 else return end
end
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if not w0 then return end
if w0==0 then return 0 end
if w0>1e12 then w0=w0/1000 end
if w0<1000000000 or w0>b0+10 then return end
v0.knownUntil=I7+w0
return math.max(0,math.ceil(v0.knownUntil-b0))
end
local function Yb(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function J7(t,b0)
if type(t)~="table" then return end
local E1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local f1=tonumber(t.TimerStart or t.StartTime or t.Start)
local o3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not E1 and f1 and o3 then E1=f1+o3 end
if E1 and E1>b0 and E1<b0+86400 then return E1 end
if f1 and o3 and f1>0 and f1<1000000000 and o3>0 and o3<=86400 then
local K7=workspace:FindFirstChild("ServerTime")
local t0=K7 and tonumber(K7.Value)
if t0 and t0>=f1 and t0<f1+o3 then return b0+f1+o3-t0 end
end
end
local function Ne(t1,b0)
local y1={}
for d0 in pairs(c1) do
local m0=d0.." Boost"
local n0=type(t1.FieldBoosts)=="table" and t1.FieldBoosts[d0]
local L7=t1.ActiveBuffs or t1.Buffs
local E1=J7(n0,b0) or J7(type(L7)=="table" and L7[m0],b0)
if not E1 and G7 then
local y9=y5(G7,"GetBuffTile",m0)
E1=J7(y9,b0) or J7(y9 and y9.Timer,b0)
end
if E1 then y1[d0]=E1 end
end
return y1
end
local p3={}
local function C3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,n0=pcall(Ie)
if ok then a0.machineStats=n0 else C2=nil end
a0.readingStats=false
end)
end
local t1=a0.machineStats or {}
local b0=Wb()
local U0=workspace:FindFirstChild("Toys")
local e5=false
for _,v0 in ipairs(ui.stations) do
local f2=U0 and U0:FindFirstChild(v0.name)
local A0=f2 and f2:FindFirstChild("Platform")
v0.pad=A0 and A0:IsA("BasePart") and A0 or nil
local cd=f2 and f2:FindFirstChild("Cooldown")
v0.free=f2 and (v0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not f2:FindFirstChild("CostType") and not f2:FindFirstChild("CostAmount")
v0.left=A7(v0,f2,b0)
v0.sample=os.clock()
e5=e5 or v0.left~=nil
local q0=Yb(v0.left)
if not v0.pad and v0.name~="Wealth Clock" then q0="Thiếu máy"
elseif v0.pad and not v0.free then q0="Bỏ qua"
elseif (v0.left or 0)==0 and (v0.retry or 0)>os.clock() then q0="Thử lại sau"
elseif v0.left==nil then q0=a0.usingStation==v0 and "Đang kiểm tra" or "Cần đến máy" end
p0(v0.clock,q0)
v0.clock.TextColor3=q0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if f0.followBoost then
local ok,L7=pcall(Ne,t1,b0)
if ok then p3=L7 end
end
if a0.boost and (not f0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=K1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..Yb(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not e5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not f0.autoBooster and not f0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function k1(D0)
a0.note=D0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=D0
end
local function G2()
local g2=pg:FindFirstChild("ScreenGui")
local F1=g2 and g2:FindFirstChild("ActivateButton")
if F1 and F1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if f0[e.key] and f0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if G2() then
local ok,N2=pcall(C3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
k1("Không đọc được cooldown")
if not a0.stationError then warn(N2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local z9=0
local function Zb(e)
return f0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not o2:GetFocusedTextBox() and H7(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function ac(e)
if not Zb(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return f0[e.master] and not (e.booster and a0.boost and f0.followBoost)
end
local function A9()
local r1=a0.oneShot
if not r1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
k1("Use All • Đã xác nhận "..r1.ok.."/"..r1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then A9();return end
if a0.usingStation then k1("Đang sử dụng máy, hãy đợi hoàn tất");return end
C3()
local r1={pending={},total=0,ok=0}
local S0=0
for _,e in ipairs(ui.stations) do
if f0[e.key] then S0+=1 end
if Zb(e) then r1.pending[e]=true;r1.total+=1 end
end
if r1.total==0 then
k1(S0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=r1
ui.once.Text="Dừng Use All"
z9=0
end)
local function e2(r)
if M2 or a0.usingStation or os.clock()<z9 then return end
if d2 and a0.autoFarm then return end
if not a0.autoFarm and v9()=="running" then return end
local I0,M1=nil,math.huge
for _,e in ipairs(ui.stations) do
if ac(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<M1 then I0,M1=e,d end
end
end
if not I0 and a0.oneShot then A9() end
return I0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return e2(r)~=nil
end
local function U1(e)
if o2:GetFocusedTextBox() then return false end
return H7(e)==0
end
function a0.visitStation(h,r)
local e=e2(r)
if not e then return false end
local A0,z2,W4=e.pad,u1,K1[1]
local B9=false
local r1=a0.oneShot
local function M7()
return z2~=u1 or not a0.scriptEnabled or M2 or (d2 and a0.autoFarm)
or a0.oneShot~=r1 or (not r1 and not f0[e.master])
or not f0[e.key] or not A0.Parent or not r.Parent or j0.Character~=r.Parent or h.Health<=0
or W4~=K1[1] or A0.Parent:FindFirstChild("CostType")~=nil or A0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function Oe()
if M7() or not ac(e) or e.pad~=A0 or not U1(e) then return end
local J3=p3
local bc=os.clock()
p5()
repeat
task.wait(0.2)
if M7() then return end
if e.left and e.left>0 and e.sample>bc then
B9=true
if e.booster and f0.followBoost then
for d0,E1 in pairs(p3) do
if E1>(J3[d0] or 0)+1 then
a0.boost={name=d0,expires=E1,base=W4,untilTime=os.clock()+E1-Wb()}
k1("Buff • "..d0)
return true
end
end
else
k1("Đã dùng "..e.short)
return true
end
end
until os.clock()-bc>5
if B9 then
k1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,s2=pcall(Oe)
a0.usingStation=nil
if r1 and r1==a0.oneShot then
r1.pending[e]=nil
if ok and s2 then r1.ok+=1 end
if not next(r1.pending) then A9() end
end
z9=os.clock()+1
if not ok then warn("BeeField station",s2) end
if (not ok or not s2) and (not r1 or r1==a0.oneShot or not next(r1.pending)) then
if not M7() or B9 or (r1 and not next(r1.pending)) then e.retry=os.clock()+45 end
if not M7() then k1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local C9 = false
local function N7()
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
C9 = false
end
if not a0.autoFarm then a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
Pd(a0.autoFarm)
end
local function Pe()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function G0(e1,x,y,w,h)
local f=Instance.new("Frame",e1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];F0(f,7)
return f
end
local function m0(e1,x,y,w,h,Z1,D0,a3)
local l=Instance.new("TextLabel",e1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=a3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=Z1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=D0
return l
end
local y0=G0(H2,253,231,237,32)
m0(y0,8,0,82,32,12,"Auto Quest")
local B3=h1(y0,u(139,3),u(94,26),"Danh sách ›")
B3.TextSize=12;B3.BackgroundColor3=e0[3];F0(B3,5)
local K3=G0(H2,510,-65,338,335)
a0.shade(K3,4,1,90)
K3.Visible=false
local J0=m0(K3,14,4,275,32,15,"Danh sách quest")
local T2=h1(K3,u(302,6),u(28,26),"×")
T2.TextSize=18;F0(T2,5)
local function cc(on)
K3.Visible=on
B3.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
B3.Activated:Connect(function() cc(not K3.Visible) end)
T2.Activated:Connect(function() cc(false) end)
local k1=m0(K3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local g4=Instance.new("ScrollingFrame",K3)
g4.Position=u(10,40);g4.Size=u(318,263);g4.BackgroundTransparency=1
g4.BorderSizePixel=0;g4.ScrollBarThickness=4;g4.CanvasSize=u(0,0)
local t1=G0(H2,253,99,237,127)
x0.Parent=t1
x0.Position=u(4,2);x0.Size=u(229,19)
x0.TextSize=11;x0.TextTruncate=Enum.TextTruncate.AtEnd
x0.BackgroundTransparency=1
local W0=G0(t1,124,25,1,96);W0.BackgroundColor3=e0[5]
local Qe=e0[6]
local D9=c(255,208,83)
local Re=G0(t1,126,22,108,103)
Re.BackgroundColor3=e0[1]
local function O7(x,y,w,l0,dc)
m0(t1,x,y,w,11,10,l0,dc==D9 and D9 or (x>=126 and e0[6] or Qe))
return m0(t1,x,y+11,w,14,11,"—",dc)
end
local o4=O7(7,24,114,"Field đã chọn")
local Se=O7(7,51,114,"Field đang farm",e0[2])
local N0=O7(7,78,114,"Quest đang làm")
local z5=m0(t1,7,112,115,13,10,"P/s —  H/s —",e0[2])
z5.RichText=true
z5.BackgroundTransparency=0
z5.BackgroundColor3=e0[1]
z5.TextXAlignment=Enum.TextXAlignment.Center
F0(z5,4)
N0.Size=u(114,22);N0.TextWrapped=true;N0.TextYAlignment=Enum.TextYAlignment.Top
local B6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
B6[i]=O7(131,24+(i-1)*25,104,k,i%2==0 and D9 or e0[2])
end
local U2,S0,q1,V2={},{},{},{}
a0.questChoices=S0
local A5={"Polar Bear","Bucko Bee","Riley Bee"}
local Q2={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function P7(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function E9(u0)
local j3={}
local function c4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=P7(x.Text)
if t~="" then table.insert(j3,t) end
end
end
c4(u0)
for _,x in ipairs(u0:GetDescendants()) do c4(x) end
return j3
end
local function g2() return pg:FindFirstChild("ScreenGui") end
local function C6(q)
return q.npc~=nil and table.find(A5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local Q7,R7,F9
local S7,J4={},{}
local function G9() F9=true end
local function ec()
for _,v4 in ipairs(S7) do v4:Disconnect() end
table.clear(S7)
for _,v4 in pairs(J4) do v4:Disconnect() end
table.clear(J4)
end
local function u5(v)
G9()
if not J4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
J4[v]=v:GetPropertyChangedSignal("Text"):Connect(G9)
end
end
local function Te(v)
G9()
if J4[v] then J4[v]:Disconnect();J4[v]=nil end
end
I1.Destroying:Connect(ec)
local function T7()
local k0=g2()
if R7 and Q7 and k0 and Q7:IsDescendantOf(k0) and not F9 then return R7 end
local fc=k0 and k0:FindFirstChild("Menus")
local H9=fc and fc:FindFirstChild("Quests",true)
local K4=H9 and (H9:FindFirstChild("Content",true) or H9)
local y1={}
local gc=K4~=Q7
if gc then
ec()
Q7=K4
R7=nil
if K4 then
S7[1]=K4.DescendantAdded:Connect(u5)
S7[2]=K4.DescendantRemoving:Connect(Te)
end
end
if not K4 then return y1 end
local I9=K4:GetDescendants()
if gc then for _,v in ipairs(I9) do u5(v) end end
local q3={}
for _,r3 in ipairs(I9) do
if r3.Name~="TitleBar" and not (r3.Name=="Title" and not r3.Parent:FindFirstChild("TitleBar") and r3.Parent.Name~="TitleBar") then continue end
local G0=r3.Parent
local d0=""
for _,s in ipairs(E9(r3)) do if #s>#d0 then d0=s end end
if #d0<3 or d0=="Quests" or y1[d0] then continue end
local q={name=d0,tasks={}}
if r3:IsA("GuiObject") then
table.insert(q3,{y=r3.AbsolutePosition.Y,q=q})
end
for _,L0 in ipairs(A5) do if d0:find(L0,1,true) then q.npc=L0 end end
if not q.npc then
local J9=d0:match("^(.-)'s ") or d0:match("^(.-)’s ")
local U0=J9 and workspace:FindFirstChild("NPCs")
if U0 and U0:FindFirstChild(J9) then q.npc=J9 end
end
local t1=a0.machineStats
local K0=t1 and type(t1.Quests)=="table" and t1.Quests.Active
if type(K0)=="table" then
for l0,D6 in pairs(K0) do
if type(D6)=="table" and (l0==d0 or D6.Name==d0 or D6.Title==d0) then
for _,L0 in ipairs(A5) do
if D6.NPC==L0 or D6.Giver==L0 then q.npc=L0 end
end
end
end
end
local P1,hc=0,0
local K9={}
for _,x in ipairs(G0:GetDescendants()) do
if x==r3 or x:IsDescendantOf(r3) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=P7(x.Text):lower():gsub(",","")
if t=="" then continue end
local T0=x.Parent
if T0~=G0 and not K9[T0] then
local U7=table.concat(E9(T0)," "):lower():gsub(",","")
local _,n=U7:gsub("%d+%s*/%s*%d+","")
if (n==1 and not U7:find("complete!",1,true)) or (n==0 and U7:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=U7;K9[T0]=true
end
elseif K9[T0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local s2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,L0 in ipairs(A5) do
if t:find(L0:lower(),1,true) then q.npc=L0;q.ready=true end
end
end
if a or s2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
P1+=1
if s2 then hc+=1;continue end
local W0=t
if a and not t:find("%a") and x.Parent~=G0 then W0=table.concat(E9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,W0)
end
end
q.ready=q.ready or (P1>0 and P1==hc) or d0:lower():find("complete!",1,true)~=nil
y1[d0]=q
end
table.sort(q3,function(a,b)return a.y<b.y end)
if #q3>0 and (#q3==1 or q3[1].y<q3[#q3].y) then
local h4={}
for _,x in ipairs(I9) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=P7(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#q3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if q3[m].y<=y then lo=m else hi=m-1 end
end
local l1=q3[lo]
if y<=l1.y or t==l1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,L0 in ipairs(A5) do
if t:find(L0:lower(),1,true) and (not l1.q.npc or l1.q.npc==L0) then
l1.q.npc=L0;l1.q.handIn=true;l1.q.ready=true
end
end
end
local ic=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ")
if ic or t:match("^%d+%s*/") or t=="complete!" then
h4[l1]=h4[l1] or {}
table.insert(h4[l1],{y=y,t=t,action=ic})
end
end
for l1,U2 in pairs(h4) do
table.sort(U2,function(a,b)return a.y<b.y end)
local E6={}
local jc,z6=0,0
local P1={}
for _,T0 in ipairs(U2) do
local t=T0.t
if not T0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local I0=24
local F6=""
for _,L9 in ipairs(U2) do
local d=math.abs(L9.y-T0.y)
if not L9.action and d<I0 then I0=d;F6=" "..L9.t end
end
t=t..F6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then jc+=1;continue end
if not a then z6+=1 end
if a and not P1[t] then P1[t]=true;table.insert(E6,t) end
end
if l1.q.handIn then table.clear(l1.q.tasks);l1.q.ready=true
elseif #E6==0 and jc>0 and z6==0 and #l1.q.tasks==0 then
l1.q.ready=true
elseif #E6>0 then
l1.q.ready=false
for _,W0 in ipairs(l1.q.tasks) do
if not P1[W0] and not W0:match("^%d+%s*/") and not W0:find("complete!",1,true) and not W0:match("^collect ") and not W0:match("^defeat ") then
table.insert(E6,W0)
end
end
l1.q.tasks=E6
end
end
end
R7,F9=y1,false
return y1
end
local function K7(sp)
local V7=sp:FindFirstChild("TimerGui",true)
local m0=V7 and V7:FindFirstChild("TimerLabel",true)
if V7 and V7.Enabled and m0 and m0.Visible then
local t=P7(m0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local t1=a0.machineStats
local T1=t1 and t1.MonsterTimes
local Z0=type(T1)=="table" and tonumber(T1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if Z0 and cd and Z0>1e9 then return math.max(0,math.ceil(Z0+cd.Value-workspace:GetServerTimeNow())) end
end
local M9,W7,N9={},{},{}
local i2
local function kc(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local function Ue(B0)
local b0=os.clock()
local O9={}
for d0,q in pairs(B0) do
if not S0[d0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then O9[k=="rhino" and "rhino beetle" or k]=d0 end
end
end
end
local W2,s3={},{}
local function lc(d0,i0,E2)
if not i0 or not E2 then return end
if E2==0 then
W2[d0]=W2[d0] or {};W2[d0][i0]=true
else s3[d0]=math.min(s3[d0] or math.huge,E2) end
end
local U0=workspace:FindFirstChild("MonsterSpawners")
local X7
for id,i0 in pairs(Q2) do
local w1=kc(id)
local sp=U0 and U0:FindFirstChild(id)
local E2=sp and K7(sp)
if E2 and E2>0 then
M9[id]=b0+E2
W7[id]=nil
elseif M9[id] then
E2=math.max(0,math.ceil(M9[id]-b0))
end
lc(w1,i0,E2)
if not O9[w1] then W7[id]=nil;continue end
if E2~=nil or W7[id] or (N9[id] or 0)>b0 or (q1[i0] or 0)>b0 then continue end
if i2 and i2.id==id then
if b0-i2.start>75 then N9[id]=b0+90 else X7=i2 end
elseif not X7 and c1[i0] then
X7={id=id,field=i0,start=b0}
end
end
i2=X7
if i2 then i2.quest=O9[kc(i2.id)] end
for _,L4 in ipairs(l4:GetChildren()) do
local s0=h7(L4)
if s0 then
for _,d0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if L4.Name:lower():find(d0,1,true) then
local i0=T4(s0)
lc(d0,i0,0)
end
end
end
end
return W2,s3
end
function a0.checkSpawn(h,r,i0)
if not a0.autoQuest or not i2 or i2.field~=i0 then return false end
local p=i2
local U0=workspace:FindFirstChild("MonsterSpawners")
local sp=U0 and U0:FindFirstChild(p.id)
local o0=c1[i0].pos
if sp then
local s0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if s0 then o0=s0.Position end
end
local mc=o0-r.Position
local d=Vector3.new(mc.X,0,mc.Z).Magnitude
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
if sp then W7[p.id]=true else N9[p.id]=os.clock()+90 end
i2=nil
end
end
return true
end
local function nc(B0,W2,s3,b0)
local P9,d1={},{}
local Y7,l3={},nil
local Q9=false
local X2,i1
local function oc(i0,t,R9)
if not i0 or not c1[i0] or (q1[i0] or 0)>b0 then return end
P9[i0]=(P9[i0] or 0)+R9
d1[i0]=d1[i0] or {}
table.insert(d1[i0],t)
if not Y7[i0] or R9>Y7[i0].weight then Y7[i0]={name=l3,weight=R9} end
end
for d0,q in pairs(B0) do
if not S0[d0] then continue end
l3=d0
if q.ready and q.npc and (q1[q.npc] or 0)<=b0 then i1=i1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,w1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(w1,1,true) and not (w1=="rhino beetle" and t:find("rhino")) then continue end
for i0 in pairs(W2[w1] or {}) do oc(i0,t,3) end
if s3[w1] and (not X2 or s3[w1]<X2.time) then X2={name=w1,time=s3[w1]} end
end
elseif t:find("pollen") or t:find("goo ") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("goo ") or t:find("feed ") then continue end
local i0
for f in pairs(c1) do
if t:find(f:lower(),1,true) and (not i0 or #f>#i0) then i0=f end
end
if not i0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then i0="Rose Field"
elseif t:find("blue pollen") then i0="Pine Tree Forest"
elseif t:find("white pollen") then i0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then Q9=d0 end
end
oc(i0,t,1)
end
end
end
local I0,N1=nil,0
for i0,n in pairs(P9) do
if n>N1 or (n==N1 and i0==a0.questField) then I0,N1=i0,n end
end
if I0 then table.sort(d1[I0]) elseif Q9 then return K1[1],"general",i1,X2,Q9 end
return I0,I0 and table.concat(d1[I0],"|"),i1,X2,I0 and Y7[I0].name
end
local function pc(B0)
for d0,q in pairs(B0) do
local V1=q.npc and V2[q.npc]
if not V1 or not C6(q) then continue end
if os.clock()>V1.expires then V2[q.npc]=nil;continue end
if (not B0[V1.old] and not V1.before[d0]) or (d0==V1.old and V1.removed and not q.ready) then
S0[V1.old]=nil;S0[d0]=true;V2[q.npc]=nil
end
end
end
local function Ve(B0)
for _,L0 in ipairs(A5) do
local qc=L0..":"
local G6
for d0,q in pairs(B0) do
if q.npc==L0 and C6(q) then
if G6 then G6=nil;break end
G6=d0
end
end
if G6 then
local q2={}
for d0,on in pairs(S0) do
if on and not B0[d0] and d0:sub(1,#qc)==qc then table.insert(q2,d0) end
end
if #q2>0 then
for _,d0 in ipairs(q2) do S0[d0]=nil end
S0[G6]=true
V2[L0]=nil
end
end
end
end
local p3,i1,w0,n3={},nil,nil,0
local H6,S9,rc
local function C3()
if a0.talking then return end
local B0=T7()
p3=B0
a0.plannedQuest=nil
pc(B0)
Ve(B0)
local o1=0
for d0 in pairs(B0) do if S0[d0] then o1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and K3.Visible and os.clock()>=(a0.resumeUI or 0) then
if rc~=B0 or not H6 then
rc=B0
local e4={}
for d0 in pairs(B0) do table.insert(e4,d0) end
table.sort(e4,function(a,b)
if (S0[a]==true)~=(S0[b]==true) then return S0[a]==true end
return a<b
end)
local l0=tostring(o1).."|"..table.concat(e4,"\n")
if H6~=l0 then
for d0,b in pairs(U2) do if not B0[d0] then b:Destroy();U2[d0]=nil end end
for i,d0 in ipairs(e4) do
local b=U2[d0]
if not b then
b=h1(g4,u(0,0),u(310,34),"")
U2[d0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;F0(b,5)
b.Activated:Connect(function()
S0[d0]=not S0[d0] or nil
H6=nil
if not S0[d0] and p3[d0] and C6(p3[d0]) then V2[p3[d0].npc]=nil end
a0.questField=nil;i1=nil;w0=nil;table.clear(q1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=S0[d0] and e0[3] or e0[4]
b.Text=(S0[d0] and "  ✓  " or "  ○  ")..d0
end
J0.Text="Danh sách quest  ·  "..o1.."/"..#e4
g4.CanvasSize=u(0,#e4*38)
H6=l0
end
end
end
if not a0.autoQuest or not a0.autoFarm or o1==0 then
i1=nil;a0.questField=nil;w0=nil
p0(k1,not next(B0) and "Mở Quests trong game để đồng bộ" or o1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if M2 or d2 or a0.talking then
if M2 or d2 then k1.Text="Đợi nộp phấn và Balloon" end
n3=os.clock();return
end
if S9 and S9(B0) then return end
for d0,q in pairs(B0) do
if S0[d0] and q.ready and q.npc and (q1[q.npc] or 0)<=os.clock() then
if not i1 then u1+=1;z0.stopPatrol() end
i1=q;a0.questField=nil;w0=nil
p0(k1,"Chờ tới NPC • "..q.npc)
return
end
end
local W2,s3=Ue(B0)
if i2 then
a0.questField=i2.field;i1=nil;w0=nil
a0.plannedQuest=i2.quest
p0(k1,"Dò • "..i2.id)
return
end
local b0=os.clock()
local i0,I6,L0,X2,sc=nc(B0,W2,s3,b0)
if i0 and (I6~=w0 or i0~=a0.questField) then w0=I6;n3=b0 end
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if i0 and (not k0 or not c1[i0] or not Y1(k0.Position,c1[i0])) then n3=b0 end
if i0 and I6~="general" and b0-n3>90 then
q1[i0]=b0+120
i0,I6,L0,X2,sc=nc(B0,W2,s3,b0)
w0=I6;n3=b0
end
a0.questField=i0;i1=L0
a0.plannedQuest=i0 and sc or nil
local tc=K1[1] or "Chọn field dự phòng"
p0(k1,L0 and ("Trả • "..L0.npc) or (i0 and ("Quest → "..i0) or ("Dự phòng • "..tc)))
if X2 and not L0 and not i0 then k1.Text=string.format("%s %d:%02d · %s",X2.name,math.floor(X2.time/60),X2.time%60,i0 or tc) end
end
local v=Vector3.new
local T9={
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
local function We(O1,p)
local n1,s1=1,math.huge
for i=2,#O1 do
local a=O1[i-1]
local d=O1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local uc=p-(a+d*t)
local N1=uc.Magnitude+math.abs(uc.Y)
if N1<s1 then s1=N1;n1=i end
end
return n1,s1
end
local function Xe(h,r,o0,h0)
local Ye=os.clock()+6
local vc=0
local wc=-math.huge
while not h0() and os.clock()<Ye do
local p=r.Position
if math.abs(p.X-o0.X)>6 then return false end
local H3=h.FloorMaterial~=Enum.Material.Air
if p.Y>=o0.Y-1 and math.abs(p.Z-o0.Z)<4 then return true end
h:MoveTo(o0)
if H3 and p.Y<o0.Y-1 and os.clock()>vc and p.Y>wc+1 then
wc=p.Y;vc=os.clock()+0.5;h.Jump=true
end
P2.PreSimulation:Wait()
end
return false
end
local function xc(q,h,r,h0,y1)
local O1=T9[q.npc]
if not O1 then return true end
local n1,n2=We(O1,r.Position)
if not y1 and (n2>13 or n1==2 and (r.Position-O1[1]).Magnitude<14) then
p0(x0,"Đến cửa • "..q.npc)
if not B1(h,r,O1[1],h0,3,false) then return false end
n1=2
elseif y1 then
if n2>24 then return false end
if (r.Position-O1[#O1]).Magnitude<21 then n1=#O1 else n1-=1 end
end
local Ze=y1 and -1 or 1
for i=n1,y1 and 1 or #O1,Ze do
if h0() then return false end
p0(x0,(y1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#O1)
local o0=O1[i]
local ok=false
for o5=1,2 do
if h0() then return false end
if not y1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=Xe(h,r,o0,h0)
else
ok=B1(h,r,o0,h0,2.5,true,true)
end
if ok then break end
if not h0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function K0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and S0[q.name] and not d2 and not M2
end
local function af(h,r,A0,h0)
if (r.Position-A0.Position).Magnitude<7 then return true end
if f0.air and r.Position.Y<95 then a0.airTravel(h,r,A0.Position,"Polar Bear",h0) end
if h0() then return false end
if r.Position.Y<60 then
if not B1(h,r,WP.cong_15,h0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if h0() or not B1(h,r,p,h0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not B1(h,r,WP.chan_doc_mountain,h0,4,false) then return false end
if not B1(h,r,WP.giua_doc_mountain,h0,3,true,true) then return false end
end
if r.Position.Z< -162 and not B1(h,r,WP.giua_doc_mountain_2,h0,3,false,true) then return false end
if r.Position.Z< -130 and not B1(h,r,WP.giua_doc_mountain_3,h0,3,false,true) then return false end
if r.Position.Z< -100 and not B1(h,r,WP.giua_doc_mountain_4,h0,3,false,true) then return false end
return B1(h,r,A0.Position,h0,3,false,true)
end
local function U9(J1,L0)
if not J1 or not J1:IsA("GuiObject") or not J1.Visible then return end
local U1,Y2,D1
local h4={}
for _,v in ipairs(J1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local u0=v
while u0 and u0~=J1 and (not u0:IsA("GuiObject") or u0.Visible) do u0=u0.Parent end
if u0~=J1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==L0:lower():gsub("^gifted ","") then Y2=true end
if t:lower():find("click to continue",1,true) then
U1=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then D1=true end
table.insert(h4,t)
end
end
if #h4==0 and not U1 then return end
local W1=J1:FindFirstChild("ButtonOverlay") or J1:FindFirstChild("ButtonOverlay",true)
if W1 and (not W1:IsA("GuiButton") or not W1.Visible) then W1=nil end
return J1,Y2 and not D1 and (U1 or W1),table.concat(h4,"\n"),Y2,W1
end
local J6,B5=nil,0
local function Z7(k0,L0)
if not k0 then return end
local a8=k0:FindFirstChild("NPC")
local d,p,W0,m,o=U9(a8,L0)
if m and p then return d,p,W0,m,o end
if J6 and J6.Parent then
local u0=J6
while u0 and u0:IsA("GuiObject") and u0.Visible do
local H1,R0,L3,ok,W1=U9(u0,L0)
if ok and R0 then return H1,R0,L3,ok,W1 end
u0=u0.Parent
end
end
if (a8 and a8:IsA("GuiObject") and not a8.Visible and not a0.talking) or not k0.GetDescendants or os.clock()<B5 then return d,p,W0,m,o end
B5=os.clock()+1.2
for _,v in ipairs(k0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local u0=v.Parent
local h5=true
while u0 and u0~=pg do
if (u0:IsA("GuiObject") and not u0.Visible) or (u0:IsA("ScreenGui") and not u0.Enabled) then h5=false;break end
u0=u0.Parent
end
if not h5 then continue end
u0=v.Parent
while u0 and u0:IsA("GuiObject") do
local H1,R0,L3,ok,W1=U9(u0,L0)
if ok then
J6=u0
return H1,R0,L3,ok,W1
end
u0=u0.Parent
end
J6=v.Parent
d=d or v.Parent
end
return d,p,W0,m,o
end
local function bf(J1,U1,W1,o5,L0,r2)
if not t2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local yc=game:GetService("GuiService"):GetGuiInset()
dx,dy=yc.X or 0,yc.Y or 0
end)
local function V9(x,y)
for _,C5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if C5==J1 or C5:IsDescendantOf(J1) then return true end
if C5.Active or C5:IsA("GuiButton") or C5:IsA("TextBox") then
return false,"Vướng "..C5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function zc(X1)
if not X1 or X1.AbsoluteSize.X<1 or X1.AbsoluteSize.Y<1 then return end
local p=X1.AbsolutePosition+X1.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,M4=V9(x,y)
if ok then
if o5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and M4=="Chưa khớp tọa độ" then
local cf,W9=V9(x+dx,y+dy)
if cf then return x+dx,y+dy,x+dx,y+dy end
M4=W9
end
return nil,M4
end
local n1=(o5~=1 and W1) or U1
local x,y,mx,my=zc(n1)
if not x and W1 and W1~=U1 then
local ax,ay,bx,by=zc(n1==U1 and W1 or U1)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() t2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or o2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,W9=V9(x,y)
if not ok then return false,W9 end
local W2,F1,N0,Y2=Z7(g2(),L0)
if N0~=r2 or W2~=J1 or not Y2 or not F1 then return false,"UI đã đổi" end
t2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
t2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function Ac(q,h,r)
local w5,_,_,Y2=Z7(g2(),q.npc)
local K6=w5 and Y2
local U0=workspace:FindFirstChild("NPCs")
local L0=U0 and U0:FindFirstChild(q.npc)
local A0=L0 and L0:FindFirstChild("Platform")
if A0 and not A0:IsA("BasePart") then A0=nil end
if not K6 and not A0 then k1.Text="Thiếu bệ • "..q.npc;return end
local u3=os.clock()+120
local L6=K6
local N4
local function h0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not S0[q.name]
or not r.Parent or j0.Character~=r.Parent or h.Health<=0 then return true end
if L6 then return false end
return not K0(q) or (not K6 and not A0.Parent) or os.clock()>u3
end
local function q0(L3)
p0(k1,L3)
p0(x0,L3)
end
q0("Đến bệ • "..q.npc)
if K6 then
q0("Tiếp tục thoại • "..q.npc)
elseif w5 then
p0(k1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not af(h,r,A0,h0) then return end
elseif T9[q.npc] then
if (r.Position-A0.Position).Magnitude>=7 then
if not xc(q,h,r,h0,false) or h0() then return end
if not B1(h,r,A0.Position,h0,3,true,true) then return end
end
elseif not Y8(h,r,{},A0.Position,"Trả quest • "..q.npc,h0) then return end
if h0() then return end
if not K6 then q0("Kiểm tra E • "..q.npc) end
u3=os.clock()+40
local O4=C6(q)
local J3={}
for d0 in pairs(T7()) do J3[d0]=true end
local M3,X9,Bc=0,0,false
local Y9=false
local Z9,b8,P4=nil,0,0
while not h0() do
task.wait(0.35)
if h0() then return end
if o2:GetFocusedTextBox() then q0("Đang nhập chữ");continue end
local k0=g2()
if not k0 then N4=nil;q0("Chờ ScreenGui");continue end
local F1=k0:FindFirstChild("ActivateButton")
local L1=F1 and F1:FindFirstChild("TextBox",true)
local J1,U1,r2,Y2,W1=Z7(k0,q.npc)
if L6 and not J1 then
local H1=k0:FindFirstChild("NPC")
if H1 and H1:IsA("GuiObject") and H1.Visible then
N4=nil
q0("Chờ câu tiếp • "..q.npc)
continue
end
N4=N4 or os.clock()
if os.clock()-N4<3 then
q0("Xác nhận đóng • "..q.npc)
continue
end
L6=false
if h0() then return end
end
if J1 then
L6=true
N4=nil
u3=os.clock()+40
if not Y2 then
q0("Chờ đóng hội thoại khác")
continue
end
if M3==0 then
M3=1
if O4 then V2[q.npc]={old=q.name,before=J3,expires=os.clock()+120} end
end
if O4 and V2[q.npc] then V2[q.npc].expires=os.clock()+120 end
X9=os.clock()+1
if r2~=Z9 then
q0("Đọc thoại • "..q.npc)
Z9,b8,P4=r2,os.clock()+0.2,0
continue
end
if not U1 then q0("Chờ nút • "..q.npc);continue end
if P4>=3 then
q0("Thử lại thoại • "..q.npc)
if os.clock()<b8+2 then continue end
P4=0
end
if os.clock()>=b8 then
local ok,Cc,M4=pcall(bf,J1,U1,W1,P4,q.npc,r2)
if ok and Cc then
P4+=1
q0("Click "..P4.." • "..q.npc)
elseif not ok then
q0("Lỗi click • "..q.npc)
warn("BeeField NPC click",Cc)
P4+=1
else
q0(M4.." • "..q.npc)
end
b8=os.clock()+1.5
end
elseif not A0 or not A0.Parent or (r.Position-A0.Position).Magnitude>=8 then
return
elseif os.clock()>X9 then
Z9=nil
local B0=T7()
if M3>0 then
if not O4 and not B0[q.name] then return end
if O4 then
local V1=V2[q.npc]
if not B0[q.name] and V1 then V1.removed=true end
for d0,aa in pairs(B0) do
if aa.npc==q.npc and C6(aa) and ((not J3[d0] and not B0[q.name]) or
(d0==q.name and V1 and V1.removed and not aa.ready)) then
q0("Đã nhận • "..q.npc)
return
end
end
if Y9 then
q0("Chờ quest mới • "..q.npc)
continue
end
if not B0[q.name] then
q0("Nhận tiếp • "..q.npc)
end
end
if B0[q.name] or not O4 then
q0("Chưa thấy thoại • "..q.npc)
if M3>=2 or Bc or not B0[q.name] or not B0[q.name].ready then continue end
if not L1 or not F1.Visible or not L1.Text:lower():find("talk") then continue end
Bc=true;M3=0
end
end
if not F1 or not F1.Visible then q0("Chờ nút E • "..q.npc);continue end
local D0=L1 and L1.Text:lower() or ""
if not D0:find(q.npc:lower(),1,true) and F1.GetDescendants then
for _,v in ipairs(F1:GetDescendants()) do
if v:IsA("TextLabel") or v:IsA("TextButton") then
local Y0=v.ContentText:lower()
if v.Visible and Y0:find(q.npc:lower(),1,true) then D0=Y0;break end
end
end
end
if not D0:find(q.npc:lower(),1,true) then q0("Chưa đúng E • "..q.npc);continue end
if not D0:find("talk") or D0:find("buy") or D0:find("cost") then return end
if M3>=2 then q0("Chờ quest mới • "..q.npc);continue end
if M3==0 then
if not B0[q.name] or not B0[q.name].ready then return end
if O4 then V2[q.npc]={old=q.name,before=J3,expires=os.clock()+120} end
end
Y9=M3>0 and O4
q0((Y9 and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
L6=true;N4=nil
p5();M3+=1;X9=os.clock()+2
end
end
end
local M6={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=i1
local Q4=a0.retryQuest
if Q4 then
if not K0(Q4) or not p3[Q4.name] or not p3[Q4.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(q1[Q4.npc] or 0) then
p0(k1,"Thử lại • "..Q4.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or Q4
end
end
if not q or not K0(q) then return false end
i1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,N2=pcall(Ac,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and S0[q.name]
and r.Parent and j0.Character==r.Parent and h.Health>0 do
local k0=g2()
local H1=k0 and k0:FindFirstChild("NPC")
if not H1 or not H1:IsA("GuiObject") or not H1.Visible then break end
p0(k1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,N2=pcall(Ac,q,h,r)
end
local ba=false
local df,N6=pcall(T7)
if df then
local V1=V2[q.npc]
ba=(not N6[q.name] and (next(N6)~=nil or (V1 and V1.removed))) or
(V1 and V1.removed and N6[q.name] and not N6[q.name].ready)
end
if ba and T9[q.npc] and K0(q) and j0.Character==r.Parent and h.Health>0 then
local u3=os.clock()+45
local function ef()
return not K0(q) or not r.Parent or j0.Character~=r.Parent or h.Health<=0 or os.clock()>u3
end
local ff,s2=pcall(xc,q,h,r,ef,true)
if not ff or not s2 then k1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if ba then
M6[q.name]=nil
q1[q.npc]=nil
pc(N6)
pcall(C3)
elseif K0(q) then
M6[q.name]=(M6[q.name] or 0)+1
if M6[q.name]>=3 then
M6[q.name]=nil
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
S9=function(B0)
if a0.talking then return true end
local k0=g2()
for d0,q in pairs(B0) do
if not S0[d0] or not q.ready or not q.npc then continue end
local J1,_,_,Y2=Z7(k0,q.npc)
if not J1 or not Y2 then continue end
local V0=j0.Character
local h=V0 and V0:FindFirstChildOfClass("Humanoid")
local r=V0 and V0:FindFirstChild("HumanoidRootPart")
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
local _,y3=R2(y0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then N7() end
if not on then a0.questField=nil;i1=nil;w0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) H6=nil;y3(on) end
task.spawn(function()
local function D5(n)
if not n then return "—" end
for _,F6 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return F6=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,F6) end
n=n/1000
end
return "999+ Qi"
end
local function Dc(D0)
local F7,gf=D0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local Y0=tonumber(F7)
if Y0 then return Y0*(({k=1e3,m=1e6,b=1e9,t=1e12})[gf] or 1) end
end
local E5,B5={},0
local Ec,c8,K2=nil,{},{}
local function Fc()
for _,v in ipairs(K2) do v:Disconnect() end
table.clear(K2);table.clear(c8);table.clear(E5)
end
I1.Destroying:Connect(Fc)
local function Gc(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then c8[v]=true end
end
local function hf(k0,b0)
if not k0 or not k0.Enabled then return end
if k0~=Ec then
Fc()
Ec=k0;B5=0
K2[1]=k0.DescendantAdded:Connect(Gc)
K2[2]=k0.DescendantRemoving:Connect(function(v) c8[v]=nil end)
for _,v in ipairs(k0:GetDescendants()) do Gc(v) end
end
if (not E5[1] or not E5[2]) and b0>=B5 then
B5=b0+1
local Hc=k0.AbsoluteSize.X/2
for v in pairs(c8) do
local c0=v.AbsolutePosition
if c0.Y< -60 or c0.Y>100 or math.abs(c0.X-Hc)>370 then continue end
if Dc(v.ContentText) then
local v1=c0.X+v.AbsoluteSize.X/2<Hc and 2 or 1
E5[v1]=v
end
end
end
local function y5(i)
local v=E5[i]
if not v or not v:IsDescendantOf(k0) then E5[i]=nil;return nil end
local u0=v
while u0 and u0~=k0 do
if u0:IsA("GuiObject") and not u0.Visible then return 0 end
u0=u0.Parent
end
return Dc(v.ContentText) or 0
end
return y5(1),y5(2)
end
local at=os.clock()
local F5,G5
local Ic,Jc,ca,da=0,0,0,0
while a0.scriptEnabled do
local b0=os.clock()
local x5=b0-at
if F5 then Ic+=F5*x5; ca+=x5 end
if G5 then Jc+=G5*x5; da+=x5 end
at=b0
F5,G5=hf(g2(),b0)
if F5 then a0.peakPollen=math.max(a0.peakPollen or 0,F5) end
if G5 then a0.peakHoney=math.max(a0.peakHoney or 0,G5) end
if not a0.minimized and a0.activeTab=="farm" then
local k0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local Kc=k0 and s8(k0)
local Lc=a0.autoFarm and not M2 and not a0.usingStation
local i0=Lc and not d2 and not a0.talking and Kc==a0.field() and Kc
local O6
if Lc and a0.autoQuest then
if a0.talking then O6=a0.dialogQuest
elseif not d2 and a0.questField and not i1 then O6=a0.plannedQuest end
end
p0(o4,K1[1] or "Chưa chọn")
p0(Se,i0 or "Không farm")
p0(N0,O6 and S0[O6] and O6 or "Không làm")
p0(z5,'P/s '..D5(F5)..'  <font color="#FFD053">H/s '..D5(G5)..'</font>')
p0(B6[1],D5(ca>0 and Ic/ca))
p0(B6[2],D5(da>0 and Jc/da))
p0(B6[3],D5(a0.peakPollen));p0(B6[4],D5(a0.peakHoney))
end
task.wait(0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(S0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,N2=pcall(C3)
if not ok then
a0.questField=nil;i1=nil;k1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",N2) end
end
end
task.wait(1)
end
end)
end
Pe()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (M2 and 0.15 or 0.05) or (f0.standalone and (f0.red or f0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or f0.autoBooster or f0.autoDispenser then
local V0=j0.Character
local h=V0 and V0:FindFirstChildOfClass("Humanoid")
local r=V0 and V0:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if f0.standalone and (f0.red or f0.mobs) and not M2 then
local c=j0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not o2:GetFocusedTextBox() then
local _,f=T4(r)
if not z0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local V0 = j0.Character
if not V0 then continue end
local r0 = V0:FindFirstChild("HumanoidRootPart")
local O0 = V0:FindFirstChild("Humanoid")
if not r0 or not O0 or O0.Health <= 0 then continue end
if a0.talking then continue end
if not C9 then
C9 = true
wb(O0, r0)
end
if d2 then
if M2 then continue end
M2 = true
local z2=u1
task.spawn(function()
local ok, N2 = pcall(function()
local c2 = j0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local i4 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not i4 or i4.Health <= 0 then return end
local y2 = j0:FindFirstChild("SpawnPos")
if not y2 or (y2.Value.Position - i7).Magnitude < 1 then
wb(i4, h2)
y2 = j0:FindFirstChild("SpawnPos")
if not y2 or (y2.Value.Position - i7).Magnitude < 1 then
p0(x0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local C0 = y2.Value.Position
local function P6()
local c = j0.Character
local O0 = c and c:FindFirstChild("Humanoid")
return z2~=u1 or not a0.autoFarm or not a0.scriptEnabled or (not d2 and not f0.balloon) or c~=c2 or not O0 or O0.Health <= 0
end
local function jf()
local c = j0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - C0).Magnitude <= 50 then return {} end
local Mc = s8(h) or (#K1 > 0 and a0.field() or nil)
return Mc and Vd(Mc, h.Position) or {}
end
a0.airTravel(i4,h2,C0,"Hive",P6)
if P6() then return end
if not Y8(i4,h2,jf(),C0,"🍯 Full → về hive",P6) then return end
if P6() or (h2.Position-C0).Magnitude>8 then return end
i4:MoveTo(h2.Position)
local kf=8
local lf  = 8
local mf = 6
local nf     = 3
local Nc = L5.Value
local d8 = 0
local Oc  = lf
local ea    = 0
p0(x0,"Đang nộp phấn...")
task.wait(0.25)
if P6() then return end
if v9()~="running" then p5() end
local Q6,A1
local Pc=os.clock()
while task.wait(0.25) do
if z2~=u1 or not a0.scriptEnabled or not a0.autoFarm or j0.Character~=c2
or not h2.Parent or i4.Health<=0 then return end
if (h2.Position-C0).Magnitude>kf+2 then
Q6=nil
i4:MoveTo(C0)
p0(x0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local H4=L5.Value
local L2
if f0.balloon then L2=Ge(C0) end
local s2
s2,Q6=He(H4,f0.balloon,L2,b0,Q6)
if s2 then
d2=false
p0(x0,"Đã nộp xong • Quay lại ruộng")
break
end
local d1=H4<Nc or (L2 and A1 and L2<A1)
Nc,A1=H4,L2
if d1 then
d8=0; ea=0; Oc=mf
else
d8+=0.25
end
local m0="Phấn "..math.floor(H4)
if f0.balloon then
m0..="  •  Balloon "..(L2 and tostring(L2) or "chưa đọc được")
if Q6 then m0..="  •  Xác nhận hết" end
end
p0(x0,m0)
if not Q6 and d8>=Oc and b0-Pc>=8 then
local U1=v9()
if U1=="start" or (H4>0 and U1==nil and ea<nf) then
p5(); Pc=b0; ea+=1; d8=0
elseif U1~="running" then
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
if a0.turnQuest(O0,r0) then continue end
if a0.visitStation(O0,r0) then continue end
if not a0.field() then
p0(x0,"Chưa chọn field nào")
O0:MoveTo(r0.Position)
continue
end
if a0.field() ~= zb then
zb = a0.field();t7=true;a0.middleRoot=nil
z0.reset()
table.clear(d5)
table.clear(q4)
end
local E0, b1 = vb()
if not Y1(r0.Position,b1) then E0=nil end
if E0 then a0.middleRoot=nil end
if E0 and a0.checkSpawn(O0,r0,E0) then continue end
if not E0 then
local O2, fa = vb()
if not O2 then
p0(x0,"Không tìm thấy field")
continue
end
if Y1(r0.Position, fa) then continue end
local d6   = fa.pos
local J2 = function() return not a0.autoFarm or d2 or a0.field()~=O2 end
if O2~="Pepper Patch" or a0.middleRoot~=r0 or a0.middleTrip~=u1 then
a0.airTravel(O0,r0,d6,O2,J2)
end
if J2() or not r0.Parent or O0.Health<=0 then continue end
if Y1(r0.Position,fa) then z0.reset();continue end
if a0.route35(O0,r0,O2,d6,J2) or J2() then continue end
if (O2=="Pepper Patch" or O2=="Coconut Field") and (r0.Position.Y<66 or r0.Position.Z<423 or a0.middleRoot==r0) then task.wait(0.35);continue end
local P0      = nil
local ga = s8(r0)
if ga and ga ~= O2 then
P0 = Td(ga, O2, r0.Position)
end
if not P0 then
P0 = Ud(O2, r0.Position)
end
Y8(O0, r0, P0, d6,
"→ Đến field: " .. O2, J2,O2=="Stump Field")
continue
end
if z0.step(O0,r0,b1) then z0.stopPatrol(); continue end
je(O0, r0, b1, E0)
if not a0.autoFarm or d2 or a0.field()~=E0 or not r0.Parent or O0.Health<=0 then z0.stopPatrol();continue end
local X1, d0, ha = E7(r0, b1, nil)
if not X1 then
p0(x0,"[" .. E0 .. "] Đang di chuyển trong ruộng")
z0.patrol(O0,r0,b1)
continue
end
z0.stopPatrol()
local z2=u1
local Qc,ia,t4=os.clock()+0.05,0,0
local A1,I0,d1,Rc,Sc
local function z4(c0,q,b0)
local dx,dz=q.X-c0.X,q.Z-c0.Z
local d=math.sqrt(dx*dx+dz*dz)
local v3=math.clamp(O0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local o0=Vector3.new(q.X+dx*v3,c0.Y,q.Z+dz*v3)
if not Y1(o0,b1) or not z0.safe(c0,o0) then o0=q end
O0:MoveTo(o0)
Rc,Sc=q,b0
end
local function e8(t,n,Q1)
X1,d0,ha=t,n,Q1
t4=os.clock()
ia=t4+0.1
A1,I0,d1=r0.Position,math.huge,t4
z4(A1,t.Position,t4)
p0(x0,"["..E0.."] "..n..(Q1 and " ?" or ""))
end
e8(X1,d0,ha)
while a0.scriptEnabled do
P2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or u1~=z2 or d2
or a0.field()~=E0 or not r0.Parent or O0.Health<=0 or j0.Character~=V0 then break end
if a0.stationDue(r0) then break end
local b0=os.clock()
local c0=r0.Position
if not Y1(c0,b1) then break end
local f8=not X3.allowed(X1,b0)
local Y3,g8=false,false
if not f8 then
local q=X1.Position
local dx,dz=c0.X-A1.X,c0.Z-A1.Z
local n5=dx*dx+dz*dz
local u=1
if n5>0.0001 and n5<400 then
u=math.clamp(((q.X-A1.X)*dx+(q.Z-A1.Z)*dz)/n5,0,1)
end
local x,z=A1.X+u*dx-q.X,A1.Z+u*dz-q.Z
local y=A1.Y+u*(c0.Y-A1.Y)-q.Y
local z1=x*x+z*z
Y3=z1+y*y<16 or (z1<2.25 and math.abs(y)<5)
g8=not Y1(q,b1) or not z0.safe(c0,q)
local d=math.sqrt((c0.X-q.X)^2+(c0.Z-q.Z)^2)
if d<I0-0.4 then I0,d1=d,b0 end
if not Y3 and not g8 and b0-Sc>=0.14 and
((Rc-q).Magnitude>1.5 or b0-d1>=0.14) then z4(c0,q,b0) end
end
A1=c0
local Tc=b0-t4>Qd or b0-d1>0.38
local h8=f8 or Y3 or g8 or Tc
if f8 or Y3 then
if Y3 then X3.mark(X1,true) end
z0.tokenTurn()
end
if Tc and not (f8 or Y3 or g8) then X3.mark(X1,false) end
local R6
if h8 or b0>=Qc then
Qc=b0+0.05
if z0.step(O0,r0,b1,h8 and X1 or nil) then break end
R6=z0.preferred
end
if not h8 and R6 and R6[1]~=X1 then
e8(R6[1],R6[2],true)
elseif h8 then
local t,n,p=E7(r0,b1,X1)
if not t then
p0(x0,"["..E0.."] Đang di chuyển trong ruộng")
z0.patrol(O0,r0,b1)
break
end
e8(t,n,p)
elseif not ha and b0>=ia then
ia=b0+0.1
local t,n,p=E7(r0,b1,X1)
if t and p then e8(t,n,p) end
end
end
end
end)
X4.MouseButton1Click:Connect(N7)
a0.connect(o2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or o2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then N7()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
N3="Settings"
local S6="bss_field_v3_"..tostring(j0.UserId)..".json"
local i8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function ja(R8)
if i8 and not R8 then return false end
f0.hold=f0.hold or 0.18
if not writefile then return false end
local n0={version=3,userId=j0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
khoangcachpart=a0.khoangcachpart,autoSp=e7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=K1[1],discovered=table.clone(g1.extra),tokenPriority={},misc=table.clone(f0),panel=a0.farmPanel}
for _,t in ipairs(O3) do n0.tokenPriority[t.id]=t.priority end
local ok,N2=pcall(function()
if a0.sameData(n0,a0.savedData) and isfile and isfile(S6) then return end
local G1=l8:JSONEncode(n0)
writefile(S6,G1)
a0.savedData=l8:JSONDecode(G1)
end)
if not ok then warn(N2) end
return ok
end
local function of()
if not readfile or not isfile then return nil end
local ok,n0=pcall(function()
local P0=isfile(S6) and S6 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(P0) then
local G1=readfile(P0)
local Uc=l8:JSONDecode(G1)
if P0==S6 then a0.savedData=Uc end
return Uc
end
end)
if not ok then error(n0,0) end
if n0~=nil and type(n0)~="table" then error("Invalid settings",0) end
if n0 and n0.userId and n0.userId~=j0.UserId then return nil end
return n0
end
local function pf(n0)
if not n0 then return false end
local function ka(x,q2,qf)
return type(x)=="number" and math.clamp(x,1,qf) or q2
end
a0.walkSpeed=ka(n0.walkSpeed,a0.walkSpeed,I5.maxWalkSpeed)
a0.jumpPower=ka(n0.jumpPower,a0.jumpPower,I5.maxJumpPower)
a0.khoangcachpart=ka(n0.khoangcachpart,a0.khoangcachpart,50)
U4.Text=tostring(a0.walkSpeed); V4.Text=tostring(a0.jumpPower); P5.Text=tostring(a0.khoangcachpart)
a0.movementReady=false
a0.setOutsideOnly(n0.outsideOnly==true)
a0.setSpeed(n0.speedOn~=false)
a0.setJump(n0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local T6=type(n0.misc)=="table" and n0.misc or {}
f0.hold=T6.hold or 0.18
a0.boost=nil
ui.setPetalFilter(T6)
for k,y3 in pairs(ui.set) do y3(T6[k]==true or (k=="air" and T6.air==nil)) end
for k,T5 in pairs(ui.boxes) do T5(T6[k]) end
Dd(n0.autoSp==true)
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
table.clear(K1)
if c1[n0.selectedField] then table.insert(K1,n0.selectedField) end
for d0,b in pairs(c7) do b.BackgroundColor3=d0==K1[1] and k4 or p2 end
if type(n0.discovered)=="table" then
for id,d0 in pairs(n0.discovered) do
if type(d0)=="string" and #d0<=32 then g1.insert(id,d0,false,true) end
end
end
if type(n0.tokenPriority)=="table" then
for _,b in ipairs(l2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=O3[b.LayoutOrder]
if t and type(n0.tokenPriority[t.id])=="boolean" then
t.priority=n0.tokenPriority[t.id]
J5[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and k4 or p2
end
end
end
local f4=n0.panel~="field"
a0.farmPanel=f4 and "token" or "field"
l2.Visible=f4;m2.Visible=not f4
u2.BackgroundColor3=f4 and n8 or p2
v2.BackgroundColor3=f4 and p2 or o8
t7=true
z0.reset()
return true
end
do
local u=UDim2.fromOffset
x1(b2,18,10,460,24,"CẤU HÌNH  /  LƯU TRÊN MÁY",true)
x1(b2,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,rf=R2(b2,u(435,225),u(40,20),false,function(v) f0.standalone=v end)
ui.set.standalone=rf
local la=M5(b2,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
f0.delay=math.clamp(tonumber(v) or f0.delay,0.12,1)
la.Text=string.format("%.2f",f0.delay)
end
ui.boxes.delay(f0.delay)
la.FocusLost:Connect(function() ui.boxes.delay(la.Text) end)
x1(b2,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,y6=R2(b2,u(435,77),u(40,20),true,function(on) f0.air=on end)
ui.set.air=y6
x1(b2,18,106,400,22,"Speed chỉ ngoài field")
local _,sf=R2(b2,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=sf
local Vc=h1(b2,u(18,140),u(222,38),"Lưu cấu hình")
Vc.BackgroundColor3=k4
local tf=h1(b2,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local Z2=x1(b2,18,192,466,25,"",true)
x1(b2,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function uf()
local n0=of()
if n0 and a0.autoFarm then N7() end
Z2.Text=pf(n0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function Wc()
local ok,M4=pcall(uf)
i8=not ok
if not ok then
Z2.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(M4))
end
end
Vc.Activated:Connect(function()
local Xc=ja(true)
if Xc then i8=false end
Z2.Text=Xc and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
tf.Activated:Connect(Wc)
Wc()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not i8 and not ja() then Z2.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(O5.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
O5.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
Y6.MouseButton1Click:Connect(function()
ja()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
local p = workspace:FindFirstChild(H5); if p then p:Destroy() end
I1:Destroy()
end)
A8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(U4.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,I5.maxWalkSpeed); U4.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
B8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(V4.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,I5.maxJumpPower); V4.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
wa.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(P5.Text); if not v then return end
a0.khoangcachpart = math.clamp(v,1,50); P5.Text = tostring(a0.khoangcachpart)
local p = workspace:FindFirstChild(H5)
if p then
local V0 = j0.Character
local l1 = V0 and V0:FindFirstChild("Head")
if l1 then p.CFrame = l1.CFrame * CFrame.new(0,a0.khoangcachpart,0) end
end
end)
do
local K0={}
function a0.refreshLocate()
local Yc={}
local function j8(s0,J0,g5)
if not s0 or not s0:IsA("BasePart") then return end
Yc[s0]=true
Md(s0,J0,g5)
end
if K0.vic then
local g5=Color3.fromRGB(255,124,144)
local Zc=S4:FindFirstChild("WaitingThorn")
if Zc then j8(Zc,"Vicious Thorn",g5)
else
for _,L4 in ipairs(l4:GetChildren()) do
if L4:IsA("Model") and L4.Name:lower():find("vicious") then
j8(h7(L4),"Vicious · Lv "..(L4.Name:match("%d+") or "?"),g5)
end
end
end
end
if K0.windy then
j8(W6:FindFirstChild("Windy"),"Windy · Lv "..(Nd() or "?"),Color3.fromRGB(103,202,255))
end
if K0.stickers then
local n=0
for _,s0 in ipairs(K5:GetChildren()) do
if s0.Name=="HiddenStickerPart" then
n+=1
j8(s0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for s0 in pairs(a0.markers) do if not Yc[s0] then f5(s0) end end
end
local function ma(m1,l0)
local Z2=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
m1.Activated:Connect(function()
if a0.minimized then return end
local on=not K0[l0]
K0[l0]=on or nil
j4:Create(m1.Thumb,Z2,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
j4:Create(m1,Z2,{BackgroundColor3=on and e0[3] or e0[5]}):Play()
a0.refreshLocate()
end)
end
ma(pd,"vic")
ma(qd,"windy")
ma(rd,"stickers")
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
xa.MouseButton1Click:Connect(function()
if a0.minimized or workspace:FindFirstChild(H5) then return end
local V0 = j0.Character or j0.CharacterAdded:Wait()
local l1 = V0:WaitForChild("Head"); local k0 = V0:WaitForChild("HumanoidRootPart")
local s0 = Instance.new("Part")
s0.Name = H5; s0.Size = Vector3.new(6,0.5,6)
s0.Material = Enum.Material.Neon; s0.Color = Color3.fromRGB(0,255,0)
s0.Anchored = true; s0.CanCollide = true
s0.CFrame = l1.CFrame * CFrame.new(0,a0.khoangcachpart,0)
s0.Parent = workspace
j4:Create(k0, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
CFrame = s0.CFrame * CFrame.new(0,3,0)
}):Play()
end)
a7.MouseButton1Click:Connect(function()
if a0.minimized then return end
local p = workspace:FindFirstChild(H5); if p then p:Destroy() end
end)
end
local ok,N2=pcall(f1)
na()
if not ok then
if k8 then k8:Destroy() end
local L3="BeeField ["..N3.."] "..tostring(N2)
warn(L3)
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
b.Text=L3
b.Activated:Connect(function() y0:Destroy() end)
y0.Name="BeeFieldError"
y0:SetAttribute("BeeFieldManaged",true)
y0.ResetOnSpawn=false
end
end
