local N3,pg,D8="Start"
local v3
local function Ha()
if v3 then v3:Destroy() v3=nil end
end
local function X4(l0,c0)
N3=c0
local N0=l0:FindFirstChild(c0) or l0:WaitForChild(c0,15)
if not N0 and pg then
v3=Instance.new("ScreenGui")
v3.Name="BeeFieldLoading"
v3.ResetOnSpawn=false
v3.DisplayOrder=500
local n0=Instance.new("TextLabel",v3)
n0.Size=UDim2.fromOffset(330,36)
n0.Position=UDim2.fromOffset(12,90)
n0.BackgroundColor3=Color3.fromRGB(17,45,78)
n0.TextColor3=Color3.fromRGB(249,247,247)
n0.Text="BeeField • Đang chờ "..c0
v3.Parent=pg
end
if not N0 then N0=l0:WaitForChild(c0,75) end
Ha()
if not N0 then error("Thiếu "..c0.." sau 90 giây",0) end
return N0
end
local function h7(l0,c0)
local Y0=l0:FindFirstChild(c0)
if Y0 then return Y0 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function c1()
local Ia    = game:GetService("Players")
local v2        = game:GetService("UserInputService")
local n4 = game:GetService("TweenService")
local T2 = game:GetService("RunService")
local E8 = game:GetService("HttpService")
local x2
pcall(function() x2=game:GetService("VirtualInputManager") end)
local j0=Ia.LocalPlayer
N3="LocalPlayer"
if not j0 then
local w3=os.clock()+60
repeat
task.wait(0.1)
j0=Ia.LocalPlayer
until j0 or os.clock()>=w3
if not j0 then error("LocalPlayer unavailable",0) end
end
pg=X4(j0,"PlayerGui")
local F8=pg:FindFirstChild("BeeFieldError")
if F8 and F8:GetAttribute("BeeFieldManaged")==true then F8:Destroy() end
local P5 = "HeadPlatform_" .. j0.UserId
local Q5 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(17,45,78),Color3.fromRGB(249,247,247),Color3.fromRGB(63,114,175),Color3.fromRGB(26,65,107),Color3.fromRGB(52,94,142),Color3.fromRGB(219,226,239),Color3.fromRGB(21,55,94)}
local O3  = e0[3]
local p2 = e0[4]
local i7 = e0[3]
local j7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local P3 = {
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
local R5, k7 = {}, {}
local l1={byId={},extra={}}
function l1.texture(L1)
if type(L1)~="string" then return nil end
local n=L1:match("[?&]id=(%d+)") or L1:match("^rbxassetid://(%d+)$") or L1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function l1.insert(L1,c0,W1,x3)
local id=l1.texture(L1)
if not id then return end
if l1.byId[id] then return l1.byId[id] end
if x3 and #P3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=W1==true,emoji=""}
table.insert(P3,t)
l1.byId[id]=t
if x3 then l1.extra[id]=t.name end
R5[id]=t.priority or nil
if not x3 then k7[id]=t.name end
if l1.draw then l1.draw(t,#P3) end
return t
end
function l1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local G8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not G8 or not G8:IsA("Decal") then return end
local id=l1.texture(G8.Texture)
if not id or l1.byId[id] then return end
local z1=x:GetAttribute("TokenType")
if type(z1)~="string" or #z1>32 or z1=="" then z1=nil end
l1.insert(id,z1,false,true)
end
for _, t in ipairs(P3) do
if t.priority then
R5[t.id] = true
end
k7[t.id] = t.emoji .. " " .. t.name
end
local f1 = {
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
local M1 = {}
local H8 = X4(workspace,"Collectibles")
local Ja = X4(workspace,"Particles")
local l7 = h7(workspace,"NPCBees")
local S5 = h7(workspace,"HiddenStickers")
local Y4 = h7(Ja,"WTs")
local o4 = h7(workspace,"Monsters")
local m7 = X4(j0,"CoreStats")
local Z4 = X4(m7,"Pollen")
local n7 = X4(m7,"Capacity")
N3="UI"
do
local U2=workspace:FindFirstChild("FlowerZones")
if U2 then
for c0,p0 in pairs(f1) do
local q2=U2:FindFirstChild(c0)
if q2 and q2:IsA("BasePart") then
p0.zone=q2
p0.pos=q2.Position
end
end
end
end
local function e2(d0, h0)
if not h0 then return false end
if h0.zone and h0.zone.Parent then
local q2=h0.zone
local p=q2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=q2.Size.X/2 and math.abs(p.Z)<=q2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-h0.pos.Y)>=15 then return false end
local Cd = math.abs(d0.X - h0.pos.X)
local Dd = math.abs(d0.Z - h0.pos.Z)
return Cd <= h0.sizeX / 2 and Dd <= h0.sizeZ / 2
end
local function a5(s0)
local d0 = s0.Position
for c0, p0 in pairs(f1) do
if e2(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function I8(s0)
local n, _ = a5(s0)
return n
end
function a0.formatAmount(n)
if not n then return "—" end
for _,T5 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return T5=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,T5) end
n=n/1000
end
return "999+ Qi"
end
local function m0(n0,E0)
if n0.Text~=E0 then n0.Text=E0 end
end
local function J8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function I0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function V2(k1, d0, A1, Ed, Ka)
local p4 = Instance.new("Frame")
p4.Size = A1
p4.Position = d0
p4.BackgroundTransparency = 1
p4.Parent = k1
local q1 = Instance.new("Frame")
q1.Size = UDim2.new(1, 0, 1, 0)
q1.BackgroundColor3 = e0[5]
q1.BorderSizePixel = 0
q1.Parent = p4
I0(q1, 999)
local f2 = Instance.new("Frame")
f2.Size = UDim2.new(1, -4, 1, -4)
f2.BackgroundColor3 = e0[2]
f2.BorderSizePixel = 0
f2.AnchorPoint = Vector2.new(0, 0.5)
f2.Parent = q1
I0(f2, 999)
local K8 = Instance.new("UIAspectRatioConstraint", f2)
K8.AspectRatio = 1
K8.AspectType = Enum.AspectType.ScaleWithParentSize
K8.DominantAxis = Enum.DominantAxis.Height
local E0 = Ed or false
local function Fd(on)
local Gd = q1.AbsoluteSize.X
local Hd  = q1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, Gd - Hd - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function L8(on, Id)
E0 = on
local La  = Fd(on)
local Ma = on and e0[3] or e0[5]
if Id then
local g3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
n4:Create(f2,  g3, {Position = La}):Play()
n4:Create(q1, g3, {BackgroundColor3 = Ma}):Play()
else
f2.Position = La
q1.BackgroundColor3 = Ma
end
if Ka then Ka(E0) end
end
local T0 = Instance.new("TextButton")
T0.Size = UDim2.new(1, 0, 1, 0)
T0.BackgroundTransparency = 1
T0.Text = ""
T0.Parent = p4
T0.MouseButton1Click:Connect(function()
L8(not E0, true)
end)
task.defer(function()
L8(E0, false)
end)
return p4, function(Jd) L8(Jd, true) end
end
local function g1(k1, d0, A1, H0)
local b = Instance.new("TextButton", k1)
b.Position, b.Size, b.Text = d0, A1, H0
J8(b); return b
end
local function U5(k1, d0, A1, ph)
local b = Instance.new("TextBox", k1)
b.Position, b.Size = d0, A1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
J8(b); return b
end
local function V5(k1, d0, A1, H0)
local l = Instance.new("TextLabel", k1)
l.Position, l.Size, l.Text = d0, A1, H0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
J8(l); return l
end
local function M8(k1, Kd)
local u=UDim2.fromOffset
local N1=Instance.new("Frame",k1)
N1.Size=u(218,76)
N1.BackgroundColor3=e0[7]
N1.BorderSizePixel=0
I0(N1,10)
local W5=e0[2]
local function n0(x,y,w,h,O0,A1,h3)
local l=Instance.new("TextLabel",N1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=O0;l.TextColor3=h3;l.TextSize=A1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
n0(13,6,130,28,Kd,15,W5)
local r0=n0(142,10,64,21,"",11,e0[2])
r0.TextXAlignment=Enum.TextXAlignment.Center
r0.BackgroundTransparency=0
I0(r0,7)
n0(13,38,90,28,"Locate",13,e0[6])
local q1=Instance.new("TextButton",N1)
q1.Size=u(48,24);q1.Position=u(158,40)
q1.Text="";q1.AutoButtonColor=false;q1.BackgroundColor3=e0[5]
I0(q1,12)
local f2=Instance.new("Frame",q1)
f2.Name="Thumb";f2.Size=u(18,18);f2.Position=u(3,3)
f2.BackgroundColor3=e0[2];f2.BorderSizePixel=0
I0(f2,9)
return N1,r0,q1
end
local E1 = Instance.new("ScreenGui", pg)
D8=E1
E1.Name = "PlayerControlUI"; E1.ResetOnSpawn = false
do
local N8,O8={},{}
a0.markers=O8
function a0.connect(Ld,Md)
table.insert(N8,Ld:Connect(Md))
end
local function Nd()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(N8) do c:Disconnect() end
table.clear(N8)
for _,q4 in pairs(O8) do
q4.ind:Destroy()
end
table.clear(O8)
end
E1.Destroying:Connect(Nd)
E1:SetAttribute("BeeFieldManaged",true)
for _,g2 in ipairs(E1.Parent:GetChildren()) do
if g2~=E1 and g2.Name==E1.Name and g2:GetAttribute("BeeFieldManaged")==true then g2:Destroy() end
end
end
local Q3 = Instance.new("Frame", E1)
Q3.Size = UDim2.fromOffset(500,35)
Q3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,Od)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=Od
a0.gradients[g]={a,b}
end
Q3.BorderSizePixel=0
a0.shade(Q3,1,3,8)
local O0 = Instance.new("TextLabel", Q3)
O0.Size = UDim2.new(1,0,0,35); O0.Position = UDim2.new(0,0,0,0)
O0.BackgroundTransparency=1
O0.Text = "fnnguyen's Script - Bee Swarm Simulator  ·  Navy 60"
O0.TextColor3 = e0[2]; O0.Font = Enum.Font.GothamBold
O0.TextSize = 16; O0.TextTransparency = 0
O0.TextXAlignment = Enum.TextXAlignment.Left
local o7 = g1(O0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
o7.BackgroundColor3 = e0[1]; o7.Font = Enum.Font.GothamBold; o7.TextColor3=Color3.fromRGB(255,141,151)
local X5 = g1(O0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
X5.BackgroundColor3 = e0[1]; X5.Font = Enum.Font.GothamBold; X5.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",Q3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local Y5 = Instance.new("Frame", a0.body)
Y5.Size = UDim2.new(1,0,0,30); Y5.Position = UDim2.fromOffset(0,0)
Y5.BackgroundColor3 = e0[7]; Y5.BorderSizePixel = 0
local i3 = Instance.new("Frame", a0.body)
i3.Size = UDim2.new(1,0,0,270); i3.Position = UDim2.fromOffset(0,30)
i3.BackgroundColor3 = e0[1]; i3.BorderSizePixel = 0
a0.shade(i3,7,1,78)
local X1 = Instance.new("Frame", i3)
X1.Size=UDim2.fromScale(1,1);X1.BackgroundTransparency=1;X1.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
local F0=Instance.new("Frame",X1)
F0.Size=u(246,v[2]);F0.Position=u(12,v[1])
F0.BorderSizePixel=0;F0.BackgroundColor3=e0[7]
I0(F0,10)
local O0=V5(F0,u(12,6),u(214,23),v[3])
O0.BackgroundTransparency=1;O0.TextXAlignment=Enum.TextXAlignment.Left
O0.TextColor3=e0[2];O0.TextSize=14
end
end
local R3 = Instance.new("Frame", X1)
R3.Name = "BeeContainer"
R3.Position=UDim2.fromOffset(270,12);R3.Size=UDim2.fromOffset(218,246)
R3.BackgroundTransparency = 1
local P8 = Instance.new("UIListLayout", R3)
P8.Padding=UDim.new(0,9);P8.HorizontalAlignment=Enum.HorizontalAlignment.Center
P8.SortOrder = Enum.SortOrder.LayoutOrder
local b5  = U5(X1, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local Q8  = g1(X1, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local c5  = U5(X1, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local R8  = g1(X1, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local P0,d5,V0,i2={},{},{},nil
local function y3(k0)
if V0[k0]~=nil and P0.Parent and P0[k0]==V0[k0] then
P0[k0]=d5[k0]
end
if k0=="JumpPower" and i2~=nil then
if P0.Parent and P0.UseJumpPower then P0.UseJumpPower=i2 end
i2=nil
end
V0[k0],d5[k0]=nil,nil
end
function a0.releaseMovement()
y3("WalkSpeed")
y3("JumpPower")
end
local function Na(k0,J2,E0,r4)
if not J2 then y3(k0);return end
if k0=="JumpPower" then
if i2==nil then i2=P0.UseJumpPower end
if not P0.UseJumpPower then P0.UseJumpPower=true end
end
local S8=P0[k0]
if S8~=V0[k0] then d5[k0]=S8;V0[k0]=nil end
if r4 or S8<E0 then
P0[k0]=E0
V0[k0]=P0[k0]
end
end
function a0.syncMovement(r4)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=j0.Character and j0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=P0 then
a0.releaseMovement()
P0=h
end
local J2=a0.speedOn
if J2 and a0.outsideOnly then
local l0=j0.Character:FindFirstChild("HumanoidRootPart")
J2=l0~=nil and a5(l0)==nil
end
Na("WalkSpeed",J2,a0.walkSpeed,r4=="WalkSpeed")
Na("JumpPower",a0.jumpOn,a0.jumpPower,r4=="JumpPower")
end
local u=UDim2.fromOffset
local function W0(y,n0,r1,T0,k0)
local l=V5(X1,u(22,y),u(53,35),n0)
l.BackgroundTransparency=1;l.TextSize=13
r1.Position=u(77,y);r1.Size=u(70,35)
T0.Position=u(151,y);T0.Size=u(48,35)
local _,z3=V2(X1,u(205,y+7),u(40,20),true,function(on)
a0[k0]=on
a0.syncMovement()
end)
return z3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=W0(46,"Speed",b5,Q8,"speedOn")
a0.setJump=W0(88,"Jump",c5,R8,"jumpOn")
b5.Text=tostring(a0.walkSpeed)
c5.Text=tostring(a0.jumpPower)
end
V5(X1,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local Z5=U5(X1,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
Z5.Text=tostring(a0.khoangcachpart)
local Oa=g1(X1,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local Pa=g1(X1,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local p7=g1(X1,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({b5,c5,Z5,Q8,R8,Oa,Pa,p7}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
p7.BackgroundColor3=e0[1];p7.TextColor3=Color3.fromRGB(255,141,151)
local _, a6,    Pd     = M8(R3, "Vicious Bee")
local _, T8,  Qd   = M8(R3, "Windy Bee")
local _, q7,   Rd = M8(R3, "Sticker")
local K2 = Instance.new("Frame", i3)
K2.Size = UDim2.new(1,0,1,0); K2.BackgroundTransparency = 1; K2.Visible = false
local A3 = Instance.new("Frame", K2)
A3.Position = UDim2.fromOffset(253,10); A3.Size = UDim2.fromOffset(115,40)
A3.BackgroundColor3 = e0[7]; A3.BorderSizePixel = 0
A3.BackgroundTransparency = 0.3; I0(A3)
local S3 = Instance.new("TextLabel", A3)
S3.Position = UDim2.fromOffset(5,0); S3.Size = UDim2.fromOffset(63,40)
S3.BackgroundTransparency = 1; S3.Text = "Auto Farm"
S3.TextColor3 = e0[2]; S3.Font = Enum.Font.GothamBold
S3.TextSize = 11; S3.TextXAlignment = Enum.TextXAlignment.Left
local r2 = Instance.new("TextLabel", A3)
r2.Position = UDim2.fromOffset(69,7); r2.Size = UDim2.fromOffset(41,26)
r2.Text = "False"; r2.TextColor3 = e0[2]
r2.Font = Enum.Font.GothamBold; r2.TextSize = 11
r2.BackgroundColor3 = e0[1]; r2.BorderSizePixel = 0
I0(r2)
local e5 = g1(K2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
e5.BackgroundColor3 = e0[4]
local z0 = Instance.new("TextLabel", K2)
z0.Position = UDim2.new(0,253,0,100); z0.Size = UDim2.new(0.514,-20,0,25)
z0.BackgroundColor3 = e0[7]; z0.Text = "Mục tiêu: --"
z0.TextColor3 = e0[2]; z0.Font = Enum.Font.Gotham; z0.TextSize = 12
I0(z0)
local b6 = Instance.new("Frame", K2)
b6.Size = UDim2.new(0.486,0,1,0); b6.BackgroundTransparency = 1
local c6 = Instance.new("Frame", b6)
c6.Size = UDim2.new(1,0,0,30); c6.Position = UDim2.new(0,10,0,10)
c6.BackgroundTransparency = 1
local y2 = Instance.new("TextButton", c6)
y2.Size = UDim2.new(0.5,-5,1,0); y2.Position = UDim2.new(0,0,0,0)
y2.BackgroundColor3 = i7; y2.BorderSizePixel = 0
y2.Text = "Token"; y2.Font = Enum.Font.GothamBold
y2.TextSize = 13; y2.TextColor3 = e0[2]
I0(y2, 6)
local z2 = Instance.new("TextButton", c6)
z2.Size = UDim2.new(0.5,-5,1,0); z2.Position = UDim2.new(0.5,5,0,0)
z2.BackgroundColor3 = p2; z2.BorderSizePixel = 0
z2.Text = "Field"; z2.Font = Enum.Font.GothamBold
z2.TextSize = 13; z2.TextColor3 = e0[2]
I0(z2, 6)
local s2 = Instance.new("ScrollingFrame", b6)
s2.Size = UDim2.new(1,-20,0,210); s2.Position = UDim2.new(0,10,0,50)
s2.BackgroundColor3 = e0[1]; s2.BorderSizePixel = 0
s2.ScrollBarThickness = 6; s2.CanvasSize = UDim2.new(0,0,0,0)
I0(s2)
local f5 = Instance.new("UIGridLayout", s2)
f5.CellSize = UDim2.new(0,210,0,26)
f5.CellPadding = UDim2.new(0,4,0,4)
f5.HorizontalAlignment = Enum.HorizontalAlignment.Left
f5.SortOrder = Enum.SortOrder.LayoutOrder
local Sa = Instance.new("UIPadding", s2)
Sa.PaddingLeft = UDim.new(0,5); Sa.PaddingTop = UDim.new(0,4)
local t2 = Instance.new("ScrollingFrame", b6)
t2.Size = UDim2.new(1,-20,0,210); t2.Position = UDim2.new(0,10,0,50)
t2.BackgroundColor3 = e0[1]; t2.BorderSizePixel = 0
t2.ScrollBarThickness = 6; t2.CanvasSize = UDim2.new(0,0,0,0)
t2.Visible = false
I0(t2)
local g5 = Instance.new("UIGridLayout", t2)
g5.CellSize = UDim2.new(0,210,0,32)
g5.CellPadding = UDim2.new(0,4,0,4)
g5.HorizontalAlignment = Enum.HorizontalAlignment.Left
g5.SortOrder = Enum.SortOrder.LayoutOrder
local Ta = Instance.new("UIPadding", t2)
Ta.PaddingLeft = UDim.new(0,5); Ta.PaddingTop = UDim.new(0,4)
function l1.draw(t,i)
local T0 = Instance.new("TextButton", s2)
T0.BackgroundColor3 = t.priority and O3 or p2
T0.BorderSizePixel = 0
T0.Text = t.name
T0.Font = Enum.Font.Gotham
T0.TextSize = 11
T0.TextColor3 = e0[2]
T0.TextXAlignment = Enum.TextXAlignment.Left
T0.LayoutOrder = i
I0(T0, 4)
local Ua = Instance.new("UIPadding", T0)
Ua.PaddingLeft = UDim.new(0,29)
Ua.PaddingRight = UDim.new(0,4)
T0.TextTruncate = Enum.TextTruncate.AtEnd
local Z0 = Instance.new("ImageLabel")
Z0.Name = "TokenIcon"
Z0.BackgroundTransparency = 1
Z0.AnchorPoint = Vector2.new(0,0.5)
Z0.Position = UDim2.new(0,-25,0.5,0)
Z0.Size = UDim2.fromOffset(21,21)
Z0.ScaleType = Enum.ScaleType.Fit
Z0.Active = false
Z0.Image = t.id
Z0.Parent = T0
T0.MouseButton1Click:Connect(function()
t.priority = not t.priority
R5[t.id] = t.priority or nil
T0.BackgroundColor3 = t.priority and O3 or p2
end)
end
for i,t in ipairs(P3) do l1.byId[t.id]=t;l1.draw(t,i) end
do
local c=H8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(l1.observe,x.Parent)
elseif x.Name=="C" then task.defer(l1.observe,x) end
end)
E1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(H8:GetChildren()) do l1.observe(x) end
end
f5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
s2.CanvasSize = UDim2.new(0,0,0, f5.AbsoluteContentSize.Y + 10)
end)
local Sd = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local r7 = {}
local function Td(c0)
for _, n in ipairs(M1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(Sd) do
local fb = Instance.new("TextButton", t2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = p2
fb.LayoutOrder = i
I0(fb, 4)
local Ud = Instance.new("UIPadding", fb)
Ud.PaddingLeft = UDim.new(0,33)
r7[n] = fb
fb.MouseButton1Click:Connect(function()
if Td(n) then
table.clear(M1)
fb.BackgroundColor3 = p2
else
table.clear(M1)
table.insert(M1, n)
for c0, T0 in pairs(r7) do
T0.BackgroundColor3 = c0 == n and j7 or p2
end
end
end)
end
do
local Vd={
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
local Va={}
local U2=workspace:FindFirstChild("FlowerZones")
for c0,T0 in pairs(r7) do
local Z0=Instance.new("ImageLabel")
Z0.Name="FieldIcon"
Z0.BackgroundTransparency=1
Z0.AnchorPoint=Vector2.new(0,0.5)
Z0.Position=UDim2.new(0,-29,0.5,0)
Z0.Size=UDim2.fromOffset(24,24)
Z0.ScaleType=Enum.ScaleType.Fit
Z0.Active=false
Z0.Image=Vd[c0] or ""
Z0.Parent=T0
Va[c0]=Z0
end
task.defer(function()
if not a0.scriptEnabled then return end
local function Wa(B3,Z0)
if not B3 then return false end
local W2=B3:FindFirstChild("FieldIcon") or B3:FindFirstChild("Icon") or B3
local L1
if W2:IsA("ImageLabel") or W2:IsA("ImageButton") then L1=W2.Image
elseif W2:IsA("Decal") then L1=W2.Texture
elseif W2:IsA("StringValue") then L1=W2.Value end
local id=L1 and l1.texture(L1)
if not id then return false end
Z0.Image=id
if W2:IsA("ImageLabel") or W2:IsA("ImageButton") then
Z0.ImageRectOffset=W2.ImageRectOffset
Z0.ImageRectSize=W2.ImageRectSize
end
return true
end
local Wd=game:GetService("ReplicatedStorage")
local Xa={}
for _,l0 in ipairs({Wd,j0.PlayerGui}) do
local Y0=l0:FindFirstChild("FieldIcons",true)
if Y0 then table.insert(Xa,Y0) end
end
for c0,Z0 in pairs(Va) do
if Wa(U2 and U2:FindFirstChild(c0),Z0) then continue end
for _,Y0 in ipairs(Xa) do
if Y0 and Wa(Y0:FindFirstChild(c0),Z0) then break end
end
end
end)
end
g5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
t2.CanvasSize = UDim2.new(0,0,0, g5.AbsoluteContentSize.Y + 10)
end)
y2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
s2.Visible = true; t2.Visible = false
y2.BackgroundColor3 = i7
z2.BackgroundColor3 = p2
end)
z2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
s2.Visible = false; t2.Visible = true
y2.BackgroundColor3 = p2
z2.BackgroundColor3 = j7
end)
local A2=Instance.new("ScrollingFrame",i3)
A2.Size=UDim2.fromScale(1,1)
A2.BackgroundTransparency=1
A2.BorderSizePixel=0
A2.Visible=false
A2.Active=true
A2.ScrollingDirection=Enum.ScrollingDirection.X
A2.CanvasSize=UDim2.fromOffset(1000,0)
A2.ScrollBarThickness=6
A2.ScrollBarImageColor3=e0[6]
local B2=Instance.new("Frame",A2)
B2.Size=UDim2.fromOffset(500,270)
B2.BackgroundTransparency=1
local f0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function B1(k1,x,y,w,h,j3,W5)
local l=V5(k1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),j3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=W5 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=W5 and 12 or 13
l.TextColor3=W5 and e0[6] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function W0(x,y,k0,c0)
local F0=Instance.new("Frame",B2)
F0.Position=u(x,y); F0.Size=u(230,36); F0.BorderSizePixel=0
F0.BackgroundTransparency=1;F0.BackgroundColor3=p2; I0(F0,7)
B1(F0,10,0,k0=="petal" and 88 or 165,36,c0)
if k0=="petal" then
local h5=g1(F0,u(100,6),u(68,24),"config")
h5.TextSize=12
I0(h5,5)
ui.petalConfig=h5
end
if k0 then
local _,z3=V2(F0,u(178,8),u(40,20),false,function(v) f0[k0]=v end)
ui.set[k0]=z3
end
end
W0(12,7,"petal","Nhặt Petal")
B1(B2,36,42,152,20,"↳ Đào cây Petal")
local _,Xd=V2(B2,u(193,44),u(34,17),false,function(v) f0.digBloom=v end)
ui.set.digBloom=Xd
W0(12,70,"precise","Precise Bee")
B1(B2,36,99,148,20,"↳ Chỉ ô cuối")
local _,Yd=V2(B2,u(193,101),u(34,17),false,function(v) f0.preciseLast=v end)
ui.set.preciseLast=Yd
W0(12,118,"bubble","Chạm Bubble")
W0(256,7,"mobs","Giữ khoảng cách quái")
W0(256,49,"red","Né vùng đỏ")
W0(256,91,nil,"")
W0(12,160,nil,"Auto Sprinkler")
local function Ya(k0,x,y,c0,lo,hi)
B1(B2,x+10,y,155,36,c0)
local r1=U5(B2,u(x+160,y+4),u(60,28),"")
r1.BackgroundColor3=e0[4]
local function d6(E0)
local n=tonumber(E0)
if n and n==n then f0[k0]=math.clamp(n,lo,hi) end
r1.Text=tostring(f0[k0])
end
ui.boxes[k0]=d6
d6(f0[k0])
r1.FocusLost:Connect(function() d6(r1.Text) end)
end
Ya("gap",256,91,"Cách quái (stud)",6,36)
Ya("radius",256,133,"Tầm nhặt (stud)",12,150)
W0(256,172,"balloon","Nộp cả Balloon")
ui.live=B1(B2,16,229,264,17,"Chờ Auto Farm",true)
local s7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local Zd,ae,f6=c:ToHSV()
local T3=Zd*360
if f6<=0.22 then return 11 end
if ae<0.16 then return f6>=0.72 and 1 or 10 end
if T3<15 or T3>=345 then return 2 end
if T3<43 then return 3 end
if T3<72 then return 4 end
if T3<158 then return 5 end
if T3<195 then return 6 end
if T3<253 then return 7 end
if T3<292 then return 8 end
return 9
end
local o0=Instance.new("Frame",B2)
o0.Size=UDim2.fromScale(1,1)
o0.BackgroundColor3=e0[1]
o0.BorderSizePixel=0
o0.Active=true
o0.ZIndex=30
o0.Visible=false
local U8={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local U3={}
local i2=g1(o0,u(16,12),u(320,32),"")
local X2=g1(o0,u(346,12),u(136,32),"Xong")
local Za=B1(o0,16,184,468,28,"")
local i5=B1(o0,16,219,468,32,"",true)
i5.TextWrapped=true
i2.ZIndex=31;X2.ZIndex=31;Za.ZIndex=31;i5.ZIndex=31
local j5=g1(o0,u(0,46),UDim2.new(1,0,1,-46),"")
j5.BackgroundTransparency=1
j5.AutoButtonColor=false
j5.ZIndex=32
j5.Visible=false
local k3=Instance.new("Frame",o0)
k3.Position=u(16,47)
k3.Size=u(320,110)
k3.BackgroundColor3=e0[4]
k3.BorderSizePixel=0
k3.ZIndex=33
k3.Visible=false
I0(k3,6)
local Y2={}
local function g6(C3)
k3.Visible=C3
j5.Visible=C3
i2.Text="Chế độ: "..U8[f0.petalMode]..(C3 and "  ▲" or "  ▼")
for i,W0 in ipairs(Y2) do
local s4=i==f0.petalMode
W0.Text=(s4 and "   ✓   " or "         ")..U8[i]
W0.BackgroundColor3=s4 and O3 or p2
end
end
local function D3()
local U0={}
for i,b in ipairs(U3) do
local on=f0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..s7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(U0,s7[i][1]) end
end
g6(false)
Za.Text=f0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or f0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
i5.Text=#U0>0 and table.concat(U0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(p0)
f0.petalMode=(p0.petalMode==2 or p0.petalMode==3) and p0.petalMode or 1
f0.petalColors={}
if type(p0.petalColors)=="table" then
for i=1,#s7 do
local k0=tostring(i)
if p0.petalColors[k0]==true then f0.petalColors[k0]=true end
end
end
D3()
end
for i,c in ipairs(s7) do
local b=g1(o0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
U3[i]=b
b.Activated:Connect(function()
local k=tostring(i)
f0.petalColors[k]=not f0.petalColors[k] or nil
D3()
end)
end
for i,n0 in ipairs(U8) do
local W0=g1(k3,u(4,4+(i-1)*35),u(312,32),n0)
W0.ZIndex=34
W0.TextXAlignment=Enum.TextXAlignment.Left
I0(W0,4)
Y2[i]=W0
W0.Activated:Connect(function()
f0.petalMode=i
D3()
end)
end
i2.Activated:Connect(function() g6(not k3.Visible) end)
j5.Activated:Connect(function() g6(false) end)
ui.petalConfig.Activated:Connect(function() g6(false);o0.Visible=true end)
X2.Activated:Connect(function() g6(false);o0.Visible=false end)
ui.setPetalFilter({})
end
local t7 = false
local t4             = {}
local k5         = {}
local u4        = {}
local be   = 3
local ce = 8
local _, de = V2(
B2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(f6)
t7 = f6
if f6 then
table.clear(k5)
table.clear(u4)
end
end
)
do
local ee = "Petal Wand"
local E3=Instance.new("Frame",K2)
E3.Position=UDim2.new(1,-125,0,10)
E3.Size=UDim2.fromOffset(115,40)
E3.BackgroundColor3=A3.BackgroundColor3
E3.BackgroundTransparency=0.3
E3.BorderSizePixel=0
I0(E3)
local v4=Instance.new("TextLabel",E3)
v4.BackgroundTransparency=1
v4.Size=UDim2.fromOffset(62,22)
v4.Position=UDim2.fromOffset(5,1)
v4.Text="Auto Dig"
v4.Font=Enum.Font.GothamBold
v4.TextSize=12
v4.TextColor3=e0[2]
local n0 = Instance.new("TextLabel", E3)
n0.Size = UDim2.fromOffset(107,15)
n0.Position = UDim2.fromOffset(4,23)
n0.BackgroundTransparency = 1
n0.TextColor3 = e0[2]
n0.TextSize = 11
n0.TextColor3=e0[6]
n0.Text = "phím tắt P"
local function r0(E0)
a0.digStatus = E0
end
local h6, y3
local function i6()
local up = y3
if not up then return true end
local ok = pcall(up)
if ok then y3 = nil end
return ok
end
local function i0()
local g2 = h6
h6 = nil
if g2 and g2 ~= coroutine.running() then pcall(task.cancel, g2) end
if not i6() then warn("Auto Dig: không nhả được input") end
if n0.Parent then r0("Tắt") end
end
local j6
local function l3(q2, fe)
local u2 = q2.CFrame:PointToObjectSpace(fe)
local u7 = q2.Size * 0.5
return math.abs(u2.X) <= u7.X and math.abs(u2.Z) <= u7.Z
and u2.Y >= -u7.Y - 3 and u2.Y <= u7.Y + 12
end
local function ge(d1)
local l0 = d1:FindFirstChild("HumanoidRootPart")
local U2 = workspace:FindFirstChild("FlowerZones")
if not l0 or not U2 then r0("Chờ vùng hoa") return false end
local d0 = l0.Position
if j6 and j6.Parent == U2 and l3(j6, d0) then return true end
j6 = nil
for _, q2 in ipairs(U2:GetChildren()) do
if q2:IsA("BasePart") and l3(q2, d0) then
j6 = q2
return true
end
end
r0("Ngoài ruộng")
return false
end
local function ab()
if not i6() then error("Input release failed") end
if a0.usingStation then r0("Tạm dừng");return end
local d1 = j0.Character
local Q0 = d1 and d1:FindFirstChildOfClass("Humanoid")
if not Q0 or Q0.Health <= 0 then r0("Chờ hồi sinh") return end
if not ge(d1) then return end
if v2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or v2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
r0("Tạm dừng")
return
end
local w4 = d1:FindFirstChild(ee)
if not w4 then r0("Chờ gậy") return end
local bb = d1:FindFirstChildOfClass("Tool")
if bb and bb ~= w4 then r0("Tool khác") return end
if w4:IsA("Tool") then
if not w4.Enabled then r0("Chờ Tool") return end
r0("Tool")
y3 = function() w4:Deactivate() end
w4:Activate()
elseif w4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then r0("Tạm dừng") return end
local d0 = v2:GetMouseLocation()
local pg = j0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, K0 in ipairs(pg:GetGuiObjectsAtPosition(d0.X,d0.Y)) do
if K0.Active or K0:IsA("GuiButton") or K0:IsDescendantOf(E1) then
r0("Trỏ ra ngoài UI")
return
end
end
r0("Petal Click")
if mouse1click then mouse1click() return end
if mouse1press and mouse1release then
y3 = mouse1release
mouse1press()
elseif click then
click()
return
else
y3 = function() x2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
x2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
end
else
r0("Sai loại gậy")
return
end
task.wait(0.05)
if not i6() then error("Input release failed") end
end
local V8,cb=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or V8 or b0<cb then return end
V8=true
cb=b0+math.max(0.15,f0.delay)
task.spawn(function()
local ok=pcall(ab)
if not ok then i6() end
V8=false
if not a0.digEnabled and a0.scriptEnabled then r0("Tắt") end
end)
end
local function he(J2)
a0.digEnabled=J2
i0()
if not J2 or not a0.scriptEnabled then return end
r0("Chuẩn bị")
h6 = task.defer(function()
task.wait(0.4)
while h6 == coroutine.running() and a0.scriptEnabled and E1.Parent do
local x4 = os.clock()
local ok = pcall(ab)
if not ok then
i6()
r0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, f0.delay - (os.clock() - x4)))
end
end
if h6 == coroutine.running() then i0() end
end)
end
r0("Tắt")
a0.stopDig = i0
E1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
i0()
end)
local _,ie=V2(E3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, he)
ui.dig=ie
do
local u=UDim2.fromOffset
local O1=Instance.new("Frame",A2)
O1.Size=u(500,262)
O1.Position=u(500,0)
O1.BackgroundTransparency=1
local function k6(k1,x,y,w,O0,to)
local b=g1(k1,u(x,y),u(w,24),O0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
I0(b,5)
b.Activated:Connect(function()
n4:Create(A2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
k6(B2,286,234,198,"Booster & Dispenser  ›",500)
k6(O1,14,234,92,"‹  Misc",0)
local db={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function W8(k1,x,y,k0)
local _,z3=V2(k1,u(x,y),u(36,18),false,function(on)
f0[k0]=on
if not on and k0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[k0]=z3
end
local function Y1(y,O0,k0,a1,V0,eb)
local F0=Instance.new("Frame",O1)
F0.Size=u(468,36);F0.Position=u(14,y)
F0.BackgroundColor3=e0[7]
F0.BorderSizePixel=0;I0(F0,6)
B1(F0,10,0,122,36,O0,true)
local i5=B1(F0,138,0,184,36,"")
i5.TextSize=11
local h5=g1(F0,u(328,6),u(76,24),"config")
I0(h5,5)
W8(F0,420,9,k0)
local o0=Instance.new("Frame",O1)
o0.Size=u(500,260);o0.BackgroundColor3=e0[1]
o0.Active=true;o0.BorderSizePixel=0;o0.Visible=false
B1(o0,15,7,310,26,O0.."  /  Chọn máy",true)
local X2=g1(o0,u(395,7),u(88,26),"Xong")
I0(X2,4)
h5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=o0;o0.Visible=true
end)
X2.Activated:Connect(function() o0.Visible=false end)
for i=a1,V0 do
local s=db[i]
local x=(i-a1)<5 and 12 or 260
local X8=40+((i-a1)%5)*35
local k="auto:"..s[1]
B1(o0,x,X8,115,26,s[2]).TextSize=12
local v7=B1(o0,x+113,X8,81,26,"Chưa rõ")
v7.TextSize=11
W8(o0,x+194,X8+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=v7,booster=eb,master=k0}
end
if eb then
B1(o0,260,40,195,26,"Farm field được buff",true)
W8(o0,454,44,"followBoost")
local gb=B1(o0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
gb.TextWrapped=true;gb.TextSize=12
end
for j,n0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=g1(o0,u(14+(j-1)*126,222),u(118,28),n0)
I0(b,4)
b.Activated:Connect(function()
for i=a1,V0 do ui.set[ui.stations[i].key](j==1) end
end)
end
o0.ZIndex=40
for _,x in ipairs(o0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,l5=0,0
for i=a1,V0 do
local e=ui.stations[i]
if f0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then l5+=1 end
end
end
i5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,V0-a1+1,l5)
end
end
local je=Y1(44,"Auto Booster","autoBooster",1,3,true)
local ke=Y1(86,"Auto Dispenser","autoDispenser",4,#db,false)
function ui.stationCounts() je();ke() end
ui.stationCounts()
ui.once=g1(O1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=O3;I0(ui.once,5)
ui.stationInfo=B1(O1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local R1 = Instance.new("Frame", i3)
R1.Size = UDim2.new(1,0,1,0); R1.BackgroundTransparency = 1; R1.Visible = false
a0.statsPage=Instance.new("Frame",i3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local le={main=X1,farm=K2,stats=a0.statsPage,misc=A2,setting=R1}
local U3={}
local function hb(c0)
a0.activeTab=c0
for k0,O1 in pairs(le) do
O1.Visible=k0==c0
U3[k0].BackgroundColor3=k0==c0 and e0[3] or e0[7]
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local k0=c0:lower()
local b=g1(Y5,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
U3[k0]=b
b.MouseButton1Click:Connect(function() hb(k0) end)
end
hb("main")
end
local Y8, ib, l6
O0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
Y8 = true; ib = i.Position; l6 = Q3.Position
end
end)
O0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then Y8 = false end
end)
a0.connect(v2.InputChanged,function(i)
if Y8 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - ib
Q3.Position = UDim2.new(l6.X.Scale, l6.X.Offset+d.X, l6.Y.Scale, l6.Y.Offset+d.Y)
end
end)
local function F3(jb, kb)
jb.Text=kb and "Có mặt" or "Vắng"
jb.BackgroundColor3=kb and Color3.fromRGB(34,78,127) or e0[4]
end
local function Z8()
for _, c in ipairs(o4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function me()
local w = l7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function w7(m6)
if not m6:IsA("Model") then return nil end
if m6.PrimaryPart then return m6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = m6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(m6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function m5(u0)
local q4=a0.markers[u0]
if q4 then
a0.markers[u0]=nil
q4.ind:Destroy()
end
end
local function ne(u0,O0,h3)
local a9=a0.markers[u0]
if a9 then
if a9.name.Text~=O0 then a9.name.Text=O0 end
return
end
local u=UDim2.fromOffset
local L2=Instance.new("Frame",E1)
L2.Name="LocateIndicator";L2.Size=u(144,40);L2.AnchorPoint=Vector2.new(0.5,0.5)
L2.Visible=false;L2.BorderSizePixel=0;L2.BackgroundTransparency=0.08
L2.BackgroundColor3=e0[1]
I0(L2,10)
local lb=Instance.new("UIStroke",L2)
lb.Color=h3;lb.Transparency=0.58
local function X0(x,y,w,h,j3,A1,n5)
local l=Instance.new("TextLabel",L2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=j3;l.TextColor3=n5
l.TextSize=A1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local k6=X0(5,8,24,24,"●",16,h3)
k6.TextXAlignment=Enum.TextXAlignment.Center
local c0=X0(33,3,108,17,O0,12,Color3.new(1,1,1))
local S1=X0(33,20,108,16,"",11,e0[6])
local n6=Instance.new("UIScale",L2);n6.Scale=0.82
n4:Create(n6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[u0]={ind=L2,arrow=k6,name=c0,distance=S1,updated=0}
end
a0.connect(T2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local mb=workspace.CurrentCamera
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for u0,m in pairs(a0.markers) do
if not u0.Parent then m5(u0);continue end
if not mb or not l0 then m.ind.Visible=false;continue end
local pt,o5=mb:WorldToScreenPoint(u0.Position)
local A1=E1.AbsoluteSize
local cx,cy=A1.X/2,A1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not o5 then
if dx==0 and dy==0 then dy=1 end
local nb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/nb,dy/nb
else dy-=36 end
local q0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(q0,1-math.exp(-24*dt)) or q0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=o5 and "●" or "➤"
m.arrow.Rotation=o5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(u0.Position-l0.Position).Magnitude)
end
end
end)
local function oe()
for _, c in ipairs(o4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function ob()
if a0.refreshLocate then a0.refreshLocate() end
end
local function pe()
if not a0.scriptEnabled then return end
F3(a6, Y4:FindFirstChild("WaitingThorn") ~= nil or Z8())
F3(T8, me())
local h1 = 0
for _, c in ipairs(S5:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
F3(q7, h1 > 0)
if h1 > 0 then q7.Text = tostring(h1) end
end
pe()
local function b9()
local h1 = 0
for _, c in ipairs(S5:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
q7.Text = h1 > 0 and tostring(h1) or "0"
q7.BackgroundColor3=h1>0 and Color3.fromRGB(34,78,127) or e0[4]
end
b9()
a0.connect(S5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then b9() end end)
a0.connect(S5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then b9(); m5(c) end end)
a0.connect(Y4.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then F3(a6,true) end end)
a0.connect(Y4.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then m5(c); F3(a6,Z8()) end end)
a0.connect(o4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not Y4:FindFirstChild("WaitingThorn") then F3(a6,true) end
if string.find(ln,"windy") then ob() end
end
end)
a0.connect(o4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = w7(c); if bp then m5(bp) end
F3(a6, Y4:FindFirstChild("WaitingThorn") ~= nil or Z8())
end
if string.find(ln,"windy") then ob() end
end
end)
a0.connect(l7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then F3(T8,true) end end)
a0.connect(l7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then m5(c); F3(T8,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(Q5.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function c9(N0)
local p5=a0.decals[N0]
if p5 and p5.part.Parent==N0 and p5.part.Name=="FrontDecal" and p5.part.Texture==p5.raw then return p5.id end
local f=N0:FindFirstChild("FrontDecal") or N0:FindFirstChild("BackDecal")
if not f then return nil end
local id=l1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[N0]={part=f,raw=f.Texture,id=id} end
return id
end
local function qe(on)
if on then
r2.Text = "True"; r2.BackgroundColor3 = Color3.fromRGB(34,78,127); r2.TextColor3=Color3.fromRGB(107,232,177)
e5.Text = "⏹ Tắt Auto Farm"; e5.BackgroundColor3 = e0[3]
else
r2.Text = "False"; r2.BackgroundColor3 = e0[1]; r2.TextColor3=Color3.fromRGB(255,141,151)
e5.Text = "▶ Bật Auto Farm"; e5.BackgroundColor3 = e0[4]
m0(z0,"Mục tiêu: --")
end
end
local re = 2.5
local j2 = false
local pb = 6
local o6 = Vector3.new(0, -100000, 0)
local function d9()
if n7.Value > 0 and Z4.Value >= n7.Value then
j2 = true
elseif Z4.Value <= 0 then
j2 = false
end
end
a0.connect(Z4:GetPropertyChangedSignal("Value"),d9)
a0.connect(n7:GetPropertyChangedSignal("Value"),d9)
d9()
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
local g0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, f1["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, f1["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local qb = {
["Sunflower Field -> Dandelion Field"]  = g0[1],
["Sunflower Field -> Mushroom Field"]   = g0[1],
["Dandelion Field -> Mushroom Field"]   = g0[2],
["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Sunflower Field -> Spider Field"]        = g0[3],
["Sunflower Field -> Bamboo Field"]        = g0[3],
["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Spider Field -> Bamboo Field"]           = g0[2],
["Spider Field -> Pineapple Patch"]        = { f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
local rb = {
["Sunflower Field"]   = { WP.cong_1_sunflower },
["Dandelion Field"]   = g0[17],
["Mushroom Field"]    = g0[17],
["Clover Field"]      = { WP.gan_spawn_chung, f1["Dandelion Field"].pos },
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
local function se(sb, tb, p6)
local ub  = 1
local f9 = math.huge
for i, d0 in ipairs(sb) do
local d = (d0 - tb).Magnitude
if d < f9 then
f9 = d
ub  = i
end
end
local te = (tb - p6).Magnitude
if te < f9 then
return #sb + 1
end
return ub
end
local function g9(R0,d0,q0,q6)
if not R0 or #R0==0 then return {} end
if q6 then
local y4={}
for i=#R0,1,-1 do y4[#y4+1]=R0[i] end
R0=y4
end
local m3={}
for i=se(R0,d0,q0 or d0),#R0 do
if (R0[i]-d0).Magnitude>pb then m3[#m3+1]=R0[i] end
end
return m3
end
local function ue(a,b,d0)
local R0=qb[a.." -> "..b]
local y4=not R0 and qb[b.." -> "..a]
if not R0 and not y4 then return nil end
return g9(R0 or y4,d0,f1[b] and f1[b].pos,y4)
end
local function ve(c0,d0)
return g9(rb[c0],d0,f1[c0] and f1[c0].pos)
end
local function we(c0,d0)
local C2=j0:FindFirstChild("SpawnPos")
return g9(rb[c0],d0,C2 and C2.Value.Position,true)
end
local x1=0
local function F1(h,r,G0,i0,r6,h9,x7,xe,ye)
local D2=x1
local m1=1
local function q5()
return D2~=x1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (i0 and i0())
end
local function y7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function vb(s1,R0)
local y1,t1=1,false
local z4
if R0 then
z4=R0.Blocked:Connect(function(i) if i>=y1 then t1=true end end)
end
local function u1()
local z7
local G3=r.Position
local A4=G3
local function wb(b0)
local i9=a0.jumpOrigin
local p=r.Position
if i9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (i9.X-p.X)^2+(i9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(s1) do
y1=i
local q=wp.Position
local V0=i==#s1
local xb=wp.Action==Enum.PathWaypointAction.Jump
local C0,j1,r5=math.huge,os.clock(),0
local n3,j9=0,0
local A7=xb
local s5
local x0=q-r.Position
local s6=s1[i-1] and s1[i-1].Position or ye or A4
local k9=s1[i+1] and s1[i+1].Position or xe
local yb=false
local V3=q-s6
local B4=math.sqrt(V3.X^2+V3.Z^2)
if k9 and B4>0.5 and not xb and not x7 then
local C1=k9-q
local ze=V3.X*C1.X+V3.Z*C1.Z
yb=ze>0.96*B4*math.sqrt(C1.X^2+C1.Z^2) and math.abs(C1.Y)<6
end
while true do
if q5() or t1 then return false end
if y7(G0,r6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
z7=z7 or b0
if b0-z7>1.5 then return false end
T2.PreSimulation:Wait()
continue
elseif z7 then
return false
end
local d0=r.Position
local S0=q-d0
local d=math.sqrt(S0.X*S0.X+S0.Z*S0.Z)
local E2=h.FloorMaterial==Enum.Material.Air
local t5=V0 and r6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if yb and (E2 or math.abs(S0.Y)<5.5) and S0.Y<=3 then
local zb=-(V3.X*S0.X+V3.Z*S0.Z)/B4
local Ae=math.abs(V3.X*S0.Z-V3.Z*S0.X)/B4
if zb>=0 and zb<24 and Ae<=4 then
h:MoveTo(k9)
if V0 then return true end
break
end
end
local B7=false
do
local dx,dz=d0.X-G3.X,d0.Z-G3.Z
local t=math.clamp(((q.X-G3.X)*dx+(q.Z-G3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-G3.X-t*dx,q.Z-G3.Z-t*dz
B7=x*x+z*z<=t5*t5 and (math.abs(S0.Y)<=5.5 or (E2 and S0.Y<0))
end
local C4=x0.X*S0.X+x0.Z*S0.Z<=0
if V0 and E2 and (s5 or B7 or d<=t5 or (C4 and d<=t5+3)) then
s5=s5 or b0
if b0-s5>2 then return false end
h:Move(Vector3.zero,false)
G3=d0
T2.PreSimulation:Wait()
continue
end
if V0 and (s5 or (B7 and C4)) then
if math.abs(S0.Y)<=5.5 and d<=t5+(x7 and 1.5 or 2) then return true end
s5=nil
end
if (not V0 and B7) or y7(q,t5) then
if A7 and not E2 and not V0 then
h:MoveTo(s1[i+1].Position)
wb(b0)
end
break
end
if E2 then
n3,j9=0,0
elseif d<C0-0.45 then
C0,j1,r5=d,b0,0
elseif b0-j1>1.45 then
return false
elseif (r5==0 and b0-j1>0.32) or (r5==1 and b0-j1>0.88) then
n3,j9=(x7 or r5==0) and 0 or m1*0.6,b0+0.25
m1=-m1
r5+=1
A7=r5==1
end
if b0>=j9 then n3=0 end
local x,z=S0.X,S0.Z
if d<0.5 then
local Ab=s1[i+1] and s1[i+1].Position or G0
x,z=Ab.X-d0.X,Ab.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local u5=math.max(0.001,math.sqrt((x*x+z*z)*(1+n3*n3)))
local D4=Vector3.new((x-z*n3)/u5,0,(z+x*n3)/u5)
h:MoveTo((x7 or V0 or E2) and n3==0 and d>=0.5 and q or d0+D4*math.clamp(d,8,20))
if A7 and not E2 then
wb(b0)
A7=false
end
G3=d0
T2.PreSimulation:Wait()
end
end
if y7(G0,r6) then h:MoveTo(G0);return true end
return false
end
local ok,m3=pcall(u1)
if (not ok or not m3) and r.Parent and h.Health>0 and D2==x1 and j0.Character==r.Parent then h:Move(Vector3.zero,false) end
if z4 then z4:Disconnect() end
if not ok then warn("BeeField travel",m3) end
return ok and m3
end
if q5() then return false end
if y7(G0,r6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not h9 then
for v5=1,3 do
if q5() then return false end
local R0
local ok,s1=pcall(function()
R0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=v5==1 and 8 or 5
})
R0:ComputeAsync(r.Position,G0)
if R0.Status==Enum.PathStatus.Success then return R0:GetWaypoints() end
end)
local Bb=false
if ok and s1 and #s1>0 and not q5() then
if (s1[#s1].Position-G0).Magnitude>r6 then table.insert(s1,{Position=G0}) end
Bb=vb(s1,R0)
end
if R0 then R0:Destroy() end
if Bb then return true end
if q5() then return false end
if not ok or not s1 or #s1==0 then break end
end
end
if q5() then return false end
return vb({{Position=G0}},nil)
end
local function l9(h,r,G0,i0)
return F1(h,r,G0,i0,4,false)
end
function a0.climbStump(h,r,i0)
local function G1(q,N3,m9)
if i0() then return false end
m0(z0,"Stump Field • "..N3)
return F1(h,r,q,i0,2.4,not m9,true)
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
if not G1(WP.chan_cau_thang_10,"Chân dốc",true) then
if i0() or t6(r.Position)==0 then return false end
end
p=r.Position
end
if t6(p)==1 then
if not G1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (t6(p)==2 and p.X<218 and p.Z>42) then
if not G1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if t6(p)~=2 then return false end
if not G1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for v5=1,2 do
if i0() then return false end
if u6() then return true end
if i0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,G0,M2)
local C7=c0=="Pepper Patch"
local v6=Vector3.new(-365.53,97.8,485.64)
if not C7 and c0~="Coconut Field" then return false end
local D2=x1
local function i0()
return x1~=D2 or M2() or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0
end
local function G1(x,y,z,n0)
if i0() then return false end
m0(z0,c0.." • "..n0)
return F1(h,r,Vector3.new(x,y,z),i0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=x1 or p.Y<76 then a0.middleRoot=nil end
if C7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,x1
end
local function Be()
local n9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Cb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local a1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then a1=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then a1=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then a1=2 end
for i=a1,#n9 do
local q=n9[i]
if i0() then return false end
m0(z0,c0.." • Bậc đá "..i.."/4")
if not Cb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local D7=Vector3.new(-272,5,318)
if not G1(D7.X,D7.Y,D7.Z,"Chân đá") and (i0() or (r.Position-D7).Magnitude>9) then return false end
m0(z0,c0.." • Bậc đá 1/4")
end
local c1,W3=os.clock(),-math.huge
local C0,Db=math.huge,c1
while not Cb(q) do
if i0() then return false end
local b0=os.clock()
if b0-c1>5 or (i>1 and r.Position.Y<n9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local S0=q-r.Position
local S1=math.sqrt(S0.X^2+S0.Z^2)
h:MoveTo(q)
if S1<C0-0.5 then C0,Db=S1,b0 end
local Eb=b0-Db>=0.35
local X2=S1<22 or (i==1 and S1<=28)
if S0.Y>3 and (X2 or (Eb and S1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-W3>0.32 then
W3=b0
h.Jump=true
if Eb then
m0(z0,c0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
T2.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not Be() or i0() then return false end
p=r.Position
end
local function Ce()
if not G1(-328,50,398,"Đến khe đá") or i0() then return false end
m0(z0,c0.." • Nhảy khe đá")
local Fb=Vector3.new(-339,81.5,455)
local Gb=Vector3.new(0,0,1)
local k0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function Hb()
if not i0() then h:Move(Gb,false) end
end
local De=pcall(function()
T2:BindToRenderStep(k0,Enum.RenderPriority.Input.Value+1,Hb)
end)
local ok,w2=pcall(function()
local c1=os.clock()
local W3=c1-1
local Ib,j1,Jb=r.Position.Y,c1,r.Position.Z
while not i0() do
local b0,d0=os.clock(),r.Position
local H3=h.FloorMaterial~=Enum.Material.Air
if H3 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>Ib+1 then Ib,j1=d0.Y,b0 end
if d0.Z>Jb+0.8 then Jb,j1=d0.Z,b0 end
if b0-c1>9 or b0-j1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Fb.X-d0.X)/math.max(5,Fb.Z-d0.Z),-0.85,0.85)
elseif b0-j1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-j1)*7),-0.95,0.95)
end
Gb=Vector3.new(dx,0,1).Unit
Hb()
if H3 and d0.Z>=403 and d0.Z<432 and b0-W3>=0.23 then
W3=b0
h.Jump=true
end
T2.PreSimulation:Wait()
end
return false
end)
if De then T2:UnbindFromRenderStep(k0) end
if not ok then warn("BeeField gap",w2) end
if not i0() then h:Move(Vector3.zero,false) end
return ok and w2
end
local w6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
w6=Ce()
if i0() then return false end
p=r.Position
if not w6 then a0.gapRetry=os.clock()+20 end
end
if w6 and C7 then a0.middleRoot,a0.middleTrip=r,x1 end
local Kb=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not w6 and not Kb and (p.Y<64 or p.Z<385) then
if not G1(-368,50,385,"Cổng 35") then return false end
if not G1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Kb then
if not G1(-423,50,405,"Chân bậc phải") then return false end
end
local function Lb(x,y,z,n0)
m0(z0,c0.." • "..n0)
local q0=Vector3.new(x,y,z)
local c1,W3=os.clock(),-math.huge
while not i0() do
local b0=os.clock()
local S0=q0-r.Position
local I3=h.FloorMaterial~=Enum.Material.Air
if I3 and math.abs(S0.Y)<3 and S0.X^2+S0.Z^2<=12 then return true end
if b0-c1>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(q0)
if I3 and S0.Y>3 and b0-W3>=0.3 then
W3=b0
h.Jump=true
end
T2.PreSimulation:Wait()
end
return false
end
if not Lb(-427,59.6,419,"Bậc phải") then return false end
if not Lb(-425,71.5,435,"Bậc đầu") then return false end
if not G1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if C7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not G1(-315,71.5,512,"Mép Coconut") then return false end
if not G1(-383,71.5,455,"Chân bậc") then return false end
if not G1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,x1
end
if a0.middleRoot==r then
if (r.Position-v6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not G1(v6.X,v6.Y,v6.Z,"Spirit Bear") then return false end
end
if i0() or h.FloorMaterial==Enum.Material.Air or (r.Position-v6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not G1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not G1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not w6 then
if p.Y>90 and not G1(-385,97.5,483,"Spirit Bear") then return false end
if not G1(-381,71.5,453,"Xuống Coconut") then return false end
if not G1(-332,81.5,452,"Mép bậc") then return false end
end
if i0() then return false end
m0(z0,"→ "..c0)
return F1(h,r,G0,i0,4,false)
end
local function o9(h,r,s1,G0,n0,M2,Ee)
local D2=x1
local function i0()
return D2~=x1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (M2 and M2())
end
m0(z0,n0)
if Ee and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,i0) then
if not i0() then task.wait(0.45) end
return false
end
s1={WP.cong_10}
end
if F1(h,r,G0,i0,4,false) then return true end
if i0() then return false end
m0(z0,n0.." • Đổi tuyến")
local Fe=r.Position
for i,p in ipairs(s1 or {}) do
if i0() then return false end
if (r.Position-G0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=pb then continue end
if not F1(h,r,p,i0,4,true,false,s1[i+1] or G0,s1[i-1] or Fe) and not F1(h,r,p,i0,4,false) then break end
end
if i0() then return false end
local E7=F1(h,r,G0,i0,4,false)
if not E7 and not i0() then task.wait(0.4) end
return E7
end
function a0.field()
if a0.autoQuest then return a0.questField or M1[1] end
local b=a0.boost
if b and f0.followBoost and b.base==M1[1] and b.untilTime>os.clock() then return b.name end
return M1[1]
end
local function Mb()
local c0=a0.field()
return c0,f1[c0]
end
local function w5()
x2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
x2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function Ge(H1, p9)
H1    = H1    or 3
p9 = p9 or 0.3
for i = 1, H1 do
w5()
task.wait(p9)
end
end
local function Nb(Q0, s0)
local C2 = j0:FindFirstChild("SpawnPos")
if not C2 then return end
if (C2.Value.Position - o6).Magnitude > 0.1 then return end
local He = workspace:WaitForChild("HivePlatforms")
for _, X3 in ipairs(He:GetChildren()) do
if not a0.autoFarm then return end
local E4 = X3:FindFirstChild("PlayerRef")
if E4 and E4.Value == j0.Name then
local x6 = X3:FindFirstChild("Platform")
if x6 then l9(Q0, s0, x6.Position, nil) end
return
end
if E4 and E4.Value ~= nil and E4.Value ~= "" then continue end
local x6 = X3:FindFirstChild("Platform")
if not x6 then continue end
if not l9(Q0, s0, x6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
Ge(1, 0.3)
if (C2.Value.Position - o6).Magnitude > 0.1 then
print("✅ Claimed:", X3.Name); return
end
if E4 and E4.Value == j0.Name then
print("✅ Claimed (ref):", X3.Name); return
end
end
end
local function q9(K0)
if K0:IsA("BasePart") then return K0.Position end
if K0:IsA("Model") then
if K0.PrimaryPart then return K0.PrimaryPart.Position end
local bp = K0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, Ie = pcall(function() return K0:GetPivot().Position end)
return ok and Ie or nil
end
return nil
end
local function Ob(K0)
local Y3 = K0:FindFirstChild("Owner") or K0:FindFirstChild("Player")
if Y3 then
if Y3:IsA("ObjectValue") then return Y3.Value == j0 end
if Y3:IsA("StringValue") then return Y3.Value == j0.Name end
if Y3:IsA("IntValue") or Y3:IsA("NumberValue") then return Y3.Value == j0.UserId end
end
local r9 = K0:GetAttribute("Owner") or K0:GetAttribute("UserId")
if r9 ~= nil then
return r9 == j0.Name or r9 == j0.UserId
end
return nil
end
local function Je(i1, J0)
local F4 = workspace:FindFirstChild("Gadgets")
if not F4 then return false end
local y6 = t4[J0]
if y6 then
for i = #y6, 1, -1 do
local F7 = y6[i]
if not F7 or not F7.Parent or F7.Parent ~= F4 then
table.remove(y6, i)
else
local d0 = q9(F7)
if d0 and e2(d0, i1) then
return true
end
end
end
if #y6 == 0 then t4[J0] = nil end
end
for _, s in ipairs(F4:GetChildren()) do
if Ob(s) == true then
local d0 = q9(s)
if d0 and e2(d0, i1) then
t4[J0] = t4[J0] or {}
if not table.find(t4[J0], s) then
table.insert(t4[J0], s)
end
return true
end
end
end
return false
end
local function Ke(Q0, s0, i1, J0)
if not t7 then return end
if Je(i1, J0) then
u4[J0] = 0
k5[J0]  = nil
return
end
if (u4[J0] or 0) >= be then return end
local Pb = k5[J0]
if Pb and os.clock() < Pb then return end
local F4 = workspace:FindFirstChild("Gadgets")
if not F4 then return end
local F2 = i1.pos
if (s0.Position - F2).Magnitude > 8 then
local E7 = l9(Q0, s0, F2, function()
return not a0.autoFarm or not t7 or a0.field()~=J0 or j2 or Q0.Health <= 0
end)
if not E7 then return end
end
local J3 = {}
for _, K0 in ipairs(F4:GetChildren()) do
J3[K0] = true
end
x2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
x2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local G7 = {}
local w3 = os.clock() + 1.0
while os.clock() < w3 do
task.wait(0.1)
if not s0 or not s0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(Q0,s0) then break end
for _, K0 in ipairs(F4:GetChildren()) do
if not J3[K0] and Ob(K0) ~= false then
local d0 = q9(K0)
if d0 and e2(d0, i1) and (d0 - s0.Position).Magnitude <= 18 then
table.insert(G7, K0)
end
end
end
if #G7 > 0 then break end
end
if #G7 > 0 then
t4[J0]      = G7
u4[J0] = 0
k5[J0]  = nil
else
u4[J0] = (u4[J0] or 0) + 1
k5[J0]  = os.clock() + ce
end
end
local x5      = {}
local H7 = true
local Qb = nil
for _,t in ipairs(P3) do if not l1.extra[t.id] then k7[t.id]=t.name end end
local y5 = H8
local Z3={}
do
local G2=setmetatable({},{__mode="k"})
local Le={10,45,math.huge}
local function q4(t)
local a=G2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or c9(t)~=a.id then
G2[t]=nil
return nil
end
end
return a
end
function Z3.allowed(t,b0)
if not t or t.Parent~=y5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=q4(t)
if a and b0<a.untilTime then return false end
local s9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if s9 and s9:IsA("Decal") then
if s9.Transparency>=0.99 then
local q6=t:FindFirstChild("BackDecal")
if not q6 or not q6:IsA("Decal") or q6.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function Z3.mark(t,a4)
if t.Parent~=y5 then return end
local a=q4(t) or {id=c9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=a4 and math.huge or os.clock()+Le[math.min(a.tries,3)]
G2[t]=a
end
function Z3.remove(t) G2[t]=nil end
end
local function Me()
table.clear(x5)
local J0 = a0.field()
if not J0 then return end
local i1 = f1[J0]
if not i1 then return end
for _, N0 in ipairs(y5:GetChildren()) do
if N0.Name == "C" and N0:IsA("BasePart") and e2(N0.Position, i1) then
x5[N0] = true
end
end
H7 = false
end
a0.connect(y5.ChildAdded,function(N0)
if N0.Name ~= "C" or not N0:IsA("BasePart") then return end
local J0 = a0.field()
if not J0 then return end
local i1 = f1[J0]
if i1 and e2(N0.Position, i1) then
x5[N0] = true
end
end)
a0.connect(y5.ChildRemoved,function(N0)
x5[N0] = nil
a0.decals[N0]=nil
Z3.remove(N0)
end)
local A0={}
N3="Misc"
local function Ne()
local z5,t1,G4={}, {}, {}
local z6,Rb={},{}
local t9=Ja
local P0,j1,C0,Sb,b4,A6,h1,Tb=nil,0,math.huge,0,nil,{},0,0
local I7=0
local function D1(p) return Vector3.new(p.X,0,p.Z) end
local function v1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local A5,c4,H4={},{},{}
local J7=setmetatable({},{__mode="k"})
local o3=setmetatable({},{__mode="k"})
local L0,Z2
local function K7(p,b0,n1)
for _,b in ipairs(c4) do
if n1 and b.plant==n1 then return b end
end
local b={p=p,t=b0,plant=n1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(c4,b)
return b
end
local function Oe(x,p,b0)
if o3[x] then return o3[x] end
local k2,T1=nil,math.huge
for n1,F2 in pairs(H4) do
local d=v1(p,F2)
if d<12 and d<T1 and math.abs(F2.Y-p.Y)<40 then
k2,T1=n1,d
end
end
if k2 then o3[x]=K7(H4[k2],b0,k2);return o3[x] end
for _,b in ipairs(c4) do
local d=v1(p,b.p)
if math.abs((A5[x] or b0)-b.t)<1.4 and d<T1 and d<(b.plant and 40 or 22) then
k2,T1=b,d
end
end
o3[x]=k2 or K7(p,b0,nil)
return o3[x]
end
local B6=setmetatable({},{__mode="k"})
local Ub=0
local function Pe(b0)
for x,B3 in pairs(B6) do
local A4=B3.origin
if not x.Parent then
B6[x]=nil
elseif not x:IsDescendantOf(B3.plant) or v1(x.Position,A4)>3.5
or x.Position.Y-A4.Y>3.5 then
z5[x]="petal"
A5[x]=b0
B6[x]=nil
o3[x]=K7(B3.center,b0,B3.plant)
end
end
end
local function Qe(b0)
if b0<Ub then return end
Ub=b0+0.10
Pe(b0)
for i=#c4,1,-1 do
if b0-c4[i].t>12 then table.remove(c4,i) end
end
local d4=workspace:FindFirstChild("Happenings")
local Y1=d4 and d4:FindFirstChild("PoppablePlants")
if not Y1 then return end
for _,n1 in ipairs(Y1:GetChildren()) do
if n1.Name=="Bloom" then
local F2=n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")
if F2 and F2:IsA("BasePart") then
H4[n1]=F2.Position
for _,u0 in ipairs(n1:GetDescendants()) do
if u0.Name=="Petal" and u0:IsA("BasePart") and not B6[u0] and not z5[u0] then
B6[u0]={origin=u0.Position,center=F2.Position,plant=n1}
end
end
end
end
end
for n1,p in pairs(H4) do
if n1.Parent~=Y1 or not (n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")) then
K7(p,b0,n1)
H4[n1]=nil
end
end
end
local function Re(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(y5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(t9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local L7=setmetatable({},{__mode="k"})
local Vb={}
local Se={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function Wb(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local v0=x
local I4=false
for _=1,4 do
if not v0 or v0==t9 or v0==workspace or v0.Name=="Crosshairs" then break end
for _,k0 in ipairs(Se) do
local E0=v0:GetAttribute(k0)
local J4=v0:FindFirstChild(k0)
if J4 and J4:IsA("ValueBase") then
local v=J4.Value
if v==nil or not (v==j0 or v==j0.Character or v==j0.Name or tonumber(v)==j0.UserId) then return false end
I4=true
end
if E0~=nil then
if E0~=j0.Name and tonumber(E0)~=j0.UserId then return false end
I4=true
end
end
if I4 then return true end
v0=v0.Parent
end
return true
end
local function Xb(x)
if L7[x] then return end
local b0=os.clock()
local h0=a5(x) or "_"
local Y1=Vb[h0]
local y1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if y1~=1 and y1~=2 and y1~=3 then y1=nil end
if not Y1 or b0-Y1.time>1.5 or Y1.n>=3 or (y1 and Y1.used[y1]) then
Y1={time=b0,n=0,used={}}
Vb[h0]=Y1
end
if not y1 then
y1=1
while Y1.used[y1] do y1+=1 end
end
Y1.used[y1]=true
Y1.n+=1
L7[x]={index=y1,group=Y1}
end
local function e4(x)
local k=Re(x)
if k=="effect" then z6[x]=true
elseif k then
if k=="precise" and Wb(x) then Xb(x) end
z5[x]=k;A5[x]=os.clock()
end
end
local function M7(x)
Rb[x]=nil;z6[x]=nil;z5[x]=nil;t1[x]=nil;A6[x]=nil;A5[x]=nil;L7[x]=nil
end
local N2={}
local function B5(l0)
if not l0 then return end
table.insert(N2,l0.DescendantAdded:Connect(e4))
table.insert(N2,l0.DescendantRemoving:Connect(M7))
for _,x in ipairs(l0:GetDescendants()) do e4(x) end
end
B5(t9)
for _,c0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
B5(workspace:FindFirstChild(c0))
end
local d4=workspace:FindFirstChild("Happenings")
if d4 then
local function Yb(x)
if not x:IsA("BasePart") then return end
local k1=x.Parent
while k1 and k1~=d4 do
if k1.Name=="Bloom" then return end
k1=k1.Parent
end
e4(x)
end
table.insert(N2,d4.DescendantAdded:Connect(Yb))
table.insert(N2,d4.DescendantRemoving:Connect(M7))
for _,x in ipairs(d4:GetDescendants()) do Yb(x) end
end
table.insert(N2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then B5(x)
elseif x:IsA("BasePart") then e4(x) end
end))
table.insert(N2,workspace.ChildRemoved:Connect(M7))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then e4(x) end end
E1.Destroying:Connect(function()
for _,c in ipairs(N2) do c:Disconnect() end
table.clear(z5);table.clear(z6);table.clear(Rb);table.clear(t1);table.clear(A5);table.clear(H4);table.clear(c4)
end)
local function Zb(p,r)
table.insert(G4,{p=D1(p),r=r})
end
local function Te(d0,b0)
if b0<I7 then return end
I7=b0+0.075
table.clear(G4)
if f0.mobs then
for _,m in ipairs(o4:GetChildren()) do
local u0=m:IsA("BasePart") and m or w7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if u0 and (not h or h.Health>0) and math.abs(u0.Position.Y-d0.Y)<20 and v1(u0.Position,d0)<170 then
Zb(u0.Position,f0.gap+1.5)
end
end
end
if f0.red then
for x in pairs(z6) do
if not x.Parent then z6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local ac=math.max(s.X,s.Z)
if ac<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local K4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if K4<=3 then
Zb(x.Position,ac/2+2.5)
end
end
end
end
local function C6(p)
local v=math.huge
for _,h in ipairs(G4) do v=math.min(v,v1(p,h.p)-h.r) end
return v
end
local function f4(a,b)
if #G4==0 then return true end
local v=D1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(G4) do
local t=math.clamp(D1(h.p-a):Dot(v)/d,0,1)
if v1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function l3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and e2(p,f)
end
local function go(h,p,b0)
if not b4 or v1(b4,p)>0.8 or b0-Sb>0.32 then
h:MoveTo(p); Sb=b0; b4=p
end
end
function A0.escape(h,l0,f)
local b0,d0=os.clock(),l0.Position
Te(d0,b0)
if C6(d0)>=0 then return false end
local I1,T1=d0,C6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if l3(p,f) then
local m=math.min(4,C6(p))-r*0.06
if m>T1 and C6(d0:Lerp(p,0.5))>=C6(d0)-0.1 then I1,T1=p,m end
end
end
if T1>1 then break end
end
P0=nil; go(h,I1,b0)
m0(z0,"Né nguy hiểm")
m0(ui.live,"Đang né  ·  "..#G4.." vùng")
return true
end
local b1,u9
local function bc()
b1=nil
L0=nil;Z2=nil;P0=nil;b4=nil;I7=0
table.clear(t1);table.clear(A6);h1=0
end
A0.reset=bc
a0.avoidDuringMove=function(h,r)
if not f0.mobs and not f0.red then return false end
local _,h0=a5(r)
return A0.escape(h,r,h0)
end
function A0.tokenTurn()
if Z2 then Z2=nil end
end
function A0.safe(d0,p)
return not (f0.mobs or f0.red) or f4(d0,p)
end
local g4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function Ue(x,p,d0,I3,b0)
local a=J7[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
J7[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local K4=p.Y-I3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local H2=D1(d0-a.player)
local u2=D1(a.landing-a.player)
local v9=H2:Dot(H2)
if v9>0.0001 and v9<400 then
local u=math.clamp(u2:Dot(H2)/v9,0,1)
if (u2-H2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local Ve=math.clamp(K4/math.max(12,-a.v.Y),0,0.42)
local D6=D1(a.v)*Ve
if D6.Magnitude>9 then D6=D6*(9/D6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+D6,a.v.Y
end
local cc
local function We(f)
local C5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if C5 and a0.questField==C5.field and f==f1[C5.field] then
return true,C5.mode,C5.colors,C5.key
end
return f0.petal,f0.petalMode,f0.petalColors,nil
end
function A0.step(h,r,f,Xe)
local E6,i2,p3,w9=We(f)
if w9~=cc then
L0=nil;Z2=nil;I7=0;cc=w9
end
A0.preferred=nil
if not (f0.mobs or f0.red or E6 or f0.precise or f0.bubble) then
if P0 or L0 then bc() end
return false
end
local d0,b0=r.Position,os.clock()
local x9=u9 or b0
local s6=b1 and b0-u9<0.25 and v1(d0,b1)<20 and b1 or d0
b1,u9=d0,b0
local H2=D1(d0-s6)
local function Ye(p,x)
local c1=math.clamp(((A5[x] or x9)-x9)/math.max(0.001,b0-x9),0,1)
local t=math.clamp(D1(p-s6):Dot(H2)/math.max(0.001,H2:Dot(H2)),c1,1)
return v1(s6+H2*t,p)<1.75
end
local function C4(q,L4,dc)
local x3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local J1=q+L4*x3
if l3(J1,f) and f4(d0,J1) and (not dc or dc(d0,J1)) then return J1 end
x3*=0.5
end
return q
end
if E6 then Qe(b0) else L0=nil;Z2=nil end
if (f0.mobs or f0.red) and A0.escape(h,r,f) then return true end
if not (f0.mobs or f0.red) then table.clear(G4) end
if not f0.precise and not E6 and not f0.bubble then return false end
if h1>0 and b0-Tb>5 then table.clear(A6);h1=0 end
if Z2 and b0-Z2>1.2 then Z2=nil end
local F6,I1,z1,D5=math.huge
local l2,q0=0,nil
local G6,H6=nil,math.huge
local N7,O7=nil,math.huge
local y9=false
local I6={}
for x,k in pairs(z5) do
if not x.Parent then M7(x);continue end
if k=="petal" then
if not E6 or Z2 or x.Transparency>=0.99 then continue end
local p=x.Position
local I3=f and f.pos.Y or d0.Y-3
if p.Y<I3-5 or p.Y>I3+85 or not l3(Vector3.new(p.X,I3,p.Z),f) then continue end
local s4=i2~=1 and p3[tostring(ui.petalColor(x.Color))]
if i2==3 and not s4 then continue end
local b=Oe(x,p,b0)
if L0 and b~=L0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=Ue(x,p,d0,I3,b0)
if not q then continue end
if not l3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local e1=J7[x]
if e1.axis then
local P7=D1(e1.point-d0)
if P7:Dot(e1.axis)<=0 or b0>=e1.deadline then
e1.done=true
continue
end
if e1.refine and b0>e1.started+0.015 then
e1.refine=false
local Q7=D1(q-d0)
if b0-e1.started<0.18 and P7.Magnitude>3.5
and Q7:Dot(e1.axis)>0.7*Q7.Magnitude and f4(d0,q) then
e1.point=q
e1.axis=Q7*(1/math.max(0.001,Q7.Magnitude))
end
end
q=e1.point
end
if v1(d0,q)<=2.2 then
e1.done=true
continue
end
e1.landing,e1.player,e1.sampleTime=q,d0,b0
if L0==b then l2+=1 end
if (t1[x] or 0)>b0 then continue end
if not f4(d0,q) then continue end
local d=v1(d0,q)
local W1=i2==2 and s4==true
if (W1 and not y9) or (W1==y9 and d<F6) then
F6,I1,z1,D5,y9=d,x,k,b,W1
local L4=e1.axis or (D1(q-d0)*(1/d))
q0=C4(q,L4)
end
continue
end
if not f0[k] then continue end
local p=x.Position
if not l3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=v1(d0,p)
if k=="precise" then
if not Wb(x) then
table.insert(I6,p)
continue
end
Xb(x)
if f0.preciseLast and L7[x].index~=3 then
table.insert(I6,p)
continue
end
if A6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>f0.radius and P0~=x and not (h1>0 and h1<3) then continue end
elseif k=="bubble" then
if d>f0.radius then continue end
else continue end
if (t1[x] or 0)>b0 then continue end
if Ye(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
A6[x]=true;h1=f0.preciseLast and 3 or h1%3+1;Tb=b0
end
t1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not f4(d0,p) then continue end
if k=="precise" then
if d<O7 then N7,O7=x,d end
elseif d<H6 then G6,H6=x,d end
end
if L0 then
if l2>0 then L0.empty=nil else L0.empty=L0.empty or b0 end
if (L0.empty and b0-L0.empty>=0.38) or b0-L0.t>12 then
L0=nil;Z2=b0;I1=nil
end
end
if N7 then
I1,z1,D5,q0=N7,"precise",nil,N7.Position
if #I6>0 then
local function R7(a,b)
local X0=D1(b-a)
for _,p in ipairs(I6) do
local u=math.clamp(D1(p-a):Dot(X0)/math.max(0.001,X0:Dot(X0)),0,1)
if u>0 and v1(a+X0*u,p)<3.2 then return false end
end
return true
end
if not R7(d0,q0) then
local X0=D1(q0-d0)
local n3=Vector3.new(-X0.Z,0,X0.X)*(1/math.max(1,X0.Magnitude))
local z9,ec=nil,math.huge
for _,p in ipairs(I6) do
for _,u2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+n3*u2
local B4=v1(d0,q)+v1(q,q0)
if B4<ec and l3(q,f) and f4(d0,q) and f4(q,q0)
and R7(d0,q) and R7(q,q0) then z9,ec=q,B4 end
end
end
if z9 then q0=z9 else P0=nil;b4=nil;return false end
else
q0=C4(q0,D1(q0-d0)*(1/math.max(0.001,O7)),R7)
end
else
q0=C4(q0,D1(q0-d0)*(1/math.max(0.001,O7)))
end
else
if G6 and (not I1 or H6<F6) then
I1,z1,D5,q0,F6=G6,"bubble",nil,C4(G6.Position,D1(G6.Position-d0)*(1/math.max(0.001,H6))),H6
end
if I1 or L0 then
local h4,n,W1=A0.bestToken(r,f,Xe)
if W1 and (not I1 or v1(d0,h4.Position)<=F6) then
A0.preferred={h4,n}
P0=nil;b4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not I1 then
P0=nil
if E6 and (w9 or f0.digBloom) and not L0 and not Z2 and f then
local n1,fc,k2=nil,nil,math.huge
for S7,F2 in pairs(H4) do
local q=Vector3.new(F2.X,d0.Y,F2.Z)
local d=v1(d0,q)
if not S7.Parent or d>f0.radius or d>=k2 or not l3(q,f) or not f4(d0,q) then continue end
local gc=false
for _,b in ipairs(c4) do if b.plant==S7 then gc=true;break end end
if not gc and (t1[S7] or 0)<=b0 then n1,fc,k2=S7,q,d end
end
if n1 then
if A0.tree~=n1 or k2<A0.treeBest-0.6 then
A0.tree,A0.treeBest,A0.treeAt=n1,k2,b0
elseif b0-A0.treeAt>(k2<=4 and 12 or 2) then
t1[n1]=b0+5;A0.tree=nil;return false
end
m0(z0,"Đào cây Petal")
if k2>4 then go(h,fc,b0)
else a0.digBloomOnce(b0) end
return true
end
end
A0.tree=nil;b4=nil
return false
end
if D5 then L0=D5 end
if D5 then
local e1=J7[I1]
if not e1.axis then
local L4=D1(e1.landing-d0)
e1.axis=L4*(1/math.max(0.001,L4.Magnitude))
e1.point=e1.landing
e1.started=b0
e1.refine=e1.v.Magnitude<0.01
e1.deadline=b0+math.clamp(L4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
P0=I1
m0(z0,"Petal • "..math.floor(v1(d0,q0)).." stud")
go(h,q0,b0)
return true
end
local d=v1(d0,I1.Position)
if P0~=I1 or d<C0-0.6 then P0=I1;j1=b0;C0=d
elseif b0-j1>1.15 then t1[I1]=b0+1.2;P0=nil;b4=nil;return false end
m0(z0,g4[z1].." • "..math.floor(d).." stud")
go(h,q0,b0)
return true
end
end
Ne()
do
local U1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local h0,q0,V0,y1,y0,A9=nil,nil,nil,0,0,0
local function S1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function A0.stopPatrol()
q0=nil
end
function A0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if h0~=f then h0,q0,y1=f,nil,0 end
local m1=math.clamp(h.WalkSpeed*0.13,4,12)
if q0 then
if S1(V0,p)>1 then V0,y0=p,b0 end
if S1(p,q0)>m1 and b0-y0<0.65 and A0.safe(p,q0) then
if b0-A9>0.45 then h:MoveTo(q0);A9=b0 end
return
end
q0=nil
end
for _,n6 in ipairs({0.29,0.15}) do
for _=1,#U1 do
y1=y1%#U1+1
local u2=U1[y1]
local q=Vector3.new(f.pos.X+u2[1]*f.sizeX*n6,p.Y,f.pos.Z+u2[2]*f.sizeZ*n6)
if S1(p,q)>m1+1 and e2(q,f) and A0.safe(p,q) then
q0,V0,y0,A9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function T7(s0,i1,Ze)
if H7 then Me() end
local b0,d0=os.clock(),s0.Position
local C0,hc,W1,S1=nil,nil,false,math.huge
for N0 in pairs(x5) do
if not N0.Parent then x5[N0]=nil;continue end
if N0==Ze or not Z3.allowed(N0,b0) then continue end
local p=N0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if W1 and d>=S1 then continue end
local id=c9(N0)
local B9=id~=nil and R5[id]==true
if (W1 and not B9) or (W1==B9 and d>=S1) then continue end
if e2(p,i1) and A0.safe(d0,p) then
C0,hc,W1,S1=N0,id,B9,d
end
end
if C0 then return C0,k7[hc] or (W1 and "⭐" or "🍯"),W1 end
return nil,nil,false
end
A0.bestToken=T7
local function af()
local C9={}
local function M4(v) return Vector3.new(v.X,0,v.Z) end
local function bf(p,G0,c0)
local D9=G0.Y-p.Y
local E9=M4(G0-p).Magnitude
if E9<45 or E9>1100 then return nil end
if D9<=-32 then return "Glide" end
if c0=="Hive" or D9<24 then return nil end
local ic=workspace:FindFirstChild("Toys")
if not ic then return nil end
local C0,X3,T1=nil,nil,math.huge
for _,h3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local m2=ic:FindFirstChild(h3)
local B0=m2 and m2:FindFirstChild("Platform")
if not B0 or not B0:IsA("BasePart") then continue end
local H2=M4(B0.Position-p).Magnitude
local u6=B0.Position.Y-p.Y
if u6>22 or u6< -32 or H2>330 then continue end
local cf=M4(G0-B0.Position).Magnitude
local F9=H2+math.abs(u6)*2+cf*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and h3=="Red Cannon" then F9-=80 end
if F9<T1 and (H2<E9 or D9>70) then
C0,X3,T1=h3,B0,F9
end
end
return C0,X3
end
local function m9(h,r,B0,i0)
local function G9() return not B0.Parent or i0() end
if not F1(h,r,B0.Position,G9,3,false) or G9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not G9() and M4(B0.Position-r.Position).Magnitude<6 and math.abs(B0.Position.Y-r.Position.Y)<7
end
local function df(h,r,G0,c0,J6,i0)
local c1=os.clock()
local A4=r.Position
local E2,E5=false,false
local H3
if J6 then w5() else h:Move(M4(G0-A4).Unit,false);h.Jump=true end
while not i0() and os.clock()-c1<32 do
local F5=os.clock()-c1
local p,v=r.Position,r.AssemblyLinearVelocity
local S0=M4(G0-p)
local K6=h.FloorMaterial==Enum.Material.Air
if K6 and (not J6 or p.Y-A4.Y>7 or v.Y>30) then E2=true end
if not E2 and F5>(J6 and 2.4 or 0.9) then break end
if E2 and not K6 then
H3=H3 or os.clock()
if os.clock()-H3>0.12 then break end
else H3=nil end
if E2 and K6 then
local K4=p.Y-G0.Y
local jc=M4(v)
local ef=v.Y< -1
local ff=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,K4)))/workspace.Gravity
local gf=(S0-jc*ff).Magnitude
local hf=J6 and K4>0 and gf<27 and S0.Magnitude>12
if not E5 and ef and K4>6 and not hf and not v2:GetFocusedTextBox() then
E5=true
x2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
x2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
m0(z0,"Dù • "..c0)
end
if E5 or not J6 then
local D4=S0-jc*0.14
h:Move(D4.Magnitude>2 and D4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return E2
end
function a0.airTravel(h,r,G0,c0,M2)
if not f0.air or os.clock()<(C9[c0] or 0) then return end
local function i0()
return not a0.scriptEnabled or not f0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or j0.Character~=r.Parent or M2()
end
if i0() or v2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local i2,B0=bf(r.Position,G0,c0)
if not i2 then return end
C9[c0]=os.clock()+25
local ok,kc=pcall(function()
m0(z0,B0 and ("Đến "..i2) or ("Bay về "..c0))
if B0 and not m9(h,r,B0,i0) then return false end
if i0() or v2:GetFocusedTextBox() then return false end
return df(h,r,G0,c0,B0~=nil,i0)
end)
C9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",kc) end
if not i0() and (not ok or not kc) then z0.Text="Chuyển sang đường bộ" end
end
end
af()
local function lc(G0)
local D0=workspace:FindFirstChild("Balloons")
local Y0=D0 and D0:FindFirstChild("HiveBalloons")
if not Y0 then return nil end
local H9,L6=0,false
for _,b in ipairs(Y0:GetChildren()) do
local l0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not l0 then L6=true; continue end
local S0=l0.Position-G0
if math.abs(S0.X)>14 or math.abs(S0.Z)>28 then continue end
local n0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
n0=n0:FindFirstChild(c0)
if not n0 then return nil end
end
local L1=n0.Text:gsub("<.->",""):match("^[^/]+") or ""
local U7=L1:match("[%d%.,]+")
if not U7 then return nil end
local O2=tonumber((U7:gsub("%D","")))
if not O2 then return nil end
H9+=O2
end
if L6 and H9==0 then return nil end
return H9
end
local function jf(N4,J2,O2,b0,q3)
if N4>0 then return false,nil end
if not J2 then return true,nil end
if O2~=0 then return false,nil end
q3=q3 or b0
return b0-q3>=3,q3
end
local function I9()
local pg=j0:FindFirstChildOfClass("PlayerGui")
local n2=pg and pg:FindFirstChild("ScreenGui")
local K1=n2 and n2:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox")
if not r1 or not K1.Visible then return nil end
local H0=r1.Text:lower()
if H0:find("stop making honey",1,true) then return "running" end
if H0:find("make honey",1,true) then return "start" end
end
local P2 = false
do
local mc=game:GetService("ReplicatedStorage")
local O4,V7,G2,J9,K9
local function nc(c0)
local K0=mc:FindFirstChild(c0) or mc:FindFirstChild(c0,true)
if not K0 or not K0:IsA("ModuleScript") then return end
local ok,oc=pcall(require,K0)
if ok and type(oc)=="table" then return oc end
end
local function G5(K0,M6,k0)
if not K0 or type(K0[M6])~="function" then return end
local ok,v
if k0==nil then ok,v=pcall(K0[M6]) else ok,v=pcall(K0[M6],k0) end
if ok and type(v)=="table" then return v end
if k0==nil then ok,v=pcall(K0[M6],K0) else ok,v=pcall(K0[M6],K0,k0) end
if ok and type(v)=="table" then return v end
end
local function pc()
local E0=workspace:FindFirstChild("OsTime")
local n=E0 and tonumber(E0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function kf()
local b0=os.clock()
if not J9 or b0-J9>15 then
J9=b0
O4=O4 or nc("ClientStatCache")
end
if f0.followBoost and not V7 and (not K9 or b0-K9>15) then
K9=b0
V7=nc("BuffTileModule")
end
local w1=G5(O4,"Get") or (O4 and O4.ToyTimes and O4) or {}
local H1=w1.ToyTimes
if type(H1)~="table" then H1=G5(O4,"Get","ToyTimes") end
if type(H1)=="table" and H1.ToyTimes then H1=H1.ToyTimes end
if type(H1)=="table" and not H1.CoreStats and not H1.Eggs then G2=H1 else G2=nil end
return w1
end
local function W7(e)
if not e.pad then return end
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if not l0 or (l0.Position-e.pad.Position).Magnitude>6 then return end
local n2=pg:FindFirstChild("ScreenGui")
local K1=n2 and n2:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox")
if not r1 or not K1.Visible then return end
local H0=r1.Text:lower():gsub("<[^>]+>","")
local c0=e.name:lower()
if not H0:find(c0,1,true) or H0:find("ticket") or H0:find("cost") or H0:find("buy") then return end
if c0=="field booster" and (H0:find("blue") or H0:find("red")) then return end
local h,m,s=H0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=H0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local lf,mf,nf=H0:match("(%d+)%s*h"),H0:match("(%d+)%s*m"),H0:match("(%d+)%s*s")
local r3=(tonumber(lf) or 0)*3600+(tonumber(mf) or 0)*60+(tonumber(nf) or 0)
if r3>0 then return r3 end
if H0:find("%d") or H0:find("wait") or H0:find("cooldown") or H0:find("require") then return end
if H0:find("use "..c0,1,true) or H0:find("use the "..c0,1,true) then return 0 end
end
local function of(x0,b0)
local V1=W7(x0)
if V1 and V1<=3600 then
x0.wealthUntil=b0+V1
elseif not x0.wealthUntil then
x0.wealthUntil=b0+math.max(0,3600-time())
end
local y0=G2 and G2[x0.name]
if type(y0)=="table" then y0=y0.LastUse or y0.Time or y0.LastUsed end
y0=tonumber(y0)
if y0 and y0>1e12 then y0=y0/1000 end
if y0 and y0>b0-3600 and y0<=b0 and y0>(x0.wealthStamp or 0) then
x0.wealthStamp=y0
if not V1 then x0.wealthUntil=math.max(x0.wealthUntil,y0+3600) end
end
return math.clamp(math.ceil(x0.wealthUntil-b0),0,3600)
end
local function P7(x0,m2,b0)
if x0.name=="Wealth Clock" then return of(x0,b0) end
if not m2 or m2:FindFirstChild("CostType") or m2:FindFirstChild("CostAmount") then return end
local qc=m2:FindFirstChild("Cooldown")
local X7=qc and tonumber(qc.Value)
if not X7 or X7<=0 then return end
local V1=W7(x0)
if V1 and V1>0 and V1<=X7+1 then x0.observedUntil=b0+V1 end
if x0.observedUntil and x0.observedUntil>b0 then return math.ceil(x0.observedUntil-b0) end
local y0=G2 and G2[x0.name]
if y0==nil then
local Y0=j0:FindFirstChild("ToyTimes")
local v=Y0 and Y0:FindFirstChild(x0.name)
if v then y0=v.Value elseif G2 then return 0
elseif x0.knownUntil and x0.knownUntil>b0 then return math.ceil(x0.knownUntil-b0)
elseif V1==0 then return 0 else return end
end
if type(y0)=="table" then y0=y0.LastUse or y0.Time or y0.LastUsed end
y0=tonumber(y0)
if not y0 then return end
if y0==0 then return 0 end
if y0>1e12 then y0=y0/1000 end
if y0<1000000000 or y0>b0+10 then return end
x0.knownUntil=X7+y0
return math.max(0,math.ceil(x0.knownUntil-b0))
end
local function rc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function Y7(t,b0)
if type(t)~="table" then return end
local J1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local c1=tonumber(t.TimerStart or t.StartTime or t.Start)
local r3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not J1 and c1 and r3 then J1=c1+r3 end
if J1 and J1>b0 and J1<b0+86400 then return J1 end
if c1 and r3 and c1>0 and c1<1000000000 and r3>0 and r3<=86400 then
local Z7=workspace:FindFirstChild("ServerTime")
local t0=Z7 and tonumber(Z7.Value)
if t0 and t0>=c1 and t0<c1+r3 then return b0+c1+r3-t0 end
end
end
local function pf(w1,b0)
local C1={}
for c0 in pairs(f1) do
local n0=c0.." Boost"
local p0=type(w1.FieldBoosts)=="table" and w1.FieldBoosts[c0]
local a8=w1.ActiveBuffs or w1.Buffs
local J1=Y7(p0,b0) or Y7(type(a8)=="table" and a8[n0],b0)
if not J1 and V7 then
local a3=G5(V7,"GetBuffTile",n0)
J1=Y7(a3,b0) or Y7(a3 and a3.Timer,b0)
end
if J1 then C1[c0]=J1 end
end
return C1
end
local s3={}
local function D3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(kf)
if ok then a0.machineStats=p0 else G2=nil end
a0.readingStats=false
end)
end
local w1=a0.machineStats or {}
local b0=pc()
local Y0=workspace:FindFirstChild("Toys")
local l5=false
for _,x0 in ipairs(ui.stations) do
local m2=Y0 and Y0:FindFirstChild(x0.name)
local B0=m2 and m2:FindFirstChild("Platform")
x0.pad=B0 and B0:IsA("BasePart") and B0 or nil
local cd=m2 and m2:FindFirstChild("Cooldown")
x0.free=m2 and (x0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not m2:FindFirstChild("CostType") and not m2:FindFirstChild("CostAmount")
x0.left=P7(x0,m2,b0)
x0.sample=os.clock()
l5=l5 or x0.left~=nil
local r0=rc(x0.left)
if not x0.pad and x0.name~="Wealth Clock" then r0="Thiếu máy"
elseif x0.pad and not x0.free then r0="Bỏ qua"
elseif (x0.left or 0)==0 and (x0.retry or 0)>os.clock() then r0="Thử lại sau"
elseif x0.left==nil then r0=a0.usingStation==x0 and "Đang kiểm tra" or "Cần đến máy" end
m0(x0.clock,r0)
x0.clock.TextColor3=r0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if f0.followBoost then
local ok,a8=pcall(pf,w1,b0)
if ok then s3=a8 end
end
if a0.boost and (not f0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=M1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..rc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not l5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not f0.autoBooster and not f0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function o1(H0)
a0.note=H0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=H0
end
local function J2()
local n2=pg:FindFirstChild("ScreenGui")
local K1=n2 and n2:FindFirstChild("ActivateButton")
if K1 and K1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if f0[e.key] and f0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if J2() then
local ok,Q2=pcall(D3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
o1("Không đọc được cooldown")
if not a0.stationError then warn(Q2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local L9=0
local function sc(e)
return f0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not v2:GetFocusedTextBox() and W7(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function tc(e)
if not sc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return f0[e.master] and not (e.booster and a0.boost and f0.followBoost)
end
local function M9()
local u1=a0.oneShot
if not u1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
o1("Use All • Đã xác nhận "..u1.ok.."/"..u1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then M9();return end
if a0.usingStation then o1("Đang sử dụng máy, hãy đợi hoàn tất");return end
D3()
local u1={pending={},total=0,ok=0}
local U0=0
for _,e in ipairs(ui.stations) do
if f0[e.key] then U0+=1 end
if sc(e) then u1.pending[e]=true;u1.total+=1 end
end
if u1.total==0 then
o1(U0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=u1
ui.once.Text="Dừng Use All"
L9=0
end)
local function k2(r)
if P2 or a0.usingStation or os.clock()<L9 then return end
if j2 and a0.autoFarm then return end
if not a0.autoFarm and I9()=="running" then return end
local C0,S1=nil,math.huge
for _,e in ipairs(ui.stations) do
if tc(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<S1 then C0,S1=e,d end
end
end
if not C0 and a0.oneShot then M9() end
return C0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return k2(r)~=nil
end
local function Z1(e)
if v2:GetFocusedTextBox() then return false end
return W7(e)==0
end
function a0.visitStation(h,r)
local e=k2(r)
if not e then return false end
local B0,D2,d5=e.pad,x1,M1[1]
local N9=false
local u1=a0.oneShot
local function b8()
return D2~=x1 or not a0.scriptEnabled or P2 or (j2 and a0.autoFarm)
or a0.oneShot~=u1 or (not u1 and not f0[e.master])
or not f0[e.key] or not B0.Parent or not r.Parent or j0.Character~=r.Parent or h.Health<=0
or d5~=M1[1] or B0.Parent:FindFirstChild("CostType")~=nil or B0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function qf()
if b8() or not tc(e) or e.pad~=B0 or not Z1(e) then return end
local J3=s3
local uc=os.clock()
w5()
repeat
task.wait(0.2)
if b8() then return end
if e.left and e.left>0 and e.sample>uc then
N9=true
if e.booster and f0.followBoost then
for c0,J1 in pairs(s3) do
if J1>(J3[c0] or 0)+1 then
a0.boost={name=c0,expires=J1,base=d5,untilTime=os.clock()+J1-pc()}
o1("Buff • "..c0)
return true
end
end
else
o1("Đã dùng "..e.short)
return true
end
end
until os.clock()-uc>5
if N9 then
o1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,w2=pcall(qf)
a0.usingStation=nil
if u1 and u1==a0.oneShot then
u1.pending[e]=nil
if ok and w2 then u1.ok+=1 end
if not next(u1.pending) then M9() end
end
L9=os.clock()+1
if not ok then warn("BeeField station",w2) end
if (not ok or not w2) and (not u1 or u1==a0.oneShot or not next(u1.pending)) then
if not b8() or N9 or (u1 and not next(u1.pending)) then e.retry=os.clock()+45 end
if not b8() then o1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local O9 = false
local function c8()
A0.stopPatrol()
a0.autoFarm = not a0.autoFarm
x1+=1
A0.reset()
if not a0.autoFarm then
local h=j0.Character and j0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
m0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
O9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
qe(a0.autoFarm)
end
local function rf()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function F0(k1,x,y,w,h)
local f=Instance.new("Frame",k1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];I0(f,7)
return f
end
local function n0(k1,x,y,w,h,A1,H0,h3)
local l=Instance.new("TextLabel",k1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=h3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=A1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=H0
return l
end
local o0=F0(K2,253,231,237,32)
n0(o0,8,0,82,32,12,"Auto Quest")
local C3=g1(o0,u(139,3),u(94,26),"Danh sách ›")
C3.TextSize=12;C3.BackgroundColor3=e0[3];I0(C3,5)
local K3=F0(K2,510,-65,338,335)
a0.shade(K3,4,1,90)
K3.Visible=false
local O0=n0(K3,14,4,275,32,15,"Danh sách quest")
local X2=g1(K3,u(302,6),u(28,26),"×")
X2.TextSize=18;I0(X2,5)
local function vc(on)
K3.Visible=on
C3.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
C3.Activated:Connect(function() vc(not K3.Visible) end)
X2.Activated:Connect(function() vc(false) end)
local o1=n0(K3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local i4=Instance.new("ScrollingFrame",K3)
i4.Position=u(10,40);i4.Size=u(318,263);i4.BackgroundTransparency=1
i4.BorderSizePixel=0;i4.ScrollBarThickness=4;i4.CanvasSize=u(0,0)
local w1=F0(K2,253,99,237,127)
z0.Parent=w1
z0.Position=u(4,2);z0.Size=u(229,19)
z0.TextSize=11;z0.TextTruncate=Enum.TextTruncate.AtEnd
z0.BackgroundTransparency=1
local X0=F0(w1,124,25,1,96);X0.BackgroundColor3=e0[5]
local sf=e0[6]
local P9=c(255,208,83)
local tf=F0(w1,126,22,108,103)
tf.BackgroundColor3=e0[1]
local function d8(x,y,w,k0,wc)
n0(w1,x,y,w,11,10,k0,wc==P9 and P9 or (x>=126 and e0[6] or sf))
return n0(w1,x,y+11,w,14,11,"—",wc)
end
local s4=d8(7,24,114,"Field đã chọn")
local uf=d8(7,51,114,"Field đang farm",e0[2])
local P0=d8(7,78,114,"Quest đang làm")
local H5=n0(w1,7,112,115,13,10,"P/s —  H/s —",e0[2])
H5.RichText=true
H5.BackgroundTransparency=0
H5.BackgroundColor3=e0[1]
H5.TextXAlignment=Enum.TextXAlignment.Center
I0(H5,4)
P0.Size=u(114,22);P0.TextWrapped=true;P0.TextYAlignment=Enum.TextYAlignment.Top
local N6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
N6[i]=d8(131,24+(i-1)*25,104,k,i%2==0 and P9 or e0[2])
end
local Y2,U0,t1,b3={},{},{},{}
a0.questChoices=U0
local I5={"Polar Bear","Bucko Bee","Riley Bee"}
local U2={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function e8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function Q9(v0)
local m3={}
local function e4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=e8(x.Text)
if t~="" then table.insert(m3,t) end
end
end
e4(v0)
for _,x in ipairs(v0:GetDescendants()) do e4(x) end
return m3
end
local function n2() return pg:FindFirstChild("ScreenGui") end
local function O6(q)
return q.npc~=nil and table.find(I5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local f8,g8,R9
local h8,P4={},{}
local function S9() R9=true end
local function xc()
for _,z4 in ipairs(h8) do z4:Disconnect() end
table.clear(h8)
for _,z4 in pairs(P4) do z4:Disconnect() end
table.clear(P4)
end
local function B5(v)
S9()
if not P4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
P4[v]=v:GetPropertyChangedSignal("Text"):Connect(S9)
end
end
local function vf(v)
S9()
if P4[v] then P4[v]:Disconnect();P4[v]=nil end
end
E1.Destroying:Connect(xc)
local function i8()
local l0=n2()
if g8 and f8 and l0 and f8:IsDescendantOf(l0) and not R9 then return g8 end
local yc=l0 and l0:FindFirstChild("Menus")
local T9=yc and yc:FindFirstChild("Quests",true)
local Q4=T9 and (T9:FindFirstChild("Content",true) or T9)
local C1={}
local zc=Q4~=f8
if zc then
xc()
f8=Q4
g8=nil
if Q4 then
h8[1]=Q4.DescendantAdded:Connect(B5)
h8[2]=Q4.DescendantRemoving:Connect(vf)
end
end
if not Q4 then return C1 end
local U9=Q4:GetDescendants()
if zc then for _,v in ipairs(U9) do B5(v) end end
local t3={}
for _,o2 in ipairs(U9) do
if o2.Name~="TitleBar" and not (o2.Name=="Title" and not o2.Parent:FindFirstChild("TitleBar") and o2.Parent.Name~="TitleBar") then continue end
local F0=o2.Parent
local c0=""
for _,s in ipairs(Q9(o2)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or C1[c0] then continue end
local q={name=c0,tasks={}}
if o2:IsA("GuiObject") then
table.insert(t3,{y=o2.AbsolutePosition.Y,q=q})
end
for _,M0 in ipairs(I5) do if c0:find(M0,1,true) then q.npc=M0 end end
if not q.npc then
local V9=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local Y0=V9 and workspace:FindFirstChild("NPCs")
if Y0 and Y0:FindFirstChild(V9) then q.npc=V9 end
end
local w1=a0.machineStats
local L0=w1 and type(w1.Quests)=="table" and w1.Quests.Active
if type(L0)=="table" then
for k0,j4 in pairs(L0) do
if type(j4)=="table" and (k0==c0 or j4.Name==c0 or j4.Title==c0) then
for _,M0 in ipairs(I5) do
if j4.NPC==M0 or j4.Giver==M0 then q.npc=M0 end
end
end
end
end
local V1,Ac=0,0
local W9={}
for _,x in ipairs(F0:GetDescendants()) do
if x==o2 or x:IsDescendantOf(o2) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=e8(x.Text):lower():gsub(",","")
if t=="" then continue end
local W0=x.Parent
if W0~=F0 and not W9[W0] then
local j8=table.concat(Q9(W0)," "):lower():gsub(",","")
local _,n=j8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not j8:find("complete!",1,true)) or (n==0 and j8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=j8;W9[W0]=true
end
elseif W9[W0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local w2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,M0 in ipairs(I5) do
if t:find(M0:lower(),1,true) then q.npc=M0;q.ready=true end
end
end
if a or w2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
V1+=1
if w2 then Ac+=1;continue end
local X0=t
if a and not t:find("%a") and x.Parent~=F0 then X0=table.concat(Q9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,X0)
end
end
q.ready=q.ready or (V1>0 and V1==Ac) or c0:lower():find("complete!",1,true)~=nil
C1[c0]=q
end
table.sort(t3,function(a,b)return a.y<b.y end)
if #t3>0 and (#t3==1 or t3[1].y<t3[#t3].y) then
local k4={}
for _,x in ipairs(U9) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=e8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#t3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if t3[m].y<=y then lo=m else hi=m-1 end
end
local p1=t3[lo]
if y<=p1.y or t==p1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,M0 in ipairs(I5) do
if t:find(M0:lower(),1,true) and (not p1.q.npc or p1.q.npc==M0) then
p1.q.npc=M0;p1.q.handIn=true;p1.q.ready=true
end
end
end
local Bc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Bc or t:match("^%d+%s*/") or t=="complete!" then
k4[p1]=k4[p1] or {}
table.insert(k4[p1],{y=y,t=t,action=Bc})
end
end
for p1,Y2 in pairs(k4) do
table.sort(Y2,function(a,b)return a.y<b.y end)
local P6={}
local Cc,L6=0,0
local V1={}
for _,W0 in ipairs(Y2) do
local t=W0.t
if not W0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local C0=24
local T5=""
for _,X9 in ipairs(Y2) do
local d=math.abs(X9.y-W0.y)
if not X9.action and d<C0 then C0=d;T5=" "..X9.t end
end
t=t..T5
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Cc+=1;continue end
if not a then L6+=1 end
if a and not V1[t] then V1[t]=true;table.insert(P6,t) end
end
if p1.q.handIn then table.clear(p1.q.tasks);p1.q.ready=true
elseif #P6==0 and Cc>0 and L6==0 and #p1.q.tasks==0 then
p1.q.ready=true
elseif #P6>0 then
p1.q.ready=false
for _,X0 in ipairs(p1.q.tasks) do
if not V1[X0] and not X0:match("^%d+%s*/") and not X0:find("complete!",1,true) and not X0:match("^collect ") and not X0:match("^defeat ") then
table.insert(P6,X0)
end
end
p1.q.tasks=P6
end
end
end
g8,R9=C1,false
return C1
end
local function Z7(sp)
local k8=sp:FindFirstChild("TimerGui",true)
local n0=k8 and k8:FindFirstChild("TimerLabel",true)
if k8 and k8.Enabled and n0 and n0.Visible then
local t=e8(n0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local w1=a0.machineStats
local H1=w1 and w1.MonsterTimes
local V0=type(H1)=="table" and tonumber(H1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if V0 and cd and V0>1e9 then return math.max(0,math.ceil(V0+cd.Value-workspace:GetServerTimeNow())) end
end
local Y9,l8,Z9={},{},{}
local P1
local function aa(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local wf={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function xf(c3)
local I4=false
local function Dc(E0)
return E0~=nil and (E0==j0 or E0==j0.Character or E0==j0.Name
or tonumber(E0)==j0.UserId or (typeof(E0)=="Instance" and j0.Character and E0:IsDescendantOf(j0.Character)))
end
for _,k0 in ipairs(wf) do
local J4=c3:FindFirstChild(k0)
if J4 and J4:IsA("ValueBase") then
if not Dc(J4.Value) then return false end
I4=true
end
local v=c3:GetAttribute(k0)
if v~=nil then
if not Dc(v) then return false end
I4=true
end
end
return I4
end
local function yf(D0)
local b0=os.clock()
local ba={}
for c0,q in pairs(D0) do
if not U0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then ba[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local R2,u3={},{}
local function Ec(c0,h0,l2)
if not h0 or not l2 then return end
if l2==0 then
R2[c0]=R2[c0] or {};R2[c0][h0]=true
else u3[c0]=math.min(u3[c0] or math.huge,l2) end
end
local Y0=workspace:FindFirstChild("MonsterSpawners")
local m8
for id,h0 in pairs(U2) do
local z1=aa(id)
local sp=Y0 and Y0:FindFirstChild(id)
local l2=sp and Z7(sp)
if l2 and l2>0 then
Y9[id]=b0+l2
l8[id]=nil
elseif Y9[id] then
l2=math.max(0,math.ceil(Y9[id]-b0))
end
if l2 and l2>0 then Ec(z1,h0,l2) end
if not ba[z1] then l8[id]=nil;continue end
if (l2 and l2>0) or l8[id] or (Z9[id] or 0)>b0 or (t1[h0] or 0)>b0 then continue end
if P1 and P1.id==id then
if b0-P1.start>75 then Z9[id]=b0+90 else m8=P1 end
elseif not m8 and f1[h0] then
m8={id=id,field=h0,start=b0}
end
end
P1=m8
if P1 then P1.quest=ba[aa(P1.id)] end
for _,c3 in ipairs(o4:GetChildren()) do
local u0=w7(c3)
if u0 and xf(c3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if c3.Name:lower():find(c0,1,true) then
local h0=a5(u0)
Ec(c0,h0,0)
end
end
end
end
if P1 and R2[aa(P1.id)] then P1=nil end
return R2,u3
end
function a0.checkSpawn(h,r,h0)
if not a0.autoQuest or not P1 or P1.field~=h0 then return false end
local p=P1
local Y0=workspace:FindFirstChild("MonsterSpawners")
local sp=Y0 and Y0:FindFirstChild(p.id)
local q0=f1[h0].pos
if sp then
local u0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if u0 then q0=u0.Position end
end
local Fc=q0-r.Position
local d=Vector3.new(Fc.X,0,Fc.Z).Magnitude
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
if sp then l8[p.id]=true else Z9[p.id]=os.clock()+90 end
P1=nil
end
end
return true
end
local zf={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function Gc(t)
local h0
for f in pairs(f1) do
if t:find(f:lower(),1,true) and (not h0 or #f>#h0) then h0=f end
end
return h0
end
local function Af(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local h0=Gc(t)
if h0 then
local i,j=t:find(h0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local p3={}
for Bf in t:gmatch("%a+") do
local id=zf[Bf]
if id then p3[tostring(id)]=true end
end
return h0 or M1[1] or "Sunflower Field",p3
end
local function Hc(D0,R2,u3,b0)
local Q6={}
local ca,j1={},{}
local n8,o3={},nil
local da=false
local d3,m1
local function ea(h0,t,fa)
if not h0 or not f1[h0] or (t1[h0] or 0)>b0 then return end
ca[h0]=(ca[h0] or 0)+fa
j1[h0]=j1[h0] or {}
table.insert(j1[h0],t)
if not n8[h0] or fa>n8[h0].weight then n8[h0]={name=o3,weight=fa} end
end
for c0,q in pairs(D0) do
if not U0[c0] then continue end
o3=c0
if q.ready and q.npc and (t1[q.npc] or 0)<=b0 then m1=m1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,z1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(z1,1,true) and not (z1=="rhino beetle" and t:find("rhino")) then continue end
for h0 in pairs(R2[z1] or {}) do ea(h0,t,3) end
if u3[z1] and (not d3 or u3[z1]<d3.time) then d3={name=z1,time=u3[z1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local h0,p3=Af(t)
if h0 then
Q6[h0]=Q6[h0] or {}
for k in pairs(p3) do Q6[h0][k]=true end
ea(h0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local h0=Gc(t)
if not h0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then h0="Rose Field"
elseif t:find("blue pollen") then h0="Pine Tree Forest"
elseif t:find("white pollen") then h0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then da=c0 end
end
ea(h0,t,1)
end
end
end
local C0,T1=nil,0
for h0,n in pairs(ca) do
if n>T1 or (n==T1 and h0==a0.questField) then C0,T1=h0,n end
end
a0.questPetals=nil
if C0 and Q6[C0] then
local p3=Q6[C0]
local k0=C0
for i=1,11 do if p3[tostring(i)] then k0..=":"..i end end
a0.questPetals={field=C0,colors=p3,key=k0,mode=next(p3) and 3 or 1}
end
if C0 then table.sort(j1[C0]) elseif da then return M1[1],"general",m1,d3,da end
return C0,C0 and table.concat(j1[C0],"|"),m1,d3,C0 and n8[C0].name
end
local function Ic(D0)
for c0,q in pairs(D0) do
local a2=q.npc and b3[q.npc]
if not a2 or not O6(q) then continue end
if os.clock()>a2.expires then b3[q.npc]=nil;continue end
if (not D0[a2.old] and not a2.before[c0]) or (c0==a2.old and a2.removed and not q.ready) then
U0[a2.old]=nil;U0[c0]=true;b3[q.npc]=nil
end
end
end
local function Cf(D0)
for _,M0 in ipairs(I5) do
local Jc=M0..":"
local R6
for c0,q in pairs(D0) do
if q.npc==M0 and O6(q) then
if R6 then R6=nil;break end
R6=c0
end
end
if R6 then
local g2={}
for c0,on in pairs(U0) do
if on and not D0[c0] and c0:sub(1,#Jc)==Jc then table.insert(g2,c0) end
end
if #g2>0 then
for _,c0 in ipairs(g2) do U0[c0]=nil end
U0[R6]=true
b3[M0]=nil
end
end
end
end
local s3,m1,y0,q3={},nil,nil,0
local S6,ga,Kc
local function D3()
if a0.talking then return end
local D0=i8()
s3=D0
a0.plannedQuest=nil
a0.questPetals=nil
Ic(D0)
Cf(D0)
local h1=0
for c0 in pairs(D0) do if U0[c0] then h1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and K3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Kc~=D0 or not S6 then
Kc=D0
local g4={}
for c0 in pairs(D0) do table.insert(g4,c0) end
table.sort(g4,function(a,b)
if (U0[a]==true)~=(U0[b]==true) then return U0[a]==true end
return a<b
end)
local k0=tostring(h1).."|"..table.concat(g4,"\n")
if S6~=k0 then
for c0,b in pairs(Y2) do if not D0[c0] then b:Destroy();Y2[c0]=nil end end
for i,c0 in ipairs(g4) do
local b=Y2[c0]
if not b then
b=g1(i4,u(0,0),u(310,34),"")
Y2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;I0(b,5)
b.Activated:Connect(function()
U0[c0]=not U0[c0] or nil
S6=nil
if not U0[c0] and s3[c0] and O6(s3[c0]) then b3[s3[c0].npc]=nil end
a0.questField=nil;m1=nil;y0=nil;table.clear(t1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=U0[c0] and e0[3] or e0[4]
b.Text=(U0[c0] and "  ✓  " or "  ○  ")..c0
end
O0.Text="Danh sách quest  ·  "..h1.."/"..#g4
i4.CanvasSize=u(0,#g4*38)
S6=k0
end
end
end
if not a0.autoQuest or not a0.autoFarm or h1==0 then
m1=nil;a0.questField=nil;y0=nil
m0(o1,not next(D0) and "Mở Quests trong game để đồng bộ" or h1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if P2 or j2 or a0.talking then
if P2 or j2 then o1.Text="Đợi nộp phấn và Balloon" end
q3=os.clock();return
end
if ga and ga(D0) then return end
for c0,q in pairs(D0) do
if U0[c0] and q.ready and q.npc and (t1[q.npc] or 0)<=os.clock() then
if not m1 then x1+=1;A0.stopPatrol() end
m1=q;a0.questField=nil;y0=nil
m0(o1,"Chờ tới NPC • "..q.npc)
return
end
end
local R2,u3=yf(D0)
if P1 then
a0.questField=P1.field;m1=nil;y0=nil
a0.plannedQuest=P1.quest
m0(o1,"Dò • "..P1.id)
return
end
local b0=os.clock()
local h0,T6,M0,d3,Lc=Hc(D0,R2,u3,b0)
if h0 and (T6~=y0 or h0~=a0.questField) then y0=T6;q3=b0 end
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if h0 and (not l0 or not f1[h0] or not e2(l0.Position,f1[h0])) then q3=b0 end
if h0 and T6~="general" and b0-q3>90 then
t1[h0]=b0+120
h0,T6,M0,d3,Lc=Hc(D0,R2,u3,b0)
y0=T6;q3=b0
end
a0.questField=h0;m1=M0
a0.plannedQuest=h0 and Lc or nil
local Mc=M1[1] or "Chọn field dự phòng"
m0(o1,M0 and ("Trả • "..M0.npc) or (h0 and ("Quest → "..h0) or ("Dự phòng • "..Mc)))
if d3 and not M0 and not h0 then o1.Text=string.format("%s %d:%02d · %s",d3.name,math.floor(d3.time/60),d3.time%60,h0 or Mc) end
end
local v=Vector3.new
local ha={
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
local function Df(U1,p)
local a1,v1=1,math.huge
for i=2,#U1 do
local a=U1[i-1]
local d=U1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local Nc=p-(a+d*t)
local T1=Nc.Magnitude+math.abs(Nc.Y)
if T1<v1 then v1=T1;a1=i end
end
return a1,v1
end
local function Ef(h,r,q0,i0)
local Ff=os.clock()+6
local Oc=0
local Pc=-math.huge
while not i0() and os.clock()<Ff do
local p=r.Position
if math.abs(p.X-q0.X)>6 then return false end
local H3=h.FloorMaterial~=Enum.Material.Air
if p.Y>=q0.Y-1 and math.abs(p.Z-q0.Z)<4 then return true end
h:MoveTo(q0)
if H3 and p.Y<q0.Y-1 and os.clock()>Oc and p.Y>Pc+1 then
Pc=p.Y;Oc=os.clock()+0.5;h.Jump=true
end
T2.PreSimulation:Wait()
end
return false
end
local function Qc(q,h,r,i0,C1)
local U1=ha[q.npc]
if not U1 then return true end
local a1,u2=Df(U1,r.Position)
if not C1 and (u2>13 or a1==2 and (r.Position-U1[1]).Magnitude<14) then
m0(z0,"Đến cửa • "..q.npc)
if not F1(h,r,U1[1],i0,3,false) then return false end
a1=2
elseif C1 then
if u2>24 then return false end
if (r.Position-U1[#U1]).Magnitude<21 then a1=#U1 else a1-=1 end
end
local Gf=C1 and -1 or 1
for i=a1,C1 and 1 or #U1,Gf do
if i0() then return false end
m0(z0,(C1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#U1)
local q0=U1[i]
local ok=false
for v5=1,2 do
if i0() then return false end
if not C1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=Ef(h,r,q0,i0)
else
ok=F1(h,r,q0,i0,2.5,true,true)
end
if ok then break end
if not i0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function L0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and U0[q.name] and not j2 and not P2
end
local function Hf(h,r,B0,i0)
if (r.Position-B0.Position).Magnitude<7 then return true end
if f0.air and r.Position.Y<95 then a0.airTravel(h,r,B0.Position,"Polar Bear",i0) end
if i0() then return false end
if r.Position.Y<60 then
if not F1(h,r,WP.cong_15,i0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if i0() or not F1(h,r,p,i0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not F1(h,r,WP.chan_doc_mountain,i0,4,false) then return false end
if not F1(h,r,WP.giua_doc_mountain,i0,3,true,true) then return false end
end
if r.Position.Z< -162 and not F1(h,r,WP.giua_doc_mountain_2,i0,3,false,true) then return false end
if r.Position.Z< -130 and not F1(h,r,WP.giua_doc_mountain_3,i0,3,false,true) then return false end
if r.Position.Z< -100 and not F1(h,r,WP.giua_doc_mountain_4,i0,3,false,true) then return false end
return F1(h,r,B0.Position,i0,3,false,true)
end
local function ia(Q1,M0)
if not Q1 or not Q1:IsA("GuiObject") or not Q1.Visible then return end
local Z1,f3,I1
local k4={}
for _,v in ipairs(Q1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local v0=v
while v0 and v0~=Q1 and (not v0:IsA("GuiObject") or v0.Visible) do v0=v0.Parent end
if v0~=Q1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==M0:lower():gsub("^gifted ","") then f3=true end
if t:lower():find("click to continue",1,true) then
Z1=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then I1=true end
table.insert(k4,t)
end
end
if #k4==0 and not Z1 then return end
local b2=Q1:FindFirstChild("ButtonOverlay") or Q1:FindFirstChild("ButtonOverlay",true)
if b2 and (not b2:IsA("GuiButton") or not b2.Visible) then b2=nil end
return Q1,f3 and not I1 and (Z1 or b2),table.concat(k4,"\n"),f3,b2
end
local U6,J5=nil,0
local function o8(l0,M0)
if not l0 then return end
local p8=l0:FindFirstChild("NPC")
local d,p,X0,m,o=ia(p8,M0)
if m and p then return d,p,X0,m,o end
if U6 and U6.Parent then
local v0=U6
while v0 and v0:IsA("GuiObject") and v0.Visible do
local N1,T0,L3,ok,b2=ia(v0,M0)
if ok and T0 then return N1,T0,L3,ok,b2 end
v0=v0.Parent
end
end
if (p8 and p8:IsA("GuiObject") and not p8.Visible and not a0.talking) or not l0.GetDescendants or os.clock()<J5 then return d,p,X0,m,o end
J5=os.clock()+1.2
for _,v in ipairs(l0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local v0=v.Parent
local o5=true
while v0 and v0~=pg do
if (v0:IsA("GuiObject") and not v0.Visible) or (v0:IsA("ScreenGui") and not v0.Enabled) then o5=false;break end
v0=v0.Parent
end
if not o5 then continue end
v0=v.Parent
while v0 and v0:IsA("GuiObject") do
local N1,T0,L3,ok,b2=ia(v0,M0)
if ok then
U6=v0
return N1,T0,L3,ok,b2
end
v0=v0.Parent
end
U6=v.Parent
d=d or v.Parent
end
return d,p,X0,m,o
end
local function If(Q1,Z1,b2,v5,M0,O1)
if not x2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local Rc=game:GetService("GuiService"):GetGuiInset()
dx,dy=Rc.X or 0,Rc.Y or 0
end)
local function ja(x,y)
for _,K5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if K5==Q1 or K5:IsDescendantOf(Q1) then return true end
if K5.Active or K5:IsA("GuiButton") or K5:IsA("TextBox") then
return false,"Vướng "..K5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function Sc(d2)
if not d2 or d2.AbsoluteSize.X<1 or d2.AbsoluteSize.Y<1 then return end
local p=d2.AbsolutePosition+d2.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,R4=ja(x,y)
if ok then
if v5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and R4=="Chưa khớp tọa độ" then
local Jf,ka=ja(x+dx,y+dy)
if Jf then return x+dx,y+dy,x+dx,y+dy end
R4=ka
end
return nil,R4
end
local a1=(v5~=1 and b2) or Z1
local x,y,mx,my=Sc(a1)
if not x and b2 and b2~=Z1 then
local ax,ay,bx,by=Sc(a1==Z1 and b2 or Z1)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() x2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or v2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,ka=ja(x,y)
if not ok then return false,ka end
local R2,K1,P0,f3=o8(n2(),M0)
if P0~=O1 or R2~=Q1 or not f3 or not K1 then return false,"UI đã đổi" end
x2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
x2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function Tc(q,h,r)
local E5,_,_,f3=o8(n2(),q.npc)
local V6=E5 and f3
local Y0=workspace:FindFirstChild("NPCs")
local M0=Y0 and Y0:FindFirstChild(q.npc)
local B0=M0 and M0:FindFirstChild("Platform")
if B0 and not B0:IsA("BasePart") then B0=nil end
if not V6 and not B0 then o1.Text="Thiếu bệ • "..q.npc;return end
local w3=os.clock()+120
local W6=V6
local S4
local function i0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not U0[q.name]
or not r.Parent or j0.Character~=r.Parent or h.Health<=0 then return true end
if W6 then return false end
return not L0(q) or (not V6 and not B0.Parent) or os.clock()>w3
end
local function r0(L3)
m0(o1,L3)
m0(z0,L3)
end
r0("Đến bệ • "..q.npc)
if V6 then
r0("Tiếp tục thoại • "..q.npc)
elseif E5 then
m0(o1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not Hf(h,r,B0,i0) then return end
elseif ha[q.npc] then
if (r.Position-B0.Position).Magnitude>=7 then
if not Qc(q,h,r,i0,false) or i0() then return end
if not F1(h,r,B0.Position,i0,3,true,true) then return end
end
elseif not o9(h,r,{},B0.Position,"Trả quest • "..q.npc,i0) then return end
if i0() then return end
if not V6 then r0("Kiểm tra E • "..q.npc) end
w3=os.clock()+40
local T4=O6(q)
local J3={}
for c0 in pairs(i8()) do J3[c0]=true end
local M3,la,Uc=0,0,false
local ma=false
local na,q8,U4=nil,0,0
while not i0() do
task.wait(0.35)
if i0() then return end
if v2:GetFocusedTextBox() then r0("Đang nhập chữ");continue end
local l0=n2()
if not l0 then S4=nil;r0("Chờ ScreenGui");continue end
local K1=l0:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox",true)
local Q1,Z1,O1,f3,b2=o8(l0,q.npc)
if W6 and not Q1 then
local N1=l0:FindFirstChild("NPC")
if N1 and N1:IsA("GuiObject") and N1.Visible then
S4=nil
r0("Chờ câu tiếp • "..q.npc)
continue
end
S4=S4 or os.clock()
if os.clock()-S4<3 then
r0("Xác nhận đóng • "..q.npc)
continue
end
W6=false
if i0() then return end
end
if Q1 then
W6=true
S4=nil
w3=os.clock()+40
if not f3 then
r0("Chờ đóng hội thoại khác")
continue
end
if M3==0 then
M3=1
if T4 then b3[q.npc]={old=q.name,before=J3,expires=os.clock()+120} end
end
if T4 and b3[q.npc] then b3[q.npc].expires=os.clock()+120 end
la=os.clock()+1
if O1~=na then
r0("Đọc thoại • "..q.npc)
na,q8,U4=O1,os.clock()+0.2,0
continue
end
if not Z1 then r0("Chờ nút • "..q.npc);continue end
if U4>=3 then
r0("Thử lại thoại • "..q.npc)
if os.clock()<q8+2 then continue end
U4=0
end
if os.clock()>=q8 then
local ok,Vc,R4=pcall(If,Q1,Z1,b2,U4,q.npc,O1)
if ok and Vc then
U4+=1
r0("Click "..U4.." • "..q.npc)
elseif not ok then
r0("Lỗi click • "..q.npc)
warn("BeeField NPC click",Vc)
U4+=1
else
r0(R4.." • "..q.npc)
end
q8=os.clock()+1.5
end
elseif not B0 or not B0.Parent or (r.Position-B0.Position).Magnitude>=8 then
return
elseif os.clock()>la then
na=nil
local D0=i8()
if M3>0 then
if not T4 and not D0[q.name] then return end
if T4 then
local a2=b3[q.npc]
if not D0[q.name] and a2 then a2.removed=true end
for c0,oa in pairs(D0) do
if oa.npc==q.npc and O6(oa) and ((not J3[c0] and not D0[q.name]) or
(c0==q.name and a2 and a2.removed and not oa.ready)) then
r0("Đã nhận • "..q.npc)
return
end
end
if ma then
r0("Chờ quest mới • "..q.npc)
continue
end
if not D0[q.name] then
r0("Nhận tiếp • "..q.npc)
end
end
if D0[q.name] or not T4 then
r0("Chưa thấy thoại • "..q.npc)
if M3>=2 or Uc or not D0[q.name] or not D0[q.name].ready then continue end
if not r1 or not K1.Visible or not r1.Text:lower():find("talk") then continue end
Uc=true;M3=0
end
end
if not K1 or not K1.Visible then r0("Chờ nút E • "..q.npc);continue end
local H0=r1 and r1.Text:lower() or ""
if not H0:find(q.npc:lower(),1,true) and K1.GetDescendants then
for _,v in ipairs(K1:GetDescendants()) do
if v:IsA("TextLabel") or v:IsA("TextButton") then
local E0=v.ContentText:lower()
if v.Visible and E0:find(q.npc:lower(),1,true) then H0=E0;break end
end
end
end
if not H0:find(q.npc:lower(),1,true) then r0("Chưa đúng E • "..q.npc);continue end
if not H0:find("talk") or H0:find("buy") or H0:find("cost") then return end
if M3>=2 then r0("Chờ quest mới • "..q.npc);continue end
if M3==0 then
if not D0[q.name] or not D0[q.name].ready then return end
if T4 then b3[q.npc]={old=q.name,before=J3,expires=os.clock()+120} end
end
ma=M3>0 and T4
r0((ma and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
W6=true;S4=nil
w5();M3+=1;la=os.clock()+2
end
end
end
local X6={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=m1
local V4=a0.retryQuest
if V4 then
if not L0(V4) or not s3[V4.name] or not s3[V4.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(t1[V4.npc] or 0) then
m0(o1,"Thử lại • "..V4.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or V4
end
end
if not q or not L0(q) then return false end
m1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,Q2=pcall(Tc,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and U0[q.name]
and r.Parent and j0.Character==r.Parent and h.Health>0 do
local l0=n2()
local N1=l0 and l0:FindFirstChild("NPC")
if not N1 or not N1:IsA("GuiObject") or not N1.Visible then break end
m0(o1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,Q2=pcall(Tc,q,h,r)
end
local pa=false
local Kf,Y6=pcall(i8)
if Kf then
local a2=b3[q.npc]
pa=(not Y6[q.name] and (next(Y6)~=nil or (a2 and a2.removed))) or
(a2 and a2.removed and Y6[q.name] and not Y6[q.name].ready)
end
if pa and ha[q.npc] and L0(q) and j0.Character==r.Parent and h.Health>0 then
local w3=os.clock()+45
local function Lf()
return not L0(q) or not r.Parent or j0.Character~=r.Parent or h.Health<=0 or os.clock()>w3
end
local Mf,w2=pcall(Qc,q,h,r,Lf,true)
if not Mf or not w2 then o1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if pa then
X6[q.name]=nil
t1[q.npc]=nil
Ic(Y6)
pcall(D3)
elseif L0(q) then
X6[q.name]=(X6[q.name] or 0)+1
if X6[q.name]>=3 then
X6[q.name]=nil
t1[q.npc]=os.clock()+30
m0(o1,"Chưa trả được • "..q.npc)
else
t1[q.npc]=os.clock()+4
a0.retryQuest=q
m0(o1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",Q2) end
return true
end
ga=function(D0)
if a0.talking then return true end
local l0=n2()
for c0,q in pairs(D0) do
if not U0[c0] or not q.ready or not q.npc then continue end
local Q1,_,_,f3=o8(l0,q.npc)
if not Q1 or not f3 then continue end
local d1=j0.Character
local h=d1 and d1:FindFirstChildOfClass("Humanoid")
local r=d1 and d1:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
x1+=1
A0.stopPatrol()
m1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,z3=V2(o0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then c8() end
if not on then a0.questPetals=nil;a0.questField=nil;m1=nil;y0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) S6=nil;z3(on) end
task.spawn(function()
local I2=a0.formatAmount
local function Wc(H0)
local U7,Nf=H0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local E0=tonumber(U7)
if E0 then return E0*(({k=1e3,m=1e6,b=1e9,t=1e12})[Nf] or 1) end
end
local L5,J5={},0
local Xc,r8,N2=nil,{},{}
local function Yc()
for _,v in ipairs(N2) do v:Disconnect() end
table.clear(N2);table.clear(r8);table.clear(L5)
end
E1.Destroying:Connect(Yc)
local function Zc(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then r8[v]=true end
end
local function Of(l0,b0)
if not l0 or not l0.Enabled then return end
if l0~=Xc then
Yc()
Xc=l0;J5=0
N2[1]=l0.DescendantAdded:Connect(Zc)
N2[2]=l0.DescendantRemoving:Connect(function(v) r8[v]=nil end)
for _,v in ipairs(l0:GetDescendants()) do Zc(v) end
end
if (not L5[1] or not L5[2]) and b0>=J5 then
J5=b0+1
local ad=l0.AbsoluteSize.X/2
for v in pairs(r8) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-ad)>370 then continue end
if Wc(v.ContentText) then
local y1=d0.X+v.AbsoluteSize.X/2<ad and 2 or 1
L5[y1]=v
end
end
end
local function G5(i)
local v=L5[i]
if not v or not v:IsDescendantOf(l0) then L5[i]=nil;return nil end
local v0=v
while v0 and v0~=l0 do
if v0:IsA("GuiObject") and not v0.Visible then return 0 end
v0=v0.Parent
end
return Wc(v.ContentText) or 0
end
return G5(1),G5(2)
end
local at=os.clock()
local M5,N5
local bd,dd,qa,sa=0,0,0,0
while a0.scriptEnabled do
local b0=os.clock()
local F5=b0-at
if M5 then bd+=M5*F5; qa+=F5 end
if N5 then dd+=N5*F5; sa+=F5 end
at=b0
if a0.updateStats then a0.updateStats() end
M5,N5=Of(n2(),b0)
if M5 then a0.peakPollen=math.max(a0.peakPollen or 0,M5) end
if N5 then a0.peakHoney=math.max(a0.peakHoney or 0,N5) end
if not a0.minimized and a0.activeTab=="farm" then
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local ed=l0 and I8(l0)
local fd=a0.autoFarm and not P2 and not a0.usingStation
local h0=fd and not j2 and not a0.talking and ed==a0.field() and ed
local Z6
if fd and a0.autoQuest then
if a0.talking then Z6=a0.dialogQuest
elseif not j2 and a0.questField and not m1 then Z6=a0.plannedQuest end
end
m0(s4,M1[1] or "Chưa chọn")
m0(uf,h0 or "Không farm")
m0(P0,Z6 and U0[Z6] and Z6 or "Không làm")
m0(H5,'P/s '..I2(M5)..'  <font color="#FFD053">H/s '..I2(N5)..'</font>')
m0(N6[1],I2(qa>0 and bd/qa))
m0(N6[2],I2(sa>0 and dd/sa))
m0(N6[3],I2(a0.peakPollen));m0(N6[4],I2(a0.peakHoney))
end
task.wait(0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(U0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,Q2=pcall(D3)
if not ok then
a0.questField=nil;m1=nil;o1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",Q2) end
end
end
task.wait(1)
end
end)
end
rf()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (P2 and 0.15 or 0.05) or (f0.standalone and (f0.red or f0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or f0.autoBooster or f0.autoDispenser then
local d1=j0.Character
local h=d1 and d1:FindFirstChildOfClass("Humanoid")
local r=d1 and d1:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if f0.standalone and (f0.red or f0.mobs) and not P2 then
local c=j0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not v2:GetFocusedTextBox() then
local _,f=a5(r)
if not A0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local d1 = j0.Character
if not d1 then continue end
local s0 = d1:FindFirstChild("HumanoidRootPart")
local Q0 = d1:FindFirstChild("Humanoid")
if not s0 or not Q0 or Q0.Health <= 0 then continue end
if a0.talking then continue end
if not O9 then
O9 = true
Nb(Q0, s0)
end
if j2 then
if P2 then continue end
P2 = true
local D2=x1
task.spawn(function()
local ok, Q2 = pcall(function()
local c2 = j0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local l4 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not l4 or l4.Health <= 0 then return end
local C2 = j0:FindFirstChild("SpawnPos")
if not C2 or (C2.Value.Position - o6).Magnitude < 1 then
Nb(l4, h2)
C2 = j0:FindFirstChild("SpawnPos")
if not C2 or (C2.Value.Position - o6).Magnitude < 1 then
m0(z0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local G0 = C2.Value.Position
local function a7()
local c = j0.Character
local Q0 = c and c:FindFirstChild("Humanoid")
return D2~=x1 or not a0.autoFarm or not a0.scriptEnabled or (not j2 and not f0.balloon) or c~=c2 or not Q0 or Q0.Health <= 0
end
local function Pf()
local c = j0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - G0).Magnitude <= 50 then return {} end
local gd = I8(h) or (#M1 > 0 and a0.field() or nil)
return gd and we(gd, h.Position) or {}
end
a0.airTravel(l4,h2,G0,"Hive",a7)
if a7() then return end
if not o9(l4,h2,Pf(),G0,"🍯 Full → về hive",a7) then return end
if a7() or (h2.Position-G0).Magnitude>8 then return end
l4:MoveTo(h2.Position)
local Qf=8
local Rf  = 8
local Sf = 6
local Tf     = 3
local hd = Z4.Value
local s8 = 0
local jd  = Rf
local ta    = 0
m0(z0,"Đang nộp phấn...")
task.wait(0.25)
if a7() then return end
if I9()~="running" then w5() end
local b7,b1
local kd=os.clock()
while task.wait(0.25) do
if D2~=x1 or not a0.scriptEnabled or not a0.autoFarm or j0.Character~=c2
or not h2.Parent or l4.Health<=0 then return end
if (h2.Position-G0).Magnitude>Qf+2 then
b7=nil
l4:MoveTo(G0)
m0(z0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local N4=Z4.Value
local O2
if f0.balloon then O2=lc(G0) end
local w2
w2,b7=jf(N4,f0.balloon,O2,b0,b7)
if w2 then
j2=false
m0(z0,"Đã nộp xong • Quay lại ruộng")
break
end
local j1=N4<hd or (O2 and b1 and O2<b1)
hd,b1=N4,O2
if j1 then
s8=0; ta=0; jd=Sf
else
s8+=0.25
end
local n0="Phấn "..math.floor(N4)
if f0.balloon then
n0..="  •  Balloon "..(O2 and tostring(O2) or "chưa đọc được")
if b7 then n0..="  •  Xác nhận hết" end
end
m0(z0,n0)
if not b7 and s8>=jd and b0-kd>=8 then
local Z1=I9()
if Z1=="start" or (N4>0 and Z1==nil and ta<Tf) then
w5(); kd=b0; ta+=1; s8=0
elseif Z1~="running" then
m0(z0,n0.."  •  Kiểm tra nút E")
end
end
end
end)
if not ok then
warn("❌ Lỗi khi nộp phấn:", Q2)
end
P2 = false
end)
continue
end
if P2 then continue end
if a0.turnQuest(Q0,s0) then continue end
if a0.visitStation(Q0,s0) then continue end
if not a0.field() then
m0(z0,"Chưa chọn field nào")
Q0:MoveTo(s0.Position)
continue
end
if a0.field() ~= Qb then
Qb = a0.field();H7=true;a0.middleRoot=nil
A0.reset()
table.clear(k5)
table.clear(u4)
end
local J0, i1 = Mb()
if not e2(s0.Position,i1) then J0=nil end
if J0 then a0.middleRoot=nil end
if J0 and a0.checkSpawn(Q0,s0,J0) then continue end
if not J0 then
local S2, ua = Mb()
if not S2 then
m0(z0,"Không tìm thấy field")
continue
end
if e2(s0.Position, ua) then continue end
local p6   = ua.pos
local M2 = function() return not a0.autoFarm or j2 or a0.field()~=S2 end
if S2~="Pepper Patch" or a0.middleRoot~=s0 or a0.middleTrip~=x1 then
a0.airTravel(Q0,s0,p6,S2,M2)
end
if M2() or not s0.Parent or Q0.Health<=0 then continue end
if e2(s0.Position,ua) then A0.reset();continue end
if a0.route35(Q0,s0,S2,p6,M2) or M2() then continue end
if (S2=="Pepper Patch" or S2=="Coconut Field") and (s0.Position.Y<66 or s0.Position.Z<423 or a0.middleRoot==s0) then task.wait(0.35);continue end
local R0      = nil
local va = I8(s0)
if va and va ~= S2 then
R0 = ue(va, S2, s0.Position)
end
if not R0 then
R0 = ve(S2, s0.Position)
end
o9(Q0, s0, R0, p6,
"→ Đến field: " .. S2, M2,S2=="Stump Field")
continue
end
if A0.step(Q0,s0,i1) then A0.stopPatrol(); continue end
Ke(Q0, s0, i1, J0)
if not a0.autoFarm or j2 or a0.field()~=J0 or not s0.Parent or Q0.Health<=0 then A0.stopPatrol();continue end
local d2, c0, wa = T7(s0, i1, nil)
if not d2 then
m0(z0,"[" .. J0 .. "] Đang di chuyển trong ruộng")
A0.patrol(Q0,s0,i1)
continue
end
A0.stopPatrol()
local D2=x1
local ld,xa,x4=os.clock()+0.05,0,0
local b1,C0,j1,md,nd
local function D4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local x3=math.clamp(Q0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local q0=Vector3.new(q.X+dx*x3,d0.Y,q.Z+dz*x3)
if not e2(q0,i1) or not A0.safe(d0,q0) then q0=q end
Q0:MoveTo(q0)
md,nd=q,b0
end
local function t8(t,n,W1)
d2,c0,wa=t,n,W1
x4=os.clock()
xa=x4+0.1
b1,C0,j1=s0.Position,math.huge,x4
D4(b1,t.Position,x4)
m0(z0,"["..J0.."] "..n..(W1 and " ?" or ""))
end
t8(d2,c0,wa)
while a0.scriptEnabled do
T2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or x1~=D2 or j2
or a0.field()~=J0 or not s0.Parent or Q0.Health<=0 or j0.Character~=d1 then break end
if a0.stationDue(s0) then break end
local b0=os.clock()
local d0=s0.Position
if not e2(d0,i1) then break end
local u8=not Z3.allowed(d2,b0)
local a4,v8=false,false
if not u8 then
local q=d2.Position
local dx,dz=d0.X-b1.X,d0.Z-b1.Z
local u5=dx*dx+dz*dz
local u=1
if u5>0.0001 and u5<400 then
u=math.clamp(((q.X-b1.X)*dx+(q.Z-b1.Z)*dz)/u5,0,1)
end
local x,z=b1.X+u*dx-q.X,b1.Z+u*dz-q.Z
local y=b1.Y+u*(d0.Y-b1.Y)-q.Y
local D1=x*x+z*z
a4=D1+y*y<16 or (D1<2.25 and math.abs(y)<5)
v8=not e2(q,i1) or not A0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<C0-0.4 then C0,j1=d,b0 end
if not a4 and not v8 and b0-nd>=0.14 and
((md-q).Magnitude>1.5 or b0-j1>=0.14) then D4(d0,q,b0) end
end
b1=d0
local od=b0-x4>re or b0-j1>0.38
local w8=u8 or a4 or v8 or od
if u8 or a4 then
if a4 then Z3.mark(d2,true) end
A0.tokenTurn()
end
if od and not (u8 or a4 or v8) then Z3.mark(d2,false) end
local c7
if w8 or b0>=ld then
ld=b0+0.05
if A0.step(Q0,s0,i1,w8 and d2 or nil) then break end
c7=A0.preferred
end
if not w8 and c7 and c7[1]~=d2 then
t8(c7[1],c7[2],true)
elseif w8 then
local t,n,p=T7(s0,i1,d2)
if not t then
m0(z0,"["..J0.."] Đang di chuyển trong ruộng")
A0.patrol(Q0,s0,i1)
break
end
t8(t,n,p)
elseif not wa and b0>=xa then
xa=b0+0.1
local t,n,p=T7(s0,i1,d2)
if t and p then t8(t,n,p) end
end
end
end
end)
e5.MouseButton1Click:Connect(c8)
a0.connect(v2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or v2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then c8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local O1=a0.statsPage
local u=UDim2.fromOffset
local x8=Color3.fromRGB(255,208,83)
local y8=Color3.fromRGB(110,215,137)
local Uf=Color3.fromRGB(255,93,69)
local function r1(x,y,w,h,c)
local b=Instance.new("Frame",O1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function j3(x,y,w,t,c,Vf)
local b=V5(O1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=Vf and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local m4={}
for i,x in ipairs({9,254}) do
local F0=r1(x,7,237,62)
I0(F0,6)
a0.shade(F0,4,7,70)
local Z0=j3(x+8,29,32,i==1 and "🍯" or "🕒",e0[2])
Z0.TextSize=23
for j,n0 in ipairs(i==1 and {"Honey 60 phút","Trung bình / giờ","Balloon trung bình"} or {"Honey hiện có","Honey cả phiên","Thời gian chạy"}) do
local y=12+17*(j-1)
j3(x+42,y,110,n0)
m4[#m4+1]=j3(x+150,y,79,"—",(j==3 and e0[2] or x8),true)
end
end
local ya,za={},{}
for i,y in ipairs({76,170}) do
local bg=r1(9,y,482,89,e0[1])
I0(bg,6)
j3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and x8 or y8)
za[i]=j3(245,y+2,237,"",nil,true)
for k=0,2 do
local X0=r1(18,y+21+24*k,464,1,e0[5])
X0.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
j3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
ya[i]={}
for j=1,120 do
local x=math.floor((j-1)*464/120)
local b=r1(18+x,y+69,math.floor(j*464/120)-x,0,y8)
b.AnchorPoint=Vector2.new(0,1)
ya[i][j]={b=b,w=math.floor(j*464/120)-x}
end
end
local function v7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local I2=a0.formatAmount
local z8={}
for i=1,120 do z8[i]={id=-1} end
local c1=os.clock()
local V0,pd,qd=c1,0,c1
local W4=m7:FindFirstChild("Honey")
local b1=W4 and W4.Value
local Aa,rd,h1=0,0,0
local H1,sd,a1,A1,Ba={},{},1,0,0
local function Wf(id)
local d7=0
for _,b in ipairs(z8) do
if b.id>=0 and b.id>id-120 then d7=math.max(d7,b.gain/b.time) end
end
m0(za[1],"Đỉnh  "..I2(d7).."/s")
m0(za[2],"100%")
for j=1,120 do
local n=id-120+j
local b=z8[n%120+1]
local Xf=n>=0 and b.id==n
for i=1,2 do
local r=0
if Xf then
if i==1 then r=d7>0 and b.gain/b.time/d7 or 0
else r=b.fill/b.time end
end
local o2=ya[i][j]
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if o2.h~=h then
o2.b.Size=u(o2.w,h)
o2.h=h
o2.b.BackgroundColor3=i==1 and (r>=0.7 and x8 or y8) or (r>=0.85 and Uf or r>=0.55 and x8 or y8)
end
end
end
end
function a0.updateStats(r4)
local b0=os.clock()
local dt=b0-V0
if dt<1 and not r4 then return end
local A8=b0-c1
local id=math.max(0,math.ceil(A8/30)-1)
if dt>=1 then
V0=b0
if not W4 or not W4.Parent then W4=m7:FindFirstChild("Honey") end
local E0=W4 and W4.Value
local e7=E0 and b1 and math.max(0,E0-b1) or 0
b1=E0
Aa+=e7
while A1>0 and b0-H1[a1]>=3600 do
Ba-=sd[a1]
a1=a1%3601+1
A1-=1
end
if e7>0 then
local td=(a1+A1-1)%3601+1
H1[td]=b0;sd[td]=e7
A1+=1;Ba+=e7
end
local b=z8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=e7
local ud=n7.Value
if ud>0 then b.fill+=math.clamp(Z4.Value/ud,0,1)*dt end
if b0>=qd then
qd=b0+15
local d0=j0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-o6).Magnitude>1 then
local ok,v=pcall(lc,d0.Value.Position)
if ok and v and v>0 then rd+=v;h1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
m0(m4[4],I2(b1))
m0(m4[5],I2(b1 and Aa))
m0(m4[6],v7(A8))
if r4 or b0>=pd then
pd=b0+5
m0(m4[1],I2(b1 and Ba))
m0(m4[2],I2(b1 and A8>0 and Aa*3600/A8 or nil))
m0(m4[3],I2(h1>0 and rd/h1 or nil))
Wf(id)
end
end
end
N3="Settings"
local f7="bss_field_v3_"..tostring(j0.UserId)..".json"
local B8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function Ca(h9)
if B8 and not h9 then return false end
f0.hold=f0.hold or 0.18
if not writefile then return false end
local p0={version=3,theme=a0.theme,userId=j0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
khoangcachpart=a0.khoangcachpart,autoSp=t7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=M1[1],discovered=table.clone(l1.extra),tokenPriority={},misc=table.clone(f0),panel=a0.farmPanel}
for _,t in ipairs(P3) do p0.tokenPriority[t.id]=t.priority end
local ok,Q2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(f7) then return end
local L1=E8:JSONEncode(p0)
writefile(f7,L1)
a0.savedData=E8:JSONDecode(L1)
end)
if not ok then warn(Q2) end
return ok
end
local function Yf()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local R0=isfile(f7) and f7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(R0) then
local L1=readfile(R0)
local vd=E8:JSONDecode(L1)
if R0==f7 then a0.savedData=vd end
return vd
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=j0.UserId then return nil end
return p0
end
local function Zf(p0)
if not p0 then return false end
a0.applyTheme(p0.theme)
local function Da(x,g2,ag)
return type(x)=="number" and math.clamp(x,1,ag) or g2
end
a0.walkSpeed=Da(p0.walkSpeed,a0.walkSpeed,Q5.maxWalkSpeed)
a0.jumpPower=Da(p0.jumpPower,a0.jumpPower,Q5.maxJumpPower)
a0.khoangcachpart=Da(p0.khoangcachpart,a0.khoangcachpart,50)
b5.Text=tostring(a0.walkSpeed); c5.Text=tostring(a0.jumpPower); Z5.Text=tostring(a0.khoangcachpart)
a0.movementReady=false
a0.setOutsideOnly(p0.outsideOnly==true)
a0.setSpeed(p0.speedOn~=false)
a0.setJump(p0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local g7=type(p0.misc)=="table" and p0.misc or {}
f0.hold=g7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(g7)
for k,z3 in pairs(ui.set) do z3(g7[k]==true or (k=="air" and g7.air==nil)) end
for k,d6 in pairs(ui.boxes) do d6(g7[k]) end
de(p0.autoSp==true)
ui.dig(p0.autoDig==true)
if p0.userId==j0.UserId and j0.UserId then
if type(p0.peakPollen)=="number" then a0.peakPollen=math.max(a0.peakPollen or 0,p0.peakPollen) end
if type(p0.peakHoney)=="number" then a0.peakHoney=math.max(a0.peakHoney or 0,p0.peakHoney) end
end
a0.restoringQuest=true
a0.setQuest(p0.autoQuest==true)
a0.restoringQuest=false
table.clear(a0.questChoices)
if type(p0.questChoices)=="table" then
for c0,on in pairs(p0.questChoices) do if type(c0)=="string" and on==true then a0.questChoices[c0]=true end end
end
table.clear(M1)
if f1[p0.selectedField] then table.insert(M1,p0.selectedField) end
for c0,b in pairs(r7) do b.BackgroundColor3=c0==M1[1] and O3 or p2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then l1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,b in ipairs(s2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=P3[b.LayoutOrder]
if t and type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
R5[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and O3 or p2
end
end
end
local h4=p0.panel~="field"
a0.farmPanel=h4 and "token" or "field"
s2.Visible=h4;t2.Visible=not h4
y2.BackgroundColor3=h4 and i7 or p2
z2.BackgroundColor3=h4 and p2 or j7
H7=true
A0.reset()
return true
end
do
local u=UDim2.fromOffset
B1(R1,18,10,226,24,"CẤU HÌNH",true)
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
local Ea=g1(R1,u(254,6),u(224,30),"")
local o0=Instance.new("Frame",R1)
o0.Position=u(10,38)
o0.Size=u(476,222)
o0.ZIndex=50
o0.BorderSizePixel=0
o0.Active=true
o0.Visible=false
I0(o0)
a0.shade(o0,7,1,78)
local U3={}
function a0.applyTheme(id)
if type(id)~="number" or not O5[id] then id=1 end
o0.Visible=false
if a0.theme==id then return end
local p=O5[id][2]
if a0.theme or id~=1 then
local function m0(o,k)
local g2=o[k]
for i,v in ipairs(e0) do
if g2==v then o[k]=p[i];return end
end
end
for _,o in ipairs(E1:GetDescendants()) do
if o:IsA("GuiObject") then
m0(o,"BackgroundColor3")
if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then m0(o,"TextColor3") end
if o:IsA("TextBox") then m0(o,"PlaceholderColor3") end
if o:IsA("ScrollingFrame") then m0(o,"ScrollBarImageColor3") end
if o:IsA("ImageLabel") or o:IsA("ImageButton") then m0(o,"ImageColor3") end
elseif o:IsA("UIStroke") then m0(o,"Color") end
end
for i,v in ipairs(p) do e0[i]=v end
O3,p2,i7,j7=p[3],p[4],p[3],p[3]
for g,wd in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[wd[1]],p[wd[2]]) end
end
end
a0.theme=id
Ea.Text="Màu giao diện  ·  "..O5[id][1].."  ▾"
Ea.TextSize=13
for i,b in ipairs(U3) do
b.Text=(i==id and "✓  " or "")..O5[i][1]
b.TextColor3=O5[i][2][2]
end
end
for i,j4 in ipairs(O5) do
local k=i-1
local b=g1(o0,u(10+k%2*232,10+math.floor(k/2)*52),u(224,46),"")
U3[i]=b
b.ZIndex=51
b.TextSize=15
local a3=Instance.new("Frame",o0)
a3.Size=b.Size
a3.Position=b.Position
a3.ZIndex=51
a3.BackgroundColor3=Color3.new(1,1,1)
a3.BorderSizePixel=0
I0(a3)
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",a3)
g.Color=ColorSequence.new(j4[2][1],j4[2][3])
g.Rotation=8
b.Activated:Connect(function() a0.applyTheme(i) end)
end
Ea.Activated:Connect(function() o0.Visible=not o0.Visible end)
a0.applyTheme(1)
end
B1(R1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,cg=V2(R1,u(435,225),u(40,20),false,function(v) f0.standalone=v end)
ui.set.standalone=cg
local Fa=U5(R1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
f0.delay=math.clamp(tonumber(v) or f0.delay,0.12,1)
Fa.Text=string.format("%.2f",f0.delay)
end
ui.boxes.delay(f0.delay)
Fa.FocusLost:Connect(function() ui.boxes.delay(Fa.Text) end)
B1(R1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,K6=V2(R1,u(435,77),u(40,20),true,function(on) f0.air=on end)
ui.set.air=K6
B1(R1,18,106,400,22,"Speed chỉ ngoài field")
local _,dg=V2(R1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=dg
local xd=g1(R1,u(18,140),u(222,38),"Lưu cấu hình")
xd.BackgroundColor3=O3
local eg=g1(R1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local g3=B1(R1,18,192,466,25,"",true)
B1(R1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function fg()
local p0=Yf()
if p0 and a0.autoFarm then c8() end
g3.Text=Zf(p0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function yd()
local ok,R4=pcall(fg)
B8=not ok
if not ok then
g3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(R4))
end
end
xd.Activated:Connect(function()
local zd=Ca(true)
if zd then B8=false end
g3.Text=zd and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
eg.Activated:Connect(yd)
yd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not B8 and not Ca() then g3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(X5.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
X5.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
o7.MouseButton1Click:Connect(function()
Ca()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
local p = workspace:FindFirstChild(P5); if p then p:Destroy() end
E1:Destroy()
end)
Q8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(b5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,Q5.maxWalkSpeed); b5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
R8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(c5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,Q5.maxJumpPower); c5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
Oa.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(Z5.Text); if not v then return end
a0.khoangcachpart = math.clamp(v,1,50); Z5.Text = tostring(a0.khoangcachpart)
local p = workspace:FindFirstChild(P5)
if p then
local d1 = j0.Character
local p1 = d1 and d1:FindFirstChild("Head")
if p1 then p.CFrame = p1.CFrame * CFrame.new(0,a0.khoangcachpart,0) end
end
end)
do
local L0={}
function a0.refreshLocate()
local Ad={}
local function C8(u0,O0,n5)
if not u0 or not u0:IsA("BasePart") then return end
Ad[u0]=true
ne(u0,O0,n5)
end
if L0.vic then
local n5=Color3.fromRGB(255,124,144)
local Bd=Y4:FindFirstChild("WaitingThorn")
if Bd then C8(Bd,"Vicious Thorn",n5)
else
for _,c3 in ipairs(o4:GetChildren()) do
if c3:IsA("Model") and c3.Name:lower():find("vicious") then
C8(w7(c3),"Vicious · Lv "..(c3.Name:match("%d+") or "?"),n5)
end
end
end
end
if L0.windy then
C8(l7:FindFirstChild("Windy"),"Windy · Lv "..(oe() or "?"),Color3.fromRGB(103,202,255))
end
if L0.stickers then
local n=0
for _,u0 in ipairs(S5:GetChildren()) do
if u0.Name=="HiddenStickerPart" then
n+=1
C8(u0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for u0 in pairs(a0.markers) do if not Ad[u0] then m5(u0) end end
end
local function Ga(q1,k0)
local g3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
q1.Activated:Connect(function()
if a0.minimized then return end
local on=not L0[k0]
L0[k0]=on or nil
n4:Create(q1.Thumb,g3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
n4:Create(q1,g3,{BackgroundColor3=on and e0[3] or e0[5]}):Play()
a0.refreshLocate()
end)
end
Ga(Pd,"vic")
Ga(Qd,"windy")
Ga(Rd,"stickers")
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
Pa.MouseButton1Click:Connect(function()
if a0.minimized or workspace:FindFirstChild(P5) then return end
local d1 = j0.Character or j0.CharacterAdded:Wait()
local p1 = d1:WaitForChild("Head"); local l0 = d1:WaitForChild("HumanoidRootPart")
local u0 = Instance.new("Part")
u0.Name = P5; u0.Size = Vector3.new(6,0.5,6)
u0.Material = Enum.Material.Neon; u0.Color = Color3.fromRGB(0,255,0)
u0.Anchored = true; u0.CanCollide = true
u0.CFrame = p1.CFrame * CFrame.new(0,a0.khoangcachpart,0)
u0.Parent = workspace
n4:Create(l0, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
CFrame = u0.CFrame * CFrame.new(0,3,0)
}):Play()
end)
p7.MouseButton1Click:Connect(function()
if a0.minimized then return end
local p = workspace:FindFirstChild(P5); if p then p:Destroy() end
end)
end
local ok,Q2=pcall(c1)
Ha()
if not ok then
if D8 then D8:Destroy() end
local L3="BeeField ["..N3.."] "..tostring(Q2)
warn(L3)
if pg then
local o0=Instance.new("ScreenGui",pg)
o0.DisplayOrder=500
local b=Instance.new("TextButton",o0)
b.Size=UDim2.new(0.8,0,0,90)
b.Position=UDim2.fromScale(0.1,0.12)
b.BackgroundColor3=Color3.fromRGB(75,25,25)
b.TextColor3=Color3.new(1,1,1)
b.TextWrapped=true
b.TextSize=16
b.Text=L3
b.Activated:Connect(function() o0:Destroy() end)
o0.Name="BeeFieldError"
o0:SetAttribute("BeeFieldManaged",true)
o0.ResetOnSpawn=false
end
end
