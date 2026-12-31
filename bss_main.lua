local a4,pg,Q8="Start"
local G3
local function Xa()
if G3 then G3:Destroy() G3=nil end
end
local function h5(i0,c0)
a4=c0
local P0=i0:FindFirstChild(c0) or i0:WaitForChild(c0,15)
if not P0 and pg then
G3=Instance.new("ScreenGui")
G3.Name="BeeFieldLoading"
G3.ResetOnSpawn=false
G3.DisplayOrder=500
local o0=Instance.new("TextLabel",G3)
o0.Size=UDim2.fromOffset(330,36)
o0.Position=UDim2.fromOffset(12,90)
o0.BackgroundColor3=Color3.fromRGB(11,15,26)
o0.TextColor3=Color3.fromRGB(230,237,243)
o0.Text="BeeField • Đang chờ "..c0
G3.Parent=pg
end
if not P0 then P0=i0:WaitForChild(c0,75) end
Xa()
if not P0 then error("Thiếu "..c0.." sau 90 giây",0) end
return P0
end
local function q7(i0,c0)
local a1=i0:FindFirstChild(c0)
if a1 then return a1 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function Y0()
local Ya    = game:GetService("Players")
local v2        = game:GetService("UserInputService")
local i5 = game:GetService("TweenService")
local Z2 = game:GetService("RunService")
local R8 = game:GetService("HttpService")
local z2
pcall(function() z2=game:GetService("VirtualInputManager") end)
local m0=Ya.LocalPlayer
a4="LocalPlayer"
if not m0 then
local H3=os.clock()+60
repeat
task.wait(0.1)
m0=Ya.LocalPlayer
until m0 or os.clock()>=H3
if not m0 then error("LocalPlayer unavailable",0) end
end
pg=h5(m0,"PlayerGui")
local S8=pg:FindFirstChild("BeeFieldError")
if S8 and S8:GetAttribute("BeeFieldManaged")==true then S8:Destroy() end
local c6 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(11,15,26),Color3.fromRGB(230,237,243),Color3.fromRGB(25,89,138),Color3.fromRGB(26,35,50),Color3.fromRGB(46,58,82),Color3.fromRGB(154,164,178),Color3.fromRGB(17,24,39),Color3.fromRGB(123,186,255)}
local z4  = e0[3]
local w2 = e0[4]
local r7 = e0[3]
local s7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local I3 = {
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
local d6, t7 = {}, {}
local b1={byId={},extra={}}
function b1.texture(L1)
if type(L1)~="string" then return nil end
local n=L1:match("[?&]id=(%d+)") or L1:match("^rbxassetid://(%d+)$") or L1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function b1.insert(L1,c0,Y1,J3)
local id=b1.texture(L1)
if not id then return end
if b1.byId[id] then return b1.byId[id] end
if J3 and #I3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=Y1==true,emoji=""}
table.insert(I3,t)
b1.byId[id]=t
if J3 then b1.extra[id]=t.name end
d6[id]=t.priority or nil
if not J3 then t7[id]=t.name end
if b1.draw then b1.draw() end
return t
end
function b1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local T8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not T8 or not T8:IsA("Decal") then return end
local id=b1.texture(T8.Texture)
if not id or b1.byId[id] then return end
local z1=x:GetAttribute("TokenType")
if type(z1)~="string" or #z1>32 or z1=="" then z1=nil end
b1.insert(id,z1,false,true)
end
for _, t in ipairs(I3) do
if t.priority then
d6[t.id] = true
end
t7[t.id] = t.emoji .. " " .. t.name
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
local M1 = {}
local U8 = h5(workspace,"Collectibles")
local Za = h5(workspace,"Particles")
local u7 = q7(workspace,"NPCBees")
local f6 = q7(workspace,"HiddenStickers")
local j5 = q7(Za,"WTs")
local A4 = q7(workspace,"Monsters")
local v7 = h5(m0,"CoreStats")
local B4 = h5(v7,"Pollen")
local g6 = h5(v7,"Capacity")
a4="UI"
do
local a3=workspace:FindFirstChild("FlowerZones")
if a3 then
for c0,p0 in pairs(c1) do
local q2=a3:FindFirstChild(c0)
if q2 and q2:IsA("BasePart") then
p0.zone=q2
p0.pos=q2.Position
end
end
end
end
local function Z1(d0, f0)
if not f0 then return false end
if f0.zone and f0.zone.Parent then
local q2=f0.zone
local p=q2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=q2.Size.X/2 and math.abs(p.Z)<=q2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-f0.pos.Y)>=15 then return false end
local Sd = math.abs(d0.X - f0.pos.X)
local Td = math.abs(d0.Z - f0.pos.Z)
return Sd <= f0.sizeX / 2 and Td <= f0.sizeZ / 2
end
local function k5(u0)
local d0 = u0.Position
for c0, p0 in pairs(c1) do
if Z1(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function ab(u0)
local n, _ = k5(u0)
return n
end
function a0.formatAmount(n)
if not n then return "—" end
for _,h6 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return h6=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,h6) end
n=n/1000
end
return "999+ Qi"
end
local function n0(o0,F0)
if o0.Text~=F0 then o0.Text=F0 end
end
local function V8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function H0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function b3(A1, d0, B1, Ud, bb)
local C4 = Instance.new("Frame")
C4.Size = B1
C4.Position = d0
C4.BackgroundTransparency = 1
C4.Parent = A1
local n1 = Instance.new("Frame")
n1.Size = UDim2.new(1, 0, 1, 0)
n1.BackgroundColor3 = e0[5]
n1.BorderSizePixel = 0
n1.Parent = C4
H0(n1, 999)
local a2 = Instance.new("Frame")
a2.Size = UDim2.new(1, -4, 1, -4)
a2.BackgroundColor3 = e0[2]
a2.BorderSizePixel = 0
a2.AnchorPoint = Vector2.new(0, 0.5)
a2.Parent = n1
H0(a2, 999)
local W8 = Instance.new("UIAspectRatioConstraint", a2)
W8.AspectRatio = 1
W8.AspectType = Enum.AspectType.ScaleWithParentSize
W8.DominantAxis = Enum.DominantAxis.Height
local F0 = Ud or false
local function Vd(on)
local Wd = n1.AbsoluteSize.X
local Xd  = n1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, Wd - Xd - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function X8(on, Yd)
F0 = on
local cb  = Vd(on)
local db = on and e0[8] or e0[5]
a2.BackgroundColor3=on and e0[1] or e0[2]
if Yd then
local n3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
i5:Create(a2,  n3, {Position = cb}):Play()
i5:Create(n1, n3, {BackgroundColor3 = db}):Play()
else
a2.Position = cb
n1.BackgroundColor3 = db
end
if bb then bb(F0) end
end
local W0 = Instance.new("TextButton")
W0.Size = UDim2.new(1, 0, 1, 0)
W0.BackgroundTransparency = 1
W0.Text = ""
W0.Parent = C4
W0.MouseButton1Click:Connect(function()
X8(not F0, true)
end)
task.defer(function()
X8(F0, false)
end)
return C4, function(Zd) X8(Zd, true) end
end
local function e1(A1, d0, B1, I0)
local b = Instance.new("TextButton", A1)
b.Position, b.Size, b.Text = d0, B1, I0
V8(b); return b
end
local function w7(A1, d0, B1, ph)
local b = Instance.new("TextBox", A1)
b.Position, b.Size = d0, B1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
V8(b); return b
end
local function x7(A1, d0, B1, I0)
local l = Instance.new("TextLabel", A1)
l.Position, l.Size, l.Text = d0, B1, I0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
V8(l); return l
end
local function Y8(A1, ae)
local u=UDim2.fromOffset
local N1=Instance.new("Frame",A1)
N1.Size=u(218,76)
N1.BackgroundColor3=e0[7]
N1.BorderSizePixel=0
H0(N1,10)
local i6=e0[8]
local function o0(x,y,w,h,Q0,B1,o3)
local l=Instance.new("TextLabel",N1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=Q0;l.TextColor3=o3;l.TextSize=B1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
o0(13,6,130,28,ae,15,i6)
local s0=o0(142,10,64,21,"",11,e0[2])
s0.TextXAlignment=Enum.TextXAlignment.Center
s0.BackgroundTransparency=0
H0(s0,7)
o0(13,38,90,28,"Locate",13,e0[6])
local n1=Instance.new("TextButton",N1)
n1.Size=u(48,24);n1.Position=u(158,40)
n1.Text="";n1.AutoButtonColor=false;n1.BackgroundColor3=e0[5]
H0(n1,12)
local a2=Instance.new("Frame",n1)
a2.Name="Thumb";a2.Size=u(18,18);a2.Position=u(3,3)
a2.BackgroundColor3=e0[2];a2.BorderSizePixel=0
H0(a2,9)
return N1,s0,n1
end
local O1 = Instance.new("ScreenGui", pg)
Q8=O1
O1.Name = "PlayerControlUI"; O1.ResetOnSpawn = false
do
local Z8,l5={},{}
a0.markers=l5
function a0.connect(be,ce)
table.insert(Z8,be:Connect(ce))
end
local function de()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(Z8) do c:Disconnect() end
table.clear(Z8)
for _,D4 in pairs(l5) do
D4.ind:Destroy()
end
table.clear(l5)
end
O1.Destroying:Connect(de)
O1:SetAttribute("BeeFieldManaged",true)
for _,j2 in ipairs(O1.Parent:GetChildren()) do
if j2~=O1 and j2.Name==O1.Name and j2:GetAttribute("BeeFieldManaged")==true then j2:Destroy() end
end
end
local K3 = Instance.new("Frame", O1)
K3.Size = UDim2.fromOffset(500,35)
K3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,ee)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=ee
a0.gradients[g]={a,b}
end
K3.BorderSizePixel=0
function a0.rim(f,fe)
local M0=Instance.new("UIStroke",f)
M0.Color=e0[8]
M0.Thickness=1
M0.Transparency=fe
return M0
end
function a0.trim(f,eb)
a0.rim(f,0.55)
for _,A2 in ipairs({0,1}) do
for _,N2 in ipairs({6,17}) do
local m5=Instance.new("Frame",f)
m5.AnchorPoint=Vector2.new(A2,eb)
m5.Position=UDim2.fromScale(A2,eb)
m5.Size=UDim2.fromOffset(N2==6 and 2 or N2,N2==6 and N2 or 2)
m5.BackgroundColor3=e0[8]
m5.BorderSizePixel=0
m5.ZIndex=6
end
end
end
a0.shade(K3,1,3,8)
a0.trim(K3,0)
local Q0 = Instance.new("TextLabel", K3)
Q0.Size = UDim2.new(1,0,0,35); Q0.Position = UDim2.new(0,0,0,0)
Q0.BackgroundTransparency=1
Q0.Text = "   Infinital - Bee Swarm Simulator"
Q0.TextColor3 = e0[8]; Q0.Font = Enum.Font.GothamBold
Q0.TextSize = 16; Q0.TextTransparency = 0
Q0.TextXAlignment = Enum.TextXAlignment.Left
local y7 = e1(Q0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
y7.BackgroundColor3 = e0[1]; y7.Font = Enum.Font.GothamBold; y7.TextColor3=Color3.fromRGB(255,141,151)
local j6 = e1(Q0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
j6.BackgroundColor3 = e0[1]; j6.Font = Enum.Font.GothamBold; j6.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",K3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local k6 = Instance.new("Frame", a0.body)
k6.Size = UDim2.new(1,0,0,30); k6.Position = UDim2.fromOffset(0,0)
k6.BackgroundColor3 = e0[7]; k6.BorderSizePixel = 0
local c3 = Instance.new("Frame", a0.body)
c3.Size = UDim2.new(1,0,0,270); c3.Position = UDim2.fromOffset(0,30)
c3.BackgroundColor3 = e0[1]; c3.BorderSizePixel = 0
a0.shade(c3,7,1,78)
a0.trim(c3,1)
local O2 = Instance.new("Frame", c3)
O2.Size=UDim2.fromScale(1,1);O2.BackgroundTransparency=1;O2.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,117,"Tốc độ di chuyển"},{141,117,"Sức nhảy"}}) do
local A0=Instance.new("Frame",O2)
A0.Size=u(246,v[2]);A0.Position=u(12,v[1])
A0.BorderSizePixel=0;A0.BackgroundColor3=e0[7]
H0(A0,10);a0.rim(A0,0.76)
local Q0=x7(A0,u(12,6),u(214,23),v[3])
Q0.BackgroundTransparency=1;Q0.TextXAlignment=Enum.TextXAlignment.Left
Q0.TextColor3=e0[2];Q0.TextSize=14
end
end
local b4 = Instance.new("Frame", O2)
b4.Name = "BeeContainer"
b4.Position=UDim2.fromOffset(270,12);b4.Size=UDim2.fromOffset(218,246)
b4.BackgroundTransparency = 1
local a9 = Instance.new("UIListLayout", b4)
a9.Padding=UDim.new(0,9);a9.HorizontalAlignment=Enum.HorizontalAlignment.Center
a9.SortOrder = Enum.SortOrder.LayoutOrder
local n5  = w7(O2, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local b9  = e1(O2, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local o5  = w7(O2, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local c9  = e1(O2, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local R0,p3,Z0,P1={},{},{},nil
local function L3(j0)
if Z0[j0]~=nil and R0.Parent and R0[j0]==Z0[j0] then
R0[j0]=p3[j0]
end
if j0=="JumpPower" and P1~=nil then
if R0.Parent and R0.UseJumpPower then R0.UseJumpPower=P1 end
P1=nil
end
Z0[j0],p3[j0]=nil,nil
end
function a0.releaseMovement()
L3("WalkSpeed")
L3("JumpPower")
end
local function gb(j0,P2,F0,q3)
if not P2 then L3(j0);return end
if j0=="JumpPower" then
if P1==nil then P1=R0.UseJumpPower end
if not R0.UseJumpPower then R0.UseJumpPower=true end
end
local d9=R0[j0]
if d9~=Z0[j0] then p3[j0]=d9;Z0[j0]=nil end
if q3 or d9<F0 then
R0[j0]=F0
Z0[j0]=R0[j0]
end
end
function a0.syncMovement(q3)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=m0.Character and m0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=R0 then
a0.releaseMovement()
R0=h
end
local P2=a0.speedOn
if P2 and a0.outsideOnly then
local i0=m0.Character:FindFirstChild("HumanoidRootPart")
P2=i0~=nil and k5(i0)==nil
end
gb("WalkSpeed",P2,a0.walkSpeed,q3=="WalkSpeed")
gb("JumpPower",a0.jumpOn,a0.jumpPower,q3=="JumpPower")
end
local u=UDim2.fromOffset
local function x0(y,o0,r1,W0,j0)
local l=x7(O2,u(22,y),u(53,35),o0)
l.BackgroundTransparency=1;l.TextSize=13
r1.Position=u(77,y);r1.Size=u(70,35)
W0.Position=u(151,y);W0.Size=u(48,35)
local _,M3=b3(O2,u(205,y+7),u(40,20),true,function(on)
a0[j0]=on
a0.syncMovement()
end)
return M3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=x0(66,"Speed",n5,b9,"speedOn")
a0.setJump=x0(195,"Jump",o5,c9,"jumpOn")
n5.Text=tostring(a0.walkSpeed)
o5.Text=tostring(a0.jumpPower)
end
for _,b in ipairs({n5,o5,b9,c9}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
local _, l6,    ge     = Y8(b4, "Vicious Bee")
local _, f9,  he   = Y8(b4, "Windy Bee")
local _, z7,   ie = Y8(b4, "Sticker")
local B2 = Instance.new("Frame", c3)
B2.Size = UDim2.new(1,0,1,0); B2.BackgroundTransparency = 1; B2.Visible = false
local N3 = Instance.new("Frame", B2)
N3.Position = UDim2.fromOffset(253,10); N3.Size = UDim2.fromOffset(115,40)
N3.BackgroundColor3 = e0[7]; N3.BorderSizePixel = 0
N3.BackgroundTransparency = 0.3; H0(N3)
local c4 = Instance.new("TextLabel", N3)
c4.Position = UDim2.fromOffset(5,0); c4.Size = UDim2.fromOffset(63,40)
c4.BackgroundTransparency = 1; c4.Text = "Auto Farm"
c4.TextColor3 = e0[2]; c4.Font = Enum.Font.GothamBold
c4.TextSize = 11; c4.TextXAlignment = Enum.TextXAlignment.Left
local r2 = Instance.new("TextLabel", N3)
r2.Position = UDim2.fromOffset(69,7); r2.Size = UDim2.fromOffset(41,26)
r2.Text = "False"; r2.TextColor3 = e0[2]
r2.Font = Enum.Font.GothamBold; r2.TextSize = 11
r2.BackgroundColor3 = e0[1]; r2.BorderSizePixel = 0
H0(r2)
local d4 = e1(B2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
d4.BackgroundColor3 = e0[4]
local y0 = Instance.new("TextLabel", B2)
y0.Position = UDim2.new(0,253,0,100); y0.Size = UDim2.new(0.514,-20,0,25)
y0.BackgroundColor3 = e0[7]; y0.Text = "Mục tiêu: --"
y0.TextColor3 = e0[2]; y0.Font = Enum.Font.Gotham; y0.TextSize = 12
H0(y0)
local m6 = Instance.new("Frame", B2)
m6.Size = UDim2.new(0.486,0,1,0); m6.BackgroundTransparency = 1
local n6 = Instance.new("Frame", m6)
n6.Size = UDim2.new(1,0,0,30); n6.Position = UDim2.new(0,10,0,10)
n6.BackgroundTransparency = 1
local C2 = Instance.new("TextButton", n6)
C2.Size = UDim2.new(0.5,-5,1,0); C2.Position = UDim2.new(0,0,0,0)
C2.BackgroundColor3 = r7; C2.BorderSizePixel = 0
C2.Text = "Token"; C2.Font = Enum.Font.GothamBold
C2.TextSize = 13; C2.TextColor3 = e0[2]
H0(C2, 6)
local D2 = Instance.new("TextButton", n6)
D2.Size = UDim2.new(0.5,-5,1,0); D2.Position = UDim2.new(0.5,5,0,0)
D2.BackgroundColor3 = w2; D2.BorderSizePixel = 0
D2.Text = "Field"; D2.Font = Enum.Font.GothamBold
D2.TextSize = 13; D2.TextColor3 = e0[2]
H0(D2, 6)
local k2 = Instance.new("ScrollingFrame", m6)
k2.Size = UDim2.new(1,-20,0,210); k2.Position = UDim2.new(0,10,0,50)
k2.BackgroundColor3 = e0[1]; k2.BorderSizePixel = 0
k2.ScrollBarThickness = 6; k2.CanvasSize = UDim2.new(0,0,0,0)
H0(k2)
local s2 = Instance.new("ScrollingFrame", m6)
s2.Size = UDim2.new(1,-20,0,210); s2.Position = UDim2.new(0,10,0,50)
s2.BackgroundColor3 = e0[1]; s2.BorderSizePixel = 0
s2.ScrollBarThickness = 6; s2.CanvasSize = UDim2.new(0,0,0,0)
s2.Visible = false
H0(s2)
local p5 = Instance.new("UIGridLayout", s2)
p5.CellSize = UDim2.new(0,210,0,32)
p5.CellPadding = UDim2.new(0,4,0,4)
p5.HorizontalAlignment = Enum.HorizontalAlignment.Left
p5.SortOrder = Enum.SortOrder.LayoutOrder
local hb = Instance.new("UIPadding", s2)
hb.PaddingLeft = UDim.new(0,5); hb.PaddingTop = UDim.new(0,4)
do
local b2={}
local function je()
local W0=Instance.new("TextButton",k2)
W0.Size=UDim2.fromOffset(210,26)
W0.BorderSizePixel = 0
W0.Font = Enum.Font.Gotham
W0.TextSize = 11
W0.TextColor3 = e0[2]
W0.TextXAlignment = Enum.TextXAlignment.Left
H0(W0, 4)
local ib = Instance.new("UIPadding", W0)
ib.PaddingLeft = UDim.new(0,29)
ib.PaddingRight = UDim.new(0,4)
W0.TextTruncate = Enum.TextTruncate.AtEnd
local d1 = Instance.new("ImageLabel")
d1.Name = "TokenIcon"
d1.BackgroundTransparency = 1
d1.AnchorPoint = Vector2.new(0,0.5)
d1.Position = UDim2.new(0,-25,0.5,0)
d1.Size = UDim2.fromOffset(21,21)
d1.ScaleType = Enum.ScaleType.Fit
d1.Active = false
d1.Parent=W0
local x0={button=W0,icon=d1}
W0.Activated:Connect(function()
local t=x0.token
if not t then return end
t.priority=not t.priority
d6[t.id]=t.priority or nil
W0.BackgroundColor3=t.priority and z4 or w2
end)
return x0
end
local S0,q5
function b1.draw(q3)
local n=#I3
if q5~=n then
q5=n
k2.CanvasSize=UDim2.fromOffset(0,n*30+6)
end
if a0.activeTab~="farm" or not k2.Visible or a0.minimized then
S0=nil
return
end
local T0=math.clamp(math.floor(k2.CanvasPosition.Y/30),1,math.max(1,n-9))
if S0==T0 and q3~=true then return end
S0=T0
for k=1,10 do
local i=T0+k-1
local t=I3[i]
local x0=b2[(i-1)%10+1]
if not x0 then
x0=je()
b2[(i-1)%10+1]=x0
end
local b=x0.button
if t~=x0.token or q3==true then
x0.token=t
b.Visible=t~=nil
if t then
b.Position=UDim2.fromOffset(5,4+30*(i-1))
b.Text=t.name
b.BackgroundColor3=t.priority and z4 or w2
x0.icon.Image=t.id
end
end
end
end
for _,t in ipairs(I3) do b1.byId[t.id]=t end
k2:GetPropertyChangedSignal("CanvasPosition"):Connect(b1.draw)
k2:GetPropertyChangedSignal("Visible"):Connect(b1.draw)
B2:GetPropertyChangedSignal("Visible"):Connect(b1.draw)
a0.body:GetPropertyChangedSignal("Visible"):Connect(b1.draw)
b1.draw()
a0.connect(U8.DescendantAdded,function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then b1.observe(x.Parent)
elseif x.Name=="C" then b1.observe(x) end
end)
for _,x in ipairs(U8:GetChildren()) do b1.observe(x) end
end
local ke = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local A7 = {}
local function le(c0)
for _, n in ipairs(M1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(ke) do
local fb = Instance.new("TextButton", s2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = w2
fb.LayoutOrder = i
H0(fb, 4)
local me = Instance.new("UIPadding", fb)
me.PaddingLeft = UDim.new(0,33)
A7[n] = fb
fb.MouseButton1Click:Connect(function()
if le(n) then
table.clear(M1)
fb.BackgroundColor3 = w2
else
table.clear(M1)
table.insert(M1, n)
for c0, W0 in pairs(A7) do
W0.BackgroundColor3 = c0 == n and s7 or w2
end
end
end)
end
do
local ne={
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
local jb={}
local a3=workspace:FindFirstChild("FlowerZones")
for c0,W0 in pairs(A7) do
local d1=Instance.new("ImageLabel")
d1.Name="FieldIcon"
d1.BackgroundTransparency=1
d1.AnchorPoint=Vector2.new(0,0.5)
d1.Position=UDim2.new(0,-29,0.5,0)
d1.Size=UDim2.fromOffset(24,24)
d1.ScaleType=Enum.ScaleType.Fit
d1.Active=false
d1.Image=ne[c0] or ""
d1.Parent=W0
jb[c0]=d1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function kb(O3,d1)
if not O3 then return false end
local d3=O3:FindFirstChild("FieldIcon") or O3:FindFirstChild("Icon") or O3
local L1
if d3:IsA("ImageLabel") or d3:IsA("ImageButton") then L1=d3.Image
elseif d3:IsA("Decal") then L1=d3.Texture
elseif d3:IsA("StringValue") then L1=d3.Value end
local id=L1 and b1.texture(L1)
if not id then return false end
d1.Image=id
if d3:IsA("ImageLabel") or d3:IsA("ImageButton") then
d1.ImageRectOffset=d3.ImageRectOffset
d1.ImageRectSize=d3.ImageRectSize
end
return true
end
local oe=game:GetService("ReplicatedStorage")
local B7={}
for _,i0 in ipairs({oe,m0.PlayerGui}) do
local a1=i0:FindFirstChild("FieldIcons",true)
if a1 then table.insert(B7,a1) end
end
for c0,d1 in pairs(jb) do
if kb(a3 and a3:FindFirstChild(c0),d1) then continue end
for _,a1 in ipairs(B7) do
if a1 and kb(a1:FindFirstChild(c0),d1) then break end
end
end
end)
end
p5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
s2.CanvasSize = UDim2.new(0,0,0, p5.AbsoluteContentSize.Y + 10)
end)
C2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
k2.Visible = true; s2.Visible = false
C2.BackgroundColor3 = r7
D2.BackgroundColor3 = w2
end)
D2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
k2.Visible = false; s2.Visible = true
C2.BackgroundColor3 = w2
D2.BackgroundColor3 = s7
end)
local E2=Instance.new("ScrollingFrame",c3)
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
local function w1(A1,x,y,w,h,r3,i6)
local l=x7(A1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),r3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=i6 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=i6 and 12 or 13
l.TextColor3=i6 and e0[8] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function x0(x,y,j0,c0)
local A0=Instance.new("Frame",F2)
A0.Position=u(x,y); A0.Size=u(230,36); A0.BorderSizePixel=0
A0.BackgroundTransparency=1;A0.BackgroundColor3=w2; H0(A0,7)
w1(A0,10,0,j0=="petal" and 88 or 165,36,c0)
if j0=="petal" then
local r5=e1(A0,u(100,6),u(68,24),"config")
r5.TextSize=12
H0(r5,5)
ui.petalConfig=r5
end
if j0 then
local _,M3=b3(A0,u(178,8),u(40,20),false,function(v) g0[j0]=v end)
ui.set[j0]=M3
end
end
x0(12,7,"petal","Nhặt Petal")
w1(F2,36,42,152,20,"↳ Đào cây Petal")
local _,pe=b3(F2,u(193,44),u(34,17),false,function(v) g0.digBloom=v end)
ui.set.digBloom=pe
x0(12,70,"precise","Precise Bee")
w1(F2,36,99,148,20,"↳ Chỉ ô cuối")
local _,qe=b3(F2,u(193,101),u(34,17),false,function(v) g0.preciseLast=v end)
ui.set.preciseLast=qe
x0(12,118,"bubble","Chạm Bubble")
x0(256,7,"mobs","Giữ khoảng cách quái")
x0(256,49,"red","Né vùng đỏ")
x0(256,91,nil,"")
x0(12,160,nil,"Auto Sprinkler")
local function lb(j0,x,y,c0,lo,hi)
w1(F2,x+10,y,155,36,c0)
local r1=w7(F2,u(x+160,y+4),u(60,28),"")
r1.BackgroundColor3=e0[4]
local function o6(F0)
local n=tonumber(F0)
if n and n==n then g0[j0]=math.clamp(n,lo,hi) end
r1.Text=tostring(g0[j0])
end
ui.boxes[j0]=o6
o6(g0[j0])
r1.FocusLost:Connect(function() o6(r1.Text) end)
end
lb("gap",256,91,"Cách quái (stud)",6,36)
lb("radius",256,133,"Tầm nhặt (stud)",12,150)
x0(256,172,"balloon","Nộp cả Balloon")
ui.live=w1(F2,16,229,264,17,"Chờ Auto Farm",true)
local C7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local re,se,p6=c:ToHSV()
local e4=re*360
if p6<=0.22 then return 11 end
if se<0.16 then return p6>=0.72 and 1 or 10 end
if e4<15 or e4>=345 then return 2 end
if e4<43 then return 3 end
if e4<72 then return 4 end
if e4<158 then return 5 end
if e4<195 then return 6 end
if e4<253 then return 7 end
if e4<292 then return 8 end
return 9
end
local l0=Instance.new("Frame",F2)
l0.Size=UDim2.fromScale(1,1)
l0.BackgroundColor3=e0[1]
l0.BorderSizePixel=0
l0.Active=true
l0.ZIndex=30
l0.Visible=false
local g9={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local P3={}
local P1=e1(l0,u(16,12),u(320,32),"")
local f3=e1(l0,u(346,12),u(136,32),"Xong")
local q6=w1(l0,16,184,468,28,"")
local s5=w1(l0,16,219,468,32,"",true)
s5.TextWrapped=true
P1.ZIndex=31;f3.ZIndex=31;q6.ZIndex=31;s5.ZIndex=31
local t5=e1(l0,u(0,46),UDim2.new(1,0,1,-46),"")
t5.BackgroundTransparency=1
t5.AutoButtonColor=false
t5.ZIndex=32
t5.Visible=false
local s3=Instance.new("Frame",l0)
s3.Position=u(16,47)
s3.Size=u(320,110)
s3.BackgroundColor3=e0[4]
s3.BorderSizePixel=0
s3.ZIndex=33
s3.Visible=false
H0(s3,6)
local b2={}
local function r6(t2)
s3.Visible=t2
t5.Visible=t2
P1.Text="Chế độ: "..g9[g0.petalMode]..(t2 and "  ▲" or "  ▼")
for i,x0 in ipairs(b2) do
local E4=i==g0.petalMode
x0.Text=(E4 and "   ✓   " or "         ")..g9[i]
x0.BackgroundColor3=E4 and z4 or w2
end
end
local function Q3()
local X0={}
for i,b in ipairs(P3) do
local on=g0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..C7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(X0,C7[i][1]) end
end
r6(false)
q6.Text=g0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or g0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
s5.Text=#X0>0 and table.concat(X0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(p0)
g0.petalMode=(p0.petalMode==2 or p0.petalMode==3) and p0.petalMode or 1
g0.petalColors={}
if type(p0.petalColors)=="table" then
for i=1,#C7 do
local j0=tostring(i)
if p0.petalColors[j0]==true then g0.petalColors[j0]=true end
end
end
Q3()
end
for i,c in ipairs(C7) do
local b=e1(l0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
P3[i]=b
b.Activated:Connect(function()
local k=tostring(i)
g0.petalColors[k]=not g0.petalColors[k] or nil
Q3()
end)
end
for i,o0 in ipairs(g9) do
local x0=e1(s3,u(4,4+(i-1)*35),u(312,32),o0)
x0.ZIndex=34
x0.TextXAlignment=Enum.TextXAlignment.Left
H0(x0,4)
b2[i]=x0
x0.Activated:Connect(function()
g0.petalMode=i
Q3()
end)
end
P1.Activated:Connect(function() r6(not s3.Visible) end)
t5.Activated:Connect(function() r6(false) end)
ui.petalConfig.Activated:Connect(function() r6(false);l0.Visible=true end)
f3.Activated:Connect(function() r6(false);l0.Visible=false end)
ui.setPetalFilter({})
end
local D7 = false
local F4             = {}
local u5         = {}
local G4        = {}
local te   = 3
local ue = 8
local _, ve = b3(
F2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(p6)
D7 = p6
if p6 then
table.clear(u5)
table.clear(G4)
end
end
)
do
local we = "Petal Wand"
local R3=Instance.new("Frame",B2)
R3.Position=UDim2.new(1,-125,0,10)
R3.Size=UDim2.fromOffset(115,40)
R3.BackgroundColor3=N3.BackgroundColor3
R3.BackgroundTransparency=0.3
R3.BorderSizePixel=0
H0(R3)
local H4=Instance.new("TextLabel",R3)
H4.BackgroundTransparency=1
H4.Size=UDim2.fromOffset(62,22)
H4.Position=UDim2.fromOffset(5,1)
H4.Text="Auto Dig"
H4.Font=Enum.Font.GothamBold
H4.TextSize=12
H4.TextColor3=e0[2]
local o0 = Instance.new("TextLabel", R3)
o0.Size = UDim2.fromOffset(107,15)
o0.Position = UDim2.fromOffset(4,23)
o0.BackgroundTransparency = 1
o0.TextColor3 = e0[2]
o0.TextSize = 11
o0.TextColor3=e0[6]
o0.Text = "phím tắt P"
local function s0(F0)
a0.digStatus = F0
end
local s6, L3
local function t6()
local up = L3
if not up then return true end
local ok = pcall(up)
if ok then L3 = nil end
return ok
end
local function k0()
local j2 = s6
s6 = nil
if j2 and j2 ~= coroutine.running() then pcall(task.cancel, j2) end
if not t6() then warn("Auto Dig: không nhả được input") end
if o0.Parent then s0("Tắt") end
end
local u6
local function t3(q2, xe)
local u2 = q2.CFrame:PointToObjectSpace(xe)
local E7 = q2.Size * 0.5
return math.abs(u2.X) <= E7.X and math.abs(u2.Z) <= E7.Z
and u2.Y >= -E7.Y - 3 and u2.Y <= E7.Y + 12
end
local function ye(k1)
local i0 = k1:FindFirstChild("HumanoidRootPart")
local a3 = workspace:FindFirstChild("FlowerZones")
if not i0 or not a3 then s0("Chờ vùng hoa") return false end
local d0 = i0.Position
if u6 and u6.Parent == a3 and t3(u6, d0) then return true end
u6 = nil
for _, q2 in ipairs(a3:GetChildren()) do
if q2:IsA("BasePart") and t3(q2, d0) then
u6 = q2
return true
end
end
s0("Ngoài ruộng")
return false
end
local function mb()
if not t6() then error("Input release failed") end
if a0.usingStation then s0("Tạm dừng");return end
local k1 = m0.Character
local K0 = k1 and k1:FindFirstChildOfClass("Humanoid")
if not K0 or K0.Health <= 0 then s0("Chờ hồi sinh") return end
if not ye(k1) then return end
if v2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or v2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
s0("Tạm dừng")
return
end
local I4 = k1:FindFirstChild(we)
if not I4 then s0("Chờ gậy") return end
local nb = k1:FindFirstChildOfClass("Tool")
if nb and nb ~= I4 then s0("Tool khác") return end
if I4:IsA("Tool") then
if not I4.Enabled then s0("Chờ Tool") return end
s0("Tool")
L3 = function() I4:Deactivate() end
I4:Activate()
elseif I4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then s0("Tạm dừng") return end
local d0 = v2:GetMouseLocation()
local pg = m0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, L0 in ipairs(pg:GetGuiObjectsAtPosition(d0.X,d0.Y)) do
if L0.Active or L0:IsA("GuiButton") or L0:IsDescendantOf(O1) then
s0("Trỏ ra ngoài UI")
return
end
end
s0("Petal Click")
if mouse1click then mouse1click() return end
if mouse1press and mouse1release then
L3 = mouse1release
mouse1press()
elseif click then
click()
return
else
L3 = function() z2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
z2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
end
else
s0("Sai loại gậy")
return
end
task.wait(0.05)
if not t6() then error("Input release failed") end
end
local h9,ob=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or h9 or b0<ob then return end
h9=true
ob=b0+math.max(0.15,g0.delay)
task.spawn(function()
local ok=pcall(mb)
if not ok then t6() end
h9=false
if not a0.digEnabled and a0.scriptEnabled then s0("Tắt") end
end)
end
local function ze(P2)
a0.digEnabled=P2
k0()
if not P2 or not a0.scriptEnabled then return end
s0("Chuẩn bị")
s6 = task.defer(function()
task.wait(0.4)
while s6 == coroutine.running() and a0.scriptEnabled and O1.Parent do
local J4 = os.clock()
local ok = pcall(mb)
if not ok then
t6()
s0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, g0.delay - (os.clock() - J4)))
end
end
if s6 == coroutine.running() then k0() end
end)
end
s0("Tắt")
a0.stopDig = k0
O1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
k0()
end)
local _,Ae=b3(R3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, ze)
ui.dig=Ae
do
local u=UDim2.fromOffset
local Q1=Instance.new("Frame",E2)
Q1.Size=u(500,262)
Q1.Position=u(500,0)
Q1.BackgroundTransparency=1
local function v6(A1,x,y,w,Q0,to)
local b=e1(A1,u(x,y),u(w,24),Q0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
H0(b,5)
b.Activated:Connect(function()
i5:Create(E2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
v6(F2,286,234,198,"Booster & Dispenser  ›",500)
v6(Q1,14,234,92,"‹  Misc",0)
local pb={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function i9(A1,x,y,j0)
local _,M3=b3(A1,u(x,y),u(36,18),false,function(on)
g0[j0]=on
if not on and j0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[j0]=M3
end
local function d2(y,Q0,j0,T0,Z0,qb)
local A0=Instance.new("Frame",Q1)
A0.Size=u(468,36);A0.Position=u(14,y)
A0.BackgroundColor3=e0[7]
A0.BorderSizePixel=0;H0(A0,6);a0.rim(A0,0.76)
w1(A0,10,0,122,36,Q0,true)
local s5=w1(A0,138,0,184,36,"")
s5.TextSize=11
local r5=e1(A0,u(328,6),u(76,24),"config")
H0(r5,5)
i9(A0,420,9,j0)
local l0=Instance.new("Frame",Q1)
l0.Size=u(500,260);l0.BackgroundColor3=e0[1]
l0.Active=true;l0.BorderSizePixel=0;l0.Visible=false
w1(l0,15,7,310,26,Q0.."  /  Chọn máy",true)
local f3=e1(l0,u(395,7),u(88,26),"Xong")
H0(f3,4)
r5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=l0;l0.Visible=true
end)
f3.Activated:Connect(function() l0.Visible=false end)
for i=T0,Z0 do
local s=pb[i]
local x=(i-T0)<5 and 12 or 260
local j9=40+((i-T0)%5)*35
local k="auto:"..s[1]
w1(l0,x,j9,115,26,s[2]).TextSize=12
local F7=w1(l0,x+113,j9,81,26,"Chưa rõ")
F7.TextSize=11
i9(l0,x+194,j9+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=F7,booster=qb,master=j0}
end
if qb then
w1(l0,260,40,195,26,"Farm field được buff",true)
i9(l0,454,44,"followBoost")
local rb=w1(l0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
rb.TextWrapped=true;rb.TextSize=12
end
for j,o0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=e1(l0,u(14+(j-1)*126,222),u(118,28),o0)
H0(b,4)
b.Activated:Connect(function()
for i=T0,Z0 do ui.set[ui.stations[i].key](j==1) end
end)
end
l0.ZIndex=40
for _,x in ipairs(l0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,v5=0,0
for i=T0,Z0 do
local e=ui.stations[i]
if g0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then v5+=1 end
end
end
s5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,Z0-T0+1,v5)
end
end
local Be=d2(44,"Auto Booster","autoBooster",1,3,true)
local Ce=d2(86,"Auto Dispenser","autoDispenser",4,#pb,false)
function ui.stationCounts() Be();Ce() end
ui.stationCounts()
ui.once=e1(Q1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=z4;H0(ui.once,5)
ui.stationInfo=w1(Q1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local F1 = Instance.new("Frame", c3)
F1.Size = UDim2.new(1,0,1,0); F1.BackgroundTransparency = 1; F1.Visible = false
a0.statsPage=Instance.new("Frame",c3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local De={main=O2,farm=B2,stats=a0.statsPage,misc=E2,setting=F1}
local P3,l5={},{}
local function sb(c0)
a0.activeTab=c0
for j0,Q1 in pairs(De) do
Q1.Visible=j0==c0
P3[j0].BackgroundColor3=j0==c0 and e0[3] or e0[7]
P3[j0].TextColor3=j0==c0 and e0[2] or e0[6]
l5[j0].Visible=j0==c0
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local j0=c0:lower()
local b=e1(k6,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
P3[j0]=b
local u3=Instance.new("Frame",b)
u3.Size=UDim2.new(1,-12,0,2)
u3.Position=UDim2.new(0,6,1,-2)
u3.BorderSizePixel=0
u3.BackgroundColor3=e0[8]
l5[j0]=u3
b.MouseButton1Click:Connect(function() sb(j0) end)
end
sb("main")
end
local k9, tb, w6
Q0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
k9 = true; tb = i.Position; w6 = K3.Position
end
end)
Q0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then k9 = false end
end)
a0.connect(v2.InputChanged,function(i)
if k9 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - tb
K3.Position = UDim2.new(w6.X.Scale, w6.X.Offset+d.X, w6.Y.Scale, w6.Y.Offset+d.Y)
end
end)
local function S3(ub, vb)
ub.Text=vb and "Có mặt" or "Vắng"
ub.BackgroundColor3=vb and e0[3] or e0[4]
end
local function l9()
for _, c in ipairs(A4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function Ee()
local w = u7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function G7(x6)
if not x6:IsA("Model") then return nil end
if x6.PrimaryPart then return x6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = x6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(x6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function w5(B0)
local D4=a0.markers[B0]
if D4 then
a0.markers[B0]=nil
D4.ind:Destroy()
end
end
local function Fe(B0,Q0,o3)
local m9=a0.markers[B0]
if m9 then
if m9.name.Text~=Q0 then m9.name.Text=Q0 end
return
end
local u=UDim2.fromOffset
local Q2=Instance.new("Frame",O1)
Q2.Name="LocateIndicator";Q2.Size=u(144,40);Q2.AnchorPoint=Vector2.new(0.5,0.5)
Q2.Visible=false;Q2.BorderSizePixel=0;Q2.BackgroundTransparency=0.08
Q2.BackgroundColor3=e0[1]
H0(Q2,10)
local wb=Instance.new("UIStroke",Q2)
wb.Color=o3;wb.Transparency=0.58
local function M0(x,y,w,h,r3,B1,x5)
local l=Instance.new("TextLabel",Q2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=r3;l.TextColor3=x5
l.TextSize=B1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local v6=M0(5,8,24,24,"●",16,o3)
v6.TextXAlignment=Enum.TextXAlignment.Center
local c0=M0(33,3,108,17,Q0,12,Color3.new(1,1,1))
local U1=M0(33,20,108,16,"",11,e0[6])
local y6=Instance.new("UIScale",Q2);y6.Scale=0.82
i5:Create(y6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[B0]={ind=Q2,arrow=v6,name=c0,distance=U1,updated=0}
end
a0.connect(Z2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local xb=workspace.CurrentCamera
local i0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for B0,m in pairs(a0.markers) do
if not B0.Parent then w5(B0);continue end
if not xb or not i0 then m.ind.Visible=false;continue end
local pt,y5=xb:WorldToScreenPoint(B0.Position)
local B1=O1.AbsoluteSize
local cx,cy=B1.X/2,B1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not y5 then
if dx==0 and dy==0 then dy=1 end
local yb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/yb,dy/yb
else dy-=36 end
local r0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(r0,1-math.exp(-24*dt)) or r0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=y5 and "●" or "➤"
m.arrow.Rotation=y5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(B0.Position-i0.Position).Magnitude)
end
end
end)
local function Ge()
for _, c in ipairs(A4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function zb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function He()
if not a0.scriptEnabled then return end
S3(l6, j5:FindFirstChild("WaitingThorn") ~= nil or l9())
S3(f9, Ee())
local g1 = 0
for _, c in ipairs(f6:GetChildren()) do if c.Name == "HiddenStickerPart" then g1 += 1 end end
S3(z7, g1 > 0)
if g1 > 0 then z7.Text = tostring(g1) end
end
He()
local function n9()
local g1 = 0
for _, c in ipairs(f6:GetChildren()) do if c.Name == "HiddenStickerPart" then g1 += 1 end end
z7.Text = g1 > 0 and tostring(g1) or "0"
z7.BackgroundColor3=g1>0 and e0[3] or e0[4]
end
n9()
a0.connect(f6.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then n9() end end)
a0.connect(f6.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then n9(); w5(c) end end)
a0.connect(j5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then S3(l6,true) end end)
a0.connect(j5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then w5(c); S3(l6,l9()) end end)
a0.connect(A4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not j5:FindFirstChild("WaitingThorn") then S3(l6,true) end
if string.find(ln,"windy") then zb() end
end
end)
a0.connect(A4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = G7(c); if bp then w5(bp) end
S3(l6, j5:FindFirstChild("WaitingThorn") ~= nil or l9())
end
if string.find(ln,"windy") then zb() end
end
end)
a0.connect(u7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then S3(f9,true) end end)
a0.connect(u7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then w5(c); S3(f9,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(c6.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function o9(P0)
local z5=a0.decals[P0]
if z5 and z5.part.Parent==P0 and z5.part.Name=="FrontDecal" and z5.part.Texture==z5.raw then return z5.id end
local f=P0:FindFirstChild("FrontDecal") or P0:FindFirstChild("BackDecal")
if not f then return nil end
local id=b1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[P0]={part=f,raw=f.Texture,id=id} end
return id
end
local function Ie(on)
if on then
r2.Text = "True"; r2.BackgroundColor3 = e0[3]; r2.TextColor3=Color3.fromRGB(107,232,177)
d4.Text = "⏹ Tắt Auto Farm"; d4.BackgroundColor3 = e0[8]
d4.TextColor3=e0[1]
else
r2.Text = "False"; r2.BackgroundColor3 = e0[1]; r2.TextColor3=Color3.fromRGB(255,141,151)
d4.Text = "▶ Bật Auto Farm"; d4.BackgroundColor3 = e0[4]
d4.TextColor3=e0[2]
n0(y0,"Mục tiêu: --")
end
end
local Je = 2.5
local e2 = false
local Ab = 6
local z6 = Vector3.new(0, -100000, 0)
local function p9()
if g6.Value > 0 and B4.Value >= g6.Value then
e2 = true
elseif B4.Value <= 0 then
e2 = false
end
end
a0.connect(B4:GetPropertyChangedSignal("Value"),p9)
a0.connect(g6:GetPropertyChangedSignal("Value"),p9)
p9()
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
local h0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, c1["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, c1["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local Bb = {
["Sunflower Field -> Dandelion Field"]  = h0[1],
["Sunflower Field -> Mushroom Field"]   = h0[1],
["Dandelion Field -> Mushroom Field"]   = h0[2],
["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Sunflower Field -> Spider Field"]        = h0[3],
["Sunflower Field -> Bamboo Field"]        = h0[3],
["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Spider Field -> Bamboo Field"]           = h0[2],
["Spider Field -> Pineapple Patch"]        = { c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, c1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
local Cb = {
["Sunflower Field"]   = { WP.cong_1_sunflower },
["Dandelion Field"]   = h0[17],
["Mushroom Field"]    = h0[17],
["Clover Field"]      = { WP.gan_spawn_chung, c1["Dandelion Field"].pos },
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
local function Ke(Db, Eb, A6)
local Fb  = 1
local q9 = math.huge
for i, d0 in ipairs(Db) do
local d = (d0 - Eb).Magnitude
if d < q9 then
q9 = d
Fb  = i
end
end
local Le = (Eb - A6).Magnitude
if Le < q9 then
return #Db + 1
end
return Fb
end
local function r9(U0,d0,r0,f4)
if not U0 or #U0==0 then return {} end
if f4 then
local K4={}
for i=#U0,1,-1 do K4[#K4+1]=U0[i] end
U0=K4
end
local v3={}
for i=Ke(U0,d0,r0 or d0),#U0 do
if (U0[i]-d0).Magnitude>Ab then v3[#v3+1]=U0[i] end
end
return v3
end
local function Me(a,b,d0)
local U0=Bb[a.." -> "..b]
local K4=not U0 and Bb[b.." -> "..a]
if not U0 and not K4 then return nil end
return r9(U0 or K4,d0,c1[b] and c1[b].pos,K4)
end
local function Ne(c0,d0)
return r9(Cb[c0],d0,c1[c0] and c1[c0].pos)
end
local function Oe(c0,d0)
local G2=m0:FindFirstChild("SpawnPos")
return r9(Cb[c0],d0,G2 and G2.Value.Position,true)
end
local x1=0
local function G1(h,r,G0,k0,B6,s9,H7,Pe,Qe)
local H2=x1
local o1=1
local function T3()
return H2~=x1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or m0.Character~=r.Parent or h.Health<=0 or (k0 and k0())
end
local function I7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function Gb(s1,U0)
local y1,l1=1,false
local L4
if U0 then
L4=U0.Blocked:Connect(function(i) if i>=y1 then l1=true end end)
end
local function t1()
local J7
local U3=r.Position
local M4=U3
local function Hb(b0)
local t9=a0.jumpOrigin
local p=r.Position
if t9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (t9.X-p.X)^2+(t9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(s1) do
y1=i
local q=wp.Position
local Z0=i==#s1
local Ib=wp.Action==Enum.PathWaypointAction.Jump
local D0,m1,A5=math.huge,os.clock(),0
local A2,u9=0,0
local K7=Ib
local B5
local q0=q-r.Position
local C6=s1[i-1] and s1[i-1].Position or Qe or M4
local v9=s1[i+1] and s1[i+1].Position or Pe
local Jb=false
local g4=q-C6
local N2=math.sqrt(g4.X^2+g4.Z^2)
if v9 and N2>0.5 and not Ib and not H7 then
local C1=v9-q
local Re=g4.X*C1.X+g4.Z*C1.Z
Jb=Re>0.96*N2*math.sqrt(C1.X^2+C1.Z^2) and math.abs(C1.Y)<6
end
while true do
if T3() or l1 then return false end
if I7(G0,B6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
J7=J7 or b0
if b0-J7>1.5 then return false end
Z2.PreSimulation:Wait()
continue
elseif J7 then
return false
end
local d0=r.Position
local V0=q-d0
local d=math.sqrt(V0.X*V0.X+V0.Z*V0.Z)
local I2=h.FloorMaterial==Enum.Material.Air
local C5=Z0 and B6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if Jb and (I2 or math.abs(V0.Y)<5.5) and V0.Y<=3 then
local Kb=-(g4.X*V0.X+g4.Z*V0.Z)/N2
local Se=math.abs(g4.X*V0.Z-g4.Z*V0.X)/N2
if Kb>=0 and Kb<24 and Se<=4 then
h:MoveTo(v9)
if Z0 then return true end
break
end
end
local L7=false
do
local dx,dz=d0.X-U3.X,d0.Z-U3.Z
local t=math.clamp(((q.X-U3.X)*dx+(q.Z-U3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-U3.X-t*dx,q.Z-U3.Z-t*dz
L7=x*x+z*z<=C5*C5 and (math.abs(V0.Y)<=5.5 or (I2 and V0.Y<0))
end
local N4=q0.X*V0.X+q0.Z*V0.Z<=0
if Z0 and I2 and (B5 or L7 or d<=C5 or (N4 and d<=C5+3)) then
B5=B5 or b0
if b0-B5>2 then return false end
h:Move(Vector3.zero,false)
U3=d0
Z2.PreSimulation:Wait()
continue
end
if Z0 and (B5 or (L7 and N4)) then
if math.abs(V0.Y)<=5.5 and d<=C5+(H7 and 1.5 or 2) then return true end
B5=nil
end
if (not Z0 and L7) or I7(q,C5) then
if K7 and not I2 and not Z0 then
h:MoveTo(s1[i+1].Position)
Hb(b0)
end
break
end
if I2 then
A2,u9=0,0
elseif d<D0-0.45 then
D0,m1,A5=d,b0,0
elseif b0-m1>1.45 then
return false
elseif (A5==0 and b0-m1>0.32) or (A5==1 and b0-m1>0.88) then
A2,u9=(H7 or A5==0) and 0 or o1*0.6,b0+0.25
o1=-o1
A5+=1
K7=A5==1
end
if b0>=u9 then A2=0 end
local x,z=V0.X,V0.Z
if d<0.5 then
local Lb=s1[i+1] and s1[i+1].Position or G0
x,z=Lb.X-d0.X,Lb.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local D5=math.max(0.001,math.sqrt((x*x+z*z)*(1+A2*A2)))
local O4=Vector3.new((x-z*A2)/D5,0,(z+x*A2)/D5)
h:MoveTo((H7 or Z0 or I2) and A2==0 and d>=0.5 and q or d0+O4*math.clamp(d,8,20))
if K7 and not I2 then
Hb(b0)
K7=false
end
U3=d0
Z2.PreSimulation:Wait()
end
end
if I7(G0,B6) then h:MoveTo(G0);return true end
return false
end
local ok,v3=pcall(t1)
if (not ok or not v3) and r.Parent and h.Health>0 and H2==x1 and m0.Character==r.Parent then h:Move(Vector3.zero,false) end
if L4 then L4:Disconnect() end
if not ok then warn("BeeField travel",v3) end
return ok and v3
end
if T3() then return false end
if I7(G0,B6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not s9 then
for E5=1,3 do
if T3() then return false end
local U0
local ok,s1=pcall(function()
U0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=E5==1 and 8 or 5
})
U0:ComputeAsync(r.Position,G0)
if U0.Status==Enum.PathStatus.Success then return U0:GetWaypoints() end
end)
local Mb=false
if ok and s1 and #s1>0 and not T3() then
if (s1[#s1].Position-G0).Magnitude>B6 then table.insert(s1,{Position=G0}) end
Mb=Gb(s1,U0)
end
if U0 then U0:Destroy() end
if Mb then return true end
if T3() then return false end
if not ok or not s1 or #s1==0 then break end
end
end
if T3() then return false end
return Gb({{Position=G0}},nil)
end
local function w9(h,r,G0,k0)
return G1(h,r,G0,k0,4,false)
end
function a0.climbStump(h,r,k0)
local function H1(q,a4,x9)
if k0() then return false end
n0(y0,"Stump Field • "..a4)
return G1(h,r,q,k0,2.4,not x9,true)
end
local function D6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function E6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if D6(p)==0 then
if not H1(WP.chan_cau_thang_10,"Chân dốc",true) then
if k0() or D6(r.Position)==0 then return false end
end
p=r.Position
end
if D6(p)==1 then
if not H1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (D6(p)==2 and p.X<218 and p.Z>42) then
if not H1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if D6(p)~=2 then return false end
if not H1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for E5=1,2 do
if k0() then return false end
if E6() then return true end
if k0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,G0,R2)
local M7=c0=="Pepper Patch"
local F6=Vector3.new(-365.53,97.8,485.64)
if not M7 and c0~="Coconut Field" then return false end
local H2=x1
local function k0()
return x1~=H2 or R2() or not a0.scriptEnabled or not r.Parent
or m0.Character~=r.Parent or h.Health<=0
end
local function H1(x,y,z,o0)
if k0() then return false end
n0(y0,c0.." • "..o0)
return G1(h,r,Vector3.new(x,y,z),k0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=x1 or p.Y<76 then a0.middleRoot=nil end
if M7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,x1
end
local function Te()
local y9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Nb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local T0=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then T0=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then T0=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then T0=2 end
for i=T0,#y9 do
local q=y9[i]
if k0() then return false end
n0(y0,c0.." • Bậc đá "..i.."/4")
if not Nb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local N7=Vector3.new(-272,5,318)
if not H1(N7.X,N7.Y,N7.Z,"Chân đá") and (k0() or (r.Position-N7).Magnitude>9) then return false end
n0(y0,c0.." • Bậc đá 1/4")
end
local Y0,h4=os.clock(),-math.huge
local D0,Ob=math.huge,Y0
while not Nb(q) do
if k0() then return false end
local b0=os.clock()
if b0-Y0>5 or (i>1 and r.Position.Y<y9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local V0=q-r.Position
local U1=math.sqrt(V0.X^2+V0.Z^2)
h:MoveTo(q)
if U1<D0-0.5 then D0,Ob=U1,b0 end
local Pb=b0-Ob>=0.35
local f3=U1<22 or (i==1 and U1<=28)
if V0.Y>3 and (f3 or (Pb and U1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-h4>0.32 then
h4=b0
h.Jump=true
if Pb then
n0(y0,c0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
Z2.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not Te() or k0() then return false end
p=r.Position
end
local function Ue()
if not H1(-328,50,398,"Đến khe đá") or k0() then return false end
n0(y0,c0.." • Nhảy khe đá")
local Qb=Vector3.new(-339,81.5,455)
local Rb=Vector3.new(0,0,1)
local j0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function Sb()
if not k0() then h:Move(Rb,false) end
end
local Ve=pcall(function()
Z2:BindToRenderStep(j0,Enum.RenderPriority.Input.Value+1,Sb)
end)
local ok,l2=pcall(function()
local Y0=os.clock()
local h4=Y0-1
local F5,m1,Tb=r.Position.Y,Y0,r.Position.Z
while not k0() do
local b0,d0=os.clock(),r.Position
local x2=h.FloorMaterial~=Enum.Material.Air
if x2 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>F5+1 then F5,m1=d0.Y,b0 end
if d0.Z>Tb+0.8 then Tb,m1=d0.Z,b0 end
if b0-Y0>9 or b0-m1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Qb.X-d0.X)/math.max(5,Qb.Z-d0.Z),-0.85,0.85)
elseif b0-m1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-m1)*7),-0.95,0.95)
end
Rb=Vector3.new(dx,0,1).Unit
Sb()
if x2 and d0.Z>=403 and d0.Z<432 and b0-h4>=0.23 then
h4=b0
h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end)
if Ve then Z2:UnbindFromRenderStep(j0) end
if not ok then warn("BeeField gap",l2) end
if not k0() then h:Move(Vector3.zero,false) end
return ok and l2
end
local G6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
G6=Ue()
if k0() then return false end
p=r.Position
if not G6 then a0.gapRetry=os.clock()+20 end
end
if G6 and M7 then a0.middleRoot,a0.middleTrip=r,x1 end
local Ub=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not G6 and not Ub and (p.Y<64 or p.Z<385) then
if not H1(-368,50,385,"Cổng 35") then return false end
if not H1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Ub then
if not H1(-423,50,405,"Chân bậc phải") then return false end
end
local function Vb(x,y,z,o0)
n0(y0,c0.." • "..o0)
local r0=Vector3.new(x,y,z)
local Y0,h4=os.clock(),-math.huge
while not k0() do
local b0=os.clock()
local V0=r0-r.Position
local V3=h.FloorMaterial~=Enum.Material.Air
if V3 and math.abs(V0.Y)<3 and V0.X^2+V0.Z^2<=12 then return true end
if b0-Y0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(r0)
if V3 and V0.Y>3 and b0-h4>=0.3 then
h4=b0
h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end
if not Vb(-427,59.6,419,"Bậc phải") then return false end
if not Vb(-425,71.5,435,"Bậc đầu") then return false end
if not H1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if M7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not H1(-315,71.5,512,"Mép Coconut") then return false end
if not H1(-383,71.5,455,"Chân bậc") then return false end
if not H1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,x1
end
if a0.middleRoot==r then
if (r.Position-F6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not H1(F6.X,F6.Y,F6.Z,"Spirit Bear") then return false end
end
if k0() or h.FloorMaterial==Enum.Material.Air or (r.Position-F6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not H1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not H1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not G6 then
if p.Y>90 and not H1(-385,97.5,483,"Spirit Bear") then return false end
if not H1(-381,71.5,453,"Xuống Coconut") then return false end
if not H1(-332,81.5,452,"Mép bậc") then return false end
end
if k0() then return false end
n0(y0,"→ "..c0)
return G1(h,r,G0,k0,4,false)
end
local function z9(h,r,s1,G0,o0,R2,We)
local H2=x1
local function k0()
return H2~=x1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or m0.Character~=r.Parent or h.Health<=0 or (R2 and R2())
end
n0(y0,o0)
if We and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,k0) then
if not k0() then task.wait(0.45) end
return false
end
s1={WP.cong_10}
end
if G1(h,r,G0,k0,4,false) then return true end
if k0() then return false end
n0(y0,o0.." • Đổi tuyến")
local Xe=r.Position
for i,p in ipairs(s1 or {}) do
if k0() then return false end
if (r.Position-G0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=Ab then continue end
if not G1(h,r,p,k0,4,true,false,s1[i+1] or G0,s1[i-1] or Xe) and not G1(h,r,p,k0,4,false) then break end
end
if k0() then return false end
local O7=G1(h,r,G0,k0,4,false)
if not O7 and not k0() then task.wait(0.4) end
return O7
end
function a0.field()
if a0.autoQuest then return a0.questField or M1[1] end
local b=a0.boost
if b and g0.followBoost and b.base==M1[1] and b.untilTime>os.clock() then return b.name end
return M1[1]
end
function a0.bagTrip(i0,K0,f0)
local y2=not f0
local T3=false
local function P7()
if T3 then return true end
if y2 then return false end
local p=i0.Position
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
if dx*dx+dz*dz>144 then y2=true;return false end
local Wb=g6.Value
if Wb>0 and B4.Value<Wb then
T3=true
e2=false
K0:MoveTo(p)
return true
end
return false
end
local function i4(k0)
local Y0=os.clock()
local x2
while not y2 do
if k0() or P7() then return false end
if y2 then break end
local b0=os.clock()
if K0.FloorMaterial~=Enum.Material.Air then
x2=x2 or b0
if b0-x2>=0.35 then break end
else
x2=nil
end
if b0-Y0>=2 then break end
task.wait(0.05)
end
return true
end
return P7,i4,function() y2=true end
end
local function Xb()
local c0=a0.field()
return c0,c1[c0]
end
local function G5()
z2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
z2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function Ye(I1, A9)
I1    = I1    or 3
A9 = A9 or 0.3
for i = 1, I1 do
G5()
task.wait(A9)
end
end
local function Yb(K0, u0)
local G2 = m0:FindFirstChild("SpawnPos")
if not G2 then return end
if (G2.Value.Position - z6).Magnitude > 0.1 then return end
local Ze = workspace:WaitForChild("HivePlatforms")
for _, j4 in ipairs(Ze:GetChildren()) do
if not a0.autoFarm then return end
local P4 = j4:FindFirstChild("PlayerRef")
if P4 and P4.Value == m0.Name then
local H6 = j4:FindFirstChild("Platform")
if H6 then w9(K0, u0, H6.Position, nil) end
return
end
if P4 and P4.Value ~= nil and P4.Value ~= "" then continue end
local H6 = j4:FindFirstChild("Platform")
if not H6 then continue end
if not w9(K0, u0, H6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
Ye(1, 0.3)
if (G2.Value.Position - z6).Magnitude > 0.1 then
print("✅ Claimed:", j4.Name); return
end
if P4 and P4.Value == m0.Name then
print("✅ Claimed (ref):", j4.Name); return
end
end
end
local function B9(L0)
if L0:IsA("BasePart") then return L0.Position end
if L0:IsA("Model") then
if L0.PrimaryPart then return L0.PrimaryPart.Position end
local bp = L0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, af = pcall(function() return L0:GetPivot().Position end)
return ok and af or nil
end
return nil
end
local function Zb(L0)
local k4 = L0:FindFirstChild("Owner") or L0:FindFirstChild("Player")
if k4 then
if k4:IsA("ObjectValue") then return k4.Value == m0 end
if k4:IsA("StringValue") then return k4.Value == m0.Name end
if k4:IsA("IntValue") or k4:IsA("NumberValue") then return k4.Value == m0.UserId end
end
local C9 = L0:GetAttribute("Owner") or L0:GetAttribute("UserId")
if C9 ~= nil then
return C9 == m0.Name or C9 == m0.UserId
end
return nil
end
local function bf(h1, J0)
local Q4 = workspace:FindFirstChild("Gadgets")
if not Q4 then return false end
local I6 = F4[J0]
if I6 then
for i = #I6, 1, -1 do
local Q7 = I6[i]
if not Q7 or not Q7.Parent or Q7.Parent ~= Q4 then
table.remove(I6, i)
else
local d0 = B9(Q7)
if d0 and Z1(d0, h1) then
return true
end
end
end
if #I6 == 0 then F4[J0] = nil end
end
for _, s in ipairs(Q4:GetChildren()) do
if Zb(s) == true then
local d0 = B9(s)
if d0 and Z1(d0, h1) then
F4[J0] = F4[J0] or {}
if not table.find(F4[J0], s) then
table.insert(F4[J0], s)
end
return true
end
end
end
return false
end
local function cf(K0, u0, h1, J0)
if not D7 then return end
if bf(h1, J0) then
G4[J0] = 0
u5[J0]  = nil
return
end
if (G4[J0] or 0) >= te then return end
local ac = u5[J0]
if ac and os.clock() < ac then return end
local Q4 = workspace:FindFirstChild("Gadgets")
if not Q4 then return end
local J2 = h1.pos
if (u0.Position - J2).Magnitude > 8 then
local O7 = w9(K0, u0, J2, function()
return not a0.autoFarm or not D7 or a0.field()~=J0 or e2 or K0.Health <= 0
end)
if not O7 then return end
end
local W3 = {}
for _, L0 in ipairs(Q4:GetChildren()) do
W3[L0] = true
end
z2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
z2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local R7 = {}
local H3 = os.clock() + 1.0
while os.clock() < H3 do
task.wait(0.1)
if not u0 or not u0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(K0,u0) then break end
for _, L0 in ipairs(Q4:GetChildren()) do
if not W3[L0] and Zb(L0) ~= false then
local d0 = B9(L0)
if d0 and Z1(d0, h1) and (d0 - u0.Position).Magnitude <= 18 then
table.insert(R7, L0)
end
end
end
if #R7 > 0 then break end
end
if #R7 > 0 then
F4[J0]      = R7
G4[J0] = 0
u5[J0]  = nil
else
G4[J0] = (G4[J0] or 0) + 1
u5[J0]  = os.clock() + ue
end
end
local H5      = {}
local S7 = true
local bc = nil
for _,t in ipairs(I3) do if not b1.extra[t.id] then t7[t.id]=t.name end end
local I5 = U8
local l4={}
do
local K2=setmetatable({},{__mode="k"})
local df={10,45,math.huge}
local function D4(t)
local a=K2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or o9(t)~=a.id then
K2[t]=nil
return nil
end
end
return a
end
function l4.allowed(t,b0)
if not t or t.Parent~=I5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=D4(t)
if a and b0<a.untilTime then return false end
local D9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if D9 and D9:IsA("Decal") then
if D9.Transparency>=0.99 then
local f4=t:FindFirstChild("BackDecal")
if not f4 or not f4:IsA("Decal") or f4.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function l4.mark(t,m4)
if t.Parent~=I5 then return end
local a=D4(t) or {id=o9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=m4 and math.huge or os.clock()+df[math.min(a.tries,3)]
K2[t]=a
end
function l4.remove(t) K2[t]=nil end
end
local function ef()
table.clear(H5)
local J0 = a0.field()
if not J0 then return end
local h1 = c1[J0]
if not h1 then return end
for _, P0 in ipairs(I5:GetChildren()) do
if P0.Name == "C" and P0:IsA("BasePart") and Z1(P0.Position, h1) then
H5[P0] = true
end
end
S7 = false
end
a0.connect(I5.ChildAdded,function(P0)
if P0.Name ~= "C" or not P0:IsA("BasePart") then return end
local J0 = a0.field()
if not J0 then return end
local h1 = c1[J0]
if h1 and Z1(P0.Position, h1) then
H5[P0] = true
end
end)
a0.connect(I5.ChildRemoved,function(P0)
H5[P0] = nil
a0.decals[P0]=nil
l4.remove(P0)
end)
local z0={}
a4="Misc"
local function ff()
local R4,l1,n4={}, {}, {}
local J5={}
local E9=Za
local R0,m1,D0,cc,o4,J6,g1,dc=nil,0,math.huge,0,nil,{},0,0
local T7=0
local function D1(p) return Vector3.new(p.X,0,p.Z) end
local function u1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local K5,p4,S2={},{},{}
local K6=setmetatable({},{__mode="k"})
local g3=setmetatable({},{__mode="k"})
local N0,h3
local function U7(p,b0,i1)
for _,b in ipairs(p4) do
if i1 and b.plant==i1 then return b end
end
local b={p=p,t=b0,plant=i1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(p4,b)
return b
end
local function gf(x,p,b0)
if g3[x] then return g3[x] end
local m2,V1=nil,math.huge
for i1,J2 in pairs(S2) do
local d=u1(p,J2)
if d<12 and d<V1 and math.abs(J2.Y-p.Y)<40 then
m2,V1=i1,d
end
end
if m2 then g3[x]=U7(S2[m2],b0,m2);return g3[x] end
for _,b in ipairs(p4) do
local d=u1(p,b.p)
if math.abs((K5[x] or b0)-b.t)<1.4 and d<V1 and d<(b.plant and 40 or 22) then
m2,V1=b,d
end
end
g3[x]=m2 or U7(p,b0,nil)
return g3[x]
end
local q4=setmetatable({},{__mode="k"})
local ec=0
local V7,fc=true,0
local function hf(b0)
for x,O3 in pairs(q4) do
local M4=O3.origin
if not x.Parent then
q4[x]=nil
elseif not x:IsDescendantOf(O3.plant) or u1(x.Position,M4)>3.5
or x.Position.Y-M4.Y>3.5 then
R4[x]="petal"
K5[x]=b0
q4[x]=nil
g3[x]=U7(O3.center,b0,O3.plant)
end
end
end
local function jf(b0)
if b0<ec then return end
ec=b0+0.10
hf(b0)
for i=#p4,1,-1 do
if b0-p4[i].t>12 then table.remove(p4,i) end
end
if not V7 and b0<fc then return end
V7=false
fc=b0+2
local gc=workspace:FindFirstChild("Happenings")
local d2=gc and gc:FindFirstChild("PoppablePlants")
if not d2 then
for i1 in pairs(S2) do l1[i1]=nil end
table.clear(S2)
return
end
for _,i1 in ipairs(d2:GetChildren()) do
if i1.Name=="Bloom" then
local J2=i1:FindFirstChild("Pistil") or i1:FindFirstChild("Stem")
if J2 and J2:IsA("BasePart") then
S2[i1]=J2.Position
for _,B0 in ipairs(i1:GetDescendants()) do
if B0.Name=="Petal" and B0:IsA("BasePart") and not q4[B0] and not R4[B0] then
q4[B0]={origin=B0.Position,center=J2.Position,plant=i1}
end
end
end
end
end
for i1,p in pairs(S2) do
if i1.Parent~=d2 or not (i1:FindFirstChild("Pistil") or i1:FindFirstChild("Stem")) then
U7(p,b0,i1)
S2[i1]=nil;l1[i1]=nil
end
end
end
local function kf(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(I5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(E9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local W7=setmetatable({},{__mode="k"})
local hc={}
local lf={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function ic(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local v0=x
local S4=false
for _=1,4 do
if not v0 or v0==E9 or v0==workspace or v0.Name=="Crosshairs" then break end
for _,j0 in ipairs(lf) do
local F0=v0:GetAttribute(j0)
local T4=v0:FindFirstChild(j0)
if T4 and T4:IsA("ValueBase") then
local v=T4.Value
if v==nil or not (v==m0 or v==m0.Character or v==m0.Name or tonumber(v)==m0.UserId) then return false end
S4=true
end
if F0~=nil then
if F0~=m0.Name and tonumber(F0)~=m0.UserId then return false end
S4=true
end
end
if S4 then return true end
v0=v0.Parent
end
return true
end
local function jc(x)
if W7[x] then return end
local b0=os.clock()
local f0=k5(x) or "_"
local d2=hc[f0]
local y1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if y1~=1 and y1~=2 and y1~=3 then y1=nil end
if not d2 or b0-d2.time>1.5 or d2.n>=3 or (y1 and d2.used[y1]) then
d2={time=b0,n=0,used={}}
hc[f0]=d2
end
if not y1 then
y1=1
while d2.used[y1] do y1+=1 end
end
d2.used[y1]=true
d2.n+=1
W7[x]={index=y1,group=d2}
end
local function L6(x)
local k=kf(x)
if k=="effect" then J5[x]=true
elseif k then
if k=="precise" and ic(x) then jc(x) end
R4[x]=k;K5[x]=os.clock()
end
end
local function X7(x)
K6[x]=nil;g3[x]=nil;J5[x]=nil;R4[x]=nil;l1[x]=nil;J6[x]=nil;K5[x]=nil;W7[x]=nil
end
local L5={}
local B7={Bubbles=true,Crosshairs=true,Petals=true,Warnings=true,Particles=true,Happenings=true}
local function Y7(i0)
local M5=L5[i0]
if not M5 then return end
M5[1]:Disconnect()
M5[2]:Disconnect()
L5[i0]=nil
end
local function kc(i0)
if not B7[i0.Name] then
if i0:IsA("BasePart") then L6(i0) end
return
end
if L5[i0] or i0.Parent~=workspace then return end
if i0.Name=="Particles" then E9=i0 end
local N5=i0.Name=="Happenings"
local function lc(x)
if not x:IsA("BasePart") then return end
if N5 then
local p=x.Parent
while p and p~=i0 do
if p.Name=="Bloom" then V7=true;return end
p=p.Parent
end
end
L6(x)
end
local function mf(x)
if N5 and (S2[x] or q4[x] or x.Name=="Pistil" or x.Name=="Stem" or x.Name=="PoppablePlants") then V7=true end
X7(x)
end
L5[i0]={i0.DescendantAdded:Connect(lc),i0.DescendantRemoving:Connect(mf)}
for _,x in ipairs(i0:GetDescendants()) do lc(x) end
end
a0.connect(workspace.ChildAdded,kc)
a0.connect(workspace.ChildRemoved,function(i0)
if L5[i0] then
Y7(i0)
for _,Z7 in ipairs({R4,J5,l1,S2,q4}) do
for x in pairs(Z7) do
if not x:IsDescendantOf(workspace) then
X7(x);S2[x]=nil;q4[x]=nil
end
end
end
end
X7(i0)
end)
for _,x in ipairs(workspace:GetChildren()) do kc(x) end
O1.Destroying:Connect(function()
for i0 in pairs(L5) do Y7(i0) end
table.clear(R4);table.clear(J5);table.clear(l1);table.clear(K5);table.clear(S2);table.clear(p4)
end)
local Z7={}
local function mc(p,r)
local i=#n4+1
local q0=Z7[i]
if not q0 then q0={};if i<=64 then Z7[i]=q0 end end
q0.p=D1(p);q0.r=r
n4[i]=q0
end
local function nf(d0,b0)
if b0<T7 then return end
T7=b0+0.075
table.clear(n4)
if g0.mobs then
for _,m in ipairs(A4:GetChildren()) do
local B0=m:IsA("BasePart") and m or G7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if B0 and (not h or h.Health>0) and math.abs(B0.Position.Y-d0.Y)<20 and u1(B0.Position,d0)<170 then
mc(B0.Position,g0.gap+1.5)
end
end
end
if g0.red then
for x in pairs(J5) do
if not x.Parent then J5[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local w3=math.max(s.X,s.Z)
if w3<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local U4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if U4<=3 then
mc(x.Position,w3/2+2.5)
end
end
end
end
local function M6(p)
local v=math.huge
for _,h in ipairs(n4) do v=math.min(v,u1(p,h.p)-h.r) end
return v
end
local function r4(a,b)
if #n4==0 then return true end
local v=D1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(n4) do
local t=math.clamp(D1(h.p-a):Dot(v)/d,0,1)
if u1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function t3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and Z1(p,f)
end
local function go(h,p,b0)
if not o4 or u1(o4,p)>0.8 or b0-cc>0.32 then
h:MoveTo(p); cc=b0; o4=p
end
end
function z0.escape(h,i0,f)
local b0,d0=os.clock(),i0.Position
nf(d0,b0)
if M6(d0)>=0 then return false end
local p1,V1=d0,M6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if t3(p,f) then
local m=math.min(4,M6(p))-r*0.06
if m>V1 and M6(d0:Lerp(p,0.5))>=M6(d0)-0.1 then p1,V1=p,m end
end
end
if V1>1 then break end
end
R0=nil; go(h,p1,b0)
n0(y0,"Né nguy hiểm")
n0(ui.live,"Đang né  ·  "..#n4.." vùng")
return true
end
local S0,F9
local function nc()
S0=nil
N0=nil;h3=nil;R0=nil;o4=nil;T7=0
table.clear(l1);table.clear(J6);g1=0
end
z0.reset=nc
a0.avoidDuringMove=function(h,r)
if not g0.mobs and not g0.red then return false end
local _,f0=k5(r)
return z0.escape(h,r,f0)
end
function z0.tokenTurn()
if h3 then h3=nil end
end
function z0.safe(d0,p)
return not (g0.mobs or g0.red) or r4(d0,p)
end
local s4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function of(x,p,d0,V3,b0)
local a=K6[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
K6[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local U4=p.Y-V3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local L2=D1(d0-a.player)
local u2=D1(a.landing-a.player)
local G9=L2:Dot(L2)
if G9>0.0001 and G9<400 then
local u=math.clamp(u2:Dot(L2)/G9,0,1)
if (u2-L2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local pf=math.clamp(U4/math.max(12,-a.v.Y),0,0.42)
local N6=D1(a.v)*pf
if N6.Magnitude>9 then N6=N6*(9/N6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+N6,a.v.Y
end
local oc
local O5={}
local function qf(f)
local P5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if P5 and a0.questField==P5.field and f==c1[P5.field] then
return true,P5.mode,P5.colors,P5.key
end
return g0.petal,g0.petalMode,g0.petalColors,nil
end
function z0.step(h,r,f,rf)
local O6,P1,x3,N5=qf(f)
if N5~=oc then
N0=nil;h3=nil;T7=0;oc=N5
end
z0.preferred=nil
if not (g0.mobs or g0.red or O6 or g0.precise or g0.bubble) then
if R0 or N0 then nc() end
return false
end
local d0,b0=r.Position,os.clock()
local H9=F9 or b0
local C6=S0 and b0-F9<0.25 and u1(d0,S0)<20 and S0 or d0
S0,F9=d0,b0
local L2=D1(d0-C6)
local function sf(p,x)
local Y0=math.clamp(((K5[x] or H9)-H9)/math.max(0.001,b0-H9),0,1)
local t=math.clamp(D1(p-C6):Dot(L2)/math.max(0.001,L2:Dot(L2)),Y0,1)
return u1(C6+L2*t,p)<1.75
end
local function N4(q,V4,pc)
local J3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local J1=q+V4*J3
if t3(J1,f) and r4(d0,J1) and (not pc or pc(d0,J1)) then return J1 end
J3*=0.5
end
return q
end
if O6 then jf(b0) else N0=nil;h3=nil end
if (g0.mobs or g0.red) and z0.escape(h,r,f) then return true end
if not (g0.mobs or g0.red) then table.clear(n4) end
if not g0.precise and not O6 and not g0.bubble then return false end
if g1>0 and b0-dc>5 then table.clear(J6);g1=0 end
if h3 and b0-h3>1.2 then h3=nil end
local P6,p1,z1,Q5=math.huge
local n2,r0=0,nil
local Q6,R6=nil,math.huge
local a8,b8=nil,math.huge
local I9=false
table.clear(O5)
for x,k in pairs(R4) do
if not x.Parent then X7(x);continue end
if k=="petal" then
if not O6 or h3 or x.Transparency>=0.99 then continue end
local p=x.Position
local V3=f and f.pos.Y or d0.Y-3
if p.Y<V3-5 or p.Y>V3+85 or not t3(Vector3.new(p.X,V3,p.Z),f) then continue end
local E4=P1~=1 and x3[tostring(ui.petalColor(x.Color))]
if P1==3 and not E4 then continue end
local b=gf(x,p,b0)
if N0 and b~=N0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=of(x,p,d0,V3,b0)
if not q then continue end
if not t3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local f1=K6[x]
if f1.axis then
local c8=D1(f1.point-d0)
if c8:Dot(f1.axis)<=0 or b0>=f1.deadline then
f1.done=true
continue
end
if f1.refine and b0>f1.started+0.015 then
f1.refine=false
local d8=D1(q-d0)
if b0-f1.started<0.18 and c8.Magnitude>3.5
and d8:Dot(f1.axis)>0.7*d8.Magnitude and r4(d0,q) then
f1.point=q
f1.axis=d8*(1/math.max(0.001,d8.Magnitude))
end
end
q=f1.point
end
if u1(d0,q)<=2.2 then
f1.done=true
continue
end
f1.landing,f1.player,f1.sampleTime=q,d0,b0
if N0==b then n2+=1 end
if (l1[x] or 0)>b0 then continue end
if not r4(d0,q) then continue end
local d=u1(d0,q)
local Y1=P1==2 and E4==true
if (Y1 and not I9) or (Y1==I9 and d<P6) then
P6,p1,z1,Q5,I9=d,x,k,b,Y1
local V4=f1.axis or (D1(q-d0)*(1/d))
r0=N4(q,V4)
end
continue
end
if not g0[k] then continue end
local p=x.Position
if not t3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=u1(d0,p)
if k=="precise" then
if not ic(x) then
table.insert(O5,p)
continue
end
jc(x)
if g0.preciseLast and W7[x].index~=3 then
table.insert(O5,p)
continue
end
if J6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>g0.radius and R0~=x and not (g1>0 and g1<3) then continue end
elseif k=="bubble" then
if d>g0.radius then continue end
else continue end
if (l1[x] or 0)>b0 then continue end
if sf(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
J6[x]=true;g1=g0.preciseLast and 3 or g1%3+1;dc=b0
end
l1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not r4(d0,p) then continue end
if k=="precise" then
if d<b8 then a8,b8=x,d end
elseif d<R6 then Q6,R6=x,d end
end
if N0 then
if n2>0 then N0.empty=nil else N0.empty=N0.empty or b0 end
if (N0.empty and b0-N0.empty>=0.38) or b0-N0.t>12 then
N0=nil;h3=b0;p1=nil
end
end
if a8 then
p1,z1,Q5,r0=a8,"precise",nil,a8.Position
if #O5>0 then
local function e8(a,b)
local M0=D1(b-a)
for _,p in ipairs(O5) do
local u=math.clamp(D1(p-a):Dot(M0)/math.max(0.001,M0:Dot(M0)),0,1)
if u>0 and u1(a+M0*u,p)<3.2 then return false end
end
return true
end
if not e8(d0,r0) then
local M0=D1(r0-d0)
local A2=Vector3.new(-M0.Z,0,M0.X)*(1/math.max(1,M0.Magnitude))
local J9,qc=nil,math.huge
for _,p in ipairs(O5) do
for _,u2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+A2*u2
local N2=u1(d0,q)+u1(q,r0)
if N2<qc and t3(q,f) and r4(d0,q) and r4(q,r0)
and e8(d0,q) and e8(q,r0) then J9,qc=q,N2 end
end
end
if J9 then r0=J9 else R0=nil;o4=nil;return false end
else
r0=N4(r0,D1(r0-d0)*(1/math.max(0.001,b8)),e8)
end
else
r0=N4(r0,D1(r0-d0)*(1/math.max(0.001,b8)))
end
else
if Q6 and (not p1 or R6<P6) then
p1,z1,Q5,r0,P6=Q6,"bubble",nil,N4(Q6.Position,D1(Q6.Position-d0)*(1/math.max(0.001,R6))),R6
end
if p1 or N0 then
local t4,n,Y1=z0.bestToken(r,f,rf)
if Y1 and (not p1 or u1(d0,t4.Position)<=P6) then
z0.preferred={t4,n}
R0=nil;o4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not p1 then
R0=nil
if O6 and (N5 or g0.digBloom) and not N0 and not h3 and f then
local i1,rc,m2=nil,nil,math.huge
for f8,J2 in pairs(S2) do
local q=Vector3.new(J2.X,d0.Y,J2.Z)
local d=u1(d0,q)
if not f8.Parent or d>g0.radius or d>=m2 or not t3(q,f) or not r4(d0,q) then continue end
local sc=false
for _,b in ipairs(p4) do if b.plant==f8 then sc=true;break end end
if not sc and (l1[f8] or 0)<=b0 then i1,rc,m2=f8,q,d end
end
if i1 then
if z0.tree~=i1 or m2<z0.treeBest-0.6 then
z0.tree,z0.treeBest,z0.treeAt=i1,m2,b0
elseif b0-z0.treeAt>(m2<=4 and 12 or 2) then
l1[i1]=b0+5;z0.tree=nil;return false
end
n0(y0,"Đào cây Petal")
if m2>4 then go(h,rc,b0)
else a0.digBloomOnce(b0) end
return true
end
end
z0.tree=nil;o4=nil
return false
end
if Q5 then N0=Q5 end
if Q5 then
local f1=K6[p1]
if not f1.axis then
local V4=D1(f1.landing-d0)
f1.axis=V4*(1/math.max(0.001,V4.Magnitude))
f1.point=f1.landing
f1.started=b0
f1.refine=f1.v.Magnitude<0.01
f1.deadline=b0+math.clamp(V4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
R0=p1
n0(y0,"Petal • "..math.floor(u1(d0,r0)).." stud")
go(h,r0,b0)
return true
end
local d=u1(d0,p1.Position)
if R0~=p1 or d<D0-0.6 then R0=p1;m1=b0;D0=d
elseif b0-m1>1.15 then l1[p1]=b0+1.2;R0=nil;o4=nil;return false end
n0(y0,s4[z1].." • "..math.floor(d).." stud")
go(h,r0,b0)
return true
end
end
ff()
do
local W1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local f0,r0,Z0,y1,w0,K9=nil,nil,nil,0,0,0
local function U1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function z0.stopPatrol()
r0=nil
end
function z0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if f0~=f then f0,r0,y1=f,nil,0 end
local o1=math.clamp(h.WalkSpeed*0.13,4,12)
if r0 then
if U1(Z0,p)>1 then Z0,w0=p,b0 end
if U1(p,r0)>o1 and b0-w0<0.65 and z0.safe(p,r0) then
if b0-K9>0.45 then h:MoveTo(r0);K9=b0 end
return
end
r0=nil
end
for _,y6 in ipairs({0.29,0.15}) do
for _=1,#W1 do
y1=y1%#W1+1
local u2=W1[y1]
local q=Vector3.new(f.pos.X+u2[1]*f.sizeX*y6,p.Y,f.pos.Z+u2[2]*f.sizeZ*y6)
if U1(p,q)>o1+1 and Z1(q,f) and z0.safe(p,q) then
r0,Z0,w0,K9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function g8(u0,h1,tf)
if S7 then ef() end
local b0,d0=os.clock(),u0.Position
local D0,tc,Y1,U1=nil,nil,false,math.huge
for P0 in pairs(H5) do
if not P0.Parent then H5[P0]=nil;continue end
if P0==tf or not l4.allowed(P0,b0) then continue end
local p=P0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if Y1 and d>=U1 then continue end
local id=o9(P0)
local L9=id~=nil and d6[id]==true
if (Y1 and not L9) or (Y1==L9 and d>=U1) then continue end
if Z1(p,h1) and z0.safe(d0,p) then
D0,tc,Y1,U1=P0,id,L9,d
end
end
if D0 then return D0,t7[tc] or (Y1 and "⭐" or "🍯"),Y1 end
return nil,nil,false
end
z0.bestToken=g8
local function uf()
local M9={}
local function W4(v) return Vector3.new(v.X,0,v.Z) end
local function vf(p,G0,c0)
local N9=G0.Y-p.Y
local O9=W4(G0-p).Magnitude
if O9<45 or O9>1100 then return nil end
if N9<=-32 then return "Glide" end
if c0=="Hive" or N9<24 then return nil end
local uc=workspace:FindFirstChild("Toys")
if not uc then return nil end
local D0,j4,V1=nil,nil,math.huge
for _,o3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local o2=uc:FindFirstChild(o3)
local C0=o2 and o2:FindFirstChild("Platform")
if not C0 or not C0:IsA("BasePart") then continue end
local L2=W4(C0.Position-p).Magnitude
local E6=C0.Position.Y-p.Y
if E6>22 or E6< -32 or L2>330 then continue end
local wf=W4(G0-C0.Position).Magnitude
local P9=L2+math.abs(E6)*2+wf*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and o3=="Red Cannon" then P9-=80 end
if P9<V1 and (L2<O9 or N9>70) then
D0,j4,V1=o3,C0,P9
end
end
return D0,j4
end
local function x9(h,r,C0,k0)
local function Q9() return not C0.Parent or k0() end
if not G1(h,r,C0.Position,Q9,3,false) or Q9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not Q9() and W4(C0.Position-r.Position).Magnitude<6 and math.abs(C0.Position.Y-r.Position.Y)<7
end
local function xf(h,r,G0,c0,S6,k0)
local Y0=os.clock()
local M4=r.Position
local I2,R5=false,false
local x2
if S6 then G5() else h:Move(W4(G0-M4).Unit,false);h.Jump=true end
while not k0() and os.clock()-Y0<32 do
local S5=os.clock()-Y0
local p,v=r.Position,r.AssemblyLinearVelocity
local V0=W4(G0-p)
local T6=h.FloorMaterial==Enum.Material.Air
if T6 and (not S6 or p.Y-M4.Y>7 or v.Y>30) then I2=true end
if not I2 and S5>(S6 and 2.4 or 0.9) then break end
if I2 and not T6 then
x2=x2 or os.clock()
if os.clock()-x2>0.12 then break end
else x2=nil end
if I2 and T6 then
local U4=p.Y-G0.Y
local vc=W4(v)
local yf=v.Y< -1
local zf=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,U4)))/workspace.Gravity
local Af=(V0-vc*zf).Magnitude
local Bf=S6 and U4>0 and Af<27 and V0.Magnitude>12
if not R5 and yf and U4>6 and not Bf and not v2:GetFocusedTextBox() then
R5=true
z2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
z2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
n0(y0,"Dù • "..c0)
end
if R5 or not S6 then
local O4=V0-vc*0.14
h:Move(O4.Magnitude>2 and O4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return I2
end
function a0.airTravel(h,r,G0,c0,R2)
if not g0.air or os.clock()<(M9[c0] or 0) then return end
local function k0()
return not a0.scriptEnabled or not g0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or m0.Character~=r.Parent or R2()
end
if k0() or v2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local P1,C0=vf(r.Position,G0,c0)
if not P1 then return end
M9[c0]=os.clock()+25
local ok,wc=pcall(function()
n0(y0,C0 and ("Đến "..P1) or ("Bay về "..c0))
if C0 and not x9(h,r,C0,k0) then return false end
if k0() or v2:GetFocusedTextBox() then return false end
return xf(h,r,G0,c0,C0~=nil,k0)
end)
M9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",wc) end
if not k0() and (not ok or not wc) then y0.Text="Chuyển sang đường bộ" end
end
end
uf()
local function xc(G0)
local E0=workspace:FindFirstChild("Balloons")
local a1=E0 and E0:FindFirstChild("HiveBalloons")
if not a1 then return nil end
local R9,U6=0,false
for _,b in ipairs(a1:GetChildren()) do
local i0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not i0 then U6=true; continue end
local V0=i0.Position-G0
if math.abs(V0.X)>14 or math.abs(V0.Z)>28 then continue end
local o0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
o0=o0:FindFirstChild(c0)
if not o0 then return nil end
end
local L1=o0.Text:gsub("<.->",""):match("^[^/]+") or ""
local h8=L1:match("[%d%.,]+")
if not h8 then return nil end
local T2=tonumber((h8:gsub("%D","")))
if not T2 then return nil end
R9+=T2
end
if U6 and R9==0 then return nil end
return R9
end
local function Cf(X4,P2,T2,b0,y3)
if X4>0 then return false,nil end
if not P2 then return true,nil end
if T2~=0 then return false,nil end
y3=y3 or b0
return b0-y3>=3,y3
end
local function S9()
local pg=m0:FindFirstChildOfClass("PlayerGui")
local p2=pg and pg:FindFirstChild("ScreenGui")
local K1=p2 and p2:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox")
if not r1 or not K1.Visible then return nil end
local I0=r1.Text:lower()
if I0:find("stop making honey",1,true) then return "running" end
if I0:find("make honey",1,true) then return "start" end
end
local U2 = false
do
local yc=game:GetService("ReplicatedStorage")
local Y4,i8,K2,T9,U9
local function zc(c0)
local L0=yc:FindFirstChild(c0) or yc:FindFirstChild(c0,true)
if not L0 or not L0:IsA("ModuleScript") then return end
local ok,Ac=pcall(require,L0)
if ok and type(Ac)=="table" then return Ac end
end
local function T5(L0,V6,j0)
if not L0 or type(L0[V6])~="function" then return end
local ok,v
if j0==nil then ok,v=pcall(L0[V6]) else ok,v=pcall(L0[V6],j0) end
if ok and type(v)=="table" then return v end
if j0==nil then ok,v=pcall(L0[V6],L0) else ok,v=pcall(L0[V6],L0,j0) end
if ok and type(v)=="table" then return v end
end
local function Bc()
local F0=workspace:FindFirstChild("OsTime")
local n=F0 and tonumber(F0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function Df()
local b0=os.clock()
if not T9 or b0-T9>15 then
T9=b0
Y4=Y4 or zc("ClientStatCache")
end
if g0.followBoost and not i8 and (not U9 or b0-U9>15) then
U9=b0
i8=zc("BuffTileModule")
end
local j1=T5(Y4,"Get") or (Y4 and Y4.ToyTimes and Y4) or {}
local I1=j1.ToyTimes
if type(I1)~="table" then I1=T5(Y4,"Get","ToyTimes") end
if type(I1)=="table" and I1.ToyTimes then I1=I1.ToyTimes end
if type(I1)=="table" and not I1.CoreStats and not I1.Eggs then K2=I1 else K2=nil end
return j1
end
local function j8(e)
if not e.pad then return end
local i0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
if not i0 or (i0.Position-e.pad.Position).Magnitude>6 then return end
local p2=pg:FindFirstChild("ScreenGui")
local K1=p2 and p2:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox")
if not r1 or not K1.Visible then return end
local I0=r1.Text:lower():gsub("<[^>]+>","")
local c0=e.name:lower()
if not I0:find(c0,1,true) or I0:find("ticket") or I0:find("cost") or I0:find("buy") then return end
if c0=="field booster" and (I0:find("blue") or I0:find("red")) then return end
local h,m,s=I0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=I0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local Ef,Ff,Gf=I0:match("(%d+)%s*h"),I0:match("(%d+)%s*m"),I0:match("(%d+)%s*s")
local z3=(tonumber(Ef) or 0)*3600+(tonumber(Ff) or 0)*60+(tonumber(Gf) or 0)
if z3>0 then return z3 end
if I0:find("%d") or I0:find("wait") or I0:find("cooldown") or I0:find("require") then return end
if I0:find("use "..c0,1,true) or I0:find("use the "..c0,1,true) then return 0 end
end
local function Hf(q0,b0)
local X1=j8(q0)
if X1 and X1<=3600 then
q0.wealthUntil=b0+X1
elseif not q0.wealthUntil then
q0.wealthUntil=b0+math.max(0,3600-time())
end
local w0=K2 and K2[q0.name]
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if w0 and w0>1e12 then w0=w0/1000 end
if w0 and w0>b0-3600 and w0<=b0 and w0>(q0.wealthStamp or 0) then
q0.wealthStamp=w0
if not X1 then q0.wealthUntil=math.max(q0.wealthUntil,w0+3600) end
end
return math.clamp(math.ceil(q0.wealthUntil-b0),0,3600)
end
local function c8(q0,o2,b0)
if q0.name=="Wealth Clock" then return Hf(q0,b0) end
if not o2 or o2:FindFirstChild("CostType") or o2:FindFirstChild("CostAmount") then return end
local Cc=o2:FindFirstChild("Cooldown")
local k8=Cc and tonumber(Cc.Value)
if not k8 or k8<=0 then return end
local X1=j8(q0)
if X1 and X1>0 and X1<=k8+1 then q0.observedUntil=b0+X1 end
if q0.observedUntil and q0.observedUntil>b0 then return math.ceil(q0.observedUntil-b0) end
local w0=K2 and K2[q0.name]
if w0==nil then
local a1=m0:FindFirstChild("ToyTimes")
local v=a1 and a1:FindFirstChild(q0.name)
if v then w0=v.Value elseif K2 then return 0
elseif q0.knownUntil and q0.knownUntil>b0 then return math.ceil(q0.knownUntil-b0)
elseif X1==0 then return 0 else return end
end
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if not w0 then return end
if w0==0 then return 0 end
if w0>1e12 then w0=w0/1000 end
if w0<1000000000 or w0>b0+10 then return end
q0.knownUntil=k8+w0
return math.max(0,math.ceil(q0.knownUntil-b0))
end
local function Dc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function l8(t,b0)
if type(t)~="table" then return end
local J1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local Y0=tonumber(t.TimerStart or t.StartTime or t.Start)
local z3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not J1 and Y0 and z3 then J1=Y0+z3 end
if J1 and J1>b0 and J1<b0+86400 then return J1 end
if Y0 and z3 and Y0>0 and Y0<1000000000 and z3>0 and z3<=86400 then
local m8=workspace:FindFirstChild("ServerTime")
local t0=m8 and tonumber(m8.Value)
if t0 and t0>=Y0 and t0<Y0+z3 then return b0+Y0+z3-t0 end
end
end
local function If(j1,b0)
local C1={}
for c0 in pairs(c1) do
local o0=c0.." Boost"
local p0=type(j1.FieldBoosts)=="table" and j1.FieldBoosts[c0]
local n8=j1.ActiveBuffs or j1.Buffs
local J1=l8(p0,b0) or l8(type(n8)=="table" and n8[o0],b0)
if not J1 and i8 then
local V2=T5(i8,"GetBuffTile",o0)
J1=l8(V2,b0) or l8(V2 and V2.Timer,b0)
end
if J1 then C1[c0]=J1 end
end
return C1
end
local A3={}
local function Q3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(Df)
if ok then a0.machineStats=p0 else K2=nil end
a0.readingStats=false
end)
end
local j1=a0.machineStats or {}
local b0=Bc()
local a1=workspace:FindFirstChild("Toys")
local v5=false
for _,q0 in ipairs(ui.stations) do
local o2=a1 and a1:FindFirstChild(q0.name)
local C0=o2 and o2:FindFirstChild("Platform")
q0.pad=C0 and C0:IsA("BasePart") and C0 or nil
local cd=o2 and o2:FindFirstChild("Cooldown")
q0.free=o2 and (q0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not o2:FindFirstChild("CostType") and not o2:FindFirstChild("CostAmount")
q0.left=c8(q0,o2,b0)
q0.sample=os.clock()
v5=v5 or q0.left~=nil
local s0=Dc(q0.left)
if not q0.pad and q0.name~="Wealth Clock" then s0="Thiếu máy"
elseif q0.pad and not q0.free then s0="Bỏ qua"
elseif (q0.left or 0)==0 and (q0.retry or 0)>os.clock() then s0="Thử lại sau"
elseif q0.left==nil then s0=a0.usingStation==q0 and "Đang kiểm tra" or "Cần đến máy" end
n0(q0.clock,s0)
q0.clock.TextColor3=s0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if g0.followBoost then
local ok,n8=pcall(If,j1,b0)
if ok then A3=n8 end
end
if a0.boost and (not g0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=M1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..Dc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not v5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not g0.autoBooster and not g0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function q1(I0)
a0.note=I0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=I0
end
local function P2()
local p2=pg:FindFirstChild("ScreenGui")
local K1=p2 and p2:FindFirstChild("ActivateButton")
if K1 and K1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if g0[e.key] and g0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if P2() then
local ok,W2=pcall(Q3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
q1("Không đọc được cooldown")
if not a0.stationError then warn(W2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local V9=0
local function Ec(e)
return g0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not v2:GetFocusedTextBox() and j8(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function Fc(e)
if not Ec(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return g0[e.master] and not (e.booster and a0.boost and g0.followBoost)
end
local function W9()
local t1=a0.oneShot
if not t1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
q1("Use All • Đã xác nhận "..t1.ok.."/"..t1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then W9();return end
if a0.usingStation then q1("Đang sử dụng máy, hãy đợi hoàn tất");return end
Q3()
local t1={pending={},total=0,ok=0}
local X0=0
for _,e in ipairs(ui.stations) do
if g0[e.key] then X0+=1 end
if Ec(e) then t1.pending[e]=true;t1.total+=1 end
end
if t1.total==0 then
q1(X0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=t1
ui.once.Text="Dừng Use All"
V9=0
end)
local function m2(r)
if U2 or a0.usingStation or os.clock()<V9 then return end
if e2 and a0.autoFarm then return end
if not a0.autoFarm and S9()=="running" then return end
local D0,U1=nil,math.huge
for _,e in ipairs(ui.stations) do
if Fc(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<U1 then D0,U1=e,d end
end
end
if not D0 and a0.oneShot then W9() end
return D0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return m2(r)~=nil
end
local function f2(e)
if v2:GetFocusedTextBox() then return false end
return j8(e)==0
end
function a0.visitStation(h,r)
local e=m2(r)
if not e then return false end
local C0,H2,p3=e.pad,x1,M1[1]
local X9=false
local t1=a0.oneShot
local function o8()
return H2~=x1 or not a0.scriptEnabled or U2 or (e2 and a0.autoFarm)
or a0.oneShot~=t1 or (not t1 and not g0[e.master])
or not g0[e.key] or not C0.Parent or not r.Parent or m0.Character~=r.Parent or h.Health<=0
or p3~=M1[1] or C0.Parent:FindFirstChild("CostType")~=nil or C0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function p8()
if o8() or not Fc(e) or e.pad~=C0 or not f2(e) then return end
local W3=A3
local Gc=os.clock()
G5()
repeat
task.wait(0.2)
if o8() then return end
if e.left and e.left>0 and e.sample>Gc then
X9=true
if e.booster and g0.followBoost then
for c0,J1 in pairs(A3) do
if J1>(W3[c0] or 0)+1 then
a0.boost={name=c0,expires=J1,base=p3,untilTime=os.clock()+J1-Bc()}
q1("Buff • "..c0)
return true
end
end
else
q1("Đã dùng "..e.short)
return true
end
end
until os.clock()-Gc>5
if X9 then
q1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,l2=pcall(p8)
a0.usingStation=nil
if t1 and t1==a0.oneShot then
t1.pending[e]=nil
if ok and l2 then t1.ok+=1 end
if not next(t1.pending) then W9() end
end
V9=os.clock()+1
if not ok then warn("BeeField station",l2) end
if (not ok or not l2) and (not t1 or t1==a0.oneShot or not next(t1.pending)) then
if not o8() or X9 or (t1 and not next(t1.pending)) then e.retry=os.clock()+45 end
if not o8() then q1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local Y9 = false
local function q8()
z0.stopPatrol()
a0.autoFarm = not a0.autoFarm
x1+=1
z0.reset()
if not a0.autoFarm then
local h=m0.Character and m0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
n0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
Y9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
Ie(a0.autoFarm)
end
local function Jf()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function A0(A1,x,y,w,h)
local f=Instance.new("Frame",A1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];H0(f,7)
if w>100 and h>28 then a0.rim(f,0.75) end
return f
end
local function o0(A1,x,y,w,h,B1,I0,o3)
local l=Instance.new("TextLabel",A1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=o3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=B1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=I0
return l
end
local l0=A0(B2,253,231,237,32)
o0(l0,8,0,82,32,12,"Auto Quest")
local t2=e1(l0,u(139,3),u(94,26),"Danh sách ›")
t2.TextSize=12;t2.BackgroundColor3=e0[3];H0(t2,5)
local B3=A0(B2,510,-65,338,335)
a0.shade(B3,4,1,90)
a0.rim(B3,0.42)
B3.Visible=false
local Q0=o0(B3,14,4,275,32,15,"Danh sách quest")
local f3=e1(B3,u(302,6),u(28,26),"×")
f3.TextSize=18;H0(f3,5)
local function Hc(on)
B3.Visible=on
t2.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
t2.Activated:Connect(function() Hc(not B3.Visible) end)
f3.Activated:Connect(function() Hc(false) end)
local q1=o0(B3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local u4=Instance.new("ScrollingFrame",B3)
u4.Position=u(10,40);u4.Size=u(318,263);u4.BackgroundTransparency=1
u4.BorderSizePixel=0;u4.ScrollBarThickness=4;u4.CanvasSize=u(0,0)
local j1=A0(B2,253,99,237,127)
y0.Parent=j1
y0.Position=u(4,2);y0.Size=u(229,19)
y0.TextSize=11;y0.TextTruncate=Enum.TextTruncate.AtEnd
y0.BackgroundTransparency=1
local M0=A0(j1,124,25,1,96);M0.BackgroundColor3=e0[5]
local Kf=e0[6]
local Z9=c(255,208,83)
local Lf=A0(j1,126,22,108,103)
Lf.BackgroundColor3=e0[1]
local function r8(x,y,w,j0,Ic)
o0(j1,x,y,w,11,10,j0,Ic==Z9 and Z9 or (x>=126 and e0[6] or Kf))
return o0(j1,x,y+11,w,14,11,"—",Ic)
end
local E4=r8(7,24,114,"Field đã chọn")
local Mf=r8(7,51,114,"Field đang farm",e0[2])
local R0=r8(7,78,114,"Quest đang làm")
local U5=o0(j1,7,112,115,13,10,"P/s —  H/s —",e0[2])
U5.RichText=true
U5.BackgroundTransparency=0
U5.BackgroundColor3=e0[1]
U5.TextXAlignment=Enum.TextXAlignment.Center
H0(U5,4)
R0.Size=u(114,22);R0.TextWrapped=true;R0.TextYAlignment=Enum.TextYAlignment.Top
local W6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
W6[i]=r8(131,24+(i-1)*25,104,k,i%2==0 and Z9 or e0[2])
end
local b2,X0,l1,i3={},{},{},{}
a0.questChoices=X0
local V5={"Polar Bear","Bucko Bee","Riley Bee"}
local a3={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function s8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function aa(v0)
local v3={}
local function L6(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=s8(x.Text)
if t~="" then table.insert(v3,t) end
end
end
L6(v0)
for _,x in ipairs(v0:GetDescendants()) do L6(x) end
return v3
end
local function p2() return pg:FindFirstChild("ScreenGui") end
local function X6(q)
return q.npc~=nil and table.find(V5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local t8,u8,ba
local v8,Z4={},{}
local function ca() ba=true end
local function Jc()
for _,L4 in ipairs(v8) do L4:Disconnect() end
table.clear(v8)
for _,L4 in pairs(Z4) do L4:Disconnect() end
table.clear(Z4)
end
local function Kc(v)
ca()
if not Z4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
Z4[v]=v:GetPropertyChangedSignal("Text"):Connect(ca)
end
end
local function Y7(v)
ca()
if Z4[v] then Z4[v]:Disconnect();Z4[v]=nil end
end
O1.Destroying:Connect(Jc)
local function w8()
local i0=p2()
if u8 and t8 and i0 and t8:IsDescendantOf(i0) and not ba then return u8 end
local Lc=i0 and i0:FindFirstChild("Menus")
local da=Lc and Lc:FindFirstChild("Quests",true)
local a5=da and (da:FindFirstChild("Content",true) or da)
local C1={}
local Mc=a5~=t8
if Mc then
Jc()
t8=a5
u8=nil
if a5 then
v8[1]=a5.DescendantAdded:Connect(Kc)
v8[2]=a5.DescendantRemoving:Connect(Y7)
end
end
if not a5 then return C1 end
local ea=a5:GetDescendants()
if Mc then for _,v in ipairs(ea) do Kc(v) end end
local C3={}
for _,v1 in ipairs(ea) do
if v1.Name~="TitleBar" and not (v1.Name=="Title" and not v1.Parent:FindFirstChild("TitleBar") and v1.Parent.Name~="TitleBar") then continue end
local A0=v1.Parent
local c0=""
for _,s in ipairs(aa(v1)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or C1[c0] then continue end
local q={name=c0,tasks={}}
if v1:IsA("GuiObject") then
table.insert(C3,{y=v1.AbsolutePosition.Y,q=q})
end
for _,O0 in ipairs(V5) do if c0:find(O0,1,true) then q.npc=O0 end end
if not q.npc then
local fa=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local a1=fa and workspace:FindFirstChild("NPCs")
if a1 and a1:FindFirstChild(fa) then q.npc=fa end
end
local j1=a0.machineStats
local N0=j1 and type(j1.Quests)=="table" and j1.Quests.Active
if type(N0)=="table" then
for j0,X3 in pairs(N0) do
if type(X3)=="table" and (j0==c0 or X3.Name==c0 or X3.Title==c0) then
for _,O0 in ipairs(V5) do
if X3.NPC==O0 or X3.Giver==O0 then q.npc=O0 end
end
end
end
end
local X1,Nc=0,0
local ga={}
for _,x in ipairs(A0:GetDescendants()) do
if x==v1 or x:IsDescendantOf(v1) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=s8(x.Text):lower():gsub(",","")
if t=="" then continue end
local x0=x.Parent
if x0~=A0 and not ga[x0] then
local x8=table.concat(aa(x0)," "):lower():gsub(",","")
local _,n=x8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not x8:find("complete!",1,true)) or (n==0 and x8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=x8;ga[x0]=true
end
elseif ga[x0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local l2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(V5) do
if t:find(O0:lower(),1,true) then q.npc=O0;q.ready=true end
end
end
if a or l2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
X1+=1
if l2 then Nc+=1;continue end
local M0=t
if a and not t:find("%a") and x.Parent~=A0 then M0=table.concat(aa(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,M0)
end
end
q.ready=q.ready or (X1>0 and X1==Nc) or c0:lower():find("complete!",1,true)~=nil
C1[c0]=q
end
table.sort(C3,function(a,b)return a.y<b.y end)
if #C3>0 and (#C3==1 or C3[1].y<C3[#C3].y) then
local v4={}
for _,x in ipairs(ea) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=s8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#C3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if C3[m].y<=y then lo=m else hi=m-1 end
end
local R1=C3[lo]
if y<=R1.y or t==R1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(V5) do
if t:find(O0:lower(),1,true) and (not R1.q.npc or R1.q.npc==O0) then
R1.q.npc=O0;R1.q.handIn=true;R1.q.ready=true
end
end
end
local Oc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Oc or t:match("^%d+%s*/") or t=="complete!" then
v4[R1]=v4[R1] or {}
table.insert(v4[R1],{y=y,t=t,action=Oc})
end
end
for R1,b2 in pairs(v4) do
table.sort(b2,function(a,b)return a.y<b.y end)
local Y6={}
local Pc,U6=0,0
local X1={}
for _,x0 in ipairs(b2) do
local t=x0.t
if not x0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local D0=24
local h6=""
for _,ha in ipairs(b2) do
local d=math.abs(ha.y-x0.y)
if not ha.action and d<D0 then D0=d;h6=" "..ha.t end
end
t=t..h6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Pc+=1;continue end
if not a then U6+=1 end
if a and not X1[t] then X1[t]=true;table.insert(Y6,t) end
end
if R1.q.handIn then table.clear(R1.q.tasks);R1.q.ready=true
elseif #Y6==0 and Pc>0 and U6==0 and #R1.q.tasks==0 then
R1.q.ready=true
elseif #Y6>0 then
R1.q.ready=false
for _,M0 in ipairs(R1.q.tasks) do
if not X1[M0] and not M0:match("^%d+%s*/") and not M0:find("complete!",1,true) and not M0:match("^collect ") and not M0:match("^defeat ") then
table.insert(Y6,M0)
end
end
R1.q.tasks=Y6
end
end
end
u8,ba=C1,false
return C1
end
local function m8(sp)
local y8=sp:FindFirstChild("TimerGui",true)
local o0=y8 and y8:FindFirstChild("TimerLabel",true)
if y8 and y8.Enabled and o0 and o0.Visible then
local t=s8(o0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local j1=a0.machineStats
local I1=j1 and j1.MonsterTimes
local Z0=type(I1)=="table" and tonumber(I1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if Z0 and cd and Z0>1e9 then return math.max(0,math.ceil(Z0+cd.Value-workspace:GetServerTimeNow())) end
end
local ia,z8,ja={},{},{}
local S1
local function ka(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local Nf={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function Of(j3)
local S4=false
local function Qc(F0)
return F0~=nil and (F0==m0 or F0==m0.Character or F0==m0.Name
or tonumber(F0)==m0.UserId or (typeof(F0)=="Instance" and m0.Character and F0:IsDescendantOf(m0.Character)))
end
for _,j0 in ipairs(Nf) do
local T4=j3:FindFirstChild(j0)
if T4 and T4:IsA("ValueBase") then
if not Qc(T4.Value) then return false end
S4=true
end
local v=j3:GetAttribute(j0)
if v~=nil then
if not Qc(v) then return false end
S4=true
end
end
return S4
end
local function Pf(E0)
local b0=os.clock()
local la={}
for c0,q in pairs(E0) do
if not X0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then la[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local X2,D3={},{}
local function Rc(c0,f0,n2)
if not f0 or not n2 then return end
if n2==0 then
X2[c0]=X2[c0] or {};X2[c0][f0]=true
else D3[c0]=math.min(D3[c0] or math.huge,n2) end
end
local a1=workspace:FindFirstChild("MonsterSpawners")
local A8
for id,f0 in pairs(a3) do
local z1=ka(id)
local sp=a1 and a1:FindFirstChild(id)
local n2=sp and m8(sp)
if n2 and n2>0 then
ia[id]=b0+n2
z8[id]=nil
elseif ia[id] then
n2=math.max(0,math.ceil(ia[id]-b0))
end
if n2 and n2>0 then Rc(z1,f0,n2) end
if not la[z1] then z8[id]=nil;continue end
if (n2 and n2>0) or z8[id] or (ja[id] or 0)>b0 or (l1[f0] or 0)>b0 then continue end
if S1 and S1.id==id then
if b0-S1.start>75 then ja[id]=b0+90 else A8=S1 end
elseif not A8 and c1[f0] then
A8={id=id,field=f0,start=b0}
end
end
S1=A8
if S1 then S1.quest=la[ka(S1.id)] end
for _,j3 in ipairs(A4:GetChildren()) do
local B0=G7(j3)
if B0 and Of(j3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if j3.Name:lower():find(c0,1,true) then
local f0=k5(B0)
Rc(c0,f0,0)
end
end
end
end
if S1 and X2[ka(S1.id)] then S1=nil end
return X2,D3
end
function a0.checkSpawn(h,r,f0)
if not a0.autoQuest or not S1 or S1.field~=f0 then return false end
local p=S1
local a1=workspace:FindFirstChild("MonsterSpawners")
local sp=a1 and a1:FindFirstChild(p.id)
local r0=c1[f0].pos
if sp then
local B0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if B0 then r0=B0.Position end
end
local Sc=r0-r.Position
local d=Vector3.new(Sc.X,0,Sc.Z).Magnitude
n0(y0,"Kiểm tra • "..p.id)
if d>14 then
p.arrived=nil
if not p.move or os.clock()-p.move>0.5 then
p.move=os.clock()
h:MoveTo(Vector3.new(r0.X,r.Position.Y,r0.Z))
end
else
p.arrived=p.arrived or os.clock()
if os.clock()-p.arrived>=3 then
if sp then z8[p.id]=true else ja[p.id]=os.clock()+90 end
S1=nil
end
end
return true
end
local Qf={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function Tc(t)
local f0
for f in pairs(c1) do
if t:find(f:lower(),1,true) and (not f0 or #f>#f0) then f0=f end
end
return f0
end
local function Rf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local f0=Tc(t)
if f0 then
local i,j=t:find(f0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local x3={}
for Sf in t:gmatch("%a+") do
local id=Qf[Sf]
if id then x3[tostring(id)]=true end
end
return f0 or M1[1] or "Sunflower Field",x3
end
local function Uc(E0,X2,D3,b0)
local Z6={}
local ma,m1={},{}
local B8,g3={},nil
local na=false
local k3,o1
local function oa(f0,t,pa)
if not f0 or not c1[f0] or (l1[f0] or 0)>b0 then return end
ma[f0]=(ma[f0] or 0)+pa
m1[f0]=m1[f0] or {}
table.insert(m1[f0],t)
if not B8[f0] or pa>B8[f0].weight then B8[f0]={name=g3,weight=pa} end
end
for c0,q in pairs(E0) do
if not X0[c0] then continue end
g3=c0
if q.ready and q.npc and (l1[q.npc] or 0)<=b0 then o1=o1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,z1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(z1,1,true) and not (z1=="rhino beetle" and t:find("rhino")) then continue end
for f0 in pairs(X2[z1] or {}) do oa(f0,t,3) end
if D3[z1] and (not k3 or D3[z1]<k3.time) then k3={name=z1,time=D3[z1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local f0,x3=Rf(t)
if f0 then
Z6[f0]=Z6[f0] or {}
for k in pairs(x3) do Z6[f0][k]=true end
oa(f0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local f0=Tc(t)
if not f0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then f0="Rose Field"
elseif t:find("blue pollen") then f0="Pine Tree Forest"
elseif t:find("white pollen") then f0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then na=c0 end
end
oa(f0,t,1)
end
end
end
local D0,V1=nil,0
for f0,n in pairs(ma) do
if n>V1 or (n==V1 and f0==a0.questField) then D0,V1=f0,n end
end
a0.questPetals=nil
if D0 and Z6[D0] then
local x3=Z6[D0]
local j0=D0
for i=1,11 do if x3[tostring(i)] then j0..=":"..i end end
a0.questPetals={field=D0,colors=x3,key=j0,mode=next(x3) and 3 or 1}
end
if D0 then table.sort(m1[D0]) elseif na then return M1[1],"general",o1,k3,na end
return D0,D0 and table.concat(m1[D0],"|"),o1,k3,D0 and B8[D0].name
end
local function Vc(E0)
for c0,q in pairs(E0) do
local g2=q.npc and i3[q.npc]
if not g2 or not X6(q) then continue end
if os.clock()>g2.expires then i3[q.npc]=nil;continue end
if (not E0[g2.old] and not g2.before[c0]) or (c0==g2.old and g2.removed and not q.ready) then
X0[g2.old]=nil;X0[c0]=true;i3[q.npc]=nil
end
end
end
local function Tf(E0)
for _,O0 in ipairs(V5) do
local Wc=O0..":"
local a7
for c0,q in pairs(E0) do
if q.npc==O0 and X6(q) then
if a7 then a7=nil;break end
a7=c0
end
end
if a7 then
local j2={}
for c0,on in pairs(X0) do
if on and not E0[c0] and c0:sub(1,#Wc)==Wc then table.insert(j2,c0) end
end
if #j2>0 then
for _,c0 in ipairs(j2) do X0[c0]=nil end
X0[a7]=true
i3[O0]=nil
end
end
end
end
local A3,o1,w0,y3={},nil,nil,0
local b7,qa,Xc
local function Q3()
if a0.talking then return end
local E0=w8()
A3=E0
a0.plannedQuest=nil
a0.questPetals=nil
Vc(E0)
Tf(E0)
local g1=0
for c0 in pairs(E0) do if X0[c0] then g1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and B3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Xc~=E0 or not b7 then
Xc=E0
local s4={}
for c0 in pairs(E0) do table.insert(s4,c0) end
table.sort(s4,function(a,b)
if (X0[a]==true)~=(X0[b]==true) then return X0[a]==true end
return a<b
end)
local j0=tostring(g1).."|"..table.concat(s4,"\n")
if b7~=j0 then
for c0,b in pairs(b2) do if not E0[c0] then b:Destroy();b2[c0]=nil end end
for i,c0 in ipairs(s4) do
local b=b2[c0]
if not b then
b=e1(u4,u(0,0),u(310,34),"")
b2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;H0(b,5)
b.Activated:Connect(function()
X0[c0]=not X0[c0] or nil
b7=nil
if not X0[c0] and A3[c0] and X6(A3[c0]) then i3[A3[c0].npc]=nil end
a0.questField=nil;o1=nil;w0=nil;table.clear(l1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=X0[c0] and e0[3] or e0[4]
b.Text=(X0[c0] and "  ✓  " or "  ○  ")..c0
end
Q0.Text="Danh sách quest  ·  "..g1.."/"..#s4
u4.CanvasSize=u(0,#s4*38)
b7=j0
end
end
end
if not a0.autoQuest or not a0.autoFarm or g1==0 then
o1=nil;a0.questField=nil;w0=nil
n0(q1,not next(E0) and "Mở Quests trong game để đồng bộ" or g1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if U2 or e2 or a0.talking then
if U2 or e2 then q1.Text="Đợi nộp phấn và Balloon" end
y3=os.clock();return
end
if qa and qa(E0) then return end
for c0,q in pairs(E0) do
if X0[c0] and q.ready and q.npc and (l1[q.npc] or 0)<=os.clock() then
if not o1 then x1+=1;z0.stopPatrol() end
o1=q;a0.questField=nil;w0=nil
n0(q1,"Chờ tới NPC • "..q.npc)
return
end
end
local X2,D3=Pf(E0)
if S1 then
a0.questField=S1.field;o1=nil;w0=nil
a0.plannedQuest=S1.quest
n0(q1,"Dò • "..S1.id)
return
end
local b0=os.clock()
local f0,c7,O0,k3,Yc=Uc(E0,X2,D3,b0)
if f0 and (c7~=w0 or f0~=a0.questField) then w0=c7;y3=b0 end
local i0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
if f0 and (not i0 or not c1[f0] or not Z1(i0.Position,c1[f0])) then y3=b0 end
if f0 and c7~="general" and b0-y3>90 then
l1[f0]=b0+120
f0,c7,O0,k3,Yc=Uc(E0,X2,D3,b0)
w0=c7;y3=b0
end
a0.questField=f0;o1=O0
a0.plannedQuest=f0 and Yc or nil
local Zc=M1[1] or "Chọn field dự phòng"
n0(q1,O0 and ("Trả • "..O0.npc) or (f0 and ("Quest → "..f0) or ("Dự phòng • "..Zc)))
if k3 and not O0 and not f0 then q1.Text=string.format("%s %d:%02d · %s",k3.name,math.floor(k3.time/60),k3.time%60,f0 or Zc) end
end
local v=Vector3.new
local sa={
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
local function Uf(W1,p)
local T0,u1=1,math.huge
for i=2,#W1 do
local a=W1[i-1]
local d=W1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local ad=p-(a+d*t)
local V1=ad.Magnitude+math.abs(ad.Y)
if V1<u1 then u1=V1;T0=i end
end
return T0,u1
end
local function Vf(h,r,r0,k0)
local Wf=os.clock()+6
local bd=0
local dd=-math.huge
while not k0() and os.clock()<Wf do
local p=r.Position
if math.abs(p.X-r0.X)>6 then return false end
local x2=h.FloorMaterial~=Enum.Material.Air
if p.Y>=r0.Y-1 and math.abs(p.Z-r0.Z)<4 then return true end
h:MoveTo(r0)
if x2 and p.Y<r0.Y-1 and os.clock()>bd and p.Y>dd+1 then
dd=p.Y;bd=os.clock()+0.5;h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end
local function ed(q,h,r,k0,C1)
local W1=sa[q.npc]
if not W1 then return true end
local T0,u2=Uf(W1,r.Position)
if not C1 and (u2>13 or T0==2 and (r.Position-W1[1]).Magnitude<14) then
n0(y0,"Đến cửa • "..q.npc)
if not G1(h,r,W1[1],k0,3,false) then return false end
T0=2
elseif C1 then
if u2>24 then return false end
if (r.Position-W1[#W1]).Magnitude<21 then T0=#W1 else T0-=1 end
end
local Xf=C1 and -1 or 1
for i=T0,C1 and 1 or #W1,Xf do
if k0() then return false end
n0(y0,(C1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#W1)
local r0=W1[i]
local ok=false
for E5=1,2 do
if k0() then return false end
if not C1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=Vf(h,r,r0,k0)
else
ok=G1(h,r,r0,k0,2.5,true,true)
end
if ok then break end
if not k0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function N0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and X0[q.name] and not e2 and not U2
end
local function Yf(h,r,C0,k0)
if (r.Position-C0.Position).Magnitude<7 then return true end
if g0.air and r.Position.Y<95 then a0.airTravel(h,r,C0.Position,"Polar Bear",k0) end
if k0() then return false end
if r.Position.Y<60 then
if not G1(h,r,WP.cong_15,k0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if k0() or not G1(h,r,p,k0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not G1(h,r,WP.chan_doc_mountain,k0,4,false) then return false end
if not G1(h,r,WP.giua_doc_mountain,k0,3,true,true) then return false end
end
if r.Position.Z< -162 and not G1(h,r,WP.giua_doc_mountain_2,k0,3,false,true) then return false end
if r.Position.Z< -130 and not G1(h,r,WP.giua_doc_mountain_3,k0,3,false,true) then return false end
if r.Position.Z< -100 and not G1(h,r,WP.giua_doc_mountain_4,k0,3,false,true) then return false end
return G1(h,r,C0.Position,k0,3,false,true)
end
local function ta(T1,O0)
if not T1 or not T1:IsA("GuiObject") or not T1.Visible then return end
local f2,l3,p1
local v4={}
for _,v in ipairs(T1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local v0=v
while v0 and v0~=T1 and (not v0:IsA("GuiObject") or v0.Visible) do v0=v0.Parent end
if v0~=T1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==O0:lower():gsub("^gifted ","") then l3=true end
if t:lower():find("click to continue",1,true) then
f2=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then p1=true end
table.insert(v4,t)
end
end
if #v4==0 and not f2 then return end
local i2=T1:FindFirstChild("ButtonOverlay") or T1:FindFirstChild("ButtonOverlay",true)
if i2 and (not i2:IsA("GuiButton") or not i2.Visible) then i2=nil end
return T1,l3 and not p1 and (f2 or i2),table.concat(v4,"\n"),l3,i2
end
local d7,W5=nil,0
local function C8(i0,O0)
if not i0 then return end
local D8=i0:FindFirstChild("NPC")
local d,p,M0,m,o=ta(D8,O0)
if m and p then return d,p,M0,m,o end
if d7 and d7.Parent then
local v0=d7
while v0 and v0:IsA("GuiObject") and v0.Visible do
local N1,W0,Y3,ok,i2=ta(v0,O0)
if ok and W0 then return N1,W0,Y3,ok,i2 end
v0=v0.Parent
end
end
if (D8 and D8:IsA("GuiObject") and not D8.Visible and not a0.talking) or not i0.GetDescendants or os.clock()<W5 then return d,p,M0,m,o end
W5=os.clock()+1.2
for _,v in ipairs(i0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local v0=v.Parent
local y5=true
while v0 and v0~=pg do
if (v0:IsA("GuiObject") and not v0.Visible) or (v0:IsA("ScreenGui") and not v0.Enabled) then y5=false;break end
v0=v0.Parent
end
if not y5 then continue end
v0=v.Parent
while v0 and v0:IsA("GuiObject") do
local N1,W0,Y3,ok,i2=ta(v0,O0)
if ok then
d7=v0
return N1,W0,Y3,ok,i2
end
v0=v0.Parent
end
d7=v.Parent
d=d or v.Parent
end
return d,p,M0,m,o
end
local function Zf(T1,f2,i2,E5,O0,Q1)
if not z2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local fd=game:GetService("GuiService"):GetGuiInset()
dx,dy=fd.X or 0,fd.Y or 0
end)
local function ua(x,y)
for _,X5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if X5==T1 or X5:IsDescendantOf(T1) then return true end
if X5.Active or X5:IsA("GuiButton") or X5:IsA("TextBox") then
return false,"Vướng "..X5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function gd(E1)
if not E1 or E1.AbsoluteSize.X<1 or E1.AbsoluteSize.Y<1 then return end
local p=E1.AbsolutePosition+E1.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,b5=ua(x,y)
if ok then
if E5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and b5=="Chưa khớp tọa độ" then
local ag,va=ua(x+dx,y+dy)
if ag then return x+dx,y+dy,x+dx,y+dy end
b5=va
end
return nil,b5
end
local T0=(E5~=1 and i2) or f2
local x,y,mx,my=gd(T0)
if not x and i2 and i2~=f2 then
local ax,ay,bx,by=gd(T0==f2 and i2 or f2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() z2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or v2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,va=ua(x,y)
if not ok then return false,va end
local X2,K1,R0,l3=C8(p2(),O0)
if R0~=Q1 or X2~=T1 or not l3 or not K1 then return false,"UI đã đổi" end
z2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
z2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function hd(q,h,r)
local R5,_,_,l3=C8(p2(),q.npc)
local e7=R5 and l3
local a1=workspace:FindFirstChild("NPCs")
local O0=a1 and a1:FindFirstChild(q.npc)
local C0=O0 and O0:FindFirstChild("Platform")
if C0 and not C0:IsA("BasePart") then C0=nil end
if not e7 and not C0 then q1.Text="Thiếu bệ • "..q.npc;return end
local H3=os.clock()+120
local y2=e7
local c5
local function k0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not X0[q.name]
or not r.Parent or m0.Character~=r.Parent or h.Health<=0 then return true end
if y2 then return false end
return not N0(q) or (not e7 and not C0.Parent) or os.clock()>H3
end
local function s0(Y3)
n0(q1,Y3)
n0(y0,Y3)
end
s0("Đến bệ • "..q.npc)
if e7 then
s0("Tiếp tục thoại • "..q.npc)
elseif R5 then
n0(q1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not Yf(h,r,C0,k0) then return end
elseif sa[q.npc] then
if (r.Position-C0.Position).Magnitude>=7 then
if not ed(q,h,r,k0,false) or k0() then return end
if not G1(h,r,C0.Position,k0,3,true,true) then return end
end
elseif not z9(h,r,{},C0.Position,"Trả quest • "..q.npc,k0) then return end
if k0() then return end
if not e7 then s0("Kiểm tra E • "..q.npc) end
H3=os.clock()+40
local d5=X6(q)
local W3={}
for c0 in pairs(w8()) do W3[c0]=true end
local Z3,wa,jd=0,0,false
local xa=false
local ya,E8,e5=nil,0,0
while not k0() do
task.wait(0.35)
if k0() then return end
if v2:GetFocusedTextBox() then s0("Đang nhập chữ");continue end
local i0=p2()
if not i0 then c5=nil;s0("Chờ ScreenGui");continue end
local K1=i0:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox",true)
local T1,f2,Q1,l3,i2=C8(i0,q.npc)
if y2 and not T1 then
local N1=i0:FindFirstChild("NPC")
if N1 and N1:IsA("GuiObject") and N1.Visible then
c5=nil
s0("Chờ câu tiếp • "..q.npc)
continue
end
c5=c5 or os.clock()
if os.clock()-c5<3 then
s0("Xác nhận đóng • "..q.npc)
continue
end
y2=false
if k0() then return end
end
if T1 then
y2=true
c5=nil
H3=os.clock()+40
if not l3 then
s0("Chờ đóng hội thoại khác")
continue
end
if Z3==0 then
Z3=1
if d5 then i3[q.npc]={old=q.name,before=W3,expires=os.clock()+120} end
end
if d5 and i3[q.npc] then i3[q.npc].expires=os.clock()+120 end
wa=os.clock()+1
if Q1~=ya then
s0("Đọc thoại • "..q.npc)
ya,E8,e5=Q1,os.clock()+0.2,0
continue
end
if not f2 then s0("Chờ nút • "..q.npc);continue end
if e5>=3 then
s0("Thử lại thoại • "..q.npc)
if os.clock()<E8+2 then continue end
e5=0
end
if os.clock()>=E8 then
local ok,kd,b5=pcall(Zf,T1,f2,i2,e5,q.npc,Q1)
if ok and kd then
e5+=1
s0("Click "..e5.." • "..q.npc)
elseif not ok then
s0("Lỗi click • "..q.npc)
warn("BeeField NPC click",kd)
e5+=1
else
s0(b5.." • "..q.npc)
end
E8=os.clock()+1.5
end
elseif not C0 or not C0.Parent or (r.Position-C0.Position).Magnitude>=8 then
return
elseif os.clock()>wa then
ya=nil
local E0=w8()
if Z3>0 then
if not d5 and not E0[q.name] then return end
if d5 then
local g2=i3[q.npc]
if not E0[q.name] and g2 then g2.removed=true end
for c0,za in pairs(E0) do
if za.npc==q.npc and X6(za) and ((not W3[c0] and not E0[q.name]) or
(c0==q.name and g2 and g2.removed and not za.ready)) then
s0("Đã nhận • "..q.npc)
return
end
end
if xa then
s0("Chờ quest mới • "..q.npc)
continue
end
if not E0[q.name] then
s0("Nhận tiếp • "..q.npc)
end
end
if E0[q.name] or not d5 then
s0("Chưa thấy thoại • "..q.npc)
if Z3>=2 or jd or not E0[q.name] or not E0[q.name].ready then continue end
if not r1 or not K1.Visible or not r1.Text:lower():find("talk") then continue end
jd=true;Z3=0
end
end
if not K1 or not K1.Visible then s0("Chờ nút E • "..q.npc);continue end
local I0=r1 and r1.Text:lower() or ""
if not I0:find(q.npc:lower(),1,true) and K1.GetDescendants then
for _,v in ipairs(K1:GetDescendants()) do
if v:IsA("TextLabel") or v:IsA("TextButton") then
local F0=v.ContentText:lower()
if v.Visible and F0:find(q.npc:lower(),1,true) then I0=F0;break end
end
end
end
if not I0:find(q.npc:lower(),1,true) then s0("Chưa đúng E • "..q.npc);continue end
if not I0:find("talk") or I0:find("buy") or I0:find("cost") then return end
if Z3>=2 then s0("Chờ quest mới • "..q.npc);continue end
if Z3==0 then
if not E0[q.name] or not E0[q.name].ready then return end
if d5 then i3[q.npc]={old=q.name,before=W3,expires=os.clock()+120} end
end
xa=Z3>0 and d5
s0((xa and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
y2=true;c5=nil
G5();Z3+=1;wa=os.clock()+2
end
end
end
local f7={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=o1
local f5=a0.retryQuest
if f5 then
if not N0(f5) or not A3[f5.name] or not A3[f5.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(l1[f5.npc] or 0) then
n0(q1,"Thử lại • "..f5.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or f5
end
end
if not q or not N0(q) then return false end
o1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,W2=pcall(hd,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and X0[q.name]
and r.Parent and m0.Character==r.Parent and h.Health>0 do
local i0=p2()
local N1=i0 and i0:FindFirstChild("NPC")
if not N1 or not N1:IsA("GuiObject") or not N1.Visible then break end
n0(q1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,W2=pcall(hd,q,h,r)
end
local Aa=false
local cg,g7=pcall(w8)
if cg then
local g2=i3[q.npc]
Aa=(not g7[q.name] and (next(g7)~=nil or (g2 and g2.removed))) or
(g2 and g2.removed and g7[q.name] and not g7[q.name].ready)
end
if Aa and sa[q.npc] and N0(q) and m0.Character==r.Parent and h.Health>0 then
local H3=os.clock()+45
local function dg()
return not N0(q) or not r.Parent or m0.Character~=r.Parent or h.Health<=0 or os.clock()>H3
end
local eg,l2=pcall(ed,q,h,r,dg,true)
if not eg or not l2 then q1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if Aa then
f7[q.name]=nil
l1[q.npc]=nil
Vc(g7)
pcall(Q3)
elseif N0(q) then
f7[q.name]=(f7[q.name] or 0)+1
if f7[q.name]>=3 then
f7[q.name]=nil
l1[q.npc]=os.clock()+30
n0(q1,"Chưa trả được • "..q.npc)
else
l1[q.npc]=os.clock()+4
a0.retryQuest=q
n0(q1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",W2) end
return true
end
qa=function(E0)
if a0.talking then return true end
local i0=p2()
for c0,q in pairs(E0) do
if not X0[c0] or not q.ready or not q.npc then continue end
local T1,_,_,l3=C8(i0,q.npc)
if not T1 or not l3 then continue end
local k1=m0.Character
local h=k1 and k1:FindFirstChildOfClass("Humanoid")
local r=k1 and k1:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
x1+=1
z0.stopPatrol()
o1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,M3=b3(l0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then q8() end
if not on then a0.questPetals=nil;a0.questField=nil;o1=nil;w0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) b7=nil;M3(on) end
task.spawn(function()
local M2=a0.formatAmount
local function ld(I0)
local h8,fg=I0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local F0=tonumber(h8)
if F0 then return F0*(({k=1e3,m=1e6,b=1e9,t=1e12})[fg] or 1) end
end
local E3,W5={},0
local h7,i7,w4=nil,{},{}
local function Ba()
for _,v in ipairs(w4) do v:Disconnect() end
table.clear(w4);i7={};table.clear(E3);h7=nil
end
O1.Destroying:Connect(Ba)
local function md(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then i7[v]=true end
end
local function gg(i0,b0)
if not i0 then if h7 or E3[1] or E3[2] then Ba() end;return end
if not i0.Enabled then return end
if i0~=h7 then
Ba()
h7=i0;W5=0
w4[1]=i0.DescendantAdded:Connect(md)
w4[2]=i0.DescendantRemoving:Connect(function(v) i7[v]=nil end)
for _,v in ipairs(i0:GetDescendants()) do md(v) end
end
if (not E3[1] or not E3[2]) and b0>=W5 then
W5=b0+1
local nd=i0.AbsoluteSize.X/2
for v in pairs(i7) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-nd)>370 then continue end
if ld(v.ContentText) then
local y1=d0.X+v.AbsoluteSize.X/2<nd and 2 or 1
E3[y1]=v
end
end
end
local function T5(i)
local v=E3[i]
if not v or not v:IsDescendantOf(i0) then E3[i]=nil;if not w4[1] then h7=nil end;return nil end
local v0=v
while v0 and v0~=i0 do
if v0:IsA("GuiObject") and not v0.Visible then return 0 end
v0=v0.Parent
end
return ld(v.ContentText) or 0
end
if E3[1] and E3[2] and w4[1] then
for _,c in ipairs(w4) do c:Disconnect() end
table.clear(w4)
i7={}
end
return T5(1),T5(2)
end
local at=os.clock()
local Y5,Z5
local od,pd,Ca,Da=0,0,0,0
local qd
while a0.scriptEnabled do
local b0=os.clock()
local rd=a0.autoFarm and not U2 and not a0.usingStation
local E1=rd and not e2 and not a0.talking and a0.field()
local k1=E1 and m0.Character
local i0=k1 and k1:FindFirstChild("HumanoidRootPart")
local K0=i0 and k1:FindFirstChildOfClass("Humanoid")
local f0=K0 and K0.Health>0 and Z1(i0.Position,c1[E1]) and E1
if f0 and f0==qd then
local S5=b0-at
if Y5 then od+=Y5*S5; Ca+=S5 end
if Z5 then pd+=Z5*S5; Da+=S5 end
end
qd=f0
at=b0
if a0.updateStats then a0.updateStats() end
Y5,Z5=gg(p2(),b0)
if Y5 then a0.peakPollen=math.max(a0.peakPollen or 0,Y5) end
if Z5 then a0.peakHoney=math.max(a0.peakHoney or 0,Z5) end
if not a0.minimized and a0.activeTab=="farm" then
local j7
if rd and a0.autoQuest then
if a0.talking then j7=a0.dialogQuest
elseif not e2 and a0.questField and not o1 then j7=a0.plannedQuest end
end
n0(E4,M1[1] or "Chưa chọn")
n0(Mf,f0 or "Không farm")
n0(R0,j7 and X0[j7] and j7 or "Không làm")
n0(U5,'P/s '..M2(Y5)..'  <font color="#FFD053">H/s '..M2(Z5)..'</font>')
n0(W6[1],M2(Ca>0 and od/Ca))
n0(W6[2],M2(Da>0 and pd/Da))
n0(W6[3],M2(a0.peakPollen));n0(W6[4],M2(a0.peakHoney))
end
task.wait(a0.eco==3 and 0.75 or a0.eco==2 and 0.5 or 0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(X0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,W2=pcall(Q3)
if not ok then
a0.questField=nil;o1=nil;q1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",W2) end
end
end
task.wait(1)
end
end)
end
Jf()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (U2 and 0.15 or 0.05) or (g0.standalone and (g0.red or g0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or g0.autoBooster or g0.autoDispenser then
local k1=m0.Character
local h=k1 and k1:FindFirstChildOfClass("Humanoid")
local r=k1 and k1:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if g0.standalone and (g0.red or g0.mobs) and not U2 then
local c=m0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not v2:GetFocusedTextBox() then
local _,f=k5(r)
if not z0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local k1 = m0.Character
if not k1 then continue end
local u0 = k1:FindFirstChild("HumanoidRootPart")
local K0 = k1:FindFirstChild("Humanoid")
if not u0 or not K0 or K0.Health <= 0 then continue end
if a0.talking then continue end
if not Y9 then
Y9 = true
Yb(K0, u0)
end
if e2 then
if U2 then continue end
U2 = true
local hg=c1[a0.field()]
local H2=x1
task.spawn(function()
local ok, W2 = pcall(function()
local c2 = m0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local F3 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not F3 or F3.Health <= 0 then return end
local P7,i4,ig=a0.bagTrip(h2,F3,hg)
local function sd()
return H2~=x1 or not a0.autoFarm or not a0.scriptEnabled or m0.Character~=c2 or not h2.Parent or F3.Health<=0
end
if not i4(sd) then return end
local G2 = m0:FindFirstChild("SpawnPos")
if not G2 or (G2.Value.Position - z6).Magnitude < 1 then
Yb(F3, h2)
G2 = m0:FindFirstChild("SpawnPos")
if not G2 or (G2.Value.Position - z6).Magnitude < 1 then
n0(y0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local G0 = G2.Value.Position
local function a6()
return sd() or P7() or (not e2 and not g0.balloon)
end
if a6() then return end
local function jg()
local c = m0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - G0).Magnitude <= 50 then return {} end
local td = ab(h) or (#M1 > 0 and a0.field() or nil)
return td and Oe(td, h.Position) or {}
end
a0.airTravel(F3,h2,G0,"Hive",a6)
if a6() then return end
if not z9(F3,h2,jg(),G0,"🍯 Full → về hive",a6) then return end
if a6() or (h2.Position-G0).Magnitude>8 then return end
ig()
F3:MoveTo(h2.Position)
local kg=8
local lg  = 8
local mg = 6
local og     = 3
local ud = B4.Value
local F8 = 0
local vd  = lg
local Ea    = 0
n0(y0,"Đang nộp phấn...")
task.wait(0.25)
if a6() then return end
if S9()~="running" then G5() end
local k7,S0
local wd=os.clock()
while task.wait(0.25) do
if H2~=x1 or not a0.scriptEnabled or not a0.autoFarm or m0.Character~=c2
or not h2.Parent or F3.Health<=0 then return end
if (h2.Position-G0).Magnitude>kg+2 then
k7=nil
F3:MoveTo(G0)
n0(y0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local X4=B4.Value
local T2
if g0.balloon then T2=xc(G0) end
local l2
l2,k7=Cf(X4,g0.balloon,T2,b0,k7)
if l2 then
e2=false
n0(y0,"Đã nộp xong • Quay lại ruộng")
break
end
local m1=X4<ud or (T2 and S0 and T2<S0)
ud,S0=X4,T2
if m1 then
F8=0; Ea=0; vd=mg
else
F8+=0.25
end
local o0="Phấn "..math.floor(X4)
if g0.balloon then
o0..="  •  Balloon "..(T2 and tostring(T2) or "chưa đọc được")
if k7 then o0..="  •  Xác nhận hết" end
end
n0(y0,o0)
if not k7 and F8>=vd and b0-wd>=8 then
local f2=S9()
if f2=="start" or (X4>0 and f2==nil and Ea<og) then
G5(); wd=b0; Ea+=1; F8=0
elseif f2~="running" then
n0(y0,o0.."  •  Kiểm tra nút E")
end
end
end
end)
if not ok then
warn("❌ Lỗi khi nộp phấn:", W2)
end
U2 = false
end)
continue
end
if U2 then continue end
if a0.turnQuest(K0,u0) then continue end
if a0.visitStation(K0,u0) then continue end
if not a0.field() then
n0(y0,"Chưa chọn field nào")
K0:MoveTo(u0.Position)
continue
end
if a0.field() ~= bc then
bc = a0.field();S7=true;a0.middleRoot=nil
z0.reset()
table.clear(u5)
table.clear(G4)
end
local J0, h1 = Xb()
if not Z1(u0.Position,h1) then J0=nil end
if J0 then a0.middleRoot=nil end
if J0 and a0.checkSpawn(K0,u0,J0) then continue end
if not J0 then
local Y2, Fa = Xb()
if not Y2 then
n0(y0,"Không tìm thấy field")
continue
end
if Z1(u0.Position, Fa) then continue end
local A6   = Fa.pos
local R2 = function() return not a0.autoFarm or e2 or a0.field()~=Y2 end
if Y2~="Pepper Patch" or a0.middleRoot~=u0 or a0.middleTrip~=x1 then
a0.airTravel(K0,u0,A6,Y2,R2)
end
if R2() or not u0.Parent or K0.Health<=0 then continue end
if Z1(u0.Position,Fa) then z0.reset();continue end
if a0.route35(K0,u0,Y2,A6,R2) or R2() then continue end
if (Y2=="Pepper Patch" or Y2=="Coconut Field") and (u0.Position.Y<66 or u0.Position.Z<423 or a0.middleRoot==u0) then task.wait(0.35);continue end
local U0      = nil
local Ga = ab(u0)
if Ga and Ga ~= Y2 then
U0 = Me(Ga, Y2, u0.Position)
end
if not U0 then
U0 = Ne(Y2, u0.Position)
end
z9(K0, u0, U0, A6,
"→ Đến field: " .. Y2, R2,Y2=="Stump Field")
continue
end
if z0.step(K0,u0,h1) then z0.stopPatrol(); continue end
cf(K0, u0, h1, J0)
if not a0.autoFarm or e2 or a0.field()~=J0 or not u0.Parent or K0.Health<=0 then z0.stopPatrol();continue end
local E1, c0, Ha = g8(u0, h1, nil)
if not E1 then
n0(y0,"[" .. J0 .. "] Đang di chuyển trong ruộng")
z0.patrol(K0,u0,h1)
continue
end
z0.stopPatrol()
local H2=x1
local xd,Ia,J4=os.clock()+0.05,0,0
local S0,D0,m1,yd,zd
local function O4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local J3=math.clamp(K0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local r0=Vector3.new(q.X+dx*J3,d0.Y,q.Z+dz*J3)
if not Z1(r0,h1) or not z0.safe(d0,r0) then r0=q end
K0:MoveTo(r0)
yd,zd=q,b0
end
local function G8(t,n,Y1)
E1,c0,Ha=t,n,Y1
J4=os.clock()
Ia=J4+0.1
S0,D0,m1=u0.Position,math.huge,J4
O4(S0,t.Position,J4)
n0(y0,"["..J0.."] "..n..(Y1 and " ?" or ""))
end
G8(E1,c0,Ha)
while a0.scriptEnabled do
Z2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or x1~=H2 or e2
or a0.field()~=J0 or not u0.Parent or K0.Health<=0 or m0.Character~=k1 then break end
if a0.stationDue(u0) then break end
local b0=os.clock()
local d0=u0.Position
if not Z1(d0,h1) then break end
local H8=not l4.allowed(E1,b0)
local m4,I8=false,false
if not H8 then
local q=E1.Position
local dx,dz=d0.X-S0.X,d0.Z-S0.Z
local D5=dx*dx+dz*dz
local u=1
if D5>0.0001 and D5<400 then
u=math.clamp(((q.X-S0.X)*dx+(q.Z-S0.Z)*dz)/D5,0,1)
end
local x,z=S0.X+u*dx-q.X,S0.Z+u*dz-q.Z
local y=S0.Y+u*(d0.Y-S0.Y)-q.Y
local D1=x*x+z*z
m4=D1+y*y<16 or (D1<2.25 and math.abs(y)<5)
I8=not Z1(q,h1) or not z0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<D0-0.4 then D0,m1=d,b0 end
if not m4 and not I8 and b0-zd>=0.14 and
((yd-q).Magnitude>1.5 or b0-m1>=0.14) then O4(d0,q,b0) end
end
S0=d0
local Ad=b0-J4>Je or b0-m1>0.38
local J8=H8 or m4 or I8 or Ad
if H8 or m4 then
if m4 then l4.mark(E1,true) end
z0.tokenTurn()
end
if Ad and not (H8 or m4 or I8) then l4.mark(E1,false) end
local l7
if J8 or b0>=xd then
xd=b0+0.05
if z0.step(K0,u0,h1,J8 and E1 or nil) then break end
l7=z0.preferred
end
if not J8 and l7 and l7[1]~=E1 then
G8(l7[1],l7[2],true)
elseif J8 then
local t,n,p=g8(u0,h1,E1)
if not t then
n0(y0,"["..J0.."] Đang di chuyển trong ruộng")
z0.patrol(K0,u0,h1)
break
end
G8(t,n,p)
elseif not Ha and b0>=Ia then
Ia=b0+0.1
local t,n,p=g8(u0,h1,E1)
if t and p then G8(t,n,p) end
end
end
end
end)
d4.MouseButton1Click:Connect(q8)
a0.connect(v2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or v2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then q8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local Q1=a0.statsPage
local u=UDim2.fromOffset
local K8=Color3.fromRGB(255,208,83)
local L8=Color3.fromRGB(110,215,137)
local qg=Color3.fromRGB(255,93,69)
local function r1(x,y,w,h,c)
local b=Instance.new("Frame",Q1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function r3(x,y,w,t,c,rg)
local b=x7(Q1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=rg and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local x4={}
for i,x in ipairs({9,254}) do
local A0=r1(x,7,237,62)
H0(A0,6)
a0.shade(A0,4,7,70)
a0.rim(A0,0.7)
local d1=r3(x+8,29,32,i==1 and "🍯" or "🕒",e0[2])
d1.TextSize=23
for j,o0 in ipairs(i==1 and {"Honey 60 phút","Trung bình / giờ","Balloon trung bình"} or {"Honey hiện có","Honey cả phiên","Thời gian chạy"}) do
local y=12+17*(j-1)
r3(x+42,y,110,o0)
x4[#x4+1]=r3(x+150,y,79,"—",(j==3 and e0[2] or K8),true)
end
end
local M8,Ja={},{}
for i,y in ipairs({76,170}) do
local bg=r1(9,y,482,89,e0[1])
H0(bg,6)
r3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and K8 or L8)
Ja[i]=r3(245,y+2,237,"",nil,true)
for k=0,2 do
local M0=r1(18,y+21+24*k,464,1,e0[5])
M0.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
r3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
M8[i]={}
end
local b6=1
function a0.resizePlots()
b6=1+(a0.eco or 0)
local w3=120/b6
for i=1,2 do
local x0=M8[i]
for j=#x0,w3+1,-1 do
x0[j].b:Destroy()
x0[j]=nil
end
for j=1,#x0 do
local v1=x0[j]
local x=math.floor((j-1)*464/w3)
v1.b.Position=u(18+x,145+(i-1)*94)
v1.w=math.floor(j*464/w3)-x
v1.h=nil
end
end
end
local function F7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local M2=a0.formatAmount
local N8={}
for i=1,120 do N8[i]={id=-1} end
local Y0=os.clock()
local Z0,Bd,Cd=Y0,0,Y0
local g5=v7:FindFirstChild("Honey")
local S0=g5 and g5.Value
local Ka,Dd,g1=0,0,0
local I1,Ed,T0,B1,La={},{},1,0,0
local function sg(id)
local m7=0
for _,b in ipairs(N8) do
if b.id>=0 and b.id>id-120 then m7=math.max(m7,b.gain/b.time) end
end
n0(Ja[1],"Đỉnh  "..M2(m7).."/s")
n0(Ja[2],"100%")
local w3=120/b6
for j=1,w3 do
local F5,Fd,Ma=0,0,0
for k=1,b6 do
local n=id-120+(j-1)*b6+k
local b=N8[n%120+1]
if n>=0 and b.id==n then
F5=math.max(F5,b.gain/b.time)
Fd+=b.fill
Ma+=b.time
end
end
for i=1,2 do
local r=i==1 and (m7>0 and F5/m7 or 0) or (Ma>0 and Fd/Ma or 0)
local v1=M8[i][j]
if not v1 then
local x=math.floor((j-1)*464/w3)
local w=math.floor(j*464/w3)-x
local B0=r1(18+x,145+(i-1)*94,w,0,L8)
B0.AnchorPoint=Vector2.new(0,1)
v1={b=B0,w=w}
M8[i][j]=v1
end
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if v1.h~=h then
v1.b.Size=u(v1.w,h)
v1.h=h
v1.b.BackgroundColor3=i==1 and (r>=0.7 and K8 or L8) or (r>=0.85 and qg or r>=0.55 and K8 or L8)
end
end
end
end
function a0.updateStats(q3)
local b0=os.clock()
local dt=b0-Z0
if dt<1 and not q3 then return end
local O8=b0-Y0
local id=math.max(0,math.ceil(O8/30)-1)
if dt>=1 then
Z0=b0
if not g5 or not g5.Parent then g5=v7:FindFirstChild("Honey") end
local F0=g5 and g5.Value
local n7=F0 and S0 and math.max(0,F0-S0) or 0
S0=F0
Ka+=n7
while B1>0 and b0-I1[T0]>=3600 do
La-=Ed[T0]
T0=T0%3601+1
B1-=1
end
if n7>0 then
local Gd=(T0+B1-1)%3601+1
I1[Gd]=b0;Ed[Gd]=n7
B1+=1;La+=n7
end
local b=N8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=n7
local Hd=g6.Value
if Hd>0 then b.fill+=math.clamp(B4.Value/Hd,0,1)*dt end
if b0>=Cd then
Cd=b0+15
local d0=m0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-z6).Magnitude>1 then
local ok,v=pcall(xc,d0.Value.Position)
if ok and v and v>0 then Dd+=v;g1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
n0(x4[4],M2(S0))
n0(x4[5],M2(S0 and Ka))
n0(x4[6],F7(O8))
if q3 or b0>=Bd then
Bd=b0+5*b6
n0(x4[1],M2(S0 and La))
n0(x4[2],M2(S0 and O8>0 and Ka*3600/O8 or nil))
n0(x4[3],M2(g1>0 and Dd/g1 or nil))
sg(id)
end
end
end
a4="Settings"
local o7="bss_field_v3_"..tostring(m0.UserId)..".json"
local P8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function Na(s9)
if P8 and not s9 then return false end
g0.hold=g0.hold or 0.18
if not writefile then return false end
local p0={version=3,themeName=a0.themeName,userId=m0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
autoSp=D7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=M1[1],discovered=table.clone(b1.extra),tokenPriority={},misc=table.clone(g0),panel=a0.farmPanel}
for _,t in ipairs(I3) do p0.tokenPriority[t.id]=t.priority end
local ok,W2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(o7) then return end
local L1=R8:JSONEncode(p0)
writefile(o7,L1)
a0.savedData=R8:JSONDecode(L1)
end)
if not ok then warn(W2) end
return ok
end
local function tg()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local U0=isfile(o7) and o7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(U0) then
local L1=readfile(U0)
local Id=R8:JSONDecode(L1)
if U0==o7 then a0.savedData=Id end
return Id
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=m0.UserId then return nil end
return p0
end
local function ug(p0)
if not p0 then return false end
a0.applyTheme(p0.themeName)
local function Jd(x,j2,vg)
return type(x)=="number" and math.clamp(x,1,vg) or j2
end
a0.walkSpeed=Jd(p0.walkSpeed,a0.walkSpeed,c6.maxWalkSpeed)
a0.jumpPower=Jd(p0.jumpPower,a0.jumpPower,c6.maxJumpPower)
n5.Text=tostring(a0.walkSpeed); o5.Text=tostring(a0.jumpPower)
a0.movementReady=false
a0.setOutsideOnly(p0.outsideOnly==true)
a0.setSpeed(p0.speedOn~=false)
a0.setJump(p0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local p7=type(p0.misc)=="table" and p0.misc or {}
g0.hold=p7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(p7)
for k,M3 in pairs(ui.set) do M3(p7[k]==true or (k=="air" and p7.air==nil)) end
for k,o6 in pairs(ui.boxes) do o6(p7[k]) end
ve(p0.autoSp==true)
ui.dig(p0.autoDig==true)
if p0.userId==m0.UserId and m0.UserId then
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
if c1[p0.selectedField] then table.insert(M1,p0.selectedField) end
for c0,b in pairs(A7) do b.BackgroundColor3=c0==M1[1] and z4 or w2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then b1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,t in ipairs(I3) do
if type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
d6[t.id]=t.priority or nil
end
end
b1.draw(true)
end
local t4=p0.panel~="field"
a0.farmPanel=t4 and "token" or "field"
k2.Visible=t4;s2.Visible=not t4
C2.BackgroundColor3=t4 and r7 or w2
D2.BackgroundColor3=t4 and w2 or s7
S7=true
z0.reset()
return true
end
do
local u=UDim2.fromOffset
do
local j0="BeeFieldRenderMode61"
local t2=e1(F1,u(18,6),u(222,30),"Render + RAM  ▾")
t2.TextSize=13
local P1=workspace:GetAttribute(j0)
local function y2(m3)
a0.eco=m3
if a0.resizePlots then a0.resizePlots() end
t2.Text="Render + RAM  ·  Mức "..m3.."  •  Đã khóa"
t2.Active=false
t2.AutoButtonColor=false
end
if P1 then
y2(P1)
else
local l0=Instance.new("Frame",F1)
a0.renderMenu=l0
l0.Position=u(10,38);l0.Size=u(476,222)
l0.ZIndex=55;l0.BorderSizePixel=0;l0.Active=true;l0.Visible=false
H0(l0);a0.shade(l0,7,1,78);a0.rim(l0,0.42)
local q6=w1(l0,14,6,450,25,"Chọn một mức • Chỉ khôi phục khi rời game rồi vào lại",true)
q6.ZIndex=56
local b2={}
local p1
local i4=e1(l0,u(246,176),u(216,34),"Áp dụng")
local f4=e1(l0,u(14,176),u(218,34),"Đóng")
i4.ZIndex=56;f4.ZIndex=56
local function Oa(i)
p1=i
for j,b in ipairs(b2) do b.BackgroundColor3=j==i and e0[3] or e0[4] end
i4.Text=i and ("Xác nhận mức "..i) or "Chọn mức trước"
i4.BackgroundColor3=i and e0[3] or e0[5]
end
for i,t in ipairs({"1   •   Nhẹ     |     Giảm bóng, hậu kỳ và bộ nhớ Stats","2   •   Vừa     |     Giảm hạt, ánh sáng và cập nhật UI","3   •   Mạnh     |     Tối giản hiệu ứng, vẫn nhìn thấy game"}) do
local b=e1(l0,u(14,32+46*(i-1)),u(448,40),t)
b.ZIndex=56;b.TextSize=13
b2[i]=b
b.Activated:Connect(function() Oa(i) end)
end
local function wg(m3)
local Pa=game:GetService("Lighting")
local function Sa(v)
if v:IsA("PostEffect") then v.Enabled=false end
end
Pa.GlobalShadows=false
for _,v in ipairs(Pa:GetChildren()) do Sa(v) end
Pa.ChildAdded:Connect(Sa)
if m3>=2 then
local function Kd(v)
if v:IsA("ParticleEmitter") then
if m3==3 then v.Enabled=false;v:Clear()
elseif v.Rate>8 then v.Rate=8 end
elseif v:IsA("Light") then
v.Shadows=false
elseif v:IsA("PostEffect") then
Sa(v)
elseif m3==3 and (v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles")) then
v.Enabled=false
end
end
workspace.DescendantAdded:Connect(Kd)
task.spawn(function()
local n=0
local function p8(A1)
for _,v in ipairs(A1:GetChildren()) do
if v.Parent then
Kd(v)
n+=1
if n%200==0 then task.wait() end
p8(v)
end
end
end
p8(workspace)
end)
end
return true
end
t2.Activated:Connect(function()
if workspace:GetAttribute(j0) then return end
a0.themeMenu.Visible=false
Oa(nil)
l0.Visible=not l0.Visible
end)
f4.Activated:Connect(function() l0.Visible=false end)
i4.Activated:Connect(function()
if not p1 or workspace:GetAttribute(j0) then return end
local m3=p1
local ok,l2=pcall(wg,m3)
if not ok or not l2 then
q6.Text="Không áp dụng được mức "..m3..". Hãy chọn mức khác."
Oa(nil)
return
end
workspace:SetAttribute(j0,m3)
y2(m3)
l0.Visible=false
end)
end
end
do
local y4={{"Thanh Lam",table.clone(e0)},
{"Tử Sắc",{Color3.fromRGB(16,12,27),Color3.fromRGB(242,236,255),Color3.fromRGB(96,60,145),Color3.fromRGB(37,28,56),Color3.fromRGB(73,55,97),Color3.fromRGB(188,176,209),Color3.fromRGB(25,19,39),Color3.fromRGB(198,154,255)}},
{"Huyết Đỏ",{Color3.fromRGB(18,13,20),Color3.fromRGB(255,239,238),Color3.fromRGB(140,45,54),Color3.fromRGB(48,27,36),Color3.fromRGB(87,48,59),Color3.fromRGB(205,176,182),Color3.fromRGB(33,19,27),Color3.fromRGB(255,129,117)}},
{"Hoàng Kim",{Color3.fromRGB(16,15,17),Color3.fromRGB(255,245,221),Color3.fromRGB(119,81,28),Color3.fromRGB(42,36,31),Color3.fromRGB(81,69,49),Color3.fromRGB(205,191,158),Color3.fromRGB(28,25,23),Color3.fromRGB(255,212,119)}},
{"Lục Ngọc",{Color3.fromRGB(7,20,19),Color3.fromRGB(230,255,244),Color3.fromRGB(22,96,71),Color3.fromRGB(19,45,40),Color3.fromRGB(39,80,71),Color3.fromRGB(159,190,175),Color3.fromRGB(13,33,31),Color3.fromRGB(105,239,165)}},
{"Băng Sương",{Color3.fromRGB(7,17,30),Color3.fromRGB(234,249,255),Color3.fromRGB(22,96,137),Color3.fromRGB(19,44,64),Color3.fromRGB(43,74,97),Color3.fromRGB(164,196,216),Color3.fromRGB(11,31,49),Color3.fromRGB(131,229,255)}}}
local Ta=e1(F1,u(254,6),u(224,30),"")
local l0=Instance.new("Frame",F1)
l0.Position=u(10,38)
l0.Size=u(476,222)
l0.ZIndex=50
l0.BorderSizePixel=0
l0.Active=true
l0.Visible=false
H0(l0)
a0.shade(l0,7,1,78);a0.rim(l0,0.42)
local P3={}
function a0.applyTheme(id)
if type(id)=="string" then
for i,t in ipairs(y4) do if t[1]==id then id=i;break end end
end
if type(id)~="number" or not y4[id] then id=1 end
l0.Visible=false
if a0.theme==id then return end
local p=y4[id][2]
if a0.theme or id~=1 then
local function n0(o,k)
local j2=o[k]
for i,v in ipairs(e0) do
if j2==v then o[k]=p[i];return end
end
end
for _,o in ipairs(O1:GetDescendants()) do
if o:IsA("GuiObject") then
n0(o,"BackgroundColor3")
if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then n0(o,"TextColor3") end
if o:IsA("TextBox") then n0(o,"PlaceholderColor3") end
if o:IsA("ScrollingFrame") then n0(o,"ScrollBarImageColor3") end
if o:IsA("ImageLabel") or o:IsA("ImageButton") then n0(o,"ImageColor3") end
elseif o:IsA("UIStroke") and o.Name~="PreviewRim" then n0(o,"Color") end
end
for i,v in ipairs(p) do e0[i]=v end
z4,w2,r7,s7=p[3],p[4],p[3],p[3]
for g,M5 in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[M5[1]],p[M5[2]]) end
end
end
a0.theme=id
a0.themeName=y4[id][1]
Ta.Text="Màu giao diện  ·  "..y4[id][1].."  ▾"
Ta.TextSize=13
for i,b in ipairs(P3) do
b.Text=(i==id and "✓  " or "")..y4[i][1]
b.TextColor3=y4[i][2][8]
end
end
for i,X3 in ipairs(y4) do
local k=i-1
local b=e1(l0,u(10+k%2*232,12+math.floor(k/2)*68),u(224,60),"")
P3[i]=b
b.ZIndex=51
b.TextSize=15
local V2=Instance.new("Frame",l0)
V2.Size=b.Size
V2.Position=b.Position
V2.ZIndex=51
V2.BackgroundColor3=Color3.new(1,1,1)
V2.BorderSizePixel=0
H0(V2)
local Ld=a0.rim(V2,0.4)
Ld.Name="PreviewRim"
Ld.Color=X3[2][8]
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",V2)
g.Color=ColorSequence.new(X3[2][1],X3[2][3])
g.Rotation=24
b.Activated:Connect(function() a0.applyTheme(i) end)
end
a0.themeMenu=l0
Ta.Activated:Connect(function()
if a0.renderMenu then a0.renderMenu.Visible=false end
l0.Visible=not l0.Visible
end)
a0.applyTheme(1)
end
w1(F1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,xg=b3(F1,u(435,225),u(40,20),false,function(v) g0.standalone=v end)
ui.set.standalone=xg
local Ua=w7(F1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
g0.delay=math.clamp(tonumber(v) or g0.delay,0.12,1)
Ua.Text=string.format("%.2f",g0.delay)
end
ui.boxes.delay(g0.delay)
Ua.FocusLost:Connect(function() ui.boxes.delay(Ua.Text) end)
w1(F1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,T6=b3(F1,u(435,77),u(40,20),true,function(on) g0.air=on end)
ui.set.air=T6
w1(F1,18,106,400,22,"Speed chỉ ngoài field")
local _,yg=b3(F1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=yg
local Md=e1(F1,u(18,140),u(222,38),"Lưu cấu hình")
Md.BackgroundColor3=z4
local zg=e1(F1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local n3=w1(F1,18,192,466,25,"",true)
w1(F1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local Nd=w1(F1,18,245,465,21,"",true)
Nd.TextSize=11
local function Ag()
local p0=tg()
if p0 and a0.autoFarm then q8() end
n3.Text=ug(p0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function Od()
local ok,b5=pcall(Ag)
P8=not ok
if not ok then
n3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(b5))
end
end
Md.Activated:Connect(function()
local Pd=Na(true)
if Pd then P8=false end
n3.Text=Pd and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
zg.Activated:Connect(Od)
Od()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
local j1=game:GetService("Stats")
local p3
local function Bg()
local q5=j1:GetTotalMemoryUsageMb()
p3=p3 or q5
if a0.minimized or a0.activeTab~="setting" then return end
local ok,Va=pcall(function() return j1:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.LuaHeap) end)
local Cg=ok and Va and Va>0 and string.format("%.0f MB",Va) or "—"
n0(Nd,string.format("Roblox  %.0f MB (%+.0f)    •    Lua  %s    •    Instances  %d",q5,q5-p3,Cg,j1.InstanceCount))
end
while a0.scriptEnabled do
pcall(Bg)
task.wait(10)
if a0.scriptEnabled and not P8 and not Na() then n3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(j6.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
j6.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
y7.MouseButton1Click:Connect(function()
Na()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
O1:Destroy()
end)
b9.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(n5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,c6.maxWalkSpeed); n5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
c9.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(o5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,c6.maxJumpPower); o5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
do
local N0={}
function a0.refreshLocate()
local Qd={}
local function u3(B0,Q0,x5)
if not B0 or not B0:IsA("BasePart") then return end
Qd[B0]=true
Fe(B0,Q0,x5)
end
if N0.vic then
local x5=Color3.fromRGB(255,124,144)
local Rd=j5:FindFirstChild("WaitingThorn")
if Rd then u3(Rd,"Vicious Thorn",x5)
else
for _,j3 in ipairs(A4:GetChildren()) do
if j3:IsA("Model") and j3.Name:lower():find("vicious") then
u3(G7(j3),"Vicious · Lv "..(j3.Name:match("%d+") or "?"),x5)
end
end
end
end
if N0.windy then
u3(u7:FindFirstChild("Windy"),"Windy · Lv "..(Ge() or "?"),Color3.fromRGB(103,202,255))
end
if N0.stickers then
local n=0
for _,B0 in ipairs(f6:GetChildren()) do
if B0.Name=="HiddenStickerPart" then
n+=1
u3(B0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for B0 in pairs(a0.markers) do if not Qd[B0] then w5(B0) end end
end
local function Wa(n1,j0)
local n3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
n1.Activated:Connect(function()
if a0.minimized then return end
local on=not N0[j0]
N0[j0]=on or nil
n1.Thumb.BackgroundColor3=on and e0[1] or e0[2]
i5:Create(n1.Thumb,n3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
i5:Create(n1,n3,{BackgroundColor3=on and e0[8] or e0[5]}):Play()
a0.refreshLocate()
end)
end
Wa(ge,"vic")
Wa(he,"windy")
Wa(ie,"stickers")
task.spawn(function()
while a0.scriptEnabled do
if next(N0) then a0.refreshLocate() end
task.wait(0.6)
end
end)
end
a0.connect(m0.CharacterAdded,function()
task.wait(0.1)
if not a0.scriptEnabled then return end
z0.reset()
a0.syncMovement()
end)
end
local ok,W2=pcall(Y0)
Xa()
if not ok then
if Q8 then Q8:Destroy() end
local Y3="BeeField ["..a4.."] "..tostring(W2)
warn(Y3)
if pg then
local l0=Instance.new("ScreenGui",pg)
l0.DisplayOrder=500
local b=Instance.new("TextButton",l0)
b.Size=UDim2.new(0.8,0,0,90)
b.Position=UDim2.fromScale(0.1,0.12)
b.BackgroundColor3=Color3.fromRGB(75,25,25)
b.TextColor3=Color3.new(1,1,1)
b.TextWrapped=true
b.TextSize=16
b.Text=Y3
b.Activated:Connect(function() l0:Destroy() end)
l0.Name="BeeFieldError"
l0:SetAttribute("BeeFieldManaged",true)
l0.ResetOnSpawn=false
end
end
