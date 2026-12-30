local R3,pg,H8="Start"
local z3
local function Oa()
if z3 then z3:Destroy() z3=nil end
end
local function e5(m0,c0)
R3=c0
local N0=m0:FindFirstChild(c0) or m0:WaitForChild(c0,15)
if not N0 and pg then
z3=Instance.new("ScreenGui")
z3.Name="BeeFieldLoading"
z3.ResetOnSpawn=false
z3.DisplayOrder=500
local o0=Instance.new("TextLabel",z3)
o0.Size=UDim2.fromOffset(330,36)
o0.Position=UDim2.fromOffset(12,90)
o0.BackgroundColor3=Color3.fromRGB(17,45,78)
o0.TextColor3=Color3.fromRGB(249,247,247)
o0.Text="BeeField • Đang chờ "..c0
z3.Parent=pg
end
if not N0 then N0=m0:WaitForChild(c0,75) end
Oa()
if not N0 then error("Thiếu "..c0.." sau 90 giây",0) end
return N0
end
local function l7(m0,c0)
local b1=m0:FindFirstChild(c0)
if b1 then return b1 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function X0()
local Pa    = game:GetService("Players")
local x2        = game:GetService("UserInputService")
local t4 = game:GetService("TweenService")
local N2 = game:GetService("RunService")
local I8 = game:GetService("HttpService")
local B2
pcall(function() B2=game:GetService("VirtualInputManager") end)
local l0=Pa.LocalPlayer
R3="LocalPlayer"
if not l0 then
local A3=os.clock()+60
repeat
task.wait(0.1)
l0=Pa.LocalPlayer
until l0 or os.clock()>=A3
if not l0 then error("LocalPlayer unavailable",0) end
end
pg=e5(l0,"PlayerGui")
local J8=pg:FindFirstChild("BeeFieldError")
if J8 and J8:GetAttribute("BeeFieldManaged")==true then J8:Destroy() end
local U5 = "HeadPlatform_" .. l0.UserId
local V5 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(17,45,78),Color3.fromRGB(249,247,247),Color3.fromRGB(63,114,175),Color3.fromRGB(26,65,107),Color3.fromRGB(52,94,142),Color3.fromRGB(219,226,239),Color3.fromRGB(21,55,94)}
local S3  = e0[3]
local q2 = e0[4]
local m7 = e0[3]
local n7 = e0[3]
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
local W5, o7 = {}, {}
local l1={byId={},extra={}}
function l1.texture(L1)
if type(L1)~="string" then return nil end
local n=L1:match("[?&]id=(%d+)") or L1:match("^rbxassetid://(%d+)$") or L1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function l1.insert(L1,c0,X1,B3)
local id=l1.texture(L1)
if not id then return end
if l1.byId[id] then return l1.byId[id] end
if B3 and #T3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=X1==true,emoji=""}
table.insert(T3,t)
l1.byId[id]=t
if B3 then l1.extra[id]=t.name end
W5[id]=t.priority or nil
if not B3 then o7[id]=t.name end
if l1.draw then l1.draw(t,#T3) end
return t
end
function l1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local K8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not K8 or not K8:IsA("Decal") then return end
local id=l1.texture(K8.Texture)
if not id or l1.byId[id] then return end
local A1=x:GetAttribute("TokenType")
if type(A1)~="string" or #A1>32 or A1=="" then A1=nil end
l1.insert(id,A1,false,true)
end
for _, t in ipairs(T3) do
if t.priority then
W5[t.id] = true
end
o7[t.id] = t.emoji .. " " .. t.name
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
local L8 = e5(workspace,"Collectibles")
local Sa = e5(workspace,"Particles")
local p7 = l7(workspace,"NPCBees")
local X5 = l7(workspace,"HiddenStickers")
local f5 = l7(Sa,"WTs")
local u4 = l7(workspace,"Monsters")
local q7 = e5(l0,"CoreStats")
local v4 = e5(q7,"Pollen")
local Y5 = e5(q7,"Capacity")
R3="UI"
do
local Z2=workspace:FindFirstChild("FlowerZones")
if Z2 then
for c0,p0 in pairs(f1) do
local r2=Z2:FindFirstChild(c0)
if r2 and r2:IsA("BasePart") then
p0.zone=r2
p0.pos=r2.Position
end
end
end
end
local function g2(d0, f0)
if not f0 then return false end
if f0.zone and f0.zone.Parent then
local r2=f0.zone
local p=r2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=r2.Size.X/2 and math.abs(p.Z)<=r2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-f0.pos.Y)>=15 then return false end
local Ld = math.abs(d0.X - f0.pos.X)
local Md = math.abs(d0.Z - f0.pos.Z)
return Ld <= f0.sizeX / 2 and Md <= f0.sizeZ / 2
end
local function g5(s0)
local d0 = s0.Position
for c0, p0 in pairs(f1) do
if g2(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function M8(s0)
local n, _ = g5(s0)
return n
end
function a0.formatAmount(n)
if not n then return "—" end
for _,Z5 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return Z5=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,Z5) end
n=n/1000
end
return "999+ Qi"
end
local function n0(o0,E0)
if o0.Text~=E0 then o0.Text=E0 end
end
local function N8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function H0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function a3(k1, d0, B1, Nd, Ta)
local w4 = Instance.new("Frame")
w4.Size = B1
w4.Position = d0
w4.BackgroundTransparency = 1
w4.Parent = k1
local r1 = Instance.new("Frame")
r1.Size = UDim2.new(1, 0, 1, 0)
r1.BackgroundColor3 = e0[5]
r1.BorderSizePixel = 0
r1.Parent = w4
H0(r1, 999)
local i2 = Instance.new("Frame")
i2.Size = UDim2.new(1, -4, 1, -4)
i2.BackgroundColor3 = e0[2]
i2.BorderSizePixel = 0
i2.AnchorPoint = Vector2.new(0, 0.5)
i2.Parent = r1
H0(i2, 999)
local O8 = Instance.new("UIAspectRatioConstraint", i2)
O8.AspectRatio = 1
O8.AspectType = Enum.AspectType.ScaleWithParentSize
O8.DominantAxis = Enum.DominantAxis.Height
local E0 = Nd or false
local function Od(on)
local Pd = r1.AbsoluteSize.X
local Qd  = r1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, Pd - Qd - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function P8(on, Rd)
E0 = on
local Ua  = Od(on)
local Va = on and e0[3] or e0[5]
if Rd then
local k3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
t4:Create(i2,  k3, {Position = Ua}):Play()
t4:Create(r1, k3, {BackgroundColor3 = Va}):Play()
else
i2.Position = Ua
r1.BackgroundColor3 = Va
end
if Ta then Ta(E0) end
end
local T0 = Instance.new("TextButton")
T0.Size = UDim2.new(1, 0, 1, 0)
T0.BackgroundTransparency = 1
T0.Text = ""
T0.Parent = w4
T0.MouseButton1Click:Connect(function()
P8(not E0, true)
end)
task.defer(function()
P8(E0, false)
end)
return w4, function(Sd) P8(Sd, true) end
end
local function U0(k1, d0, B1, I0)
local b = Instance.new("TextButton", k1)
b.Position, b.Size, b.Text = d0, B1, I0
N8(b); return b
end
local function a6(k1, d0, B1, ph)
local b = Instance.new("TextBox", k1)
b.Position, b.Size = d0, B1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
N8(b); return b
end
local function b6(k1, d0, B1, I0)
local l = Instance.new("TextLabel", k1)
l.Position, l.Size, l.Text = d0, B1, I0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
N8(l); return l
end
local function Q8(k1, Td)
local u=UDim2.fromOffset
local N1=Instance.new("Frame",k1)
N1.Size=u(218,76)
N1.BackgroundColor3=e0[7]
N1.BorderSizePixel=0
H0(N1,10)
local c6=e0[2]
local function o0(x,y,w,h,O0,B1,l3)
local l=Instance.new("TextLabel",N1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=O0;l.TextColor3=l3;l.TextSize=B1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
o0(13,6,130,28,Td,15,c6)
local r0=o0(142,10,64,21,"",11,e0[2])
r0.TextXAlignment=Enum.TextXAlignment.Center
r0.BackgroundTransparency=0
H0(r0,7)
o0(13,38,90,28,"Locate",13,e0[6])
local r1=Instance.new("TextButton",N1)
r1.Size=u(48,24);r1.Position=u(158,40)
r1.Text="";r1.AutoButtonColor=false;r1.BackgroundColor3=e0[5]
H0(r1,12)
local i2=Instance.new("Frame",r1)
i2.Name="Thumb";i2.Size=u(18,18);i2.Position=u(3,3)
i2.BackgroundColor3=e0[2];i2.BorderSizePixel=0
H0(i2,9)
return N1,r0,r1
end
local F1 = Instance.new("ScreenGui", pg)
H8=F1
F1.Name = "PlayerControlUI"; F1.ResetOnSpawn = false
do
local R8,S8={},{}
a0.markers=S8
function a0.connect(Ud,Vd)
table.insert(R8,Ud:Connect(Vd))
end
local function Wd()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(R8) do c:Disconnect() end
table.clear(R8)
for _,x4 in pairs(S8) do
x4.ind:Destroy()
end
table.clear(S8)
end
F1.Destroying:Connect(Wd)
F1:SetAttribute("BeeFieldManaged",true)
for _,j2 in ipairs(F1.Parent:GetChildren()) do
if j2~=F1 and j2.Name==F1.Name and j2:GetAttribute("BeeFieldManaged")==true then j2:Destroy() end
end
end
local U3 = Instance.new("Frame", F1)
U3.Size = UDim2.fromOffset(500,35)
U3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,Xd)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=Xd
a0.gradients[g]={a,b}
end
U3.BorderSizePixel=0
a0.shade(U3,1,3,8)
local O0 = Instance.new("TextLabel", U3)
O0.Size = UDim2.new(1,0,0,35); O0.Position = UDim2.new(0,0,0,0)
O0.BackgroundTransparency=1
O0.Text = "fnnguyen's Script - Bee Swarm Simulator  ·  Navy 62"
O0.TextColor3 = e0[2]; O0.Font = Enum.Font.GothamBold
O0.TextSize = 16; O0.TextTransparency = 0
O0.TextXAlignment = Enum.TextXAlignment.Left
local r7 = U0(O0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
r7.BackgroundColor3 = e0[1]; r7.Font = Enum.Font.GothamBold; r7.TextColor3=Color3.fromRGB(255,141,151)
local d6 = U0(O0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
d6.BackgroundColor3 = e0[1]; d6.Font = Enum.Font.GothamBold; d6.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",U3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local f6 = Instance.new("Frame", a0.body)
f6.Size = UDim2.new(1,0,0,30); f6.Position = UDim2.fromOffset(0,0)
f6.BackgroundColor3 = e0[7]; f6.BorderSizePixel = 0
local m3 = Instance.new("Frame", a0.body)
m3.Size = UDim2.new(1,0,0,270); m3.Position = UDim2.fromOffset(0,30)
m3.BackgroundColor3 = e0[1]; m3.BorderSizePixel = 0
a0.shade(m3,7,1,78)
local Y1 = Instance.new("Frame", m3)
Y1.Size=UDim2.fromScale(1,1);Y1.BackgroundTransparency=1;Y1.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
local F0=Instance.new("Frame",Y1)
F0.Size=u(246,v[2]);F0.Position=u(12,v[1])
F0.BorderSizePixel=0;F0.BackgroundColor3=e0[7]
H0(F0,10)
local O0=b6(F0,u(12,6),u(214,23),v[3])
O0.BackgroundTransparency=1;O0.TextXAlignment=Enum.TextXAlignment.Left
O0.TextColor3=e0[2];O0.TextSize=14
end
end
local V3 = Instance.new("Frame", Y1)
V3.Name = "BeeContainer"
V3.Position=UDim2.fromOffset(270,12);V3.Size=UDim2.fromOffset(218,246)
V3.BackgroundTransparency = 1
local T8 = Instance.new("UIListLayout", V3)
T8.Padding=UDim.new(0,9);T8.HorizontalAlignment=Enum.HorizontalAlignment.Center
T8.SortOrder = Enum.SortOrder.LayoutOrder
local h5  = a6(Y1, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local U8  = U0(Y1, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local i5  = a6(Y1, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local V8  = U0(Y1, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local P0,j5,Y0,O1={},{},{},nil
local function C3(j0)
if Y0[j0]~=nil and P0.Parent and P0[j0]==Y0[j0] then
P0[j0]=j5[j0]
end
if j0=="JumpPower" and O1~=nil then
if P0.Parent and P0.UseJumpPower then P0.UseJumpPower=O1 end
O1=nil
end
Y0[j0],j5[j0]=nil,nil
end
function a0.releaseMovement()
C3("WalkSpeed")
C3("JumpPower")
end
local function Wa(j0,O2,E0,y4)
if not O2 then C3(j0);return end
if j0=="JumpPower" then
if O1==nil then O1=P0.UseJumpPower end
if not P0.UseJumpPower then P0.UseJumpPower=true end
end
local W8=P0[j0]
if W8~=Y0[j0] then j5[j0]=W8;Y0[j0]=nil end
if y4 or W8<E0 then
P0[j0]=E0
Y0[j0]=P0[j0]
end
end
function a0.syncMovement(y4)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=l0.Character and l0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=P0 then
a0.releaseMovement()
P0=h
end
local O2=a0.speedOn
if O2 and a0.outsideOnly then
local m0=l0.Character:FindFirstChild("HumanoidRootPart")
O2=m0~=nil and g5(m0)==nil
end
Wa("WalkSpeed",O2,a0.walkSpeed,y4=="WalkSpeed")
Wa("JumpPower",a0.jumpOn,a0.jumpPower,y4=="JumpPower")
end
local u=UDim2.fromOffset
local function Z0(y,o0,s1,T0,j0)
local l=b6(Y1,u(22,y),u(53,35),o0)
l.BackgroundTransparency=1;l.TextSize=13
s1.Position=u(77,y);s1.Size=u(70,35)
T0.Position=u(151,y);T0.Size=u(48,35)
local _,D3=a3(Y1,u(205,y+7),u(40,20),true,function(on)
a0[j0]=on
a0.syncMovement()
end)
return D3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=Z0(46,"Speed",h5,U8,"speedOn")
a0.setJump=Z0(88,"Jump",i5,V8,"jumpOn")
h5.Text=tostring(a0.walkSpeed)
i5.Text=tostring(a0.jumpPower)
end
b6(Y1,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local g6=a6(Y1,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
g6.Text=tostring(a0.khoangcachpart)
local Xa=U0(Y1,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local Ya=U0(Y1,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local s7=U0(Y1,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({h5,i5,g6,U8,V8,Xa,Ya,s7}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
s7.BackgroundColor3=e0[1];s7.TextColor3=Color3.fromRGB(255,141,151)
local _, h6,    Yd     = Q8(V3, "Vicious Bee")
local _, X8,  Zd   = Q8(V3, "Windy Bee")
local _, t7,   ae = Q8(V3, "Sticker")
local P2 = Instance.new("Frame", m3)
P2.Size = UDim2.new(1,0,1,0); P2.BackgroundTransparency = 1; P2.Visible = false
local E3 = Instance.new("Frame", P2)
E3.Position = UDim2.fromOffset(253,10); E3.Size = UDim2.fromOffset(115,40)
E3.BackgroundColor3 = e0[7]; E3.BorderSizePixel = 0
E3.BackgroundTransparency = 0.3; H0(E3)
local W3 = Instance.new("TextLabel", E3)
W3.Position = UDim2.fromOffset(5,0); W3.Size = UDim2.fromOffset(63,40)
W3.BackgroundTransparency = 1; W3.Text = "Auto Farm"
W3.TextColor3 = e0[2]; W3.Font = Enum.Font.GothamBold
W3.TextSize = 11; W3.TextXAlignment = Enum.TextXAlignment.Left
local s2 = Instance.new("TextLabel", E3)
s2.Position = UDim2.fromOffset(69,7); s2.Size = UDim2.fromOffset(41,26)
s2.Text = "False"; s2.TextColor3 = e0[2]
s2.Font = Enum.Font.GothamBold; s2.TextSize = 11
s2.BackgroundColor3 = e0[1]; s2.BorderSizePixel = 0
H0(s2)
local k5 = U0(P2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
k5.BackgroundColor3 = e0[4]
local z0 = Instance.new("TextLabel", P2)
z0.Position = UDim2.new(0,253,0,100); z0.Size = UDim2.new(0.514,-20,0,25)
z0.BackgroundColor3 = e0[7]; z0.Text = "Mục tiêu: --"
z0.TextColor3 = e0[2]; z0.Font = Enum.Font.Gotham; z0.TextSize = 12
H0(z0)
local i6 = Instance.new("Frame", P2)
i6.Size = UDim2.new(0.486,0,1,0); i6.BackgroundTransparency = 1
local j6 = Instance.new("Frame", i6)
j6.Size = UDim2.new(1,0,0,30); j6.Position = UDim2.new(0,10,0,10)
j6.BackgroundTransparency = 1
local C2 = Instance.new("TextButton", j6)
C2.Size = UDim2.new(0.5,-5,1,0); C2.Position = UDim2.new(0,0,0,0)
C2.BackgroundColor3 = m7; C2.BorderSizePixel = 0
C2.Text = "Token"; C2.Font = Enum.Font.GothamBold
C2.TextSize = 13; C2.TextColor3 = e0[2]
H0(C2, 6)
local D2 = Instance.new("TextButton", j6)
D2.Size = UDim2.new(0.5,-5,1,0); D2.Position = UDim2.new(0.5,5,0,0)
D2.BackgroundColor3 = q2; D2.BorderSizePixel = 0
D2.Text = "Field"; D2.Font = Enum.Font.GothamBold
D2.TextSize = 13; D2.TextColor3 = e0[2]
H0(D2, 6)
local t2 = Instance.new("ScrollingFrame", i6)
t2.Size = UDim2.new(1,-20,0,210); t2.Position = UDim2.new(0,10,0,50)
t2.BackgroundColor3 = e0[1]; t2.BorderSizePixel = 0
t2.ScrollBarThickness = 6; t2.CanvasSize = UDim2.new(0,0,0,0)
H0(t2)
local l5 = Instance.new("UIGridLayout", t2)
l5.CellSize = UDim2.new(0,210,0,26)
l5.CellPadding = UDim2.new(0,4,0,4)
l5.HorizontalAlignment = Enum.HorizontalAlignment.Left
l5.SortOrder = Enum.SortOrder.LayoutOrder
local Za = Instance.new("UIPadding", t2)
Za.PaddingLeft = UDim.new(0,5); Za.PaddingTop = UDim.new(0,4)
local u2 = Instance.new("ScrollingFrame", i6)
u2.Size = UDim2.new(1,-20,0,210); u2.Position = UDim2.new(0,10,0,50)
u2.BackgroundColor3 = e0[1]; u2.BorderSizePixel = 0
u2.ScrollBarThickness = 6; u2.CanvasSize = UDim2.new(0,0,0,0)
u2.Visible = false
H0(u2)
local m5 = Instance.new("UIGridLayout", u2)
m5.CellSize = UDim2.new(0,210,0,32)
m5.CellPadding = UDim2.new(0,4,0,4)
m5.HorizontalAlignment = Enum.HorizontalAlignment.Left
m5.SortOrder = Enum.SortOrder.LayoutOrder
local ab = Instance.new("UIPadding", u2)
ab.PaddingLeft = UDim.new(0,5); ab.PaddingTop = UDim.new(0,4)
function l1.draw(t,i)
local T0 = Instance.new("TextButton", t2)
T0.BackgroundColor3 = t.priority and S3 or q2
T0.BorderSizePixel = 0
T0.Text = t.name
T0.Font = Enum.Font.Gotham
T0.TextSize = 11
T0.TextColor3 = e0[2]
T0.TextXAlignment = Enum.TextXAlignment.Left
T0.LayoutOrder = i
H0(T0, 4)
local bb = Instance.new("UIPadding", T0)
bb.PaddingLeft = UDim.new(0,29)
bb.PaddingRight = UDim.new(0,4)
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
W5[t.id] = t.priority or nil
T0.BackgroundColor3 = t.priority and S3 or q2
end)
end
for i,t in ipairs(T3) do l1.byId[t.id]=t;l1.draw(t,i) end
do
local c=L8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(l1.observe,x.Parent)
elseif x.Name=="C" then task.defer(l1.observe,x) end
end)
F1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(L8:GetChildren()) do l1.observe(x) end
end
l5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
t2.CanvasSize = UDim2.new(0,0,0, l5.AbsoluteContentSize.Y + 10)
end)
local be = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local u7 = {}
local function ce(c0)
for _, n in ipairs(M1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(be) do
local fb = Instance.new("TextButton", u2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = q2
fb.LayoutOrder = i
H0(fb, 4)
local de = Instance.new("UIPadding", fb)
de.PaddingLeft = UDim.new(0,33)
u7[n] = fb
fb.MouseButton1Click:Connect(function()
if ce(n) then
table.clear(M1)
fb.BackgroundColor3 = q2
else
table.clear(M1)
table.insert(M1, n)
for c0, T0 in pairs(u7) do
T0.BackgroundColor3 = c0 == n and n7 or q2
end
end
end)
end
do
local ee={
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
local cb={}
local Z2=workspace:FindFirstChild("FlowerZones")
for c0,T0 in pairs(u7) do
local c1=Instance.new("ImageLabel")
c1.Name="FieldIcon"
c1.BackgroundTransparency=1
c1.AnchorPoint=Vector2.new(0,0.5)
c1.Position=UDim2.new(0,-29,0.5,0)
c1.Size=UDim2.fromOffset(24,24)
c1.ScaleType=Enum.ScaleType.Fit
c1.Active=false
c1.Image=ee[c0] or ""
c1.Parent=T0
cb[c0]=c1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function db(F3,c1)
if not F3 then return false end
local b3=F3:FindFirstChild("FieldIcon") or F3:FindFirstChild("Icon") or F3
local L1
if b3:IsA("ImageLabel") or b3:IsA("ImageButton") then L1=b3.Image
elseif b3:IsA("Decal") then L1=b3.Texture
elseif b3:IsA("StringValue") then L1=b3.Value end
local id=L1 and l1.texture(L1)
if not id then return false end
c1.Image=id
if b3:IsA("ImageLabel") or b3:IsA("ImageButton") then
c1.ImageRectOffset=b3.ImageRectOffset
c1.ImageRectSize=b3.ImageRectSize
end
return true
end
local fe=game:GetService("ReplicatedStorage")
local eb={}
for _,m0 in ipairs({fe,l0.PlayerGui}) do
local b1=m0:FindFirstChild("FieldIcons",true)
if b1 then table.insert(eb,b1) end
end
for c0,c1 in pairs(cb) do
if db(Z2 and Z2:FindFirstChild(c0),c1) then continue end
for _,b1 in ipairs(eb) do
if b1 and db(b1:FindFirstChild(c0),c1) then break end
end
end
end)
end
m5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
u2.CanvasSize = UDim2.new(0,0,0, m5.AbsoluteContentSize.Y + 10)
end)
C2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
t2.Visible = true; u2.Visible = false
C2.BackgroundColor3 = m7
D2.BackgroundColor3 = q2
end)
D2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
t2.Visible = false; u2.Visible = true
C2.BackgroundColor3 = q2
D2.BackgroundColor3 = n7
end)
local E2=Instance.new("ScrollingFrame",m3)
E2.Size=UDim2.fromScale(1,1)
E2.BackgroundTransparency=1
E2.BorderSizePixel=0
E2.Visible=false
E2.Active=true
E2.ScrollingDirection=Enum.ScrollingDirection.X
E2.CanvasSize=UDim2.fromOffset(1000,0)
E2.ScrollBarThickness=6
E2.ScrollBarImageColor3=e0[6]
local F2=Instance.new("Frame",E2)
F2.Size=UDim2.fromOffset(500,270)
F2.BackgroundTransparency=1
local g0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function C1(k1,x,y,w,h,n3,c6)
local l=b6(k1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),n3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=c6 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=c6 and 12 or 13
l.TextColor3=c6 and e0[6] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function Z0(x,y,j0,c0)
local F0=Instance.new("Frame",F2)
F0.Position=u(x,y); F0.Size=u(230,36); F0.BorderSizePixel=0
F0.BackgroundTransparency=1;F0.BackgroundColor3=q2; H0(F0,7)
C1(F0,10,0,j0=="petal" and 88 or 165,36,c0)
if j0=="petal" then
local n5=U0(F0,u(100,6),u(68,24),"config")
n5.TextSize=12
H0(n5,5)
ui.petalConfig=n5
end
if j0 then
local _,D3=a3(F0,u(178,8),u(40,20),false,function(v) g0[j0]=v end)
ui.set[j0]=D3
end
end
Z0(12,7,"petal","Nhặt Petal")
C1(F2,36,42,152,20,"↳ Đào cây Petal")
local _,ge=a3(F2,u(193,44),u(34,17),false,function(v) g0.digBloom=v end)
ui.set.digBloom=ge
Z0(12,70,"precise","Precise Bee")
C1(F2,36,99,148,20,"↳ Chỉ ô cuối")
local _,he=a3(F2,u(193,101),u(34,17),false,function(v) g0.preciseLast=v end)
ui.set.preciseLast=he
Z0(12,118,"bubble","Chạm Bubble")
Z0(256,7,"mobs","Giữ khoảng cách quái")
Z0(256,49,"red","Né vùng đỏ")
Z0(256,91,nil,"")
Z0(12,160,nil,"Auto Sprinkler")
local function gb(j0,x,y,c0,lo,hi)
C1(F2,x+10,y,155,36,c0)
local s1=a6(F2,u(x+160,y+4),u(60,28),"")
s1.BackgroundColor3=e0[4]
local function k6(E0)
local n=tonumber(E0)
if n and n==n then g0[j0]=math.clamp(n,lo,hi) end
s1.Text=tostring(g0[j0])
end
ui.boxes[j0]=k6
k6(g0[j0])
s1.FocusLost:Connect(function() k6(s1.Text) end)
end
gb("gap",256,91,"Cách quái (stud)",6,36)
gb("radius",256,133,"Tầm nhặt (stud)",12,150)
Z0(256,172,"balloon","Nộp cả Balloon")
ui.live=C1(F2,16,229,264,17,"Chờ Auto Farm",true)
local v7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local ie,je,l6=c:ToHSV()
local X3=ie*360
if l6<=0.22 then return 11 end
if je<0.16 then return l6>=0.72 and 1 or 10 end
if X3<15 or X3>=345 then return 2 end
if X3<43 then return 3 end
if X3<72 then return 4 end
if X3<158 then return 5 end
if X3<195 then return 6 end
if X3<253 then return 7 end
if X3<292 then return 8 end
return 9
end
local k0=Instance.new("Frame",F2)
k0.Size=UDim2.fromScale(1,1)
k0.BackgroundColor3=e0[1]
k0.BorderSizePixel=0
k0.Active=true
k0.ZIndex=30
k0.Visible=false
local Y8={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local Y3={}
local O1=U0(k0,u(16,12),u(320,32),"")
local c3=U0(k0,u(346,12),u(136,32),"Xong")
local m6=C1(k0,16,184,468,28,"")
local o5=C1(k0,16,219,468,32,"",true)
o5.TextWrapped=true
O1.ZIndex=31;c3.ZIndex=31;m6.ZIndex=31;o5.ZIndex=31
local p5=U0(k0,u(0,46),UDim2.new(1,0,1,-46),"")
p5.BackgroundTransparency=1
p5.AutoButtonColor=false
p5.ZIndex=32
p5.Visible=false
local o3=Instance.new("Frame",k0)
o3.Position=u(16,47)
o3.Size=u(320,110)
o3.BackgroundColor3=e0[4]
o3.BorderSizePixel=0
o3.ZIndex=33
o3.Visible=false
H0(o3,6)
local y2={}
local function n6(v2)
o3.Visible=v2
p5.Visible=v2
O1.Text="Chế độ: "..Y8[g0.petalMode]..(v2 and "  ▲" or "  ▼")
for i,Z0 in ipairs(y2) do
local z4=i==g0.petalMode
Z0.Text=(z4 and "   ✓   " or "         ")..Y8[i]
Z0.BackgroundColor3=z4 and S3 or q2
end
end
local function G3()
local V0={}
for i,b in ipairs(Y3) do
local on=g0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..v7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(V0,v7[i][1]) end
end
n6(false)
m6.Text=g0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or g0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
o5.Text=#V0>0 and table.concat(V0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(p0)
g0.petalMode=(p0.petalMode==2 or p0.petalMode==3) and p0.petalMode or 1
g0.petalColors={}
if type(p0.petalColors)=="table" then
for i=1,#v7 do
local j0=tostring(i)
if p0.petalColors[j0]==true then g0.petalColors[j0]=true end
end
end
G3()
end
for i,c in ipairs(v7) do
local b=U0(k0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
Y3[i]=b
b.Activated:Connect(function()
local k=tostring(i)
g0.petalColors[k]=not g0.petalColors[k] or nil
G3()
end)
end
for i,o0 in ipairs(Y8) do
local Z0=U0(o3,u(4,4+(i-1)*35),u(312,32),o0)
Z0.ZIndex=34
Z0.TextXAlignment=Enum.TextXAlignment.Left
H0(Z0,4)
y2[i]=Z0
Z0.Activated:Connect(function()
g0.petalMode=i
G3()
end)
end
O1.Activated:Connect(function() n6(not o3.Visible) end)
p5.Activated:Connect(function() n6(false) end)
ui.petalConfig.Activated:Connect(function() n6(false);k0.Visible=true end)
c3.Activated:Connect(function() n6(false);k0.Visible=false end)
ui.setPetalFilter({})
end
local w7 = false
local A4             = {}
local q5         = {}
local B4        = {}
local ke   = 3
local le = 8
local _, me = a3(
F2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(l6)
w7 = l6
if l6 then
table.clear(q5)
table.clear(B4)
end
end
)
do
local ne = "Petal Wand"
local H3=Instance.new("Frame",P2)
H3.Position=UDim2.new(1,-125,0,10)
H3.Size=UDim2.fromOffset(115,40)
H3.BackgroundColor3=E3.BackgroundColor3
H3.BackgroundTransparency=0.3
H3.BorderSizePixel=0
H0(H3)
local C4=Instance.new("TextLabel",H3)
C4.BackgroundTransparency=1
C4.Size=UDim2.fromOffset(62,22)
C4.Position=UDim2.fromOffset(5,1)
C4.Text="Auto Dig"
C4.Font=Enum.Font.GothamBold
C4.TextSize=12
C4.TextColor3=e0[2]
local o0 = Instance.new("TextLabel", H3)
o0.Size = UDim2.fromOffset(107,15)
o0.Position = UDim2.fromOffset(4,23)
o0.BackgroundTransparency = 1
o0.TextColor3 = e0[2]
o0.TextSize = 11
o0.TextColor3=e0[6]
o0.Text = "phím tắt P"
local function r0(E0)
a0.digStatus = E0
end
local o6, C3
local function p6()
local up = C3
if not up then return true end
local ok = pcall(up)
if ok then C3 = nil end
return ok
end
local function i0()
local j2 = o6
o6 = nil
if j2 and j2 ~= coroutine.running() then pcall(task.cancel, j2) end
if not p6() then warn("Auto Dig: không nhả được input") end
if o0.Parent then r0("Tắt") end
end
local q6
local function p3(r2, oe)
local w2 = r2.CFrame:PointToObjectSpace(oe)
local x7 = r2.Size * 0.5
return math.abs(w2.X) <= x7.X and math.abs(w2.Z) <= x7.Z
and w2.Y >= -x7.Y - 3 and w2.Y <= x7.Y + 12
end
local function pe(W0)
local m0 = W0:FindFirstChild("HumanoidRootPart")
local Z2 = workspace:FindFirstChild("FlowerZones")
if not m0 or not Z2 then r0("Chờ vùng hoa") return false end
local d0 = m0.Position
if q6 and q6.Parent == Z2 and p3(q6, d0) then return true end
q6 = nil
for _, r2 in ipairs(Z2:GetChildren()) do
if r2:IsA("BasePart") and p3(r2, d0) then
q6 = r2
return true
end
end
r0("Ngoài ruộng")
return false
end
local function hb()
if not p6() then error("Input release failed") end
if a0.usingStation then r0("Tạm dừng");return end
local W0 = l0.Character
local Q0 = W0 and W0:FindFirstChildOfClass("Humanoid")
if not Q0 or Q0.Health <= 0 then r0("Chờ hồi sinh") return end
if not pe(W0) then return end
if x2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or x2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
r0("Tạm dừng")
return
end
local D4 = W0:FindFirstChild(ne)
if not D4 then r0("Chờ gậy") return end
local ib = W0:FindFirstChildOfClass("Tool")
if ib and ib ~= D4 then r0("Tool khác") return end
if D4:IsA("Tool") then
if not D4.Enabled then r0("Chờ Tool") return end
r0("Tool")
C3 = function() D4:Deactivate() end
D4:Activate()
elseif D4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then r0("Tạm dừng") return end
local d0 = x2:GetMouseLocation()
local pg = l0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, K0 in ipairs(pg:GetGuiObjectsAtPosition(d0.X,d0.Y)) do
if K0.Active or K0:IsA("GuiButton") or K0:IsDescendantOf(F1) then
r0("Trỏ ra ngoài UI")
return
end
end
r0("Petal Click")
if mouse1click then mouse1click() return end
if mouse1press and mouse1release then
C3 = mouse1release
mouse1press()
elseif click then
click()
return
else
C3 = function() B2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
B2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
end
else
r0("Sai loại gậy")
return
end
task.wait(0.05)
if not p6() then error("Input release failed") end
end
local Z8,jb=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or Z8 or b0<jb then return end
Z8=true
jb=b0+math.max(0.15,g0.delay)
task.spawn(function()
local ok=pcall(hb)
if not ok then p6() end
Z8=false
if not a0.digEnabled and a0.scriptEnabled then r0("Tắt") end
end)
end
local function qe(O2)
a0.digEnabled=O2
i0()
if not O2 or not a0.scriptEnabled then return end
r0("Chuẩn bị")
o6 = task.defer(function()
task.wait(0.4)
while o6 == coroutine.running() and a0.scriptEnabled and F1.Parent do
local E4 = os.clock()
local ok = pcall(hb)
if not ok then
p6()
r0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, g0.delay - (os.clock() - E4)))
end
end
if o6 == coroutine.running() then i0() end
end)
end
r0("Tắt")
a0.stopDig = i0
F1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
i0()
end)
local _,re=a3(H3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, qe)
ui.dig=re
do
local u=UDim2.fromOffset
local P1=Instance.new("Frame",E2)
P1.Size=u(500,262)
P1.Position=u(500,0)
P1.BackgroundTransparency=1
local function r6(k1,x,y,w,O0,to)
local b=U0(k1,u(x,y),u(w,24),O0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
H0(b,5)
b.Activated:Connect(function()
t4:Create(E2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
r6(F2,286,234,198,"Booster & Dispenser  ›",500)
r6(P1,14,234,92,"‹  Misc",0)
local kb={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function a9(k1,x,y,j0)
local _,D3=a3(k1,u(x,y),u(36,18),false,function(on)
g0[j0]=on
if not on and j0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[j0]=D3
end
local function Z1(y,O0,j0,d1,Y0,lb)
local F0=Instance.new("Frame",P1)
F0.Size=u(468,36);F0.Position=u(14,y)
F0.BackgroundColor3=e0[7]
F0.BorderSizePixel=0;H0(F0,6)
C1(F0,10,0,122,36,O0,true)
local o5=C1(F0,138,0,184,36,"")
o5.TextSize=11
local n5=U0(F0,u(328,6),u(76,24),"config")
H0(n5,5)
a9(F0,420,9,j0)
local k0=Instance.new("Frame",P1)
k0.Size=u(500,260);k0.BackgroundColor3=e0[1]
k0.Active=true;k0.BorderSizePixel=0;k0.Visible=false
C1(k0,15,7,310,26,O0.."  /  Chọn máy",true)
local c3=U0(k0,u(395,7),u(88,26),"Xong")
H0(c3,4)
n5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=k0;k0.Visible=true
end)
c3.Activated:Connect(function() k0.Visible=false end)
for i=d1,Y0 do
local s=kb[i]
local x=(i-d1)<5 and 12 or 260
local b9=40+((i-d1)%5)*35
local k="auto:"..s[1]
C1(k0,x,b9,115,26,s[2]).TextSize=12
local y7=C1(k0,x+113,b9,81,26,"Chưa rõ")
y7.TextSize=11
a9(k0,x+194,b9+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=y7,booster=lb,master=j0}
end
if lb then
C1(k0,260,40,195,26,"Farm field được buff",true)
a9(k0,454,44,"followBoost")
local mb=C1(k0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
mb.TextWrapped=true;mb.TextSize=12
end
for j,o0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=U0(k0,u(14+(j-1)*126,222),u(118,28),o0)
H0(b,4)
b.Activated:Connect(function()
for i=d1,Y0 do ui.set[ui.stations[i].key](j==1) end
end)
end
k0.ZIndex=40
for _,x in ipairs(k0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,r5=0,0
for i=d1,Y0 do
local e=ui.stations[i]
if g0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then r5+=1 end
end
end
o5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,Y0-d1+1,r5)
end
end
local se=Z1(44,"Auto Booster","autoBooster",1,3,true)
local te=Z1(86,"Auto Dispenser","autoDispenser",4,#kb,false)
function ui.stationCounts() se();te() end
ui.stationCounts()
ui.once=U0(P1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=S3;H0(ui.once,5)
ui.stationInfo=C1(P1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local Q1 = Instance.new("Frame", m3)
Q1.Size = UDim2.new(1,0,1,0); Q1.BackgroundTransparency = 1; Q1.Visible = false
a0.statsPage=Instance.new("Frame",m3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local ue={main=Y1,farm=P2,stats=a0.statsPage,misc=E2,setting=Q1}
local Y3={}
local function nb(c0)
a0.activeTab=c0
for j0,P1 in pairs(ue) do
P1.Visible=j0==c0
Y3[j0].BackgroundColor3=j0==c0 and e0[3] or e0[7]
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local j0=c0:lower()
local b=U0(f6,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
Y3[j0]=b
b.MouseButton1Click:Connect(function() nb(j0) end)
end
nb("main")
end
local c9, ob, s6
O0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
c9 = true; ob = i.Position; s6 = U3.Position
end
end)
O0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then c9 = false end
end)
a0.connect(x2.InputChanged,function(i)
if c9 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - ob
U3.Position = UDim2.new(s6.X.Scale, s6.X.Offset+d.X, s6.Y.Scale, s6.Y.Offset+d.Y)
end
end)
local function I3(pb, qb)
pb.Text=qb and "Có mặt" or "Vắng"
pb.BackgroundColor3=qb and Color3.fromRGB(34,78,127) or e0[4]
end
local function d9()
for _, c in ipairs(u4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function ve()
local w = p7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function z7(t6)
if not t6:IsA("Model") then return nil end
if t6.PrimaryPart then return t6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = t6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(t6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function s5(u0)
local x4=a0.markers[u0]
if x4 then
a0.markers[u0]=nil
x4.ind:Destroy()
end
end
local function we(u0,O0,l3)
local f9=a0.markers[u0]
if f9 then
if f9.name.Text~=O0 then f9.name.Text=O0 end
return
end
local u=UDim2.fromOffset
local Q2=Instance.new("Frame",F1)
Q2.Name="LocateIndicator";Q2.Size=u(144,40);Q2.AnchorPoint=Vector2.new(0.5,0.5)
Q2.Visible=false;Q2.BorderSizePixel=0;Q2.BackgroundTransparency=0.08
Q2.BackgroundColor3=e0[1]
H0(Q2,10)
local rb=Instance.new("UIStroke",Q2)
rb.Color=l3;rb.Transparency=0.58
local function a1(x,y,w,h,n3,B1,t5)
local l=Instance.new("TextLabel",Q2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=n3;l.TextColor3=t5
l.TextSize=B1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local r6=a1(5,8,24,24,"●",16,l3)
r6.TextXAlignment=Enum.TextXAlignment.Center
local c0=a1(33,3,108,17,O0,12,Color3.new(1,1,1))
local T1=a1(33,20,108,16,"",11,e0[6])
local u6=Instance.new("UIScale",Q2);u6.Scale=0.82
t4:Create(u6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[u0]={ind=Q2,arrow=r6,name=c0,distance=T1,updated=0}
end
a0.connect(N2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local sb=workspace.CurrentCamera
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for u0,m in pairs(a0.markers) do
if not u0.Parent then s5(u0);continue end
if not sb or not m0 then m.ind.Visible=false;continue end
local pt,u5=sb:WorldToScreenPoint(u0.Position)
local B1=F1.AbsoluteSize
local cx,cy=B1.X/2,B1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not u5 then
if dx==0 and dy==0 then dy=1 end
local tb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/tb,dy/tb
else dy-=36 end
local q0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(q0,1-math.exp(-24*dt)) or q0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=u5 and "●" or "➤"
m.arrow.Rotation=u5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(u0.Position-m0.Position).Magnitude)
end
end
end)
local function xe()
for _, c in ipairs(u4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function ub()
if a0.refreshLocate then a0.refreshLocate() end
end
local function ye()
if not a0.scriptEnabled then return end
I3(h6, f5:FindFirstChild("WaitingThorn") ~= nil or d9())
I3(X8, ve())
local h1 = 0
for _, c in ipairs(X5:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
I3(t7, h1 > 0)
if h1 > 0 then t7.Text = tostring(h1) end
end
ye()
local function g9()
local h1 = 0
for _, c in ipairs(X5:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
t7.Text = h1 > 0 and tostring(h1) or "0"
t7.BackgroundColor3=h1>0 and Color3.fromRGB(34,78,127) or e0[4]
end
g9()
a0.connect(X5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then g9() end end)
a0.connect(X5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then g9(); s5(c) end end)
a0.connect(f5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then I3(h6,true) end end)
a0.connect(f5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then s5(c); I3(h6,d9()) end end)
a0.connect(u4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not f5:FindFirstChild("WaitingThorn") then I3(h6,true) end
if string.find(ln,"windy") then ub() end
end
end)
a0.connect(u4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = z7(c); if bp then s5(bp) end
I3(h6, f5:FindFirstChild("WaitingThorn") ~= nil or d9())
end
if string.find(ln,"windy") then ub() end
end
end)
a0.connect(p7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then I3(X8,true) end end)
a0.connect(p7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then s5(c); I3(X8,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(V5.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function h9(N0)
local v5=a0.decals[N0]
if v5 and v5.part.Parent==N0 and v5.part.Name=="FrontDecal" and v5.part.Texture==v5.raw then return v5.id end
local f=N0:FindFirstChild("FrontDecal") or N0:FindFirstChild("BackDecal")
if not f then return nil end
local id=l1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[N0]={part=f,raw=f.Texture,id=id} end
return id
end
local function ze(on)
if on then
s2.Text = "True"; s2.BackgroundColor3 = Color3.fromRGB(34,78,127); s2.TextColor3=Color3.fromRGB(107,232,177)
k5.Text = "⏹ Tắt Auto Farm"; k5.BackgroundColor3 = e0[3]
else
s2.Text = "False"; s2.BackgroundColor3 = e0[1]; s2.TextColor3=Color3.fromRGB(255,141,151)
k5.Text = "▶ Bật Auto Farm"; k5.BackgroundColor3 = e0[4]
n0(z0,"Mục tiêu: --")
end
end
local Ae = 2.5
local a2 = false
local vb = 6
local v6 = Vector3.new(0, -100000, 0)
local function i9()
if Y5.Value > 0 and v4.Value >= Y5.Value then
a2 = true
elseif v4.Value <= 0 then
a2 = false
end
end
a0.connect(v4:GetPropertyChangedSignal("Value"),i9)
a0.connect(Y5:GetPropertyChangedSignal("Value"),i9)
i9()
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
local h0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, f1["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, f1["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local wb = {
["Sunflower Field -> Dandelion Field"]  = h0[1],
["Sunflower Field -> Mushroom Field"]   = h0[1],
["Dandelion Field -> Mushroom Field"]   = h0[2],
["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Sunflower Field -> Spider Field"]        = h0[3],
["Sunflower Field -> Bamboo Field"]        = h0[3],
["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Spider Field -> Bamboo Field"]           = h0[2],
["Spider Field -> Pineapple Patch"]        = { f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, f1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
local xb = {
["Sunflower Field"]   = { WP.cong_1_sunflower },
["Dandelion Field"]   = h0[17],
["Mushroom Field"]    = h0[17],
["Clover Field"]      = { WP.gan_spawn_chung, f1["Dandelion Field"].pos },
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
local function Be(yb, zb, w6)
local Ab  = 1
local j9 = math.huge
for i, d0 in ipairs(yb) do
local d = (d0 - zb).Magnitude
if d < j9 then
j9 = d
Ab  = i
end
end
local Ce = (zb - w6).Magnitude
if Ce < j9 then
return #yb + 1
end
return Ab
end
local function k9(R0,d0,q0,Z3)
if not R0 or #R0==0 then return {} end
if Z3 then
local F4={}
for i=#R0,1,-1 do F4[#F4+1]=R0[i] end
R0=F4
end
local R2={}
for i=Be(R0,d0,q0 or d0),#R0 do
if (R0[i]-d0).Magnitude>vb then R2[#R2+1]=R0[i] end
end
return R2
end
local function De(a,b,d0)
local R0=wb[a.." -> "..b]
local F4=not R0 and wb[b.." -> "..a]
if not R0 and not F4 then return nil end
return k9(R0 or F4,d0,f1[b] and f1[b].pos,F4)
end
local function Ee(c0,d0)
return k9(xb[c0],d0,f1[c0] and f1[c0].pos)
end
local function Fe(c0,d0)
local G2=l0:FindFirstChild("SpawnPos")
return k9(xb[c0],d0,G2 and G2.Value.Position,true)
end
local y1=0
local function G1(h,r,G0,i0,x6,l9,A7,Ge,He)
local H2=y1
local m1=1
local function J3()
return H2~=y1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or l0.Character~=r.Parent or h.Health<=0 or (i0 and i0())
end
local function B7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function Bb(t1,R0)
local z1,u1=1,false
local G4
if R0 then
G4=R0.Blocked:Connect(function(i) if i>=z1 then u1=true end end)
end
local function v1()
local C7
local K3=r.Position
local H4=K3
local function Cb(b0)
local m9=a0.jumpOrigin
local p=r.Position
if m9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (m9.X-p.X)^2+(m9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(t1) do
z1=i
local q=wp.Position
local Y0=i==#t1
local Db=wp.Action==Enum.PathWaypointAction.Jump
local C0,j1,w5=math.huge,os.clock(),0
local q3,n9=0,0
local D7=Db
local x5
local x0=q-r.Position
local y6=t1[i-1] and t1[i-1].Position or He or H4
local o9=t1[i+1] and t1[i+1].Position or Ge
local Eb=false
local a4=q-y6
local I4=math.sqrt(a4.X^2+a4.Z^2)
if o9 and I4>0.5 and not Db and not A7 then
local D1=o9-q
local Ie=a4.X*D1.X+a4.Z*D1.Z
Eb=Ie>0.96*I4*math.sqrt(D1.X^2+D1.Z^2) and math.abs(D1.Y)<6
end
while true do
if J3() or u1 then return false end
if B7(G0,x6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
C7=C7 or b0
if b0-C7>1.5 then return false end
N2.PreSimulation:Wait()
continue
elseif C7 then
return false
end
local d0=r.Position
local S0=q-d0
local d=math.sqrt(S0.X*S0.X+S0.Z*S0.Z)
local I2=h.FloorMaterial==Enum.Material.Air
local y5=Y0 and x6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if Eb and (I2 or math.abs(S0.Y)<5.5) and S0.Y<=3 then
local Fb=-(a4.X*S0.X+a4.Z*S0.Z)/I4
local Je=math.abs(a4.X*S0.Z-a4.Z*S0.X)/I4
if Fb>=0 and Fb<24 and Je<=4 then
h:MoveTo(o9)
if Y0 then return true end
break
end
end
local E7=false
do
local dx,dz=d0.X-K3.X,d0.Z-K3.Z
local t=math.clamp(((q.X-K3.X)*dx+(q.Z-K3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-K3.X-t*dx,q.Z-K3.Z-t*dz
E7=x*x+z*z<=y5*y5 and (math.abs(S0.Y)<=5.5 or (I2 and S0.Y<0))
end
local J4=x0.X*S0.X+x0.Z*S0.Z<=0
if Y0 and I2 and (x5 or E7 or d<=y5 or (J4 and d<=y5+3)) then
x5=x5 or b0
if b0-x5>2 then return false end
h:Move(Vector3.zero,false)
K3=d0
N2.PreSimulation:Wait()
continue
end
if Y0 and (x5 or (E7 and J4)) then
if math.abs(S0.Y)<=5.5 and d<=y5+(A7 and 1.5 or 2) then return true end
x5=nil
end
if (not Y0 and E7) or B7(q,y5) then
if D7 and not I2 and not Y0 then
h:MoveTo(t1[i+1].Position)
Cb(b0)
end
break
end
if I2 then
q3,n9=0,0
elseif d<C0-0.45 then
C0,j1,w5=d,b0,0
elseif b0-j1>1.45 then
return false
elseif (w5==0 and b0-j1>0.32) or (w5==1 and b0-j1>0.88) then
q3,n9=(A7 or w5==0) and 0 or m1*0.6,b0+0.25
m1=-m1
w5+=1
D7=w5==1
end
if b0>=n9 then q3=0 end
local x,z=S0.X,S0.Z
if d<0.5 then
local Gb=t1[i+1] and t1[i+1].Position or G0
x,z=Gb.X-d0.X,Gb.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local z5=math.max(0.001,math.sqrt((x*x+z*z)*(1+q3*q3)))
local K4=Vector3.new((x-z*q3)/z5,0,(z+x*q3)/z5)
h:MoveTo((A7 or Y0 or I2) and q3==0 and d>=0.5 and q or d0+K4*math.clamp(d,8,20))
if D7 and not I2 then
Cb(b0)
D7=false
end
K3=d0
N2.PreSimulation:Wait()
end
end
if B7(G0,x6) then h:MoveTo(G0);return true end
return false
end
local ok,R2=pcall(v1)
if (not ok or not R2) and r.Parent and h.Health>0 and H2==y1 and l0.Character==r.Parent then h:Move(Vector3.zero,false) end
if G4 then G4:Disconnect() end
if not ok then warn("BeeField travel",R2) end
return ok and R2
end
if J3() then return false end
if B7(G0,x6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not l9 then
for A5=1,3 do
if J3() then return false end
local R0
local ok,t1=pcall(function()
R0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=A5==1 and 8 or 5
})
R0:ComputeAsync(r.Position,G0)
if R0.Status==Enum.PathStatus.Success then return R0:GetWaypoints() end
end)
local Hb=false
if ok and t1 and #t1>0 and not J3() then
if (t1[#t1].Position-G0).Magnitude>x6 then table.insert(t1,{Position=G0}) end
Hb=Bb(t1,R0)
end
if R0 then R0:Destroy() end
if Hb then return true end
if J3() then return false end
if not ok or not t1 or #t1==0 then break end
end
end
if J3() then return false end
return Bb({{Position=G0}},nil)
end
local function p9(h,r,G0,i0)
return G1(h,r,G0,i0,4,false)
end
function a0.climbStump(h,r,i0)
local function H1(q,R3,q9)
if i0() then return false end
n0(z0,"Stump Field • "..R3)
return G1(h,r,q,i0,2.4,not q9,true)
end
local function z6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function A6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if z6(p)==0 then
if not H1(WP.chan_cau_thang_10,"Chân dốc",true) then
if i0() or z6(r.Position)==0 then return false end
end
p=r.Position
end
if z6(p)==1 then
if not H1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (z6(p)==2 and p.X<218 and p.Z>42) then
if not H1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if z6(p)~=2 then return false end
if not H1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for A5=1,2 do
if i0() then return false end
if A6() then return true end
if i0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,G0,S2)
local F7=c0=="Pepper Patch"
local B6=Vector3.new(-365.53,97.8,485.64)
if not F7 and c0~="Coconut Field" then return false end
local H2=y1
local function i0()
return y1~=H2 or S2() or not a0.scriptEnabled or not r.Parent
or l0.Character~=r.Parent or h.Health<=0
end
local function H1(x,y,z,o0)
if i0() then return false end
n0(z0,c0.." • "..o0)
return G1(h,r,Vector3.new(x,y,z),i0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=y1 or p.Y<76 then a0.middleRoot=nil end
if F7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,y1
end
local function Ke()
local r9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Ib(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local d1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then d1=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then d1=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then d1=2 end
for i=d1,#r9 do
local q=r9[i]
if i0() then return false end
n0(z0,c0.." • Bậc đá "..i.."/4")
if not Ib(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local G7=Vector3.new(-272,5,318)
if not H1(G7.X,G7.Y,G7.Z,"Chân đá") and (i0() or (r.Position-G7).Magnitude>9) then return false end
n0(z0,c0.." • Bậc đá 1/4")
end
local X0,b4=os.clock(),-math.huge
local C0,Jb=math.huge,X0
while not Ib(q) do
if i0() then return false end
local b0=os.clock()
if b0-X0>5 or (i>1 and r.Position.Y<r9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local S0=q-r.Position
local T1=math.sqrt(S0.X^2+S0.Z^2)
h:MoveTo(q)
if T1<C0-0.5 then C0,Jb=T1,b0 end
local Kb=b0-Jb>=0.35
local c3=T1<22 or (i==1 and T1<=28)
if S0.Y>3 and (c3 or (Kb and T1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-b4>0.32 then
b4=b0
h.Jump=true
if Kb then
n0(z0,c0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
N2.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not Ke() or i0() then return false end
p=r.Position
end
local function Le()
if not H1(-328,50,398,"Đến khe đá") or i0() then return false end
n0(z0,c0.." • Nhảy khe đá")
local Lb=Vector3.new(-339,81.5,455)
local Mb=Vector3.new(0,0,1)
local j0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function Nb()
if not i0() then h:Move(Mb,false) end
end
local Me=pcall(function()
N2:BindToRenderStep(j0,Enum.RenderPriority.Input.Value+1,Nb)
end)
local ok,k2=pcall(function()
local X0=os.clock()
local b4=X0-1
local Ob,j1,Pb=r.Position.Y,X0,r.Position.Z
while not i0() do
local b0,d0=os.clock(),r.Position
local z2=h.FloorMaterial~=Enum.Material.Air
if z2 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>Ob+1 then Ob,j1=d0.Y,b0 end
if d0.Z>Pb+0.8 then Pb,j1=d0.Z,b0 end
if b0-X0>9 or b0-j1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Lb.X-d0.X)/math.max(5,Lb.Z-d0.Z),-0.85,0.85)
elseif b0-j1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-j1)*7),-0.95,0.95)
end
Mb=Vector3.new(dx,0,1).Unit
Nb()
if z2 and d0.Z>=403 and d0.Z<432 and b0-b4>=0.23 then
b4=b0
h.Jump=true
end
N2.PreSimulation:Wait()
end
return false
end)
if Me then N2:UnbindFromRenderStep(j0) end
if not ok then warn("BeeField gap",k2) end
if not i0() then h:Move(Vector3.zero,false) end
return ok and k2
end
local C6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
C6=Le()
if i0() then return false end
p=r.Position
if not C6 then a0.gapRetry=os.clock()+20 end
end
if C6 and F7 then a0.middleRoot,a0.middleTrip=r,y1 end
local Qb=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not C6 and not Qb and (p.Y<64 or p.Z<385) then
if not H1(-368,50,385,"Cổng 35") then return false end
if not H1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Qb then
if not H1(-423,50,405,"Chân bậc phải") then return false end
end
local function Rb(x,y,z,o0)
n0(z0,c0.." • "..o0)
local q0=Vector3.new(x,y,z)
local X0,b4=os.clock(),-math.huge
while not i0() do
local b0=os.clock()
local S0=q0-r.Position
local L3=h.FloorMaterial~=Enum.Material.Air
if L3 and math.abs(S0.Y)<3 and S0.X^2+S0.Z^2<=12 then return true end
if b0-X0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(q0)
if L3 and S0.Y>3 and b0-b4>=0.3 then
b4=b0
h.Jump=true
end
N2.PreSimulation:Wait()
end
return false
end
if not Rb(-427,59.6,419,"Bậc phải") then return false end
if not Rb(-425,71.5,435,"Bậc đầu") then return false end
if not H1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if F7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not H1(-315,71.5,512,"Mép Coconut") then return false end
if not H1(-383,71.5,455,"Chân bậc") then return false end
if not H1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,y1
end
if a0.middleRoot==r then
if (r.Position-B6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not H1(B6.X,B6.Y,B6.Z,"Spirit Bear") then return false end
end
if i0() or h.FloorMaterial==Enum.Material.Air or (r.Position-B6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not H1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not H1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not C6 then
if p.Y>90 and not H1(-385,97.5,483,"Spirit Bear") then return false end
if not H1(-381,71.5,453,"Xuống Coconut") then return false end
if not H1(-332,81.5,452,"Mép bậc") then return false end
end
if i0() then return false end
n0(z0,"→ "..c0)
return G1(h,r,G0,i0,4,false)
end
local function s9(h,r,t1,G0,o0,S2,Ne)
local H2=y1
local function i0()
return H2~=y1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or l0.Character~=r.Parent or h.Health<=0 or (S2 and S2())
end
n0(z0,o0)
if Ne and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,i0) then
if not i0() then task.wait(0.45) end
return false
end
t1={WP.cong_10}
end
if G1(h,r,G0,i0,4,false) then return true end
if i0() then return false end
n0(z0,o0.." • Đổi tuyến")
local Oe=r.Position
for i,p in ipairs(t1 or {}) do
if i0() then return false end
if (r.Position-G0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=vb then continue end
if not G1(h,r,p,i0,4,true,false,t1[i+1] or G0,t1[i-1] or Oe) and not G1(h,r,p,i0,4,false) then break end
end
if i0() then return false end
local H7=G1(h,r,G0,i0,4,false)
if not H7 and not i0() then task.wait(0.4) end
return H7
end
function a0.field()
if a0.autoQuest then return a0.questField or M1[1] end
local b=a0.boost
if b and g0.followBoost and b.base==M1[1] and b.untilTime>os.clock() then return b.name end
return M1[1]
end
function a0.bagTrip(m0,Q0,f0)
local A2=not f0
local J3=false
local function I7()
if J3 then return true end
if A2 then return false end
local p=m0.Position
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
if dx*dx+dz*dz>144 then A2=true;return false end
local Sb=Y5.Value
if Sb>0 and v4.Value<Sb then
J3=true
a2=false
Q0:MoveTo(p)
return true
end
return false
end
local function c4(i0)
local X0=os.clock()
local z2
while not A2 do
if i0() or I7() then return false end
if A2 then break end
local b0=os.clock()
if Q0.FloorMaterial~=Enum.Material.Air then
z2=z2 or b0
if b0-z2>=0.35 then break end
else
z2=nil
end
if b0-X0>=2 then break end
task.wait(0.05)
end
return true
end
return I7,c4,function() A2=true end
end
local function Tb()
local c0=a0.field()
return c0,f1[c0]
end
local function B5()
B2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
B2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function Pe(I1, t9)
I1    = I1    or 3
t9 = t9 or 0.3
for i = 1, I1 do
B5()
task.wait(t9)
end
end
local function Ub(Q0, s0)
local G2 = l0:FindFirstChild("SpawnPos")
if not G2 then return end
if (G2.Value.Position - v6).Magnitude > 0.1 then return end
local Qe = workspace:WaitForChild("HivePlatforms")
for _, d4 in ipairs(Qe:GetChildren()) do
if not a0.autoFarm then return end
local L4 = d4:FindFirstChild("PlayerRef")
if L4 and L4.Value == l0.Name then
local D6 = d4:FindFirstChild("Platform")
if D6 then p9(Q0, s0, D6.Position, nil) end
return
end
if L4 and L4.Value ~= nil and L4.Value ~= "" then continue end
local D6 = d4:FindFirstChild("Platform")
if not D6 then continue end
if not p9(Q0, s0, D6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
Pe(1, 0.3)
if (G2.Value.Position - v6).Magnitude > 0.1 then
print("✅ Claimed:", d4.Name); return
end
if L4 and L4.Value == l0.Name then
print("✅ Claimed (ref):", d4.Name); return
end
end
end
local function u9(K0)
if K0:IsA("BasePart") then return K0.Position end
if K0:IsA("Model") then
if K0.PrimaryPart then return K0.PrimaryPart.Position end
local bp = K0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, Re = pcall(function() return K0:GetPivot().Position end)
return ok and Re or nil
end
return nil
end
local function Vb(K0)
local e4 = K0:FindFirstChild("Owner") or K0:FindFirstChild("Player")
if e4 then
if e4:IsA("ObjectValue") then return e4.Value == l0 end
if e4:IsA("StringValue") then return e4.Value == l0.Name end
if e4:IsA("IntValue") or e4:IsA("NumberValue") then return e4.Value == l0.UserId end
end
local v9 = K0:GetAttribute("Owner") or K0:GetAttribute("UserId")
if v9 ~= nil then
return v9 == l0.Name or v9 == l0.UserId
end
return nil
end
local function Se(i1, J0)
local M4 = workspace:FindFirstChild("Gadgets")
if not M4 then return false end
local E6 = A4[J0]
if E6 then
for i = #E6, 1, -1 do
local J7 = E6[i]
if not J7 or not J7.Parent or J7.Parent ~= M4 then
table.remove(E6, i)
else
local d0 = u9(J7)
if d0 and g2(d0, i1) then
return true
end
end
end
if #E6 == 0 then A4[J0] = nil end
end
for _, s in ipairs(M4:GetChildren()) do
if Vb(s) == true then
local d0 = u9(s)
if d0 and g2(d0, i1) then
A4[J0] = A4[J0] or {}
if not table.find(A4[J0], s) then
table.insert(A4[J0], s)
end
return true
end
end
end
return false
end
local function Te(Q0, s0, i1, J0)
if not w7 then return end
if Se(i1, J0) then
B4[J0] = 0
q5[J0]  = nil
return
end
if (B4[J0] or 0) >= ke then return end
local Wb = q5[J0]
if Wb and os.clock() < Wb then return end
local M4 = workspace:FindFirstChild("Gadgets")
if not M4 then return end
local J2 = i1.pos
if (s0.Position - J2).Magnitude > 8 then
local H7 = p9(Q0, s0, J2, function()
return not a0.autoFarm or not w7 or a0.field()~=J0 or a2 or Q0.Health <= 0
end)
if not H7 then return end
end
local M3 = {}
for _, K0 in ipairs(M4:GetChildren()) do
M3[K0] = true
end
B2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
B2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local K7 = {}
local A3 = os.clock() + 1.0
while os.clock() < A3 do
task.wait(0.1)
if not s0 or not s0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(Q0,s0) then break end
for _, K0 in ipairs(M4:GetChildren()) do
if not M3[K0] and Vb(K0) ~= false then
local d0 = u9(K0)
if d0 and g2(d0, i1) and (d0 - s0.Position).Magnitude <= 18 then
table.insert(K7, K0)
end
end
end
if #K7 > 0 then break end
end
if #K7 > 0 then
A4[J0]      = K7
B4[J0] = 0
q5[J0]  = nil
else
B4[J0] = (B4[J0] or 0) + 1
q5[J0]  = os.clock() + le
end
end
local C5      = {}
local L7 = true
local Xb = nil
for _,t in ipairs(T3) do if not l1.extra[t.id] then o7[t.id]=t.name end end
local D5 = L8
local f4={}
do
local K2=setmetatable({},{__mode="k"})
local Ue={10,45,math.huge}
local function x4(t)
local a=K2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or h9(t)~=a.id then
K2[t]=nil
return nil
end
end
return a
end
function f4.allowed(t,b0)
if not t or t.Parent~=D5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=x4(t)
if a and b0<a.untilTime then return false end
local w9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if w9 and w9:IsA("Decal") then
if w9.Transparency>=0.99 then
local Z3=t:FindFirstChild("BackDecal")
if not Z3 or not Z3:IsA("Decal") or Z3.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function f4.mark(t,g4)
if t.Parent~=D5 then return end
local a=x4(t) or {id=h9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=g4 and math.huge or os.clock()+Ue[math.min(a.tries,3)]
K2[t]=a
end
function f4.remove(t) K2[t]=nil end
end
local function Ve()
table.clear(C5)
local J0 = a0.field()
if not J0 then return end
local i1 = f1[J0]
if not i1 then return end
for _, N0 in ipairs(D5:GetChildren()) do
if N0.Name == "C" and N0:IsA("BasePart") and g2(N0.Position, i1) then
C5[N0] = true
end
end
L7 = false
end
a0.connect(D5.ChildAdded,function(N0)
if N0.Name ~= "C" or not N0:IsA("BasePart") then return end
local J0 = a0.field()
if not J0 then return end
local i1 = f1[J0]
if i1 and g2(N0.Position, i1) then
C5[N0] = true
end
end)
a0.connect(D5.ChildRemoved,function(N0)
C5[N0] = nil
a0.decals[N0]=nil
f4.remove(N0)
end)
local A0={}
R3="Misc"
local function We()
local h4,u1,N4={}, {}, {}
local F6,Yb={},{}
local x9=Sa
local P0,j1,C0,Zb,i4,G6,h1,ac=nil,0,math.huge,0,nil,{},0,0
local M7=0
local function E1(p) return Vector3.new(p.X,0,p.Z) end
local function w1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local E5,j4,O4={},{},{}
local N7=setmetatable({},{__mode="k"})
local r3=setmetatable({},{__mode="k"})
local L0,d3
local function O7(p,b0,n1)
for _,b in ipairs(j4) do
if n1 and b.plant==n1 then return b end
end
local b={p=p,t=b0,plant=n1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(j4,b)
return b
end
local function Xe(x,p,b0)
if r3[x] then return r3[x] end
local l2,U1=nil,math.huge
for n1,J2 in pairs(O4) do
local d=w1(p,J2)
if d<12 and d<U1 and math.abs(J2.Y-p.Y)<40 then
l2,U1=n1,d
end
end
if l2 then r3[x]=O7(O4[l2],b0,l2);return r3[x] end
for _,b in ipairs(j4) do
local d=w1(p,b.p)
if math.abs((E5[x] or b0)-b.t)<1.4 and d<U1 and d<(b.plant and 40 or 22) then
l2,U1=b,d
end
end
r3[x]=l2 or O7(p,b0,nil)
return r3[x]
end
local H6=setmetatable({},{__mode="k"})
local bc=0
local function Ye(b0)
for x,F3 in pairs(H6) do
local H4=F3.origin
if not x.Parent then
H6[x]=nil
elseif not x:IsDescendantOf(F3.plant) or w1(x.Position,H4)>3.5
or x.Position.Y-H4.Y>3.5 then
h4[x]="petal"
E5[x]=b0
H6[x]=nil
r3[x]=O7(F3.center,b0,F3.plant)
end
end
end
local function Ze(b0)
if b0<bc then return end
bc=b0+0.10
Ye(b0)
for i=#j4,1,-1 do
if b0-j4[i].t>12 then table.remove(j4,i) end
end
local k4=workspace:FindFirstChild("Happenings")
local Z1=k4 and k4:FindFirstChild("PoppablePlants")
if not Z1 then return end
for _,n1 in ipairs(Z1:GetChildren()) do
if n1.Name=="Bloom" then
local J2=n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")
if J2 and J2:IsA("BasePart") then
O4[n1]=J2.Position
for _,u0 in ipairs(n1:GetDescendants()) do
if u0.Name=="Petal" and u0:IsA("BasePart") and not H6[u0] and not h4[u0] then
H6[u0]={origin=u0.Position,center=J2.Position,plant=n1}
end
end
end
end
end
for n1,p in pairs(O4) do
if n1.Parent~=Z1 or not (n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")) then
O7(p,b0,n1)
O4[n1]=nil
end
end
end
local function af(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(D5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(x9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local P7=setmetatable({},{__mode="k"})
local cc={}
local bf={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function dc(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local v0=x
local P4=false
for _=1,4 do
if not v0 or v0==x9 or v0==workspace or v0.Name=="Crosshairs" then break end
for _,j0 in ipairs(bf) do
local E0=v0:GetAttribute(j0)
local Q4=v0:FindFirstChild(j0)
if Q4 and Q4:IsA("ValueBase") then
local v=Q4.Value
if v==nil or not (v==l0 or v==l0.Character or v==l0.Name or tonumber(v)==l0.UserId) then return false end
P4=true
end
if E0~=nil then
if E0~=l0.Name and tonumber(E0)~=l0.UserId then return false end
P4=true
end
end
if P4 then return true end
v0=v0.Parent
end
return true
end
local function ec(x)
if P7[x] then return end
local b0=os.clock()
local f0=g5(x) or "_"
local Z1=cc[f0]
local z1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if z1~=1 and z1~=2 and z1~=3 then z1=nil end
if not Z1 or b0-Z1.time>1.5 or Z1.n>=3 or (z1 and Z1.used[z1]) then
Z1={time=b0,n=0,used={}}
cc[f0]=Z1
end
if not z1 then
z1=1
while Z1.used[z1] do z1+=1 end
end
Z1.used[z1]=true
Z1.n+=1
P7[x]={index=z1,group=Z1}
end
local function l4(x)
local k=af(x)
if k=="effect" then F6[x]=true
elseif k then
if k=="precise" and dc(x) then ec(x) end
h4[x]=k;E5[x]=os.clock()
end
end
local function Q7(x)
Yb[x]=nil;F6[x]=nil;h4[x]=nil;u1[x]=nil;G6[x]=nil;E5[x]=nil;P7[x]=nil
end
local T2={}
local function F5(m0)
if not m0 then return end
table.insert(T2,m0.DescendantAdded:Connect(l4))
table.insert(T2,m0.DescendantRemoving:Connect(Q7))
for _,x in ipairs(m0:GetDescendants()) do l4(x) end
end
F5(x9)
for _,c0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
F5(workspace:FindFirstChild(c0))
end
local k4=workspace:FindFirstChild("Happenings")
if k4 then
local function fc(x)
if not x:IsA("BasePart") then return end
local k1=x.Parent
while k1 and k1~=k4 do
if k1.Name=="Bloom" then return end
k1=k1.Parent
end
l4(x)
end
table.insert(T2,k4.DescendantAdded:Connect(fc))
table.insert(T2,k4.DescendantRemoving:Connect(Q7))
for _,x in ipairs(k4:GetDescendants()) do fc(x) end
end
table.insert(T2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then F5(x)
elseif x:IsA("BasePart") then l4(x) end
end))
table.insert(T2,workspace.ChildRemoved:Connect(Q7))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then l4(x) end end
F1.Destroying:Connect(function()
for _,c in ipairs(T2) do c:Disconnect() end
table.clear(h4);table.clear(F6);table.clear(Yb);table.clear(u1);table.clear(E5);table.clear(O4);table.clear(j4)
end)
local function gc(p,r)
table.insert(N4,{p=E1(p),r=r})
end
local function cf(d0,b0)
if b0<M7 then return end
M7=b0+0.075
table.clear(N4)
if g0.mobs then
for _,m in ipairs(u4:GetChildren()) do
local u0=m:IsA("BasePart") and m or z7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if u0 and (not h or h.Health>0) and math.abs(u0.Position.Y-d0.Y)<20 and w1(u0.Position,d0)<170 then
gc(u0.Position,g0.gap+1.5)
end
end
end
if g0.red then
for x in pairs(F6) do
if not x.Parent then F6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local hc=math.max(s.X,s.Z)
if hc<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local R4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if R4<=3 then
gc(x.Position,hc/2+2.5)
end
end
end
end
local function I6(p)
local v=math.huge
for _,h in ipairs(N4) do v=math.min(v,w1(p,h.p)-h.r) end
return v
end
local function m4(a,b)
if #N4==0 then return true end
local v=E1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(N4) do
local t=math.clamp(E1(h.p-a):Dot(v)/d,0,1)
if w1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function p3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and g2(p,f)
end
local function go(h,p,b0)
if not i4 or w1(i4,p)>0.8 or b0-Zb>0.32 then
h:MoveTo(p); Zb=b0; i4=p
end
end
function A0.escape(h,m0,f)
local b0,d0=os.clock(),m0.Position
cf(d0,b0)
if I6(d0)>=0 then return false end
local o1,U1=d0,I6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if p3(p,f) then
local m=math.min(4,I6(p))-r*0.06
if m>U1 and I6(d0:Lerp(p,0.5))>=I6(d0)-0.1 then o1,U1=p,m end
end
end
if U1>1 then break end
end
P0=nil; go(h,o1,b0)
n0(z0,"Né nguy hiểm")
n0(ui.live,"Đang né  ·  "..#N4.." vùng")
return true
end
local e1,y9
local function ic()
e1=nil
L0=nil;d3=nil;P0=nil;i4=nil;M7=0
table.clear(u1);table.clear(G6);h1=0
end
A0.reset=ic
a0.avoidDuringMove=function(h,r)
if not g0.mobs and not g0.red then return false end
local _,f0=g5(r)
return A0.escape(h,r,f0)
end
function A0.tokenTurn()
if d3 then d3=nil end
end
function A0.safe(d0,p)
return not (g0.mobs or g0.red) or m4(d0,p)
end
local n4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function df(x,p,d0,L3,b0)
local a=N7[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
N7[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local R4=p.Y-L3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local L2=E1(d0-a.player)
local w2=E1(a.landing-a.player)
local z9=L2:Dot(L2)
if z9>0.0001 and z9<400 then
local u=math.clamp(w2:Dot(L2)/z9,0,1)
if (w2-L2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local ef=math.clamp(R4/math.max(12,-a.v.Y),0,0.42)
local J6=E1(a.v)*ef
if J6.Magnitude>9 then J6=J6*(9/J6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+J6,a.v.Y
end
local jc
local function ff(f)
local G5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if G5 and a0.questField==G5.field and f==f1[G5.field] then
return true,G5.mode,G5.colors,G5.key
end
return g0.petal,g0.petalMode,g0.petalColors,nil
end
function A0.step(h,r,f,gf)
local K6,O1,s3,A9=ff(f)
if A9~=jc then
L0=nil;d3=nil;M7=0;jc=A9
end
A0.preferred=nil
if not (g0.mobs or g0.red or K6 or g0.precise or g0.bubble) then
if P0 or L0 then ic() end
return false
end
local d0,b0=r.Position,os.clock()
local B9=y9 or b0
local y6=e1 and b0-y9<0.25 and w1(d0,e1)<20 and e1 or d0
e1,y9=d0,b0
local L2=E1(d0-y6)
local function hf(p,x)
local X0=math.clamp(((E5[x] or B9)-B9)/math.max(0.001,b0-B9),0,1)
local t=math.clamp(E1(p-y6):Dot(L2)/math.max(0.001,L2:Dot(L2)),X0,1)
return w1(y6+L2*t,p)<1.75
end
local function J4(q,S4,kc)
local B3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local J1=q+S4*B3
if p3(J1,f) and m4(d0,J1) and (not kc or kc(d0,J1)) then return J1 end
B3*=0.5
end
return q
end
if K6 then Ze(b0) else L0=nil;d3=nil end
if (g0.mobs or g0.red) and A0.escape(h,r,f) then return true end
if not (g0.mobs or g0.red) then table.clear(N4) end
if not g0.precise and not K6 and not g0.bubble then return false end
if h1>0 and b0-ac>5 then table.clear(G6);h1=0 end
if d3 and b0-d3>1.2 then d3=nil end
local L6,o1,A1,H5=math.huge
local m2,q0=0,nil
local M6,N6=nil,math.huge
local R7,S7=nil,math.huge
local C9=false
local O6={}
for x,k in pairs(h4) do
if not x.Parent then Q7(x);continue end
if k=="petal" then
if not K6 or d3 or x.Transparency>=0.99 then continue end
local p=x.Position
local L3=f and f.pos.Y or d0.Y-3
if p.Y<L3-5 or p.Y>L3+85 or not p3(Vector3.new(p.X,L3,p.Z),f) then continue end
local z4=O1~=1 and s3[tostring(ui.petalColor(x.Color))]
if O1==3 and not z4 then continue end
local b=Xe(x,p,b0)
if L0 and b~=L0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=df(x,p,d0,L3,b0)
if not q then continue end
if not p3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local g1=N7[x]
if g1.axis then
local T7=E1(g1.point-d0)
if T7:Dot(g1.axis)<=0 or b0>=g1.deadline then
g1.done=true
continue
end
if g1.refine and b0>g1.started+0.015 then
g1.refine=false
local U7=E1(q-d0)
if b0-g1.started<0.18 and T7.Magnitude>3.5
and U7:Dot(g1.axis)>0.7*U7.Magnitude and m4(d0,q) then
g1.point=q
g1.axis=U7*(1/math.max(0.001,U7.Magnitude))
end
end
q=g1.point
end
if w1(d0,q)<=2.2 then
g1.done=true
continue
end
g1.landing,g1.player,g1.sampleTime=q,d0,b0
if L0==b then m2+=1 end
if (u1[x] or 0)>b0 then continue end
if not m4(d0,q) then continue end
local d=w1(d0,q)
local X1=O1==2 and z4==true
if (X1 and not C9) or (X1==C9 and d<L6) then
L6,o1,A1,H5,C9=d,x,k,b,X1
local S4=g1.axis or (E1(q-d0)*(1/d))
q0=J4(q,S4)
end
continue
end
if not g0[k] then continue end
local p=x.Position
if not p3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=w1(d0,p)
if k=="precise" then
if not dc(x) then
table.insert(O6,p)
continue
end
ec(x)
if g0.preciseLast and P7[x].index~=3 then
table.insert(O6,p)
continue
end
if G6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>g0.radius and P0~=x and not (h1>0 and h1<3) then continue end
elseif k=="bubble" then
if d>g0.radius then continue end
else continue end
if (u1[x] or 0)>b0 then continue end
if hf(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
G6[x]=true;h1=g0.preciseLast and 3 or h1%3+1;ac=b0
end
u1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not m4(d0,p) then continue end
if k=="precise" then
if d<S7 then R7,S7=x,d end
elseif d<N6 then M6,N6=x,d end
end
if L0 then
if m2>0 then L0.empty=nil else L0.empty=L0.empty or b0 end
if (L0.empty and b0-L0.empty>=0.38) or b0-L0.t>12 then
L0=nil;d3=b0;o1=nil
end
end
if R7 then
o1,A1,H5,q0=R7,"precise",nil,R7.Position
if #O6>0 then
local function V7(a,b)
local a1=E1(b-a)
for _,p in ipairs(O6) do
local u=math.clamp(E1(p-a):Dot(a1)/math.max(0.001,a1:Dot(a1)),0,1)
if u>0 and w1(a+a1*u,p)<3.2 then return false end
end
return true
end
if not V7(d0,q0) then
local a1=E1(q0-d0)
local q3=Vector3.new(-a1.Z,0,a1.X)*(1/math.max(1,a1.Magnitude))
local D9,lc=nil,math.huge
for _,p in ipairs(O6) do
for _,w2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+q3*w2
local I4=w1(d0,q)+w1(q,q0)
if I4<lc and p3(q,f) and m4(d0,q) and m4(q,q0)
and V7(d0,q) and V7(q,q0) then D9,lc=q,I4 end
end
end
if D9 then q0=D9 else P0=nil;i4=nil;return false end
else
q0=J4(q0,E1(q0-d0)*(1/math.max(0.001,S7)),V7)
end
else
q0=J4(q0,E1(q0-d0)*(1/math.max(0.001,S7)))
end
else
if M6 and (not o1 or N6<L6) then
o1,A1,H5,q0,L6=M6,"bubble",nil,J4(M6.Position,E1(M6.Position-d0)*(1/math.max(0.001,N6))),N6
end
if o1 or L0 then
local o4,n,X1=A0.bestToken(r,f,gf)
if X1 and (not o1 or w1(d0,o4.Position)<=L6) then
A0.preferred={o4,n}
P0=nil;i4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not o1 then
P0=nil
if K6 and (A9 or g0.digBloom) and not L0 and not d3 and f then
local n1,mc,l2=nil,nil,math.huge
for W7,J2 in pairs(O4) do
local q=Vector3.new(J2.X,d0.Y,J2.Z)
local d=w1(d0,q)
if not W7.Parent or d>g0.radius or d>=l2 or not p3(q,f) or not m4(d0,q) then continue end
local nc=false
for _,b in ipairs(j4) do if b.plant==W7 then nc=true;break end end
if not nc and (u1[W7] or 0)<=b0 then n1,mc,l2=W7,q,d end
end
if n1 then
if A0.tree~=n1 or l2<A0.treeBest-0.6 then
A0.tree,A0.treeBest,A0.treeAt=n1,l2,b0
elseif b0-A0.treeAt>(l2<=4 and 12 or 2) then
u1[n1]=b0+5;A0.tree=nil;return false
end
n0(z0,"Đào cây Petal")
if l2>4 then go(h,mc,b0)
else a0.digBloomOnce(b0) end
return true
end
end
A0.tree=nil;i4=nil
return false
end
if H5 then L0=H5 end
if H5 then
local g1=N7[o1]
if not g1.axis then
local S4=E1(g1.landing-d0)
g1.axis=S4*(1/math.max(0.001,S4.Magnitude))
g1.point=g1.landing
g1.started=b0
g1.refine=g1.v.Magnitude<0.01
g1.deadline=b0+math.clamp(S4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
P0=o1
n0(z0,"Petal • "..math.floor(w1(d0,q0)).." stud")
go(h,q0,b0)
return true
end
local d=w1(d0,o1.Position)
if P0~=o1 or d<C0-0.6 then P0=o1;j1=b0;C0=d
elseif b0-j1>1.15 then u1[o1]=b0+1.2;P0=nil;i4=nil;return false end
n0(z0,n4[A1].." • "..math.floor(d).." stud")
go(h,q0,b0)
return true
end
end
We()
do
local V1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local f0,q0,Y0,z1,y0,E9=nil,nil,nil,0,0,0
local function T1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function A0.stopPatrol()
q0=nil
end
function A0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if f0~=f then f0,q0,z1=f,nil,0 end
local m1=math.clamp(h.WalkSpeed*0.13,4,12)
if q0 then
if T1(Y0,p)>1 then Y0,y0=p,b0 end
if T1(p,q0)>m1 and b0-y0<0.65 and A0.safe(p,q0) then
if b0-E9>0.45 then h:MoveTo(q0);E9=b0 end
return
end
q0=nil
end
for _,u6 in ipairs({0.29,0.15}) do
for _=1,#V1 do
z1=z1%#V1+1
local w2=V1[z1]
local q=Vector3.new(f.pos.X+w2[1]*f.sizeX*u6,p.Y,f.pos.Z+w2[2]*f.sizeZ*u6)
if T1(p,q)>m1+1 and g2(q,f) and A0.safe(p,q) then
q0,Y0,y0,E9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function X7(s0,i1,jf)
if L7 then Ve() end
local b0,d0=os.clock(),s0.Position
local C0,oc,X1,T1=nil,nil,false,math.huge
for N0 in pairs(C5) do
if not N0.Parent then C5[N0]=nil;continue end
if N0==jf or not f4.allowed(N0,b0) then continue end
local p=N0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if X1 and d>=T1 then continue end
local id=h9(N0)
local F9=id~=nil and W5[id]==true
if (X1 and not F9) or (X1==F9 and d>=T1) then continue end
if g2(p,i1) and A0.safe(d0,p) then
C0,oc,X1,T1=N0,id,F9,d
end
end
if C0 then return C0,o7[oc] or (X1 and "⭐" or "🍯"),X1 end
return nil,nil,false
end
A0.bestToken=X7
local function kf()
local G9={}
local function T4(v) return Vector3.new(v.X,0,v.Z) end
local function lf(p,G0,c0)
local H9=G0.Y-p.Y
local I9=T4(G0-p).Magnitude
if I9<45 or I9>1100 then return nil end
if H9<=-32 then return "Glide" end
if c0=="Hive" or H9<24 then return nil end
local pc=workspace:FindFirstChild("Toys")
if not pc then return nil end
local C0,d4,U1=nil,nil,math.huge
for _,l3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local n2=pc:FindFirstChild(l3)
local B0=n2 and n2:FindFirstChild("Platform")
if not B0 or not B0:IsA("BasePart") then continue end
local L2=T4(B0.Position-p).Magnitude
local A6=B0.Position.Y-p.Y
if A6>22 or A6< -32 or L2>330 then continue end
local mf=T4(G0-B0.Position).Magnitude
local J9=L2+math.abs(A6)*2+mf*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and l3=="Red Cannon" then J9-=80 end
if J9<U1 and (L2<I9 or H9>70) then
C0,d4,U1=l3,B0,J9
end
end
return C0,d4
end
local function q9(h,r,B0,i0)
local function K9() return not B0.Parent or i0() end
if not G1(h,r,B0.Position,K9,3,false) or K9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not K9() and T4(B0.Position-r.Position).Magnitude<6 and math.abs(B0.Position.Y-r.Position.Y)<7
end
local function nf(h,r,G0,c0,P6,i0)
local X0=os.clock()
local H4=r.Position
local I2,I5=false,false
local z2
if P6 then B5() else h:Move(T4(G0-H4).Unit,false);h.Jump=true end
while not i0() and os.clock()-X0<32 do
local J5=os.clock()-X0
local p,v=r.Position,r.AssemblyLinearVelocity
local S0=T4(G0-p)
local Q6=h.FloorMaterial==Enum.Material.Air
if Q6 and (not P6 or p.Y-H4.Y>7 or v.Y>30) then I2=true end
if not I2 and J5>(P6 and 2.4 or 0.9) then break end
if I2 and not Q6 then
z2=z2 or os.clock()
if os.clock()-z2>0.12 then break end
else z2=nil end
if I2 and Q6 then
local R4=p.Y-G0.Y
local qc=T4(v)
local of=v.Y< -1
local pf=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,R4)))/workspace.Gravity
local qf=(S0-qc*pf).Magnitude
local rf=P6 and R4>0 and qf<27 and S0.Magnitude>12
if not I5 and of and R4>6 and not rf and not x2:GetFocusedTextBox() then
I5=true
B2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
B2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
n0(z0,"Dù • "..c0)
end
if I5 or not P6 then
local K4=S0-qc*0.14
h:Move(K4.Magnitude>2 and K4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return I2
end
function a0.airTravel(h,r,G0,c0,S2)
if not g0.air or os.clock()<(G9[c0] or 0) then return end
local function i0()
return not a0.scriptEnabled or not g0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or l0.Character~=r.Parent or S2()
end
if i0() or x2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local O1,B0=lf(r.Position,G0,c0)
if not O1 then return end
G9[c0]=os.clock()+25
local ok,rc=pcall(function()
n0(z0,B0 and ("Đến "..O1) or ("Bay về "..c0))
if B0 and not q9(h,r,B0,i0) then return false end
if i0() or x2:GetFocusedTextBox() then return false end
return nf(h,r,G0,c0,B0~=nil,i0)
end)
G9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",rc) end
if not i0() and (not ok or not rc) then z0.Text="Chuyển sang đường bộ" end
end
end
kf()
local function sc(G0)
local D0=workspace:FindFirstChild("Balloons")
local b1=D0 and D0:FindFirstChild("HiveBalloons")
if not b1 then return nil end
local L9,R6=0,false
for _,b in ipairs(b1:GetChildren()) do
local m0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not m0 then R6=true; continue end
local S0=m0.Position-G0
if math.abs(S0.X)>14 or math.abs(S0.Z)>28 then continue end
local o0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
o0=o0:FindFirstChild(c0)
if not o0 then return nil end
end
local L1=o0.Text:gsub("<.->",""):match("^[^/]+") or ""
local Y7=L1:match("[%d%.,]+")
if not Y7 then return nil end
local U2=tonumber((Y7:gsub("%D","")))
if not U2 then return nil end
L9+=U2
end
if R6 and L9==0 then return nil end
return L9
end
local function sf(U4,O2,U2,b0,t3)
if U4>0 then return false,nil end
if not O2 then return true,nil end
if U2~=0 then return false,nil end
t3=t3 or b0
return b0-t3>=3,t3
end
local function M9()
local pg=l0:FindFirstChildOfClass("PlayerGui")
local o2=pg and pg:FindFirstChild("ScreenGui")
local K1=o2 and o2:FindFirstChild("ActivateButton")
local s1=K1 and K1:FindFirstChild("TextBox")
if not s1 or not K1.Visible then return nil end
local I0=s1.Text:lower()
if I0:find("stop making honey",1,true) then return "running" end
if I0:find("make honey",1,true) then return "start" end
end
local V2 = false
do
local tc=game:GetService("ReplicatedStorage")
local V4,Z7,K2,N9,O9
local function uc(c0)
local K0=tc:FindFirstChild(c0) or tc:FindFirstChild(c0,true)
if not K0 or not K0:IsA("ModuleScript") then return end
local ok,vc=pcall(require,K0)
if ok and type(vc)=="table" then return vc end
end
local function K5(K0,S6,j0)
if not K0 or type(K0[S6])~="function" then return end
local ok,v
if j0==nil then ok,v=pcall(K0[S6]) else ok,v=pcall(K0[S6],j0) end
if ok and type(v)=="table" then return v end
if j0==nil then ok,v=pcall(K0[S6],K0) else ok,v=pcall(K0[S6],K0,j0) end
if ok and type(v)=="table" then return v end
end
local function wc()
local E0=workspace:FindFirstChild("OsTime")
local n=E0 and tonumber(E0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function tf()
local b0=os.clock()
if not N9 or b0-N9>15 then
N9=b0
V4=V4 or uc("ClientStatCache")
end
if g0.followBoost and not Z7 and (not O9 or b0-O9>15) then
O9=b0
Z7=uc("BuffTileModule")
end
local x1=K5(V4,"Get") or (V4 and V4.ToyTimes and V4) or {}
local I1=x1.ToyTimes
if type(I1)~="table" then I1=K5(V4,"Get","ToyTimes") end
if type(I1)=="table" and I1.ToyTimes then I1=I1.ToyTimes end
if type(I1)=="table" and not I1.CoreStats and not I1.Eggs then K2=I1 else K2=nil end
return x1
end
local function a8(e)
if not e.pad then return end
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
if not m0 or (m0.Position-e.pad.Position).Magnitude>6 then return end
local o2=pg:FindFirstChild("ScreenGui")
local K1=o2 and o2:FindFirstChild("ActivateButton")
local s1=K1 and K1:FindFirstChild("TextBox")
if not s1 or not K1.Visible then return end
local I0=s1.Text:lower():gsub("<[^>]+>","")
local c0=e.name:lower()
if not I0:find(c0,1,true) or I0:find("ticket") or I0:find("cost") or I0:find("buy") then return end
if c0=="field booster" and (I0:find("blue") or I0:find("red")) then return end
local h,m,s=I0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=I0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local uf,vf,wf=I0:match("(%d+)%s*h"),I0:match("(%d+)%s*m"),I0:match("(%d+)%s*s")
local u3=(tonumber(uf) or 0)*3600+(tonumber(vf) or 0)*60+(tonumber(wf) or 0)
if u3>0 then return u3 end
if I0:find("%d") or I0:find("wait") or I0:find("cooldown") or I0:find("require") then return end
if I0:find("use "..c0,1,true) or I0:find("use the "..c0,1,true) then return 0 end
end
local function xf(x0,b0)
local W1=a8(x0)
if W1 and W1<=3600 then
x0.wealthUntil=b0+W1
elseif not x0.wealthUntil then
x0.wealthUntil=b0+math.max(0,3600-time())
end
local y0=K2 and K2[x0.name]
if type(y0)=="table" then y0=y0.LastUse or y0.Time or y0.LastUsed end
y0=tonumber(y0)
if y0 and y0>1e12 then y0=y0/1000 end
if y0 and y0>b0-3600 and y0<=b0 and y0>(x0.wealthStamp or 0) then
x0.wealthStamp=y0
if not W1 then x0.wealthUntil=math.max(x0.wealthUntil,y0+3600) end
end
return math.clamp(math.ceil(x0.wealthUntil-b0),0,3600)
end
local function T7(x0,n2,b0)
if x0.name=="Wealth Clock" then return xf(x0,b0) end
if not n2 or n2:FindFirstChild("CostType") or n2:FindFirstChild("CostAmount") then return end
local xc=n2:FindFirstChild("Cooldown")
local b8=xc and tonumber(xc.Value)
if not b8 or b8<=0 then return end
local W1=a8(x0)
if W1 and W1>0 and W1<=b8+1 then x0.observedUntil=b0+W1 end
if x0.observedUntil and x0.observedUntil>b0 then return math.ceil(x0.observedUntil-b0) end
local y0=K2 and K2[x0.name]
if y0==nil then
local b1=l0:FindFirstChild("ToyTimes")
local v=b1 and b1:FindFirstChild(x0.name)
if v then y0=v.Value elseif K2 then return 0
elseif x0.knownUntil and x0.knownUntil>b0 then return math.ceil(x0.knownUntil-b0)
elseif W1==0 then return 0 else return end
end
if type(y0)=="table" then y0=y0.LastUse or y0.Time or y0.LastUsed end
y0=tonumber(y0)
if not y0 then return end
if y0==0 then return 0 end
if y0>1e12 then y0=y0/1000 end
if y0<1000000000 or y0>b0+10 then return end
x0.knownUntil=b8+y0
return math.max(0,math.ceil(x0.knownUntil-b0))
end
local function yc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function c8(t,b0)
if type(t)~="table" then return end
local J1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local X0=tonumber(t.TimerStart or t.StartTime or t.Start)
local u3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not J1 and X0 and u3 then J1=X0+u3 end
if J1 and J1>b0 and J1<b0+86400 then return J1 end
if X0 and u3 and X0>0 and X0<1000000000 and u3>0 and u3<=86400 then
local d8=workspace:FindFirstChild("ServerTime")
local t0=d8 and tonumber(d8.Value)
if t0 and t0>=X0 and t0<X0+u3 then return b0+X0+u3-t0 end
end
end
local function yf(x1,b0)
local D1={}
for c0 in pairs(f1) do
local o0=c0.." Boost"
local p0=type(x1.FieldBoosts)=="table" and x1.FieldBoosts[c0]
local e8=x1.ActiveBuffs or x1.Buffs
local J1=c8(p0,b0) or c8(type(e8)=="table" and e8[o0],b0)
if not J1 and Z7 then
local f3=K5(Z7,"GetBuffTile",o0)
J1=c8(f3,b0) or c8(f3 and f3.Timer,b0)
end
if J1 then D1[c0]=J1 end
end
return D1
end
local v3={}
local function G3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(tf)
if ok then a0.machineStats=p0 else K2=nil end
a0.readingStats=false
end)
end
local x1=a0.machineStats or {}
local b0=wc()
local b1=workspace:FindFirstChild("Toys")
local r5=false
for _,x0 in ipairs(ui.stations) do
local n2=b1 and b1:FindFirstChild(x0.name)
local B0=n2 and n2:FindFirstChild("Platform")
x0.pad=B0 and B0:IsA("BasePart") and B0 or nil
local cd=n2 and n2:FindFirstChild("Cooldown")
x0.free=n2 and (x0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not n2:FindFirstChild("CostType") and not n2:FindFirstChild("CostAmount")
x0.left=T7(x0,n2,b0)
x0.sample=os.clock()
r5=r5 or x0.left~=nil
local r0=yc(x0.left)
if not x0.pad and x0.name~="Wealth Clock" then r0="Thiếu máy"
elseif x0.pad and not x0.free then r0="Bỏ qua"
elseif (x0.left or 0)==0 and (x0.retry or 0)>os.clock() then r0="Thử lại sau"
elseif x0.left==nil then r0=a0.usingStation==x0 and "Đang kiểm tra" or "Cần đến máy" end
n0(x0.clock,r0)
x0.clock.TextColor3=r0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if g0.followBoost then
local ok,e8=pcall(yf,x1,b0)
if ok then v3=e8 end
end
if a0.boost and (not g0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=M1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..yc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not r5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not g0.autoBooster and not g0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function p1(I0)
a0.note=I0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=I0
end
local function O2()
local o2=pg:FindFirstChild("ScreenGui")
local K1=o2 and o2:FindFirstChild("ActivateButton")
if K1 and K1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if g0[e.key] and g0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if O2() then
local ok,W2=pcall(G3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
p1("Không đọc được cooldown")
if not a0.stationError then warn(W2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local P9=0
local function zc(e)
return g0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not x2:GetFocusedTextBox() and a8(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function Ac(e)
if not zc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return g0[e.master] and not (e.booster and a0.boost and g0.followBoost)
end
local function Q9()
local v1=a0.oneShot
if not v1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
p1("Use All • Đã xác nhận "..v1.ok.."/"..v1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then Q9();return end
if a0.usingStation then p1("Đang sử dụng máy, hãy đợi hoàn tất");return end
G3()
local v1={pending={},total=0,ok=0}
local V0=0
for _,e in ipairs(ui.stations) do
if g0[e.key] then V0+=1 end
if zc(e) then v1.pending[e]=true;v1.total+=1 end
end
if v1.total==0 then
p1(V0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=v1
ui.once.Text="Dừng Use All"
P9=0
end)
local function l2(r)
if V2 or a0.usingStation or os.clock()<P9 then return end
if a2 and a0.autoFarm then return end
if not a0.autoFarm and M9()=="running" then return end
local C0,T1=nil,math.huge
for _,e in ipairs(ui.stations) do
if Ac(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<T1 then C0,T1=e,d end
end
end
if not C0 and a0.oneShot then Q9() end
return C0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return l2(r)~=nil
end
local function b2(e)
if x2:GetFocusedTextBox() then return false end
return a8(e)==0
end
function a0.visitStation(h,r)
local e=l2(r)
if not e then return false end
local B0,H2,j5=e.pad,y1,M1[1]
local R9=false
local v1=a0.oneShot
local function f8()
return H2~=y1 or not a0.scriptEnabled or V2 or (a2 and a0.autoFarm)
or a0.oneShot~=v1 or (not v1 and not g0[e.master])
or not g0[e.key] or not B0.Parent or not r.Parent or l0.Character~=r.Parent or h.Health<=0
or j5~=M1[1] or B0.Parent:FindFirstChild("CostType")~=nil or B0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function zf()
if f8() or not Ac(e) or e.pad~=B0 or not b2(e) then return end
local M3=v3
local Bc=os.clock()
B5()
repeat
task.wait(0.2)
if f8() then return end
if e.left and e.left>0 and e.sample>Bc then
R9=true
if e.booster and g0.followBoost then
for c0,J1 in pairs(v3) do
if J1>(M3[c0] or 0)+1 then
a0.boost={name=c0,expires=J1,base=j5,untilTime=os.clock()+J1-wc()}
p1("Buff • "..c0)
return true
end
end
else
p1("Đã dùng "..e.short)
return true
end
end
until os.clock()-Bc>5
if R9 then
p1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,k2=pcall(zf)
a0.usingStation=nil
if v1 and v1==a0.oneShot then
v1.pending[e]=nil
if ok and k2 then v1.ok+=1 end
if not next(v1.pending) then Q9() end
end
P9=os.clock()+1
if not ok then warn("BeeField station",k2) end
if (not ok or not k2) and (not v1 or v1==a0.oneShot or not next(v1.pending)) then
if not f8() or R9 or (v1 and not next(v1.pending)) then e.retry=os.clock()+45 end
if not f8() then p1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local S9 = false
local function g8()
A0.stopPatrol()
a0.autoFarm = not a0.autoFarm
y1+=1
A0.reset()
if not a0.autoFarm then
local h=l0.Character and l0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
n0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
S9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
ze(a0.autoFarm)
end
local function Af()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function F0(k1,x,y,w,h)
local f=Instance.new("Frame",k1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];H0(f,7)
return f
end
local function o0(k1,x,y,w,h,B1,I0,l3)
local l=Instance.new("TextLabel",k1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=l3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=B1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=I0
return l
end
local k0=F0(P2,253,231,237,32)
o0(k0,8,0,82,32,12,"Auto Quest")
local v2=U0(k0,u(139,3),u(94,26),"Danh sách ›")
v2.TextSize=12;v2.BackgroundColor3=e0[3];H0(v2,5)
local N3=F0(P2,510,-65,338,335)
a0.shade(N3,4,1,90)
N3.Visible=false
local O0=o0(N3,14,4,275,32,15,"Danh sách quest")
local c3=U0(N3,u(302,6),u(28,26),"×")
c3.TextSize=18;H0(c3,5)
local function Cc(on)
N3.Visible=on
v2.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
v2.Activated:Connect(function() Cc(not N3.Visible) end)
c3.Activated:Connect(function() Cc(false) end)
local p1=o0(N3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local p4=Instance.new("ScrollingFrame",N3)
p4.Position=u(10,40);p4.Size=u(318,263);p4.BackgroundTransparency=1
p4.BorderSizePixel=0;p4.ScrollBarThickness=4;p4.CanvasSize=u(0,0)
local x1=F0(P2,253,99,237,127)
z0.Parent=x1
z0.Position=u(4,2);z0.Size=u(229,19)
z0.TextSize=11;z0.TextTruncate=Enum.TextTruncate.AtEnd
z0.BackgroundTransparency=1
local a1=F0(x1,124,25,1,96);a1.BackgroundColor3=e0[5]
local Bf=e0[6]
local T9=c(255,208,83)
local Cf=F0(x1,126,22,108,103)
Cf.BackgroundColor3=e0[1]
local function h8(x,y,w,j0,Dc)
o0(x1,x,y,w,11,10,j0,Dc==T9 and T9 or (x>=126 and e0[6] or Bf))
return o0(x1,x,y+11,w,14,11,"—",Dc)
end
local z4=h8(7,24,114,"Field đã chọn")
local Df=h8(7,51,114,"Field đang farm",e0[2])
local P0=h8(7,78,114,"Quest đang làm")
local L5=o0(x1,7,112,115,13,10,"P/s —  H/s —",e0[2])
L5.RichText=true
L5.BackgroundTransparency=0
L5.BackgroundColor3=e0[1]
L5.TextXAlignment=Enum.TextXAlignment.Center
H0(L5,4)
P0.Size=u(114,22);P0.TextWrapped=true;P0.TextYAlignment=Enum.TextYAlignment.Top
local T6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
T6[i]=h8(131,24+(i-1)*25,104,k,i%2==0 and T9 or e0[2])
end
local y2,V0,u1,g3={},{},{},{}
a0.questChoices=V0
local M5={"Polar Bear","Bucko Bee","Riley Bee"}
local Z2={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function i8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function U9(v0)
local R2={}
local function l4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=i8(x.Text)
if t~="" then table.insert(R2,t) end
end
end
l4(v0)
for _,x in ipairs(v0:GetDescendants()) do l4(x) end
return R2
end
local function o2() return pg:FindFirstChild("ScreenGui") end
local function U6(q)
return q.npc~=nil and table.find(M5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local j8,k8,V9
local l8,W4={},{}
local function W9() V9=true end
local function Ec()
for _,G4 in ipairs(l8) do G4:Disconnect() end
table.clear(l8)
for _,G4 in pairs(W4) do G4:Disconnect() end
table.clear(W4)
end
local function F5(v)
W9()
if not W4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
W4[v]=v:GetPropertyChangedSignal("Text"):Connect(W9)
end
end
local function Ef(v)
W9()
if W4[v] then W4[v]:Disconnect();W4[v]=nil end
end
F1.Destroying:Connect(Ec)
local function m8()
local m0=o2()
if k8 and j8 and m0 and j8:IsDescendantOf(m0) and not V9 then return k8 end
local Fc=m0 and m0:FindFirstChild("Menus")
local X9=Fc and Fc:FindFirstChild("Quests",true)
local X4=X9 and (X9:FindFirstChild("Content",true) or X9)
local D1={}
local Gc=X4~=j8
if Gc then
Ec()
j8=X4
k8=nil
if X4 then
l8[1]=X4.DescendantAdded:Connect(F5)
l8[2]=X4.DescendantRemoving:Connect(Ef)
end
end
if not X4 then return D1 end
local Y9=X4:GetDescendants()
if Gc then for _,v in ipairs(Y9) do F5(v) end end
local w3={}
for _,p2 in ipairs(Y9) do
if p2.Name~="TitleBar" and not (p2.Name=="Title" and not p2.Parent:FindFirstChild("TitleBar") and p2.Parent.Name~="TitleBar") then continue end
local F0=p2.Parent
local c0=""
for _,s in ipairs(U9(p2)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or D1[c0] then continue end
local q={name=c0,tasks={}}
if p2:IsA("GuiObject") then
table.insert(w3,{y=p2.AbsolutePosition.Y,q=q})
end
for _,M0 in ipairs(M5) do if c0:find(M0,1,true) then q.npc=M0 end end
if not q.npc then
local Z9=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local b1=Z9 and workspace:FindFirstChild("NPCs")
if b1 and b1:FindFirstChild(Z9) then q.npc=Z9 end
end
local x1=a0.machineStats
local L0=x1 and type(x1.Quests)=="table" and x1.Quests.Active
if type(L0)=="table" then
for j0,q4 in pairs(L0) do
if type(q4)=="table" and (j0==c0 or q4.Name==c0 or q4.Title==c0) then
for _,M0 in ipairs(M5) do
if q4.NPC==M0 or q4.Giver==M0 then q.npc=M0 end
end
end
end
end
local W1,Hc=0,0
local aa={}
for _,x in ipairs(F0:GetDescendants()) do
if x==p2 or x:IsDescendantOf(p2) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=i8(x.Text):lower():gsub(",","")
if t=="" then continue end
local Z0=x.Parent
if Z0~=F0 and not aa[Z0] then
local n8=table.concat(U9(Z0)," "):lower():gsub(",","")
local _,n=n8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not n8:find("complete!",1,true)) or (n==0 and n8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=n8;aa[Z0]=true
end
elseif aa[Z0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local k2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,M0 in ipairs(M5) do
if t:find(M0:lower(),1,true) then q.npc=M0;q.ready=true end
end
end
if a or k2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
W1+=1
if k2 then Hc+=1;continue end
local a1=t
if a and not t:find("%a") and x.Parent~=F0 then a1=table.concat(U9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,a1)
end
end
q.ready=q.ready or (W1>0 and W1==Hc) or c0:lower():find("complete!",1,true)~=nil
D1[c0]=q
end
table.sort(w3,function(a,b)return a.y<b.y end)
if #w3>0 and (#w3==1 or w3[1].y<w3[#w3].y) then
local r4={}
for _,x in ipairs(Y9) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=i8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#w3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if w3[m].y<=y then lo=m else hi=m-1 end
end
local q1=w3[lo]
if y<=q1.y or t==q1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,M0 in ipairs(M5) do
if t:find(M0:lower(),1,true) and (not q1.q.npc or q1.q.npc==M0) then
q1.q.npc=M0;q1.q.handIn=true;q1.q.ready=true
end
end
end
local Ic=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Ic or t:match("^%d+%s*/") or t=="complete!" then
r4[q1]=r4[q1] or {}
table.insert(r4[q1],{y=y,t=t,action=Ic})
end
end
for q1,y2 in pairs(r4) do
table.sort(y2,function(a,b)return a.y<b.y end)
local V6={}
local Jc,R6=0,0
local W1={}
for _,Z0 in ipairs(y2) do
local t=Z0.t
if not Z0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local C0=24
local Z5=""
for _,ba in ipairs(y2) do
local d=math.abs(ba.y-Z0.y)
if not ba.action and d<C0 then C0=d;Z5=" "..ba.t end
end
t=t..Z5
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Jc+=1;continue end
if not a then R6+=1 end
if a and not W1[t] then W1[t]=true;table.insert(V6,t) end
end
if q1.q.handIn then table.clear(q1.q.tasks);q1.q.ready=true
elseif #V6==0 and Jc>0 and R6==0 and #q1.q.tasks==0 then
q1.q.ready=true
elseif #V6>0 then
q1.q.ready=false
for _,a1 in ipairs(q1.q.tasks) do
if not W1[a1] and not a1:match("^%d+%s*/") and not a1:find("complete!",1,true) and not a1:match("^collect ") and not a1:match("^defeat ") then
table.insert(V6,a1)
end
end
q1.q.tasks=V6
end
end
end
k8,V9=D1,false
return D1
end
local function d8(sp)
local o8=sp:FindFirstChild("TimerGui",true)
local o0=o8 and o8:FindFirstChild("TimerLabel",true)
if o8 and o8.Enabled and o0 and o0.Visible then
local t=i8(o0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local x1=a0.machineStats
local I1=x1 and x1.MonsterTimes
local Y0=type(I1)=="table" and tonumber(I1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if Y0 and cd and Y0>1e9 then return math.max(0,math.ceil(Y0+cd.Value-workspace:GetServerTimeNow())) end
end
local ca,p8,da={},{},{}
local R1
local function ea(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local Ff={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function Gf(h3)
local P4=false
local function Kc(E0)
return E0~=nil and (E0==l0 or E0==l0.Character or E0==l0.Name
or tonumber(E0)==l0.UserId or (typeof(E0)=="Instance" and l0.Character and E0:IsDescendantOf(l0.Character)))
end
for _,j0 in ipairs(Ff) do
local Q4=h3:FindFirstChild(j0)
if Q4 and Q4:IsA("ValueBase") then
if not Kc(Q4.Value) then return false end
P4=true
end
local v=h3:GetAttribute(j0)
if v~=nil then
if not Kc(v) then return false end
P4=true
end
end
return P4
end
local function Hf(D0)
local b0=os.clock()
local fa={}
for c0,q in pairs(D0) do
if not V0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then fa[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local X2,x3={},{}
local function Lc(c0,f0,m2)
if not f0 or not m2 then return end
if m2==0 then
X2[c0]=X2[c0] or {};X2[c0][f0]=true
else x3[c0]=math.min(x3[c0] or math.huge,m2) end
end
local b1=workspace:FindFirstChild("MonsterSpawners")
local q8
for id,f0 in pairs(Z2) do
local A1=ea(id)
local sp=b1 and b1:FindFirstChild(id)
local m2=sp and d8(sp)
if m2 and m2>0 then
ca[id]=b0+m2
p8[id]=nil
elseif ca[id] then
m2=math.max(0,math.ceil(ca[id]-b0))
end
if m2 and m2>0 then Lc(A1,f0,m2) end
if not fa[A1] then p8[id]=nil;continue end
if (m2 and m2>0) or p8[id] or (da[id] or 0)>b0 or (u1[f0] or 0)>b0 then continue end
if R1 and R1.id==id then
if b0-R1.start>75 then da[id]=b0+90 else q8=R1 end
elseif not q8 and f1[f0] then
q8={id=id,field=f0,start=b0}
end
end
R1=q8
if R1 then R1.quest=fa[ea(R1.id)] end
for _,h3 in ipairs(u4:GetChildren()) do
local u0=z7(h3)
if u0 and Gf(h3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if h3.Name:lower():find(c0,1,true) then
local f0=g5(u0)
Lc(c0,f0,0)
end
end
end
end
if R1 and X2[ea(R1.id)] then R1=nil end
return X2,x3
end
function a0.checkSpawn(h,r,f0)
if not a0.autoQuest or not R1 or R1.field~=f0 then return false end
local p=R1
local b1=workspace:FindFirstChild("MonsterSpawners")
local sp=b1 and b1:FindFirstChild(p.id)
local q0=f1[f0].pos
if sp then
local u0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if u0 then q0=u0.Position end
end
local Mc=q0-r.Position
local d=Vector3.new(Mc.X,0,Mc.Z).Magnitude
n0(z0,"Kiểm tra • "..p.id)
if d>14 then
p.arrived=nil
if not p.move or os.clock()-p.move>0.5 then
p.move=os.clock()
h:MoveTo(Vector3.new(q0.X,r.Position.Y,q0.Z))
end
else
p.arrived=p.arrived or os.clock()
if os.clock()-p.arrived>=3 then
if sp then p8[p.id]=true else da[p.id]=os.clock()+90 end
R1=nil
end
end
return true
end
local If={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function Nc(t)
local f0
for f in pairs(f1) do
if t:find(f:lower(),1,true) and (not f0 or #f>#f0) then f0=f end
end
return f0
end
local function Jf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local f0=Nc(t)
if f0 then
local i,j=t:find(f0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local s3={}
for Kf in t:gmatch("%a+") do
local id=If[Kf]
if id then s3[tostring(id)]=true end
end
return f0 or M1[1] or "Sunflower Field",s3
end
local function Oc(D0,X2,x3,b0)
local W6={}
local ga,j1={},{}
local r8,r3={},nil
local ha=false
local i3,m1
local function ia(f0,t,ja)
if not f0 or not f1[f0] or (u1[f0] or 0)>b0 then return end
ga[f0]=(ga[f0] or 0)+ja
j1[f0]=j1[f0] or {}
table.insert(j1[f0],t)
if not r8[f0] or ja>r8[f0].weight then r8[f0]={name=r3,weight=ja} end
end
for c0,q in pairs(D0) do
if not V0[c0] then continue end
r3=c0
if q.ready and q.npc and (u1[q.npc] or 0)<=b0 then m1=m1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,A1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(A1,1,true) and not (A1=="rhino beetle" and t:find("rhino")) then continue end
for f0 in pairs(X2[A1] or {}) do ia(f0,t,3) end
if x3[A1] and (not i3 or x3[A1]<i3.time) then i3={name=A1,time=x3[A1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local f0,s3=Jf(t)
if f0 then
W6[f0]=W6[f0] or {}
for k in pairs(s3) do W6[f0][k]=true end
ia(f0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local f0=Nc(t)
if not f0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then f0="Rose Field"
elseif t:find("blue pollen") then f0="Pine Tree Forest"
elseif t:find("white pollen") then f0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then ha=c0 end
end
ia(f0,t,1)
end
end
end
local C0,U1=nil,0
for f0,n in pairs(ga) do
if n>U1 or (n==U1 and f0==a0.questField) then C0,U1=f0,n end
end
a0.questPetals=nil
if C0 and W6[C0] then
local s3=W6[C0]
local j0=C0
for i=1,11 do if s3[tostring(i)] then j0..=":"..i end end
a0.questPetals={field=C0,colors=s3,key=j0,mode=next(s3) and 3 or 1}
end
if C0 then table.sort(j1[C0]) elseif ha then return M1[1],"general",m1,i3,ha end
return C0,C0 and table.concat(j1[C0],"|"),m1,i3,C0 and r8[C0].name
end
local function Pc(D0)
for c0,q in pairs(D0) do
local d2=q.npc and g3[q.npc]
if not d2 or not U6(q) then continue end
if os.clock()>d2.expires then g3[q.npc]=nil;continue end
if (not D0[d2.old] and not d2.before[c0]) or (c0==d2.old and d2.removed and not q.ready) then
V0[d2.old]=nil;V0[c0]=true;g3[q.npc]=nil
end
end
end
local function Lf(D0)
for _,M0 in ipairs(M5) do
local Qc=M0..":"
local X6
for c0,q in pairs(D0) do
if q.npc==M0 and U6(q) then
if X6 then X6=nil;break end
X6=c0
end
end
if X6 then
local j2={}
for c0,on in pairs(V0) do
if on and not D0[c0] and c0:sub(1,#Qc)==Qc then table.insert(j2,c0) end
end
if #j2>0 then
for _,c0 in ipairs(j2) do V0[c0]=nil end
V0[X6]=true
g3[M0]=nil
end
end
end
end
local v3,m1,y0,t3={},nil,nil,0
local Y6,ka,Rc
local function G3()
if a0.talking then return end
local D0=m8()
v3=D0
a0.plannedQuest=nil
a0.questPetals=nil
Pc(D0)
Lf(D0)
local h1=0
for c0 in pairs(D0) do if V0[c0] then h1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and N3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Rc~=D0 or not Y6 then
Rc=D0
local n4={}
for c0 in pairs(D0) do table.insert(n4,c0) end
table.sort(n4,function(a,b)
if (V0[a]==true)~=(V0[b]==true) then return V0[a]==true end
return a<b
end)
local j0=tostring(h1).."|"..table.concat(n4,"\n")
if Y6~=j0 then
for c0,b in pairs(y2) do if not D0[c0] then b:Destroy();y2[c0]=nil end end
for i,c0 in ipairs(n4) do
local b=y2[c0]
if not b then
b=U0(p4,u(0,0),u(310,34),"")
y2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;H0(b,5)
b.Activated:Connect(function()
V0[c0]=not V0[c0] or nil
Y6=nil
if not V0[c0] and v3[c0] and U6(v3[c0]) then g3[v3[c0].npc]=nil end
a0.questField=nil;m1=nil;y0=nil;table.clear(u1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=V0[c0] and e0[3] or e0[4]
b.Text=(V0[c0] and "  ✓  " or "  ○  ")..c0
end
O0.Text="Danh sách quest  ·  "..h1.."/"..#n4
p4.CanvasSize=u(0,#n4*38)
Y6=j0
end
end
end
if not a0.autoQuest or not a0.autoFarm or h1==0 then
m1=nil;a0.questField=nil;y0=nil
n0(p1,not next(D0) and "Mở Quests trong game để đồng bộ" or h1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if V2 or a2 or a0.talking then
if V2 or a2 then p1.Text="Đợi nộp phấn và Balloon" end
t3=os.clock();return
end
if ka and ka(D0) then return end
for c0,q in pairs(D0) do
if V0[c0] and q.ready and q.npc and (u1[q.npc] or 0)<=os.clock() then
if not m1 then y1+=1;A0.stopPatrol() end
m1=q;a0.questField=nil;y0=nil
n0(p1,"Chờ tới NPC • "..q.npc)
return
end
end
local X2,x3=Hf(D0)
if R1 then
a0.questField=R1.field;m1=nil;y0=nil
a0.plannedQuest=R1.quest
n0(p1,"Dò • "..R1.id)
return
end
local b0=os.clock()
local f0,Z6,M0,i3,Sc=Oc(D0,X2,x3,b0)
if f0 and (Z6~=y0 or f0~=a0.questField) then y0=Z6;t3=b0 end
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
if f0 and (not m0 or not f1[f0] or not g2(m0.Position,f1[f0])) then t3=b0 end
if f0 and Z6~="general" and b0-t3>90 then
u1[f0]=b0+120
f0,Z6,M0,i3,Sc=Oc(D0,X2,x3,b0)
y0=Z6;t3=b0
end
a0.questField=f0;m1=M0
a0.plannedQuest=f0 and Sc or nil
local Tc=M1[1] or "Chọn field dự phòng"
n0(p1,M0 and ("Trả • "..M0.npc) or (f0 and ("Quest → "..f0) or ("Dự phòng • "..Tc)))
if i3 and not M0 and not f0 then p1.Text=string.format("%s %d:%02d · %s",i3.name,math.floor(i3.time/60),i3.time%60,f0 or Tc) end
end
local v=Vector3.new
local la={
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
local function Mf(V1,p)
local d1,w1=1,math.huge
for i=2,#V1 do
local a=V1[i-1]
local d=V1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local Uc=p-(a+d*t)
local U1=Uc.Magnitude+math.abs(Uc.Y)
if U1<w1 then w1=U1;d1=i end
end
return d1,w1
end
local function Nf(h,r,q0,i0)
local Of=os.clock()+6
local Vc=0
local Wc=-math.huge
while not i0() and os.clock()<Of do
local p=r.Position
if math.abs(p.X-q0.X)>6 then return false end
local z2=h.FloorMaterial~=Enum.Material.Air
if p.Y>=q0.Y-1 and math.abs(p.Z-q0.Z)<4 then return true end
h:MoveTo(q0)
if z2 and p.Y<q0.Y-1 and os.clock()>Vc and p.Y>Wc+1 then
Wc=p.Y;Vc=os.clock()+0.5;h.Jump=true
end
N2.PreSimulation:Wait()
end
return false
end
local function Xc(q,h,r,i0,D1)
local V1=la[q.npc]
if not V1 then return true end
local d1,w2=Mf(V1,r.Position)
if not D1 and (w2>13 or d1==2 and (r.Position-V1[1]).Magnitude<14) then
n0(z0,"Đến cửa • "..q.npc)
if not G1(h,r,V1[1],i0,3,false) then return false end
d1=2
elseif D1 then
if w2>24 then return false end
if (r.Position-V1[#V1]).Magnitude<21 then d1=#V1 else d1-=1 end
end
local Pf=D1 and -1 or 1
for i=d1,D1 and 1 or #V1,Pf do
if i0() then return false end
n0(z0,(D1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#V1)
local q0=V1[i]
local ok=false
for A5=1,2 do
if i0() then return false end
if not D1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=Nf(h,r,q0,i0)
else
ok=G1(h,r,q0,i0,2.5,true,true)
end
if ok then break end
if not i0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function L0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and V0[q.name] and not a2 and not V2
end
local function Qf(h,r,B0,i0)
if (r.Position-B0.Position).Magnitude<7 then return true end
if g0.air and r.Position.Y<95 then a0.airTravel(h,r,B0.Position,"Polar Bear",i0) end
if i0() then return false end
if r.Position.Y<60 then
if not G1(h,r,WP.cong_15,i0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if i0() or not G1(h,r,p,i0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not G1(h,r,WP.chan_doc_mountain,i0,4,false) then return false end
if not G1(h,r,WP.giua_doc_mountain,i0,3,true,true) then return false end
end
if r.Position.Z< -162 and not G1(h,r,WP.giua_doc_mountain_2,i0,3,false,true) then return false end
if r.Position.Z< -130 and not G1(h,r,WP.giua_doc_mountain_3,i0,3,false,true) then return false end
if r.Position.Z< -100 and not G1(h,r,WP.giua_doc_mountain_4,i0,3,false,true) then return false end
return G1(h,r,B0.Position,i0,3,false,true)
end
local function ma(S1,M0)
if not S1 or not S1:IsA("GuiObject") or not S1.Visible then return end
local b2,j3,o1
local r4={}
for _,v in ipairs(S1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local v0=v
while v0 and v0~=S1 and (not v0:IsA("GuiObject") or v0.Visible) do v0=v0.Parent end
if v0~=S1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==M0:lower():gsub("^gifted ","") then j3=true end
if t:lower():find("click to continue",1,true) then
b2=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then o1=true end
table.insert(r4,t)
end
end
if #r4==0 and not b2 then return end
local e2=S1:FindFirstChild("ButtonOverlay") or S1:FindFirstChild("ButtonOverlay",true)
if e2 and (not e2:IsA("GuiButton") or not e2.Visible) then e2=nil end
return S1,j3 and not o1 and (b2 or e2),table.concat(r4,"\n"),j3,e2
end
local a7,N5=nil,0
local function s8(m0,M0)
if not m0 then return end
local t8=m0:FindFirstChild("NPC")
local d,p,a1,m,o=ma(t8,M0)
if m and p then return d,p,a1,m,o end
if a7 and a7.Parent then
local v0=a7
while v0 and v0:IsA("GuiObject") and v0.Visible do
local N1,T0,O3,ok,e2=ma(v0,M0)
if ok and T0 then return N1,T0,O3,ok,e2 end
v0=v0.Parent
end
end
if (t8 and t8:IsA("GuiObject") and not t8.Visible and not a0.talking) or not m0.GetDescendants or os.clock()<N5 then return d,p,a1,m,o end
N5=os.clock()+1.2
for _,v in ipairs(m0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local v0=v.Parent
local u5=true
while v0 and v0~=pg do
if (v0:IsA("GuiObject") and not v0.Visible) or (v0:IsA("ScreenGui") and not v0.Enabled) then u5=false;break end
v0=v0.Parent
end
if not u5 then continue end
v0=v.Parent
while v0 and v0:IsA("GuiObject") do
local N1,T0,O3,ok,e2=ma(v0,M0)
if ok then
a7=v0
return N1,T0,O3,ok,e2
end
v0=v0.Parent
end
a7=v.Parent
d=d or v.Parent
end
return d,p,a1,m,o
end
local function Rf(S1,b2,e2,A5,M0,P1)
if not B2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local Yc=game:GetService("GuiService"):GetGuiInset()
dx,dy=Yc.X or 0,Yc.Y or 0
end)
local function na(x,y)
for _,O5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if O5==S1 or O5:IsDescendantOf(S1) then return true end
if O5.Active or O5:IsA("GuiButton") or O5:IsA("TextBox") then
return false,"Vướng "..O5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function Zc(f2)
if not f2 or f2.AbsoluteSize.X<1 or f2.AbsoluteSize.Y<1 then return end
local p=f2.AbsolutePosition+f2.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,Y4=na(x,y)
if ok then
if A5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and Y4=="Chưa khớp tọa độ" then
local Sf,oa=na(x+dx,y+dy)
if Sf then return x+dx,y+dy,x+dx,y+dy end
Y4=oa
end
return nil,Y4
end
local d1=(A5~=1 and e2) or b2
local x,y,mx,my=Zc(d1)
if not x and e2 and e2~=b2 then
local ax,ay,bx,by=Zc(d1==b2 and e2 or b2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() B2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or x2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,oa=na(x,y)
if not ok then return false,oa end
local X2,K1,P0,j3=s8(o2(),M0)
if P0~=P1 or X2~=S1 or not j3 or not K1 then return false,"UI đã đổi" end
B2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
B2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function ad(q,h,r)
local I5,_,_,j3=s8(o2(),q.npc)
local b7=I5 and j3
local b1=workspace:FindFirstChild("NPCs")
local M0=b1 and b1:FindFirstChild(q.npc)
local B0=M0 and M0:FindFirstChild("Platform")
if B0 and not B0:IsA("BasePart") then B0=nil end
if not b7 and not B0 then p1.Text="Thiếu bệ • "..q.npc;return end
local A3=os.clock()+120
local A2=b7
local Z4
local function i0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not V0[q.name]
or not r.Parent or l0.Character~=r.Parent or h.Health<=0 then return true end
if A2 then return false end
return not L0(q) or (not b7 and not B0.Parent) or os.clock()>A3
end
local function r0(O3)
n0(p1,O3)
n0(z0,O3)
end
r0("Đến bệ • "..q.npc)
if b7 then
r0("Tiếp tục thoại • "..q.npc)
elseif I5 then
n0(p1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not Qf(h,r,B0,i0) then return end
elseif la[q.npc] then
if (r.Position-B0.Position).Magnitude>=7 then
if not Xc(q,h,r,i0,false) or i0() then return end
if not G1(h,r,B0.Position,i0,3,true,true) then return end
end
elseif not s9(h,r,{},B0.Position,"Trả quest • "..q.npc,i0) then return end
if i0() then return end
if not b7 then r0("Kiểm tra E • "..q.npc) end
A3=os.clock()+40
local a5=U6(q)
local M3={}
for c0 in pairs(m8()) do M3[c0]=true end
local P3,pa,bd=0,0,false
local qa=false
local sa,u8,b5=nil,0,0
while not i0() do
task.wait(0.35)
if i0() then return end
if x2:GetFocusedTextBox() then r0("Đang nhập chữ");continue end
local m0=o2()
if not m0 then Z4=nil;r0("Chờ ScreenGui");continue end
local K1=m0:FindFirstChild("ActivateButton")
local s1=K1 and K1:FindFirstChild("TextBox",true)
local S1,b2,P1,j3,e2=s8(m0,q.npc)
if A2 and not S1 then
local N1=m0:FindFirstChild("NPC")
if N1 and N1:IsA("GuiObject") and N1.Visible then
Z4=nil
r0("Chờ câu tiếp • "..q.npc)
continue
end
Z4=Z4 or os.clock()
if os.clock()-Z4<3 then
r0("Xác nhận đóng • "..q.npc)
continue
end
A2=false
if i0() then return end
end
if S1 then
A2=true
Z4=nil
A3=os.clock()+40
if not j3 then
r0("Chờ đóng hội thoại khác")
continue
end
if P3==0 then
P3=1
if a5 then g3[q.npc]={old=q.name,before=M3,expires=os.clock()+120} end
end
if a5 and g3[q.npc] then g3[q.npc].expires=os.clock()+120 end
pa=os.clock()+1
if P1~=sa then
r0("Đọc thoại • "..q.npc)
sa,u8,b5=P1,os.clock()+0.2,0
continue
end
if not b2 then r0("Chờ nút • "..q.npc);continue end
if b5>=3 then
r0("Thử lại thoại • "..q.npc)
if os.clock()<u8+2 then continue end
b5=0
end
if os.clock()>=u8 then
local ok,dd,Y4=pcall(Rf,S1,b2,e2,b5,q.npc,P1)
if ok and dd then
b5+=1
r0("Click "..b5.." • "..q.npc)
elseif not ok then
r0("Lỗi click • "..q.npc)
warn("BeeField NPC click",dd)
b5+=1
else
r0(Y4.." • "..q.npc)
end
u8=os.clock()+1.5
end
elseif not B0 or not B0.Parent or (r.Position-B0.Position).Magnitude>=8 then
return
elseif os.clock()>pa then
sa=nil
local D0=m8()
if P3>0 then
if not a5 and not D0[q.name] then return end
if a5 then
local d2=g3[q.npc]
if not D0[q.name] and d2 then d2.removed=true end
for c0,ta in pairs(D0) do
if ta.npc==q.npc and U6(ta) and ((not M3[c0] and not D0[q.name]) or
(c0==q.name and d2 and d2.removed and not ta.ready)) then
r0("Đã nhận • "..q.npc)
return
end
end
if qa then
r0("Chờ quest mới • "..q.npc)
continue
end
if not D0[q.name] then
r0("Nhận tiếp • "..q.npc)
end
end
if D0[q.name] or not a5 then
r0("Chưa thấy thoại • "..q.npc)
if P3>=2 or bd or not D0[q.name] or not D0[q.name].ready then continue end
if not s1 or not K1.Visible or not s1.Text:lower():find("talk") then continue end
bd=true;P3=0
end
end
if not K1 or not K1.Visible then r0("Chờ nút E • "..q.npc);continue end
local I0=s1 and s1.Text:lower() or ""
if not I0:find(q.npc:lower(),1,true) and K1.GetDescendants then
for _,v in ipairs(K1:GetDescendants()) do
if v:IsA("TextLabel") or v:IsA("TextButton") then
local E0=v.ContentText:lower()
if v.Visible and E0:find(q.npc:lower(),1,true) then I0=E0;break end
end
end
end
if not I0:find(q.npc:lower(),1,true) then r0("Chưa đúng E • "..q.npc);continue end
if not I0:find("talk") or I0:find("buy") or I0:find("cost") then return end
if P3>=2 then r0("Chờ quest mới • "..q.npc);continue end
if P3==0 then
if not D0[q.name] or not D0[q.name].ready then return end
if a5 then g3[q.npc]={old=q.name,before=M3,expires=os.clock()+120} end
end
qa=P3>0 and a5
r0((qa and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
A2=true;Z4=nil
B5();P3+=1;pa=os.clock()+2
end
end
end
local c7={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=m1
local c5=a0.retryQuest
if c5 then
if not L0(c5) or not v3[c5.name] or not v3[c5.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(u1[c5.npc] or 0) then
n0(p1,"Thử lại • "..c5.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or c5
end
end
if not q or not L0(q) then return false end
m1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,W2=pcall(ad,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and V0[q.name]
and r.Parent and l0.Character==r.Parent and h.Health>0 do
local m0=o2()
local N1=m0 and m0:FindFirstChild("NPC")
if not N1 or not N1:IsA("GuiObject") or not N1.Visible then break end
n0(p1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,W2=pcall(ad,q,h,r)
end
local ua=false
local Tf,d7=pcall(m8)
if Tf then
local d2=g3[q.npc]
ua=(not d7[q.name] and (next(d7)~=nil or (d2 and d2.removed))) or
(d2 and d2.removed and d7[q.name] and not d7[q.name].ready)
end
if ua and la[q.npc] and L0(q) and l0.Character==r.Parent and h.Health>0 then
local A3=os.clock()+45
local function Uf()
return not L0(q) or not r.Parent or l0.Character~=r.Parent or h.Health<=0 or os.clock()>A3
end
local Vf,k2=pcall(Xc,q,h,r,Uf,true)
if not Vf or not k2 then p1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if ua then
c7[q.name]=nil
u1[q.npc]=nil
Pc(d7)
pcall(G3)
elseif L0(q) then
c7[q.name]=(c7[q.name] or 0)+1
if c7[q.name]>=3 then
c7[q.name]=nil
u1[q.npc]=os.clock()+30
n0(p1,"Chưa trả được • "..q.npc)
else
u1[q.npc]=os.clock()+4
a0.retryQuest=q
n0(p1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",W2) end
return true
end
ka=function(D0)
if a0.talking then return true end
local m0=o2()
for c0,q in pairs(D0) do
if not V0[c0] or not q.ready or not q.npc then continue end
local S1,_,_,j3=s8(m0,q.npc)
if not S1 or not j3 then continue end
local W0=l0.Character
local h=W0 and W0:FindFirstChildOfClass("Humanoid")
local r=W0 and W0:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
y1+=1
A0.stopPatrol()
m1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,D3=a3(k0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then g8() end
if not on then a0.questPetals=nil;a0.questField=nil;m1=nil;y0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) Y6=nil;D3(on) end
task.spawn(function()
local M2=a0.formatAmount
local function ed(I0)
local Y7,Wf=I0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local E0=tonumber(Y7)
if E0 then return E0*(({k=1e3,m=1e6,b=1e9,t=1e12})[Wf] or 1) end
end
local P5,N5={},0
local fd,v8,T2=nil,{},{}
local function gd()
for _,v in ipairs(T2) do v:Disconnect() end
table.clear(T2);table.clear(v8);table.clear(P5)
end
F1.Destroying:Connect(gd)
local function hd(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then v8[v]=true end
end
local function Xf(m0,b0)
if not m0 or not m0.Enabled then return end
if m0~=fd then
gd()
fd=m0;N5=0
T2[1]=m0.DescendantAdded:Connect(hd)
T2[2]=m0.DescendantRemoving:Connect(function(v) v8[v]=nil end)
for _,v in ipairs(m0:GetDescendants()) do hd(v) end
end
if (not P5[1] or not P5[2]) and b0>=N5 then
N5=b0+1
local jd=m0.AbsoluteSize.X/2
for v in pairs(v8) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-jd)>370 then continue end
if ed(v.ContentText) then
local z1=d0.X+v.AbsoluteSize.X/2<jd and 2 or 1
P5[z1]=v
end
end
end
local function K5(i)
local v=P5[i]
if not v or not v:IsDescendantOf(m0) then P5[i]=nil;return nil end
local v0=v
while v0 and v0~=m0 do
if v0:IsA("GuiObject") and not v0.Visible then return 0 end
v0=v0.Parent
end
return ed(v.ContentText) or 0
end
return K5(1),K5(2)
end
local at=os.clock()
local Q5,R5
local kd,ld,va,wa=0,0,0,0
while a0.scriptEnabled do
local b0=os.clock()
local J5=b0-at
if Q5 then kd+=Q5*J5; va+=J5 end
if R5 then ld+=R5*J5; wa+=J5 end
at=b0
if a0.updateStats then a0.updateStats() end
Q5,R5=Xf(o2(),b0)
if Q5 then a0.peakPollen=math.max(a0.peakPollen or 0,Q5) end
if R5 then a0.peakHoney=math.max(a0.peakHoney or 0,R5) end
if not a0.minimized and a0.activeTab=="farm" then
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
local md=m0 and M8(m0)
local nd=a0.autoFarm and not V2 and not a0.usingStation
local f0=nd and not a2 and not a0.talking and md==a0.field() and md
local e7
if nd and a0.autoQuest then
if a0.talking then e7=a0.dialogQuest
elseif not a2 and a0.questField and not m1 then e7=a0.plannedQuest end
end
n0(z4,M1[1] or "Chưa chọn")
n0(Df,f0 or "Không farm")
n0(P0,e7 and V0[e7] and e7 or "Không làm")
n0(L5,'P/s '..M2(Q5)..'  <font color="#FFD053">H/s '..M2(R5)..'</font>')
n0(T6[1],M2(va>0 and kd/va))
n0(T6[2],M2(wa>0 and ld/wa))
n0(T6[3],M2(a0.peakPollen));n0(T6[4],M2(a0.peakHoney))
end
task.wait(0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(V0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,W2=pcall(G3)
if not ok then
a0.questField=nil;m1=nil;p1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",W2) end
end
end
task.wait(1)
end
end)
end
Af()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (V2 and 0.15 or 0.05) or (g0.standalone and (g0.red or g0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or g0.autoBooster or g0.autoDispenser then
local W0=l0.Character
local h=W0 and W0:FindFirstChildOfClass("Humanoid")
local r=W0 and W0:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if g0.standalone and (g0.red or g0.mobs) and not V2 then
local c=l0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not x2:GetFocusedTextBox() then
local _,f=g5(r)
if not A0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local W0 = l0.Character
if not W0 then continue end
local s0 = W0:FindFirstChild("HumanoidRootPart")
local Q0 = W0:FindFirstChild("Humanoid")
if not s0 or not Q0 or Q0.Health <= 0 then continue end
if a0.talking then continue end
if not S9 then
S9 = true
Ub(Q0, s0)
end
if a2 then
if V2 then continue end
V2 = true
local Yf=f1[a0.field()]
local H2=y1
task.spawn(function()
local ok, W2 = pcall(function()
local c2 = l0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local y3 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not y3 or y3.Health <= 0 then return end
local I7,c4,Zf=a0.bagTrip(h2,y3,Yf)
local function od()
return H2~=y1 or not a0.autoFarm or not a0.scriptEnabled or l0.Character~=c2 or not h2.Parent or y3.Health<=0
end
if not c4(od) then return end
local G2 = l0:FindFirstChild("SpawnPos")
if not G2 or (G2.Value.Position - v6).Magnitude < 1 then
Ub(y3, h2)
G2 = l0:FindFirstChild("SpawnPos")
if not G2 or (G2.Value.Position - v6).Magnitude < 1 then
n0(z0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local G0 = G2.Value.Position
local function S5()
return od() or I7() or (not a2 and not g0.balloon)
end
if S5() then return end
local function ag()
local c = l0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - G0).Magnitude <= 50 then return {} end
local pd = M8(h) or (#M1 > 0 and a0.field() or nil)
return pd and Fe(pd, h.Position) or {}
end
a0.airTravel(y3,h2,G0,"Hive",S5)
if S5() then return end
if not s9(y3,h2,ag(),G0,"🍯 Full → về hive",S5) then return end
if S5() or (h2.Position-G0).Magnitude>8 then return end
Zf()
y3:MoveTo(h2.Position)
local cg=8
local dg  = 8
local eg = 6
local fg     = 3
local qd = v4.Value
local w8 = 0
local rd  = dg
local xa    = 0
n0(z0,"Đang nộp phấn...")
task.wait(0.25)
if S5() then return end
if M9()~="running" then B5() end
local f7,e1
local sd=os.clock()
while task.wait(0.25) do
if H2~=y1 or not a0.scriptEnabled or not a0.autoFarm or l0.Character~=c2
or not h2.Parent or y3.Health<=0 then return end
if (h2.Position-G0).Magnitude>cg+2 then
f7=nil
y3:MoveTo(G0)
n0(z0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local U4=v4.Value
local U2
if g0.balloon then U2=sc(G0) end
local k2
k2,f7=sf(U4,g0.balloon,U2,b0,f7)
if k2 then
a2=false
n0(z0,"Đã nộp xong • Quay lại ruộng")
break
end
local j1=U4<qd or (U2 and e1 and U2<e1)
qd,e1=U4,U2
if j1 then
w8=0; xa=0; rd=eg
else
w8+=0.25
end
local o0="Phấn "..math.floor(U4)
if g0.balloon then
o0..="  •  Balloon "..(U2 and tostring(U2) or "chưa đọc được")
if f7 then o0..="  •  Xác nhận hết" end
end
n0(z0,o0)
if not f7 and w8>=rd and b0-sd>=8 then
local b2=M9()
if b2=="start" or (U4>0 and b2==nil and xa<fg) then
B5(); sd=b0; xa+=1; w8=0
elseif b2~="running" then
n0(z0,o0.."  •  Kiểm tra nút E")
end
end
end
end)
if not ok then
warn("❌ Lỗi khi nộp phấn:", W2)
end
V2 = false
end)
continue
end
if V2 then continue end
if a0.turnQuest(Q0,s0) then continue end
if a0.visitStation(Q0,s0) then continue end
if not a0.field() then
n0(z0,"Chưa chọn field nào")
Q0:MoveTo(s0.Position)
continue
end
if a0.field() ~= Xb then
Xb = a0.field();L7=true;a0.middleRoot=nil
A0.reset()
table.clear(q5)
table.clear(B4)
end
local J0, i1 = Tb()
if not g2(s0.Position,i1) then J0=nil end
if J0 then a0.middleRoot=nil end
if J0 and a0.checkSpawn(Q0,s0,J0) then continue end
if not J0 then
local Y2, ya = Tb()
if not Y2 then
n0(z0,"Không tìm thấy field")
continue
end
if g2(s0.Position, ya) then continue end
local w6   = ya.pos
local S2 = function() return not a0.autoFarm or a2 or a0.field()~=Y2 end
if Y2~="Pepper Patch" or a0.middleRoot~=s0 or a0.middleTrip~=y1 then
a0.airTravel(Q0,s0,w6,Y2,S2)
end
if S2() or not s0.Parent or Q0.Health<=0 then continue end
if g2(s0.Position,ya) then A0.reset();continue end
if a0.route35(Q0,s0,Y2,w6,S2) or S2() then continue end
if (Y2=="Pepper Patch" or Y2=="Coconut Field") and (s0.Position.Y<66 or s0.Position.Z<423 or a0.middleRoot==s0) then task.wait(0.35);continue end
local R0      = nil
local za = M8(s0)
if za and za ~= Y2 then
R0 = De(za, Y2, s0.Position)
end
if not R0 then
R0 = Ee(Y2, s0.Position)
end
s9(Q0, s0, R0, w6,
"→ Đến field: " .. Y2, S2,Y2=="Stump Field")
continue
end
if A0.step(Q0,s0,i1) then A0.stopPatrol(); continue end
Te(Q0, s0, i1, J0)
if not a0.autoFarm or a2 or a0.field()~=J0 or not s0.Parent or Q0.Health<=0 then A0.stopPatrol();continue end
local f2, c0, Aa = X7(s0, i1, nil)
if not f2 then
n0(z0,"[" .. J0 .. "] Đang di chuyển trong ruộng")
A0.patrol(Q0,s0,i1)
continue
end
A0.stopPatrol()
local H2=y1
local td,Ba,E4=os.clock()+0.05,0,0
local e1,C0,j1,ud,vd
local function K4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local B3=math.clamp(Q0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local q0=Vector3.new(q.X+dx*B3,d0.Y,q.Z+dz*B3)
if not g2(q0,i1) or not A0.safe(d0,q0) then q0=q end
Q0:MoveTo(q0)
ud,vd=q,b0
end
local function x8(t,n,X1)
f2,c0,Aa=t,n,X1
E4=os.clock()
Ba=E4+0.1
e1,C0,j1=s0.Position,math.huge,E4
K4(e1,t.Position,E4)
n0(z0,"["..J0.."] "..n..(X1 and " ?" or ""))
end
x8(f2,c0,Aa)
while a0.scriptEnabled do
N2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or y1~=H2 or a2
or a0.field()~=J0 or not s0.Parent or Q0.Health<=0 or l0.Character~=W0 then break end
if a0.stationDue(s0) then break end
local b0=os.clock()
local d0=s0.Position
if not g2(d0,i1) then break end
local y8=not f4.allowed(f2,b0)
local g4,z8=false,false
if not y8 then
local q=f2.Position
local dx,dz=d0.X-e1.X,d0.Z-e1.Z
local z5=dx*dx+dz*dz
local u=1
if z5>0.0001 and z5<400 then
u=math.clamp(((q.X-e1.X)*dx+(q.Z-e1.Z)*dz)/z5,0,1)
end
local x,z=e1.X+u*dx-q.X,e1.Z+u*dz-q.Z
local y=e1.Y+u*(d0.Y-e1.Y)-q.Y
local E1=x*x+z*z
g4=E1+y*y<16 or (E1<2.25 and math.abs(y)<5)
z8=not g2(q,i1) or not A0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<C0-0.4 then C0,j1=d,b0 end
if not g4 and not z8 and b0-vd>=0.14 and
((ud-q).Magnitude>1.5 or b0-j1>=0.14) then K4(d0,q,b0) end
end
e1=d0
local wd=b0-E4>Ae or b0-j1>0.38
local A8=y8 or g4 or z8 or wd
if y8 or g4 then
if g4 then f4.mark(f2,true) end
A0.tokenTurn()
end
if wd and not (y8 or g4 or z8) then f4.mark(f2,false) end
local g7
if A8 or b0>=td then
td=b0+0.05
if A0.step(Q0,s0,i1,A8 and f2 or nil) then break end
g7=A0.preferred
end
if not A8 and g7 and g7[1]~=f2 then
x8(g7[1],g7[2],true)
elseif A8 then
local t,n,p=X7(s0,i1,f2)
if not t then
n0(z0,"["..J0.."] Đang di chuyển trong ruộng")
A0.patrol(Q0,s0,i1)
break
end
x8(t,n,p)
elseif not Aa and b0>=Ba then
Ba=b0+0.1
local t,n,p=X7(s0,i1,f2)
if t and p then x8(t,n,p) end
end
end
end
end)
k5.MouseButton1Click:Connect(g8)
a0.connect(x2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or x2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then g8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local P1=a0.statsPage
local u=UDim2.fromOffset
local B8=Color3.fromRGB(255,208,83)
local C8=Color3.fromRGB(110,215,137)
local gg=Color3.fromRGB(255,93,69)
local function s1(x,y,w,h,c)
local b=Instance.new("Frame",P1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function n3(x,y,w,t,c,hg)
local b=b6(P1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=hg and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local s4={}
for i,x in ipairs({9,254}) do
local F0=s1(x,7,237,62)
H0(F0,6)
a0.shade(F0,4,7,70)
local c1=n3(x+8,29,32,i==1 and "🍯" or "🕒",e0[2])
c1.TextSize=23
for j,o0 in ipairs(i==1 and {"Honey 60 phút","Trung bình / giờ","Balloon trung bình"} or {"Honey hiện có","Honey cả phiên","Thời gian chạy"}) do
local y=12+17*(j-1)
n3(x+42,y,110,o0)
s4[#s4+1]=n3(x+150,y,79,"—",(j==3 and e0[2] or B8),true)
end
end
local Ca,Da={},{}
for i,y in ipairs({76,170}) do
local bg=s1(9,y,482,89,e0[1])
H0(bg,6)
n3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and B8 or C8)
Da[i]=n3(245,y+2,237,"",nil,true)
for k=0,2 do
local a1=s1(18,y+21+24*k,464,1,e0[5])
a1.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
n3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
Ca[i]={}
for j=1,120 do
local x=math.floor((j-1)*464/120)
local b=s1(18+x,y+69,math.floor(j*464/120)-x,0,C8)
b.AnchorPoint=Vector2.new(0,1)
Ca[i][j]={b=b,w=math.floor(j*464/120)-x}
end
end
local function y7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local M2=a0.formatAmount
local D8={}
for i=1,120 do D8[i]={id=-1} end
local X0=os.clock()
local Y0,xd,yd=X0,0,X0
local d5=q7:FindFirstChild("Honey")
local e1=d5 and d5.Value
local Ea,zd,h1=0,0,0
local I1,Ad,d1,B1,Fa={},{},1,0,0
local function ig(id)
local h7=0
for _,b in ipairs(D8) do
if b.id>=0 and b.id>id-120 then h7=math.max(h7,b.gain/b.time) end
end
n0(Da[1],"Đỉnh  "..M2(h7).."/s")
n0(Da[2],"100%")
for j=1,120 do
local n=id-120+j
local b=D8[n%120+1]
local jg=n>=0 and b.id==n
for i=1,2 do
local r=0
if jg then
if i==1 then r=h7>0 and b.gain/b.time/h7 or 0
else r=b.fill/b.time end
end
local p2=Ca[i][j]
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if p2.h~=h then
p2.b.Size=u(p2.w,h)
p2.h=h
p2.b.BackgroundColor3=i==1 and (r>=0.7 and B8 or C8) or (r>=0.85 and gg or r>=0.55 and B8 or C8)
end
end
end
end
function a0.updateStats(y4)
local b0=os.clock()
local dt=b0-Y0
if dt<1 and not y4 then return end
local E8=b0-X0
local id=math.max(0,math.ceil(E8/30)-1)
if dt>=1 then
Y0=b0
if not d5 or not d5.Parent then d5=q7:FindFirstChild("Honey") end
local E0=d5 and d5.Value
local i7=E0 and e1 and math.max(0,E0-e1) or 0
e1=E0
Ea+=i7
while B1>0 and b0-I1[d1]>=3600 do
Fa-=Ad[d1]
d1=d1%3601+1
B1-=1
end
if i7>0 then
local Bd=(d1+B1-1)%3601+1
I1[Bd]=b0;Ad[Bd]=i7
B1+=1;Fa+=i7
end
local b=D8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=i7
local Cd=Y5.Value
if Cd>0 then b.fill+=math.clamp(v4.Value/Cd,0,1)*dt end
if b0>=yd then
yd=b0+15
local d0=l0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-v6).Magnitude>1 then
local ok,v=pcall(sc,d0.Value.Position)
if ok and v and v>0 then zd+=v;h1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
n0(s4[4],M2(e1))
n0(s4[5],M2(e1 and Ea))
n0(s4[6],y7(E8))
if y4 or b0>=xd then
xd=b0+5
n0(s4[1],M2(e1 and Fa))
n0(s4[2],M2(e1 and E8>0 and Ea*3600/E8 or nil))
n0(s4[3],M2(h1>0 and zd/h1 or nil))
ig(id)
end
end
end
R3="Settings"
local j7="bss_field_v3_"..tostring(l0.UserId)..".json"
local F8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function Ga(l9)
if F8 and not l9 then return false end
g0.hold=g0.hold or 0.18
if not writefile then return false end
local p0={version=3,theme=a0.theme,userId=l0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
khoangcachpart=a0.khoangcachpart,autoSp=w7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=M1[1],discovered=table.clone(l1.extra),tokenPriority={},misc=table.clone(g0),panel=a0.farmPanel}
for _,t in ipairs(T3) do p0.tokenPriority[t.id]=t.priority end
local ok,W2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(j7) then return end
local L1=I8:JSONEncode(p0)
writefile(j7,L1)
a0.savedData=I8:JSONDecode(L1)
end)
if not ok then warn(W2) end
return ok
end
local function kg()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local R0=isfile(j7) and j7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(R0) then
local L1=readfile(R0)
local Dd=I8:JSONDecode(L1)
if R0==j7 then a0.savedData=Dd end
return Dd
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=l0.UserId then return nil end
return p0
end
local function lg(p0)
if not p0 then return false end
a0.applyTheme(p0.theme)
local function Ha(x,j2,mg)
return type(x)=="number" and math.clamp(x,1,mg) or j2
end
a0.walkSpeed=Ha(p0.walkSpeed,a0.walkSpeed,V5.maxWalkSpeed)
a0.jumpPower=Ha(p0.jumpPower,a0.jumpPower,V5.maxJumpPower)
a0.khoangcachpart=Ha(p0.khoangcachpart,a0.khoangcachpart,50)
h5.Text=tostring(a0.walkSpeed); i5.Text=tostring(a0.jumpPower); g6.Text=tostring(a0.khoangcachpart)
a0.movementReady=false
a0.setOutsideOnly(p0.outsideOnly==true)
a0.setSpeed(p0.speedOn~=false)
a0.setJump(p0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local k7=type(p0.misc)=="table" and p0.misc or {}
g0.hold=k7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(k7)
for k,D3 in pairs(ui.set) do D3(k7[k]==true or (k=="air" and k7.air==nil)) end
for k,k6 in pairs(ui.boxes) do k6(k7[k]) end
me(p0.autoSp==true)
ui.dig(p0.autoDig==true)
if p0.userId==l0.UserId and l0.UserId then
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
for c0,b in pairs(u7) do b.BackgroundColor3=c0==M1[1] and S3 or q2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then l1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,b in ipairs(t2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=T3[b.LayoutOrder]
if t and type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
W5[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and S3 or q2
end
end
end
local o4=p0.panel~="field"
a0.farmPanel=o4 and "token" or "field"
t2.Visible=o4;u2.Visible=not o4
C2.BackgroundColor3=o4 and m7 or q2
D2.BackgroundColor3=o4 and q2 or n7
L7=true
A0.reset()
return true
end
do
local u=UDim2.fromOffset
do
local j0="BeeFieldRenderMode61"
local v2=U0(Q1,u(18,6),u(222,30),"Giảm render  ▾")
v2.TextSize=13
local O1=workspace:GetAttribute(j0)
local function A2(Q3)
v2.Text="Render  ·  Mức "..Q3.."  •  Đã khóa"
v2.Active=false
v2.AutoButtonColor=false
end
if O1 then
A2(O1)
else
local k0=Instance.new("Frame",Q1)
a0.renderMenu=k0
k0.Position=u(10,38);k0.Size=u(476,222)
k0.ZIndex=55;k0.BorderSizePixel=0;k0.Active=true;k0.Visible=false
H0(k0);a0.shade(k0,7,1,78)
local m6=C1(k0,14,6,450,25,"Chọn một mức • Chỉ khôi phục khi rời game rồi vào lại",true)
m6.ZIndex=56
local y2={}
local o1
local c4=U0(k0,u(246,176),u(216,34),"Áp dụng")
local Z3=U0(k0,u(14,176),u(218,34),"Đóng")
c4.ZIndex=56;Z3.ZIndex=56
local function Ia(i)
o1=i
for j,b in ipairs(y2) do b.BackgroundColor3=j==i and e0[3] or e0[4] end
c4.Text=i and ("Xác nhận mức "..i) or "Chọn mức trước"
c4.BackgroundColor3=i and e0[3] or e0[5]
end
for i,t in ipairs({"1   •   Nhẹ     |     Tắt bóng và hậu kỳ","2   •   Mạnh     |     Ẩn cảnh vật và hiệu ứng, giữ nhân vật","3   •   Tối đa     |     Tắt dựng hình 3D, giữ giao diện"}) do
local b=U0(k0,u(14,32+46*(i-1)),u(448,40),t)
b.ZIndex=56;b.TextSize=13
y2[i]=b
b.Activated:Connect(function() Ia(i) end)
end
local function og(Q3)
if Q3==3 then
local ok,R2=pcall(function() return N2:Set3dRenderingEnabled(false) end)
return ok and R2~=false
end
local Ja=game:GetService("Lighting")
local function Ka(v)
if v:IsA("PostEffect") then v.Enabled=false end
end
Ja.GlobalShadows=false
for _,v in ipairs(Ja:GetChildren()) do Ka(v) end
Ja.ChildAdded:Connect(Ka)
if Q3==2 then
local function Ed(v)
if v:IsA("BasePart") then
local W0=l0.Character
if not W0 or not v:IsDescendantOf(W0) then v.LocalTransparencyModifier=1 end
elseif v:IsA("ParticleEmitter") or v:IsA("Beam") or v:IsA("Trail") or v:IsA("Light") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("Highlight") then
v.Enabled=false
elseif v:IsA("PostEffect") then Ka(v) end
end
workspace.DescendantAdded:Connect(Ed)
task.spawn(function()
local h4=workspace:GetDescendants()
for i,v in ipairs(h4) do
if v.Parent then pcall(Ed,v) end
if i%300==0 then task.wait() end
end
end)
end
return true
end
v2.Activated:Connect(function()
if workspace:GetAttribute(j0) then return end
a0.themeMenu.Visible=false
Ia(nil)
k0.Visible=not k0.Visible
end)
Z3.Activated:Connect(function() k0.Visible=false end)
c4.Activated:Connect(function()
if not o1 or workspace:GetAttribute(j0) then return end
local Q3=o1
local ok,k2=pcall(og,Q3)
if not ok or not k2 then
m6.Text="Không áp dụng được mức "..Q3..". Hãy chọn mức khác."
Ia(nil)
return
end
workspace:SetAttribute(j0,Q3)
A2(Q3)
k0.Visible=false
end)
end
end
do
local w0=Color3.fromRGB
local T5={{"Navy · Mặc định",table.clone(e0)},
{"Biển sâu",{w0(11,19,43),w0(240,249,249),w0(47,66,92),w0(23,31,58),w0(54,102,118),w0(211,238,237),w0(16,25,50)}},
{"Thạch anh",{w0(41,0,68),w0(253,252,248),w0(116,32,108),w0(68,0,99),w0(146,95,139),w0(250,247,234),w0(53,0,82)}},
{"Ngọc bích",{w0(9,35,40),w0(245,249,245),w0(34,109,82),w0(15,68,67),w0(69,127,107),w0(224,237,226),w0(12,51,52)}},
{"Rượu vang",{w0(44,44,44),w0(254,254,254),w0(85,45,74),w0(105,53,71),w0(179,136,151),w0(252,252,252),w0(72,48,56)}},
{"Đồng cổ",{w0(15,48,64),w0(252,246,243),w0(131,97,91),w0(52,64,80),w0(132,107,104),w0(245,228,220),w0(33,56,72)}},
{"Rừng đêm",{w0(27,33,26),w0(253,251,247),w0(113,142,85),w0(75,98,53),w0(156,164,110),w0(250,244,232),w0(50,64,38)}},
{"Dung nham",{w0(40,9,5),w0(253,239,234),w0(159,15,10),w0(92,10,4),w0(164,39,13),w0(248,208,193),w0(64,9,4)}}}
local La=U0(Q1,u(254,6),u(224,30),"")
local k0=Instance.new("Frame",Q1)
k0.Position=u(10,38)
k0.Size=u(476,222)
k0.ZIndex=50
k0.BorderSizePixel=0
k0.Active=true
k0.Visible=false
H0(k0)
a0.shade(k0,7,1,78)
local Y3={}
function a0.applyTheme(id)
if type(id)~="number" or not T5[id] then id=1 end
k0.Visible=false
if a0.theme==id then return end
local p=T5[id][2]
if a0.theme or id~=1 then
local function n0(o,k)
local j2=o[k]
for i,v in ipairs(e0) do
if j2==v then o[k]=p[i];return end
end
end
for _,o in ipairs(F1:GetDescendants()) do
if o:IsA("GuiObject") then
n0(o,"BackgroundColor3")
if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then n0(o,"TextColor3") end
if o:IsA("TextBox") then n0(o,"PlaceholderColor3") end
if o:IsA("ScrollingFrame") then n0(o,"ScrollBarImageColor3") end
if o:IsA("ImageLabel") or o:IsA("ImageButton") then n0(o,"ImageColor3") end
elseif o:IsA("UIStroke") then n0(o,"Color") end
end
for i,v in ipairs(p) do e0[i]=v end
S3,q2,m7,n7=p[3],p[4],p[3],p[3]
for g,Fd in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[Fd[1]],p[Fd[2]]) end
end
end
a0.theme=id
La.Text="Màu giao diện  ·  "..T5[id][1].."  ▾"
La.TextSize=13
for i,b in ipairs(Y3) do
b.Text=(i==id and "✓  " or "")..T5[i][1]
b.TextColor3=T5[i][2][2]
end
end
for i,q4 in ipairs(T5) do
local k=i-1
local b=U0(k0,u(10+k%2*232,10+math.floor(k/2)*52),u(224,46),"")
Y3[i]=b
b.ZIndex=51
b.TextSize=15
local f3=Instance.new("Frame",k0)
f3.Size=b.Size
f3.Position=b.Position
f3.ZIndex=51
f3.BackgroundColor3=Color3.new(1,1,1)
f3.BorderSizePixel=0
H0(f3)
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",f3)
g.Color=ColorSequence.new(q4[2][1],q4[2][3])
g.Rotation=8
b.Activated:Connect(function() a0.applyTheme(i) end)
end
a0.themeMenu=k0
La.Activated:Connect(function()
if a0.renderMenu then a0.renderMenu.Visible=false end
k0.Visible=not k0.Visible
end)
a0.applyTheme(1)
end
C1(Q1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,qg=a3(Q1,u(435,225),u(40,20),false,function(v) g0.standalone=v end)
ui.set.standalone=qg
local Ma=a6(Q1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
g0.delay=math.clamp(tonumber(v) or g0.delay,0.12,1)
Ma.Text=string.format("%.2f",g0.delay)
end
ui.boxes.delay(g0.delay)
Ma.FocusLost:Connect(function() ui.boxes.delay(Ma.Text) end)
C1(Q1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,Q6=a3(Q1,u(435,77),u(40,20),true,function(on) g0.air=on end)
ui.set.air=Q6
C1(Q1,18,106,400,22,"Speed chỉ ngoài field")
local _,rg=a3(Q1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=rg
local Gd=U0(Q1,u(18,140),u(222,38),"Lưu cấu hình")
Gd.BackgroundColor3=S3
local sg=U0(Q1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local k3=C1(Q1,18,192,466,25,"",true)
C1(Q1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function tg()
local p0=kg()
if p0 and a0.autoFarm then g8() end
k3.Text=lg(p0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function Hd()
local ok,Y4=pcall(tg)
F8=not ok
if not ok then
k3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(Y4))
end
end
Gd.Activated:Connect(function()
local Id=Ga(true)
if Id then F8=false end
k3.Text=Id and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
sg.Activated:Connect(Hd)
Hd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not F8 and not Ga() then k3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(d6.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
d6.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
r7.MouseButton1Click:Connect(function()
Ga()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
local p = workspace:FindFirstChild(U5); if p then p:Destroy() end
F1:Destroy()
end)
U8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(h5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,V5.maxWalkSpeed); h5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
V8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(i5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,V5.maxJumpPower); i5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
Xa.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(g6.Text); if not v then return end
a0.khoangcachpart = math.clamp(v,1,50); g6.Text = tostring(a0.khoangcachpart)
local p = workspace:FindFirstChild(U5)
if p then
local W0 = l0.Character
local q1 = W0 and W0:FindFirstChild("Head")
if q1 then p.CFrame = q1.CFrame * CFrame.new(0,a0.khoangcachpart,0) end
end
end)
do
local L0={}
function a0.refreshLocate()
local Jd={}
local function G8(u0,O0,t5)
if not u0 or not u0:IsA("BasePart") then return end
Jd[u0]=true
we(u0,O0,t5)
end
if L0.vic then
local t5=Color3.fromRGB(255,124,144)
local Kd=f5:FindFirstChild("WaitingThorn")
if Kd then G8(Kd,"Vicious Thorn",t5)
else
for _,h3 in ipairs(u4:GetChildren()) do
if h3:IsA("Model") and h3.Name:lower():find("vicious") then
G8(z7(h3),"Vicious · Lv "..(h3.Name:match("%d+") or "?"),t5)
end
end
end
end
if L0.windy then
G8(p7:FindFirstChild("Windy"),"Windy · Lv "..(xe() or "?"),Color3.fromRGB(103,202,255))
end
if L0.stickers then
local n=0
for _,u0 in ipairs(X5:GetChildren()) do
if u0.Name=="HiddenStickerPart" then
n+=1
G8(u0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for u0 in pairs(a0.markers) do if not Jd[u0] then s5(u0) end end
end
local function Na(r1,j0)
local k3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
r1.Activated:Connect(function()
if a0.minimized then return end
local on=not L0[j0]
L0[j0]=on or nil
t4:Create(r1.Thumb,k3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
t4:Create(r1,k3,{BackgroundColor3=on and e0[3] or e0[5]}):Play()
a0.refreshLocate()
end)
end
Na(Yd,"vic")
Na(Zd,"windy")
Na(ae,"stickers")
task.spawn(function()
while a0.scriptEnabled do
if next(L0) then a0.refreshLocate() end
task.wait(0.6)
end
end)
end
a0.connect(l0.CharacterAdded,function()
task.wait(0.1)
if not a0.scriptEnabled then return end
A0.reset()
a0.syncMovement()
end)
Ya.MouseButton1Click:Connect(function()
if a0.minimized or workspace:FindFirstChild(U5) then return end
local W0 = l0.Character or l0.CharacterAdded:Wait()
local q1 = W0:WaitForChild("Head"); local m0 = W0:WaitForChild("HumanoidRootPart")
local u0 = Instance.new("Part")
u0.Name = U5; u0.Size = Vector3.new(6,0.5,6)
u0.Material = Enum.Material.Neon; u0.Color = Color3.fromRGB(0,255,0)
u0.Anchored = true; u0.CanCollide = true
u0.CFrame = q1.CFrame * CFrame.new(0,a0.khoangcachpart,0)
u0.Parent = workspace
t4:Create(m0, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
CFrame = u0.CFrame * CFrame.new(0,3,0)
}):Play()
end)
s7.MouseButton1Click:Connect(function()
if a0.minimized then return end
local p = workspace:FindFirstChild(U5); if p then p:Destroy() end
end)
end
local ok,W2=pcall(X0)
Oa()
if not ok then
if H8 then H8:Destroy() end
local O3="BeeField ["..R3.."] "..tostring(W2)
warn(O3)
if pg then
local k0=Instance.new("ScreenGui",pg)
k0.DisplayOrder=500
local b=Instance.new("TextButton",k0)
b.Size=UDim2.new(0.8,0,0,90)
b.Position=UDim2.fromScale(0.1,0.12)
b.BackgroundColor3=Color3.fromRGB(75,25,25)
b.TextColor3=Color3.new(1,1,1)
b.TextWrapped=true
b.TextSize=16
b.Text=O3
b.Activated:Connect(function() k0:Destroy() end)
k0.Name="BeeFieldError"
k0:SetAttribute("BeeFieldManaged",true)
k0.ResetOnSpawn=false
end
end
