local Q3,pg,E8="Start"
local y3
local function Ja()
if y3 then y3:Destroy() y3=nil end
end
local function a5(l0,c0)
Q3=c0
local N0=l0:FindFirstChild(c0) or l0:WaitForChild(c0,15)
if not N0 and pg then
y3=Instance.new("ScreenGui")
y3.Name="BeeFieldLoading"
y3.ResetOnSpawn=false
y3.DisplayOrder=500
local n0=Instance.new("TextLabel",y3)
n0.Size=UDim2.fromOffset(330,36)
n0.Position=UDim2.fromOffset(12,90)
n0.BackgroundColor3=Color3.fromRGB(17,45,78)
n0.TextColor3=Color3.fromRGB(249,247,247)
n0.Text="BeeField • Đang chờ "..c0
y3.Parent=pg
end
if not N0 then N0=l0:WaitForChild(c0,75) end
Ja()
if not N0 then error("Thiếu "..c0.." sau 90 giây",0) end
return N0
end
local function i7(l0,c0)
local Z0=l0:FindFirstChild(c0)
if Z0 then return Z0 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function V0()
local Ka    = game:GetService("Players")
local v2        = game:GetService("UserInputService")
local p4 = game:GetService("TweenService")
local U2 = game:GetService("RunService")
local F8 = game:GetService("HttpService")
local y2
pcall(function() y2=game:GetService("VirtualInputManager") end)
local j0=Ka.LocalPlayer
Q3="LocalPlayer"
if not j0 then
local z3=os.clock()+60
repeat
task.wait(0.1)
j0=Ka.LocalPlayer
until j0 or os.clock()>=z3
if not j0 then error("LocalPlayer unavailable",0) end
end
pg=a5(j0,"PlayerGui")
local G8=pg:FindFirstChild("BeeFieldError")
if G8 and G8:GetAttribute("BeeFieldManaged")==true then G8:Destroy() end
local R5 = "HeadPlatform_" .. j0.UserId
local S5 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(17,45,78),Color3.fromRGB(249,247,247),Color3.fromRGB(63,114,175),Color3.fromRGB(26,65,107),Color3.fromRGB(52,94,142),Color3.fromRGB(219,226,239),Color3.fromRGB(21,55,94)}
local R3  = e0[3]
local p2 = e0[4]
local j7 = e0[3]
local k7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local S3 = {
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
local T5, l7 = {}, {}
local l1={byId={},extra={}}
function l1.texture(L1)
if type(L1)~="string" then return nil end
local n=L1:match("[?&]id=(%d+)") or L1:match("^rbxassetid://(%d+)$") or L1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function l1.insert(L1,c0,W1,A3)
local id=l1.texture(L1)
if not id then return end
if l1.byId[id] then return l1.byId[id] end
if A3 and #S3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=W1==true,emoji=""}
table.insert(S3,t)
l1.byId[id]=t
if A3 then l1.extra[id]=t.name end
T5[id]=t.priority or nil
if not A3 then l7[id]=t.name end
if l1.draw then l1.draw(t,#S3) end
return t
end
function l1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local H8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not H8 or not H8:IsA("Decal") then return end
local id=l1.texture(H8.Texture)
if not id or l1.byId[id] then return end
local z1=x:GetAttribute("TokenType")
if type(z1)~="string" or #z1>32 or z1=="" then z1=nil end
l1.insert(id,z1,false,true)
end
for _, t in ipairs(S3) do
if t.priority then
T5[t.id] = true
end
l7[t.id] = t.emoji .. " " .. t.name
end
local d1 = {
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
local I8 = a5(workspace,"Collectibles")
local La = a5(workspace,"Particles")
local m7 = i7(workspace,"NPCBees")
local U5 = i7(workspace,"HiddenStickers")
local b5 = i7(La,"WTs")
local q4 = i7(workspace,"Monsters")
local n7 = a5(j0,"CoreStats")
local r4 = a5(n7,"Pollen")
local V5 = a5(n7,"Capacity")
Q3="UI"
do
local V2=workspace:FindFirstChild("FlowerZones")
if V2 then
for c0,p0 in pairs(d1) do
local q2=V2:FindFirstChild(c0)
if q2 and q2:IsA("BasePart") then
p0.zone=q2
p0.pos=q2.Position
end
end
end
end
local function f2(d0, f0)
if not f0 then return false end
if f0.zone and f0.zone.Parent then
local q2=f0.zone
local p=q2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=q2.Size.X/2 and math.abs(p.Z)<=q2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-f0.pos.Y)>=15 then return false end
local Gd = math.abs(d0.X - f0.pos.X)
local Hd = math.abs(d0.Z - f0.pos.Z)
return Gd <= f0.sizeX / 2 and Hd <= f0.sizeZ / 2
end
local function c5(s0)
local d0 = s0.Position
for c0, p0 in pairs(d1) do
if f2(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function J8(s0)
local n, _ = c5(s0)
return n
end
function a0.formatAmount(n)
if not n then return "—" end
for _,W5 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return W5=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,W5) end
n=n/1000
end
return "999+ Qi"
end
local function m0(n0,E0)
if n0.Text~=E0 then n0.Text=E0 end
end
local function K8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function I0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function W2(k1, d0, A1, Id, Ma)
local s4 = Instance.new("Frame")
s4.Size = A1
s4.Position = d0
s4.BackgroundTransparency = 1
s4.Parent = k1
local q1 = Instance.new("Frame")
q1.Size = UDim2.new(1, 0, 1, 0)
q1.BackgroundColor3 = e0[5]
q1.BorderSizePixel = 0
q1.Parent = s4
I0(q1, 999)
local g2 = Instance.new("Frame")
g2.Size = UDim2.new(1, -4, 1, -4)
g2.BackgroundColor3 = e0[2]
g2.BorderSizePixel = 0
g2.AnchorPoint = Vector2.new(0, 0.5)
g2.Parent = q1
I0(g2, 999)
local L8 = Instance.new("UIAspectRatioConstraint", g2)
L8.AspectRatio = 1
L8.AspectType = Enum.AspectType.ScaleWithParentSize
L8.DominantAxis = Enum.DominantAxis.Height
local E0 = Id or false
local function Jd(on)
local Kd = q1.AbsoluteSize.X
local Ld  = q1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, Kd - Ld - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function M8(on, Md)
E0 = on
local Na  = Jd(on)
local Oa = on and e0[3] or e0[5]
if Md then
local i3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
p4:Create(g2,  i3, {Position = Na}):Play()
p4:Create(q1, i3, {BackgroundColor3 = Oa}):Play()
else
g2.Position = Na
q1.BackgroundColor3 = Oa
end
if Ma then Ma(E0) end
end
local T0 = Instance.new("TextButton")
T0.Size = UDim2.new(1, 0, 1, 0)
T0.BackgroundTransparency = 1
T0.Text = ""
T0.Parent = s4
T0.MouseButton1Click:Connect(function()
M8(not E0, true)
end)
task.defer(function()
M8(E0, false)
end)
return s4, function(Nd) M8(Nd, true) end
end
local function g1(k1, d0, A1, H0)
local b = Instance.new("TextButton", k1)
b.Position, b.Size, b.Text = d0, A1, H0
K8(b); return b
end
local function X5(k1, d0, A1, ph)
local b = Instance.new("TextBox", k1)
b.Position, b.Size = d0, A1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
K8(b); return b
end
local function Y5(k1, d0, A1, H0)
local l = Instance.new("TextLabel", k1)
l.Position, l.Size, l.Text = d0, A1, H0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
K8(l); return l
end
local function N8(k1, Od)
local u=UDim2.fromOffset
local N1=Instance.new("Frame",k1)
N1.Size=u(218,76)
N1.BackgroundColor3=e0[7]
N1.BorderSizePixel=0
I0(N1,10)
local Z5=e0[2]
local function n0(x,y,w,h,O0,A1,j3)
local l=Instance.new("TextLabel",N1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=O0;l.TextColor3=j3;l.TextSize=A1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
n0(13,6,130,28,Od,15,Z5)
local r0=n0(142,10,64,21,"",11,e0[2])
r0.TextXAlignment=Enum.TextXAlignment.Center
r0.BackgroundTransparency=0
I0(r0,7)
n0(13,38,90,28,"Locate",13,e0[6])
local q1=Instance.new("TextButton",N1)
q1.Size=u(48,24);q1.Position=u(158,40)
q1.Text="";q1.AutoButtonColor=false;q1.BackgroundColor3=e0[5]
I0(q1,12)
local g2=Instance.new("Frame",q1)
g2.Name="Thumb";g2.Size=u(18,18);g2.Position=u(3,3)
g2.BackgroundColor3=e0[2];g2.BorderSizePixel=0
I0(g2,9)
return N1,r0,q1
end
local E1 = Instance.new("ScreenGui", pg)
E8=E1
E1.Name = "PlayerControlUI"; E1.ResetOnSpawn = false
do
local O8,P8={},{}
a0.markers=P8
function a0.connect(Pd,Qd)
table.insert(O8,Pd:Connect(Qd))
end
local function Rd()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(O8) do c:Disconnect() end
table.clear(O8)
for _,t4 in pairs(P8) do
t4.ind:Destroy()
end
table.clear(P8)
end
E1.Destroying:Connect(Rd)
E1:SetAttribute("BeeFieldManaged",true)
for _,i2 in ipairs(E1.Parent:GetChildren()) do
if i2~=E1 and i2.Name==E1.Name and i2:GetAttribute("BeeFieldManaged")==true then i2:Destroy() end
end
end
local T3 = Instance.new("Frame", E1)
T3.Size = UDim2.fromOffset(500,35)
T3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,Sd)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=Sd
a0.gradients[g]={a,b}
end
T3.BorderSizePixel=0
a0.shade(T3,1,3,8)
local O0 = Instance.new("TextLabel", T3)
O0.Size = UDim2.new(1,0,0,35); O0.Position = UDim2.new(0,0,0,0)
O0.BackgroundTransparency=1
O0.Text = "fnnguyen's Script - Bee Swarm Simulator  ·  Navy 61"
O0.TextColor3 = e0[2]; O0.Font = Enum.Font.GothamBold
O0.TextSize = 16; O0.TextTransparency = 0
O0.TextXAlignment = Enum.TextXAlignment.Left
local o7 = g1(O0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
o7.BackgroundColor3 = e0[1]; o7.Font = Enum.Font.GothamBold; o7.TextColor3=Color3.fromRGB(255,141,151)
local a6 = g1(O0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
a6.BackgroundColor3 = e0[1]; a6.Font = Enum.Font.GothamBold; a6.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",T3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local b6 = Instance.new("Frame", a0.body)
b6.Size = UDim2.new(1,0,0,30); b6.Position = UDim2.fromOffset(0,0)
b6.BackgroundColor3 = e0[7]; b6.BorderSizePixel = 0
local k3 = Instance.new("Frame", a0.body)
k3.Size = UDim2.new(1,0,0,270); k3.Position = UDim2.fromOffset(0,30)
k3.BackgroundColor3 = e0[1]; k3.BorderSizePixel = 0
a0.shade(k3,7,1,78)
local X1 = Instance.new("Frame", k3)
X1.Size=UDim2.fromScale(1,1);X1.BackgroundTransparency=1;X1.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
local F0=Instance.new("Frame",X1)
F0.Size=u(246,v[2]);F0.Position=u(12,v[1])
F0.BorderSizePixel=0;F0.BackgroundColor3=e0[7]
I0(F0,10)
local O0=Y5(F0,u(12,6),u(214,23),v[3])
O0.BackgroundTransparency=1;O0.TextXAlignment=Enum.TextXAlignment.Left
O0.TextColor3=e0[2];O0.TextSize=14
end
end
local U3 = Instance.new("Frame", X1)
U3.Name = "BeeContainer"
U3.Position=UDim2.fromOffset(270,12);U3.Size=UDim2.fromOffset(218,246)
U3.BackgroundTransparency = 1
local Q8 = Instance.new("UIListLayout", U3)
Q8.Padding=UDim.new(0,9);Q8.HorizontalAlignment=Enum.HorizontalAlignment.Center
Q8.SortOrder = Enum.SortOrder.LayoutOrder
local d5  = X5(X1, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local R8  = g1(X1, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local e5  = X5(X1, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local S8  = g1(X1, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local P0,f5,W0,j2={},{},{},nil
local function B3(k0)
if W0[k0]~=nil and P0.Parent and P0[k0]==W0[k0] then
P0[k0]=f5[k0]
end
if k0=="JumpPower" and j2~=nil then
if P0.Parent and P0.UseJumpPower then P0.UseJumpPower=j2 end
j2=nil
end
W0[k0],f5[k0]=nil,nil
end
function a0.releaseMovement()
B3("WalkSpeed")
B3("JumpPower")
end
local function Pa(k0,K2,E0,u4)
if not K2 then B3(k0);return end
if k0=="JumpPower" then
if j2==nil then j2=P0.UseJumpPower end
if not P0.UseJumpPower then P0.UseJumpPower=true end
end
local T8=P0[k0]
if T8~=W0[k0] then f5[k0]=T8;W0[k0]=nil end
if u4 or T8<E0 then
P0[k0]=E0
W0[k0]=P0[k0]
end
end
function a0.syncMovement(u4)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=j0.Character and j0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=P0 then
a0.releaseMovement()
P0=h
end
local K2=a0.speedOn
if K2 and a0.outsideOnly then
local l0=j0.Character:FindFirstChild("HumanoidRootPart")
K2=l0~=nil and c5(l0)==nil
end
Pa("WalkSpeed",K2,a0.walkSpeed,u4=="WalkSpeed")
Pa("JumpPower",a0.jumpOn,a0.jumpPower,u4=="JumpPower")
end
local u=UDim2.fromOffset
local function X0(y,n0,r1,T0,k0)
local l=Y5(X1,u(22,y),u(53,35),n0)
l.BackgroundTransparency=1;l.TextSize=13
r1.Position=u(77,y);r1.Size=u(70,35)
T0.Position=u(151,y);T0.Size=u(48,35)
local _,C3=W2(X1,u(205,y+7),u(40,20),true,function(on)
a0[k0]=on
a0.syncMovement()
end)
return C3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=X0(46,"Speed",d5,R8,"speedOn")
a0.setJump=X0(88,"Jump",e5,S8,"jumpOn")
d5.Text=tostring(a0.walkSpeed)
e5.Text=tostring(a0.jumpPower)
end
Y5(X1,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local c6=X5(X1,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
c6.Text=tostring(a0.khoangcachpart)
local Sa=g1(X1,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local Ta=g1(X1,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local p7=g1(X1,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({d5,e5,c6,R8,S8,Sa,Ta,p7}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
p7.BackgroundColor3=e0[1];p7.TextColor3=Color3.fromRGB(255,141,151)
local _, d6,    Td     = N8(U3, "Vicious Bee")
local _, U8,  Ud   = N8(U3, "Windy Bee")
local _, q7,   Vd = N8(U3, "Sticker")
local L2 = Instance.new("Frame", k3)
L2.Size = UDim2.new(1,0,1,0); L2.BackgroundTransparency = 1; L2.Visible = false
local D3 = Instance.new("Frame", L2)
D3.Position = UDim2.fromOffset(253,10); D3.Size = UDim2.fromOffset(115,40)
D3.BackgroundColor3 = e0[7]; D3.BorderSizePixel = 0
D3.BackgroundTransparency = 0.3; I0(D3)
local V3 = Instance.new("TextLabel", D3)
V3.Position = UDim2.fromOffset(5,0); V3.Size = UDim2.fromOffset(63,40)
V3.BackgroundTransparency = 1; V3.Text = "Auto Farm"
V3.TextColor3 = e0[2]; V3.Font = Enum.Font.GothamBold
V3.TextSize = 11; V3.TextXAlignment = Enum.TextXAlignment.Left
local r2 = Instance.new("TextLabel", D3)
r2.Position = UDim2.fromOffset(69,7); r2.Size = UDim2.fromOffset(41,26)
r2.Text = "False"; r2.TextColor3 = e0[2]
r2.Font = Enum.Font.GothamBold; r2.TextSize = 11
r2.BackgroundColor3 = e0[1]; r2.BorderSizePixel = 0
I0(r2)
local g5 = g1(L2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
g5.BackgroundColor3 = e0[4]
local z0 = Instance.new("TextLabel", L2)
z0.Position = UDim2.new(0,253,0,100); z0.Size = UDim2.new(0.514,-20,0,25)
z0.BackgroundColor3 = e0[7]; z0.Text = "Mục tiêu: --"
z0.TextColor3 = e0[2]; z0.Font = Enum.Font.Gotham; z0.TextSize = 12
I0(z0)
local f6 = Instance.new("Frame", L2)
f6.Size = UDim2.new(0.486,0,1,0); f6.BackgroundTransparency = 1
local g6 = Instance.new("Frame", f6)
g6.Size = UDim2.new(1,0,0,30); g6.Position = UDim2.new(0,10,0,10)
g6.BackgroundTransparency = 1
local z2 = Instance.new("TextButton", g6)
z2.Size = UDim2.new(0.5,-5,1,0); z2.Position = UDim2.new(0,0,0,0)
z2.BackgroundColor3 = j7; z2.BorderSizePixel = 0
z2.Text = "Token"; z2.Font = Enum.Font.GothamBold
z2.TextSize = 13; z2.TextColor3 = e0[2]
I0(z2, 6)
local A2 = Instance.new("TextButton", g6)
A2.Size = UDim2.new(0.5,-5,1,0); A2.Position = UDim2.new(0.5,5,0,0)
A2.BackgroundColor3 = p2; A2.BorderSizePixel = 0
A2.Text = "Field"; A2.Font = Enum.Font.GothamBold
A2.TextSize = 13; A2.TextColor3 = e0[2]
I0(A2, 6)
local s2 = Instance.new("ScrollingFrame", f6)
s2.Size = UDim2.new(1,-20,0,210); s2.Position = UDim2.new(0,10,0,50)
s2.BackgroundColor3 = e0[1]; s2.BorderSizePixel = 0
s2.ScrollBarThickness = 6; s2.CanvasSize = UDim2.new(0,0,0,0)
I0(s2)
local h5 = Instance.new("UIGridLayout", s2)
h5.CellSize = UDim2.new(0,210,0,26)
h5.CellPadding = UDim2.new(0,4,0,4)
h5.HorizontalAlignment = Enum.HorizontalAlignment.Left
h5.SortOrder = Enum.SortOrder.LayoutOrder
local Ua = Instance.new("UIPadding", s2)
Ua.PaddingLeft = UDim.new(0,5); Ua.PaddingTop = UDim.new(0,4)
local t2 = Instance.new("ScrollingFrame", f6)
t2.Size = UDim2.new(1,-20,0,210); t2.Position = UDim2.new(0,10,0,50)
t2.BackgroundColor3 = e0[1]; t2.BorderSizePixel = 0
t2.ScrollBarThickness = 6; t2.CanvasSize = UDim2.new(0,0,0,0)
t2.Visible = false
I0(t2)
local i5 = Instance.new("UIGridLayout", t2)
i5.CellSize = UDim2.new(0,210,0,32)
i5.CellPadding = UDim2.new(0,4,0,4)
i5.HorizontalAlignment = Enum.HorizontalAlignment.Left
i5.SortOrder = Enum.SortOrder.LayoutOrder
local Va = Instance.new("UIPadding", t2)
Va.PaddingLeft = UDim.new(0,5); Va.PaddingTop = UDim.new(0,4)
function l1.draw(t,i)
local T0 = Instance.new("TextButton", s2)
T0.BackgroundColor3 = t.priority and R3 or p2
T0.BorderSizePixel = 0
T0.Text = t.name
T0.Font = Enum.Font.Gotham
T0.TextSize = 11
T0.TextColor3 = e0[2]
T0.TextXAlignment = Enum.TextXAlignment.Left
T0.LayoutOrder = i
I0(T0, 4)
local Wa = Instance.new("UIPadding", T0)
Wa.PaddingLeft = UDim.new(0,29)
Wa.PaddingRight = UDim.new(0,4)
T0.TextTruncate = Enum.TextTruncate.AtEnd
local a1 = Instance.new("ImageLabel")
a1.Name = "TokenIcon"
a1.BackgroundTransparency = 1
a1.AnchorPoint = Vector2.new(0,0.5)
a1.Position = UDim2.new(0,-25,0.5,0)
a1.Size = UDim2.fromOffset(21,21)
a1.ScaleType = Enum.ScaleType.Fit
a1.Active = false
a1.Image = t.id
a1.Parent = T0
T0.MouseButton1Click:Connect(function()
t.priority = not t.priority
T5[t.id] = t.priority or nil
T0.BackgroundColor3 = t.priority and R3 or p2
end)
end
for i,t in ipairs(S3) do l1.byId[t.id]=t;l1.draw(t,i) end
do
local c=I8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(l1.observe,x.Parent)
elseif x.Name=="C" then task.defer(l1.observe,x) end
end)
E1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(I8:GetChildren()) do l1.observe(x) end
end
h5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
s2.CanvasSize = UDim2.new(0,0,0, h5.AbsoluteContentSize.Y + 10)
end)
local Wd = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local r7 = {}
local function Xd(c0)
for _, n in ipairs(M1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(Wd) do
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
local Yd = Instance.new("UIPadding", fb)
Yd.PaddingLeft = UDim.new(0,33)
r7[n] = fb
fb.MouseButton1Click:Connect(function()
if Xd(n) then
table.clear(M1)
fb.BackgroundColor3 = p2
else
table.clear(M1)
table.insert(M1, n)
for c0, T0 in pairs(r7) do
T0.BackgroundColor3 = c0 == n and k7 or p2
end
end
end)
end
do
local Zd={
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
local Xa={}
local V2=workspace:FindFirstChild("FlowerZones")
for c0,T0 in pairs(r7) do
local a1=Instance.new("ImageLabel")
a1.Name="FieldIcon"
a1.BackgroundTransparency=1
a1.AnchorPoint=Vector2.new(0,0.5)
a1.Position=UDim2.new(0,-29,0.5,0)
a1.Size=UDim2.fromOffset(24,24)
a1.ScaleType=Enum.ScaleType.Fit
a1.Active=false
a1.Image=Zd[c0] or ""
a1.Parent=T0
Xa[c0]=a1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function Ya(E3,a1)
if not E3 then return false end
local X2=E3:FindFirstChild("FieldIcon") or E3:FindFirstChild("Icon") or E3
local L1
if X2:IsA("ImageLabel") or X2:IsA("ImageButton") then L1=X2.Image
elseif X2:IsA("Decal") then L1=X2.Texture
elseif X2:IsA("StringValue") then L1=X2.Value end
local id=L1 and l1.texture(L1)
if not id then return false end
a1.Image=id
if X2:IsA("ImageLabel") or X2:IsA("ImageButton") then
a1.ImageRectOffset=X2.ImageRectOffset
a1.ImageRectSize=X2.ImageRectSize
end
return true
end
local ae=game:GetService("ReplicatedStorage")
local Za={}
for _,l0 in ipairs({ae,j0.PlayerGui}) do
local Z0=l0:FindFirstChild("FieldIcons",true)
if Z0 then table.insert(Za,Z0) end
end
for c0,a1 in pairs(Xa) do
if Ya(V2 and V2:FindFirstChild(c0),a1) then continue end
for _,Z0 in ipairs(Za) do
if Z0 and Ya(Z0:FindFirstChild(c0),a1) then break end
end
end
end)
end
i5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
t2.CanvasSize = UDim2.new(0,0,0, i5.AbsoluteContentSize.Y + 10)
end)
z2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
s2.Visible = true; t2.Visible = false
z2.BackgroundColor3 = j7
A2.BackgroundColor3 = p2
end)
A2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
s2.Visible = false; t2.Visible = true
z2.BackgroundColor3 = p2
A2.BackgroundColor3 = k7
end)
local B2=Instance.new("ScrollingFrame",k3)
B2.Size=UDim2.fromScale(1,1)
B2.BackgroundTransparency=1
B2.BorderSizePixel=0
B2.Visible=false
B2.Active=true
B2.ScrollingDirection=Enum.ScrollingDirection.X
B2.CanvasSize=UDim2.fromOffset(1000,0)
B2.ScrollBarThickness=6
B2.ScrollBarImageColor3=e0[6]
local C2=Instance.new("Frame",B2)
C2.Size=UDim2.fromOffset(500,270)
C2.BackgroundTransparency=1
local g0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function B1(k1,x,y,w,h,l3,Z5)
local l=Y5(k1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),l3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=Z5 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=Z5 and 12 or 13
l.TextColor3=Z5 and e0[6] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function X0(x,y,k0,c0)
local F0=Instance.new("Frame",C2)
F0.Position=u(x,y); F0.Size=u(230,36); F0.BorderSizePixel=0
F0.BackgroundTransparency=1;F0.BackgroundColor3=p2; I0(F0,7)
B1(F0,10,0,k0=="petal" and 88 or 165,36,c0)
if k0=="petal" then
local j5=g1(F0,u(100,6),u(68,24),"config")
j5.TextSize=12
I0(j5,5)
ui.petalConfig=j5
end
if k0 then
local _,C3=W2(F0,u(178,8),u(40,20),false,function(v) g0[k0]=v end)
ui.set[k0]=C3
end
end
X0(12,7,"petal","Nhặt Petal")
B1(C2,36,42,152,20,"↳ Đào cây Petal")
local _,be=W2(C2,u(193,44),u(34,17),false,function(v) g0.digBloom=v end)
ui.set.digBloom=be
X0(12,70,"precise","Precise Bee")
B1(C2,36,99,148,20,"↳ Chỉ ô cuối")
local _,ce=W2(C2,u(193,101),u(34,17),false,function(v) g0.preciseLast=v end)
ui.set.preciseLast=ce
X0(12,118,"bubble","Chạm Bubble")
X0(256,7,"mobs","Giữ khoảng cách quái")
X0(256,49,"red","Né vùng đỏ")
X0(256,91,nil,"")
X0(12,160,nil,"Auto Sprinkler")
local function ab(k0,x,y,c0,lo,hi)
B1(C2,x+10,y,155,36,c0)
local r1=X5(C2,u(x+160,y+4),u(60,28),"")
r1.BackgroundColor3=e0[4]
local function h6(E0)
local n=tonumber(E0)
if n and n==n then g0[k0]=math.clamp(n,lo,hi) end
r1.Text=tostring(g0[k0])
end
ui.boxes[k0]=h6
h6(g0[k0])
r1.FocusLost:Connect(function() h6(r1.Text) end)
end
ab("gap",256,91,"Cách quái (stud)",6,36)
ab("radius",256,133,"Tầm nhặt (stud)",12,150)
X0(256,172,"balloon","Nộp cả Balloon")
ui.live=B1(C2,16,229,264,17,"Chờ Auto Farm",true)
local s7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local de,ee,i6=c:ToHSV()
local W3=de*360
if i6<=0.22 then return 11 end
if ee<0.16 then return i6>=0.72 and 1 or 10 end
if W3<15 or W3>=345 then return 2 end
if W3<43 then return 3 end
if W3<72 then return 4 end
if W3<158 then return 5 end
if W3<195 then return 6 end
if W3<253 then return 7 end
if W3<292 then return 8 end
return 9
end
local o0=Instance.new("Frame",C2)
o0.Size=UDim2.fromScale(1,1)
o0.BackgroundColor3=e0[1]
o0.BorderSizePixel=0
o0.Active=true
o0.ZIndex=30
o0.Visible=false
local V8={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local X3={}
local j2=g1(o0,u(16,12),u(320,32),"")
local Y2=g1(o0,u(346,12),u(136,32),"Xong")
local bb=B1(o0,16,184,468,28,"")
local k5=B1(o0,16,219,468,32,"",true)
k5.TextWrapped=true
j2.ZIndex=31;Y2.ZIndex=31;bb.ZIndex=31;k5.ZIndex=31
local l5=g1(o0,u(0,46),UDim2.new(1,0,1,-46),"")
l5.BackgroundTransparency=1
l5.AutoButtonColor=false
l5.ZIndex=32
l5.Visible=false
local m3=Instance.new("Frame",o0)
m3.Position=u(16,47)
m3.Size=u(320,110)
m3.BackgroundColor3=e0[4]
m3.BorderSizePixel=0
m3.ZIndex=33
m3.Visible=false
I0(m3,6)
local Z2={}
local function j6(F3)
m3.Visible=F3
l5.Visible=F3
j2.Text="Chế độ: "..V8[g0.petalMode]..(F3 and "  ▲" or "  ▼")
for i,X0 in ipairs(Z2) do
local v4=i==g0.petalMode
X0.Text=(v4 and "   ✓   " or "         ")..V8[i]
X0.BackgroundColor3=v4 and R3 or p2
end
end
local function G3()
local U0={}
for i,b in ipairs(X3) do
local on=g0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..s7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(U0,s7[i][1]) end
end
j6(false)
bb.Text=g0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or g0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
k5.Text=#U0>0 and table.concat(U0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(p0)
g0.petalMode=(p0.petalMode==2 or p0.petalMode==3) and p0.petalMode or 1
g0.petalColors={}
if type(p0.petalColors)=="table" then
for i=1,#s7 do
local k0=tostring(i)
if p0.petalColors[k0]==true then g0.petalColors[k0]=true end
end
end
G3()
end
for i,c in ipairs(s7) do
local b=g1(o0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
X3[i]=b
b.Activated:Connect(function()
local k=tostring(i)
g0.petalColors[k]=not g0.petalColors[k] or nil
G3()
end)
end
for i,n0 in ipairs(V8) do
local X0=g1(m3,u(4,4+(i-1)*35),u(312,32),n0)
X0.ZIndex=34
X0.TextXAlignment=Enum.TextXAlignment.Left
I0(X0,4)
Z2[i]=X0
X0.Activated:Connect(function()
g0.petalMode=i
G3()
end)
end
j2.Activated:Connect(function() j6(not m3.Visible) end)
l5.Activated:Connect(function() j6(false) end)
ui.petalConfig.Activated:Connect(function() j6(false);o0.Visible=true end)
Y2.Activated:Connect(function() j6(false);o0.Visible=false end)
ui.setPetalFilter({})
end
local t7 = false
local w4             = {}
local m5         = {}
local x4        = {}
local fe   = 3
local ge = 8
local _, he = W2(
C2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(i6)
t7 = i6
if i6 then
table.clear(m5)
table.clear(x4)
end
end
)
do
local ie = "Petal Wand"
local H3=Instance.new("Frame",L2)
H3.Position=UDim2.new(1,-125,0,10)
H3.Size=UDim2.fromOffset(115,40)
H3.BackgroundColor3=D3.BackgroundColor3
H3.BackgroundTransparency=0.3
H3.BorderSizePixel=0
I0(H3)
local y4=Instance.new("TextLabel",H3)
y4.BackgroundTransparency=1
y4.Size=UDim2.fromOffset(62,22)
y4.Position=UDim2.fromOffset(5,1)
y4.Text="Auto Dig"
y4.Font=Enum.Font.GothamBold
y4.TextSize=12
y4.TextColor3=e0[2]
local n0 = Instance.new("TextLabel", H3)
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
local k6, B3
local function l6()
local up = B3
if not up then return true end
local ok = pcall(up)
if ok then B3 = nil end
return ok
end
local function i0()
local i2 = k6
k6 = nil
if i2 and i2 ~= coroutine.running() then pcall(task.cancel, i2) end
if not l6() then warn("Auto Dig: không nhả được input") end
if n0.Parent then r0("Tắt") end
end
local m6
local function n3(q2, je)
local u2 = q2.CFrame:PointToObjectSpace(je)
local u7 = q2.Size * 0.5
return math.abs(u2.X) <= u7.X and math.abs(u2.Z) <= u7.Z
and u2.Y >= -u7.Y - 3 and u2.Y <= u7.Y + 12
end
local function ke(e1)
local l0 = e1:FindFirstChild("HumanoidRootPart")
local V2 = workspace:FindFirstChild("FlowerZones")
if not l0 or not V2 then r0("Chờ vùng hoa") return false end
local d0 = l0.Position
if m6 and m6.Parent == V2 and n3(m6, d0) then return true end
m6 = nil
for _, q2 in ipairs(V2:GetChildren()) do
if q2:IsA("BasePart") and n3(q2, d0) then
m6 = q2
return true
end
end
r0("Ngoài ruộng")
return false
end
local function cb()
if not l6() then error("Input release failed") end
if a0.usingStation then r0("Tạm dừng");return end
local e1 = j0.Character
local Q0 = e1 and e1:FindFirstChildOfClass("Humanoid")
if not Q0 or Q0.Health <= 0 then r0("Chờ hồi sinh") return end
if not ke(e1) then return end
if v2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or v2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
r0("Tạm dừng")
return
end
local z4 = e1:FindFirstChild(ie)
if not z4 then r0("Chờ gậy") return end
local db = e1:FindFirstChildOfClass("Tool")
if db and db ~= z4 then r0("Tool khác") return end
if z4:IsA("Tool") then
if not z4.Enabled then r0("Chờ Tool") return end
r0("Tool")
B3 = function() z4:Deactivate() end
z4:Activate()
elseif z4:IsA("Accessory") then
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
B3 = mouse1release
mouse1press()
elseif click then
click()
return
else
B3 = function() y2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
y2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
end
else
r0("Sai loại gậy")
return
end
task.wait(0.05)
if not l6() then error("Input release failed") end
end
local W8,eb=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or W8 or b0<eb then return end
W8=true
eb=b0+math.max(0.15,g0.delay)
task.spawn(function()
local ok=pcall(cb)
if not ok then l6() end
W8=false
if not a0.digEnabled and a0.scriptEnabled then r0("Tắt") end
end)
end
local function le(K2)
a0.digEnabled=K2
i0()
if not K2 or not a0.scriptEnabled then return end
r0("Chuẩn bị")
k6 = task.defer(function()
task.wait(0.4)
while k6 == coroutine.running() and a0.scriptEnabled and E1.Parent do
local A4 = os.clock()
local ok = pcall(cb)
if not ok then
l6()
r0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, g0.delay - (os.clock() - A4)))
end
end
if k6 == coroutine.running() then i0() end
end)
end
r0("Tắt")
a0.stopDig = i0
E1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
i0()
end)
local _,me=W2(H3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, le)
ui.dig=me
do
local u=UDim2.fromOffset
local O1=Instance.new("Frame",B2)
O1.Size=u(500,262)
O1.Position=u(500,0)
O1.BackgroundTransparency=1
local function n6(k1,x,y,w,O0,to)
local b=g1(k1,u(x,y),u(w,24),O0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
I0(b,5)
b.Activated:Connect(function()
p4:Create(B2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
n6(C2,286,234,198,"Booster & Dispenser  ›",500)
n6(O1,14,234,92,"‹  Misc",0)
local gb={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function X8(k1,x,y,k0)
local _,C3=W2(k1,u(x,y),u(36,18),false,function(on)
g0[k0]=on
if not on and k0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[k0]=C3
end
local function Y1(y,O0,k0,b1,W0,hb)
local F0=Instance.new("Frame",O1)
F0.Size=u(468,36);F0.Position=u(14,y)
F0.BackgroundColor3=e0[7]
F0.BorderSizePixel=0;I0(F0,6)
B1(F0,10,0,122,36,O0,true)
local k5=B1(F0,138,0,184,36,"")
k5.TextSize=11
local j5=g1(F0,u(328,6),u(76,24),"config")
I0(j5,5)
X8(F0,420,9,k0)
local o0=Instance.new("Frame",O1)
o0.Size=u(500,260);o0.BackgroundColor3=e0[1]
o0.Active=true;o0.BorderSizePixel=0;o0.Visible=false
B1(o0,15,7,310,26,O0.."  /  Chọn máy",true)
local Y2=g1(o0,u(395,7),u(88,26),"Xong")
I0(Y2,4)
j5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=o0;o0.Visible=true
end)
Y2.Activated:Connect(function() o0.Visible=false end)
for i=b1,W0 do
local s=gb[i]
local x=(i-b1)<5 and 12 or 260
local Y8=40+((i-b1)%5)*35
local k="auto:"..s[1]
B1(o0,x,Y8,115,26,s[2]).TextSize=12
local v7=B1(o0,x+113,Y8,81,26,"Chưa rõ")
v7.TextSize=11
X8(o0,x+194,Y8+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=v7,booster=hb,master=k0}
end
if hb then
B1(o0,260,40,195,26,"Farm field được buff",true)
X8(o0,454,44,"followBoost")
local ib=B1(o0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
ib.TextWrapped=true;ib.TextSize=12
end
for j,n0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=g1(o0,u(14+(j-1)*126,222),u(118,28),n0)
I0(b,4)
b.Activated:Connect(function()
for i=b1,W0 do ui.set[ui.stations[i].key](j==1) end
end)
end
o0.ZIndex=40
for _,x in ipairs(o0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,n5=0,0
for i=b1,W0 do
local e=ui.stations[i]
if g0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then n5+=1 end
end
end
k5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,W0-b1+1,n5)
end
end
local ne=Y1(44,"Auto Booster","autoBooster",1,3,true)
local oe=Y1(86,"Auto Dispenser","autoDispenser",4,#gb,false)
function ui.stationCounts() ne();oe() end
ui.stationCounts()
ui.once=g1(O1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=R3;I0(ui.once,5)
ui.stationInfo=B1(O1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local R1 = Instance.new("Frame", k3)
R1.Size = UDim2.new(1,0,1,0); R1.BackgroundTransparency = 1; R1.Visible = false
a0.statsPage=Instance.new("Frame",k3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local pe={main=X1,farm=L2,stats=a0.statsPage,misc=B2,setting=R1}
local X3={}
local function jb(c0)
a0.activeTab=c0
for k0,O1 in pairs(pe) do
O1.Visible=k0==c0
X3[k0].BackgroundColor3=k0==c0 and e0[3] or e0[7]
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local k0=c0:lower()
local b=g1(b6,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
X3[k0]=b
b.MouseButton1Click:Connect(function() jb(k0) end)
end
jb("main")
end
local Z8, kb, o6
O0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
Z8 = true; kb = i.Position; o6 = T3.Position
end
end)
O0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then Z8 = false end
end)
a0.connect(v2.InputChanged,function(i)
if Z8 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - kb
T3.Position = UDim2.new(o6.X.Scale, o6.X.Offset+d.X, o6.Y.Scale, o6.Y.Offset+d.Y)
end
end)
local function I3(lb, mb)
lb.Text=mb and "Có mặt" or "Vắng"
lb.BackgroundColor3=mb and Color3.fromRGB(34,78,127) or e0[4]
end
local function a9()
for _, c in ipairs(q4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function qe()
local w = m7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function w7(p6)
if not p6:IsA("Model") then return nil end
if p6.PrimaryPart then return p6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = p6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(p6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function o5(u0)
local t4=a0.markers[u0]
if t4 then
a0.markers[u0]=nil
t4.ind:Destroy()
end
end
local function re(u0,O0,j3)
local b9=a0.markers[u0]
if b9 then
if b9.name.Text~=O0 then b9.name.Text=O0 end
return
end
local u=UDim2.fromOffset
local M2=Instance.new("Frame",E1)
M2.Name="LocateIndicator";M2.Size=u(144,40);M2.AnchorPoint=Vector2.new(0.5,0.5)
M2.Visible=false;M2.BorderSizePixel=0;M2.BackgroundTransparency=0.08
M2.BackgroundColor3=e0[1]
I0(M2,10)
local nb=Instance.new("UIStroke",M2)
nb.Color=j3;nb.Transparency=0.58
local function Y0(x,y,w,h,l3,A1,p5)
local l=Instance.new("TextLabel",M2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=l3;l.TextColor3=p5
l.TextSize=A1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local n6=Y0(5,8,24,24,"●",16,j3)
n6.TextXAlignment=Enum.TextXAlignment.Center
local c0=Y0(33,3,108,17,O0,12,Color3.new(1,1,1))
local S1=Y0(33,20,108,16,"",11,e0[6])
local q6=Instance.new("UIScale",M2);q6.Scale=0.82
p4:Create(q6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[u0]={ind=M2,arrow=n6,name=c0,distance=S1,updated=0}
end
a0.connect(U2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local ob=workspace.CurrentCamera
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for u0,m in pairs(a0.markers) do
if not u0.Parent then o5(u0);continue end
if not ob or not l0 then m.ind.Visible=false;continue end
local pt,q5=ob:WorldToScreenPoint(u0.Position)
local A1=E1.AbsoluteSize
local cx,cy=A1.X/2,A1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not q5 then
if dx==0 and dy==0 then dy=1 end
local pb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/pb,dy/pb
else dy-=36 end
local q0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(q0,1-math.exp(-24*dt)) or q0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=q5 and "●" or "➤"
m.arrow.Rotation=q5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(u0.Position-l0.Position).Magnitude)
end
end
end)
local function se()
for _, c in ipairs(q4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function qb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function te()
if not a0.scriptEnabled then return end
I3(d6, b5:FindFirstChild("WaitingThorn") ~= nil or a9())
I3(U8, qe())
local h1 = 0
for _, c in ipairs(U5:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
I3(q7, h1 > 0)
if h1 > 0 then q7.Text = tostring(h1) end
end
te()
local function c9()
local h1 = 0
for _, c in ipairs(U5:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
q7.Text = h1 > 0 and tostring(h1) or "0"
q7.BackgroundColor3=h1>0 and Color3.fromRGB(34,78,127) or e0[4]
end
c9()
a0.connect(U5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then c9() end end)
a0.connect(U5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then c9(); o5(c) end end)
a0.connect(b5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then I3(d6,true) end end)
a0.connect(b5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then o5(c); I3(d6,a9()) end end)
a0.connect(q4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not b5:FindFirstChild("WaitingThorn") then I3(d6,true) end
if string.find(ln,"windy") then qb() end
end
end)
a0.connect(q4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = w7(c); if bp then o5(bp) end
I3(d6, b5:FindFirstChild("WaitingThorn") ~= nil or a9())
end
if string.find(ln,"windy") then qb() end
end
end)
a0.connect(m7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then I3(U8,true) end end)
a0.connect(m7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then o5(c); I3(U8,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(S5.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function d9(N0)
local r5=a0.decals[N0]
if r5 and r5.part.Parent==N0 and r5.part.Name=="FrontDecal" and r5.part.Texture==r5.raw then return r5.id end
local f=N0:FindFirstChild("FrontDecal") or N0:FindFirstChild("BackDecal")
if not f then return nil end
local id=l1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[N0]={part=f,raw=f.Texture,id=id} end
return id
end
local function ue(on)
if on then
r2.Text = "True"; r2.BackgroundColor3 = Color3.fromRGB(34,78,127); r2.TextColor3=Color3.fromRGB(107,232,177)
g5.Text = "⏹ Tắt Auto Farm"; g5.BackgroundColor3 = e0[3]
else
r2.Text = "False"; r2.BackgroundColor3 = e0[1]; r2.TextColor3=Color3.fromRGB(255,141,151)
g5.Text = "▶ Bật Auto Farm"; g5.BackgroundColor3 = e0[4]
m0(z0,"Mục tiêu: --")
end
end
local ve = 2.5
local Z1 = false
local rb = 6
local r6 = Vector3.new(0, -100000, 0)
local function f9()
if V5.Value > 0 and r4.Value >= V5.Value then
Z1 = true
elseif r4.Value <= 0 then
Z1 = false
end
end
a0.connect(r4:GetPropertyChangedSignal("Value"),f9)
a0.connect(V5:GetPropertyChangedSignal("Value"),f9)
f9()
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
local h0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, d1["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, d1["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local sb = {
["Sunflower Field -> Dandelion Field"]  = h0[1],
["Sunflower Field -> Mushroom Field"]   = h0[1],
["Dandelion Field -> Mushroom Field"]   = h0[2],
["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Sunflower Field -> Spider Field"]        = h0[3],
["Sunflower Field -> Bamboo Field"]        = h0[3],
["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Dandelion Field -> Blue Flower Field"]   = h0[4],
["Dandelion Field -> Spider Field"]        = h0[5],
["Dandelion Field -> Bamboo Field"]        = h0[5],
["Dandelion Field -> Pineapple Patch"]     = h0[6],
["Mushroom Field -> Blue Flower Field"]    = h0[4],
["Mushroom Field -> Spider Field"]         = h0[5],
["Mushroom Field -> Bamboo Field"]         = h0[5],
["Mushroom Field -> Pineapple Patch"]      = h0[6],
["Blue Flower Field -> Spider Field"]      = h0[7],
["Blue Flower Field -> Bamboo Field"]      = h0[7],
["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Spider Field -> Bamboo Field"]           = h0[2],
["Spider Field -> Pineapple Patch"]        = { d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Bamboo Field -> Pineapple Patch"]        = { WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Blue Flower Field -> Strawberry Field"]  = h0[7],
["Spider Field -> Strawberry Field"]       = h0[2],
["Bamboo Field -> Strawberry Field"]       = h0[2],
["Pineapple Patch -> Strawberry Field"]    = h0[8],
["Strawberry Field -> Cactus Field"]       = h0[9],
["Strawberry Field -> Pumpkin Patch"]      = h0[9],
["Strawberry Field -> Pine Tree Forest"]   = h0[9],
["Strawberry Field -> Mountain Top Field"] = { WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
["Cactus Field -> Pumpkin Patch"]          = h0[2],
["Cactus Field -> Pine Tree Forest"]       = h0[2],
["Cactus Field -> Mountain Top Field"]     = h0[10],
["Pumpkin Patch -> Pine Tree Forest"]      = h0[2],
["Pumpkin Patch -> Mountain Top Field"]    = h0[10],
["Pine Tree Forest -> Mountain Top Field"] = h0[10],
["Rose Field -> Sunflower Field"]          = { WP.goc_rose_field },
["Rose Field -> Dandelion Field"]          = h0[11],
["Rose Field -> Mushroom Field"]           = h0[11],
["Rose Field -> Blue Flower Field"]        = { WP.goc_rose_field, WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Rose Field -> Spider Field"]             = h0[12],
["Rose Field -> Bamboo Field"]             = h0[12],
["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Rose Field -> Strawberry Field"]         = h0[12],
["Rose Field -> Cactus Field"]             = h0[13],
["Rose Field -> Pumpkin Patch"]            = h0[13],
["Rose Field -> Pine Tree Forest"]         = h0[13],
["Rose Field -> Mountain Top Field"]       = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
["Sunflower Field -> Cactus Field"]        = h0[14],
["Sunflower Field -> Pumpkin Patch"]       = h0[14],
["Sunflower Field -> Pine Tree Forest"]    = h0[14],
["Dandelion Field -> Cactus Field"]        = h0[15],
["Dandelion Field -> Pumpkin Patch"]       = h0[15],
["Dandelion Field -> Pine Tree Forest"]    = h0[15],
["Mushroom Field -> Cactus Field"]         = h0[15],
["Mushroom Field -> Pumpkin Patch"]        = h0[15],
["Mushroom Field -> Pine Tree Forest"]     = h0[15],
["Sunflower Field -> Strawberry Field"]    = h0[3],
["Dandelion Field -> Strawberry Field"]    = h0[5],
["Mushroom Field -> Strawberry Field"]     = h0[5],
["Pineapple Patch -> Cactus Field"]        = h0[16],
["Pineapple Patch -> Pumpkin Patch"]       = h0[16],
["Pineapple Patch -> Pine Tree Forest"]    = h0[16],
["Stump Field -> Sunflower Field"]         = h0[8],
["Stump Field -> Dandelion Field"]         = h0[8],
["Stump Field -> Mushroom Field"]          = h0[8],
["Stump Field -> Blue Flower Field"]       = h0[8],
["Stump Field -> Spider Field"]            = h0[8],
["Stump Field -> Bamboo Field"]            = h0[8],
["Stump Field -> Strawberry Field"]        = h0[8],
["Stump Field -> Pineapple Patch"]         = h0[2],
["Stump Field -> Cactus Field"]            = h0[8],
["Stump Field -> Pumpkin Patch"]           = h0[8],
["Stump Field -> Pine Tree Forest"]        = h0[8],
["Stump Field -> Rose Field"]              = h0[8],
["Stump Field -> Mountain Top Field"]      = h0[8],
["Stump Field -> Coconut Field"]           = h0[8],
["Stump Field -> Pepper Patch"]            = h0[8],
["Coconut Field -> Pepper Patch"]          = h0[2],
["Sunflower Field -> Coconut Field"]       = h0[2],
["Dandelion Field -> Coconut Field"]       = h0[2],
["Mushroom Field -> Coconut Field"]        = h0[2],
["Rose Field -> Coconut Field"]            = h0[2],
["Spider Field -> Coconut Field"]          = h0[2],
["Sunflower Field -> Pepper Patch"]        = h0[2],
["Mushroom Field -> Pepper Patch"]         = h0[2],
}
local tb = {
["Sunflower Field"]   = { WP.cong_1_sunflower },
["Dandelion Field"]   = h0[17],
["Mushroom Field"]    = h0[17],
["Clover Field"]      = { WP.gan_spawn_chung, d1["Dandelion Field"].pos },
["Spider Field"]      = h0[18],
["Strawberry Field"]  = h0[18],
["Bamboo Field"]      = h0[18],
["Pineapple Patch"]   = h0[19],
["Blue Flower Field"] = { WP.gan_spawn_chung, WP.dau_cong_5, WP.dau_blue_flower_field },
["Cactus Field"]      = h0[20],
["Pumpkin Patch"]     = h0[20],
["Pine Tree Forest"]  = h0[20],
["Rose Field"]        = { WP.cong_1_sunflower, WP.goc_rose_field },
["Mountain Top Field"]= { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
["Stump Field"]       = h0[19],
["Coconut Field"]     = h0[2],
["Pepper Patch"]      = h0[2],
["Ant Field"]         = h0[2],
}
local function we(ub, vb, s6)
local wb  = 1
local g9 = math.huge
for i, d0 in ipairs(ub) do
local d = (d0 - vb).Magnitude
if d < g9 then
g9 = d
wb  = i
end
end
local xe = (vb - s6).Magnitude
if xe < g9 then
return #ub + 1
end
return wb
end
local function h9(R0,d0,q0,t6)
if not R0 or #R0==0 then return {} end
if t6 then
local B4={}
for i=#R0,1,-1 do B4[#B4+1]=R0[i] end
R0=B4
end
local o3={}
for i=we(R0,d0,q0 or d0),#R0 do
if (R0[i]-d0).Magnitude>rb then o3[#o3+1]=R0[i] end
end
return o3
end
local function ye(a,b,d0)
local R0=sb[a.." -> "..b]
local B4=not R0 and sb[b.." -> "..a]
if not R0 and not B4 then return nil end
return h9(R0 or B4,d0,d1[b] and d1[b].pos,B4)
end
local function ze(c0,d0)
return h9(tb[c0],d0,d1[c0] and d1[c0].pos)
end
local function Ae(c0,d0)
local D2=j0:FindFirstChild("SpawnPos")
return h9(tb[c0],d0,D2 and D2.Value.Position,true)
end
local x1=0
local function F1(h,r,G0,i0,u6,i9,x7,Be,Ce)
local E2=x1
local m1=1
local function J3()
return E2~=x1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (i0 and i0())
end
local function y7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function xb(s1,R0)
local y1,t1=1,false
local C4
if R0 then
C4=R0.Blocked:Connect(function(i) if i>=y1 then t1=true end end)
end
local function u1()
local z7
local K3=r.Position
local D4=K3
local function yb(b0)
local j9=a0.jumpOrigin
local p=r.Position
if j9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (j9.X-p.X)^2+(j9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(s1) do
y1=i
local q=wp.Position
local W0=i==#s1
local zb=wp.Action==Enum.PathWaypointAction.Jump
local C0,j1,s5=math.huge,os.clock(),0
local p3,k9=0,0
local A7=zb
local t5
local x0=q-r.Position
local v6=s1[i-1] and s1[i-1].Position or Ce or D4
local l9=s1[i+1] and s1[i+1].Position or Be
local Ab=false
local Y3=q-v6
local E4=math.sqrt(Y3.X^2+Y3.Z^2)
if l9 and E4>0.5 and not zb and not x7 then
local C1=l9-q
local De=Y3.X*C1.X+Y3.Z*C1.Z
Ab=De>0.96*E4*math.sqrt(C1.X^2+C1.Z^2) and math.abs(C1.Y)<6
end
while true do
if J3() or t1 then return false end
if y7(G0,u6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
z7=z7 or b0
if b0-z7>1.5 then return false end
U2.PreSimulation:Wait()
continue
elseif z7 then
return false
end
local d0=r.Position
local S0=q-d0
local d=math.sqrt(S0.X*S0.X+S0.Z*S0.Z)
local F2=h.FloorMaterial==Enum.Material.Air
local u5=W0 and u6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if Ab and (F2 or math.abs(S0.Y)<5.5) and S0.Y<=3 then
local Bb=-(Y3.X*S0.X+Y3.Z*S0.Z)/E4
local Ee=math.abs(Y3.X*S0.Z-Y3.Z*S0.X)/E4
if Bb>=0 and Bb<24 and Ee<=4 then
h:MoveTo(l9)
if W0 then return true end
break
end
end
local B7=false
do
local dx,dz=d0.X-K3.X,d0.Z-K3.Z
local t=math.clamp(((q.X-K3.X)*dx+(q.Z-K3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-K3.X-t*dx,q.Z-K3.Z-t*dz
B7=x*x+z*z<=u5*u5 and (math.abs(S0.Y)<=5.5 or (F2 and S0.Y<0))
end
local F4=x0.X*S0.X+x0.Z*S0.Z<=0
if W0 and F2 and (t5 or B7 or d<=u5 or (F4 and d<=u5+3)) then
t5=t5 or b0
if b0-t5>2 then return false end
h:Move(Vector3.zero,false)
K3=d0
U2.PreSimulation:Wait()
continue
end
if W0 and (t5 or (B7 and F4)) then
if math.abs(S0.Y)<=5.5 and d<=u5+(x7 and 1.5 or 2) then return true end
t5=nil
end
if (not W0 and B7) or y7(q,u5) then
if A7 and not F2 and not W0 then
h:MoveTo(s1[i+1].Position)
yb(b0)
end
break
end
if F2 then
p3,k9=0,0
elseif d<C0-0.45 then
C0,j1,s5=d,b0,0
elseif b0-j1>1.45 then
return false
elseif (s5==0 and b0-j1>0.32) or (s5==1 and b0-j1>0.88) then
p3,k9=(x7 or s5==0) and 0 or m1*0.6,b0+0.25
m1=-m1
s5+=1
A7=s5==1
end
if b0>=k9 then p3=0 end
local x,z=S0.X,S0.Z
if d<0.5 then
local Cb=s1[i+1] and s1[i+1].Position or G0
x,z=Cb.X-d0.X,Cb.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local v5=math.max(0.001,math.sqrt((x*x+z*z)*(1+p3*p3)))
local G4=Vector3.new((x-z*p3)/v5,0,(z+x*p3)/v5)
h:MoveTo((x7 or W0 or F2) and p3==0 and d>=0.5 and q or d0+G4*math.clamp(d,8,20))
if A7 and not F2 then
yb(b0)
A7=false
end
K3=d0
U2.PreSimulation:Wait()
end
end
if y7(G0,u6) then h:MoveTo(G0);return true end
return false
end
local ok,o3=pcall(u1)
if (not ok or not o3) and r.Parent and h.Health>0 and E2==x1 and j0.Character==r.Parent then h:Move(Vector3.zero,false) end
if C4 then C4:Disconnect() end
if not ok then warn("BeeField travel",o3) end
return ok and o3
end
if J3() then return false end
if y7(G0,u6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not i9 then
for w5=1,3 do
if J3() then return false end
local R0
local ok,s1=pcall(function()
R0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=w5==1 and 8 or 5
})
R0:ComputeAsync(r.Position,G0)
if R0.Status==Enum.PathStatus.Success then return R0:GetWaypoints() end
end)
local Db=false
if ok and s1 and #s1>0 and not J3() then
if (s1[#s1].Position-G0).Magnitude>u6 then table.insert(s1,{Position=G0}) end
Db=xb(s1,R0)
end
if R0 then R0:Destroy() end
if Db then return true end
if J3() then return false end
if not ok or not s1 or #s1==0 then break end
end
end
if J3() then return false end
return xb({{Position=G0}},nil)
end
local function m9(h,r,G0,i0)
return F1(h,r,G0,i0,4,false)
end
function a0.climbStump(h,r,i0)
local function G1(q,Q3,n9)
if i0() then return false end
m0(z0,"Stump Field • "..Q3)
return F1(h,r,q,i0,2.4,not n9,true)
end
local function w6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function x6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if w6(p)==0 then
if not G1(WP.chan_cau_thang_10,"Chân dốc",true) then
if i0() or w6(r.Position)==0 then return false end
end
p=r.Position
end
if w6(p)==1 then
if not G1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (w6(p)==2 and p.X<218 and p.Z>42) then
if not G1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if w6(p)~=2 then return false end
if not G1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for w5=1,2 do
if i0() then return false end
if x6() then return true end
if i0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,G0,N2)
local C7=c0=="Pepper Patch"
local y6=Vector3.new(-365.53,97.8,485.64)
if not C7 and c0~="Coconut Field" then return false end
local E2=x1
local function i0()
return x1~=E2 or N2() or not a0.scriptEnabled or not r.Parent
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
local function Fe()
local o9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Eb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local b1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then b1=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then b1=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then b1=2 end
for i=b1,#o9 do
local q=o9[i]
if i0() then return false end
m0(z0,c0.." • Bậc đá "..i.."/4")
if not Eb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local D7=Vector3.new(-272,5,318)
if not G1(D7.X,D7.Y,D7.Z,"Chân đá") and (i0() or (r.Position-D7).Magnitude>9) then return false end
m0(z0,c0.." • Bậc đá 1/4")
end
local V0,Z3=os.clock(),-math.huge
local C0,Fb=math.huge,V0
while not Eb(q) do
if i0() then return false end
local b0=os.clock()
if b0-V0>5 or (i>1 and r.Position.Y<o9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local S0=q-r.Position
local S1=math.sqrt(S0.X^2+S0.Z^2)
h:MoveTo(q)
if S1<C0-0.5 then C0,Fb=S1,b0 end
local Gb=b0-Fb>=0.35
local Y2=S1<22 or (i==1 and S1<=28)
if S0.Y>3 and (Y2 or (Gb and S1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-Z3>0.32 then
Z3=b0
h.Jump=true
if Gb then
m0(z0,c0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
U2.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not Fe() or i0() then return false end
p=r.Position
end
local function Ge()
if not G1(-328,50,398,"Đến khe đá") or i0() then return false end
m0(z0,c0.." • Nhảy khe đá")
local Hb=Vector3.new(-339,81.5,455)
local Ib=Vector3.new(0,0,1)
local k0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function Jb()
if not i0() then h:Move(Ib,false) end
end
local He=pcall(function()
U2:BindToRenderStep(k0,Enum.RenderPriority.Input.Value+1,Jb)
end)
local ok,w2=pcall(function()
local V0=os.clock()
local Z3=V0-1
local Kb,j1,Lb=r.Position.Y,V0,r.Position.Z
while not i0() do
local b0,d0=os.clock(),r.Position
local x2=h.FloorMaterial~=Enum.Material.Air
if x2 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>Kb+1 then Kb,j1=d0.Y,b0 end
if d0.Z>Lb+0.8 then Lb,j1=d0.Z,b0 end
if b0-V0>9 or b0-j1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Hb.X-d0.X)/math.max(5,Hb.Z-d0.Z),-0.85,0.85)
elseif b0-j1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-j1)*7),-0.95,0.95)
end
Ib=Vector3.new(dx,0,1).Unit
Jb()
if x2 and d0.Z>=403 and d0.Z<432 and b0-Z3>=0.23 then
Z3=b0
h.Jump=true
end
U2.PreSimulation:Wait()
end
return false
end)
if He then U2:UnbindFromRenderStep(k0) end
if not ok then warn("BeeField gap",w2) end
if not i0() then h:Move(Vector3.zero,false) end
return ok and w2
end
local z6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
z6=Ge()
if i0() then return false end
p=r.Position
if not z6 then a0.gapRetry=os.clock()+20 end
end
if z6 and C7 then a0.middleRoot,a0.middleTrip=r,x1 end
local Mb=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not z6 and not Mb and (p.Y<64 or p.Z<385) then
if not G1(-368,50,385,"Cổng 35") then return false end
if not G1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Mb then
if not G1(-423,50,405,"Chân bậc phải") then return false end
end
local function Nb(x,y,z,n0)
m0(z0,c0.." • "..n0)
local q0=Vector3.new(x,y,z)
local V0,Z3=os.clock(),-math.huge
while not i0() do
local b0=os.clock()
local S0=q0-r.Position
local L3=h.FloorMaterial~=Enum.Material.Air
if L3 and math.abs(S0.Y)<3 and S0.X^2+S0.Z^2<=12 then return true end
if b0-V0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(q0)
if L3 and S0.Y>3 and b0-Z3>=0.3 then
Z3=b0
h.Jump=true
end
U2.PreSimulation:Wait()
end
return false
end
if not Nb(-427,59.6,419,"Bậc phải") then return false end
if not Nb(-425,71.5,435,"Bậc đầu") then return false end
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
if (r.Position-y6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not G1(y6.X,y6.Y,y6.Z,"Spirit Bear") then return false end
end
if i0() or h.FloorMaterial==Enum.Material.Air or (r.Position-y6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not G1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not G1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not z6 then
if p.Y>90 and not G1(-385,97.5,483,"Spirit Bear") then return false end
if not G1(-381,71.5,453,"Xuống Coconut") then return false end
if not G1(-332,81.5,452,"Mép bậc") then return false end
end
if i0() then return false end
m0(z0,"→ "..c0)
return F1(h,r,G0,i0,4,false)
end
local function p9(h,r,s1,G0,n0,N2,Ie)
local E2=x1
local function i0()
return E2~=x1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or j0.Character~=r.Parent or h.Health<=0 or (N2 and N2())
end
m0(z0,n0)
if Ie and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,i0) then
if not i0() then task.wait(0.45) end
return false
end
s1={WP.cong_10}
end
if F1(h,r,G0,i0,4,false) then return true end
if i0() then return false end
m0(z0,n0.." • Đổi tuyến")
local Je=r.Position
for i,p in ipairs(s1 or {}) do
if i0() then return false end
if (r.Position-G0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=rb then continue end
if not F1(h,r,p,i0,4,true,false,s1[i+1] or G0,s1[i-1] or Je) and not F1(h,r,p,i0,4,false) then break end
end
if i0() then return false end
local E7=F1(h,r,G0,i0,4,false)
if not E7 and not i0() then task.wait(0.4) end
return E7
end
function a0.field()
if a0.autoQuest then return a0.questField or M1[1] end
local b=a0.boost
if b and g0.followBoost and b.base==M1[1] and b.untilTime>os.clock() then return b.name end
return M1[1]
end
function a0.bagTrip(l0,Q0,f0)
local a3=not f0
local J3=false
local function F7()
if J3 then return true end
if a3 then return false end
local p=l0.Position
local z=f0.zone
local x,d,w,h
if z and z.Parent then
local v=z.CFrame:PointToObjectSpace(p)
x,d,w,h=v.X,v.Z,z.Size.X,z.Size.Z
else
x,d,w,h=p.X-f0.pos.X,p.Z-f0.pos.Z,f0.sizeX,f0.sizeZ
end
local dx=math.max(0,math.abs(x)-w/2)
local dz=math.max(0,math.abs(d)-h/2)
if dx*dx+dz*dz>144 then a3=true;return false end
local Ob=V5.Value
if Ob>0 and r4.Value<Ob then
J3=true
Z1=false
Q0:MoveTo(p)
return true
end
return false
end
local function q9(i0)
local V0=os.clock()
local x2
while not a3 do
if i0() or F7() then return false end
if a3 then break end
local b0=os.clock()
if Q0.FloorMaterial~=Enum.Material.Air then
x2=x2 or b0
if b0-x2>=0.35 then break end
else
x2=nil
end
if b0-V0>=2 then break end
task.wait(0.05)
end
return true
end
return F7,q9,function() a3=true end
end
local function Pb()
local c0=a0.field()
return c0,d1[c0]
end
local function x5()
y2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
y2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function Ke(H1, r9)
H1    = H1    or 3
r9 = r9 or 0.3
for i = 1, H1 do
x5()
task.wait(r9)
end
end
local function Qb(Q0, s0)
local D2 = j0:FindFirstChild("SpawnPos")
if not D2 then return end
if (D2.Value.Position - r6).Magnitude > 0.1 then return end
local Le = workspace:WaitForChild("HivePlatforms")
for _, a4 in ipairs(Le:GetChildren()) do
if not a0.autoFarm then return end
local H4 = a4:FindFirstChild("PlayerRef")
if H4 and H4.Value == j0.Name then
local A6 = a4:FindFirstChild("Platform")
if A6 then m9(Q0, s0, A6.Position, nil) end
return
end
if H4 and H4.Value ~= nil and H4.Value ~= "" then continue end
local A6 = a4:FindFirstChild("Platform")
if not A6 then continue end
if not m9(Q0, s0, A6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
Ke(1, 0.3)
if (D2.Value.Position - r6).Magnitude > 0.1 then
print("✅ Claimed:", a4.Name); return
end
if H4 and H4.Value == j0.Name then
print("✅ Claimed (ref):", a4.Name); return
end
end
end
local function s9(K0)
if K0:IsA("BasePart") then return K0.Position end
if K0:IsA("Model") then
if K0.PrimaryPart then return K0.PrimaryPart.Position end
local bp = K0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, Me = pcall(function() return K0:GetPivot().Position end)
return ok and Me or nil
end
return nil
end
local function Rb(K0)
local b4 = K0:FindFirstChild("Owner") or K0:FindFirstChild("Player")
if b4 then
if b4:IsA("ObjectValue") then return b4.Value == j0 end
if b4:IsA("StringValue") then return b4.Value == j0.Name end
if b4:IsA("IntValue") or b4:IsA("NumberValue") then return b4.Value == j0.UserId end
end
local t9 = K0:GetAttribute("Owner") or K0:GetAttribute("UserId")
if t9 ~= nil then
return t9 == j0.Name or t9 == j0.UserId
end
return nil
end
local function Ne(i1, J0)
local I4 = workspace:FindFirstChild("Gadgets")
if not I4 then return false end
local B6 = w4[J0]
if B6 then
for i = #B6, 1, -1 do
local G7 = B6[i]
if not G7 or not G7.Parent or G7.Parent ~= I4 then
table.remove(B6, i)
else
local d0 = s9(G7)
if d0 and f2(d0, i1) then
return true
end
end
end
if #B6 == 0 then w4[J0] = nil end
end
for _, s in ipairs(I4:GetChildren()) do
if Rb(s) == true then
local d0 = s9(s)
if d0 and f2(d0, i1) then
w4[J0] = w4[J0] or {}
if not table.find(w4[J0], s) then
table.insert(w4[J0], s)
end
return true
end
end
end
return false
end
local function Oe(Q0, s0, i1, J0)
if not t7 then return end
if Ne(i1, J0) then
x4[J0] = 0
m5[J0]  = nil
return
end
if (x4[J0] or 0) >= fe then return end
local Sb = m5[J0]
if Sb and os.clock() < Sb then return end
local I4 = workspace:FindFirstChild("Gadgets")
if not I4 then return end
local G2 = i1.pos
if (s0.Position - G2).Magnitude > 8 then
local E7 = m9(Q0, s0, G2, function()
return not a0.autoFarm or not t7 or a0.field()~=J0 or Z1 or Q0.Health <= 0
end)
if not E7 then return end
end
local M3 = {}
for _, K0 in ipairs(I4:GetChildren()) do
M3[K0] = true
end
y2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
y2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local H7 = {}
local z3 = os.clock() + 1.0
while os.clock() < z3 do
task.wait(0.1)
if not s0 or not s0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(Q0,s0) then break end
for _, K0 in ipairs(I4:GetChildren()) do
if not M3[K0] and Rb(K0) ~= false then
local d0 = s9(K0)
if d0 and f2(d0, i1) and (d0 - s0.Position).Magnitude <= 18 then
table.insert(H7, K0)
end
end
end
if #H7 > 0 then break end
end
if #H7 > 0 then
w4[J0]      = H7
x4[J0] = 0
m5[J0]  = nil
else
x4[J0] = (x4[J0] or 0) + 1
m5[J0]  = os.clock() + ge
end
end
local y5      = {}
local I7 = true
local Tb = nil
for _,t in ipairs(S3) do if not l1.extra[t.id] then l7[t.id]=t.name end end
local z5 = I8
local c4={}
do
local H2=setmetatable({},{__mode="k"})
local Pe={10,45,math.huge}
local function t4(t)
local a=H2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or d9(t)~=a.id then
H2[t]=nil
return nil
end
end
return a
end
function c4.allowed(t,b0)
if not t or t.Parent~=z5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=t4(t)
if a and b0<a.untilTime then return false end
local u9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if u9 and u9:IsA("Decal") then
if u9.Transparency>=0.99 then
local t6=t:FindFirstChild("BackDecal")
if not t6 or not t6:IsA("Decal") or t6.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function c4.mark(t,d4)
if t.Parent~=z5 then return end
local a=t4(t) or {id=d9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=d4 and math.huge or os.clock()+Pe[math.min(a.tries,3)]
H2[t]=a
end
function c4.remove(t) H2[t]=nil end
end
local function Qe()
table.clear(y5)
local J0 = a0.field()
if not J0 then return end
local i1 = d1[J0]
if not i1 then return end
for _, N0 in ipairs(z5:GetChildren()) do
if N0.Name == "C" and N0:IsA("BasePart") and f2(N0.Position, i1) then
y5[N0] = true
end
end
I7 = false
end
a0.connect(z5.ChildAdded,function(N0)
if N0.Name ~= "C" or not N0:IsA("BasePart") then return end
local J0 = a0.field()
if not J0 then return end
local i1 = d1[J0]
if i1 and f2(N0.Position, i1) then
y5[N0] = true
end
end)
a0.connect(z5.ChildRemoved,function(N0)
y5[N0] = nil
a0.decals[N0]=nil
c4.remove(N0)
end)
local A0={}
Q3="Misc"
local function Re()
local A5,t1,J4={}, {}, {}
local C6,Ub={},{}
local v9=La
local P0,j1,C0,Vb,e4,D6,h1,Wb=nil,0,math.huge,0,nil,{},0,0
local J7=0
local function D1(p) return Vector3.new(p.X,0,p.Z) end
local function v1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local B5,f4,K4={},{},{}
local K7=setmetatable({},{__mode="k"})
local q3=setmetatable({},{__mode="k"})
local L0,b3
local function L7(p,b0,n1)
for _,b in ipairs(f4) do
if n1 and b.plant==n1 then return b end
end
local b={p=p,t=b0,plant=n1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(f4,b)
return b
end
local function Se(x,p,b0)
if q3[x] then return q3[x] end
local k2,T1=nil,math.huge
for n1,G2 in pairs(K4) do
local d=v1(p,G2)
if d<12 and d<T1 and math.abs(G2.Y-p.Y)<40 then
k2,T1=n1,d
end
end
if k2 then q3[x]=L7(K4[k2],b0,k2);return q3[x] end
for _,b in ipairs(f4) do
local d=v1(p,b.p)
if math.abs((B5[x] or b0)-b.t)<1.4 and d<T1 and d<(b.plant and 40 or 22) then
k2,T1=b,d
end
end
q3[x]=k2 or L7(p,b0,nil)
return q3[x]
end
local E6=setmetatable({},{__mode="k"})
local Xb=0
local function Te(b0)
for x,E3 in pairs(E6) do
local D4=E3.origin
if not x.Parent then
E6[x]=nil
elseif not x:IsDescendantOf(E3.plant) or v1(x.Position,D4)>3.5
or x.Position.Y-D4.Y>3.5 then
A5[x]="petal"
B5[x]=b0
E6[x]=nil
q3[x]=L7(E3.center,b0,E3.plant)
end
end
end
local function Ue(b0)
if b0<Xb then return end
Xb=b0+0.10
Te(b0)
for i=#f4,1,-1 do
if b0-f4[i].t>12 then table.remove(f4,i) end
end
local g4=workspace:FindFirstChild("Happenings")
local Y1=g4 and g4:FindFirstChild("PoppablePlants")
if not Y1 then return end
for _,n1 in ipairs(Y1:GetChildren()) do
if n1.Name=="Bloom" then
local G2=n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")
if G2 and G2:IsA("BasePart") then
K4[n1]=G2.Position
for _,u0 in ipairs(n1:GetDescendants()) do
if u0.Name=="Petal" and u0:IsA("BasePart") and not E6[u0] and not A5[u0] then
E6[u0]={origin=u0.Position,center=G2.Position,plant=n1}
end
end
end
end
end
for n1,p in pairs(K4) do
if n1.Parent~=Y1 or not (n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")) then
L7(p,b0,n1)
K4[n1]=nil
end
end
end
local function Ve(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(z5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(v9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local M7=setmetatable({},{__mode="k"})
local Yb={}
local We={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function Zb(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local v0=x
local L4=false
for _=1,4 do
if not v0 or v0==v9 or v0==workspace or v0.Name=="Crosshairs" then break end
for _,k0 in ipairs(We) do
local E0=v0:GetAttribute(k0)
local M4=v0:FindFirstChild(k0)
if M4 and M4:IsA("ValueBase") then
local v=M4.Value
if v==nil or not (v==j0 or v==j0.Character or v==j0.Name or tonumber(v)==j0.UserId) then return false end
L4=true
end
if E0~=nil then
if E0~=j0.Name and tonumber(E0)~=j0.UserId then return false end
L4=true
end
end
if L4 then return true end
v0=v0.Parent
end
return true
end
local function ac(x)
if M7[x] then return end
local b0=os.clock()
local f0=c5(x) or "_"
local Y1=Yb[f0]
local y1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if y1~=1 and y1~=2 and y1~=3 then y1=nil end
if not Y1 or b0-Y1.time>1.5 or Y1.n>=3 or (y1 and Y1.used[y1]) then
Y1={time=b0,n=0,used={}}
Yb[f0]=Y1
end
if not y1 then
y1=1
while Y1.used[y1] do y1+=1 end
end
Y1.used[y1]=true
Y1.n+=1
M7[x]={index=y1,group=Y1}
end
local function h4(x)
local k=Ve(x)
if k=="effect" then C6[x]=true
elseif k then
if k=="precise" and Zb(x) then ac(x) end
A5[x]=k;B5[x]=os.clock()
end
end
local function N7(x)
Ub[x]=nil;C6[x]=nil;A5[x]=nil;t1[x]=nil;D6[x]=nil;B5[x]=nil;M7[x]=nil
end
local O2={}
local function C5(l0)
if not l0 then return end
table.insert(O2,l0.DescendantAdded:Connect(h4))
table.insert(O2,l0.DescendantRemoving:Connect(N7))
for _,x in ipairs(l0:GetDescendants()) do h4(x) end
end
C5(v9)
for _,c0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
C5(workspace:FindFirstChild(c0))
end
local g4=workspace:FindFirstChild("Happenings")
if g4 then
local function bc(x)
if not x:IsA("BasePart") then return end
local k1=x.Parent
while k1 and k1~=g4 do
if k1.Name=="Bloom" then return end
k1=k1.Parent
end
h4(x)
end
table.insert(O2,g4.DescendantAdded:Connect(bc))
table.insert(O2,g4.DescendantRemoving:Connect(N7))
for _,x in ipairs(g4:GetDescendants()) do bc(x) end
end
table.insert(O2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then C5(x)
elseif x:IsA("BasePart") then h4(x) end
end))
table.insert(O2,workspace.ChildRemoved:Connect(N7))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then h4(x) end end
E1.Destroying:Connect(function()
for _,c in ipairs(O2) do c:Disconnect() end
table.clear(A5);table.clear(C6);table.clear(Ub);table.clear(t1);table.clear(B5);table.clear(K4);table.clear(f4)
end)
local function cc(p,r)
table.insert(J4,{p=D1(p),r=r})
end
local function Xe(d0,b0)
if b0<J7 then return end
J7=b0+0.075
table.clear(J4)
if g0.mobs then
for _,m in ipairs(q4:GetChildren()) do
local u0=m:IsA("BasePart") and m or w7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if u0 and (not h or h.Health>0) and math.abs(u0.Position.Y-d0.Y)<20 and v1(u0.Position,d0)<170 then
cc(u0.Position,g0.gap+1.5)
end
end
end
if g0.red then
for x in pairs(C6) do
if not x.Parent then C6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local dc=math.max(s.X,s.Z)
if dc<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local N4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if N4<=3 then
cc(x.Position,dc/2+2.5)
end
end
end
end
local function F6(p)
local v=math.huge
for _,h in ipairs(J4) do v=math.min(v,v1(p,h.p)-h.r) end
return v
end
local function i4(a,b)
if #J4==0 then return true end
local v=D1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(J4) do
local t=math.clamp(D1(h.p-a):Dot(v)/d,0,1)
if v1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function n3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and f2(p,f)
end
local function go(h,p,b0)
if not e4 or v1(e4,p)>0.8 or b0-Vb>0.32 then
h:MoveTo(p); Vb=b0; e4=p
end
end
function A0.escape(h,l0,f)
local b0,d0=os.clock(),l0.Position
Xe(d0,b0)
if F6(d0)>=0 then return false end
local I1,T1=d0,F6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if n3(p,f) then
local m=math.min(4,F6(p))-r*0.06
if m>T1 and F6(d0:Lerp(p,0.5))>=F6(d0)-0.1 then I1,T1=p,m end
end
end
if T1>1 then break end
end
P0=nil; go(h,I1,b0)
m0(z0,"Né nguy hiểm")
m0(ui.live,"Đang né  ·  "..#J4.." vùng")
return true
end
local c1,w9
local function ec()
c1=nil
L0=nil;b3=nil;P0=nil;e4=nil;J7=0
table.clear(t1);table.clear(D6);h1=0
end
A0.reset=ec
a0.avoidDuringMove=function(h,r)
if not g0.mobs and not g0.red then return false end
local _,f0=c5(r)
return A0.escape(h,r,f0)
end
function A0.tokenTurn()
if b3 then b3=nil end
end
function A0.safe(d0,p)
return not (g0.mobs or g0.red) or i4(d0,p)
end
local j4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function Ye(x,p,d0,L3,b0)
local a=K7[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
K7[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local N4=p.Y-L3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local I2=D1(d0-a.player)
local u2=D1(a.landing-a.player)
local x9=I2:Dot(I2)
if x9>0.0001 and x9<400 then
local u=math.clamp(u2:Dot(I2)/x9,0,1)
if (u2-I2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local Ze=math.clamp(N4/math.max(12,-a.v.Y),0,0.42)
local G6=D1(a.v)*Ze
if G6.Magnitude>9 then G6=G6*(9/G6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+G6,a.v.Y
end
local fc
local function af(f)
local D5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if D5 and a0.questField==D5.field and f==d1[D5.field] then
return true,D5.mode,D5.colors,D5.key
end
return g0.petal,g0.petalMode,g0.petalColors,nil
end
function A0.step(h,r,f,bf)
local H6,j2,r3,y9=af(f)
if y9~=fc then
L0=nil;b3=nil;J7=0;fc=y9
end
A0.preferred=nil
if not (g0.mobs or g0.red or H6 or g0.precise or g0.bubble) then
if P0 or L0 then ec() end
return false
end
local d0,b0=r.Position,os.clock()
local z9=w9 or b0
local v6=c1 and b0-w9<0.25 and v1(d0,c1)<20 and c1 or d0
c1,w9=d0,b0
local I2=D1(d0-v6)
local function cf(p,x)
local V0=math.clamp(((B5[x] or z9)-z9)/math.max(0.001,b0-z9),0,1)
local t=math.clamp(D1(p-v6):Dot(I2)/math.max(0.001,I2:Dot(I2)),V0,1)
return v1(v6+I2*t,p)<1.75
end
local function F4(q,O4,gc)
local A3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local J1=q+O4*A3
if n3(J1,f) and i4(d0,J1) and (not gc or gc(d0,J1)) then return J1 end
A3*=0.5
end
return q
end
if H6 then Ue(b0) else L0=nil;b3=nil end
if (g0.mobs or g0.red) and A0.escape(h,r,f) then return true end
if not (g0.mobs or g0.red) then table.clear(J4) end
if not g0.precise and not H6 and not g0.bubble then return false end
if h1>0 and b0-Wb>5 then table.clear(D6);h1=0 end
if b3 and b0-b3>1.2 then b3=nil end
local I6,I1,z1,E5=math.huge
local l2,q0=0,nil
local J6,K6=nil,math.huge
local O7,P7=nil,math.huge
local A9=false
local L6={}
for x,k in pairs(A5) do
if not x.Parent then N7(x);continue end
if k=="petal" then
if not H6 or b3 or x.Transparency>=0.99 then continue end
local p=x.Position
local L3=f and f.pos.Y or d0.Y-3
if p.Y<L3-5 or p.Y>L3+85 or not n3(Vector3.new(p.X,L3,p.Z),f) then continue end
local v4=j2~=1 and r3[tostring(ui.petalColor(x.Color))]
if j2==3 and not v4 then continue end
local b=Se(x,p,b0)
if L0 and b~=L0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=Ye(x,p,d0,L3,b0)
if not q then continue end
if not n3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local f1=K7[x]
if f1.axis then
local Q7=D1(f1.point-d0)
if Q7:Dot(f1.axis)<=0 or b0>=f1.deadline then
f1.done=true
continue
end
if f1.refine and b0>f1.started+0.015 then
f1.refine=false
local R7=D1(q-d0)
if b0-f1.started<0.18 and Q7.Magnitude>3.5
and R7:Dot(f1.axis)>0.7*R7.Magnitude and i4(d0,q) then
f1.point=q
f1.axis=R7*(1/math.max(0.001,R7.Magnitude))
end
end
q=f1.point
end
if v1(d0,q)<=2.2 then
f1.done=true
continue
end
f1.landing,f1.player,f1.sampleTime=q,d0,b0
if L0==b then l2+=1 end
if (t1[x] or 0)>b0 then continue end
if not i4(d0,q) then continue end
local d=v1(d0,q)
local W1=j2==2 and v4==true
if (W1 and not A9) or (W1==A9 and d<I6) then
I6,I1,z1,E5,A9=d,x,k,b,W1
local O4=f1.axis or (D1(q-d0)*(1/d))
q0=F4(q,O4)
end
continue
end
if not g0[k] then continue end
local p=x.Position
if not n3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=v1(d0,p)
if k=="precise" then
if not Zb(x) then
table.insert(L6,p)
continue
end
ac(x)
if g0.preciseLast and M7[x].index~=3 then
table.insert(L6,p)
continue
end
if D6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>g0.radius and P0~=x and not (h1>0 and h1<3) then continue end
elseif k=="bubble" then
if d>g0.radius then continue end
else continue end
if (t1[x] or 0)>b0 then continue end
if cf(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
D6[x]=true;h1=g0.preciseLast and 3 or h1%3+1;Wb=b0
end
t1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not i4(d0,p) then continue end
if k=="precise" then
if d<P7 then O7,P7=x,d end
elseif d<K6 then J6,K6=x,d end
end
if L0 then
if l2>0 then L0.empty=nil else L0.empty=L0.empty or b0 end
if (L0.empty and b0-L0.empty>=0.38) or b0-L0.t>12 then
L0=nil;b3=b0;I1=nil
end
end
if O7 then
I1,z1,E5,q0=O7,"precise",nil,O7.Position
if #L6>0 then
local function S7(a,b)
local Y0=D1(b-a)
for _,p in ipairs(L6) do
local u=math.clamp(D1(p-a):Dot(Y0)/math.max(0.001,Y0:Dot(Y0)),0,1)
if u>0 and v1(a+Y0*u,p)<3.2 then return false end
end
return true
end
if not S7(d0,q0) then
local Y0=D1(q0-d0)
local p3=Vector3.new(-Y0.Z,0,Y0.X)*(1/math.max(1,Y0.Magnitude))
local B9,hc=nil,math.huge
for _,p in ipairs(L6) do
for _,u2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+p3*u2
local E4=v1(d0,q)+v1(q,q0)
if E4<hc and n3(q,f) and i4(d0,q) and i4(q,q0)
and S7(d0,q) and S7(q,q0) then B9,hc=q,E4 end
end
end
if B9 then q0=B9 else P0=nil;e4=nil;return false end
else
q0=F4(q0,D1(q0-d0)*(1/math.max(0.001,P7)),S7)
end
else
q0=F4(q0,D1(q0-d0)*(1/math.max(0.001,P7)))
end
else
if J6 and (not I1 or K6<I6) then
I1,z1,E5,q0,I6=J6,"bubble",nil,F4(J6.Position,D1(J6.Position-d0)*(1/math.max(0.001,K6))),K6
end
if I1 or L0 then
local k4,n,W1=A0.bestToken(r,f,bf)
if W1 and (not I1 or v1(d0,k4.Position)<=I6) then
A0.preferred={k4,n}
P0=nil;e4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not I1 then
P0=nil
if H6 and (y9 or g0.digBloom) and not L0 and not b3 and f then
local n1,ic,k2=nil,nil,math.huge
for T7,G2 in pairs(K4) do
local q=Vector3.new(G2.X,d0.Y,G2.Z)
local d=v1(d0,q)
if not T7.Parent or d>g0.radius or d>=k2 or not n3(q,f) or not i4(d0,q) then continue end
local jc=false
for _,b in ipairs(f4) do if b.plant==T7 then jc=true;break end end
if not jc and (t1[T7] or 0)<=b0 then n1,ic,k2=T7,q,d end
end
if n1 then
if A0.tree~=n1 or k2<A0.treeBest-0.6 then
A0.tree,A0.treeBest,A0.treeAt=n1,k2,b0
elseif b0-A0.treeAt>(k2<=4 and 12 or 2) then
t1[n1]=b0+5;A0.tree=nil;return false
end
m0(z0,"Đào cây Petal")
if k2>4 then go(h,ic,b0)
else a0.digBloomOnce(b0) end
return true
end
end
A0.tree=nil;e4=nil
return false
end
if E5 then L0=E5 end
if E5 then
local f1=K7[I1]
if not f1.axis then
local O4=D1(f1.landing-d0)
f1.axis=O4*(1/math.max(0.001,O4.Magnitude))
f1.point=f1.landing
f1.started=b0
f1.refine=f1.v.Magnitude<0.01
f1.deadline=b0+math.clamp(O4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
P0=I1
m0(z0,"Petal • "..math.floor(v1(d0,q0)).." stud")
go(h,q0,b0)
return true
end
local d=v1(d0,I1.Position)
if P0~=I1 or d<C0-0.6 then P0=I1;j1=b0;C0=d
elseif b0-j1>1.15 then t1[I1]=b0+1.2;P0=nil;e4=nil;return false end
m0(z0,j4[z1].." • "..math.floor(d).." stud")
go(h,q0,b0)
return true
end
end
Re()
do
local U1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local f0,q0,W0,y1,y0,C9=nil,nil,nil,0,0,0
local function S1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function A0.stopPatrol()
q0=nil
end
function A0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if f0~=f then f0,q0,y1=f,nil,0 end
local m1=math.clamp(h.WalkSpeed*0.13,4,12)
if q0 then
if S1(W0,p)>1 then W0,y0=p,b0 end
if S1(p,q0)>m1 and b0-y0<0.65 and A0.safe(p,q0) then
if b0-C9>0.45 then h:MoveTo(q0);C9=b0 end
return
end
q0=nil
end
for _,q6 in ipairs({0.29,0.15}) do
for _=1,#U1 do
y1=y1%#U1+1
local u2=U1[y1]
local q=Vector3.new(f.pos.X+u2[1]*f.sizeX*q6,p.Y,f.pos.Z+u2[2]*f.sizeZ*q6)
if S1(p,q)>m1+1 and f2(q,f) and A0.safe(p,q) then
q0,W0,y0,C9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function U7(s0,i1,df)
if I7 then Qe() end
local b0,d0=os.clock(),s0.Position
local C0,kc,W1,S1=nil,nil,false,math.huge
for N0 in pairs(y5) do
if not N0.Parent then y5[N0]=nil;continue end
if N0==df or not c4.allowed(N0,b0) then continue end
local p=N0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if W1 and d>=S1 then continue end
local id=d9(N0)
local D9=id~=nil and T5[id]==true
if (W1 and not D9) or (W1==D9 and d>=S1) then continue end
if f2(p,i1) and A0.safe(d0,p) then
C0,kc,W1,S1=N0,id,D9,d
end
end
if C0 then return C0,l7[kc] or (W1 and "⭐" or "🍯"),W1 end
return nil,nil,false
end
A0.bestToken=U7
local function ef()
local E9={}
local function P4(v) return Vector3.new(v.X,0,v.Z) end
local function ff(p,G0,c0)
local F9=G0.Y-p.Y
local G9=P4(G0-p).Magnitude
if G9<45 or G9>1100 then return nil end
if F9<=-32 then return "Glide" end
if c0=="Hive" or F9<24 then return nil end
local lc=workspace:FindFirstChild("Toys")
if not lc then return nil end
local C0,a4,T1=nil,nil,math.huge
for _,j3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local m2=lc:FindFirstChild(j3)
local B0=m2 and m2:FindFirstChild("Platform")
if not B0 or not B0:IsA("BasePart") then continue end
local I2=P4(B0.Position-p).Magnitude
local x6=B0.Position.Y-p.Y
if x6>22 or x6< -32 or I2>330 then continue end
local gf=P4(G0-B0.Position).Magnitude
local H9=I2+math.abs(x6)*2+gf*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and j3=="Red Cannon" then H9-=80 end
if H9<T1 and (I2<G9 or F9>70) then
C0,a4,T1=j3,B0,H9
end
end
return C0,a4
end
local function n9(h,r,B0,i0)
local function I9() return not B0.Parent or i0() end
if not F1(h,r,B0.Position,I9,3,false) or I9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not I9() and P4(B0.Position-r.Position).Magnitude<6 and math.abs(B0.Position.Y-r.Position.Y)<7
end
local function hf(h,r,G0,c0,M6,i0)
local V0=os.clock()
local D4=r.Position
local F2,F5=false,false
local x2
if M6 then x5() else h:Move(P4(G0-D4).Unit,false);h.Jump=true end
while not i0() and os.clock()-V0<32 do
local G5=os.clock()-V0
local p,v=r.Position,r.AssemblyLinearVelocity
local S0=P4(G0-p)
local N6=h.FloorMaterial==Enum.Material.Air
if N6 and (not M6 or p.Y-D4.Y>7 or v.Y>30) then F2=true end
if not F2 and G5>(M6 and 2.4 or 0.9) then break end
if F2 and not N6 then
x2=x2 or os.clock()
if os.clock()-x2>0.12 then break end
else x2=nil end
if F2 and N6 then
local N4=p.Y-G0.Y
local mc=P4(v)
local jf=v.Y< -1
local kf=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,N4)))/workspace.Gravity
local lf=(S0-mc*kf).Magnitude
local mf=M6 and N4>0 and lf<27 and S0.Magnitude>12
if not F5 and jf and N4>6 and not mf and not v2:GetFocusedTextBox() then
F5=true
y2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
y2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
m0(z0,"Dù • "..c0)
end
if F5 or not M6 then
local G4=S0-mc*0.14
h:Move(G4.Magnitude>2 and G4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return F2
end
function a0.airTravel(h,r,G0,c0,N2)
if not g0.air or os.clock()<(E9[c0] or 0) then return end
local function i0()
return not a0.scriptEnabled or not g0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or j0.Character~=r.Parent or N2()
end
if i0() or v2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local j2,B0=ff(r.Position,G0,c0)
if not j2 then return end
E9[c0]=os.clock()+25
local ok,nc=pcall(function()
m0(z0,B0 and ("Đến "..j2) or ("Bay về "..c0))
if B0 and not n9(h,r,B0,i0) then return false end
if i0() or v2:GetFocusedTextBox() then return false end
return hf(h,r,G0,c0,B0~=nil,i0)
end)
E9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",nc) end
if not i0() and (not ok or not nc) then z0.Text="Chuyển sang đường bộ" end
end
end
ef()
local function oc(G0)
local D0=workspace:FindFirstChild("Balloons")
local Z0=D0 and D0:FindFirstChild("HiveBalloons")
if not Z0 then return nil end
local J9,O6=0,false
for _,b in ipairs(Z0:GetChildren()) do
local l0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not l0 then O6=true; continue end
local S0=l0.Position-G0
if math.abs(S0.X)>14 or math.abs(S0.Z)>28 then continue end
local n0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
n0=n0:FindFirstChild(c0)
if not n0 then return nil end
end
local L1=n0.Text:gsub("<.->",""):match("^[^/]+") or ""
local V7=L1:match("[%d%.,]+")
if not V7 then return nil end
local P2=tonumber((V7:gsub("%D","")))
if not P2 then return nil end
J9+=P2
end
if O6 and J9==0 then return nil end
return J9
end
local function nf(Q4,K2,P2,b0,s3)
if Q4>0 then return false,nil end
if not K2 then return true,nil end
if P2~=0 then return false,nil end
s3=s3 or b0
return b0-s3>=3,s3
end
local function K9()
local pg=j0:FindFirstChildOfClass("PlayerGui")
local n2=pg and pg:FindFirstChild("ScreenGui")
local K1=n2 and n2:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox")
if not r1 or not K1.Visible then return nil end
local H0=r1.Text:lower()
if H0:find("stop making honey",1,true) then return "running" end
if H0:find("make honey",1,true) then return "start" end
end
local Q2 = false
do
local pc=game:GetService("ReplicatedStorage")
local R4,W7,H2,L9,M9
local function qc(c0)
local K0=pc:FindFirstChild(c0) or pc:FindFirstChild(c0,true)
if not K0 or not K0:IsA("ModuleScript") then return end
local ok,rc=pcall(require,K0)
if ok and type(rc)=="table" then return rc end
end
local function H5(K0,P6,k0)
if not K0 or type(K0[P6])~="function" then return end
local ok,v
if k0==nil then ok,v=pcall(K0[P6]) else ok,v=pcall(K0[P6],k0) end
if ok and type(v)=="table" then return v end
if k0==nil then ok,v=pcall(K0[P6],K0) else ok,v=pcall(K0[P6],K0,k0) end
if ok and type(v)=="table" then return v end
end
local function sc()
local E0=workspace:FindFirstChild("OsTime")
local n=E0 and tonumber(E0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function of()
local b0=os.clock()
if not L9 or b0-L9>15 then
L9=b0
R4=R4 or qc("ClientStatCache")
end
if g0.followBoost and not W7 and (not M9 or b0-M9>15) then
M9=b0
W7=qc("BuffTileModule")
end
local w1=H5(R4,"Get") or (R4 and R4.ToyTimes and R4) or {}
local H1=w1.ToyTimes
if type(H1)~="table" then H1=H5(R4,"Get","ToyTimes") end
if type(H1)=="table" and H1.ToyTimes then H1=H1.ToyTimes end
if type(H1)=="table" and not H1.CoreStats and not H1.Eggs then H2=H1 else H2=nil end
return w1
end
local function X7(e)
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
local pf,qf,rf=H0:match("(%d+)%s*h"),H0:match("(%d+)%s*m"),H0:match("(%d+)%s*s")
local t3=(tonumber(pf) or 0)*3600+(tonumber(qf) or 0)*60+(tonumber(rf) or 0)
if t3>0 then return t3 end
if H0:find("%d") or H0:find("wait") or H0:find("cooldown") or H0:find("require") then return end
if H0:find("use "..c0,1,true) or H0:find("use the "..c0,1,true) then return 0 end
end
local function sf(x0,b0)
local V1=X7(x0)
if V1 and V1<=3600 then
x0.wealthUntil=b0+V1
elseif not x0.wealthUntil then
x0.wealthUntil=b0+math.max(0,3600-time())
end
local y0=H2 and H2[x0.name]
if type(y0)=="table" then y0=y0.LastUse or y0.Time or y0.LastUsed end
y0=tonumber(y0)
if y0 and y0>1e12 then y0=y0/1000 end
if y0 and y0>b0-3600 and y0<=b0 and y0>(x0.wealthStamp or 0) then
x0.wealthStamp=y0
if not V1 then x0.wealthUntil=math.max(x0.wealthUntil,y0+3600) end
end
return math.clamp(math.ceil(x0.wealthUntil-b0),0,3600)
end
local function Q7(x0,m2,b0)
if x0.name=="Wealth Clock" then return sf(x0,b0) end
if not m2 or m2:FindFirstChild("CostType") or m2:FindFirstChild("CostAmount") then return end
local tc=m2:FindFirstChild("Cooldown")
local Y7=tc and tonumber(tc.Value)
if not Y7 or Y7<=0 then return end
local V1=X7(x0)
if V1 and V1>0 and V1<=Y7+1 then x0.observedUntil=b0+V1 end
if x0.observedUntil and x0.observedUntil>b0 then return math.ceil(x0.observedUntil-b0) end
local y0=H2 and H2[x0.name]
if y0==nil then
local Z0=j0:FindFirstChild("ToyTimes")
local v=Z0 and Z0:FindFirstChild(x0.name)
if v then y0=v.Value elseif H2 then return 0
elseif x0.knownUntil and x0.knownUntil>b0 then return math.ceil(x0.knownUntil-b0)
elseif V1==0 then return 0 else return end
end
if type(y0)=="table" then y0=y0.LastUse or y0.Time or y0.LastUsed end
y0=tonumber(y0)
if not y0 then return end
if y0==0 then return 0 end
if y0>1e12 then y0=y0/1000 end
if y0<1000000000 or y0>b0+10 then return end
x0.knownUntil=Y7+y0
return math.max(0,math.ceil(x0.knownUntil-b0))
end
local function uc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function Z7(t,b0)
if type(t)~="table" then return end
local J1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local V0=tonumber(t.TimerStart or t.StartTime or t.Start)
local t3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not J1 and V0 and t3 then J1=V0+t3 end
if J1 and J1>b0 and J1<b0+86400 then return J1 end
if V0 and t3 and V0>0 and V0<1000000000 and t3>0 and t3<=86400 then
local a8=workspace:FindFirstChild("ServerTime")
local t0=a8 and tonumber(a8.Value)
if t0 and t0>=V0 and t0<V0+t3 then return b0+V0+t3-t0 end
end
end
local function tf(w1,b0)
local C1={}
for c0 in pairs(d1) do
local n0=c0.." Boost"
local p0=type(w1.FieldBoosts)=="table" and w1.FieldBoosts[c0]
local b8=w1.ActiveBuffs or w1.Buffs
local J1=Z7(p0,b0) or Z7(type(b8)=="table" and b8[n0],b0)
if not J1 and W7 then
local c3=H5(W7,"GetBuffTile",n0)
J1=Z7(c3,b0) or Z7(c3 and c3.Timer,b0)
end
if J1 then C1[c0]=J1 end
end
return C1
end
local u3={}
local function G3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(of)
if ok then a0.machineStats=p0 else H2=nil end
a0.readingStats=false
end)
end
local w1=a0.machineStats or {}
local b0=sc()
local Z0=workspace:FindFirstChild("Toys")
local n5=false
for _,x0 in ipairs(ui.stations) do
local m2=Z0 and Z0:FindFirstChild(x0.name)
local B0=m2 and m2:FindFirstChild("Platform")
x0.pad=B0 and B0:IsA("BasePart") and B0 or nil
local cd=m2 and m2:FindFirstChild("Cooldown")
x0.free=m2 and (x0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not m2:FindFirstChild("CostType") and not m2:FindFirstChild("CostAmount")
x0.left=Q7(x0,m2,b0)
x0.sample=os.clock()
n5=n5 or x0.left~=nil
local r0=uc(x0.left)
if not x0.pad and x0.name~="Wealth Clock" then r0="Thiếu máy"
elseif x0.pad and not x0.free then r0="Bỏ qua"
elseif (x0.left or 0)==0 and (x0.retry or 0)>os.clock() then r0="Thử lại sau"
elseif x0.left==nil then r0=a0.usingStation==x0 and "Đang kiểm tra" or "Cần đến máy" end
m0(x0.clock,r0)
x0.clock.TextColor3=r0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if g0.followBoost then
local ok,b8=pcall(tf,w1,b0)
if ok then u3=b8 end
end
if a0.boost and (not g0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=M1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..uc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not n5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not g0.autoBooster and not g0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function o1(H0)
a0.note=H0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=H0
end
local function K2()
local n2=pg:FindFirstChild("ScreenGui")
local K1=n2 and n2:FindFirstChild("ActivateButton")
if K1 and K1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if g0[e.key] and g0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if K2() then
local ok,R2=pcall(G3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
o1("Không đọc được cooldown")
if not a0.stationError then warn(R2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local N9=0
local function vc(e)
return g0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not v2:GetFocusedTextBox() and X7(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function wc(e)
if not vc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return g0[e.master] and not (e.booster and a0.boost and g0.followBoost)
end
local function O9()
local u1=a0.oneShot
if not u1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
o1("Use All • Đã xác nhận "..u1.ok.."/"..u1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then O9();return end
if a0.usingStation then o1("Đang sử dụng máy, hãy đợi hoàn tất");return end
G3()
local u1={pending={},total=0,ok=0}
local U0=0
for _,e in ipairs(ui.stations) do
if g0[e.key] then U0+=1 end
if vc(e) then u1.pending[e]=true;u1.total+=1 end
end
if u1.total==0 then
o1(U0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=u1
ui.once.Text="Dừng Use All"
N9=0
end)
local function k2(r)
if Q2 or a0.usingStation or os.clock()<N9 then return end
if Z1 and a0.autoFarm then return end
if not a0.autoFarm and K9()=="running" then return end
local C0,S1=nil,math.huge
for _,e in ipairs(ui.stations) do
if wc(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<S1 then C0,S1=e,d end
end
end
if not C0 and a0.oneShot then O9() end
return C0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return k2(r)~=nil
end
local function a2(e)
if v2:GetFocusedTextBox() then return false end
return X7(e)==0
end
function a0.visitStation(h,r)
local e=k2(r)
if not e then return false end
local B0,E2,f5=e.pad,x1,M1[1]
local P9=false
local u1=a0.oneShot
local function c8()
return E2~=x1 or not a0.scriptEnabled or Q2 or (Z1 and a0.autoFarm)
or a0.oneShot~=u1 or (not u1 and not g0[e.master])
or not g0[e.key] or not B0.Parent or not r.Parent or j0.Character~=r.Parent or h.Health<=0
or f5~=M1[1] or B0.Parent:FindFirstChild("CostType")~=nil or B0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function uf()
if c8() or not wc(e) or e.pad~=B0 or not a2(e) then return end
local M3=u3
local xc=os.clock()
x5()
repeat
task.wait(0.2)
if c8() then return end
if e.left and e.left>0 and e.sample>xc then
P9=true
if e.booster and g0.followBoost then
for c0,J1 in pairs(u3) do
if J1>(M3[c0] or 0)+1 then
a0.boost={name=c0,expires=J1,base=f5,untilTime=os.clock()+J1-sc()}
o1("Buff • "..c0)
return true
end
end
else
o1("Đã dùng "..e.short)
return true
end
end
until os.clock()-xc>5
if P9 then
o1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,w2=pcall(uf)
a0.usingStation=nil
if u1 and u1==a0.oneShot then
u1.pending[e]=nil
if ok and w2 then u1.ok+=1 end
if not next(u1.pending) then O9() end
end
N9=os.clock()+1
if not ok then warn("BeeField station",w2) end
if (not ok or not w2) and (not u1 or u1==a0.oneShot or not next(u1.pending)) then
if not c8() or P9 or (u1 and not next(u1.pending)) then e.retry=os.clock()+45 end
if not c8() then o1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local Q9 = false
local function d8()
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
Q9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
ue(a0.autoFarm)
end
local function vf()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function F0(k1,x,y,w,h)
local f=Instance.new("Frame",k1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];I0(f,7)
return f
end
local function n0(k1,x,y,w,h,A1,H0,j3)
local l=Instance.new("TextLabel",k1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=j3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=A1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=H0
return l
end
local o0=F0(L2,253,231,237,32)
n0(o0,8,0,82,32,12,"Auto Quest")
local F3=g1(o0,u(139,3),u(94,26),"Danh sách ›")
F3.TextSize=12;F3.BackgroundColor3=e0[3];I0(F3,5)
local N3=F0(L2,510,-65,338,335)
a0.shade(N3,4,1,90)
N3.Visible=false
local O0=n0(N3,14,4,275,32,15,"Danh sách quest")
local Y2=g1(N3,u(302,6),u(28,26),"×")
Y2.TextSize=18;I0(Y2,5)
local function yc(on)
N3.Visible=on
F3.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
F3.Activated:Connect(function() yc(not N3.Visible) end)
Y2.Activated:Connect(function() yc(false) end)
local o1=n0(N3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local l4=Instance.new("ScrollingFrame",N3)
l4.Position=u(10,40);l4.Size=u(318,263);l4.BackgroundTransparency=1
l4.BorderSizePixel=0;l4.ScrollBarThickness=4;l4.CanvasSize=u(0,0)
local w1=F0(L2,253,99,237,127)
z0.Parent=w1
z0.Position=u(4,2);z0.Size=u(229,19)
z0.TextSize=11;z0.TextTruncate=Enum.TextTruncate.AtEnd
z0.BackgroundTransparency=1
local Y0=F0(w1,124,25,1,96);Y0.BackgroundColor3=e0[5]
local wf=e0[6]
local R9=c(255,208,83)
local xf=F0(w1,126,22,108,103)
xf.BackgroundColor3=e0[1]
local function e8(x,y,w,k0,zc)
n0(w1,x,y,w,11,10,k0,zc==R9 and R9 or (x>=126 and e0[6] or wf))
return n0(w1,x,y+11,w,14,11,"—",zc)
end
local v4=e8(7,24,114,"Field đã chọn")
local yf=e8(7,51,114,"Field đang farm",e0[2])
local P0=e8(7,78,114,"Quest đang làm")
local I5=n0(w1,7,112,115,13,10,"P/s —  H/s —",e0[2])
I5.RichText=true
I5.BackgroundTransparency=0
I5.BackgroundColor3=e0[1]
I5.TextXAlignment=Enum.TextXAlignment.Center
I0(I5,4)
P0.Size=u(114,22);P0.TextWrapped=true;P0.TextYAlignment=Enum.TextYAlignment.Top
local Q6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
Q6[i]=e8(131,24+(i-1)*25,104,k,i%2==0 and R9 or e0[2])
end
local Z2,U0,t1,d3={},{},{},{}
a0.questChoices=U0
local J5={"Polar Bear","Bucko Bee","Riley Bee"}
local V2={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function f8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function S9(v0)
local o3={}
local function h4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=f8(x.Text)
if t~="" then table.insert(o3,t) end
end
end
h4(v0)
for _,x in ipairs(v0:GetDescendants()) do h4(x) end
return o3
end
local function n2() return pg:FindFirstChild("ScreenGui") end
local function R6(q)
return q.npc~=nil and table.find(J5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local g8,h8,T9
local i8,S4={},{}
local function U9() T9=true end
local function Ac()
for _,C4 in ipairs(i8) do C4:Disconnect() end
table.clear(i8)
for _,C4 in pairs(S4) do C4:Disconnect() end
table.clear(S4)
end
local function C5(v)
U9()
if not S4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
S4[v]=v:GetPropertyChangedSignal("Text"):Connect(U9)
end
end
local function zf(v)
U9()
if S4[v] then S4[v]:Disconnect();S4[v]=nil end
end
E1.Destroying:Connect(Ac)
local function j8()
local l0=n2()
if h8 and g8 and l0 and g8:IsDescendantOf(l0) and not T9 then return h8 end
local Bc=l0 and l0:FindFirstChild("Menus")
local V9=Bc and Bc:FindFirstChild("Quests",true)
local T4=V9 and (V9:FindFirstChild("Content",true) or V9)
local C1={}
local Cc=T4~=g8
if Cc then
Ac()
g8=T4
h8=nil
if T4 then
i8[1]=T4.DescendantAdded:Connect(C5)
i8[2]=T4.DescendantRemoving:Connect(zf)
end
end
if not T4 then return C1 end
local W9=T4:GetDescendants()
if Cc then for _,v in ipairs(W9) do C5(v) end end
local v3={}
for _,o2 in ipairs(W9) do
if o2.Name~="TitleBar" and not (o2.Name=="Title" and not o2.Parent:FindFirstChild("TitleBar") and o2.Parent.Name~="TitleBar") then continue end
local F0=o2.Parent
local c0=""
for _,s in ipairs(S9(o2)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or C1[c0] then continue end
local q={name=c0,tasks={}}
if o2:IsA("GuiObject") then
table.insert(v3,{y=o2.AbsolutePosition.Y,q=q})
end
for _,M0 in ipairs(J5) do if c0:find(M0,1,true) then q.npc=M0 end end
if not q.npc then
local X9=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local Z0=X9 and workspace:FindFirstChild("NPCs")
if Z0 and Z0:FindFirstChild(X9) then q.npc=X9 end
end
local w1=a0.machineStats
local L0=w1 and type(w1.Quests)=="table" and w1.Quests.Active
if type(L0)=="table" then
for k0,m4 in pairs(L0) do
if type(m4)=="table" and (k0==c0 or m4.Name==c0 or m4.Title==c0) then
for _,M0 in ipairs(J5) do
if m4.NPC==M0 or m4.Giver==M0 then q.npc=M0 end
end
end
end
end
local V1,Dc=0,0
local Y9={}
for _,x in ipairs(F0:GetDescendants()) do
if x==o2 or x:IsDescendantOf(o2) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=f8(x.Text):lower():gsub(",","")
if t=="" then continue end
local X0=x.Parent
if X0~=F0 and not Y9[X0] then
local k8=table.concat(S9(X0)," "):lower():gsub(",","")
local _,n=k8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not k8:find("complete!",1,true)) or (n==0 and k8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=k8;Y9[X0]=true
end
elseif Y9[X0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local w2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,M0 in ipairs(J5) do
if t:find(M0:lower(),1,true) then q.npc=M0;q.ready=true end
end
end
if a or w2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
V1+=1
if w2 then Dc+=1;continue end
local Y0=t
if a and not t:find("%a") and x.Parent~=F0 then Y0=table.concat(S9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,Y0)
end
end
q.ready=q.ready or (V1>0 and V1==Dc) or c0:lower():find("complete!",1,true)~=nil
C1[c0]=q
end
table.sort(v3,function(a,b)return a.y<b.y end)
if #v3>0 and (#v3==1 or v3[1].y<v3[#v3].y) then
local n4={}
for _,x in ipairs(W9) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=f8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#v3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if v3[m].y<=y then lo=m else hi=m-1 end
end
local p1=v3[lo]
if y<=p1.y or t==p1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,M0 in ipairs(J5) do
if t:find(M0:lower(),1,true) and (not p1.q.npc or p1.q.npc==M0) then
p1.q.npc=M0;p1.q.handIn=true;p1.q.ready=true
end
end
end
local Ec=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Ec or t:match("^%d+%s*/") or t=="complete!" then
n4[p1]=n4[p1] or {}
table.insert(n4[p1],{y=y,t=t,action=Ec})
end
end
for p1,Z2 in pairs(n4) do
table.sort(Z2,function(a,b)return a.y<b.y end)
local S6={}
local Fc,O6=0,0
local V1={}
for _,X0 in ipairs(Z2) do
local t=X0.t
if not X0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local C0=24
local W5=""
for _,Z9 in ipairs(Z2) do
local d=math.abs(Z9.y-X0.y)
if not Z9.action and d<C0 then C0=d;W5=" "..Z9.t end
end
t=t..W5
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Fc+=1;continue end
if not a then O6+=1 end
if a and not V1[t] then V1[t]=true;table.insert(S6,t) end
end
if p1.q.handIn then table.clear(p1.q.tasks);p1.q.ready=true
elseif #S6==0 and Fc>0 and O6==0 and #p1.q.tasks==0 then
p1.q.ready=true
elseif #S6>0 then
p1.q.ready=false
for _,Y0 in ipairs(p1.q.tasks) do
if not V1[Y0] and not Y0:match("^%d+%s*/") and not Y0:find("complete!",1,true) and not Y0:match("^collect ") and not Y0:match("^defeat ") then
table.insert(S6,Y0)
end
end
p1.q.tasks=S6
end
end
end
h8,T9=C1,false
return C1
end
local function a8(sp)
local l8=sp:FindFirstChild("TimerGui",true)
local n0=l8 and l8:FindFirstChild("TimerLabel",true)
if l8 and l8.Enabled and n0 and n0.Visible then
local t=f8(n0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local w1=a0.machineStats
local H1=w1 and w1.MonsterTimes
local W0=type(H1)=="table" and tonumber(H1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if W0 and cd and W0>1e9 then return math.max(0,math.ceil(W0+cd.Value-workspace:GetServerTimeNow())) end
end
local aa,m8,ba={},{},{}
local P1
local function ca(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local Af={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function Bf(f3)
local L4=false
local function Gc(E0)
return E0~=nil and (E0==j0 or E0==j0.Character or E0==j0.Name
or tonumber(E0)==j0.UserId or (typeof(E0)=="Instance" and j0.Character and E0:IsDescendantOf(j0.Character)))
end
for _,k0 in ipairs(Af) do
local M4=f3:FindFirstChild(k0)
if M4 and M4:IsA("ValueBase") then
if not Gc(M4.Value) then return false end
L4=true
end
local v=f3:GetAttribute(k0)
if v~=nil then
if not Gc(v) then return false end
L4=true
end
end
return L4
end
local function Cf(D0)
local b0=os.clock()
local da={}
for c0,q in pairs(D0) do
if not U0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then da[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local S2,w3={},{}
local function Hc(c0,f0,l2)
if not f0 or not l2 then return end
if l2==0 then
S2[c0]=S2[c0] or {};S2[c0][f0]=true
else w3[c0]=math.min(w3[c0] or math.huge,l2) end
end
local Z0=workspace:FindFirstChild("MonsterSpawners")
local n8
for id,f0 in pairs(V2) do
local z1=ca(id)
local sp=Z0 and Z0:FindFirstChild(id)
local l2=sp and a8(sp)
if l2 and l2>0 then
aa[id]=b0+l2
m8[id]=nil
elseif aa[id] then
l2=math.max(0,math.ceil(aa[id]-b0))
end
if l2 and l2>0 then Hc(z1,f0,l2) end
if not da[z1] then m8[id]=nil;continue end
if (l2 and l2>0) or m8[id] or (ba[id] or 0)>b0 or (t1[f0] or 0)>b0 then continue end
if P1 and P1.id==id then
if b0-P1.start>75 then ba[id]=b0+90 else n8=P1 end
elseif not n8 and d1[f0] then
n8={id=id,field=f0,start=b0}
end
end
P1=n8
if P1 then P1.quest=da[ca(P1.id)] end
for _,f3 in ipairs(q4:GetChildren()) do
local u0=w7(f3)
if u0 and Bf(f3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if f3.Name:lower():find(c0,1,true) then
local f0=c5(u0)
Hc(c0,f0,0)
end
end
end
end
if P1 and S2[ca(P1.id)] then P1=nil end
return S2,w3
end
function a0.checkSpawn(h,r,f0)
if not a0.autoQuest or not P1 or P1.field~=f0 then return false end
local p=P1
local Z0=workspace:FindFirstChild("MonsterSpawners")
local sp=Z0 and Z0:FindFirstChild(p.id)
local q0=d1[f0].pos
if sp then
local u0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if u0 then q0=u0.Position end
end
local Ic=q0-r.Position
local d=Vector3.new(Ic.X,0,Ic.Z).Magnitude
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
if sp then m8[p.id]=true else ba[p.id]=os.clock()+90 end
P1=nil
end
end
return true
end
local Df={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function Jc(t)
local f0
for f in pairs(d1) do
if t:find(f:lower(),1,true) and (not f0 or #f>#f0) then f0=f end
end
return f0
end
local function Ef(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local f0=Jc(t)
if f0 then
local i,j=t:find(f0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local r3={}
for Ff in t:gmatch("%a+") do
local id=Df[Ff]
if id then r3[tostring(id)]=true end
end
return f0 or M1[1] or "Sunflower Field",r3
end
local function Kc(D0,S2,w3,b0)
local T6={}
local ea,j1={},{}
local o8,q3={},nil
local fa=false
local g3,m1
local function ga(f0,t,ha)
if not f0 or not d1[f0] or (t1[f0] or 0)>b0 then return end
ea[f0]=(ea[f0] or 0)+ha
j1[f0]=j1[f0] or {}
table.insert(j1[f0],t)
if not o8[f0] or ha>o8[f0].weight then o8[f0]={name=q3,weight=ha} end
end
for c0,q in pairs(D0) do
if not U0[c0] then continue end
q3=c0
if q.ready and q.npc and (t1[q.npc] or 0)<=b0 then m1=m1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,z1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(z1,1,true) and not (z1=="rhino beetle" and t:find("rhino")) then continue end
for f0 in pairs(S2[z1] or {}) do ga(f0,t,3) end
if w3[z1] and (not g3 or w3[z1]<g3.time) then g3={name=z1,time=w3[z1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local f0,r3=Ef(t)
if f0 then
T6[f0]=T6[f0] or {}
for k in pairs(r3) do T6[f0][k]=true end
ga(f0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local f0=Jc(t)
if not f0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then f0="Rose Field"
elseif t:find("blue pollen") then f0="Pine Tree Forest"
elseif t:find("white pollen") then f0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then fa=c0 end
end
ga(f0,t,1)
end
end
end
local C0,T1=nil,0
for f0,n in pairs(ea) do
if n>T1 or (n==T1 and f0==a0.questField) then C0,T1=f0,n end
end
a0.questPetals=nil
if C0 and T6[C0] then
local r3=T6[C0]
local k0=C0
for i=1,11 do if r3[tostring(i)] then k0..=":"..i end end
a0.questPetals={field=C0,colors=r3,key=k0,mode=next(r3) and 3 or 1}
end
if C0 then table.sort(j1[C0]) elseif fa then return M1[1],"general",m1,g3,fa end
return C0,C0 and table.concat(j1[C0],"|"),m1,g3,C0 and o8[C0].name
end
local function Lc(D0)
for c0,q in pairs(D0) do
local b2=q.npc and d3[q.npc]
if not b2 or not R6(q) then continue end
if os.clock()>b2.expires then d3[q.npc]=nil;continue end
if (not D0[b2.old] and not b2.before[c0]) or (c0==b2.old and b2.removed and not q.ready) then
U0[b2.old]=nil;U0[c0]=true;d3[q.npc]=nil
end
end
end
local function Gf(D0)
for _,M0 in ipairs(J5) do
local Mc=M0..":"
local U6
for c0,q in pairs(D0) do
if q.npc==M0 and R6(q) then
if U6 then U6=nil;break end
U6=c0
end
end
if U6 then
local i2={}
for c0,on in pairs(U0) do
if on and not D0[c0] and c0:sub(1,#Mc)==Mc then table.insert(i2,c0) end
end
if #i2>0 then
for _,c0 in ipairs(i2) do U0[c0]=nil end
U0[U6]=true
d3[M0]=nil
end
end
end
end
local u3,m1,y0,s3={},nil,nil,0
local V6,ia,Nc
local function G3()
if a0.talking then return end
local D0=j8()
u3=D0
a0.plannedQuest=nil
a0.questPetals=nil
Lc(D0)
Gf(D0)
local h1=0
for c0 in pairs(D0) do if U0[c0] then h1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and N3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Nc~=D0 or not V6 then
Nc=D0
local j4={}
for c0 in pairs(D0) do table.insert(j4,c0) end
table.sort(j4,function(a,b)
if (U0[a]==true)~=(U0[b]==true) then return U0[a]==true end
return a<b
end)
local k0=tostring(h1).."|"..table.concat(j4,"\n")
if V6~=k0 then
for c0,b in pairs(Z2) do if not D0[c0] then b:Destroy();Z2[c0]=nil end end
for i,c0 in ipairs(j4) do
local b=Z2[c0]
if not b then
b=g1(l4,u(0,0),u(310,34),"")
Z2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;I0(b,5)
b.Activated:Connect(function()
U0[c0]=not U0[c0] or nil
V6=nil
if not U0[c0] and u3[c0] and R6(u3[c0]) then d3[u3[c0].npc]=nil end
a0.questField=nil;m1=nil;y0=nil;table.clear(t1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=U0[c0] and e0[3] or e0[4]
b.Text=(U0[c0] and "  ✓  " or "  ○  ")..c0
end
O0.Text="Danh sách quest  ·  "..h1.."/"..#j4
l4.CanvasSize=u(0,#j4*38)
V6=k0
end
end
end
if not a0.autoQuest or not a0.autoFarm or h1==0 then
m1=nil;a0.questField=nil;y0=nil
m0(o1,not next(D0) and "Mở Quests trong game để đồng bộ" or h1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if Q2 or Z1 or a0.talking then
if Q2 or Z1 then o1.Text="Đợi nộp phấn và Balloon" end
s3=os.clock();return
end
if ia and ia(D0) then return end
for c0,q in pairs(D0) do
if U0[c0] and q.ready and q.npc and (t1[q.npc] or 0)<=os.clock() then
if not m1 then x1+=1;A0.stopPatrol() end
m1=q;a0.questField=nil;y0=nil
m0(o1,"Chờ tới NPC • "..q.npc)
return
end
end
local S2,w3=Cf(D0)
if P1 then
a0.questField=P1.field;m1=nil;y0=nil
a0.plannedQuest=P1.quest
m0(o1,"Dò • "..P1.id)
return
end
local b0=os.clock()
local f0,W6,M0,g3,Oc=Kc(D0,S2,w3,b0)
if f0 and (W6~=y0 or f0~=a0.questField) then y0=W6;s3=b0 end
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
if f0 and (not l0 or not d1[f0] or not f2(l0.Position,d1[f0])) then s3=b0 end
if f0 and W6~="general" and b0-s3>90 then
t1[f0]=b0+120
f0,W6,M0,g3,Oc=Kc(D0,S2,w3,b0)
y0=W6;s3=b0
end
a0.questField=f0;m1=M0
a0.plannedQuest=f0 and Oc or nil
local Pc=M1[1] or "Chọn field dự phòng"
m0(o1,M0 and ("Trả • "..M0.npc) or (f0 and ("Quest → "..f0) or ("Dự phòng • "..Pc)))
if g3 and not M0 and not f0 then o1.Text=string.format("%s %d:%02d · %s",g3.name,math.floor(g3.time/60),g3.time%60,f0 or Pc) end
end
local v=Vector3.new
local ja={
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
local function Hf(U1,p)
local b1,v1=1,math.huge
for i=2,#U1 do
local a=U1[i-1]
local d=U1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local Qc=p-(a+d*t)
local T1=Qc.Magnitude+math.abs(Qc.Y)
if T1<v1 then v1=T1;b1=i end
end
return b1,v1
end
local function If(h,r,q0,i0)
local Jf=os.clock()+6
local Rc=0
local Sc=-math.huge
while not i0() and os.clock()<Jf do
local p=r.Position
if math.abs(p.X-q0.X)>6 then return false end
local x2=h.FloorMaterial~=Enum.Material.Air
if p.Y>=q0.Y-1 and math.abs(p.Z-q0.Z)<4 then return true end
h:MoveTo(q0)
if x2 and p.Y<q0.Y-1 and os.clock()>Rc and p.Y>Sc+1 then
Sc=p.Y;Rc=os.clock()+0.5;h.Jump=true
end
U2.PreSimulation:Wait()
end
return false
end
local function Tc(q,h,r,i0,C1)
local U1=ja[q.npc]
if not U1 then return true end
local b1,u2=Hf(U1,r.Position)
if not C1 and (u2>13 or b1==2 and (r.Position-U1[1]).Magnitude<14) then
m0(z0,"Đến cửa • "..q.npc)
if not F1(h,r,U1[1],i0,3,false) then return false end
b1=2
elseif C1 then
if u2>24 then return false end
if (r.Position-U1[#U1]).Magnitude<21 then b1=#U1 else b1-=1 end
end
local Kf=C1 and -1 or 1
for i=b1,C1 and 1 or #U1,Kf do
if i0() then return false end
m0(z0,(C1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#U1)
local q0=U1[i]
local ok=false
for w5=1,2 do
if i0() then return false end
if not C1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=If(h,r,q0,i0)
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
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and U0[q.name] and not Z1 and not Q2
end
local function Lf(h,r,B0,i0)
if (r.Position-B0.Position).Magnitude<7 then return true end
if g0.air and r.Position.Y<95 then a0.airTravel(h,r,B0.Position,"Polar Bear",i0) end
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
local function ka(Q1,M0)
if not Q1 or not Q1:IsA("GuiObject") or not Q1.Visible then return end
local a2,h3,I1
local n4={}
for _,v in ipairs(Q1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local v0=v
while v0 and v0~=Q1 and (not v0:IsA("GuiObject") or v0.Visible) do v0=v0.Parent end
if v0~=Q1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==M0:lower():gsub("^gifted ","") then h3=true end
if t:lower():find("click to continue",1,true) then
a2=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then I1=true end
table.insert(n4,t)
end
end
if #n4==0 and not a2 then return end
local d2=Q1:FindFirstChild("ButtonOverlay") or Q1:FindFirstChild("ButtonOverlay",true)
if d2 and (not d2:IsA("GuiButton") or not d2.Visible) then d2=nil end
return Q1,h3 and not I1 and (a2 or d2),table.concat(n4,"\n"),h3,d2
end
local X6,K5=nil,0
local function p8(l0,M0)
if not l0 then return end
local q8=l0:FindFirstChild("NPC")
local d,p,Y0,m,o=ka(q8,M0)
if m and p then return d,p,Y0,m,o end
if X6 and X6.Parent then
local v0=X6
while v0 and v0:IsA("GuiObject") and v0.Visible do
local N1,T0,O3,ok,d2=ka(v0,M0)
if ok and T0 then return N1,T0,O3,ok,d2 end
v0=v0.Parent
end
end
if (q8 and q8:IsA("GuiObject") and not q8.Visible and not a0.talking) or not l0.GetDescendants or os.clock()<K5 then return d,p,Y0,m,o end
K5=os.clock()+1.2
for _,v in ipairs(l0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local v0=v.Parent
local q5=true
while v0 and v0~=pg do
if (v0:IsA("GuiObject") and not v0.Visible) or (v0:IsA("ScreenGui") and not v0.Enabled) then q5=false;break end
v0=v0.Parent
end
if not q5 then continue end
v0=v.Parent
while v0 and v0:IsA("GuiObject") do
local N1,T0,O3,ok,d2=ka(v0,M0)
if ok then
X6=v0
return N1,T0,O3,ok,d2
end
v0=v0.Parent
end
X6=v.Parent
d=d or v.Parent
end
return d,p,Y0,m,o
end
local function Mf(Q1,a2,d2,w5,M0,O1)
if not y2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local Uc=game:GetService("GuiService"):GetGuiInset()
dx,dy=Uc.X or 0,Uc.Y or 0
end)
local function la(x,y)
for _,L5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if L5==Q1 or L5:IsDescendantOf(Q1) then return true end
if L5.Active or L5:IsA("GuiButton") or L5:IsA("TextBox") then
return false,"Vướng "..L5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function Vc(e2)
if not e2 or e2.AbsoluteSize.X<1 or e2.AbsoluteSize.Y<1 then return end
local p=e2.AbsolutePosition+e2.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,U4=la(x,y)
if ok then
if w5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and U4=="Chưa khớp tọa độ" then
local Nf,ma=la(x+dx,y+dy)
if Nf then return x+dx,y+dy,x+dx,y+dy end
U4=ma
end
return nil,U4
end
local b1=(w5~=1 and d2) or a2
local x,y,mx,my=Vc(b1)
if not x and d2 and d2~=a2 then
local ax,ay,bx,by=Vc(b1==a2 and d2 or a2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() y2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or v2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,ma=la(x,y)
if not ok then return false,ma end
local S2,K1,P0,h3=p8(n2(),M0)
if P0~=O1 or S2~=Q1 or not h3 or not K1 then return false,"UI đã đổi" end
y2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
y2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function Wc(q,h,r)
local F5,_,_,h3=p8(n2(),q.npc)
local Y6=F5 and h3
local Z0=workspace:FindFirstChild("NPCs")
local M0=Z0 and Z0:FindFirstChild(q.npc)
local B0=M0 and M0:FindFirstChild("Platform")
if B0 and not B0:IsA("BasePart") then B0=nil end
if not Y6 and not B0 then o1.Text="Thiếu bệ • "..q.npc;return end
local z3=os.clock()+120
local a3=Y6
local V4
local function i0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not U0[q.name]
or not r.Parent or j0.Character~=r.Parent or h.Health<=0 then return true end
if a3 then return false end
return not L0(q) or (not Y6 and not B0.Parent) or os.clock()>z3
end
local function r0(O3)
m0(o1,O3)
m0(z0,O3)
end
r0("Đến bệ • "..q.npc)
if Y6 then
r0("Tiếp tục thoại • "..q.npc)
elseif F5 then
m0(o1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not Lf(h,r,B0,i0) then return end
elseif ja[q.npc] then
if (r.Position-B0.Position).Magnitude>=7 then
if not Tc(q,h,r,i0,false) or i0() then return end
if not F1(h,r,B0.Position,i0,3,true,true) then return end
end
elseif not p9(h,r,{},B0.Position,"Trả quest • "..q.npc,i0) then return end
if i0() then return end
if not Y6 then r0("Kiểm tra E • "..q.npc) end
z3=os.clock()+40
local W4=R6(q)
local M3={}
for c0 in pairs(j8()) do M3[c0]=true end
local P3,na,Xc=0,0,false
local oa=false
local pa,r8,X4=nil,0,0
while not i0() do
task.wait(0.35)
if i0() then return end
if v2:GetFocusedTextBox() then r0("Đang nhập chữ");continue end
local l0=n2()
if not l0 then V4=nil;r0("Chờ ScreenGui");continue end
local K1=l0:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox",true)
local Q1,a2,O1,h3,d2=p8(l0,q.npc)
if a3 and not Q1 then
local N1=l0:FindFirstChild("NPC")
if N1 and N1:IsA("GuiObject") and N1.Visible then
V4=nil
r0("Chờ câu tiếp • "..q.npc)
continue
end
V4=V4 or os.clock()
if os.clock()-V4<3 then
r0("Xác nhận đóng • "..q.npc)
continue
end
a3=false
if i0() then return end
end
if Q1 then
a3=true
V4=nil
z3=os.clock()+40
if not h3 then
r0("Chờ đóng hội thoại khác")
continue
end
if P3==0 then
P3=1
if W4 then d3[q.npc]={old=q.name,before=M3,expires=os.clock()+120} end
end
if W4 and d3[q.npc] then d3[q.npc].expires=os.clock()+120 end
na=os.clock()+1
if O1~=pa then
r0("Đọc thoại • "..q.npc)
pa,r8,X4=O1,os.clock()+0.2,0
continue
end
if not a2 then r0("Chờ nút • "..q.npc);continue end
if X4>=3 then
r0("Thử lại thoại • "..q.npc)
if os.clock()<r8+2 then continue end
X4=0
end
if os.clock()>=r8 then
local ok,Yc,U4=pcall(Mf,Q1,a2,d2,X4,q.npc,O1)
if ok and Yc then
X4+=1
r0("Click "..X4.." • "..q.npc)
elseif not ok then
r0("Lỗi click • "..q.npc)
warn("BeeField NPC click",Yc)
X4+=1
else
r0(U4.." • "..q.npc)
end
r8=os.clock()+1.5
end
elseif not B0 or not B0.Parent or (r.Position-B0.Position).Magnitude>=8 then
return
elseif os.clock()>na then
pa=nil
local D0=j8()
if P3>0 then
if not W4 and not D0[q.name] then return end
if W4 then
local b2=d3[q.npc]
if not D0[q.name] and b2 then b2.removed=true end
for c0,qa in pairs(D0) do
if qa.npc==q.npc and R6(qa) and ((not M3[c0] and not D0[q.name]) or
(c0==q.name and b2 and b2.removed and not qa.ready)) then
r0("Đã nhận • "..q.npc)
return
end
end
if oa then
r0("Chờ quest mới • "..q.npc)
continue
end
if not D0[q.name] then
r0("Nhận tiếp • "..q.npc)
end
end
if D0[q.name] or not W4 then
r0("Chưa thấy thoại • "..q.npc)
if P3>=2 or Xc or not D0[q.name] or not D0[q.name].ready then continue end
if not r1 or not K1.Visible or not r1.Text:lower():find("talk") then continue end
Xc=true;P3=0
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
if P3>=2 then r0("Chờ quest mới • "..q.npc);continue end
if P3==0 then
if not D0[q.name] or not D0[q.name].ready then return end
if W4 then d3[q.npc]={old=q.name,before=M3,expires=os.clock()+120} end
end
oa=P3>0 and W4
r0((oa and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
a3=true;V4=nil
x5();P3+=1;na=os.clock()+2
end
end
end
local Z6={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=m1
local Y4=a0.retryQuest
if Y4 then
if not L0(Y4) or not u3[Y4.name] or not u3[Y4.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(t1[Y4.npc] or 0) then
m0(o1,"Thử lại • "..Y4.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or Y4
end
end
if not q or not L0(q) then return false end
m1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,R2=pcall(Wc,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and U0[q.name]
and r.Parent and j0.Character==r.Parent and h.Health>0 do
local l0=n2()
local N1=l0 and l0:FindFirstChild("NPC")
if not N1 or not N1:IsA("GuiObject") or not N1.Visible then break end
m0(o1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,R2=pcall(Wc,q,h,r)
end
local sa=false
local Of,a7=pcall(j8)
if Of then
local b2=d3[q.npc]
sa=(not a7[q.name] and (next(a7)~=nil or (b2 and b2.removed))) or
(b2 and b2.removed and a7[q.name] and not a7[q.name].ready)
end
if sa and ja[q.npc] and L0(q) and j0.Character==r.Parent and h.Health>0 then
local z3=os.clock()+45
local function Pf()
return not L0(q) or not r.Parent or j0.Character~=r.Parent or h.Health<=0 or os.clock()>z3
end
local Qf,w2=pcall(Tc,q,h,r,Pf,true)
if not Qf or not w2 then o1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if sa then
Z6[q.name]=nil
t1[q.npc]=nil
Lc(a7)
pcall(G3)
elseif L0(q) then
Z6[q.name]=(Z6[q.name] or 0)+1
if Z6[q.name]>=3 then
Z6[q.name]=nil
t1[q.npc]=os.clock()+30
m0(o1,"Chưa trả được • "..q.npc)
else
t1[q.npc]=os.clock()+4
a0.retryQuest=q
m0(o1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",R2) end
return true
end
ia=function(D0)
if a0.talking then return true end
local l0=n2()
for c0,q in pairs(D0) do
if not U0[c0] or not q.ready or not q.npc then continue end
local Q1,_,_,h3=p8(l0,q.npc)
if not Q1 or not h3 then continue end
local e1=j0.Character
local h=e1 and e1:FindFirstChildOfClass("Humanoid")
local r=e1 and e1:FindFirstChild("HumanoidRootPart")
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
local _,C3=W2(o0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then d8() end
if not on then a0.questPetals=nil;a0.questField=nil;m1=nil;y0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) V6=nil;C3(on) end
task.spawn(function()
local J2=a0.formatAmount
local function Zc(H0)
local V7,Rf=H0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local E0=tonumber(V7)
if E0 then return E0*(({k=1e3,m=1e6,b=1e9,t=1e12})[Rf] or 1) end
end
local M5,K5={},0
local ad,s8,O2=nil,{},{}
local function bd()
for _,v in ipairs(O2) do v:Disconnect() end
table.clear(O2);table.clear(s8);table.clear(M5)
end
E1.Destroying:Connect(bd)
local function dd(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then s8[v]=true end
end
local function Sf(l0,b0)
if not l0 or not l0.Enabled then return end
if l0~=ad then
bd()
ad=l0;K5=0
O2[1]=l0.DescendantAdded:Connect(dd)
O2[2]=l0.DescendantRemoving:Connect(function(v) s8[v]=nil end)
for _,v in ipairs(l0:GetDescendants()) do dd(v) end
end
if (not M5[1] or not M5[2]) and b0>=K5 then
K5=b0+1
local ed=l0.AbsoluteSize.X/2
for v in pairs(s8) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-ed)>370 then continue end
if Zc(v.ContentText) then
local y1=d0.X+v.AbsoluteSize.X/2<ed and 2 or 1
M5[y1]=v
end
end
end
local function H5(i)
local v=M5[i]
if not v or not v:IsDescendantOf(l0) then M5[i]=nil;return nil end
local v0=v
while v0 and v0~=l0 do
if v0:IsA("GuiObject") and not v0.Visible then return 0 end
v0=v0.Parent
end
return Zc(v.ContentText) or 0
end
return H5(1),H5(2)
end
local at=os.clock()
local N5,O5
local fd,gd,ta,ua=0,0,0,0
while a0.scriptEnabled do
local b0=os.clock()
local G5=b0-at
if N5 then fd+=N5*G5; ta+=G5 end
if O5 then gd+=O5*G5; ua+=G5 end
at=b0
if a0.updateStats then a0.updateStats() end
N5,O5=Sf(n2(),b0)
if N5 then a0.peakPollen=math.max(a0.peakPollen or 0,N5) end
if O5 then a0.peakHoney=math.max(a0.peakHoney or 0,O5) end
if not a0.minimized and a0.activeTab=="farm" then
local l0=j0.Character and j0.Character:FindFirstChild("HumanoidRootPart")
local hd=l0 and J8(l0)
local jd=a0.autoFarm and not Q2 and not a0.usingStation
local f0=jd and not Z1 and not a0.talking and hd==a0.field() and hd
local b7
if jd and a0.autoQuest then
if a0.talking then b7=a0.dialogQuest
elseif not Z1 and a0.questField and not m1 then b7=a0.plannedQuest end
end
m0(v4,M1[1] or "Chưa chọn")
m0(yf,f0 or "Không farm")
m0(P0,b7 and U0[b7] and b7 or "Không làm")
m0(I5,'P/s '..J2(N5)..'  <font color="#FFD053">H/s '..J2(O5)..'</font>')
m0(Q6[1],J2(ta>0 and fd/ta))
m0(Q6[2],J2(ua>0 and gd/ua))
m0(Q6[3],J2(a0.peakPollen));m0(Q6[4],J2(a0.peakHoney))
end
task.wait(0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(U0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,R2=pcall(G3)
if not ok then
a0.questField=nil;m1=nil;o1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",R2) end
end
end
task.wait(1)
end
end)
end
vf()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (Q2 and 0.15 or 0.05) or (g0.standalone and (g0.red or g0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or g0.autoBooster or g0.autoDispenser then
local e1=j0.Character
local h=e1 and e1:FindFirstChildOfClass("Humanoid")
local r=e1 and e1:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if g0.standalone and (g0.red or g0.mobs) and not Q2 then
local c=j0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not v2:GetFocusedTextBox() then
local _,f=c5(r)
if not A0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local e1 = j0.Character
if not e1 then continue end
local s0 = e1:FindFirstChild("HumanoidRootPart")
local Q0 = e1:FindFirstChild("Humanoid")
if not s0 or not Q0 or Q0.Health <= 0 then continue end
if a0.talking then continue end
if not Q9 then
Q9 = true
Qb(Q0, s0)
end
if Z1 then
if Q2 then continue end
Q2 = true
local Tf=d1[a0.field()]
local E2=x1
task.spawn(function()
local ok, R2 = pcall(function()
local c2 = j0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local x3 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not x3 or x3.Health <= 0 then return end
local F7,q9,Uf=a0.bagTrip(h2,x3,Tf)
local function kd()
return E2~=x1 or not a0.autoFarm or not a0.scriptEnabled or j0.Character~=c2 or not h2.Parent or x3.Health<=0
end
if not q9(kd) then return end
local D2 = j0:FindFirstChild("SpawnPos")
if not D2 or (D2.Value.Position - r6).Magnitude < 1 then
Qb(x3, h2)
D2 = j0:FindFirstChild("SpawnPos")
if not D2 or (D2.Value.Position - r6).Magnitude < 1 then
m0(z0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local G0 = D2.Value.Position
local function P5()
return kd() or F7() or (not Z1 and not g0.balloon)
end
if P5() then return end
local function Vf()
local c = j0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - G0).Magnitude <= 50 then return {} end
local ld = J8(h) or (#M1 > 0 and a0.field() or nil)
return ld and Ae(ld, h.Position) or {}
end
a0.airTravel(x3,h2,G0,"Hive",P5)
if P5() then return end
if not p9(x3,h2,Vf(),G0,"🍯 Full → về hive",P5) then return end
if P5() or (h2.Position-G0).Magnitude>8 then return end
Uf()
x3:MoveTo(h2.Position)
local Wf=8
local Xf  = 8
local Yf = 6
local Zf     = 3
local md = r4.Value
local t8 = 0
local nd  = Xf
local va    = 0
m0(z0,"Đang nộp phấn...")
task.wait(0.25)
if P5() then return end
if K9()~="running" then x5() end
local c7,c1
local od=os.clock()
while task.wait(0.25) do
if E2~=x1 or not a0.scriptEnabled or not a0.autoFarm or j0.Character~=c2
or not h2.Parent or x3.Health<=0 then return end
if (h2.Position-G0).Magnitude>Wf+2 then
c7=nil
x3:MoveTo(G0)
m0(z0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local Q4=r4.Value
local P2
if g0.balloon then P2=oc(G0) end
local w2
w2,c7=nf(Q4,g0.balloon,P2,b0,c7)
if w2 then
Z1=false
m0(z0,"Đã nộp xong • Quay lại ruộng")
break
end
local j1=Q4<md or (P2 and c1 and P2<c1)
md,c1=Q4,P2
if j1 then
t8=0; va=0; nd=Yf
else
t8+=0.25
end
local n0="Phấn "..math.floor(Q4)
if g0.balloon then
n0..="  •  Balloon "..(P2 and tostring(P2) or "chưa đọc được")
if c7 then n0..="  •  Xác nhận hết" end
end
m0(z0,n0)
if not c7 and t8>=nd and b0-od>=8 then
local a2=K9()
if a2=="start" or (Q4>0 and a2==nil and va<Zf) then
x5(); od=b0; va+=1; t8=0
elseif a2~="running" then
m0(z0,n0.."  •  Kiểm tra nút E")
end
end
end
end)
if not ok then
warn("❌ Lỗi khi nộp phấn:", R2)
end
Q2 = false
end)
continue
end
if Q2 then continue end
if a0.turnQuest(Q0,s0) then continue end
if a0.visitStation(Q0,s0) then continue end
if not a0.field() then
m0(z0,"Chưa chọn field nào")
Q0:MoveTo(s0.Position)
continue
end
if a0.field() ~= Tb then
Tb = a0.field();I7=true;a0.middleRoot=nil
A0.reset()
table.clear(m5)
table.clear(x4)
end
local J0, i1 = Pb()
if not f2(s0.Position,i1) then J0=nil end
if J0 then a0.middleRoot=nil end
if J0 and a0.checkSpawn(Q0,s0,J0) then continue end
if not J0 then
local T2, wa = Pb()
if not T2 then
m0(z0,"Không tìm thấy field")
continue
end
if f2(s0.Position, wa) then continue end
local s6   = wa.pos
local N2 = function() return not a0.autoFarm or Z1 or a0.field()~=T2 end
if T2~="Pepper Patch" or a0.middleRoot~=s0 or a0.middleTrip~=x1 then
a0.airTravel(Q0,s0,s6,T2,N2)
end
if N2() or not s0.Parent or Q0.Health<=0 then continue end
if f2(s0.Position,wa) then A0.reset();continue end
if a0.route35(Q0,s0,T2,s6,N2) or N2() then continue end
if (T2=="Pepper Patch" or T2=="Coconut Field") and (s0.Position.Y<66 or s0.Position.Z<423 or a0.middleRoot==s0) then task.wait(0.35);continue end
local R0      = nil
local xa = J8(s0)
if xa and xa ~= T2 then
R0 = ye(xa, T2, s0.Position)
end
if not R0 then
R0 = ze(T2, s0.Position)
end
p9(Q0, s0, R0, s6,
"→ Đến field: " .. T2, N2,T2=="Stump Field")
continue
end
if A0.step(Q0,s0,i1) then A0.stopPatrol(); continue end
Oe(Q0, s0, i1, J0)
if not a0.autoFarm or Z1 or a0.field()~=J0 or not s0.Parent or Q0.Health<=0 then A0.stopPatrol();continue end
local e2, c0, ya = U7(s0, i1, nil)
if not e2 then
m0(z0,"[" .. J0 .. "] Đang di chuyển trong ruộng")
A0.patrol(Q0,s0,i1)
continue
end
A0.stopPatrol()
local E2=x1
local pd,za,A4=os.clock()+0.05,0,0
local c1,C0,j1,qd,rd
local function G4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local A3=math.clamp(Q0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local q0=Vector3.new(q.X+dx*A3,d0.Y,q.Z+dz*A3)
if not f2(q0,i1) or not A0.safe(d0,q0) then q0=q end
Q0:MoveTo(q0)
qd,rd=q,b0
end
local function u8(t,n,W1)
e2,c0,ya=t,n,W1
A4=os.clock()
za=A4+0.1
c1,C0,j1=s0.Position,math.huge,A4
G4(c1,t.Position,A4)
m0(z0,"["..J0.."] "..n..(W1 and " ?" or ""))
end
u8(e2,c0,ya)
while a0.scriptEnabled do
U2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or x1~=E2 or Z1
or a0.field()~=J0 or not s0.Parent or Q0.Health<=0 or j0.Character~=e1 then break end
if a0.stationDue(s0) then break end
local b0=os.clock()
local d0=s0.Position
if not f2(d0,i1) then break end
local v8=not c4.allowed(e2,b0)
local d4,w8=false,false
if not v8 then
local q=e2.Position
local dx,dz=d0.X-c1.X,d0.Z-c1.Z
local v5=dx*dx+dz*dz
local u=1
if v5>0.0001 and v5<400 then
u=math.clamp(((q.X-c1.X)*dx+(q.Z-c1.Z)*dz)/v5,0,1)
end
local x,z=c1.X+u*dx-q.X,c1.Z+u*dz-q.Z
local y=c1.Y+u*(d0.Y-c1.Y)-q.Y
local D1=x*x+z*z
d4=D1+y*y<16 or (D1<2.25 and math.abs(y)<5)
w8=not f2(q,i1) or not A0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<C0-0.4 then C0,j1=d,b0 end
if not d4 and not w8 and b0-rd>=0.14 and
((qd-q).Magnitude>1.5 or b0-j1>=0.14) then G4(d0,q,b0) end
end
c1=d0
local sd=b0-A4>ve or b0-j1>0.38
local x8=v8 or d4 or w8 or sd
if v8 or d4 then
if d4 then c4.mark(e2,true) end
A0.tokenTurn()
end
if sd and not (v8 or d4 or w8) then c4.mark(e2,false) end
local d7
if x8 or b0>=pd then
pd=b0+0.05
if A0.step(Q0,s0,i1,x8 and e2 or nil) then break end
d7=A0.preferred
end
if not x8 and d7 and d7[1]~=e2 then
u8(d7[1],d7[2],true)
elseif x8 then
local t,n,p=U7(s0,i1,e2)
if not t then
m0(z0,"["..J0.."] Đang di chuyển trong ruộng")
A0.patrol(Q0,s0,i1)
break
end
u8(t,n,p)
elseif not ya and b0>=za then
za=b0+0.1
local t,n,p=U7(s0,i1,e2)
if t and p then u8(t,n,p) end
end
end
end
end)
g5.MouseButton1Click:Connect(d8)
a0.connect(v2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or v2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then d8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local O1=a0.statsPage
local u=UDim2.fromOffset
local y8=Color3.fromRGB(255,208,83)
local z8=Color3.fromRGB(110,215,137)
local ag=Color3.fromRGB(255,93,69)
local function r1(x,y,w,h,c)
local b=Instance.new("Frame",O1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function l3(x,y,w,t,c,cg)
local b=Y5(O1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=cg and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local o4={}
for i,x in ipairs({9,254}) do
local F0=r1(x,7,237,62)
I0(F0,6)
a0.shade(F0,4,7,70)
local a1=l3(x+8,29,32,i==1 and "🍯" or "🕒",e0[2])
a1.TextSize=23
for j,n0 in ipairs(i==1 and {"Honey 60 phút","Trung bình / giờ","Balloon trung bình"} or {"Honey hiện có","Honey cả phiên","Thời gian chạy"}) do
local y=12+17*(j-1)
l3(x+42,y,110,n0)
o4[#o4+1]=l3(x+150,y,79,"—",(j==3 and e0[2] or y8),true)
end
end
local Aa,Ba={},{}
for i,y in ipairs({76,170}) do
local bg=r1(9,y,482,89,e0[1])
I0(bg,6)
l3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and y8 or z8)
Ba[i]=l3(245,y+2,237,"",nil,true)
for k=0,2 do
local Y0=r1(18,y+21+24*k,464,1,e0[5])
Y0.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
l3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
Aa[i]={}
for j=1,120 do
local x=math.floor((j-1)*464/120)
local b=r1(18+x,y+69,math.floor(j*464/120)-x,0,z8)
b.AnchorPoint=Vector2.new(0,1)
Aa[i][j]={b=b,w=math.floor(j*464/120)-x}
end
end
local function v7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local J2=a0.formatAmount
local A8={}
for i=1,120 do A8[i]={id=-1} end
local V0=os.clock()
local W0,td,ud=V0,0,V0
local Z4=n7:FindFirstChild("Honey")
local c1=Z4 and Z4.Value
local Ca,vd,h1=0,0,0
local H1,wd,b1,A1,Da={},{},1,0,0
local function dg(id)
local e7=0
for _,b in ipairs(A8) do
if b.id>=0 and b.id>id-120 then e7=math.max(e7,b.gain/b.time) end
end
m0(Ba[1],"Đỉnh  "..J2(e7).."/s")
m0(Ba[2],"100%")
for j=1,120 do
local n=id-120+j
local b=A8[n%120+1]
local eg=n>=0 and b.id==n
for i=1,2 do
local r=0
if eg then
if i==1 then r=e7>0 and b.gain/b.time/e7 or 0
else r=b.fill/b.time end
end
local o2=Aa[i][j]
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if o2.h~=h then
o2.b.Size=u(o2.w,h)
o2.h=h
o2.b.BackgroundColor3=i==1 and (r>=0.7 and y8 or z8) or (r>=0.85 and ag or r>=0.55 and y8 or z8)
end
end
end
end
function a0.updateStats(u4)
local b0=os.clock()
local dt=b0-W0
if dt<1 and not u4 then return end
local B8=b0-V0
local id=math.max(0,math.ceil(B8/30)-1)
if dt>=1 then
W0=b0
if not Z4 or not Z4.Parent then Z4=n7:FindFirstChild("Honey") end
local E0=Z4 and Z4.Value
local f7=E0 and c1 and math.max(0,E0-c1) or 0
c1=E0
Ca+=f7
while A1>0 and b0-H1[b1]>=3600 do
Da-=wd[b1]
b1=b1%3601+1
A1-=1
end
if f7>0 then
local xd=(b1+A1-1)%3601+1
H1[xd]=b0;wd[xd]=f7
A1+=1;Da+=f7
end
local b=A8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=f7
local yd=V5.Value
if yd>0 then b.fill+=math.clamp(r4.Value/yd,0,1)*dt end
if b0>=ud then
ud=b0+15
local d0=j0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-r6).Magnitude>1 then
local ok,v=pcall(oc,d0.Value.Position)
if ok and v and v>0 then vd+=v;h1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
m0(o4[4],J2(c1))
m0(o4[5],J2(c1 and Ca))
m0(o4[6],v7(B8))
if u4 or b0>=td then
td=b0+5
m0(o4[1],J2(c1 and Da))
m0(o4[2],J2(c1 and B8>0 and Ca*3600/B8 or nil))
m0(o4[3],J2(h1>0 and vd/h1 or nil))
dg(id)
end
end
end
Q3="Settings"
local g7="bss_field_v3_"..tostring(j0.UserId)..".json"
local C8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function Ea(i9)
if C8 and not i9 then return false end
g0.hold=g0.hold or 0.18
if not writefile then return false end
local p0={version=3,theme=a0.theme,userId=j0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
khoangcachpart=a0.khoangcachpart,autoSp=t7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=M1[1],discovered=table.clone(l1.extra),tokenPriority={},misc=table.clone(g0),panel=a0.farmPanel}
for _,t in ipairs(S3) do p0.tokenPriority[t.id]=t.priority end
local ok,R2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(g7) then return end
local L1=F8:JSONEncode(p0)
writefile(g7,L1)
a0.savedData=F8:JSONDecode(L1)
end)
if not ok then warn(R2) end
return ok
end
local function fg()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local R0=isfile(g7) and g7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(R0) then
local L1=readfile(R0)
local zd=F8:JSONDecode(L1)
if R0==g7 then a0.savedData=zd end
return zd
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=j0.UserId then return nil end
return p0
end
local function gg(p0)
if not p0 then return false end
a0.applyTheme(p0.theme)
local function Fa(x,i2,hg)
return type(x)=="number" and math.clamp(x,1,hg) or i2
end
a0.walkSpeed=Fa(p0.walkSpeed,a0.walkSpeed,S5.maxWalkSpeed)
a0.jumpPower=Fa(p0.jumpPower,a0.jumpPower,S5.maxJumpPower)
a0.khoangcachpart=Fa(p0.khoangcachpart,a0.khoangcachpart,50)
d5.Text=tostring(a0.walkSpeed); e5.Text=tostring(a0.jumpPower); c6.Text=tostring(a0.khoangcachpart)
a0.movementReady=false
a0.setOutsideOnly(p0.outsideOnly==true)
a0.setSpeed(p0.speedOn~=false)
a0.setJump(p0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local h7=type(p0.misc)=="table" and p0.misc or {}
g0.hold=h7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(h7)
for k,C3 in pairs(ui.set) do C3(h7[k]==true or (k=="air" and h7.air==nil)) end
for k,h6 in pairs(ui.boxes) do h6(h7[k]) end
he(p0.autoSp==true)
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
if d1[p0.selectedField] then table.insert(M1,p0.selectedField) end
for c0,b in pairs(r7) do b.BackgroundColor3=c0==M1[1] and R3 or p2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then l1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,b in ipairs(s2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=S3[b.LayoutOrder]
if t and type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
T5[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and R3 or p2
end
end
end
local k4=p0.panel~="field"
a0.farmPanel=k4 and "token" or "field"
s2.Visible=k4;t2.Visible=not k4
z2.BackgroundColor3=k4 and j7 or p2
A2.BackgroundColor3=k4 and p2 or k7
I7=true
A0.reset()
return true
end
do
local u=UDim2.fromOffset
B1(R1,18,10,226,24,"CẤU HÌNH",true)
do
local w0=Color3.fromRGB
local Q5={{"Navy · Mặc định",table.clone(e0)},
{"Biển sâu",{w0(11,19,43),w0(240,249,249),w0(47,66,92),w0(23,31,58),w0(54,102,118),w0(211,238,237),w0(16,25,50)}},
{"Thạch anh",{w0(41,0,68),w0(253,252,248),w0(116,32,108),w0(68,0,99),w0(146,95,139),w0(250,247,234),w0(53,0,82)}},
{"Ngọc bích",{w0(9,35,40),w0(245,249,245),w0(34,109,82),w0(15,68,67),w0(69,127,107),w0(224,237,226),w0(12,51,52)}},
{"Rượu vang",{w0(44,44,44),w0(254,254,254),w0(85,45,74),w0(105,53,71),w0(179,136,151),w0(252,252,252),w0(72,48,56)}},
{"Đồng cổ",{w0(15,48,64),w0(252,246,243),w0(131,97,91),w0(52,64,80),w0(132,107,104),w0(245,228,220),w0(33,56,72)}},
{"Rừng đêm",{w0(27,33,26),w0(253,251,247),w0(113,142,85),w0(75,98,53),w0(156,164,110),w0(250,244,232),w0(50,64,38)}},
{"Dung nham",{w0(40,9,5),w0(253,239,234),w0(159,15,10),w0(92,10,4),w0(164,39,13),w0(248,208,193),w0(64,9,4)}}}
local Ga=g1(R1,u(254,6),u(224,30),"")
local o0=Instance.new("Frame",R1)
o0.Position=u(10,38)
o0.Size=u(476,222)
o0.ZIndex=50
o0.BorderSizePixel=0
o0.Active=true
o0.Visible=false
I0(o0)
a0.shade(o0,7,1,78)
local X3={}
function a0.applyTheme(id)
if type(id)~="number" or not Q5[id] then id=1 end
o0.Visible=false
if a0.theme==id then return end
local p=Q5[id][2]
if a0.theme or id~=1 then
local function m0(o,k)
local i2=o[k]
for i,v in ipairs(e0) do
if i2==v then o[k]=p[i];return end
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
R3,p2,j7,k7=p[3],p[4],p[3],p[3]
for g,Ad in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[Ad[1]],p[Ad[2]]) end
end
end
a0.theme=id
Ga.Text="Màu giao diện  ·  "..Q5[id][1].."  ▾"
Ga.TextSize=13
for i,b in ipairs(X3) do
b.Text=(i==id and "✓  " or "")..Q5[i][1]
b.TextColor3=Q5[i][2][2]
end
end
for i,m4 in ipairs(Q5) do
local k=i-1
local b=g1(o0,u(10+k%2*232,10+math.floor(k/2)*52),u(224,46),"")
X3[i]=b
b.ZIndex=51
b.TextSize=15
local c3=Instance.new("Frame",o0)
c3.Size=b.Size
c3.Position=b.Position
c3.ZIndex=51
c3.BackgroundColor3=Color3.new(1,1,1)
c3.BorderSizePixel=0
I0(c3)
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",c3)
g.Color=ColorSequence.new(m4[2][1],m4[2][3])
g.Rotation=8
b.Activated:Connect(function() a0.applyTheme(i) end)
end
Ga.Activated:Connect(function() o0.Visible=not o0.Visible end)
a0.applyTheme(1)
end
B1(R1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,ig=W2(R1,u(435,225),u(40,20),false,function(v) g0.standalone=v end)
ui.set.standalone=ig
local Ha=X5(R1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
g0.delay=math.clamp(tonumber(v) or g0.delay,0.12,1)
Ha.Text=string.format("%.2f",g0.delay)
end
ui.boxes.delay(g0.delay)
Ha.FocusLost:Connect(function() ui.boxes.delay(Ha.Text) end)
B1(R1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,N6=W2(R1,u(435,77),u(40,20),true,function(on) g0.air=on end)
ui.set.air=N6
B1(R1,18,106,400,22,"Speed chỉ ngoài field")
local _,jg=W2(R1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=jg
local Bd=g1(R1,u(18,140),u(222,38),"Lưu cấu hình")
Bd.BackgroundColor3=R3
local kg=g1(R1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local i3=B1(R1,18,192,466,25,"",true)
B1(R1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function lg()
local p0=fg()
if p0 and a0.autoFarm then d8() end
i3.Text=gg(p0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function Cd()
local ok,U4=pcall(lg)
C8=not ok
if not ok then
i3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(U4))
end
end
Bd.Activated:Connect(function()
local Dd=Ea(true)
if Dd then C8=false end
i3.Text=Dd and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
kg.Activated:Connect(Cd)
Cd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not C8 and not Ea() then i3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(a6.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
a6.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
o7.MouseButton1Click:Connect(function()
Ea()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
local p = workspace:FindFirstChild(R5); if p then p:Destroy() end
E1:Destroy()
end)
R8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(d5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,S5.maxWalkSpeed); d5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
S8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(e5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,S5.maxJumpPower); e5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
Sa.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(c6.Text); if not v then return end
a0.khoangcachpart = math.clamp(v,1,50); c6.Text = tostring(a0.khoangcachpart)
local p = workspace:FindFirstChild(R5)
if p then
local e1 = j0.Character
local p1 = e1 and e1:FindFirstChild("Head")
if p1 then p.CFrame = p1.CFrame * CFrame.new(0,a0.khoangcachpart,0) end
end
end)
do
local L0={}
function a0.refreshLocate()
local Ed={}
local function D8(u0,O0,p5)
if not u0 or not u0:IsA("BasePart") then return end
Ed[u0]=true
re(u0,O0,p5)
end
if L0.vic then
local p5=Color3.fromRGB(255,124,144)
local Fd=b5:FindFirstChild("WaitingThorn")
if Fd then D8(Fd,"Vicious Thorn",p5)
else
for _,f3 in ipairs(q4:GetChildren()) do
if f3:IsA("Model") and f3.Name:lower():find("vicious") then
D8(w7(f3),"Vicious · Lv "..(f3.Name:match("%d+") or "?"),p5)
end
end
end
end
if L0.windy then
D8(m7:FindFirstChild("Windy"),"Windy · Lv "..(se() or "?"),Color3.fromRGB(103,202,255))
end
if L0.stickers then
local n=0
for _,u0 in ipairs(U5:GetChildren()) do
if u0.Name=="HiddenStickerPart" then
n+=1
D8(u0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for u0 in pairs(a0.markers) do if not Ed[u0] then o5(u0) end end
end
local function Ia(q1,k0)
local i3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
q1.Activated:Connect(function()
if a0.minimized then return end
local on=not L0[k0]
L0[k0]=on or nil
p4:Create(q1.Thumb,i3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
p4:Create(q1,i3,{BackgroundColor3=on and e0[3] or e0[5]}):Play()
a0.refreshLocate()
end)
end
Ia(Td,"vic")
Ia(Ud,"windy")
Ia(Vd,"stickers")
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
Ta.MouseButton1Click:Connect(function()
if a0.minimized or workspace:FindFirstChild(R5) then return end
local e1 = j0.Character or j0.CharacterAdded:Wait()
local p1 = e1:WaitForChild("Head"); local l0 = e1:WaitForChild("HumanoidRootPart")
local u0 = Instance.new("Part")
u0.Name = R5; u0.Size = Vector3.new(6,0.5,6)
u0.Material = Enum.Material.Neon; u0.Color = Color3.fromRGB(0,255,0)
u0.Anchored = true; u0.CanCollide = true
u0.CFrame = p1.CFrame * CFrame.new(0,a0.khoangcachpart,0)
u0.Parent = workspace
p4:Create(l0, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
CFrame = u0.CFrame * CFrame.new(0,3,0)
}):Play()
end)
p7.MouseButton1Click:Connect(function()
if a0.minimized then return end
local p = workspace:FindFirstChild(R5); if p then p:Destroy() end
end)
end
local ok,R2=pcall(V0)
Ja()
if not ok then
if E8 then E8:Destroy() end
local O3="BeeField ["..Q3.."] "..tostring(R2)
warn(O3)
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
b.Text=O3
b.Activated:Connect(function() o0:Destroy() end)
o0.Name="BeeFieldError"
o0:SetAttribute("BeeFieldManaged",true)
o0.ResetOnSpawn=false
end
end
