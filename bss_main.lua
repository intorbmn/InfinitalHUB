local V3,pg,I8="Start"
local B3
local function Na()
if B3 then B3:Destroy() B3=nil end
end
local function g5(m0,c0)
V3=c0
local P0=m0:FindFirstChild(c0) or m0:WaitForChild(c0,15)
if not P0 and pg then
B3=Instance.new("ScreenGui")
B3.Name="BeeFieldLoading"
B3.ResetOnSpawn=false
B3.DisplayOrder=500
local o0=Instance.new("TextLabel",B3)
o0.Size=UDim2.fromOffset(330,36)
o0.Position=UDim2.fromOffset(12,90)
o0.BackgroundColor3=Color3.fromRGB(11,15,26)
o0.TextColor3=Color3.fromRGB(230,237,243)
o0.Text="BeeField • Đang chờ "..c0
B3.Parent=pg
end
if not P0 then P0=m0:WaitForChild(c0,75) end
Na()
if not P0 then error("Thiếu "..c0.." sau 90 giây",0) end
return P0
end
local function n7(m0,c0)
local a1=m0:FindFirstChild(c0)
if a1 then return a1 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function X0()
local Oa    = game:GetService("Players")
local w2        = game:GetService("UserInputService")
local w4 = game:GetService("TweenService")
local N2 = game:GetService("RunService")
local J8 = game:GetService("HttpService")
local A2
pcall(function() A2=game:GetService("VirtualInputManager") end)
local l0=Oa.LocalPlayer
V3="LocalPlayer"
if not l0 then
local C3=os.clock()+60
repeat
task.wait(0.1)
l0=Oa.LocalPlayer
until l0 or os.clock()>=C3
if not l0 then error("LocalPlayer unavailable",0) end
end
pg=g5(l0,"PlayerGui")
local K8=pg:FindFirstChild("BeeFieldError")
if K8 and K8:GetAttribute("BeeFieldManaged")==true then K8:Destroy() end
local W5 = "HeadPlatform_" .. l0.UserId
local X5 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(11,15,26),Color3.fromRGB(230,237,243),Color3.fromRGB(25,89,138),Color3.fromRGB(26,35,50),Color3.fromRGB(46,58,82),Color3.fromRGB(154,164,178),Color3.fromRGB(17,24,39),Color3.fromRGB(123,186,255)}
local W3  = e0[3]
local p2 = e0[4]
local o7 = e0[3]
local p7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local X3 = {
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
local Y5, q7 = {}, {}
local k1={byId={},extra={}}
function k1.texture(L1)
if type(L1)~="string" then return nil end
local n=L1:match("[?&]id=(%d+)") or L1:match("^rbxassetid://(%d+)$") or L1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function k1.insert(L1,c0,X1,D3)
local id=k1.texture(L1)
if not id then return end
if k1.byId[id] then return k1.byId[id] end
if D3 and #X3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=X1==true,emoji=""}
table.insert(X3,t)
k1.byId[id]=t
if D3 then k1.extra[id]=t.name end
Y5[id]=t.priority or nil
if not D3 then q7[id]=t.name end
if k1.draw then k1.draw(t,#X3) end
return t
end
function k1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local L8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not L8 or not L8:IsA("Decal") then return end
local id=k1.texture(L8.Texture)
if not id or k1.byId[id] then return end
local z1=x:GetAttribute("TokenType")
if type(z1)~="string" or #z1>32 or z1=="" then z1=nil end
k1.insert(id,z1,false,true)
end
for _, t in ipairs(X3) do
if t.priority then
Y5[t.id] = true
end
q7[t.id] = t.emoji .. " " .. t.name
end
local b1 = {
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
local M8 = g5(workspace,"Collectibles")
local Pa = g5(workspace,"Particles")
local r7 = n7(workspace,"NPCBees")
local Z5 = n7(workspace,"HiddenStickers")
local h5 = n7(Pa,"WTs")
local x4 = n7(workspace,"Monsters")
local s7 = g5(l0,"CoreStats")
local y4 = g5(s7,"Pollen")
local a6 = g5(s7,"Capacity")
V3="UI"
do
local b3=workspace:FindFirstChild("FlowerZones")
if b3 then
for c0,p0 in pairs(b1) do
local q2=b3:FindFirstChild(c0)
if q2 and q2:IsA("BasePart") then
p0.zone=q2
p0.pos=q2.Position
end
end
end
end
local function Y1(d0, f0)
if not f0 then return false end
if f0.zone and f0.zone.Parent then
local q2=f0.zone
local p=q2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=q2.Size.X/2 and math.abs(p.Z)<=q2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-f0.pos.Y)>=15 then return false end
local Nd = math.abs(d0.X - f0.pos.X)
local Od = math.abs(d0.Z - f0.pos.Z)
return Nd <= f0.sizeX / 2 and Od <= f0.sizeZ / 2
end
local function i5(s0)
local d0 = s0.Position
for c0, p0 in pairs(b1) do
if Y1(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function Sa(s0)
local n, _ = i5(s0)
return n
end
function a0.formatAmount(n)
if not n then return "—" end
for _,b6 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return b6=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,b6) end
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
local function G0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function c3(j1, d0, A1, Pd, Ta)
local z4 = Instance.new("Frame")
z4.Size = A1
z4.Position = d0
z4.BackgroundTransparency = 1
z4.Parent = j1
local l1 = Instance.new("Frame")
l1.Size = UDim2.new(1, 0, 1, 0)
l1.BackgroundColor3 = e0[5]
l1.BorderSizePixel = 0
l1.Parent = z4
G0(l1, 999)
local Z1 = Instance.new("Frame")
Z1.Size = UDim2.new(1, -4, 1, -4)
Z1.BackgroundColor3 = e0[2]
Z1.BorderSizePixel = 0
Z1.AnchorPoint = Vector2.new(0, 0.5)
Z1.Parent = l1
G0(Z1, 999)
local O8 = Instance.new("UIAspectRatioConstraint", Z1)
O8.AspectRatio = 1
O8.AspectType = Enum.AspectType.ScaleWithParentSize
O8.DominantAxis = Enum.DominantAxis.Height
local E0 = Pd or false
local function Qd(on)
local Rd = l1.AbsoluteSize.X
local Sd  = l1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, Rd - Sd - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function P8(on, Td)
E0 = on
local Ua  = Qd(on)
local Va = on and e0[8] or e0[5]
Z1.BackgroundColor3=on and e0[1] or e0[2]
if Td then
local m3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
w4:Create(Z1,  m3, {Position = Ua}):Play()
w4:Create(l1, m3, {BackgroundColor3 = Va}):Play()
else
Z1.Position = Ua
l1.BackgroundColor3 = Va
end
if Ta then Ta(E0) end
end
local U0 = Instance.new("TextButton")
U0.Size = UDim2.new(1, 0, 1, 0)
U0.BackgroundTransparency = 1
U0.Text = ""
U0.Parent = z4
U0.MouseButton1Click:Connect(function()
P8(not E0, true)
end)
task.defer(function()
P8(E0, false)
end)
return z4, function(Ud) P8(Ud, true) end
end
local function V0(j1, d0, A1, H0)
local b = Instance.new("TextButton", j1)
b.Position, b.Size, b.Text = d0, A1, H0
N8(b); return b
end
local function c6(j1, d0, A1, ph)
local b = Instance.new("TextBox", j1)
b.Position, b.Size = d0, A1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
N8(b); return b
end
local function d6(j1, d0, A1, H0)
local l = Instance.new("TextLabel", j1)
l.Position, l.Size, l.Text = d0, A1, H0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
N8(l); return l
end
local function Q8(j1, Vd)
local u=UDim2.fromOffset
local N1=Instance.new("Frame",j1)
N1.Size=u(218,76)
N1.BackgroundColor3=e0[7]
N1.BorderSizePixel=0
G0(N1,10)
local f6=e0[8]
local function o0(x,y,w,h,Q0,A1,n3)
local l=Instance.new("TextLabel",N1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=Q0;l.TextColor3=n3;l.TextSize=A1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
o0(13,6,130,28,Vd,15,f6)
local r0=o0(142,10,64,21,"",11,e0[2])
r0.TextXAlignment=Enum.TextXAlignment.Center
r0.BackgroundTransparency=0
G0(r0,7)
o0(13,38,90,28,"Locate",13,e0[6])
local l1=Instance.new("TextButton",N1)
l1.Size=u(48,24);l1.Position=u(158,40)
l1.Text="";l1.AutoButtonColor=false;l1.BackgroundColor3=e0[5]
G0(l1,12)
local Z1=Instance.new("Frame",l1)
Z1.Name="Thumb";Z1.Size=u(18,18);Z1.Position=u(3,3)
Z1.BackgroundColor3=e0[2];Z1.BorderSizePixel=0
G0(Z1,9)
return N1,r0,l1
end
local F1 = Instance.new("ScreenGui", pg)
I8=F1
F1.Name = "PlayerControlUI"; F1.ResetOnSpawn = false
do
local R8,j5={},{}
a0.markers=j5
function a0.connect(Wd,Xd)
table.insert(R8,Wd:Connect(Xd))
end
local function Yd()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(R8) do c:Disconnect() end
table.clear(R8)
for _,A4 in pairs(j5) do
A4.ind:Destroy()
end
table.clear(j5)
end
F1.Destroying:Connect(Yd)
F1:SetAttribute("BeeFieldManaged",true)
for _,i2 in ipairs(F1.Parent:GetChildren()) do
if i2~=F1 and i2.Name==F1.Name and i2:GetAttribute("BeeFieldManaged")==true then i2:Destroy() end
end
end
local E3 = Instance.new("Frame", F1)
E3.Size = UDim2.fromOffset(500,35)
E3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,Zd)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=Zd
a0.gradients[g]={a,b}
end
E3.BorderSizePixel=0
function a0.rim(f,ae)
local L0=Instance.new("UIStroke",f)
L0.Color=e0[8]
L0.Thickness=1
L0.Transparency=ae
return L0
end
function a0.trim(f,Wa)
a0.rim(f,0.55)
for _,B2 in ipairs({0,1}) do
for _,O2 in ipairs({6,17}) do
local k5=Instance.new("Frame",f)
k5.AnchorPoint=Vector2.new(B2,Wa)
k5.Position=UDim2.fromScale(B2,Wa)
k5.Size=UDim2.fromOffset(O2==6 and 2 or O2,O2==6 and O2 or 2)
k5.BackgroundColor3=e0[8]
k5.BorderSizePixel=0
k5.ZIndex=6
end
end
end
a0.shade(E3,1,3,8)
a0.trim(E3,0)
local Q0 = Instance.new("TextLabel", E3)
Q0.Size = UDim2.new(1,0,0,35); Q0.Position = UDim2.new(0,0,0,0)
Q0.BackgroundTransparency=1
Q0.Text = "   fnnguyen's Script - Bee Swarm Simulator  ·  v65"
Q0.TextColor3 = e0[8]; Q0.Font = Enum.Font.GothamBold
Q0.TextSize = 16; Q0.TextTransparency = 0
Q0.TextXAlignment = Enum.TextXAlignment.Left
local t7 = V0(Q0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
t7.BackgroundColor3 = e0[1]; t7.Font = Enum.Font.GothamBold; t7.TextColor3=Color3.fromRGB(255,141,151)
local g6 = V0(Q0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
g6.BackgroundColor3 = e0[1]; g6.Font = Enum.Font.GothamBold; g6.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",E3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local h6 = Instance.new("Frame", a0.body)
h6.Size = UDim2.new(1,0,0,30); h6.Position = UDim2.fromOffset(0,0)
h6.BackgroundColor3 = e0[7]; h6.BorderSizePixel = 0
local d3 = Instance.new("Frame", a0.body)
d3.Size = UDim2.new(1,0,0,270); d3.Position = UDim2.fromOffset(0,30)
d3.BackgroundColor3 = e0[1]; d3.BorderSizePixel = 0
a0.shade(d3,7,1,78)
a0.trim(d3,1)
local a2 = Instance.new("Frame", d3)
a2.Size=UDim2.fromScale(1,1);a2.BackgroundTransparency=1;a2.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
local A0=Instance.new("Frame",a2)
A0.Size=u(246,v[2]);A0.Position=u(12,v[1])
A0.BorderSizePixel=0;A0.BackgroundColor3=e0[7]
G0(A0,10);a0.rim(A0,0.76)
local Q0=d6(A0,u(12,6),u(214,23),v[3])
Q0.BackgroundTransparency=1;Q0.TextXAlignment=Enum.TextXAlignment.Left
Q0.TextColor3=e0[2];Q0.TextSize=14
end
end
local Y3 = Instance.new("Frame", a2)
Y3.Name = "BeeContainer"
Y3.Position=UDim2.fromOffset(270,12);Y3.Size=UDim2.fromOffset(218,246)
Y3.BackgroundTransparency = 1
local S8 = Instance.new("UIListLayout", Y3)
S8.Padding=UDim.new(0,9);S8.HorizontalAlignment=Enum.HorizontalAlignment.Center
S8.SortOrder = Enum.SortOrder.LayoutOrder
local l5  = c6(a2, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local T8  = V0(a2, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local m5  = c6(a2, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local U8  = V0(a2, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local R0,n5,Y0,O1={},{},{},nil
local function F3(i0)
if Y0[i0]~=nil and R0.Parent and R0[i0]==Y0[i0] then
R0[i0]=n5[i0]
end
if i0=="JumpPower" and O1~=nil then
if R0.Parent and R0.UseJumpPower then R0.UseJumpPower=O1 end
O1=nil
end
Y0[i0],n5[i0]=nil,nil
end
function a0.releaseMovement()
F3("WalkSpeed")
F3("JumpPower")
end
local function Xa(i0,P2,E0,B4)
if not P2 then F3(i0);return end
if i0=="JumpPower" then
if O1==nil then O1=R0.UseJumpPower end
if not R0.UseJumpPower then R0.UseJumpPower=true end
end
local V8=R0[i0]
if V8~=Y0[i0] then n5[i0]=V8;Y0[i0]=nil end
if B4 or V8<E0 then
R0[i0]=E0
Y0[i0]=R0[i0]
end
end
function a0.syncMovement(B4)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=l0.Character and l0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=R0 then
a0.releaseMovement()
R0=h
end
local P2=a0.speedOn
if P2 and a0.outsideOnly then
local m0=l0.Character:FindFirstChild("HumanoidRootPart")
P2=m0~=nil and i5(m0)==nil
end
Xa("WalkSpeed",P2,a0.walkSpeed,B4=="WalkSpeed")
Xa("JumpPower",a0.jumpOn,a0.jumpPower,B4=="JumpPower")
end
local u=UDim2.fromOffset
local function Z0(y,o0,r1,U0,i0)
local l=d6(a2,u(22,y),u(53,35),o0)
l.BackgroundTransparency=1;l.TextSize=13
r1.Position=u(77,y);r1.Size=u(70,35)
U0.Position=u(151,y);U0.Size=u(48,35)
local _,G3=c3(a2,u(205,y+7),u(40,20),true,function(on)
a0[i0]=on
a0.syncMovement()
end)
return G3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=Z0(46,"Speed",l5,T8,"speedOn")
a0.setJump=Z0(88,"Jump",m5,U8,"jumpOn")
l5.Text=tostring(a0.walkSpeed)
m5.Text=tostring(a0.jumpPower)
end
d6(a2,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local i6=c6(a2,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
i6.Text=tostring(a0.khoangcachpart)
local Ya=V0(a2,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local Za=V0(a2,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local u7=V0(a2,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({l5,m5,i6,T8,U8,Ya,Za,u7}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
u7.BackgroundColor3=e0[1];u7.TextColor3=Color3.fromRGB(255,141,151)
local _, j6,    be     = Q8(Y3, "Vicious Bee")
local _, W8,  ce   = Q8(Y3, "Windy Bee")
local _, v7,   de = Q8(Y3, "Sticker")
local Q2 = Instance.new("Frame", d3)
Q2.Size = UDim2.new(1,0,1,0); Q2.BackgroundTransparency = 1; Q2.Visible = false
local H3 = Instance.new("Frame", Q2)
H3.Position = UDim2.fromOffset(253,10); H3.Size = UDim2.fromOffset(115,40)
H3.BackgroundColor3 = e0[7]; H3.BorderSizePixel = 0
H3.BackgroundTransparency = 0.3; G0(H3)
local Z3 = Instance.new("TextLabel", H3)
Z3.Position = UDim2.fromOffset(5,0); Z3.Size = UDim2.fromOffset(63,40)
Z3.BackgroundTransparency = 1; Z3.Text = "Auto Farm"
Z3.TextColor3 = e0[2]; Z3.Font = Enum.Font.GothamBold
Z3.TextSize = 11; Z3.TextXAlignment = Enum.TextXAlignment.Left
local r2 = Instance.new("TextLabel", H3)
r2.Position = UDim2.fromOffset(69,7); r2.Size = UDim2.fromOffset(41,26)
r2.Text = "False"; r2.TextColor3 = e0[2]
r2.Font = Enum.Font.GothamBold; r2.TextSize = 11
r2.BackgroundColor3 = e0[1]; r2.BorderSizePixel = 0
G0(r2)
local a4 = V0(Q2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
a4.BackgroundColor3 = e0[4]
local y0 = Instance.new("TextLabel", Q2)
y0.Position = UDim2.new(0,253,0,100); y0.Size = UDim2.new(0.514,-20,0,25)
y0.BackgroundColor3 = e0[7]; y0.Text = "Mục tiêu: --"
y0.TextColor3 = e0[2]; y0.Font = Enum.Font.Gotham; y0.TextSize = 12
G0(y0)
local k6 = Instance.new("Frame", Q2)
k6.Size = UDim2.new(0.486,0,1,0); k6.BackgroundTransparency = 1
local l6 = Instance.new("Frame", k6)
l6.Size = UDim2.new(1,0,0,30); l6.Position = UDim2.new(0,10,0,10)
l6.BackgroundTransparency = 1
local C2 = Instance.new("TextButton", l6)
C2.Size = UDim2.new(0.5,-5,1,0); C2.Position = UDim2.new(0,0,0,0)
C2.BackgroundColor3 = o7; C2.BorderSizePixel = 0
C2.Text = "Token"; C2.Font = Enum.Font.GothamBold
C2.TextSize = 13; C2.TextColor3 = e0[2]
G0(C2, 6)
local D2 = Instance.new("TextButton", l6)
D2.Size = UDim2.new(0.5,-5,1,0); D2.Position = UDim2.new(0.5,5,0,0)
D2.BackgroundColor3 = p2; D2.BorderSizePixel = 0
D2.Text = "Field"; D2.Font = Enum.Font.GothamBold
D2.TextSize = 13; D2.TextColor3 = e0[2]
G0(D2, 6)
local s2 = Instance.new("ScrollingFrame", k6)
s2.Size = UDim2.new(1,-20,0,210); s2.Position = UDim2.new(0,10,0,50)
s2.BackgroundColor3 = e0[1]; s2.BorderSizePixel = 0
s2.ScrollBarThickness = 6; s2.CanvasSize = UDim2.new(0,0,0,0)
G0(s2)
local o5 = Instance.new("UIGridLayout", s2)
o5.CellSize = UDim2.new(0,210,0,26)
o5.CellPadding = UDim2.new(0,4,0,4)
o5.HorizontalAlignment = Enum.HorizontalAlignment.Left
o5.SortOrder = Enum.SortOrder.LayoutOrder
local ab = Instance.new("UIPadding", s2)
ab.PaddingLeft = UDim.new(0,5); ab.PaddingTop = UDim.new(0,4)
local t2 = Instance.new("ScrollingFrame", k6)
t2.Size = UDim2.new(1,-20,0,210); t2.Position = UDim2.new(0,10,0,50)
t2.BackgroundColor3 = e0[1]; t2.BorderSizePixel = 0
t2.ScrollBarThickness = 6; t2.CanvasSize = UDim2.new(0,0,0,0)
t2.Visible = false
G0(t2)
local p5 = Instance.new("UIGridLayout", t2)
p5.CellSize = UDim2.new(0,210,0,32)
p5.CellPadding = UDim2.new(0,4,0,4)
p5.HorizontalAlignment = Enum.HorizontalAlignment.Left
p5.SortOrder = Enum.SortOrder.LayoutOrder
local bb = Instance.new("UIPadding", t2)
bb.PaddingLeft = UDim.new(0,5); bb.PaddingTop = UDim.new(0,4)
function k1.draw(t,i)
local U0 = Instance.new("TextButton", s2)
U0.BackgroundColor3 = t.priority and W3 or p2
U0.BorderSizePixel = 0
U0.Text = t.name
U0.Font = Enum.Font.Gotham
U0.TextSize = 11
U0.TextColor3 = e0[2]
U0.TextXAlignment = Enum.TextXAlignment.Left
U0.LayoutOrder = i
G0(U0, 4)
local cb = Instance.new("UIPadding", U0)
cb.PaddingLeft = UDim.new(0,29)
cb.PaddingRight = UDim.new(0,4)
U0.TextTruncate = Enum.TextTruncate.AtEnd
local c1 = Instance.new("ImageLabel")
c1.Name = "TokenIcon"
c1.BackgroundTransparency = 1
c1.AnchorPoint = Vector2.new(0,0.5)
c1.Position = UDim2.new(0,-25,0.5,0)
c1.Size = UDim2.fromOffset(21,21)
c1.ScaleType = Enum.ScaleType.Fit
c1.Active = false
c1.Image = t.id
c1.Parent = U0
U0.MouseButton1Click:Connect(function()
t.priority = not t.priority
Y5[t.id] = t.priority or nil
U0.BackgroundColor3 = t.priority and W3 or p2
end)
end
for i,t in ipairs(X3) do k1.byId[t.id]=t;k1.draw(t,i) end
do
local c=M8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(k1.observe,x.Parent)
elseif x.Name=="C" then task.defer(k1.observe,x) end
end)
F1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(M8:GetChildren()) do k1.observe(x) end
end
o5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
s2.CanvasSize = UDim2.new(0,0,0, o5.AbsoluteContentSize.Y + 10)
end)
local ee = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local w7 = {}
local function fe(c0)
for _, n in ipairs(M1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(ee) do
local fb = Instance.new("TextButton", t2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = p2
fb.LayoutOrder = i
G0(fb, 4)
local ge = Instance.new("UIPadding", fb)
ge.PaddingLeft = UDim.new(0,33)
w7[n] = fb
fb.MouseButton1Click:Connect(function()
if fe(n) then
table.clear(M1)
fb.BackgroundColor3 = p2
else
table.clear(M1)
table.insert(M1, n)
for c0, U0 in pairs(w7) do
U0.BackgroundColor3 = c0 == n and p7 or p2
end
end
end)
end
do
local he={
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
local db={}
local b3=workspace:FindFirstChild("FlowerZones")
for c0,U0 in pairs(w7) do
local c1=Instance.new("ImageLabel")
c1.Name="FieldIcon"
c1.BackgroundTransparency=1
c1.AnchorPoint=Vector2.new(0,0.5)
c1.Position=UDim2.new(0,-29,0.5,0)
c1.Size=UDim2.fromOffset(24,24)
c1.ScaleType=Enum.ScaleType.Fit
c1.Active=false
c1.Image=he[c0] or ""
c1.Parent=U0
db[c0]=c1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function eb(I3,c1)
if not I3 then return false end
local f3=I3:FindFirstChild("FieldIcon") or I3:FindFirstChild("Icon") or I3
local L1
if f3:IsA("ImageLabel") or f3:IsA("ImageButton") then L1=f3.Image
elseif f3:IsA("Decal") then L1=f3.Texture
elseif f3:IsA("StringValue") then L1=f3.Value end
local id=L1 and k1.texture(L1)
if not id then return false end
c1.Image=id
if f3:IsA("ImageLabel") or f3:IsA("ImageButton") then
c1.ImageRectOffset=f3.ImageRectOffset
c1.ImageRectSize=f3.ImageRectSize
end
return true
end
local ie=game:GetService("ReplicatedStorage")
local gb={}
for _,m0 in ipairs({ie,l0.PlayerGui}) do
local a1=m0:FindFirstChild("FieldIcons",true)
if a1 then table.insert(gb,a1) end
end
for c0,c1 in pairs(db) do
if eb(b3 and b3:FindFirstChild(c0),c1) then continue end
for _,a1 in ipairs(gb) do
if a1 and eb(a1:FindFirstChild(c0),c1) then break end
end
end
end)
end
p5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
t2.CanvasSize = UDim2.new(0,0,0, p5.AbsoluteContentSize.Y + 10)
end)
C2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
s2.Visible = true; t2.Visible = false
C2.BackgroundColor3 = o7
D2.BackgroundColor3 = p2
end)
D2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
s2.Visible = false; t2.Visible = true
C2.BackgroundColor3 = p2
D2.BackgroundColor3 = p7
end)
local E2=Instance.new("ScrollingFrame",d3)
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
local function B1(j1,x,y,w,h,o3,f6)
local l=d6(j1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),o3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=f6 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=f6 and 12 or 13
l.TextColor3=f6 and e0[8] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function Z0(x,y,i0,c0)
local A0=Instance.new("Frame",F2)
A0.Position=u(x,y); A0.Size=u(230,36); A0.BorderSizePixel=0
A0.BackgroundTransparency=1;A0.BackgroundColor3=p2; G0(A0,7)
B1(A0,10,0,i0=="petal" and 88 or 165,36,c0)
if i0=="petal" then
local q5=V0(A0,u(100,6),u(68,24),"config")
q5.TextSize=12
G0(q5,5)
ui.petalConfig=q5
end
if i0 then
local _,G3=c3(A0,u(178,8),u(40,20),false,function(v) g0[i0]=v end)
ui.set[i0]=G3
end
end
Z0(12,7,"petal","Nhặt Petal")
B1(F2,36,42,152,20,"↳ Đào cây Petal")
local _,je=c3(F2,u(193,44),u(34,17),false,function(v) g0.digBloom=v end)
ui.set.digBloom=je
Z0(12,70,"precise","Precise Bee")
B1(F2,36,99,148,20,"↳ Chỉ ô cuối")
local _,ke=c3(F2,u(193,101),u(34,17),false,function(v) g0.preciseLast=v end)
ui.set.preciseLast=ke
Z0(12,118,"bubble","Chạm Bubble")
Z0(256,7,"mobs","Giữ khoảng cách quái")
Z0(256,49,"red","Né vùng đỏ")
Z0(256,91,nil,"")
Z0(12,160,nil,"Auto Sprinkler")
local function hb(i0,x,y,c0,lo,hi)
B1(F2,x+10,y,155,36,c0)
local r1=c6(F2,u(x+160,y+4),u(60,28),"")
r1.BackgroundColor3=e0[4]
local function m6(E0)
local n=tonumber(E0)
if n and n==n then g0[i0]=math.clamp(n,lo,hi) end
r1.Text=tostring(g0[i0])
end
ui.boxes[i0]=m6
m6(g0[i0])
r1.FocusLost:Connect(function() m6(r1.Text) end)
end
hb("gap",256,91,"Cách quái (stud)",6,36)
hb("radius",256,133,"Tầm nhặt (stud)",12,150)
Z0(256,172,"balloon","Nộp cả Balloon")
ui.live=B1(F2,16,229,264,17,"Chờ Auto Farm",true)
local x7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local le,me,n6=c:ToHSV()
local b4=le*360
if n6<=0.22 then return 11 end
if me<0.16 then return n6>=0.72 and 1 or 10 end
if b4<15 or b4>=345 then return 2 end
if b4<43 then return 3 end
if b4<72 then return 4 end
if b4<158 then return 5 end
if b4<195 then return 6 end
if b4<253 then return 7 end
if b4<292 then return 8 end
return 9
end
local k0=Instance.new("Frame",F2)
k0.Size=UDim2.fromScale(1,1)
k0.BackgroundColor3=e0[1]
k0.BorderSizePixel=0
k0.Active=true
k0.ZIndex=30
k0.Visible=false
local X8={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local J3={}
local O1=V0(k0,u(16,12),u(320,32),"")
local g3=V0(k0,u(346,12),u(136,32),"Xong")
local o6=B1(k0,16,184,468,28,"")
local r5=B1(k0,16,219,468,32,"",true)
r5.TextWrapped=true
O1.ZIndex=31;g3.ZIndex=31;o6.ZIndex=31;r5.ZIndex=31
local s5=V0(k0,u(0,46),UDim2.new(1,0,1,-46),"")
s5.BackgroundTransparency=1
s5.AutoButtonColor=false
s5.ZIndex=32
s5.Visible=false
local p3=Instance.new("Frame",k0)
p3.Position=u(16,47)
p3.Size=u(320,110)
p3.BackgroundColor3=e0[4]
p3.BorderSizePixel=0
p3.ZIndex=33
p3.Visible=false
G0(p3,6)
local x2={}
local function p6(u2)
p3.Visible=u2
s5.Visible=u2
O1.Text="Chế độ: "..X8[g0.petalMode]..(u2 and "  ▲" or "  ▼")
for i,Z0 in ipairs(x2) do
local C4=i==g0.petalMode
Z0.Text=(C4 and "   ✓   " or "         ")..X8[i]
Z0.BackgroundColor3=C4 and W3 or p2
end
end
local function K3()
local W0={}
for i,b in ipairs(J3) do
local on=g0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..x7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(W0,x7[i][1]) end
end
p6(false)
o6.Text=g0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or g0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
r5.Text=#W0>0 and table.concat(W0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(p0)
g0.petalMode=(p0.petalMode==2 or p0.petalMode==3) and p0.petalMode or 1
g0.petalColors={}
if type(p0.petalColors)=="table" then
for i=1,#x7 do
local i0=tostring(i)
if p0.petalColors[i0]==true then g0.petalColors[i0]=true end
end
end
K3()
end
for i,c in ipairs(x7) do
local b=V0(k0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
J3[i]=b
b.Activated:Connect(function()
local k=tostring(i)
g0.petalColors[k]=not g0.petalColors[k] or nil
K3()
end)
end
for i,o0 in ipairs(X8) do
local Z0=V0(p3,u(4,4+(i-1)*35),u(312,32),o0)
Z0.ZIndex=34
Z0.TextXAlignment=Enum.TextXAlignment.Left
G0(Z0,4)
x2[i]=Z0
Z0.Activated:Connect(function()
g0.petalMode=i
K3()
end)
end
O1.Activated:Connect(function() p6(not p3.Visible) end)
s5.Activated:Connect(function() p6(false) end)
ui.petalConfig.Activated:Connect(function() p6(false);k0.Visible=true end)
g3.Activated:Connect(function() p6(false);k0.Visible=false end)
ui.setPetalFilter({})
end
local y7 = false
local D4             = {}
local t5         = {}
local E4        = {}
local ne   = 3
local oe = 8
local _, pe = c3(
F2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(n6)
y7 = n6
if n6 then
table.clear(t5)
table.clear(E4)
end
end
)
do
local qe = "Petal Wand"
local L3=Instance.new("Frame",Q2)
L3.Position=UDim2.new(1,-125,0,10)
L3.Size=UDim2.fromOffset(115,40)
L3.BackgroundColor3=H3.BackgroundColor3
L3.BackgroundTransparency=0.3
L3.BorderSizePixel=0
G0(L3)
local F4=Instance.new("TextLabel",L3)
F4.BackgroundTransparency=1
F4.Size=UDim2.fromOffset(62,22)
F4.Position=UDim2.fromOffset(5,1)
F4.Text="Auto Dig"
F4.Font=Enum.Font.GothamBold
F4.TextSize=12
F4.TextColor3=e0[2]
local o0 = Instance.new("TextLabel", L3)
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
local q6, F3
local function r6()
local up = F3
if not up then return true end
local ok = pcall(up)
if ok then F3 = nil end
return ok
end
local function j0()
local i2 = q6
q6 = nil
if i2 and i2 ~= coroutine.running() then pcall(task.cancel, i2) end
if not r6() then warn("Auto Dig: không nhả được input") end
if o0.Parent then r0("Tắt") end
end
local s6
local function q3(q2, re)
local v2 = q2.CFrame:PointToObjectSpace(re)
local z7 = q2.Size * 0.5
return math.abs(v2.X) <= z7.X and math.abs(v2.Z) <= z7.Z
and v2.Y >= -z7.Y - 3 and v2.Y <= z7.Y + 12
end
local function se(M0)
local m0 = M0:FindFirstChild("HumanoidRootPart")
local b3 = workspace:FindFirstChild("FlowerZones")
if not m0 or not b3 then r0("Chờ vùng hoa") return false end
local d0 = m0.Position
if s6 and s6.Parent == b3 and q3(s6, d0) then return true end
s6 = nil
for _, q2 in ipairs(b3:GetChildren()) do
if q2:IsA("BasePart") and q3(q2, d0) then
s6 = q2
return true
end
end
r0("Ngoài ruộng")
return false
end
local function ib()
if not r6() then error("Input release failed") end
if a0.usingStation then r0("Tạm dừng");return end
local M0 = l0.Character
local J0 = M0 and M0:FindFirstChildOfClass("Humanoid")
if not J0 or J0.Health <= 0 then r0("Chờ hồi sinh") return end
if not se(M0) then return end
if w2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or w2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
r0("Tạm dừng")
return
end
local G4 = M0:FindFirstChild(qe)
if not G4 then r0("Chờ gậy") return end
local jb = M0:FindFirstChildOfClass("Tool")
if jb and jb ~= G4 then r0("Tool khác") return end
if G4:IsA("Tool") then
if not G4.Enabled then r0("Chờ Tool") return end
r0("Tool")
F3 = function() G4:Deactivate() end
G4:Activate()
elseif G4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then r0("Tạm dừng") return end
local d0 = w2:GetMouseLocation()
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
F3 = mouse1release
mouse1press()
elseif click then
click()
return
else
F3 = function() A2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
A2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
end
else
r0("Sai loại gậy")
return
end
task.wait(0.05)
if not r6() then error("Input release failed") end
end
local Y8,kb=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or Y8 or b0<kb then return end
Y8=true
kb=b0+math.max(0.15,g0.delay)
task.spawn(function()
local ok=pcall(ib)
if not ok then r6() end
Y8=false
if not a0.digEnabled and a0.scriptEnabled then r0("Tắt") end
end)
end
local function te(P2)
a0.digEnabled=P2
j0()
if not P2 or not a0.scriptEnabled then return end
r0("Chuẩn bị")
q6 = task.defer(function()
task.wait(0.4)
while q6 == coroutine.running() and a0.scriptEnabled and F1.Parent do
local H4 = os.clock()
local ok = pcall(ib)
if not ok then
r6()
r0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, g0.delay - (os.clock() - H4)))
end
end
if q6 == coroutine.running() then j0() end
end)
end
r0("Tắt")
a0.stopDig = j0
F1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
j0()
end)
local _,ue=c3(L3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, te)
ui.dig=ue
do
local u=UDim2.fromOffset
local P1=Instance.new("Frame",E2)
P1.Size=u(500,262)
P1.Position=u(500,0)
P1.BackgroundTransparency=1
local function t6(j1,x,y,w,Q0,to)
local b=V0(j1,u(x,y),u(w,24),Q0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
G0(b,5)
b.Activated:Connect(function()
w4:Create(E2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
t6(F2,286,234,198,"Booster & Dispenser  ›",500)
t6(P1,14,234,92,"‹  Misc",0)
local lb={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function Z8(j1,x,y,i0)
local _,G3=c3(j1,u(x,y),u(36,18),false,function(on)
g0[i0]=on
if not on and i0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[i0]=G3
end
local function b2(y,Q0,i0,d1,Y0,mb)
local A0=Instance.new("Frame",P1)
A0.Size=u(468,36);A0.Position=u(14,y)
A0.BackgroundColor3=e0[7]
A0.BorderSizePixel=0;G0(A0,6);a0.rim(A0,0.76)
B1(A0,10,0,122,36,Q0,true)
local r5=B1(A0,138,0,184,36,"")
r5.TextSize=11
local q5=V0(A0,u(328,6),u(76,24),"config")
G0(q5,5)
Z8(A0,420,9,i0)
local k0=Instance.new("Frame",P1)
k0.Size=u(500,260);k0.BackgroundColor3=e0[1]
k0.Active=true;k0.BorderSizePixel=0;k0.Visible=false
B1(k0,15,7,310,26,Q0.."  /  Chọn máy",true)
local g3=V0(k0,u(395,7),u(88,26),"Xong")
G0(g3,4)
q5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=k0;k0.Visible=true
end)
g3.Activated:Connect(function() k0.Visible=false end)
for i=d1,Y0 do
local s=lb[i]
local x=(i-d1)<5 and 12 or 260
local a9=40+((i-d1)%5)*35
local k="auto:"..s[1]
B1(k0,x,a9,115,26,s[2]).TextSize=12
local A7=B1(k0,x+113,a9,81,26,"Chưa rõ")
A7.TextSize=11
Z8(k0,x+194,a9+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=A7,booster=mb,master=i0}
end
if mb then
B1(k0,260,40,195,26,"Farm field được buff",true)
Z8(k0,454,44,"followBoost")
local nb=B1(k0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
nb.TextWrapped=true;nb.TextSize=12
end
for j,o0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=V0(k0,u(14+(j-1)*126,222),u(118,28),o0)
G0(b,4)
b.Activated:Connect(function()
for i=d1,Y0 do ui.set[ui.stations[i].key](j==1) end
end)
end
k0.ZIndex=40
for _,x in ipairs(k0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,u5=0,0
for i=d1,Y0 do
local e=ui.stations[i]
if g0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then u5+=1 end
end
end
r5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,Y0-d1+1,u5)
end
end
local ve=b2(44,"Auto Booster","autoBooster",1,3,true)
local we=b2(86,"Auto Dispenser","autoDispenser",4,#lb,false)
function ui.stationCounts() ve();we() end
ui.stationCounts()
ui.once=V0(P1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=W3;G0(ui.once,5)
ui.stationInfo=B1(P1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local Q1 = Instance.new("Frame", d3)
Q1.Size = UDim2.new(1,0,1,0); Q1.BackgroundTransparency = 1; Q1.Visible = false
a0.statsPage=Instance.new("Frame",d3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local xe={main=a2,farm=Q2,stats=a0.statsPage,misc=E2,setting=Q1}
local J3,j5={},{}
local function ob(c0)
a0.activeTab=c0
for i0,P1 in pairs(xe) do
P1.Visible=i0==c0
J3[i0].BackgroundColor3=i0==c0 and e0[3] or e0[7]
J3[i0].TextColor3=i0==c0 and e0[2] or e0[6]
j5[i0].Visible=i0==c0
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local i0=c0:lower()
local b=V0(h6,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
J3[i0]=b
local r3=Instance.new("Frame",b)
r3.Size=UDim2.new(1,-12,0,2)
r3.Position=UDim2.new(0,6,1,-2)
r3.BorderSizePixel=0
r3.BackgroundColor3=e0[8]
j5[i0]=r3
b.MouseButton1Click:Connect(function() ob(i0) end)
end
ob("main")
end
local b9, pb, u6
Q0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
b9 = true; pb = i.Position; u6 = E3.Position
end
end)
Q0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then b9 = false end
end)
a0.connect(w2.InputChanged,function(i)
if b9 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - pb
E3.Position = UDim2.new(u6.X.Scale, u6.X.Offset+d.X, u6.Y.Scale, u6.Y.Offset+d.Y)
end
end)
local function M3(qb, rb)
qb.Text=rb and "Có mặt" or "Vắng"
qb.BackgroundColor3=rb and e0[3] or e0[4]
end
local function c9()
for _, c in ipairs(x4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function ye()
local w = r7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function B7(v6)
if not v6:IsA("Model") then return nil end
if v6.PrimaryPart then return v6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = v6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(v6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function v5(u0)
local A4=a0.markers[u0]
if A4 then
a0.markers[u0]=nil
A4.ind:Destroy()
end
end
local function ze(u0,Q0,n3)
local d9=a0.markers[u0]
if d9 then
if d9.name.Text~=Q0 then d9.name.Text=Q0 end
return
end
local u=UDim2.fromOffset
local R2=Instance.new("Frame",F1)
R2.Name="LocateIndicator";R2.Size=u(144,40);R2.AnchorPoint=Vector2.new(0.5,0.5)
R2.Visible=false;R2.BorderSizePixel=0;R2.BackgroundTransparency=0.08
R2.BackgroundColor3=e0[1]
G0(R2,10)
local sb=Instance.new("UIStroke",R2)
sb.Color=n3;sb.Transparency=0.58
local function L0(x,y,w,h,o3,A1,w5)
local l=Instance.new("TextLabel",R2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=o3;l.TextColor3=w5
l.TextSize=A1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local t6=L0(5,8,24,24,"●",16,n3)
t6.TextXAlignment=Enum.TextXAlignment.Center
local c0=L0(33,3,108,17,Q0,12,Color3.new(1,1,1))
local T1=L0(33,20,108,16,"",11,e0[6])
local w6=Instance.new("UIScale",R2);w6.Scale=0.82
w4:Create(w6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[u0]={ind=R2,arrow=t6,name=c0,distance=T1,updated=0}
end
a0.connect(N2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local tb=workspace.CurrentCamera
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for u0,m in pairs(a0.markers) do
if not u0.Parent then v5(u0);continue end
if not tb or not m0 then m.ind.Visible=false;continue end
local pt,x5=tb:WorldToScreenPoint(u0.Position)
local A1=F1.AbsoluteSize
local cx,cy=A1.X/2,A1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not x5 then
if dx==0 and dy==0 then dy=1 end
local ub=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/ub,dy/ub
else dy-=36 end
local q0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(q0,1-math.exp(-24*dt)) or q0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=x5 and "●" or "➤"
m.arrow.Rotation=x5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(u0.Position-m0.Position).Magnitude)
end
end
end)
local function Ae()
for _, c in ipairs(x4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function vb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function Be()
if not a0.scriptEnabled then return end
M3(j6, h5:FindFirstChild("WaitingThorn") ~= nil or c9())
M3(W8, ye())
local g1 = 0
for _, c in ipairs(Z5:GetChildren()) do if c.Name == "HiddenStickerPart" then g1 += 1 end end
M3(v7, g1 > 0)
if g1 > 0 then v7.Text = tostring(g1) end
end
Be()
local function f9()
local g1 = 0
for _, c in ipairs(Z5:GetChildren()) do if c.Name == "HiddenStickerPart" then g1 += 1 end end
v7.Text = g1 > 0 and tostring(g1) or "0"
v7.BackgroundColor3=g1>0 and e0[3] or e0[4]
end
f9()
a0.connect(Z5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then f9() end end)
a0.connect(Z5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then f9(); v5(c) end end)
a0.connect(h5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then M3(j6,true) end end)
a0.connect(h5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then v5(c); M3(j6,c9()) end end)
a0.connect(x4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not h5:FindFirstChild("WaitingThorn") then M3(j6,true) end
if string.find(ln,"windy") then vb() end
end
end)
a0.connect(x4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = B7(c); if bp then v5(bp) end
M3(j6, h5:FindFirstChild("WaitingThorn") ~= nil or c9())
end
if string.find(ln,"windy") then vb() end
end
end)
a0.connect(r7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then M3(W8,true) end end)
a0.connect(r7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then v5(c); M3(W8,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(X5.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function g9(P0)
local y5=a0.decals[P0]
if y5 and y5.part.Parent==P0 and y5.part.Name=="FrontDecal" and y5.part.Texture==y5.raw then return y5.id end
local f=P0:FindFirstChild("FrontDecal") or P0:FindFirstChild("BackDecal")
if not f then return nil end
local id=k1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[P0]={part=f,raw=f.Texture,id=id} end
return id
end
local function Ce(on)
if on then
r2.Text = "True"; r2.BackgroundColor3 = e0[3]; r2.TextColor3=Color3.fromRGB(107,232,177)
a4.Text = "⏹ Tắt Auto Farm"; a4.BackgroundColor3 = e0[8]
a4.TextColor3=e0[1]
else
r2.Text = "False"; r2.BackgroundColor3 = e0[1]; r2.TextColor3=Color3.fromRGB(255,141,151)
a4.Text = "▶ Bật Auto Farm"; a4.BackgroundColor3 = e0[4]
a4.TextColor3=e0[2]
n0(y0,"Mục tiêu: --")
end
end
local De = 2.5
local d2 = false
local wb = 6
local x6 = Vector3.new(0, -100000, 0)
local function h9()
if a6.Value > 0 and y4.Value >= a6.Value then
d2 = true
elseif y4.Value <= 0 then
d2 = false
end
end
a0.connect(y4:GetPropertyChangedSignal("Value"),h9)
a0.connect(a6:GetPropertyChangedSignal("Value"),h9)
h9()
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
local h0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, b1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, b1["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, b1["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, b1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local xb = {
["Sunflower Field -> Dandelion Field"]  = h0[1],
["Sunflower Field -> Mushroom Field"]   = h0[1],
["Dandelion Field -> Mushroom Field"]   = h0[2],
["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Sunflower Field -> Spider Field"]        = h0[3],
["Sunflower Field -> Bamboo Field"]        = h0[3],
["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, b1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, b1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Spider Field -> Bamboo Field"]           = h0[2],
["Spider Field -> Pineapple Patch"]        = { b1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, b1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
local yb = {
["Sunflower Field"]   = { WP.cong_1_sunflower },
["Dandelion Field"]   = h0[17],
["Mushroom Field"]    = h0[17],
["Clover Field"]      = { WP.gan_spawn_chung, b1["Dandelion Field"].pos },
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
local function Ee(zb, Ab, y6)
local Bb  = 1
local i9 = math.huge
for i, d0 in ipairs(zb) do
local d = (d0 - Ab).Magnitude
if d < i9 then
i9 = d
Bb  = i
end
end
local Fe = (Ab - y6).Magnitude
if Fe < i9 then
return #zb + 1
end
return Bb
end
local function j9(S0,d0,q0,c4)
if not S0 or #S0==0 then return {} end
if c4 then
local I4={}
for i=#S0,1,-1 do I4[#I4+1]=S0[i] end
S0=I4
end
local S2={}
for i=Ee(S0,d0,q0 or d0),#S0 do
if (S0[i]-d0).Magnitude>wb then S2[#S2+1]=S0[i] end
end
return S2
end
local function Ge(a,b,d0)
local S0=xb[a.." -> "..b]
local I4=not S0 and xb[b.." -> "..a]
if not S0 and not I4 then return nil end
return j9(S0 or I4,d0,b1[b] and b1[b].pos,I4)
end
local function He(c0,d0)
return j9(yb[c0],d0,b1[c0] and b1[c0].pos)
end
local function Ie(c0,d0)
local G2=l0:FindFirstChild("SpawnPos")
return j9(yb[c0],d0,G2 and G2.Value.Position,true)
end
local x1=0
local function G1(h,r,F0,j0,z6,k9,C7,Je,Ke)
local H2=x1
local m1=1
local function N3()
return H2~=x1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or l0.Character~=r.Parent or h.Health<=0 or (j0 and j0())
end
local function D7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function Cb(s1,S0)
local y1,t1=1,false
local J4
if S0 then
J4=S0.Blocked:Connect(function(i) if i>=y1 then t1=true end end)
end
local function u1()
local E7
local O3=r.Position
local K4=O3
local function Db(b0)
local l9=a0.jumpOrigin
local p=r.Position
if l9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (l9.X-p.X)^2+(l9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(s1) do
y1=i
local q=wp.Position
local Y0=i==#s1
local Eb=wp.Action==Enum.PathWaypointAction.Jump
local C0,i1,z5=math.huge,os.clock(),0
local B2,m9=0,0
local F7=Eb
local A5
local w0=q-r.Position
local A6=s1[i-1] and s1[i-1].Position or Ke or K4
local n9=s1[i+1] and s1[i+1].Position or Je
local Fb=false
local d4=q-A6
local O2=math.sqrt(d4.X^2+d4.Z^2)
if n9 and O2>0.5 and not Eb and not C7 then
local C1=n9-q
local Le=d4.X*C1.X+d4.Z*C1.Z
Fb=Le>0.96*O2*math.sqrt(C1.X^2+C1.Z^2) and math.abs(C1.Y)<6
end
while true do
if N3() or t1 then return false end
if D7(F0,z6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
E7=E7 or b0
if b0-E7>1.5 then return false end
N2.PreSimulation:Wait()
continue
elseif E7 then
return false
end
local d0=r.Position
local T0=q-d0
local d=math.sqrt(T0.X*T0.X+T0.Z*T0.Z)
local I2=h.FloorMaterial==Enum.Material.Air
local B5=Y0 and z6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if Fb and (I2 or math.abs(T0.Y)<5.5) and T0.Y<=3 then
local Gb=-(d4.X*T0.X+d4.Z*T0.Z)/O2
local Me=math.abs(d4.X*T0.Z-d4.Z*T0.X)/O2
if Gb>=0 and Gb<24 and Me<=4 then
h:MoveTo(n9)
if Y0 then return true end
break
end
end
local G7=false
do
local dx,dz=d0.X-O3.X,d0.Z-O3.Z
local t=math.clamp(((q.X-O3.X)*dx+(q.Z-O3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-O3.X-t*dx,q.Z-O3.Z-t*dz
G7=x*x+z*z<=B5*B5 and (math.abs(T0.Y)<=5.5 or (I2 and T0.Y<0))
end
local L4=w0.X*T0.X+w0.Z*T0.Z<=0
if Y0 and I2 and (A5 or G7 or d<=B5 or (L4 and d<=B5+3)) then
A5=A5 or b0
if b0-A5>2 then return false end
h:Move(Vector3.zero,false)
O3=d0
N2.PreSimulation:Wait()
continue
end
if Y0 and (A5 or (G7 and L4)) then
if math.abs(T0.Y)<=5.5 and d<=B5+(C7 and 1.5 or 2) then return true end
A5=nil
end
if (not Y0 and G7) or D7(q,B5) then
if F7 and not I2 and not Y0 then
h:MoveTo(s1[i+1].Position)
Db(b0)
end
break
end
if I2 then
B2,m9=0,0
elseif d<C0-0.45 then
C0,i1,z5=d,b0,0
elseif b0-i1>1.45 then
return false
elseif (z5==0 and b0-i1>0.32) or (z5==1 and b0-i1>0.88) then
B2,m9=(C7 or z5==0) and 0 or m1*0.6,b0+0.25
m1=-m1
z5+=1
F7=z5==1
end
if b0>=m9 then B2=0 end
local x,z=T0.X,T0.Z
if d<0.5 then
local Hb=s1[i+1] and s1[i+1].Position or F0
x,z=Hb.X-d0.X,Hb.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local C5=math.max(0.001,math.sqrt((x*x+z*z)*(1+B2*B2)))
local M4=Vector3.new((x-z*B2)/C5,0,(z+x*B2)/C5)
h:MoveTo((C7 or Y0 or I2) and B2==0 and d>=0.5 and q or d0+M4*math.clamp(d,8,20))
if F7 and not I2 then
Db(b0)
F7=false
end
O3=d0
N2.PreSimulation:Wait()
end
end
if D7(F0,z6) then h:MoveTo(F0);return true end
return false
end
local ok,S2=pcall(u1)
if (not ok or not S2) and r.Parent and h.Health>0 and H2==x1 and l0.Character==r.Parent then h:Move(Vector3.zero,false) end
if J4 then J4:Disconnect() end
if not ok then warn("BeeField travel",S2) end
return ok and S2
end
if N3() then return false end
if D7(F0,z6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not k9 then
for D5=1,3 do
if N3() then return false end
local S0
local ok,s1=pcall(function()
S0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=D5==1 and 8 or 5
})
S0:ComputeAsync(r.Position,F0)
if S0.Status==Enum.PathStatus.Success then return S0:GetWaypoints() end
end)
local Ib=false
if ok and s1 and #s1>0 and not N3() then
if (s1[#s1].Position-F0).Magnitude>z6 then table.insert(s1,{Position=F0}) end
Ib=Cb(s1,S0)
end
if S0 then S0:Destroy() end
if Ib then return true end
if N3() then return false end
if not ok or not s1 or #s1==0 then break end
end
end
if N3() then return false end
return Cb({{Position=F0}},nil)
end
local function o9(h,r,F0,j0)
return G1(h,r,F0,j0,4,false)
end
function a0.climbStump(h,r,j0)
local function H1(q,V3,p9)
if j0() then return false end
n0(y0,"Stump Field • "..V3)
return G1(h,r,q,j0,2.4,not p9,true)
end
local function B6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function C6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if B6(p)==0 then
if not H1(WP.chan_cau_thang_10,"Chân dốc",true) then
if j0() or B6(r.Position)==0 then return false end
end
p=r.Position
end
if B6(p)==1 then
if not H1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (B6(p)==2 and p.X<218 and p.Z>42) then
if not H1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if B6(p)~=2 then return false end
if not H1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for D5=1,2 do
if j0() then return false end
if C6() then return true end
if j0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,F0,T2)
local H7=c0=="Pepper Patch"
local D6=Vector3.new(-365.53,97.8,485.64)
if not H7 and c0~="Coconut Field" then return false end
local H2=x1
local function j0()
return x1~=H2 or T2() or not a0.scriptEnabled or not r.Parent
or l0.Character~=r.Parent or h.Health<=0
end
local function H1(x,y,z,o0)
if j0() then return false end
n0(y0,c0.." • "..o0)
return G1(h,r,Vector3.new(x,y,z),j0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=x1 or p.Y<76 then a0.middleRoot=nil end
if H7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,x1
end
local function Ne()
local q9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Jb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local d1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then d1=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then d1=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then d1=2 end
for i=d1,#q9 do
local q=q9[i]
if j0() then return false end
n0(y0,c0.." • Bậc đá "..i.."/4")
if not Jb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local I7=Vector3.new(-272,5,318)
if not H1(I7.X,I7.Y,I7.Z,"Chân đá") and (j0() or (r.Position-I7).Magnitude>9) then return false end
n0(y0,c0.." • Bậc đá 1/4")
end
local X0,e4=os.clock(),-math.huge
local C0,Kb=math.huge,X0
while not Jb(q) do
if j0() then return false end
local b0=os.clock()
if b0-X0>5 or (i>1 and r.Position.Y<q9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local T0=q-r.Position
local T1=math.sqrt(T0.X^2+T0.Z^2)
h:MoveTo(q)
if T1<C0-0.5 then C0,Kb=T1,b0 end
local Lb=b0-Kb>=0.35
local g3=T1<22 or (i==1 and T1<=28)
if T0.Y>3 and (g3 or (Lb and T1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-e4>0.32 then
e4=b0
h.Jump=true
if Lb then
n0(y0,c0.." • Nhảy bậc "..i.."/4")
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
if not Ne() or j0() then return false end
p=r.Position
end
local function Oe()
if not H1(-328,50,398,"Đến khe đá") or j0() then return false end
n0(y0,c0.." • Nhảy khe đá")
local Mb=Vector3.new(-339,81.5,455)
local Nb=Vector3.new(0,0,1)
local i0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function Ob()
if not j0() then h:Move(Nb,false) end
end
local Pe=pcall(function()
N2:BindToRenderStep(i0,Enum.RenderPriority.Input.Value+1,Ob)
end)
local ok,j2=pcall(function()
local X0=os.clock()
local e4=X0-1
local Pb,i1,Qb=r.Position.Y,X0,r.Position.Z
while not j0() do
local b0,d0=os.clock(),r.Position
local y2=h.FloorMaterial~=Enum.Material.Air
if y2 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>Pb+1 then Pb,i1=d0.Y,b0 end
if d0.Z>Qb+0.8 then Qb,i1=d0.Z,b0 end
if b0-X0>9 or b0-i1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Mb.X-d0.X)/math.max(5,Mb.Z-d0.Z),-0.85,0.85)
elseif b0-i1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-i1)*7),-0.95,0.95)
end
Nb=Vector3.new(dx,0,1).Unit
Ob()
if y2 and d0.Z>=403 and d0.Z<432 and b0-e4>=0.23 then
e4=b0
h.Jump=true
end
N2.PreSimulation:Wait()
end
return false
end)
if Pe then N2:UnbindFromRenderStep(i0) end
if not ok then warn("BeeField gap",j2) end
if not j0() then h:Move(Vector3.zero,false) end
return ok and j2
end
local E6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
E6=Oe()
if j0() then return false end
p=r.Position
if not E6 then a0.gapRetry=os.clock()+20 end
end
if E6 and H7 then a0.middleRoot,a0.middleTrip=r,x1 end
local Rb=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not E6 and not Rb and (p.Y<64 or p.Z<385) then
if not H1(-368,50,385,"Cổng 35") then return false end
if not H1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Rb then
if not H1(-423,50,405,"Chân bậc phải") then return false end
end
local function Sb(x,y,z,o0)
n0(y0,c0.." • "..o0)
local q0=Vector3.new(x,y,z)
local X0,e4=os.clock(),-math.huge
while not j0() do
local b0=os.clock()
local T0=q0-r.Position
local P3=h.FloorMaterial~=Enum.Material.Air
if P3 and math.abs(T0.Y)<3 and T0.X^2+T0.Z^2<=12 then return true end
if b0-X0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(q0)
if P3 and T0.Y>3 and b0-e4>=0.3 then
e4=b0
h.Jump=true
end
N2.PreSimulation:Wait()
end
return false
end
if not Sb(-427,59.6,419,"Bậc phải") then return false end
if not Sb(-425,71.5,435,"Bậc đầu") then return false end
if not H1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if H7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not H1(-315,71.5,512,"Mép Coconut") then return false end
if not H1(-383,71.5,455,"Chân bậc") then return false end
if not H1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,x1
end
if a0.middleRoot==r then
if (r.Position-D6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not H1(D6.X,D6.Y,D6.Z,"Spirit Bear") then return false end
end
if j0() or h.FloorMaterial==Enum.Material.Air or (r.Position-D6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not H1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not H1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not E6 then
if p.Y>90 and not H1(-385,97.5,483,"Spirit Bear") then return false end
if not H1(-381,71.5,453,"Xuống Coconut") then return false end
if not H1(-332,81.5,452,"Mép bậc") then return false end
end
if j0() then return false end
n0(y0,"→ "..c0)
return G1(h,r,F0,j0,4,false)
end
local function r9(h,r,s1,F0,o0,T2,Qe)
local H2=x1
local function j0()
return H2~=x1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or l0.Character~=r.Parent or h.Health<=0 or (T2 and T2())
end
n0(y0,o0)
if Qe and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,j0) then
if not j0() then task.wait(0.45) end
return false
end
s1={WP.cong_10}
end
if G1(h,r,F0,j0,4,false) then return true end
if j0() then return false end
n0(y0,o0.." • Đổi tuyến")
local Re=r.Position
for i,p in ipairs(s1 or {}) do
if j0() then return false end
if (r.Position-F0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=wb then continue end
if not G1(h,r,p,j0,4,true,false,s1[i+1] or F0,s1[i-1] or Re) and not G1(h,r,p,j0,4,false) then break end
end
if j0() then return false end
local J7=G1(h,r,F0,j0,4,false)
if not J7 and not j0() then task.wait(0.4) end
return J7
end
function a0.field()
if a0.autoQuest then return a0.questField or M1[1] end
local b=a0.boost
if b and g0.followBoost and b.base==M1[1] and b.untilTime>os.clock() then return b.name end
return M1[1]
end
function a0.bagTrip(m0,J0,f0)
local z2=not f0
local N3=false
local function K7()
if N3 then return true end
if z2 then return false end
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
if dx*dx+dz*dz>144 then z2=true;return false end
local Tb=a6.Value
if Tb>0 and y4.Value<Tb then
N3=true
d2=false
J0:MoveTo(p)
return true
end
return false
end
local function f4(j0)
local X0=os.clock()
local y2
while not z2 do
if j0() or K7() then return false end
if z2 then break end
local b0=os.clock()
if J0.FloorMaterial~=Enum.Material.Air then
y2=y2 or b0
if b0-y2>=0.35 then break end
else
y2=nil
end
if b0-X0>=2 then break end
task.wait(0.05)
end
return true
end
return K7,f4,function() z2=true end
end
local function Ub()
local c0=a0.field()
return c0,b1[c0]
end
local function E5()
A2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
A2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function Se(I1, s9)
I1    = I1    or 3
s9 = s9 or 0.3
for i = 1, I1 do
E5()
task.wait(s9)
end
end
local function Vb(J0, s0)
local G2 = l0:FindFirstChild("SpawnPos")
if not G2 then return end
if (G2.Value.Position - x6).Magnitude > 0.1 then return end
local Te = workspace:WaitForChild("HivePlatforms")
for _, g4 in ipairs(Te:GetChildren()) do
if not a0.autoFarm then return end
local N4 = g4:FindFirstChild("PlayerRef")
if N4 and N4.Value == l0.Name then
local F6 = g4:FindFirstChild("Platform")
if F6 then o9(J0, s0, F6.Position, nil) end
return
end
if N4 and N4.Value ~= nil and N4.Value ~= "" then continue end
local F6 = g4:FindFirstChild("Platform")
if not F6 then continue end
if not o9(J0, s0, F6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
Se(1, 0.3)
if (G2.Value.Position - x6).Magnitude > 0.1 then
print("✅ Claimed:", g4.Name); return
end
if N4 and N4.Value == l0.Name then
print("✅ Claimed (ref):", g4.Name); return
end
end
end
local function t9(K0)
if K0:IsA("BasePart") then return K0.Position end
if K0:IsA("Model") then
if K0.PrimaryPart then return K0.PrimaryPart.Position end
local bp = K0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, Ue = pcall(function() return K0:GetPivot().Position end)
return ok and Ue or nil
end
return nil
end
local function Wb(K0)
local h4 = K0:FindFirstChild("Owner") or K0:FindFirstChild("Player")
if h4 then
if h4:IsA("ObjectValue") then return h4.Value == l0 end
if h4:IsA("StringValue") then return h4.Value == l0.Name end
if h4:IsA("IntValue") or h4:IsA("NumberValue") then return h4.Value == l0.UserId end
end
local u9 = K0:GetAttribute("Owner") or K0:GetAttribute("UserId")
if u9 ~= nil then
return u9 == l0.Name or u9 == l0.UserId
end
return nil
end
local function Ve(h1, I0)
local O4 = workspace:FindFirstChild("Gadgets")
if not O4 then return false end
local G6 = D4[I0]
if G6 then
for i = #G6, 1, -1 do
local L7 = G6[i]
if not L7 or not L7.Parent or L7.Parent ~= O4 then
table.remove(G6, i)
else
local d0 = t9(L7)
if d0 and Y1(d0, h1) then
return true
end
end
end
if #G6 == 0 then D4[I0] = nil end
end
for _, s in ipairs(O4:GetChildren()) do
if Wb(s) == true then
local d0 = t9(s)
if d0 and Y1(d0, h1) then
D4[I0] = D4[I0] or {}
if not table.find(D4[I0], s) then
table.insert(D4[I0], s)
end
return true
end
end
end
return false
end
local function We(J0, s0, h1, I0)
if not y7 then return end
if Ve(h1, I0) then
E4[I0] = 0
t5[I0]  = nil
return
end
if (E4[I0] or 0) >= ne then return end
local Xb = t5[I0]
if Xb and os.clock() < Xb then return end
local O4 = workspace:FindFirstChild("Gadgets")
if not O4 then return end
local J2 = h1.pos
if (s0.Position - J2).Magnitude > 8 then
local J7 = o9(J0, s0, J2, function()
return not a0.autoFarm or not y7 or a0.field()~=I0 or d2 or J0.Health <= 0
end)
if not J7 then return end
end
local Q3 = {}
for _, K0 in ipairs(O4:GetChildren()) do
Q3[K0] = true
end
A2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
A2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local M7 = {}
local C3 = os.clock() + 1.0
while os.clock() < C3 do
task.wait(0.1)
if not s0 or not s0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(J0,s0) then break end
for _, K0 in ipairs(O4:GetChildren()) do
if not Q3[K0] and Wb(K0) ~= false then
local d0 = t9(K0)
if d0 and Y1(d0, h1) and (d0 - s0.Position).Magnitude <= 18 then
table.insert(M7, K0)
end
end
end
if #M7 > 0 then break end
end
if #M7 > 0 then
D4[I0]      = M7
E4[I0] = 0
t5[I0]  = nil
else
E4[I0] = (E4[I0] or 0) + 1
t5[I0]  = os.clock() + oe
end
end
local F5      = {}
local N7 = true
local Yb = nil
for _,t in ipairs(X3) do if not k1.extra[t.id] then q7[t.id]=t.name end end
local G5 = M8
local i4={}
do
local K2=setmetatable({},{__mode="k"})
local Xe={10,45,math.huge}
local function A4(t)
local a=K2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or g9(t)~=a.id then
K2[t]=nil
return nil
end
end
return a
end
function i4.allowed(t,b0)
if not t or t.Parent~=G5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=A4(t)
if a and b0<a.untilTime then return false end
local v9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if v9 and v9:IsA("Decal") then
if v9.Transparency>=0.99 then
local c4=t:FindFirstChild("BackDecal")
if not c4 or not c4:IsA("Decal") or c4.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function i4.mark(t,j4)
if t.Parent~=G5 then return end
local a=A4(t) or {id=g9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=j4 and math.huge or os.clock()+Xe[math.min(a.tries,3)]
K2[t]=a
end
function i4.remove(t) K2[t]=nil end
end
local function Ye()
table.clear(F5)
local I0 = a0.field()
if not I0 then return end
local h1 = b1[I0]
if not h1 then return end
for _, P0 in ipairs(G5:GetChildren()) do
if P0.Name == "C" and P0:IsA("BasePart") and Y1(P0.Position, h1) then
F5[P0] = true
end
end
N7 = false
end
a0.connect(G5.ChildAdded,function(P0)
if P0.Name ~= "C" or not P0:IsA("BasePart") then return end
local I0 = a0.field()
if not I0 then return end
local h1 = b1[I0]
if h1 and Y1(P0.Position, h1) then
F5[P0] = true
end
end)
a0.connect(G5.ChildRemoved,function(P0)
F5[P0] = nil
a0.decals[P0]=nil
i4.remove(P0)
end)
local z0={}
V3="Misc"
local function Ze()
local k4,t1,P4={}, {}, {}
local H6,Zb={},{}
local w9=Pa
local R0,i1,C0,ac,l4,I6,g1,bc=nil,0,math.huge,0,nil,{},0,0
local O7=0
local function D1(p) return Vector3.new(p.X,0,p.Z) end
local function v1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local H5,m4,Q4={},{},{}
local P7=setmetatable({},{__mode="k"})
local s3=setmetatable({},{__mode="k"})
local N0,h3
local function Q7(p,b0,n1)
for _,b in ipairs(m4) do
if n1 and b.plant==n1 then return b end
end
local b={p=p,t=b0,plant=n1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(m4,b)
return b
end
local function af(x,p,b0)
if s3[x] then return s3[x] end
local k2,U1=nil,math.huge
for n1,J2 in pairs(Q4) do
local d=v1(p,J2)
if d<12 and d<U1 and math.abs(J2.Y-p.Y)<40 then
k2,U1=n1,d
end
end
if k2 then s3[x]=Q7(Q4[k2],b0,k2);return s3[x] end
for _,b in ipairs(m4) do
local d=v1(p,b.p)
if math.abs((H5[x] or b0)-b.t)<1.4 and d<U1 and d<(b.plant and 40 or 22) then
k2,U1=b,d
end
end
s3[x]=k2 or Q7(p,b0,nil)
return s3[x]
end
local J6=setmetatable({},{__mode="k"})
local cc=0
local function bf(b0)
for x,I3 in pairs(J6) do
local K4=I3.origin
if not x.Parent then
J6[x]=nil
elseif not x:IsDescendantOf(I3.plant) or v1(x.Position,K4)>3.5
or x.Position.Y-K4.Y>3.5 then
k4[x]="petal"
H5[x]=b0
J6[x]=nil
s3[x]=Q7(I3.center,b0,I3.plant)
end
end
end
local function cf(b0)
if b0<cc then return end
cc=b0+0.10
bf(b0)
for i=#m4,1,-1 do
if b0-m4[i].t>12 then table.remove(m4,i) end
end
local n4=workspace:FindFirstChild("Happenings")
local b2=n4 and n4:FindFirstChild("PoppablePlants")
if not b2 then return end
for _,n1 in ipairs(b2:GetChildren()) do
if n1.Name=="Bloom" then
local J2=n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")
if J2 and J2:IsA("BasePart") then
Q4[n1]=J2.Position
for _,u0 in ipairs(n1:GetDescendants()) do
if u0.Name=="Petal" and u0:IsA("BasePart") and not J6[u0] and not k4[u0] then
J6[u0]={origin=u0.Position,center=J2.Position,plant=n1}
end
end
end
end
end
for n1,p in pairs(Q4) do
if n1.Parent~=b2 or not (n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")) then
Q7(p,b0,n1)
Q4[n1]=nil
end
end
end
local function df(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(G5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(w9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local R7=setmetatable({},{__mode="k"})
local dc={}
local ef={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function ec(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local v0=x
local R4=false
for _=1,4 do
if not v0 or v0==w9 or v0==workspace or v0.Name=="Crosshairs" then break end
for _,i0 in ipairs(ef) do
local E0=v0:GetAttribute(i0)
local S4=v0:FindFirstChild(i0)
if S4 and S4:IsA("ValueBase") then
local v=S4.Value
if v==nil or not (v==l0 or v==l0.Character or v==l0.Name or tonumber(v)==l0.UserId) then return false end
R4=true
end
if E0~=nil then
if E0~=l0.Name and tonumber(E0)~=l0.UserId then return false end
R4=true
end
end
if R4 then return true end
v0=v0.Parent
end
return true
end
local function fc(x)
if R7[x] then return end
local b0=os.clock()
local f0=i5(x) or "_"
local b2=dc[f0]
local y1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if y1~=1 and y1~=2 and y1~=3 then y1=nil end
if not b2 or b0-b2.time>1.5 or b2.n>=3 or (y1 and b2.used[y1]) then
b2={time=b0,n=0,used={}}
dc[f0]=b2
end
if not y1 then
y1=1
while b2.used[y1] do y1+=1 end
end
b2.used[y1]=true
b2.n+=1
R7[x]={index=y1,group=b2}
end
local function o4(x)
local k=df(x)
if k=="effect" then H6[x]=true
elseif k then
if k=="precise" and ec(x) then fc(x) end
k4[x]=k;H5[x]=os.clock()
end
end
local function S7(x)
Zb[x]=nil;H6[x]=nil;k4[x]=nil;t1[x]=nil;I6[x]=nil;H5[x]=nil;R7[x]=nil
end
local U2={}
local function I5(m0)
if not m0 then return end
table.insert(U2,m0.DescendantAdded:Connect(o4))
table.insert(U2,m0.DescendantRemoving:Connect(S7))
for _,x in ipairs(m0:GetDescendants()) do o4(x) end
end
I5(w9)
for _,c0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
I5(workspace:FindFirstChild(c0))
end
local n4=workspace:FindFirstChild("Happenings")
if n4 then
local function gc(x)
if not x:IsA("BasePart") then return end
local j1=x.Parent
while j1 and j1~=n4 do
if j1.Name=="Bloom" then return end
j1=j1.Parent
end
o4(x)
end
table.insert(U2,n4.DescendantAdded:Connect(gc))
table.insert(U2,n4.DescendantRemoving:Connect(S7))
for _,x in ipairs(n4:GetDescendants()) do gc(x) end
end
table.insert(U2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then I5(x)
elseif x:IsA("BasePart") then o4(x) end
end))
table.insert(U2,workspace.ChildRemoved:Connect(S7))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then o4(x) end end
F1.Destroying:Connect(function()
for _,c in ipairs(U2) do c:Disconnect() end
table.clear(k4);table.clear(H6);table.clear(Zb);table.clear(t1);table.clear(H5);table.clear(Q4);table.clear(m4)
end)
local function hc(p,r)
table.insert(P4,{p=D1(p),r=r})
end
local function ff(d0,b0)
if b0<O7 then return end
O7=b0+0.075
table.clear(P4)
if g0.mobs then
for _,m in ipairs(x4:GetChildren()) do
local u0=m:IsA("BasePart") and m or B7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if u0 and (not h or h.Health>0) and math.abs(u0.Position.Y-d0.Y)<20 and v1(u0.Position,d0)<170 then
hc(u0.Position,g0.gap+1.5)
end
end
end
if g0.red then
for x in pairs(H6) do
if not x.Parent then H6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local ic=math.max(s.X,s.Z)
if ic<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local T4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if T4<=3 then
hc(x.Position,ic/2+2.5)
end
end
end
end
local function K6(p)
local v=math.huge
for _,h in ipairs(P4) do v=math.min(v,v1(p,h.p)-h.r) end
return v
end
local function p4(a,b)
if #P4==0 then return true end
local v=D1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(P4) do
local t=math.clamp(D1(h.p-a):Dot(v)/d,0,1)
if v1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function q3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and Y1(p,f)
end
local function go(h,p,b0)
if not l4 or v1(l4,p)>0.8 or b0-ac>0.32 then
h:MoveTo(p); ac=b0; l4=p
end
end
function z0.escape(h,m0,f)
local b0,d0=os.clock(),m0.Position
ff(d0,b0)
if K6(d0)>=0 then return false end
local o1,U1=d0,K6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if q3(p,f) then
local m=math.min(4,K6(p))-r*0.06
if m>U1 and K6(d0:Lerp(p,0.5))>=K6(d0)-0.1 then o1,U1=p,m end
end
end
if U1>1 then break end
end
R0=nil; go(h,o1,b0)
n0(y0,"Né nguy hiểm")
n0(ui.live,"Đang né  ·  "..#P4.." vùng")
return true
end
local e1,x9
local function jc()
e1=nil
N0=nil;h3=nil;R0=nil;l4=nil;O7=0
table.clear(t1);table.clear(I6);g1=0
end
z0.reset=jc
a0.avoidDuringMove=function(h,r)
if not g0.mobs and not g0.red then return false end
local _,f0=i5(r)
return z0.escape(h,r,f0)
end
function z0.tokenTurn()
if h3 then h3=nil end
end
function z0.safe(d0,p)
return not (g0.mobs or g0.red) or p4(d0,p)
end
local q4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function gf(x,p,d0,P3,b0)
local a=P7[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
P7[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local T4=p.Y-P3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local L2=D1(d0-a.player)
local v2=D1(a.landing-a.player)
local y9=L2:Dot(L2)
if y9>0.0001 and y9<400 then
local u=math.clamp(v2:Dot(L2)/y9,0,1)
if (v2-L2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local hf=math.clamp(T4/math.max(12,-a.v.Y),0,0.42)
local L6=D1(a.v)*hf
if L6.Magnitude>9 then L6=L6*(9/L6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+L6,a.v.Y
end
local kc
local function jf(f)
local J5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if J5 and a0.questField==J5.field and f==b1[J5.field] then
return true,J5.mode,J5.colors,J5.key
end
return g0.petal,g0.petalMode,g0.petalColors,nil
end
function z0.step(h,r,f,kf)
local M6,O1,t3,z9=jf(f)
if z9~=kc then
N0=nil;h3=nil;O7=0;kc=z9
end
z0.preferred=nil
if not (g0.mobs or g0.red or M6 or g0.precise or g0.bubble) then
if R0 or N0 then jc() end
return false
end
local d0,b0=r.Position,os.clock()
local A9=x9 or b0
local A6=e1 and b0-x9<0.25 and v1(d0,e1)<20 and e1 or d0
e1,x9=d0,b0
local L2=D1(d0-A6)
local function lf(p,x)
local X0=math.clamp(((H5[x] or A9)-A9)/math.max(0.001,b0-A9),0,1)
local t=math.clamp(D1(p-A6):Dot(L2)/math.max(0.001,L2:Dot(L2)),X0,1)
return v1(A6+L2*t,p)<1.75
end
local function L4(q,U4,lc)
local D3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local J1=q+U4*D3
if q3(J1,f) and p4(d0,J1) and (not lc or lc(d0,J1)) then return J1 end
D3*=0.5
end
return q
end
if M6 then cf(b0) else N0=nil;h3=nil end
if (g0.mobs or g0.red) and z0.escape(h,r,f) then return true end
if not (g0.mobs or g0.red) then table.clear(P4) end
if not g0.precise and not M6 and not g0.bubble then return false end
if g1>0 and b0-bc>5 then table.clear(I6);g1=0 end
if h3 and b0-h3>1.2 then h3=nil end
local N6,o1,z1,K5=math.huge
local l2,q0=0,nil
local O6,P6=nil,math.huge
local T7,U7=nil,math.huge
local B9=false
local Q6={}
for x,k in pairs(k4) do
if not x.Parent then S7(x);continue end
if k=="petal" then
if not M6 or h3 or x.Transparency>=0.99 then continue end
local p=x.Position
local P3=f and f.pos.Y or d0.Y-3
if p.Y<P3-5 or p.Y>P3+85 or not q3(Vector3.new(p.X,P3,p.Z),f) then continue end
local C4=O1~=1 and t3[tostring(ui.petalColor(x.Color))]
if O1==3 and not C4 then continue end
local b=af(x,p,b0)
if N0 and b~=N0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=gf(x,p,d0,P3,b0)
if not q then continue end
if not q3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local f1=P7[x]
if f1.axis then
local V7=D1(f1.point-d0)
if V7:Dot(f1.axis)<=0 or b0>=f1.deadline then
f1.done=true
continue
end
if f1.refine and b0>f1.started+0.015 then
f1.refine=false
local W7=D1(q-d0)
if b0-f1.started<0.18 and V7.Magnitude>3.5
and W7:Dot(f1.axis)>0.7*W7.Magnitude and p4(d0,q) then
f1.point=q
f1.axis=W7*(1/math.max(0.001,W7.Magnitude))
end
end
q=f1.point
end
if v1(d0,q)<=2.2 then
f1.done=true
continue
end
f1.landing,f1.player,f1.sampleTime=q,d0,b0
if N0==b then l2+=1 end
if (t1[x] or 0)>b0 then continue end
if not p4(d0,q) then continue end
local d=v1(d0,q)
local X1=O1==2 and C4==true
if (X1 and not B9) or (X1==B9 and d<N6) then
N6,o1,z1,K5,B9=d,x,k,b,X1
local U4=f1.axis or (D1(q-d0)*(1/d))
q0=L4(q,U4)
end
continue
end
if not g0[k] then continue end
local p=x.Position
if not q3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=v1(d0,p)
if k=="precise" then
if not ec(x) then
table.insert(Q6,p)
continue
end
fc(x)
if g0.preciseLast and R7[x].index~=3 then
table.insert(Q6,p)
continue
end
if I6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>g0.radius and R0~=x and not (g1>0 and g1<3) then continue end
elseif k=="bubble" then
if d>g0.radius then continue end
else continue end
if (t1[x] or 0)>b0 then continue end
if lf(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
I6[x]=true;g1=g0.preciseLast and 3 or g1%3+1;bc=b0
end
t1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not p4(d0,p) then continue end
if k=="precise" then
if d<U7 then T7,U7=x,d end
elseif d<P6 then O6,P6=x,d end
end
if N0 then
if l2>0 then N0.empty=nil else N0.empty=N0.empty or b0 end
if (N0.empty and b0-N0.empty>=0.38) or b0-N0.t>12 then
N0=nil;h3=b0;o1=nil
end
end
if T7 then
o1,z1,K5,q0=T7,"precise",nil,T7.Position
if #Q6>0 then
local function X7(a,b)
local L0=D1(b-a)
for _,p in ipairs(Q6) do
local u=math.clamp(D1(p-a):Dot(L0)/math.max(0.001,L0:Dot(L0)),0,1)
if u>0 and v1(a+L0*u,p)<3.2 then return false end
end
return true
end
if not X7(d0,q0) then
local L0=D1(q0-d0)
local B2=Vector3.new(-L0.Z,0,L0.X)*(1/math.max(1,L0.Magnitude))
local C9,mc=nil,math.huge
for _,p in ipairs(Q6) do
for _,v2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+B2*v2
local O2=v1(d0,q)+v1(q,q0)
if O2<mc and q3(q,f) and p4(d0,q) and p4(q,q0)
and X7(d0,q) and X7(q,q0) then C9,mc=q,O2 end
end
end
if C9 then q0=C9 else R0=nil;l4=nil;return false end
else
q0=L4(q0,D1(q0-d0)*(1/math.max(0.001,U7)),X7)
end
else
q0=L4(q0,D1(q0-d0)*(1/math.max(0.001,U7)))
end
else
if O6 and (not o1 or P6<N6) then
o1,z1,K5,q0,N6=O6,"bubble",nil,L4(O6.Position,D1(O6.Position-d0)*(1/math.max(0.001,P6))),P6
end
if o1 or N0 then
local r4,n,X1=z0.bestToken(r,f,kf)
if X1 and (not o1 or v1(d0,r4.Position)<=N6) then
z0.preferred={r4,n}
R0=nil;l4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not o1 then
R0=nil
if M6 and (z9 or g0.digBloom) and not N0 and not h3 and f then
local n1,nc,k2=nil,nil,math.huge
for Y7,J2 in pairs(Q4) do
local q=Vector3.new(J2.X,d0.Y,J2.Z)
local d=v1(d0,q)
if not Y7.Parent or d>g0.radius or d>=k2 or not q3(q,f) or not p4(d0,q) then continue end
local oc=false
for _,b in ipairs(m4) do if b.plant==Y7 then oc=true;break end end
if not oc and (t1[Y7] or 0)<=b0 then n1,nc,k2=Y7,q,d end
end
if n1 then
if z0.tree~=n1 or k2<z0.treeBest-0.6 then
z0.tree,z0.treeBest,z0.treeAt=n1,k2,b0
elseif b0-z0.treeAt>(k2<=4 and 12 or 2) then
t1[n1]=b0+5;z0.tree=nil;return false
end
n0(y0,"Đào cây Petal")
if k2>4 then go(h,nc,b0)
else a0.digBloomOnce(b0) end
return true
end
end
z0.tree=nil;l4=nil
return false
end
if K5 then N0=K5 end
if K5 then
local f1=P7[o1]
if not f1.axis then
local U4=D1(f1.landing-d0)
f1.axis=U4*(1/math.max(0.001,U4.Magnitude))
f1.point=f1.landing
f1.started=b0
f1.refine=f1.v.Magnitude<0.01
f1.deadline=b0+math.clamp(U4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
R0=o1
n0(y0,"Petal • "..math.floor(v1(d0,q0)).." stud")
go(h,q0,b0)
return true
end
local d=v1(d0,o1.Position)
if R0~=o1 or d<C0-0.6 then R0=o1;i1=b0;C0=d
elseif b0-i1>1.15 then t1[o1]=b0+1.2;R0=nil;l4=nil;return false end
n0(y0,q4[z1].." • "..math.floor(d).." stud")
go(h,q0,b0)
return true
end
end
Ze()
do
local V1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local f0,q0,Y0,y1,x0,D9=nil,nil,nil,0,0,0
local function T1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function z0.stopPatrol()
q0=nil
end
function z0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if f0~=f then f0,q0,y1=f,nil,0 end
local m1=math.clamp(h.WalkSpeed*0.13,4,12)
if q0 then
if T1(Y0,p)>1 then Y0,x0=p,b0 end
if T1(p,q0)>m1 and b0-x0<0.65 and z0.safe(p,q0) then
if b0-D9>0.45 then h:MoveTo(q0);D9=b0 end
return
end
q0=nil
end
for _,w6 in ipairs({0.29,0.15}) do
for _=1,#V1 do
y1=y1%#V1+1
local v2=V1[y1]
local q=Vector3.new(f.pos.X+v2[1]*f.sizeX*w6,p.Y,f.pos.Z+v2[2]*f.sizeZ*w6)
if T1(p,q)>m1+1 and Y1(q,f) and z0.safe(p,q) then
q0,Y0,x0,D9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function Z7(s0,h1,mf)
if N7 then Ye() end
local b0,d0=os.clock(),s0.Position
local C0,pc,X1,T1=nil,nil,false,math.huge
for P0 in pairs(F5) do
if not P0.Parent then F5[P0]=nil;continue end
if P0==mf or not i4.allowed(P0,b0) then continue end
local p=P0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if X1 and d>=T1 then continue end
local id=g9(P0)
local E9=id~=nil and Y5[id]==true
if (X1 and not E9) or (X1==E9 and d>=T1) then continue end
if Y1(p,h1) and z0.safe(d0,p) then
C0,pc,X1,T1=P0,id,E9,d
end
end
if C0 then return C0,q7[pc] or (X1 and "⭐" or "🍯"),X1 end
return nil,nil,false
end
z0.bestToken=Z7
local function nf()
local F9={}
local function V4(v) return Vector3.new(v.X,0,v.Z) end
local function of(p,F0,c0)
local G9=F0.Y-p.Y
local H9=V4(F0-p).Magnitude
if H9<45 or H9>1100 then return nil end
if G9<=-32 then return "Glide" end
if c0=="Hive" or G9<24 then return nil end
local qc=workspace:FindFirstChild("Toys")
if not qc then return nil end
local C0,g4,U1=nil,nil,math.huge
for _,n3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local m2=qc:FindFirstChild(n3)
local B0=m2 and m2:FindFirstChild("Platform")
if not B0 or not B0:IsA("BasePart") then continue end
local L2=V4(B0.Position-p).Magnitude
local C6=B0.Position.Y-p.Y
if C6>22 or C6< -32 or L2>330 then continue end
local pf=V4(F0-B0.Position).Magnitude
local I9=L2+math.abs(C6)*2+pf*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and n3=="Red Cannon" then I9-=80 end
if I9<U1 and (L2<H9 or G9>70) then
C0,g4,U1=n3,B0,I9
end
end
return C0,g4
end
local function p9(h,r,B0,j0)
local function J9() return not B0.Parent or j0() end
if not G1(h,r,B0.Position,J9,3,false) or J9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not J9() and V4(B0.Position-r.Position).Magnitude<6 and math.abs(B0.Position.Y-r.Position.Y)<7
end
local function qf(h,r,F0,c0,R6,j0)
local X0=os.clock()
local K4=r.Position
local I2,L5=false,false
local y2
if R6 then E5() else h:Move(V4(F0-K4).Unit,false);h.Jump=true end
while not j0() and os.clock()-X0<32 do
local M5=os.clock()-X0
local p,v=r.Position,r.AssemblyLinearVelocity
local T0=V4(F0-p)
local S6=h.FloorMaterial==Enum.Material.Air
if S6 and (not R6 or p.Y-K4.Y>7 or v.Y>30) then I2=true end
if not I2 and M5>(R6 and 2.4 or 0.9) then break end
if I2 and not S6 then
y2=y2 or os.clock()
if os.clock()-y2>0.12 then break end
else y2=nil end
if I2 and S6 then
local T4=p.Y-F0.Y
local rc=V4(v)
local rf=v.Y< -1
local sf=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,T4)))/workspace.Gravity
local tf=(T0-rc*sf).Magnitude
local uf=R6 and T4>0 and tf<27 and T0.Magnitude>12
if not L5 and rf and T4>6 and not uf and not w2:GetFocusedTextBox() then
L5=true
A2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
A2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
n0(y0,"Dù • "..c0)
end
if L5 or not R6 then
local M4=T0-rc*0.14
h:Move(M4.Magnitude>2 and M4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return I2
end
function a0.airTravel(h,r,F0,c0,T2)
if not g0.air or os.clock()<(F9[c0] or 0) then return end
local function j0()
return not a0.scriptEnabled or not g0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or l0.Character~=r.Parent or T2()
end
if j0() or w2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local O1,B0=of(r.Position,F0,c0)
if not O1 then return end
F9[c0]=os.clock()+25
local ok,sc=pcall(function()
n0(y0,B0 and ("Đến "..O1) or ("Bay về "..c0))
if B0 and not p9(h,r,B0,j0) then return false end
if j0() or w2:GetFocusedTextBox() then return false end
return qf(h,r,F0,c0,B0~=nil,j0)
end)
F9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",sc) end
if not j0() and (not ok or not sc) then y0.Text="Chuyển sang đường bộ" end
end
end
nf()
local function tc(F0)
local D0=workspace:FindFirstChild("Balloons")
local a1=D0 and D0:FindFirstChild("HiveBalloons")
if not a1 then return nil end
local K9,T6=0,false
for _,b in ipairs(a1:GetChildren()) do
local m0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not m0 then T6=true; continue end
local T0=m0.Position-F0
if math.abs(T0.X)>14 or math.abs(T0.Z)>28 then continue end
local o0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
o0=o0:FindFirstChild(c0)
if not o0 then return nil end
end
local L1=o0.Text:gsub("<.->",""):match("^[^/]+") or ""
local a8=L1:match("[%d%.,]+")
if not a8 then return nil end
local V2=tonumber((a8:gsub("%D","")))
if not V2 then return nil end
K9+=V2
end
if T6 and K9==0 then return nil end
return K9
end
local function vf(W4,P2,V2,b0,u3)
if W4>0 then return false,nil end
if not P2 then return true,nil end
if V2~=0 then return false,nil end
u3=u3 or b0
return b0-u3>=3,u3
end
local function L9()
local pg=l0:FindFirstChildOfClass("PlayerGui")
local n2=pg and pg:FindFirstChild("ScreenGui")
local K1=n2 and n2:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox")
if not r1 or not K1.Visible then return nil end
local H0=r1.Text:lower()
if H0:find("stop making honey",1,true) then return "running" end
if H0:find("make honey",1,true) then return "start" end
end
local W2 = false
do
local uc=game:GetService("ReplicatedStorage")
local X4,b8,K2,M9,N9
local function vc(c0)
local K0=uc:FindFirstChild(c0) or uc:FindFirstChild(c0,true)
if not K0 or not K0:IsA("ModuleScript") then return end
local ok,wc=pcall(require,K0)
if ok and type(wc)=="table" then return wc end
end
local function N5(K0,U6,i0)
if not K0 or type(K0[U6])~="function" then return end
local ok,v
if i0==nil then ok,v=pcall(K0[U6]) else ok,v=pcall(K0[U6],i0) end
if ok and type(v)=="table" then return v end
if i0==nil then ok,v=pcall(K0[U6],K0) else ok,v=pcall(K0[U6],K0,i0) end
if ok and type(v)=="table" then return v end
end
local function xc()
local E0=workspace:FindFirstChild("OsTime")
local n=E0 and tonumber(E0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function wf()
local b0=os.clock()
if not M9 or b0-M9>15 then
M9=b0
X4=X4 or vc("ClientStatCache")
end
if g0.followBoost and not b8 and (not N9 or b0-N9>15) then
N9=b0
b8=vc("BuffTileModule")
end
local w1=N5(X4,"Get") or (X4 and X4.ToyTimes and X4) or {}
local I1=w1.ToyTimes
if type(I1)~="table" then I1=N5(X4,"Get","ToyTimes") end
if type(I1)=="table" and I1.ToyTimes then I1=I1.ToyTimes end
if type(I1)=="table" and not I1.CoreStats and not I1.Eggs then K2=I1 else K2=nil end
return w1
end
local function c8(e)
if not e.pad then return end
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
if not m0 or (m0.Position-e.pad.Position).Magnitude>6 then return end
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
local xf,yf,zf=H0:match("(%d+)%s*h"),H0:match("(%d+)%s*m"),H0:match("(%d+)%s*s")
local v3=(tonumber(xf) or 0)*3600+(tonumber(yf) or 0)*60+(tonumber(zf) or 0)
if v3>0 then return v3 end
if H0:find("%d") or H0:find("wait") or H0:find("cooldown") or H0:find("require") then return end
if H0:find("use "..c0,1,true) or H0:find("use the "..c0,1,true) then return 0 end
end
local function Af(w0,b0)
local W1=c8(w0)
if W1 and W1<=3600 then
w0.wealthUntil=b0+W1
elseif not w0.wealthUntil then
w0.wealthUntil=b0+math.max(0,3600-time())
end
local x0=K2 and K2[w0.name]
if type(x0)=="table" then x0=x0.LastUse or x0.Time or x0.LastUsed end
x0=tonumber(x0)
if x0 and x0>1e12 then x0=x0/1000 end
if x0 and x0>b0-3600 and x0<=b0 and x0>(w0.wealthStamp or 0) then
w0.wealthStamp=x0
if not W1 then w0.wealthUntil=math.max(w0.wealthUntil,x0+3600) end
end
return math.clamp(math.ceil(w0.wealthUntil-b0),0,3600)
end
local function V7(w0,m2,b0)
if w0.name=="Wealth Clock" then return Af(w0,b0) end
if not m2 or m2:FindFirstChild("CostType") or m2:FindFirstChild("CostAmount") then return end
local yc=m2:FindFirstChild("Cooldown")
local d8=yc and tonumber(yc.Value)
if not d8 or d8<=0 then return end
local W1=c8(w0)
if W1 and W1>0 and W1<=d8+1 then w0.observedUntil=b0+W1 end
if w0.observedUntil and w0.observedUntil>b0 then return math.ceil(w0.observedUntil-b0) end
local x0=K2 and K2[w0.name]
if x0==nil then
local a1=l0:FindFirstChild("ToyTimes")
local v=a1 and a1:FindFirstChild(w0.name)
if v then x0=v.Value elseif K2 then return 0
elseif w0.knownUntil and w0.knownUntil>b0 then return math.ceil(w0.knownUntil-b0)
elseif W1==0 then return 0 else return end
end
if type(x0)=="table" then x0=x0.LastUse or x0.Time or x0.LastUsed end
x0=tonumber(x0)
if not x0 then return end
if x0==0 then return 0 end
if x0>1e12 then x0=x0/1000 end
if x0<1000000000 or x0>b0+10 then return end
w0.knownUntil=d8+x0
return math.max(0,math.ceil(w0.knownUntil-b0))
end
local function zc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function e8(t,b0)
if type(t)~="table" then return end
local J1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local X0=tonumber(t.TimerStart or t.StartTime or t.Start)
local v3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not J1 and X0 and v3 then J1=X0+v3 end
if J1 and J1>b0 and J1<b0+86400 then return J1 end
if X0 and v3 and X0>0 and X0<1000000000 and v3>0 and v3<=86400 then
local f8=workspace:FindFirstChild("ServerTime")
local t0=f8 and tonumber(f8.Value)
if t0 and t0>=X0 and t0<X0+v3 then return b0+X0+v3-t0 end
end
end
local function Bf(w1,b0)
local C1={}
for c0 in pairs(b1) do
local o0=c0.." Boost"
local p0=type(w1.FieldBoosts)=="table" and w1.FieldBoosts[c0]
local g8=w1.ActiveBuffs or w1.Buffs
local J1=e8(p0,b0) or e8(type(g8)=="table" and g8[o0],b0)
if not J1 and b8 then
local X2=N5(b8,"GetBuffTile",o0)
J1=e8(X2,b0) or e8(X2 and X2.Timer,b0)
end
if J1 then C1[c0]=J1 end
end
return C1
end
local w3={}
local function K3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(wf)
if ok then a0.machineStats=p0 else K2=nil end
a0.readingStats=false
end)
end
local w1=a0.machineStats or {}
local b0=xc()
local a1=workspace:FindFirstChild("Toys")
local u5=false
for _,w0 in ipairs(ui.stations) do
local m2=a1 and a1:FindFirstChild(w0.name)
local B0=m2 and m2:FindFirstChild("Platform")
w0.pad=B0 and B0:IsA("BasePart") and B0 or nil
local cd=m2 and m2:FindFirstChild("Cooldown")
w0.free=m2 and (w0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not m2:FindFirstChild("CostType") and not m2:FindFirstChild("CostAmount")
w0.left=V7(w0,m2,b0)
w0.sample=os.clock()
u5=u5 or w0.left~=nil
local r0=zc(w0.left)
if not w0.pad and w0.name~="Wealth Clock" then r0="Thiếu máy"
elseif w0.pad and not w0.free then r0="Bỏ qua"
elseif (w0.left or 0)==0 and (w0.retry or 0)>os.clock() then r0="Thử lại sau"
elseif w0.left==nil then r0=a0.usingStation==w0 and "Đang kiểm tra" or "Cần đến máy" end
n0(w0.clock,r0)
w0.clock.TextColor3=r0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if g0.followBoost then
local ok,g8=pcall(Bf,w1,b0)
if ok then w3=g8 end
end
if a0.boost and (not g0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=M1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..zc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not u5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not g0.autoBooster and not g0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function p1(H0)
a0.note=H0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=H0
end
local function P2()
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
if P2() then
local ok,Y2=pcall(K3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
p1("Không đọc được cooldown")
if not a0.stationError then warn(Y2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local O9=0
local function Ac(e)
return g0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not w2:GetFocusedTextBox() and c8(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function Bc(e)
if not Ac(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return g0[e.master] and not (e.booster and a0.boost and g0.followBoost)
end
local function P9()
local u1=a0.oneShot
if not u1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
p1("Use All • Đã xác nhận "..u1.ok.."/"..u1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then P9();return end
if a0.usingStation then p1("Đang sử dụng máy, hãy đợi hoàn tất");return end
K3()
local u1={pending={},total=0,ok=0}
local W0=0
for _,e in ipairs(ui.stations) do
if g0[e.key] then W0+=1 end
if Ac(e) then u1.pending[e]=true;u1.total+=1 end
end
if u1.total==0 then
p1(W0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=u1
ui.once.Text="Dừng Use All"
O9=0
end)
local function k2(r)
if W2 or a0.usingStation or os.clock()<O9 then return end
if d2 and a0.autoFarm then return end
if not a0.autoFarm and L9()=="running" then return end
local C0,T1=nil,math.huge
for _,e in ipairs(ui.stations) do
if Bc(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<T1 then C0,T1=e,d end
end
end
if not C0 and a0.oneShot then P9() end
return C0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return k2(r)~=nil
end
local function e2(e)
if w2:GetFocusedTextBox() then return false end
return c8(e)==0
end
function a0.visitStation(h,r)
local e=k2(r)
if not e then return false end
local B0,H2,n5=e.pad,x1,M1[1]
local Q9=false
local u1=a0.oneShot
local function h8()
return H2~=x1 or not a0.scriptEnabled or W2 or (d2 and a0.autoFarm)
or a0.oneShot~=u1 or (not u1 and not g0[e.master])
or not g0[e.key] or not B0.Parent or not r.Parent or l0.Character~=r.Parent or h.Health<=0
or n5~=M1[1] or B0.Parent:FindFirstChild("CostType")~=nil or B0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function Cf()
if h8() or not Bc(e) or e.pad~=B0 or not e2(e) then return end
local Q3=w3
local Cc=os.clock()
E5()
repeat
task.wait(0.2)
if h8() then return end
if e.left and e.left>0 and e.sample>Cc then
Q9=true
if e.booster and g0.followBoost then
for c0,J1 in pairs(w3) do
if J1>(Q3[c0] or 0)+1 then
a0.boost={name=c0,expires=J1,base=n5,untilTime=os.clock()+J1-xc()}
p1("Buff • "..c0)
return true
end
end
else
p1("Đã dùng "..e.short)
return true
end
end
until os.clock()-Cc>5
if Q9 then
p1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,j2=pcall(Cf)
a0.usingStation=nil
if u1 and u1==a0.oneShot then
u1.pending[e]=nil
if ok and j2 then u1.ok+=1 end
if not next(u1.pending) then P9() end
end
O9=os.clock()+1
if not ok then warn("BeeField station",j2) end
if (not ok or not j2) and (not u1 or u1==a0.oneShot or not next(u1.pending)) then
if not h8() or Q9 or (u1 and not next(u1.pending)) then e.retry=os.clock()+45 end
if not h8() then p1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local R9 = false
local function i8()
z0.stopPatrol()
a0.autoFarm = not a0.autoFarm
x1+=1
z0.reset()
if not a0.autoFarm then
local h=l0.Character and l0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
n0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
R9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
Ce(a0.autoFarm)
end
local function Df()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function A0(j1,x,y,w,h)
local f=Instance.new("Frame",j1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];G0(f,7)
if w>100 and h>28 then a0.rim(f,0.75) end
return f
end
local function o0(j1,x,y,w,h,A1,H0,n3)
local l=Instance.new("TextLabel",j1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=n3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=A1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=H0
return l
end
local k0=A0(Q2,253,231,237,32)
o0(k0,8,0,82,32,12,"Auto Quest")
local u2=V0(k0,u(139,3),u(94,26),"Danh sách ›")
u2.TextSize=12;u2.BackgroundColor3=e0[3];G0(u2,5)
local x3=A0(Q2,510,-65,338,335)
a0.shade(x3,4,1,90)
a0.rim(x3,0.42)
x3.Visible=false
local Q0=o0(x3,14,4,275,32,15,"Danh sách quest")
local g3=V0(x3,u(302,6),u(28,26),"×")
g3.TextSize=18;G0(g3,5)
local function Dc(on)
x3.Visible=on
u2.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
u2.Activated:Connect(function() Dc(not x3.Visible) end)
g3.Activated:Connect(function() Dc(false) end)
local p1=o0(x3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local s4=Instance.new("ScrollingFrame",x3)
s4.Position=u(10,40);s4.Size=u(318,263);s4.BackgroundTransparency=1
s4.BorderSizePixel=0;s4.ScrollBarThickness=4;s4.CanvasSize=u(0,0)
local w1=A0(Q2,253,99,237,127)
y0.Parent=w1
y0.Position=u(4,2);y0.Size=u(229,19)
y0.TextSize=11;y0.TextTruncate=Enum.TextTruncate.AtEnd
y0.BackgroundTransparency=1
local L0=A0(w1,124,25,1,96);L0.BackgroundColor3=e0[5]
local Ef=e0[6]
local S9=c(255,208,83)
local Ff=A0(w1,126,22,108,103)
Ff.BackgroundColor3=e0[1]
local function j8(x,y,w,i0,Ec)
o0(w1,x,y,w,11,10,i0,Ec==S9 and S9 or (x>=126 and e0[6] or Ef))
return o0(w1,x,y+11,w,14,11,"—",Ec)
end
local C4=j8(7,24,114,"Field đã chọn")
local Gf=j8(7,51,114,"Field đang farm",e0[2])
local R0=j8(7,78,114,"Quest đang làm")
local O5=o0(w1,7,112,115,13,10,"P/s —  H/s —",e0[2])
O5.RichText=true
O5.BackgroundTransparency=0
O5.BackgroundColor3=e0[1]
O5.TextXAlignment=Enum.TextXAlignment.Center
G0(O5,4)
R0.Size=u(114,22);R0.TextWrapped=true;R0.TextYAlignment=Enum.TextYAlignment.Top
local V6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
V6[i]=j8(131,24+(i-1)*25,104,k,i%2==0 and S9 or e0[2])
end
local x2,W0,t1,i3={},{},{},{}
a0.questChoices=W0
local P5={"Polar Bear","Bucko Bee","Riley Bee"}
local b3={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function k8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function T9(v0)
local S2={}
local function o4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=k8(x.Text)
if t~="" then table.insert(S2,t) end
end
end
o4(v0)
for _,x in ipairs(v0:GetDescendants()) do o4(x) end
return S2
end
local function n2() return pg:FindFirstChild("ScreenGui") end
local function W6(q)
return q.npc~=nil and table.find(P5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local l8,m8,U9
local n8,Y4={},{}
local function V9() U9=true end
local function Fc()
for _,J4 in ipairs(n8) do J4:Disconnect() end
table.clear(n8)
for _,J4 in pairs(Y4) do J4:Disconnect() end
table.clear(Y4)
end
local function I5(v)
V9()
if not Y4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
Y4[v]=v:GetPropertyChangedSignal("Text"):Connect(V9)
end
end
local function Hf(v)
V9()
if Y4[v] then Y4[v]:Disconnect();Y4[v]=nil end
end
F1.Destroying:Connect(Fc)
local function o8()
local m0=n2()
if m8 and l8 and m0 and l8:IsDescendantOf(m0) and not U9 then return m8 end
local Gc=m0 and m0:FindFirstChild("Menus")
local W9=Gc and Gc:FindFirstChild("Quests",true)
local Z4=W9 and (W9:FindFirstChild("Content",true) or W9)
local C1={}
local Hc=Z4~=l8
if Hc then
Fc()
l8=Z4
m8=nil
if Z4 then
n8[1]=Z4.DescendantAdded:Connect(I5)
n8[2]=Z4.DescendantRemoving:Connect(Hf)
end
end
if not Z4 then return C1 end
local X9=Z4:GetDescendants()
if Hc then for _,v in ipairs(X9) do I5(v) end end
local y3={}
for _,o2 in ipairs(X9) do
if o2.Name~="TitleBar" and not (o2.Name=="Title" and not o2.Parent:FindFirstChild("TitleBar") and o2.Parent.Name~="TitleBar") then continue end
local A0=o2.Parent
local c0=""
for _,s in ipairs(T9(o2)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or C1[c0] then continue end
local q={name=c0,tasks={}}
if o2:IsA("GuiObject") then
table.insert(y3,{y=o2.AbsolutePosition.Y,q=q})
end
for _,O0 in ipairs(P5) do if c0:find(O0,1,true) then q.npc=O0 end end
if not q.npc then
local Y9=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local a1=Y9 and workspace:FindFirstChild("NPCs")
if a1 and a1:FindFirstChild(Y9) then q.npc=Y9 end
end
local w1=a0.machineStats
local N0=w1 and type(w1.Quests)=="table" and w1.Quests.Active
if type(N0)=="table" then
for i0,R3 in pairs(N0) do
if type(R3)=="table" and (i0==c0 or R3.Name==c0 or R3.Title==c0) then
for _,O0 in ipairs(P5) do
if R3.NPC==O0 or R3.Giver==O0 then q.npc=O0 end
end
end
end
end
local W1,Ic=0,0
local Z9={}
for _,x in ipairs(A0:GetDescendants()) do
if x==o2 or x:IsDescendantOf(o2) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=k8(x.Text):lower():gsub(",","")
if t=="" then continue end
local Z0=x.Parent
if Z0~=A0 and not Z9[Z0] then
local p8=table.concat(T9(Z0)," "):lower():gsub(",","")
local _,n=p8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not p8:find("complete!",1,true)) or (n==0 and p8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=p8;Z9[Z0]=true
end
elseif Z9[Z0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local j2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(P5) do
if t:find(O0:lower(),1,true) then q.npc=O0;q.ready=true end
end
end
if a or j2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
W1+=1
if j2 then Ic+=1;continue end
local L0=t
if a and not t:find("%a") and x.Parent~=A0 then L0=table.concat(T9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,L0)
end
end
q.ready=q.ready or (W1>0 and W1==Ic) or c0:lower():find("complete!",1,true)~=nil
C1[c0]=q
end
table.sort(y3,function(a,b)return a.y<b.y end)
if #y3>0 and (#y3==1 or y3[1].y<y3[#y3].y) then
local t4={}
for _,x in ipairs(X9) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=k8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#y3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if y3[m].y<=y then lo=m else hi=m-1 end
end
local q1=y3[lo]
if y<=q1.y or t==q1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(P5) do
if t:find(O0:lower(),1,true) and (not q1.q.npc or q1.q.npc==O0) then
q1.q.npc=O0;q1.q.handIn=true;q1.q.ready=true
end
end
end
local Jc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Jc or t:match("^%d+%s*/") or t=="complete!" then
t4[q1]=t4[q1] or {}
table.insert(t4[q1],{y=y,t=t,action=Jc})
end
end
for q1,x2 in pairs(t4) do
table.sort(x2,function(a,b)return a.y<b.y end)
local X6={}
local Kc,T6=0,0
local W1={}
for _,Z0 in ipairs(x2) do
local t=Z0.t
if not Z0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local C0=24
local b6=""
for _,aa in ipairs(x2) do
local d=math.abs(aa.y-Z0.y)
if not aa.action and d<C0 then C0=d;b6=" "..aa.t end
end
t=t..b6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Kc+=1;continue end
if not a then T6+=1 end
if a and not W1[t] then W1[t]=true;table.insert(X6,t) end
end
if q1.q.handIn then table.clear(q1.q.tasks);q1.q.ready=true
elseif #X6==0 and Kc>0 and T6==0 and #q1.q.tasks==0 then
q1.q.ready=true
elseif #X6>0 then
q1.q.ready=false
for _,L0 in ipairs(q1.q.tasks) do
if not W1[L0] and not L0:match("^%d+%s*/") and not L0:find("complete!",1,true) and not L0:match("^collect ") and not L0:match("^defeat ") then
table.insert(X6,L0)
end
end
q1.q.tasks=X6
end
end
end
m8,U9=C1,false
return C1
end
local function f8(sp)
local q8=sp:FindFirstChild("TimerGui",true)
local o0=q8 and q8:FindFirstChild("TimerLabel",true)
if q8 and q8.Enabled and o0 and o0.Visible then
local t=k8(o0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local w1=a0.machineStats
local I1=w1 and w1.MonsterTimes
local Y0=type(I1)=="table" and tonumber(I1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if Y0 and cd and Y0>1e9 then return math.max(0,math.ceil(Y0+cd.Value-workspace:GetServerTimeNow())) end
end
local ba,r8,ca={},{},{}
local R1
local function da(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local If={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function Jf(j3)
local R4=false
local function Lc(E0)
return E0~=nil and (E0==l0 or E0==l0.Character or E0==l0.Name
or tonumber(E0)==l0.UserId or (typeof(E0)=="Instance" and l0.Character and E0:IsDescendantOf(l0.Character)))
end
for _,i0 in ipairs(If) do
local S4=j3:FindFirstChild(i0)
if S4 and S4:IsA("ValueBase") then
if not Lc(S4.Value) then return false end
R4=true
end
local v=j3:GetAttribute(i0)
if v~=nil then
if not Lc(v) then return false end
R4=true
end
end
return R4
end
local function Kf(D0)
local b0=os.clock()
local ea={}
for c0,q in pairs(D0) do
if not W0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then ea[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local Z2,z3={},{}
local function Mc(c0,f0,l2)
if not f0 or not l2 then return end
if l2==0 then
Z2[c0]=Z2[c0] or {};Z2[c0][f0]=true
else z3[c0]=math.min(z3[c0] or math.huge,l2) end
end
local a1=workspace:FindFirstChild("MonsterSpawners")
local s8
for id,f0 in pairs(b3) do
local z1=da(id)
local sp=a1 and a1:FindFirstChild(id)
local l2=sp and f8(sp)
if l2 and l2>0 then
ba[id]=b0+l2
r8[id]=nil
elseif ba[id] then
l2=math.max(0,math.ceil(ba[id]-b0))
end
if l2 and l2>0 then Mc(z1,f0,l2) end
if not ea[z1] then r8[id]=nil;continue end
if (l2 and l2>0) or r8[id] or (ca[id] or 0)>b0 or (t1[f0] or 0)>b0 then continue end
if R1 and R1.id==id then
if b0-R1.start>75 then ca[id]=b0+90 else s8=R1 end
elseif not s8 and b1[f0] then
s8={id=id,field=f0,start=b0}
end
end
R1=s8
if R1 then R1.quest=ea[da(R1.id)] end
for _,j3 in ipairs(x4:GetChildren()) do
local u0=B7(j3)
if u0 and Jf(j3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if j3.Name:lower():find(c0,1,true) then
local f0=i5(u0)
Mc(c0,f0,0)
end
end
end
end
if R1 and Z2[da(R1.id)] then R1=nil end
return Z2,z3
end
function a0.checkSpawn(h,r,f0)
if not a0.autoQuest or not R1 or R1.field~=f0 then return false end
local p=R1
local a1=workspace:FindFirstChild("MonsterSpawners")
local sp=a1 and a1:FindFirstChild(p.id)
local q0=b1[f0].pos
if sp then
local u0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if u0 then q0=u0.Position end
end
local Nc=q0-r.Position
local d=Vector3.new(Nc.X,0,Nc.Z).Magnitude
n0(y0,"Kiểm tra • "..p.id)
if d>14 then
p.arrived=nil
if not p.move or os.clock()-p.move>0.5 then
p.move=os.clock()
h:MoveTo(Vector3.new(q0.X,r.Position.Y,q0.Z))
end
else
p.arrived=p.arrived or os.clock()
if os.clock()-p.arrived>=3 then
if sp then r8[p.id]=true else ca[p.id]=os.clock()+90 end
R1=nil
end
end
return true
end
local Lf={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function Oc(t)
local f0
for f in pairs(b1) do
if t:find(f:lower(),1,true) and (not f0 or #f>#f0) then f0=f end
end
return f0
end
local function Mf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local f0=Oc(t)
if f0 then
local i,j=t:find(f0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local t3={}
for Nf in t:gmatch("%a+") do
local id=Lf[Nf]
if id then t3[tostring(id)]=true end
end
return f0 or M1[1] or "Sunflower Field",t3
end
local function Pc(D0,Z2,z3,b0)
local Y6={}
local fa,i1={},{}
local t8,s3={},nil
local ga=false
local k3,m1
local function ha(f0,t,ia)
if not f0 or not b1[f0] or (t1[f0] or 0)>b0 then return end
fa[f0]=(fa[f0] or 0)+ia
i1[f0]=i1[f0] or {}
table.insert(i1[f0],t)
if not t8[f0] or ia>t8[f0].weight then t8[f0]={name=s3,weight=ia} end
end
for c0,q in pairs(D0) do
if not W0[c0] then continue end
s3=c0
if q.ready and q.npc and (t1[q.npc] or 0)<=b0 then m1=m1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,z1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(z1,1,true) and not (z1=="rhino beetle" and t:find("rhino")) then continue end
for f0 in pairs(Z2[z1] or {}) do ha(f0,t,3) end
if z3[z1] and (not k3 or z3[z1]<k3.time) then k3={name=z1,time=z3[z1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local f0,t3=Mf(t)
if f0 then
Y6[f0]=Y6[f0] or {}
for k in pairs(t3) do Y6[f0][k]=true end
ha(f0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local f0=Oc(t)
if not f0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then f0="Rose Field"
elseif t:find("blue pollen") then f0="Pine Tree Forest"
elseif t:find("white pollen") then f0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then ga=c0 end
end
ha(f0,t,1)
end
end
end
local C0,U1=nil,0
for f0,n in pairs(fa) do
if n>U1 or (n==U1 and f0==a0.questField) then C0,U1=f0,n end
end
a0.questPetals=nil
if C0 and Y6[C0] then
local t3=Y6[C0]
local i0=C0
for i=1,11 do if t3[tostring(i)] then i0..=":"..i end end
a0.questPetals={field=C0,colors=t3,key=i0,mode=next(t3) and 3 or 1}
end
if C0 then table.sort(i1[C0]) elseif ga then return M1[1],"general",m1,k3,ga end
return C0,C0 and table.concat(i1[C0],"|"),m1,k3,C0 and t8[C0].name
end
local function Qc(D0)
for c0,q in pairs(D0) do
local f2=q.npc and i3[q.npc]
if not f2 or not W6(q) then continue end
if os.clock()>f2.expires then i3[q.npc]=nil;continue end
if (not D0[f2.old] and not f2.before[c0]) or (c0==f2.old and f2.removed and not q.ready) then
W0[f2.old]=nil;W0[c0]=true;i3[q.npc]=nil
end
end
end
local function Of(D0)
for _,O0 in ipairs(P5) do
local Rc=O0..":"
local Z6
for c0,q in pairs(D0) do
if q.npc==O0 and W6(q) then
if Z6 then Z6=nil;break end
Z6=c0
end
end
if Z6 then
local i2={}
for c0,on in pairs(W0) do
if on and not D0[c0] and c0:sub(1,#Rc)==Rc then table.insert(i2,c0) end
end
if #i2>0 then
for _,c0 in ipairs(i2) do W0[c0]=nil end
W0[Z6]=true
i3[O0]=nil
end
end
end
end
local w3,m1,x0,u3={},nil,nil,0
local a7,ja,Sc
local function K3()
if a0.talking then return end
local D0=o8()
w3=D0
a0.plannedQuest=nil
a0.questPetals=nil
Qc(D0)
Of(D0)
local g1=0
for c0 in pairs(D0) do if W0[c0] then g1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and x3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Sc~=D0 or not a7 then
Sc=D0
local q4={}
for c0 in pairs(D0) do table.insert(q4,c0) end
table.sort(q4,function(a,b)
if (W0[a]==true)~=(W0[b]==true) then return W0[a]==true end
return a<b
end)
local i0=tostring(g1).."|"..table.concat(q4,"\n")
if a7~=i0 then
for c0,b in pairs(x2) do if not D0[c0] then b:Destroy();x2[c0]=nil end end
for i,c0 in ipairs(q4) do
local b=x2[c0]
if not b then
b=V0(s4,u(0,0),u(310,34),"")
x2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;G0(b,5)
b.Activated:Connect(function()
W0[c0]=not W0[c0] or nil
a7=nil
if not W0[c0] and w3[c0] and W6(w3[c0]) then i3[w3[c0].npc]=nil end
a0.questField=nil;m1=nil;x0=nil;table.clear(t1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=W0[c0] and e0[3] or e0[4]
b.Text=(W0[c0] and "  ✓  " or "  ○  ")..c0
end
Q0.Text="Danh sách quest  ·  "..g1.."/"..#q4
s4.CanvasSize=u(0,#q4*38)
a7=i0
end
end
end
if not a0.autoQuest or not a0.autoFarm or g1==0 then
m1=nil;a0.questField=nil;x0=nil
n0(p1,not next(D0) and "Mở Quests trong game để đồng bộ" or g1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if W2 or d2 or a0.talking then
if W2 or d2 then p1.Text="Đợi nộp phấn và Balloon" end
u3=os.clock();return
end
if ja and ja(D0) then return end
for c0,q in pairs(D0) do
if W0[c0] and q.ready and q.npc and (t1[q.npc] or 0)<=os.clock() then
if not m1 then x1+=1;z0.stopPatrol() end
m1=q;a0.questField=nil;x0=nil
n0(p1,"Chờ tới NPC • "..q.npc)
return
end
end
local Z2,z3=Kf(D0)
if R1 then
a0.questField=R1.field;m1=nil;x0=nil
a0.plannedQuest=R1.quest
n0(p1,"Dò • "..R1.id)
return
end
local b0=os.clock()
local f0,b7,O0,k3,Tc=Pc(D0,Z2,z3,b0)
if f0 and (b7~=x0 or f0~=a0.questField) then x0=b7;u3=b0 end
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
if f0 and (not m0 or not b1[f0] or not Y1(m0.Position,b1[f0])) then u3=b0 end
if f0 and b7~="general" and b0-u3>90 then
t1[f0]=b0+120
f0,b7,O0,k3,Tc=Pc(D0,Z2,z3,b0)
x0=b7;u3=b0
end
a0.questField=f0;m1=O0
a0.plannedQuest=f0 and Tc or nil
local Uc=M1[1] or "Chọn field dự phòng"
n0(p1,O0 and ("Trả • "..O0.npc) or (f0 and ("Quest → "..f0) or ("Dự phòng • "..Uc)))
if k3 and not O0 and not f0 then p1.Text=string.format("%s %d:%02d · %s",k3.name,math.floor(k3.time/60),k3.time%60,f0 or Uc) end
end
local v=Vector3.new
local ka={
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
local function Pf(V1,p)
local d1,v1=1,math.huge
for i=2,#V1 do
local a=V1[i-1]
local d=V1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local Vc=p-(a+d*t)
local U1=Vc.Magnitude+math.abs(Vc.Y)
if U1<v1 then v1=U1;d1=i end
end
return d1,v1
end
local function Qf(h,r,q0,j0)
local Rf=os.clock()+6
local Wc=0
local Xc=-math.huge
while not j0() and os.clock()<Rf do
local p=r.Position
if math.abs(p.X-q0.X)>6 then return false end
local y2=h.FloorMaterial~=Enum.Material.Air
if p.Y>=q0.Y-1 and math.abs(p.Z-q0.Z)<4 then return true end
h:MoveTo(q0)
if y2 and p.Y<q0.Y-1 and os.clock()>Wc and p.Y>Xc+1 then
Xc=p.Y;Wc=os.clock()+0.5;h.Jump=true
end
N2.PreSimulation:Wait()
end
return false
end
local function Yc(q,h,r,j0,C1)
local V1=ka[q.npc]
if not V1 then return true end
local d1,v2=Pf(V1,r.Position)
if not C1 and (v2>13 or d1==2 and (r.Position-V1[1]).Magnitude<14) then
n0(y0,"Đến cửa • "..q.npc)
if not G1(h,r,V1[1],j0,3,false) then return false end
d1=2
elseif C1 then
if v2>24 then return false end
if (r.Position-V1[#V1]).Magnitude<21 then d1=#V1 else d1-=1 end
end
local Sf=C1 and -1 or 1
for i=d1,C1 and 1 or #V1,Sf do
if j0() then return false end
n0(y0,(C1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#V1)
local q0=V1[i]
local ok=false
for D5=1,2 do
if j0() then return false end
if not C1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=Qf(h,r,q0,j0)
else
ok=G1(h,r,q0,j0,2.5,true,true)
end
if ok then break end
if not j0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function N0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and W0[q.name] and not d2 and not W2
end
local function Tf(h,r,B0,j0)
if (r.Position-B0.Position).Magnitude<7 then return true end
if g0.air and r.Position.Y<95 then a0.airTravel(h,r,B0.Position,"Polar Bear",j0) end
if j0() then return false end
if r.Position.Y<60 then
if not G1(h,r,WP.cong_15,j0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if j0() or not G1(h,r,p,j0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not G1(h,r,WP.chan_doc_mountain,j0,4,false) then return false end
if not G1(h,r,WP.giua_doc_mountain,j0,3,true,true) then return false end
end
if r.Position.Z< -162 and not G1(h,r,WP.giua_doc_mountain_2,j0,3,false,true) then return false end
if r.Position.Z< -130 and not G1(h,r,WP.giua_doc_mountain_3,j0,3,false,true) then return false end
if r.Position.Z< -100 and not G1(h,r,WP.giua_doc_mountain_4,j0,3,false,true) then return false end
return G1(h,r,B0.Position,j0,3,false,true)
end
local function la(S1,O0)
if not S1 or not S1:IsA("GuiObject") or not S1.Visible then return end
local e2,l3,o1
local t4={}
for _,v in ipairs(S1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local v0=v
while v0 and v0~=S1 and (not v0:IsA("GuiObject") or v0.Visible) do v0=v0.Parent end
if v0~=S1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==O0:lower():gsub("^gifted ","") then l3=true end
if t:lower():find("click to continue",1,true) then
e2=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then o1=true end
table.insert(t4,t)
end
end
if #t4==0 and not e2 then return end
local g2=S1:FindFirstChild("ButtonOverlay") or S1:FindFirstChild("ButtonOverlay",true)
if g2 and (not g2:IsA("GuiButton") or not g2.Visible) then g2=nil end
return S1,l3 and not o1 and (e2 or g2),table.concat(t4,"\n"),l3,g2
end
local c7,Q5=nil,0
local function u8(m0,O0)
if not m0 then return end
local v8=m0:FindFirstChild("NPC")
local d,p,L0,m,o=la(v8,O0)
if m and p then return d,p,L0,m,o end
if c7 and c7.Parent then
local v0=c7
while v0 and v0:IsA("GuiObject") and v0.Visible do
local N1,U0,S3,ok,g2=la(v0,O0)
if ok and U0 then return N1,U0,S3,ok,g2 end
v0=v0.Parent
end
end
if (v8 and v8:IsA("GuiObject") and not v8.Visible and not a0.talking) or not m0.GetDescendants or os.clock()<Q5 then return d,p,L0,m,o end
Q5=os.clock()+1.2
for _,v in ipairs(m0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local v0=v.Parent
local x5=true
while v0 and v0~=pg do
if (v0:IsA("GuiObject") and not v0.Visible) or (v0:IsA("ScreenGui") and not v0.Enabled) then x5=false;break end
v0=v0.Parent
end
if not x5 then continue end
v0=v.Parent
while v0 and v0:IsA("GuiObject") do
local N1,U0,S3,ok,g2=la(v0,O0)
if ok then
c7=v0
return N1,U0,S3,ok,g2
end
v0=v0.Parent
end
c7=v.Parent
d=d or v.Parent
end
return d,p,L0,m,o
end
local function Uf(S1,e2,g2,D5,O0,P1)
if not A2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local Zc=game:GetService("GuiService"):GetGuiInset()
dx,dy=Zc.X or 0,Zc.Y or 0
end)
local function ma(x,y)
for _,R5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if R5==S1 or R5:IsDescendantOf(S1) then return true end
if R5.Active or R5:IsA("GuiButton") or R5:IsA("TextBox") then
return false,"Vướng "..R5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function ad(E1)
if not E1 or E1.AbsoluteSize.X<1 or E1.AbsoluteSize.Y<1 then return end
local p=E1.AbsolutePosition+E1.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,a5=ma(x,y)
if ok then
if D5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and a5=="Chưa khớp tọa độ" then
local Vf,na=ma(x+dx,y+dy)
if Vf then return x+dx,y+dy,x+dx,y+dy end
a5=na
end
return nil,a5
end
local d1=(D5~=1 and g2) or e2
local x,y,mx,my=ad(d1)
if not x and g2 and g2~=e2 then
local ax,ay,bx,by=ad(d1==e2 and g2 or e2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() A2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or w2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,na=ma(x,y)
if not ok then return false,na end
local Z2,K1,R0,l3=u8(n2(),O0)
if R0~=P1 or Z2~=S1 or not l3 or not K1 then return false,"UI đã đổi" end
A2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
A2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function bd(q,h,r)
local L5,_,_,l3=u8(n2(),q.npc)
local d7=L5 and l3
local a1=workspace:FindFirstChild("NPCs")
local O0=a1 and a1:FindFirstChild(q.npc)
local B0=O0 and O0:FindFirstChild("Platform")
if B0 and not B0:IsA("BasePart") then B0=nil end
if not d7 and not B0 then p1.Text="Thiếu bệ • "..q.npc;return end
local C3=os.clock()+120
local z2=d7
local b5
local function j0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not W0[q.name]
or not r.Parent or l0.Character~=r.Parent or h.Health<=0 then return true end
if z2 then return false end
return not N0(q) or (not d7 and not B0.Parent) or os.clock()>C3
end
local function r0(S3)
n0(p1,S3)
n0(y0,S3)
end
r0("Đến bệ • "..q.npc)
if d7 then
r0("Tiếp tục thoại • "..q.npc)
elseif L5 then
n0(p1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not Tf(h,r,B0,j0) then return end
elseif ka[q.npc] then
if (r.Position-B0.Position).Magnitude>=7 then
if not Yc(q,h,r,j0,false) or j0() then return end
if not G1(h,r,B0.Position,j0,3,true,true) then return end
end
elseif not r9(h,r,{},B0.Position,"Trả quest • "..q.npc,j0) then return end
if j0() then return end
if not d7 then r0("Kiểm tra E • "..q.npc) end
C3=os.clock()+40
local c5=W6(q)
local Q3={}
for c0 in pairs(o8()) do Q3[c0]=true end
local T3,oa,dd=0,0,false
local pa=false
local qa,w8,d5=nil,0,0
while not j0() do
task.wait(0.35)
if j0() then return end
if w2:GetFocusedTextBox() then r0("Đang nhập chữ");continue end
local m0=n2()
if not m0 then b5=nil;r0("Chờ ScreenGui");continue end
local K1=m0:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox",true)
local S1,e2,P1,l3,g2=u8(m0,q.npc)
if z2 and not S1 then
local N1=m0:FindFirstChild("NPC")
if N1 and N1:IsA("GuiObject") and N1.Visible then
b5=nil
r0("Chờ câu tiếp • "..q.npc)
continue
end
b5=b5 or os.clock()
if os.clock()-b5<3 then
r0("Xác nhận đóng • "..q.npc)
continue
end
z2=false
if j0() then return end
end
if S1 then
z2=true
b5=nil
C3=os.clock()+40
if not l3 then
r0("Chờ đóng hội thoại khác")
continue
end
if T3==0 then
T3=1
if c5 then i3[q.npc]={old=q.name,before=Q3,expires=os.clock()+120} end
end
if c5 and i3[q.npc] then i3[q.npc].expires=os.clock()+120 end
oa=os.clock()+1
if P1~=qa then
r0("Đọc thoại • "..q.npc)
qa,w8,d5=P1,os.clock()+0.2,0
continue
end
if not e2 then r0("Chờ nút • "..q.npc);continue end
if d5>=3 then
r0("Thử lại thoại • "..q.npc)
if os.clock()<w8+2 then continue end
d5=0
end
if os.clock()>=w8 then
local ok,ed,a5=pcall(Uf,S1,e2,g2,d5,q.npc,P1)
if ok and ed then
d5+=1
r0("Click "..d5.." • "..q.npc)
elseif not ok then
r0("Lỗi click • "..q.npc)
warn("BeeField NPC click",ed)
d5+=1
else
r0(a5.." • "..q.npc)
end
w8=os.clock()+1.5
end
elseif not B0 or not B0.Parent or (r.Position-B0.Position).Magnitude>=8 then
return
elseif os.clock()>oa then
qa=nil
local D0=o8()
if T3>0 then
if not c5 and not D0[q.name] then return end
if c5 then
local f2=i3[q.npc]
if not D0[q.name] and f2 then f2.removed=true end
for c0,sa in pairs(D0) do
if sa.npc==q.npc and W6(sa) and ((not Q3[c0] and not D0[q.name]) or
(c0==q.name and f2 and f2.removed and not sa.ready)) then
r0("Đã nhận • "..q.npc)
return
end
end
if pa then
r0("Chờ quest mới • "..q.npc)
continue
end
if not D0[q.name] then
r0("Nhận tiếp • "..q.npc)
end
end
if D0[q.name] or not c5 then
r0("Chưa thấy thoại • "..q.npc)
if T3>=2 or dd or not D0[q.name] or not D0[q.name].ready then continue end
if not r1 or not K1.Visible or not r1.Text:lower():find("talk") then continue end
dd=true;T3=0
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
if T3>=2 then r0("Chờ quest mới • "..q.npc);continue end
if T3==0 then
if not D0[q.name] or not D0[q.name].ready then return end
if c5 then i3[q.npc]={old=q.name,before=Q3,expires=os.clock()+120} end
end
pa=T3>0 and c5
r0((pa and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
z2=true;b5=nil
E5();T3+=1;oa=os.clock()+2
end
end
end
local e7={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=m1
local e5=a0.retryQuest
if e5 then
if not N0(e5) or not w3[e5.name] or not w3[e5.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(t1[e5.npc] or 0) then
n0(p1,"Thử lại • "..e5.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or e5
end
end
if not q or not N0(q) then return false end
m1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,Y2=pcall(bd,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and W0[q.name]
and r.Parent and l0.Character==r.Parent and h.Health>0 do
local m0=n2()
local N1=m0 and m0:FindFirstChild("NPC")
if not N1 or not N1:IsA("GuiObject") or not N1.Visible then break end
n0(p1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,Y2=pcall(bd,q,h,r)
end
local ta=false
local Wf,f7=pcall(o8)
if Wf then
local f2=i3[q.npc]
ta=(not f7[q.name] and (next(f7)~=nil or (f2 and f2.removed))) or
(f2 and f2.removed and f7[q.name] and not f7[q.name].ready)
end
if ta and ka[q.npc] and N0(q) and l0.Character==r.Parent and h.Health>0 then
local C3=os.clock()+45
local function Xf()
return not N0(q) or not r.Parent or l0.Character~=r.Parent or h.Health<=0 or os.clock()>C3
end
local Yf,j2=pcall(Yc,q,h,r,Xf,true)
if not Yf or not j2 then p1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if ta then
e7[q.name]=nil
t1[q.npc]=nil
Qc(f7)
pcall(K3)
elseif N0(q) then
e7[q.name]=(e7[q.name] or 0)+1
if e7[q.name]>=3 then
e7[q.name]=nil
t1[q.npc]=os.clock()+30
n0(p1,"Chưa trả được • "..q.npc)
else
t1[q.npc]=os.clock()+4
a0.retryQuest=q
n0(p1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",Y2) end
return true
end
ja=function(D0)
if a0.talking then return true end
local m0=n2()
for c0,q in pairs(D0) do
if not W0[c0] or not q.ready or not q.npc then continue end
local S1,_,_,l3=u8(m0,q.npc)
if not S1 or not l3 then continue end
local M0=l0.Character
local h=M0 and M0:FindFirstChildOfClass("Humanoid")
local r=M0 and M0:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
x1+=1
z0.stopPatrol()
m1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,G3=c3(k0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then i8() end
if not on then a0.questPetals=nil;a0.questField=nil;m1=nil;x0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) a7=nil;G3(on) end
task.spawn(function()
local M2=a0.formatAmount
local function fd(H0)
local a8,Zf=H0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local E0=tonumber(a8)
if E0 then return E0*(({k=1e3,m=1e6,b=1e9,t=1e12})[Zf] or 1) end
end
local S5,Q5={},0
local gd,x8,U2=nil,{},{}
local function hd()
for _,v in ipairs(U2) do v:Disconnect() end
table.clear(U2);table.clear(x8);table.clear(S5)
end
F1.Destroying:Connect(hd)
local function jd(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then x8[v]=true end
end
local function ag(m0,b0)
if not m0 or not m0.Enabled then return end
if m0~=gd then
hd()
gd=m0;Q5=0
U2[1]=m0.DescendantAdded:Connect(jd)
U2[2]=m0.DescendantRemoving:Connect(function(v) x8[v]=nil end)
for _,v in ipairs(m0:GetDescendants()) do jd(v) end
end
if (not S5[1] or not S5[2]) and b0>=Q5 then
Q5=b0+1
local kd=m0.AbsoluteSize.X/2
for v in pairs(x8) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-kd)>370 then continue end
if fd(v.ContentText) then
local y1=d0.X+v.AbsoluteSize.X/2<kd and 2 or 1
S5[y1]=v
end
end
end
local function N5(i)
local v=S5[i]
if not v or not v:IsDescendantOf(m0) then S5[i]=nil;return nil end
local v0=v
while v0 and v0~=m0 do
if v0:IsA("GuiObject") and not v0.Visible then return 0 end
v0=v0.Parent
end
return fd(v.ContentText) or 0
end
return N5(1),N5(2)
end
local at=os.clock()
local T5,U5
local ld,md,ua,va=0,0,0,0
local nd
while a0.scriptEnabled do
local b0=os.clock()
local od=a0.autoFarm and not W2 and not a0.usingStation
local E1=od and not d2 and not a0.talking and a0.field()
local M0=E1 and l0.Character
local m0=M0 and M0:FindFirstChild("HumanoidRootPart")
local J0=m0 and M0:FindFirstChildOfClass("Humanoid")
local f0=J0 and J0.Health>0 and Y1(m0.Position,b1[E1]) and E1
if f0 and f0==nd then
local M5=b0-at
if T5 then ld+=T5*M5; ua+=M5 end
if U5 then md+=U5*M5; va+=M5 end
end
nd=f0
at=b0
if a0.updateStats then a0.updateStats() end
T5,U5=ag(n2(),b0)
if T5 then a0.peakPollen=math.max(a0.peakPollen or 0,T5) end
if U5 then a0.peakHoney=math.max(a0.peakHoney or 0,U5) end
if not a0.minimized and a0.activeTab=="farm" then
local g7
if od and a0.autoQuest then
if a0.talking then g7=a0.dialogQuest
elseif not d2 and a0.questField and not m1 then g7=a0.plannedQuest end
end
n0(C4,M1[1] or "Chưa chọn")
n0(Gf,f0 or "Không farm")
n0(R0,g7 and W0[g7] and g7 or "Không làm")
n0(O5,'P/s '..M2(T5)..'  <font color="#FFD053">H/s '..M2(U5)..'</font>')
n0(V6[1],M2(ua>0 and ld/ua))
n0(V6[2],M2(va>0 and md/va))
n0(V6[3],M2(a0.peakPollen));n0(V6[4],M2(a0.peakHoney))
end
task.wait(0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(W0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,Y2=pcall(K3)
if not ok then
a0.questField=nil;m1=nil;p1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",Y2) end
end
end
task.wait(1)
end
end)
end
Df()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (W2 and 0.15 or 0.05) or (g0.standalone and (g0.red or g0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or g0.autoBooster or g0.autoDispenser then
local M0=l0.Character
local h=M0 and M0:FindFirstChildOfClass("Humanoid")
local r=M0 and M0:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if g0.standalone and (g0.red or g0.mobs) and not W2 then
local c=l0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not w2:GetFocusedTextBox() then
local _,f=i5(r)
if not z0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local M0 = l0.Character
if not M0 then continue end
local s0 = M0:FindFirstChild("HumanoidRootPart")
local J0 = M0:FindFirstChild("Humanoid")
if not s0 or not J0 or J0.Health <= 0 then continue end
if a0.talking then continue end
if not R9 then
R9 = true
Vb(J0, s0)
end
if d2 then
if W2 then continue end
W2 = true
local cg=b1[a0.field()]
local H2=x1
task.spawn(function()
local ok, Y2 = pcall(function()
local c2 = l0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local A3 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not A3 or A3.Health <= 0 then return end
local K7,f4,dg=a0.bagTrip(h2,A3,cg)
local function pd()
return H2~=x1 or not a0.autoFarm or not a0.scriptEnabled or l0.Character~=c2 or not h2.Parent or A3.Health<=0
end
if not f4(pd) then return end
local G2 = l0:FindFirstChild("SpawnPos")
if not G2 or (G2.Value.Position - x6).Magnitude < 1 then
Vb(A3, h2)
G2 = l0:FindFirstChild("SpawnPos")
if not G2 or (G2.Value.Position - x6).Magnitude < 1 then
n0(y0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local F0 = G2.Value.Position
local function V5()
return pd() or K7() or (not d2 and not g0.balloon)
end
if V5() then return end
local function eg()
local c = l0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - F0).Magnitude <= 50 then return {} end
local qd = Sa(h) or (#M1 > 0 and a0.field() or nil)
return qd and Ie(qd, h.Position) or {}
end
a0.airTravel(A3,h2,F0,"Hive",V5)
if V5() then return end
if not r9(A3,h2,eg(),F0,"🍯 Full → về hive",V5) then return end
if V5() or (h2.Position-F0).Magnitude>8 then return end
dg()
A3:MoveTo(h2.Position)
local fg=8
local gg  = 8
local hg = 6
local ig     = 3
local rd = y4.Value
local y8 = 0
local sd  = gg
local wa    = 0
n0(y0,"Đang nộp phấn...")
task.wait(0.25)
if V5() then return end
if L9()~="running" then E5() end
local h7,e1
local td=os.clock()
while task.wait(0.25) do
if H2~=x1 or not a0.scriptEnabled or not a0.autoFarm or l0.Character~=c2
or not h2.Parent or A3.Health<=0 then return end
if (h2.Position-F0).Magnitude>fg+2 then
h7=nil
A3:MoveTo(F0)
n0(y0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local W4=y4.Value
local V2
if g0.balloon then V2=tc(F0) end
local j2
j2,h7=vf(W4,g0.balloon,V2,b0,h7)
if j2 then
d2=false
n0(y0,"Đã nộp xong • Quay lại ruộng")
break
end
local i1=W4<rd or (V2 and e1 and V2<e1)
rd,e1=W4,V2
if i1 then
y8=0; wa=0; sd=hg
else
y8+=0.25
end
local o0="Phấn "..math.floor(W4)
if g0.balloon then
o0..="  •  Balloon "..(V2 and tostring(V2) or "chưa đọc được")
if h7 then o0..="  •  Xác nhận hết" end
end
n0(y0,o0)
if not h7 and y8>=sd and b0-td>=8 then
local e2=L9()
if e2=="start" or (W4>0 and e2==nil and wa<ig) then
E5(); td=b0; wa+=1; y8=0
elseif e2~="running" then
n0(y0,o0.."  •  Kiểm tra nút E")
end
end
end
end)
if not ok then
warn("❌ Lỗi khi nộp phấn:", Y2)
end
W2 = false
end)
continue
end
if W2 then continue end
if a0.turnQuest(J0,s0) then continue end
if a0.visitStation(J0,s0) then continue end
if not a0.field() then
n0(y0,"Chưa chọn field nào")
J0:MoveTo(s0.Position)
continue
end
if a0.field() ~= Yb then
Yb = a0.field();N7=true;a0.middleRoot=nil
z0.reset()
table.clear(t5)
table.clear(E4)
end
local I0, h1 = Ub()
if not Y1(s0.Position,h1) then I0=nil end
if I0 then a0.middleRoot=nil end
if I0 and a0.checkSpawn(J0,s0,I0) then continue end
if not I0 then
local a3, xa = Ub()
if not a3 then
n0(y0,"Không tìm thấy field")
continue
end
if Y1(s0.Position, xa) then continue end
local y6   = xa.pos
local T2 = function() return not a0.autoFarm or d2 or a0.field()~=a3 end
if a3~="Pepper Patch" or a0.middleRoot~=s0 or a0.middleTrip~=x1 then
a0.airTravel(J0,s0,y6,a3,T2)
end
if T2() or not s0.Parent or J0.Health<=0 then continue end
if Y1(s0.Position,xa) then z0.reset();continue end
if a0.route35(J0,s0,a3,y6,T2) or T2() then continue end
if (a3=="Pepper Patch" or a3=="Coconut Field") and (s0.Position.Y<66 or s0.Position.Z<423 or a0.middleRoot==s0) then task.wait(0.35);continue end
local S0      = nil
local ya = Sa(s0)
if ya and ya ~= a3 then
S0 = Ge(ya, a3, s0.Position)
end
if not S0 then
S0 = He(a3, s0.Position)
end
r9(J0, s0, S0, y6,
"→ Đến field: " .. a3, T2,a3=="Stump Field")
continue
end
if z0.step(J0,s0,h1) then z0.stopPatrol(); continue end
We(J0, s0, h1, I0)
if not a0.autoFarm or d2 or a0.field()~=I0 or not s0.Parent or J0.Health<=0 then z0.stopPatrol();continue end
local E1, c0, za = Z7(s0, h1, nil)
if not E1 then
n0(y0,"[" .. I0 .. "] Đang di chuyển trong ruộng")
z0.patrol(J0,s0,h1)
continue
end
z0.stopPatrol()
local H2=x1
local ud,Aa,H4=os.clock()+0.05,0,0
local e1,C0,i1,vd,wd
local function M4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local D3=math.clamp(J0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local q0=Vector3.new(q.X+dx*D3,d0.Y,q.Z+dz*D3)
if not Y1(q0,h1) or not z0.safe(d0,q0) then q0=q end
J0:MoveTo(q0)
vd,wd=q,b0
end
local function z8(t,n,X1)
E1,c0,za=t,n,X1
H4=os.clock()
Aa=H4+0.1
e1,C0,i1=s0.Position,math.huge,H4
M4(e1,t.Position,H4)
n0(y0,"["..I0.."] "..n..(X1 and " ?" or ""))
end
z8(E1,c0,za)
while a0.scriptEnabled do
N2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or x1~=H2 or d2
or a0.field()~=I0 or not s0.Parent or J0.Health<=0 or l0.Character~=M0 then break end
if a0.stationDue(s0) then break end
local b0=os.clock()
local d0=s0.Position
if not Y1(d0,h1) then break end
local A8=not i4.allowed(E1,b0)
local j4,B8=false,false
if not A8 then
local q=E1.Position
local dx,dz=d0.X-e1.X,d0.Z-e1.Z
local C5=dx*dx+dz*dz
local u=1
if C5>0.0001 and C5<400 then
u=math.clamp(((q.X-e1.X)*dx+(q.Z-e1.Z)*dz)/C5,0,1)
end
local x,z=e1.X+u*dx-q.X,e1.Z+u*dz-q.Z
local y=e1.Y+u*(d0.Y-e1.Y)-q.Y
local D1=x*x+z*z
j4=D1+y*y<16 or (D1<2.25 and math.abs(y)<5)
B8=not Y1(q,h1) or not z0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<C0-0.4 then C0,i1=d,b0 end
if not j4 and not B8 and b0-wd>=0.14 and
((vd-q).Magnitude>1.5 or b0-i1>=0.14) then M4(d0,q,b0) end
end
e1=d0
local xd=b0-H4>De or b0-i1>0.38
local C8=A8 or j4 or B8 or xd
if A8 or j4 then
if j4 then i4.mark(E1,true) end
z0.tokenTurn()
end
if xd and not (A8 or j4 or B8) then i4.mark(E1,false) end
local i7
if C8 or b0>=ud then
ud=b0+0.05
if z0.step(J0,s0,h1,C8 and E1 or nil) then break end
i7=z0.preferred
end
if not C8 and i7 and i7[1]~=E1 then
z8(i7[1],i7[2],true)
elseif C8 then
local t,n,p=Z7(s0,h1,E1)
if not t then
n0(y0,"["..I0.."] Đang di chuyển trong ruộng")
z0.patrol(J0,s0,h1)
break
end
z8(t,n,p)
elseif not za and b0>=Aa then
Aa=b0+0.1
local t,n,p=Z7(s0,h1,E1)
if t and p then z8(t,n,p) end
end
end
end
end)
a4.MouseButton1Click:Connect(i8)
a0.connect(w2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or w2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then i8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local P1=a0.statsPage
local u=UDim2.fromOffset
local D8=Color3.fromRGB(255,208,83)
local E8=Color3.fromRGB(110,215,137)
local jg=Color3.fromRGB(255,93,69)
local function r1(x,y,w,h,c)
local b=Instance.new("Frame",P1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function o3(x,y,w,t,c,kg)
local b=d6(P1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=kg and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local u4={}
for i,x in ipairs({9,254}) do
local A0=r1(x,7,237,62)
G0(A0,6)
a0.shade(A0,4,7,70)
a0.rim(A0,0.7)
local c1=o3(x+8,29,32,i==1 and "🍯" or "🕒",e0[2])
c1.TextSize=23
for j,o0 in ipairs(i==1 and {"Honey 60 phút","Trung bình / giờ","Balloon trung bình"} or {"Honey hiện có","Honey cả phiên","Thời gian chạy"}) do
local y=12+17*(j-1)
o3(x+42,y,110,o0)
u4[#u4+1]=o3(x+150,y,79,"—",(j==3 and e0[2] or D8),true)
end
end
local Ba,Ca={},{}
for i,y in ipairs({76,170}) do
local bg=r1(9,y,482,89,e0[1])
G0(bg,6)
o3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and D8 or E8)
Ca[i]=o3(245,y+2,237,"",nil,true)
for k=0,2 do
local L0=r1(18,y+21+24*k,464,1,e0[5])
L0.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
o3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
Ba[i]={}
for j=1,120 do
local x=math.floor((j-1)*464/120)
local b=r1(18+x,y+69,math.floor(j*464/120)-x,0,E8)
b.AnchorPoint=Vector2.new(0,1)
Ba[i][j]={b=b,w=math.floor(j*464/120)-x}
end
end
local function A7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local M2=a0.formatAmount
local F8={}
for i=1,120 do F8[i]={id=-1} end
local X0=os.clock()
local Y0,yd,zd=X0,0,X0
local f5=s7:FindFirstChild("Honey")
local e1=f5 and f5.Value
local Da,Ad,g1=0,0,0
local I1,Bd,d1,A1,Ea={},{},1,0,0
local function lg(id)
local j7=0
for _,b in ipairs(F8) do
if b.id>=0 and b.id>id-120 then j7=math.max(j7,b.gain/b.time) end
end
n0(Ca[1],"Đỉnh  "..M2(j7).."/s")
n0(Ca[2],"100%")
for j=1,120 do
local n=id-120+j
local b=F8[n%120+1]
local mg=n>=0 and b.id==n
for i=1,2 do
local r=0
if mg then
if i==1 then r=j7>0 and b.gain/b.time/j7 or 0
else r=b.fill/b.time end
end
local o2=Ba[i][j]
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if o2.h~=h then
o2.b.Size=u(o2.w,h)
o2.h=h
o2.b.BackgroundColor3=i==1 and (r>=0.7 and D8 or E8) or (r>=0.85 and jg or r>=0.55 and D8 or E8)
end
end
end
end
function a0.updateStats(B4)
local b0=os.clock()
local dt=b0-Y0
if dt<1 and not B4 then return end
local G8=b0-X0
local id=math.max(0,math.ceil(G8/30)-1)
if dt>=1 then
Y0=b0
if not f5 or not f5.Parent then f5=s7:FindFirstChild("Honey") end
local E0=f5 and f5.Value
local k7=E0 and e1 and math.max(0,E0-e1) or 0
e1=E0
Da+=k7
while A1>0 and b0-I1[d1]>=3600 do
Ea-=Bd[d1]
d1=d1%3601+1
A1-=1
end
if k7>0 then
local Cd=(d1+A1-1)%3601+1
I1[Cd]=b0;Bd[Cd]=k7
A1+=1;Ea+=k7
end
local b=F8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=k7
local Dd=a6.Value
if Dd>0 then b.fill+=math.clamp(y4.Value/Dd,0,1)*dt end
if b0>=zd then
zd=b0+15
local d0=l0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-x6).Magnitude>1 then
local ok,v=pcall(tc,d0.Value.Position)
if ok and v and v>0 then Ad+=v;g1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
n0(u4[4],M2(e1))
n0(u4[5],M2(e1 and Da))
n0(u4[6],A7(G8))
if B4 or b0>=yd then
yd=b0+5
n0(u4[1],M2(e1 and Ea))
n0(u4[2],M2(e1 and G8>0 and Da*3600/G8 or nil))
n0(u4[3],M2(g1>0 and Ad/g1 or nil))
lg(id)
end
end
end
V3="Settings"
local l7="bss_field_v3_"..tostring(l0.UserId)..".json"
local H8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function Fa(k9)
if H8 and not k9 then return false end
g0.hold=g0.hold or 0.18
if not writefile then return false end
local p0={version=3,themeName=a0.themeName,userId=l0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
khoangcachpart=a0.khoangcachpart,autoSp=y7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=M1[1],discovered=table.clone(k1.extra),tokenPriority={},misc=table.clone(g0),panel=a0.farmPanel}
for _,t in ipairs(X3) do p0.tokenPriority[t.id]=t.priority end
local ok,Y2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(l7) then return end
local L1=J8:JSONEncode(p0)
writefile(l7,L1)
a0.savedData=J8:JSONDecode(L1)
end)
if not ok then warn(Y2) end
return ok
end
local function og()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local S0=isfile(l7) and l7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(S0) then
local L1=readfile(S0)
local Ed=J8:JSONDecode(L1)
if S0==l7 then a0.savedData=Ed end
return Ed
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=l0.UserId then return nil end
return p0
end
local function qg(p0)
if not p0 then return false end
a0.applyTheme(p0.themeName)
local function Ga(x,i2,rg)
return type(x)=="number" and math.clamp(x,1,rg) or i2
end
a0.walkSpeed=Ga(p0.walkSpeed,a0.walkSpeed,X5.maxWalkSpeed)
a0.jumpPower=Ga(p0.jumpPower,a0.jumpPower,X5.maxJumpPower)
a0.khoangcachpart=Ga(p0.khoangcachpart,a0.khoangcachpart,50)
l5.Text=tostring(a0.walkSpeed); m5.Text=tostring(a0.jumpPower); i6.Text=tostring(a0.khoangcachpart)
a0.movementReady=false
a0.setOutsideOnly(p0.outsideOnly==true)
a0.setSpeed(p0.speedOn~=false)
a0.setJump(p0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local m7=type(p0.misc)=="table" and p0.misc or {}
g0.hold=m7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(m7)
for k,G3 in pairs(ui.set) do G3(m7[k]==true or (k=="air" and m7.air==nil)) end
for k,m6 in pairs(ui.boxes) do m6(m7[k]) end
pe(p0.autoSp==true)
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
if b1[p0.selectedField] then table.insert(M1,p0.selectedField) end
for c0,b in pairs(w7) do b.BackgroundColor3=c0==M1[1] and W3 or p2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then k1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,b in ipairs(s2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=X3[b.LayoutOrder]
if t and type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
Y5[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and W3 or p2
end
end
end
local r4=p0.panel~="field"
a0.farmPanel=r4 and "token" or "field"
s2.Visible=r4;t2.Visible=not r4
C2.BackgroundColor3=r4 and o7 or p2
D2.BackgroundColor3=r4 and p2 or p7
N7=true
z0.reset()
return true
end
do
local u=UDim2.fromOffset
do
local i0="BeeFieldRenderMode61"
local u2=V0(Q1,u(18,6),u(222,30),"Giảm render  ▾")
u2.TextSize=13
local O1=workspace:GetAttribute(i0)
local function z2(U3)
u2.Text="Render  ·  Mức "..U3.."  •  Đã khóa"
u2.Active=false
u2.AutoButtonColor=false
end
if O1 then
z2(O1)
else
local k0=Instance.new("Frame",Q1)
a0.renderMenu=k0
k0.Position=u(10,38);k0.Size=u(476,222)
k0.ZIndex=55;k0.BorderSizePixel=0;k0.Active=true;k0.Visible=false
G0(k0);a0.shade(k0,7,1,78);a0.rim(k0,0.42)
local o6=B1(k0,14,6,450,25,"Chọn một mức • Chỉ khôi phục khi rời game rồi vào lại",true)
o6.ZIndex=56
local x2={}
local o1
local f4=V0(k0,u(246,176),u(216,34),"Áp dụng")
local c4=V0(k0,u(14,176),u(218,34),"Đóng")
f4.ZIndex=56;c4.ZIndex=56
local function Ha(i)
o1=i
for j,b in ipairs(x2) do b.BackgroundColor3=j==i and e0[3] or e0[4] end
f4.Text=i and ("Xác nhận mức "..i) or "Chọn mức trước"
f4.BackgroundColor3=i and e0[3] or e0[5]
end
for i,t in ipairs({"1   •   Nhẹ     |     Tắt bóng và hậu kỳ","2   •   Mạnh     |     Ẩn cảnh vật và hiệu ứng, giữ nhân vật","3   •   Tối đa     |     Tắt dựng hình 3D, giữ giao diện"}) do
local b=V0(k0,u(14,32+46*(i-1)),u(448,40),t)
b.ZIndex=56;b.TextSize=13
x2[i]=b
b.Activated:Connect(function() Ha(i) end)
end
local function sg(U3)
if U3==3 then
local ok,S2=pcall(function() return N2:Set3dRenderingEnabled(false) end)
return ok and S2~=false
end
local Ia=game:GetService("Lighting")
local function Ja(v)
if v:IsA("PostEffect") then v.Enabled=false end
end
Ia.GlobalShadows=false
for _,v in ipairs(Ia:GetChildren()) do Ja(v) end
Ia.ChildAdded:Connect(Ja)
if U3==2 then
local function Fd(v)
if v:IsA("BasePart") then
local M0=l0.Character
if not M0 or not v:IsDescendantOf(M0) then v.LocalTransparencyModifier=1 end
elseif v:IsA("ParticleEmitter") or v:IsA("Beam") or v:IsA("Trail") or v:IsA("Light") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("Highlight") then
v.Enabled=false
elseif v:IsA("PostEffect") then Ja(v) end
end
workspace.DescendantAdded:Connect(Fd)
task.spawn(function()
local k4=workspace:GetDescendants()
for i,v in ipairs(k4) do
if v.Parent then pcall(Fd,v) end
if i%300==0 then task.wait() end
end
end)
end
return true
end
u2.Activated:Connect(function()
if workspace:GetAttribute(i0) then return end
a0.themeMenu.Visible=false
Ha(nil)
k0.Visible=not k0.Visible
end)
c4.Activated:Connect(function() k0.Visible=false end)
f4.Activated:Connect(function()
if not o1 or workspace:GetAttribute(i0) then return end
local U3=o1
local ok,j2=pcall(sg,U3)
if not ok or not j2 then
o6.Text="Không áp dụng được mức "..U3..". Hãy chọn mức khác."
Ha(nil)
return
end
workspace:SetAttribute(i0,U3)
z2(U3)
k0.Visible=false
end)
end
end
do
local v4={{"Thanh Lam",table.clone(e0)},
{"Tử Sắc",{Color3.fromRGB(16,12,27),Color3.fromRGB(242,236,255),Color3.fromRGB(96,60,145),Color3.fromRGB(37,28,56),Color3.fromRGB(73,55,97),Color3.fromRGB(188,176,209),Color3.fromRGB(25,19,39),Color3.fromRGB(198,154,255)}},
{"Huyết Đỏ",{Color3.fromRGB(18,13,20),Color3.fromRGB(255,239,238),Color3.fromRGB(140,45,54),Color3.fromRGB(48,27,36),Color3.fromRGB(87,48,59),Color3.fromRGB(205,176,182),Color3.fromRGB(33,19,27),Color3.fromRGB(255,129,117)}},
{"Hoàng Kim",{Color3.fromRGB(16,15,17),Color3.fromRGB(255,245,221),Color3.fromRGB(119,81,28),Color3.fromRGB(42,36,31),Color3.fromRGB(81,69,49),Color3.fromRGB(205,191,158),Color3.fromRGB(28,25,23),Color3.fromRGB(255,212,119)}},
{"Lục Ngọc",{Color3.fromRGB(7,20,19),Color3.fromRGB(230,255,244),Color3.fromRGB(22,96,71),Color3.fromRGB(19,45,40),Color3.fromRGB(39,80,71),Color3.fromRGB(159,190,175),Color3.fromRGB(13,33,31),Color3.fromRGB(105,239,165)}},
{"Băng Sương",{Color3.fromRGB(7,17,30),Color3.fromRGB(234,249,255),Color3.fromRGB(22,96,137),Color3.fromRGB(19,44,64),Color3.fromRGB(43,74,97),Color3.fromRGB(164,196,216),Color3.fromRGB(11,31,49),Color3.fromRGB(131,229,255)}}}
local Ka=V0(Q1,u(254,6),u(224,30),"")
local k0=Instance.new("Frame",Q1)
k0.Position=u(10,38)
k0.Size=u(476,222)
k0.ZIndex=50
k0.BorderSizePixel=0
k0.Active=true
k0.Visible=false
G0(k0)
a0.shade(k0,7,1,78);a0.rim(k0,0.42)
local J3={}
function a0.applyTheme(id)
if type(id)=="string" then
for i,t in ipairs(v4) do if t[1]==id then id=i;break end end
end
if type(id)~="number" or not v4[id] then id=1 end
k0.Visible=false
if a0.theme==id then return end
local p=v4[id][2]
if a0.theme or id~=1 then
local function n0(o,k)
local i2=o[k]
for i,v in ipairs(e0) do
if i2==v then o[k]=p[i];return end
end
end
for _,o in ipairs(F1:GetDescendants()) do
if o:IsA("GuiObject") then
n0(o,"BackgroundColor3")
if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then n0(o,"TextColor3") end
if o:IsA("TextBox") then n0(o,"PlaceholderColor3") end
if o:IsA("ScrollingFrame") then n0(o,"ScrollBarImageColor3") end
if o:IsA("ImageLabel") or o:IsA("ImageButton") then n0(o,"ImageColor3") end
elseif o:IsA("UIStroke") and o.Name~="PreviewRim" then n0(o,"Color") end
end
for i,v in ipairs(p) do e0[i]=v end
W3,p2,o7,p7=p[3],p[4],p[3],p[3]
for g,Gd in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[Gd[1]],p[Gd[2]]) end
end
end
a0.theme=id
a0.themeName=v4[id][1]
Ka.Text="Màu giao diện  ·  "..v4[id][1].."  ▾"
Ka.TextSize=13
for i,b in ipairs(J3) do
b.Text=(i==id and "✓  " or "")..v4[i][1]
b.TextColor3=v4[i][2][8]
end
end
for i,R3 in ipairs(v4) do
local k=i-1
local b=V0(k0,u(10+k%2*232,12+math.floor(k/2)*68),u(224,60),"")
J3[i]=b
b.ZIndex=51
b.TextSize=15
local X2=Instance.new("Frame",k0)
X2.Size=b.Size
X2.Position=b.Position
X2.ZIndex=51
X2.BackgroundColor3=Color3.new(1,1,1)
X2.BorderSizePixel=0
G0(X2)
local Hd=a0.rim(X2,0.4)
Hd.Name="PreviewRim"
Hd.Color=R3[2][8]
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",X2)
g.Color=ColorSequence.new(R3[2][1],R3[2][3])
g.Rotation=24
b.Activated:Connect(function() a0.applyTheme(i) end)
end
a0.themeMenu=k0
Ka.Activated:Connect(function()
if a0.renderMenu then a0.renderMenu.Visible=false end
k0.Visible=not k0.Visible
end)
a0.applyTheme(1)
end
B1(Q1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,tg=c3(Q1,u(435,225),u(40,20),false,function(v) g0.standalone=v end)
ui.set.standalone=tg
local La=c6(Q1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
g0.delay=math.clamp(tonumber(v) or g0.delay,0.12,1)
La.Text=string.format("%.2f",g0.delay)
end
ui.boxes.delay(g0.delay)
La.FocusLost:Connect(function() ui.boxes.delay(La.Text) end)
B1(Q1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,S6=c3(Q1,u(435,77),u(40,20),true,function(on) g0.air=on end)
ui.set.air=S6
B1(Q1,18,106,400,22,"Speed chỉ ngoài field")
local _,ug=c3(Q1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=ug
local Id=V0(Q1,u(18,140),u(222,38),"Lưu cấu hình")
Id.BackgroundColor3=W3
local vg=V0(Q1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local m3=B1(Q1,18,192,466,25,"",true)
B1(Q1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function wg()
local p0=og()
if p0 and a0.autoFarm then i8() end
m3.Text=qg(p0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function Jd()
local ok,a5=pcall(wg)
H8=not ok
if not ok then
m3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(a5))
end
end
Id.Activated:Connect(function()
local Kd=Fa(true)
if Kd then H8=false end
m3.Text=Kd and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
vg.Activated:Connect(Jd)
Jd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not H8 and not Fa() then m3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(g6.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
g6.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
t7.MouseButton1Click:Connect(function()
Fa()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
local p = workspace:FindFirstChild(W5); if p then p:Destroy() end
F1:Destroy()
end)
T8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(l5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,X5.maxWalkSpeed); l5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
U8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(m5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,X5.maxJumpPower); m5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
Ya.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(i6.Text); if not v then return end
a0.khoangcachpart = math.clamp(v,1,50); i6.Text = tostring(a0.khoangcachpart)
local p = workspace:FindFirstChild(W5)
if p then
local M0 = l0.Character
local q1 = M0 and M0:FindFirstChild("Head")
if q1 then p.CFrame = q1.CFrame * CFrame.new(0,a0.khoangcachpart,0) end
end
end)
do
local N0={}
function a0.refreshLocate()
local Ld={}
local function r3(u0,Q0,w5)
if not u0 or not u0:IsA("BasePart") then return end
Ld[u0]=true
ze(u0,Q0,w5)
end
if N0.vic then
local w5=Color3.fromRGB(255,124,144)
local Md=h5:FindFirstChild("WaitingThorn")
if Md then r3(Md,"Vicious Thorn",w5)
else
for _,j3 in ipairs(x4:GetChildren()) do
if j3:IsA("Model") and j3.Name:lower():find("vicious") then
r3(B7(j3),"Vicious · Lv "..(j3.Name:match("%d+") or "?"),w5)
end
end
end
end
if N0.windy then
r3(r7:FindFirstChild("Windy"),"Windy · Lv "..(Ae() or "?"),Color3.fromRGB(103,202,255))
end
if N0.stickers then
local n=0
for _,u0 in ipairs(Z5:GetChildren()) do
if u0.Name=="HiddenStickerPart" then
n+=1
r3(u0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for u0 in pairs(a0.markers) do if not Ld[u0] then v5(u0) end end
end
local function Ma(l1,i0)
local m3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
l1.Activated:Connect(function()
if a0.minimized then return end
local on=not N0[i0]
N0[i0]=on or nil
l1.Thumb.BackgroundColor3=on and e0[1] or e0[2]
w4:Create(l1.Thumb,m3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
w4:Create(l1,m3,{BackgroundColor3=on and e0[8] or e0[5]}):Play()
a0.refreshLocate()
end)
end
Ma(be,"vic")
Ma(ce,"windy")
Ma(de,"stickers")
task.spawn(function()
while a0.scriptEnabled do
if next(N0) then a0.refreshLocate() end
task.wait(0.6)
end
end)
end
a0.connect(l0.CharacterAdded,function()
task.wait(0.1)
if not a0.scriptEnabled then return end
z0.reset()
a0.syncMovement()
end)
Za.MouseButton1Click:Connect(function()
if a0.minimized or workspace:FindFirstChild(W5) then return end
local M0 = l0.Character or l0.CharacterAdded:Wait()
local q1 = M0:WaitForChild("Head"); local m0 = M0:WaitForChild("HumanoidRootPart")
local u0 = Instance.new("Part")
u0.Name = W5; u0.Size = Vector3.new(6,0.5,6)
u0.Material = Enum.Material.Neon; u0.Color = Color3.fromRGB(0,255,0)
u0.Anchored = true; u0.CanCollide = true
u0.CFrame = q1.CFrame * CFrame.new(0,a0.khoangcachpart,0)
u0.Parent = workspace
w4:Create(m0, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
CFrame = u0.CFrame * CFrame.new(0,3,0)
}):Play()
end)
u7.MouseButton1Click:Connect(function()
if a0.minimized then return end
local p = workspace:FindFirstChild(W5); if p then p:Destroy() end
end)
end
local ok,Y2=pcall(X0)
Na()
if not ok then
if I8 then I8:Destroy() end
local S3="BeeField ["..V3.."] "..tostring(Y2)
warn(S3)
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
b.Text=S3
b.Activated:Connect(function() k0:Destroy() end)
k0.Name="BeeFieldError"
k0:SetAttribute("BeeFieldManaged",true)
k0.ResetOnSpawn=false
end
end
