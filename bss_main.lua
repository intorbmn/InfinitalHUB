local X3,pg,T8="Start"
local D3
local function bb()
if D3 then D3:Destroy() D3=nil end
end
local function i5(m0,c0)
X3=c0
local P0=m0:FindFirstChild(c0) or m0:WaitForChild(c0,15)
if not P0 and pg then
D3=Instance.new("ScreenGui")
D3.Name="BeeFieldLoading"
D3.ResetOnSpawn=false
D3.DisplayOrder=500
local o0=Instance.new("TextLabel",D3)
o0.Size=UDim2.fromOffset(330,36)
o0.Position=UDim2.fromOffset(12,90)
o0.BackgroundColor3=Color3.fromRGB(11,15,26)
o0.TextColor3=Color3.fromRGB(230,237,243)
o0.Text="BeeField • Đang chờ "..c0
D3.Parent=pg
end
if not P0 then P0=m0:WaitForChild(c0,75) end
bb()
if not P0 then error("Thiếu "..c0.." sau 90 giây",0) end
return P0
end
local function w7(m0,c0)
local a1=m0:FindFirstChild(c0)
if a1 then return a1 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function Y0()
local cb    = game:GetService("Players")
local x2        = game:GetService("UserInputService")
local y4 = game:GetService("TweenService")
local Z2 = game:GetService("RunService")
local U8 = game:GetService("HttpService")
local B2
pcall(function() B2=game:GetService("VirtualInputManager") end)
local l0=cb.LocalPlayer
X3="LocalPlayer"
if not l0 then
local E3=os.clock()+60
repeat
task.wait(0.1)
l0=cb.LocalPlayer
until l0 or os.clock()>=E3
if not l0 then error("LocalPlayer unavailable",0) end
end
pg=i5(l0,"PlayerGui")
local V8=pg:FindFirstChild("BeeFieldError")
if V8 and V8:GetAttribute("BeeFieldManaged")==true then V8:Destroy() end
local f6 = "HeadPlatform_" .. l0.UserId
local g6 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(11,15,26),Color3.fromRGB(230,237,243),Color3.fromRGB(25,89,138),Color3.fromRGB(26,35,50),Color3.fromRGB(46,58,82),Color3.fromRGB(154,164,178),Color3.fromRGB(17,24,39),Color3.fromRGB(123,186,255)}
local Y3  = e0[3]
local r2 = e0[4]
local x7 = e0[3]
local y7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local Z3 = {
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
local h6, z7 = {}, {}
local k1={byId={},extra={}}
function k1.texture(M1)
if type(M1)~="string" then return nil end
local n=M1:match("[?&]id=(%d+)") or M1:match("^rbxassetid://(%d+)$") or M1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function k1.insert(M1,c0,Y1,F3)
local id=k1.texture(M1)
if not id then return end
if k1.byId[id] then return k1.byId[id] end
if F3 and #Z3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=Y1==true,emoji=""}
table.insert(Z3,t)
k1.byId[id]=t
if F3 then k1.extra[id]=t.name end
h6[id]=t.priority or nil
if not F3 then z7[id]=t.name end
if k1.draw then k1.draw(t,#Z3) end
return t
end
function k1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local W8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not W8 or not W8:IsA("Decal") then return end
local id=k1.texture(W8.Texture)
if not id or k1.byId[id] then return end
local A1=x:GetAttribute("TokenType")
if type(A1)~="string" or #A1>32 or A1=="" then A1=nil end
k1.insert(id,A1,false,true)
end
for _, t in ipairs(Z3) do
if t.priority then
h6[t.id] = true
end
z7[t.id] = t.emoji .. " " .. t.name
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
local N1 = {}
local X8 = i5(workspace,"Collectibles")
local db = i5(workspace,"Particles")
local A7 = w7(workspace,"NPCBees")
local i6 = w7(workspace,"HiddenStickers")
local j5 = w7(db,"WTs")
local z4 = w7(workspace,"Monsters")
local B7 = i5(l0,"CoreStats")
local A4 = i5(B7,"Pollen")
local j6 = i5(B7,"Capacity")
X3="UI"
do
local a3=workspace:FindFirstChild("FlowerZones")
if a3 then
for c0,p0 in pairs(b1) do
local s2=a3:FindFirstChild(c0)
if s2 and s2:IsA("BasePart") then
p0.zone=s2
p0.pos=s2.Position
end
end
end
end
local function Z1(d0, f0)
if not f0 then return false end
if f0.zone and f0.zone.Parent then
local s2=f0.zone
local p=s2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=s2.Size.X/2 and math.abs(p.Z)<=s2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-f0.pos.Y)>=15 then return false end
local Ud = math.abs(d0.X - f0.pos.X)
local Vd = math.abs(d0.Z - f0.pos.Z)
return Ud <= f0.sizeX / 2 and Vd <= f0.sizeZ / 2
end
local function k5(u0)
local d0 = u0.Position
for c0, p0 in pairs(b1) do
if Z1(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function eb(u0)
local n, _ = k5(u0)
return n
end
function a0.formatAmount(n)
if not n then return "—" end
for _,k6 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return k6=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,k6) end
n=n/1000
end
return "999+ Qi"
end
local function n0(o0,A0)
if o0.Text~=A0 then o0.Text=A0 end
end
local function Y8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function G0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function b3(g1, d0, B1, Wd, gb)
local B4 = Instance.new("Frame")
B4.Size = B1
B4.Position = d0
B4.BackgroundTransparency = 1
B4.Parent = g1
local l1 = Instance.new("Frame")
l1.Size = UDim2.new(1, 0, 1, 0)
l1.BackgroundColor3 = e0[5]
l1.BorderSizePixel = 0
l1.Parent = B4
G0(l1, 999)
local a2 = Instance.new("Frame")
a2.Size = UDim2.new(1, -4, 1, -4)
a2.BackgroundColor3 = e0[2]
a2.BorderSizePixel = 0
a2.AnchorPoint = Vector2.new(0, 0.5)
a2.Parent = l1
G0(a2, 999)
local Z8 = Instance.new("UIAspectRatioConstraint", a2)
Z8.AspectRatio = 1
Z8.AspectType = Enum.AspectType.ScaleWithParentSize
Z8.DominantAxis = Enum.DominantAxis.Height
local A0 = Wd or false
local function Xd(on)
local Yd = l1.AbsoluteSize.X
local Zd  = l1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, Yd - Zd - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function a9(on, ae)
A0 = on
local hb  = Xd(on)
local ib = on and e0[8] or e0[5]
a2.BackgroundColor3=on and e0[1] or e0[2]
if ae then
local m3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
y4:Create(a2,  m3, {Position = hb}):Play()
y4:Create(l1, m3, {BackgroundColor3 = ib}):Play()
else
a2.Position = hb
l1.BackgroundColor3 = ib
end
if gb then gb(A0) end
end
local U0 = Instance.new("TextButton")
U0.Size = UDim2.new(1, 0, 1, 0)
U0.BackgroundTransparency = 1
U0.Text = ""
U0.Parent = B4
U0.MouseButton1Click:Connect(function()
a9(not A0, true)
end)
task.defer(function()
a9(A0, false)
end)
return B4, function(be) a9(be, true) end
end
local function W0(g1, d0, B1, H0)
local b = Instance.new("TextButton", g1)
b.Position, b.Size, b.Text = d0, B1, H0
Y8(b); return b
end
local function l6(g1, d0, B1, ph)
local b = Instance.new("TextBox", g1)
b.Position, b.Size = d0, B1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
Y8(b); return b
end
local function m6(g1, d0, B1, H0)
local l = Instance.new("TextLabel", g1)
l.Position, l.Size, l.Text = d0, B1, H0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
Y8(l); return l
end
local function b9(g1, ce)
local u=UDim2.fromOffset
local O1=Instance.new("Frame",g1)
O1.Size=u(218,76)
O1.BackgroundColor3=e0[7]
O1.BorderSizePixel=0
G0(O1,10)
local n6=e0[8]
local function o0(x,y,w,h,Q0,B1,n3)
local l=Instance.new("TextLabel",O1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=Q0;l.TextColor3=n3;l.TextSize=B1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
o0(13,6,130,28,ce,15,n6)
local r0=o0(142,10,64,21,"",11,e0[2])
r0.TextXAlignment=Enum.TextXAlignment.Center
r0.BackgroundTransparency=0
G0(r0,7)
o0(13,38,90,28,"Locate",13,e0[6])
local l1=Instance.new("TextButton",O1)
l1.Size=u(48,24);l1.Position=u(158,40)
l1.Text="";l1.AutoButtonColor=false;l1.BackgroundColor3=e0[5]
G0(l1,12)
local a2=Instance.new("Frame",l1)
a2.Name="Thumb";a2.Size=u(18,18);a2.Position=u(3,3)
a2.BackgroundColor3=e0[2];a2.BorderSizePixel=0
G0(a2,9)
return O1,r0,l1
end
local C1 = Instance.new("ScreenGui", pg)
T8=C1
C1.Name = "PlayerControlUI"; C1.ResetOnSpawn = false
do
local c9,l5={},{}
a0.markers=l5
function a0.connect(de,ee)
table.insert(c9,de:Connect(ee))
end
local function fe()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(c9) do c:Disconnect() end
table.clear(c9)
for _,N2 in pairs(l5) do
N2.ind:Destroy()
end
table.clear(l5)
end
C1.Destroying:Connect(fe)
C1:SetAttribute("BeeFieldManaged",true)
for _,j2 in ipairs(C1.Parent:GetChildren()) do
if j2~=C1 and j2.Name==C1.Name and j2:GetAttribute("BeeFieldManaged")==true then j2:Destroy() end
end
end
local G3 = Instance.new("Frame", C1)
G3.Size = UDim2.fromOffset(500,35)
G3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,ge)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=ge
a0.gradients[g]={a,b}
end
G3.BorderSizePixel=0
function a0.rim(f,he)
local M0=Instance.new("UIStroke",f)
M0.Color=e0[8]
M0.Thickness=1
M0.Transparency=he
return M0
end
function a0.trim(f,jb)
a0.rim(f,0.55)
for _,C2 in ipairs({0,1}) do
for _,O2 in ipairs({6,17}) do
local m5=Instance.new("Frame",f)
m5.AnchorPoint=Vector2.new(C2,jb)
m5.Position=UDim2.fromScale(C2,jb)
m5.Size=UDim2.fromOffset(O2==6 and 2 or O2,O2==6 and O2 or 2)
m5.BackgroundColor3=e0[8]
m5.BorderSizePixel=0
m5.ZIndex=6
end
end
end
a0.shade(G3,1,3,8)
a0.trim(G3,0)
local Q0 = Instance.new("TextLabel", G3)
Q0.Size = UDim2.new(1,0,0,35); Q0.Position = UDim2.new(0,0,0,0)
Q0.BackgroundTransparency=1
Q0.Text = "   Infinital - Bee Swarm Simulator"
Q0.TextColor3 = e0[8]; Q0.Font = Enum.Font.GothamBold
Q0.TextSize = 16; Q0.TextTransparency = 0
Q0.TextXAlignment = Enum.TextXAlignment.Left
local C7 = W0(Q0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
C7.BackgroundColor3 = e0[1]; C7.Font = Enum.Font.GothamBold; C7.TextColor3=Color3.fromRGB(255,141,151)
local o6 = W0(Q0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
o6.BackgroundColor3 = e0[1]; o6.Font = Enum.Font.GothamBold; o6.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",G3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local p6 = Instance.new("Frame", a0.body)
p6.Size = UDim2.new(1,0,0,30); p6.Position = UDim2.fromOffset(0,0)
p6.BackgroundColor3 = e0[7]; p6.BorderSizePixel = 0
local c3 = Instance.new("Frame", a0.body)
c3.Size = UDim2.new(1,0,0,270); c3.Position = UDim2.fromOffset(0,30)
c3.BackgroundColor3 = e0[1]; c3.BorderSizePixel = 0
a0.shade(c3,7,1,78)
a0.trim(c3,1)
local b2 = Instance.new("Frame", c3)
b2.Size=UDim2.fromScale(1,1);b2.BackgroundTransparency=1;b2.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
local B0=Instance.new("Frame",b2)
B0.Size=u(246,v[2]);B0.Position=u(12,v[1])
B0.BorderSizePixel=0;B0.BackgroundColor3=e0[7]
G0(B0,10);a0.rim(B0,0.76)
local Q0=m6(B0,u(12,6),u(214,23),v[3])
Q0.BackgroundTransparency=1;Q0.TextXAlignment=Enum.TextXAlignment.Left
Q0.TextColor3=e0[2];Q0.TextSize=14
end
end
local a4 = Instance.new("Frame", b2)
a4.Name = "BeeContainer"
a4.Position=UDim2.fromOffset(270,12);a4.Size=UDim2.fromOffset(218,246)
a4.BackgroundTransparency = 1
local d9 = Instance.new("UIListLayout", a4)
d9.Padding=UDim.new(0,9);d9.HorizontalAlignment=Enum.HorizontalAlignment.Center
d9.SortOrder = Enum.SortOrder.LayoutOrder
local n5  = l6(b2, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local f9  = W0(b2, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local o5  = l6(b2, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local g9  = W0(b2, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local R0,p5,Z0,k2={},{},{},nil
local function H3(k0)
if Z0[k0]~=nil and R0.Parent and R0[k0]==Z0[k0] then
R0[k0]=p5[k0]
end
if k0=="JumpPower" and k2~=nil then
if R0.Parent and R0.UseJumpPower then R0.UseJumpPower=k2 end
k2=nil
end
Z0[k0],p5[k0]=nil,nil
end
function a0.releaseMovement()
H3("WalkSpeed")
H3("JumpPower")
end
local function kb(k0,P2,A0,C4)
if not P2 then H3(k0);return end
if k0=="JumpPower" then
if k2==nil then k2=R0.UseJumpPower end
if not R0.UseJumpPower then R0.UseJumpPower=true end
end
local h9=R0[k0]
if h9~=Z0[k0] then p5[k0]=h9;Z0[k0]=nil end
if C4 or h9<A0 then
R0[k0]=A0
Z0[k0]=R0[k0]
end
end
function a0.syncMovement(C4)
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
P2=m0~=nil and k5(m0)==nil
end
kb("WalkSpeed",P2,a0.walkSpeed,C4=="WalkSpeed")
kb("JumpPower",a0.jumpOn,a0.jumpPower,C4=="JumpPower")
end
local u=UDim2.fromOffset
local function J0(y,o0,r1,U0,k0)
local l=m6(b2,u(22,y),u(53,35),o0)
l.BackgroundTransparency=1;l.TextSize=13
r1.Position=u(77,y);r1.Size=u(70,35)
U0.Position=u(151,y);U0.Size=u(48,35)
local _,I3=b3(b2,u(205,y+7),u(40,20),true,function(on)
a0[k0]=on
a0.syncMovement()
end)
return I3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=J0(46,"Speed",n5,f9,"speedOn")
a0.setJump=J0(88,"Jump",o5,g9,"jumpOn")
n5.Text=tostring(a0.walkSpeed)
o5.Text=tostring(a0.jumpPower)
end
m6(b2,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local q6=l6(b2,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
q6.Text=tostring(a0.khoangcachpart)
local lb=W0(b2,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local mb=W0(b2,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local D7=W0(b2,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({n5,o5,q6,f9,g9,lb,mb,D7}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
D7.BackgroundColor3=e0[1];D7.TextColor3=Color3.fromRGB(255,141,151)
local _, r6,    ie     = b9(a4, "Vicious Bee")
local _, i9,  je   = b9(a4, "Windy Bee")
local _, E7,   ke = b9(a4, "Sticker")
local Q2 = Instance.new("Frame", c3)
Q2.Size = UDim2.new(1,0,1,0); Q2.BackgroundTransparency = 1; Q2.Visible = false
local J3 = Instance.new("Frame", Q2)
J3.Position = UDim2.fromOffset(253,10); J3.Size = UDim2.fromOffset(115,40)
J3.BackgroundColor3 = e0[7]; J3.BorderSizePixel = 0
J3.BackgroundTransparency = 0.3; G0(J3)
local b4 = Instance.new("TextLabel", J3)
b4.Position = UDim2.fromOffset(5,0); b4.Size = UDim2.fromOffset(63,40)
b4.BackgroundTransparency = 1; b4.Text = "Auto Farm"
b4.TextColor3 = e0[2]; b4.Font = Enum.Font.GothamBold
b4.TextSize = 11; b4.TextXAlignment = Enum.TextXAlignment.Left
local t2 = Instance.new("TextLabel", J3)
t2.Position = UDim2.fromOffset(69,7); t2.Size = UDim2.fromOffset(41,26)
t2.Text = "False"; t2.TextColor3 = e0[2]
t2.Font = Enum.Font.GothamBold; t2.TextSize = 11
t2.BackgroundColor3 = e0[1]; t2.BorderSizePixel = 0
G0(t2)
local c4 = W0(Q2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
c4.BackgroundColor3 = e0[4]
local y0 = Instance.new("TextLabel", Q2)
y0.Position = UDim2.new(0,253,0,100); y0.Size = UDim2.new(0.514,-20,0,25)
y0.BackgroundColor3 = e0[7]; y0.Text = "Mục tiêu: --"
y0.TextColor3 = e0[2]; y0.Font = Enum.Font.Gotham; y0.TextSize = 12
G0(y0)
local s6 = Instance.new("Frame", Q2)
s6.Size = UDim2.new(0.486,0,1,0); s6.BackgroundTransparency = 1
local t6 = Instance.new("Frame", s6)
t6.Size = UDim2.new(1,0,0,30); t6.Position = UDim2.new(0,10,0,10)
t6.BackgroundTransparency = 1
local D2 = Instance.new("TextButton", t6)
D2.Size = UDim2.new(0.5,-5,1,0); D2.Position = UDim2.new(0,0,0,0)
D2.BackgroundColor3 = x7; D2.BorderSizePixel = 0
D2.Text = "Token"; D2.Font = Enum.Font.GothamBold
D2.TextSize = 13; D2.TextColor3 = e0[2]
G0(D2, 6)
local E2 = Instance.new("TextButton", t6)
E2.Size = UDim2.new(0.5,-5,1,0); E2.Position = UDim2.new(0.5,5,0,0)
E2.BackgroundColor3 = r2; E2.BorderSizePixel = 0
E2.Text = "Field"; E2.Font = Enum.Font.GothamBold
E2.TextSize = 13; E2.TextColor3 = e0[2]
G0(E2, 6)
local u2 = Instance.new("ScrollingFrame", s6)
u2.Size = UDim2.new(1,-20,0,210); u2.Position = UDim2.new(0,10,0,50)
u2.BackgroundColor3 = e0[1]; u2.BorderSizePixel = 0
u2.ScrollBarThickness = 6; u2.CanvasSize = UDim2.new(0,0,0,0)
G0(u2)
local q5 = Instance.new("UIGridLayout", u2)
q5.CellSize = UDim2.new(0,210,0,26)
q5.CellPadding = UDim2.new(0,4,0,4)
q5.HorizontalAlignment = Enum.HorizontalAlignment.Left
q5.SortOrder = Enum.SortOrder.LayoutOrder
local nb = Instance.new("UIPadding", u2)
nb.PaddingLeft = UDim.new(0,5); nb.PaddingTop = UDim.new(0,4)
local v2 = Instance.new("ScrollingFrame", s6)
v2.Size = UDim2.new(1,-20,0,210); v2.Position = UDim2.new(0,10,0,50)
v2.BackgroundColor3 = e0[1]; v2.BorderSizePixel = 0
v2.ScrollBarThickness = 6; v2.CanvasSize = UDim2.new(0,0,0,0)
v2.Visible = false
G0(v2)
local r5 = Instance.new("UIGridLayout", v2)
r5.CellSize = UDim2.new(0,210,0,32)
r5.CellPadding = UDim2.new(0,4,0,4)
r5.HorizontalAlignment = Enum.HorizontalAlignment.Left
r5.SortOrder = Enum.SortOrder.LayoutOrder
local ob = Instance.new("UIPadding", v2)
ob.PaddingLeft = UDim.new(0,5); ob.PaddingTop = UDim.new(0,4)
function k1.draw(t,i)
local U0 = Instance.new("TextButton", u2)
U0.BackgroundColor3 = t.priority and Y3 or r2
U0.BorderSizePixel = 0
U0.Text = t.name
U0.Font = Enum.Font.Gotham
U0.TextSize = 11
U0.TextColor3 = e0[2]
U0.TextXAlignment = Enum.TextXAlignment.Left
U0.LayoutOrder = i
G0(U0, 4)
local pb = Instance.new("UIPadding", U0)
pb.PaddingLeft = UDim.new(0,29)
pb.PaddingRight = UDim.new(0,4)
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
h6[t.id] = t.priority or nil
U0.BackgroundColor3 = t.priority and Y3 or r2
end)
end
for i,t in ipairs(Z3) do k1.byId[t.id]=t;k1.draw(t,i) end
do
local c=X8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(k1.observe,x.Parent)
elseif x.Name=="C" then task.defer(k1.observe,x) end
end)
C1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(X8:GetChildren()) do k1.observe(x) end
end
q5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
u2.CanvasSize = UDim2.new(0,0,0, q5.AbsoluteContentSize.Y + 10)
end)
local le = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local F7 = {}
local function me(c0)
for _, n in ipairs(N1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(le) do
local fb = Instance.new("TextButton", v2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = r2
fb.LayoutOrder = i
G0(fb, 4)
local ne = Instance.new("UIPadding", fb)
ne.PaddingLeft = UDim.new(0,33)
F7[n] = fb
fb.MouseButton1Click:Connect(function()
if me(n) then
table.clear(N1)
fb.BackgroundColor3 = r2
else
table.clear(N1)
table.insert(N1, n)
for c0, U0 in pairs(F7) do
U0.BackgroundColor3 = c0 == n and y7 or r2
end
end
end)
end
do
local oe={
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
local qb={}
local a3=workspace:FindFirstChild("FlowerZones")
for c0,U0 in pairs(F7) do
local c1=Instance.new("ImageLabel")
c1.Name="FieldIcon"
c1.BackgroundTransparency=1
c1.AnchorPoint=Vector2.new(0,0.5)
c1.Position=UDim2.new(0,-29,0.5,0)
c1.Size=UDim2.fromOffset(24,24)
c1.ScaleType=Enum.ScaleType.Fit
c1.Active=false
c1.Image=oe[c0] or ""
c1.Parent=U0
qb[c0]=c1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function rb(K3,c1)
if not K3 then return false end
local d3=K3:FindFirstChild("FieldIcon") or K3:FindFirstChild("Icon") or K3
local M1
if d3:IsA("ImageLabel") or d3:IsA("ImageButton") then M1=d3.Image
elseif d3:IsA("Decal") then M1=d3.Texture
elseif d3:IsA("StringValue") then M1=d3.Value end
local id=M1 and k1.texture(M1)
if not id then return false end
c1.Image=id
if d3:IsA("ImageLabel") or d3:IsA("ImageButton") then
c1.ImageRectOffset=d3.ImageRectOffset
c1.ImageRectSize=d3.ImageRectSize
end
return true
end
local pe=game:GetService("ReplicatedStorage")
local sb={}
for _,m0 in ipairs({pe,l0.PlayerGui}) do
local a1=m0:FindFirstChild("FieldIcons",true)
if a1 then table.insert(sb,a1) end
end
for c0,c1 in pairs(qb) do
if rb(a3 and a3:FindFirstChild(c0),c1) then continue end
for _,a1 in ipairs(sb) do
if a1 and rb(a1:FindFirstChild(c0),c1) then break end
end
end
end)
end
r5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
v2.CanvasSize = UDim2.new(0,0,0, r5.AbsoluteContentSize.Y + 10)
end)
D2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
u2.Visible = true; v2.Visible = false
D2.BackgroundColor3 = x7
E2.BackgroundColor3 = r2
end)
E2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
u2.Visible = false; v2.Visible = true
D2.BackgroundColor3 = r2
E2.BackgroundColor3 = y7
end)
local F2=Instance.new("ScrollingFrame",c3)
F2.Size=UDim2.fromScale(1,1)
F2.BackgroundTransparency=1
F2.BorderSizePixel=0
F2.Visible=false
F2.Active=true
F2.ScrollingDirection=Enum.ScrollingDirection.X
F2.CanvasSize=UDim2.fromOffset(1000,0)
F2.ScrollBarThickness=6
F2.ScrollBarImageColor3=e0[6]
local G2=Instance.new("Frame",F2)
G2.Size=UDim2.fromOffset(500,270)
G2.BackgroundTransparency=1
local g0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function D1(g1,x,y,w,h,o3,n6)
local l=m6(g1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),o3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=n6 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=n6 and 12 or 13
l.TextColor3=n6 and e0[8] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function J0(x,y,k0,c0)
local B0=Instance.new("Frame",G2)
B0.Position=u(x,y); B0.Size=u(230,36); B0.BorderSizePixel=0
B0.BackgroundTransparency=1;B0.BackgroundColor3=r2; G0(B0,7)
D1(B0,10,0,k0=="petal" and 88 or 165,36,c0)
if k0=="petal" then
local s5=W0(B0,u(100,6),u(68,24),"config")
s5.TextSize=12
G0(s5,5)
ui.petalConfig=s5
end
if k0 then
local _,I3=b3(B0,u(178,8),u(40,20),false,function(v) g0[k0]=v end)
ui.set[k0]=I3
end
end
J0(12,7,"petal","Nhặt Petal")
D1(G2,36,42,152,20,"↳ Đào cây Petal")
local _,qe=b3(G2,u(193,44),u(34,17),false,function(v) g0.digBloom=v end)
ui.set.digBloom=qe
J0(12,70,"precise","Precise Bee")
D1(G2,36,99,148,20,"↳ Chỉ ô cuối")
local _,re=b3(G2,u(193,101),u(34,17),false,function(v) g0.preciseLast=v end)
ui.set.preciseLast=re
J0(12,118,"bubble","Chạm Bubble")
J0(256,7,"mobs","Giữ khoảng cách quái")
J0(256,49,"red","Né vùng đỏ")
J0(256,91,nil,"")
J0(12,160,nil,"Auto Sprinkler")
local function tb(k0,x,y,c0,lo,hi)
D1(G2,x+10,y,155,36,c0)
local r1=l6(G2,u(x+160,y+4),u(60,28),"")
r1.BackgroundColor3=e0[4]
local function u6(A0)
local n=tonumber(A0)
if n and n==n then g0[k0]=math.clamp(n,lo,hi) end
r1.Text=tostring(g0[k0])
end
ui.boxes[k0]=u6
u6(g0[k0])
r1.FocusLost:Connect(function() u6(r1.Text) end)
end
tb("gap",256,91,"Cách quái (stud)",6,36)
tb("radius",256,133,"Tầm nhặt (stud)",12,150)
J0(256,172,"balloon","Nộp cả Balloon")
ui.live=D1(G2,16,229,264,17,"Chờ Auto Farm",true)
local G7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local se,te,v6=c:ToHSV()
local d4=se*360
if v6<=0.22 then return 11 end
if te<0.16 then return v6>=0.72 and 1 or 10 end
if d4<15 or d4>=345 then return 2 end
if d4<43 then return 3 end
if d4<72 then return 4 end
if d4<158 then return 5 end
if d4<195 then return 6 end
if d4<253 then return 7 end
if d4<292 then return 8 end
return 9
end
local j0=Instance.new("Frame",G2)
j0.Size=UDim2.fromScale(1,1)
j0.BackgroundColor3=e0[1]
j0.BorderSizePixel=0
j0.Active=true
j0.ZIndex=30
j0.Visible=false
local j9={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local L3={}
local k2=W0(j0,u(16,12),u(320,32),"")
local f3=W0(j0,u(346,12),u(136,32),"Xong")
local t5=D1(j0,16,184,468,28,"")
local u5=D1(j0,16,219,468,32,"",true)
u5.TextWrapped=true
k2.ZIndex=31;f3.ZIndex=31;t5.ZIndex=31;u5.ZIndex=31
local v5=W0(j0,u(0,46),UDim2.new(1,0,1,-46),"")
v5.BackgroundTransparency=1
v5.AutoButtonColor=false
v5.ZIndex=32
v5.Visible=false
local p3=Instance.new("Frame",j0)
p3.Position=u(16,47)
p3.Size=u(320,110)
p3.BackgroundColor3=e0[4]
p3.BorderSizePixel=0
p3.ZIndex=33
p3.Visible=false
G0(p3,6)
local y2={}
local function w6(z2)
p3.Visible=z2
v5.Visible=z2
k2.Text="Chế độ: "..j9[g0.petalMode]..(z2 and "  ▲" or "  ▼")
for i,J0 in ipairs(y2) do
local D4=i==g0.petalMode
J0.Text=(D4 and "   ✓   " or "         ")..j9[i]
J0.BackgroundColor3=D4 and Y3 or r2
end
end
local function M3()
local X0={}
for i,b in ipairs(L3) do
local on=g0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..G7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(X0,G7[i][1]) end
end
w6(false)
t5.Text=g0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or g0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
u5.Text=#X0>0 and table.concat(X0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(p0)
g0.petalMode=(p0.petalMode==2 or p0.petalMode==3) and p0.petalMode or 1
g0.petalColors={}
if type(p0.petalColors)=="table" then
for i=1,#G7 do
local k0=tostring(i)
if p0.petalColors[k0]==true then g0.petalColors[k0]=true end
end
end
M3()
end
for i,c in ipairs(G7) do
local b=W0(j0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
L3[i]=b
b.Activated:Connect(function()
local k=tostring(i)
g0.petalColors[k]=not g0.petalColors[k] or nil
M3()
end)
end
for i,o0 in ipairs(j9) do
local J0=W0(p3,u(4,4+(i-1)*35),u(312,32),o0)
J0.ZIndex=34
J0.TextXAlignment=Enum.TextXAlignment.Left
G0(J0,4)
y2[i]=J0
J0.Activated:Connect(function()
g0.petalMode=i
M3()
end)
end
k2.Activated:Connect(function() w6(not p3.Visible) end)
v5.Activated:Connect(function() w6(false) end)
ui.petalConfig.Activated:Connect(function() w6(false);j0.Visible=true end)
f3.Activated:Connect(function() w6(false);j0.Visible=false end)
ui.setPetalFilter({})
end
local H7 = false
local E4             = {}
local w5         = {}
local F4        = {}
local ue   = 3
local ve = 8
local _, we = b3(
G2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(v6)
H7 = v6
if v6 then
table.clear(w5)
table.clear(F4)
end
end
)
do
local xe = "Petal Wand"
local N3=Instance.new("Frame",Q2)
N3.Position=UDim2.new(1,-125,0,10)
N3.Size=UDim2.fromOffset(115,40)
N3.BackgroundColor3=J3.BackgroundColor3
N3.BackgroundTransparency=0.3
N3.BorderSizePixel=0
G0(N3)
local G4=Instance.new("TextLabel",N3)
G4.BackgroundTransparency=1
G4.Size=UDim2.fromOffset(62,22)
G4.Position=UDim2.fromOffset(5,1)
G4.Text="Auto Dig"
G4.Font=Enum.Font.GothamBold
G4.TextSize=12
G4.TextColor3=e0[2]
local o0 = Instance.new("TextLabel", N3)
o0.Size = UDim2.fromOffset(107,15)
o0.Position = UDim2.fromOffset(4,23)
o0.BackgroundTransparency = 1
o0.TextColor3 = e0[2]
o0.TextSize = 11
o0.TextColor3=e0[6]
o0.Text = "phím tắt P"
local function r0(A0)
a0.digStatus = A0
end
local x6, H3
local function y6()
local up = H3
if not up then return true end
local ok = pcall(up)
if ok then H3 = nil end
return ok
end
local function i0()
local j2 = x6
x6 = nil
if j2 and j2 ~= coroutine.running() then pcall(task.cancel, j2) end
if not y6() then warn("Auto Dig: không nhả được input") end
if o0.Parent then r0("Tắt") end
end
local z6
local function q3(s2, ye)
local w2 = s2.CFrame:PointToObjectSpace(ye)
local I7 = s2.Size * 0.5
return math.abs(w2.X) <= I7.X and math.abs(w2.Z) <= I7.Z
and w2.Y >= -I7.Y - 3 and w2.Y <= I7.Y + 12
end
local function ze(V0)
local m0 = V0:FindFirstChild("HumanoidRootPart")
local a3 = workspace:FindFirstChild("FlowerZones")
if not m0 or not a3 then r0("Chờ vùng hoa") return false end
local d0 = m0.Position
if z6 and z6.Parent == a3 and q3(z6, d0) then return true end
z6 = nil
for _, s2 in ipairs(a3:GetChildren()) do
if s2:IsA("BasePart") and q3(s2, d0) then
z6 = s2
return true
end
end
r0("Ngoài ruộng")
return false
end
local function ub()
if not y6() then error("Input release failed") end
if a0.usingStation then r0("Tạm dừng");return end
local V0 = l0.Character
local K0 = V0 and V0:FindFirstChildOfClass("Humanoid")
if not K0 or K0.Health <= 0 then r0("Chờ hồi sinh") return end
if not ze(V0) then return end
if x2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or x2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
r0("Tạm dừng")
return
end
local H4 = V0:FindFirstChild(xe)
if not H4 then r0("Chờ gậy") return end
local vb = V0:FindFirstChildOfClass("Tool")
if vb and vb ~= H4 then r0("Tool khác") return end
if H4:IsA("Tool") then
if not H4.Enabled then r0("Chờ Tool") return end
r0("Tool")
H3 = function() H4:Deactivate() end
H4:Activate()
elseif H4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then r0("Tạm dừng") return end
local d0 = x2:GetMouseLocation()
local pg = l0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, L0 in ipairs(pg:GetGuiObjectsAtPosition(d0.X,d0.Y)) do
if L0.Active or L0:IsA("GuiButton") or L0:IsDescendantOf(C1) then
r0("Trỏ ra ngoài UI")
return
end
end
r0("Petal Click")
if mouse1click then mouse1click() return end
if mouse1press and mouse1release then
H3 = mouse1release
mouse1press()
elseif click then
click()
return
else
H3 = function() B2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
B2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
end
else
r0("Sai loại gậy")
return
end
task.wait(0.05)
if not y6() then error("Input release failed") end
end
local k9,wb=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or k9 or b0<wb then return end
k9=true
wb=b0+math.max(0.15,g0.delay)
task.spawn(function()
local ok=pcall(ub)
if not ok then y6() end
k9=false
if not a0.digEnabled and a0.scriptEnabled then r0("Tắt") end
end)
end
local function Ae(P2)
a0.digEnabled=P2
i0()
if not P2 or not a0.scriptEnabled then return end
r0("Chuẩn bị")
x6 = task.defer(function()
task.wait(0.4)
while x6 == coroutine.running() and a0.scriptEnabled and C1.Parent do
local I4 = os.clock()
local ok = pcall(ub)
if not ok then
y6()
r0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, g0.delay - (os.clock() - I4)))
end
end
if x6 == coroutine.running() then i0() end
end)
end
r0("Tắt")
a0.stopDig = i0
C1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
i0()
end)
local _,Be=b3(N3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, Ae)
ui.dig=Be
do
local u=UDim2.fromOffset
local P1=Instance.new("Frame",F2)
P1.Size=u(500,262)
P1.Position=u(500,0)
P1.BackgroundTransparency=1
local function A6(g1,x,y,w,Q0,to)
local b=W0(g1,u(x,y),u(w,24),Q0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
G0(b,5)
b.Activated:Connect(function()
y4:Create(F2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
A6(G2,286,234,198,"Booster & Dispenser  ›",500)
A6(P1,14,234,92,"‹  Misc",0)
local xb={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function l9(g1,x,y,k0)
local _,I3=b3(g1,u(x,y),u(36,18),false,function(on)
g0[k0]=on
if not on and k0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[k0]=I3
end
local function d2(y,Q0,k0,d1,Z0,yb)
local B0=Instance.new("Frame",P1)
B0.Size=u(468,36);B0.Position=u(14,y)
B0.BackgroundColor3=e0[7]
B0.BorderSizePixel=0;G0(B0,6);a0.rim(B0,0.76)
D1(B0,10,0,122,36,Q0,true)
local u5=D1(B0,138,0,184,36,"")
u5.TextSize=11
local s5=W0(B0,u(328,6),u(76,24),"config")
G0(s5,5)
l9(B0,420,9,k0)
local j0=Instance.new("Frame",P1)
j0.Size=u(500,260);j0.BackgroundColor3=e0[1]
j0.Active=true;j0.BorderSizePixel=0;j0.Visible=false
D1(j0,15,7,310,26,Q0.."  /  Chọn máy",true)
local f3=W0(j0,u(395,7),u(88,26),"Xong")
G0(f3,4)
s5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=j0;j0.Visible=true
end)
f3.Activated:Connect(function() j0.Visible=false end)
for i=d1,Z0 do
local s=xb[i]
local x=(i-d1)<5 and 12 or 260
local m9=40+((i-d1)%5)*35
local k="auto:"..s[1]
D1(j0,x,m9,115,26,s[2]).TextSize=12
local J7=D1(j0,x+113,m9,81,26,"Chưa rõ")
J7.TextSize=11
l9(j0,x+194,m9+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=J7,booster=yb,master=k0}
end
if yb then
D1(j0,260,40,195,26,"Farm field được buff",true)
l9(j0,454,44,"followBoost")
local zb=D1(j0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
zb.TextWrapped=true;zb.TextSize=12
end
for j,o0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=W0(j0,u(14+(j-1)*126,222),u(118,28),o0)
G0(b,4)
b.Activated:Connect(function()
for i=d1,Z0 do ui.set[ui.stations[i].key](j==1) end
end)
end
j0.ZIndex=40
for _,x in ipairs(j0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,x5=0,0
for i=d1,Z0 do
local e=ui.stations[i]
if g0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then x5+=1 end
end
end
u5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,Z0-d1+1,x5)
end
end
local Ce=d2(44,"Auto Booster","autoBooster",1,3,true)
local De=d2(86,"Auto Dispenser","autoDispenser",4,#xb,false)
function ui.stationCounts() Ce();De() end
ui.stationCounts()
ui.once=W0(P1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=Y3;G0(ui.once,5)
ui.stationInfo=D1(P1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local Q1 = Instance.new("Frame", c3)
Q1.Size = UDim2.new(1,0,1,0); Q1.BackgroundTransparency = 1; Q1.Visible = false
a0.statsPage=Instance.new("Frame",c3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local Ee={main=b2,farm=Q2,stats=a0.statsPage,misc=F2,setting=Q1}
local L3,l5={},{}
local function Ab(c0)
a0.activeTab=c0
for k0,P1 in pairs(Ee) do
P1.Visible=k0==c0
L3[k0].BackgroundColor3=k0==c0 and e0[3] or e0[7]
L3[k0].TextColor3=k0==c0 and e0[2] or e0[6]
l5[k0].Visible=k0==c0
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local k0=c0:lower()
local b=W0(p6,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
L3[k0]=b
local r3=Instance.new("Frame",b)
r3.Size=UDim2.new(1,-12,0,2)
r3.Position=UDim2.new(0,6,1,-2)
r3.BorderSizePixel=0
r3.BackgroundColor3=e0[8]
l5[k0]=r3
b.MouseButton1Click:Connect(function() Ab(k0) end)
end
Ab("main")
end
local n9, Bb, B6
Q0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
n9 = true; Bb = i.Position; B6 = G3.Position
end
end)
Q0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then n9 = false end
end)
a0.connect(x2.InputChanged,function(i)
if n9 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - Bb
G3.Position = UDim2.new(B6.X.Scale, B6.X.Offset+d.X, B6.Y.Scale, B6.Y.Offset+d.Y)
end
end)
local function O3(Cb, Db)
Cb.Text=Db and "Có mặt" or "Vắng"
Cb.BackgroundColor3=Db and e0[3] or e0[4]
end
local function o9()
for _, c in ipairs(z4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function Fe()
local w = A7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function K7(C6)
if not C6:IsA("Model") then return nil end
if C6.PrimaryPart then return C6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = C6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(C6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function y5(s0)
local N2=a0.markers[s0]
if N2 then
a0.markers[s0]=nil
N2.ind:Destroy()
end
end
local function Ge(s0,Q0,n3)
local p9=a0.markers[s0]
if p9 then
if p9.name.Text~=Q0 then p9.name.Text=Q0 end
return
end
local u=UDim2.fromOffset
local R2=Instance.new("Frame",C1)
R2.Name="LocateIndicator";R2.Size=u(144,40);R2.AnchorPoint=Vector2.new(0.5,0.5)
R2.Visible=false;R2.BorderSizePixel=0;R2.BackgroundTransparency=0.08
R2.BackgroundColor3=e0[1]
G0(R2,10)
local Eb=Instance.new("UIStroke",R2)
Eb.Color=n3;Eb.Transparency=0.58
local function M0(x,y,w,h,o3,B1,z5)
local l=Instance.new("TextLabel",R2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=o3;l.TextColor3=z5
l.TextSize=B1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local A6=M0(5,8,24,24,"●",16,n3)
A6.TextXAlignment=Enum.TextXAlignment.Center
local c0=M0(33,3,108,17,Q0,12,Color3.new(1,1,1))
local T1=M0(33,20,108,16,"",11,e0[6])
local D6=Instance.new("UIScale",R2);D6.Scale=0.82
y4:Create(D6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[s0]={ind=R2,arrow=A6,name=c0,distance=T1,updated=0}
end
a0.connect(Z2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local Fb=workspace.CurrentCamera
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for s0,m in pairs(a0.markers) do
if not s0.Parent then y5(s0);continue end
if not Fb or not m0 then m.ind.Visible=false;continue end
local pt,A5=Fb:WorldToScreenPoint(s0.Position)
local B1=C1.AbsoluteSize
local cx,cy=B1.X/2,B1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not A5 then
if dx==0 and dy==0 then dy=1 end
local Gb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/Gb,dy/Gb
else dy-=36 end
local q0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(q0,1-math.exp(-24*dt)) or q0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=A5 and "●" or "➤"
m.arrow.Rotation=A5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(s0.Position-m0.Position).Magnitude)
end
end
end)
local function He()
for _, c in ipairs(z4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function Hb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function Ie()
if not a0.scriptEnabled then return end
O3(r6, j5:FindFirstChild("WaitingThorn") ~= nil or o9())
O3(i9, Fe())
local h1 = 0
for _, c in ipairs(i6:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
O3(E7, h1 > 0)
if h1 > 0 then E7.Text = tostring(h1) end
end
Ie()
local function q9()
local h1 = 0
for _, c in ipairs(i6:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
E7.Text = h1 > 0 and tostring(h1) or "0"
E7.BackgroundColor3=h1>0 and e0[3] or e0[4]
end
q9()
a0.connect(i6.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then q9() end end)
a0.connect(i6.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then q9(); y5(c) end end)
a0.connect(j5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then O3(r6,true) end end)
a0.connect(j5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then y5(c); O3(r6,o9()) end end)
a0.connect(z4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not j5:FindFirstChild("WaitingThorn") then O3(r6,true) end
if string.find(ln,"windy") then Hb() end
end
end)
a0.connect(z4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = K7(c); if bp then y5(bp) end
O3(r6, j5:FindFirstChild("WaitingThorn") ~= nil or o9())
end
if string.find(ln,"windy") then Hb() end
end
end)
a0.connect(A7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then O3(i9,true) end end)
a0.connect(A7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then y5(c); O3(i9,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(g6.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function r9(P0)
local B5=a0.decals[P0]
if B5 and B5.part.Parent==P0 and B5.part.Name=="FrontDecal" and B5.part.Texture==B5.raw then return B5.id end
local f=P0:FindFirstChild("FrontDecal") or P0:FindFirstChild("BackDecal")
if not f then return nil end
local id=k1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[P0]={part=f,raw=f.Texture,id=id} end
return id
end
local function Je(on)
if on then
t2.Text = "True"; t2.BackgroundColor3 = e0[3]; t2.TextColor3=Color3.fromRGB(107,232,177)
c4.Text = "⏹ Tắt Auto Farm"; c4.BackgroundColor3 = e0[8]
c4.TextColor3=e0[1]
else
t2.Text = "False"; t2.BackgroundColor3 = e0[1]; t2.TextColor3=Color3.fromRGB(255,141,151)
c4.Text = "▶ Bật Auto Farm"; c4.BackgroundColor3 = e0[4]
c4.TextColor3=e0[2]
n0(y0,"Mục tiêu: --")
end
end
local Ke = 2.5
local e2 = false
local Ib = 6
local E6 = Vector3.new(0, -100000, 0)
local function s9()
if j6.Value > 0 and A4.Value >= j6.Value then
e2 = true
elseif A4.Value <= 0 then
e2 = false
end
end
a0.connect(A4:GetPropertyChangedSignal("Value"),s9)
a0.connect(j6:GetPropertyChangedSignal("Value"),s9)
s9()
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
local Jb = {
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
local Kb = {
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
local function Le(Lb, Mb, F6)
local Nb  = 1
local t9 = math.huge
for i, d0 in ipairs(Lb) do
local d = (d0 - Mb).Magnitude
if d < t9 then
t9 = d
Nb  = i
end
end
local Me = (Mb - F6).Magnitude
if Me < t9 then
return #Lb + 1
end
return Nb
end
local function u9(S0,d0,q0,e4)
if not S0 or #S0==0 then return {} end
if e4 then
local J4={}
for i=#S0,1,-1 do J4[#J4+1]=S0[i] end
S0=J4
end
local s3={}
for i=Le(S0,d0,q0 or d0),#S0 do
if (S0[i]-d0).Magnitude>Ib then s3[#s3+1]=S0[i] end
end
return s3
end
local function Ne(a,b,d0)
local S0=Jb[a.." -> "..b]
local J4=not S0 and Jb[b.." -> "..a]
if not S0 and not J4 then return nil end
return u9(S0 or J4,d0,b1[b] and b1[b].pos,J4)
end
local function Oe(c0,d0)
return u9(Kb[c0],d0,b1[c0] and b1[c0].pos)
end
local function Pe(c0,d0)
local H2=l0:FindFirstChild("SpawnPos")
return u9(Kb[c0],d0,H2 and H2.Value.Position,true)
end
local y1=0
local function H1(h,r,F0,i0,G6,v9,L7,Qe,Re)
local U1=y1
local m1=1
local function P3()
return U1~=y1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or l0.Character~=r.Parent or h.Health<=0 or (i0 and i0())
end
local function M7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function Ob(s1,S0)
local z1,t1=1,false
local K4
if S0 then
K4=S0.Blocked:Connect(function(i) if i>=z1 then t1=true end end)
end
local function u1()
local N7
local Q3=r.Position
local L4=Q3
local function Pb(b0)
local w9=a0.jumpOrigin
local p=r.Position
if w9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (w9.X-p.X)^2+(w9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(s1) do
z1=i
local q=wp.Position
local Z0=i==#s1
local Qb=wp.Action==Enum.PathWaypointAction.Jump
local D0,j1,C5=math.huge,os.clock(),0
local C2,x9=0,0
local O7=Qb
local D5
local w0=q-r.Position
local H6=s1[i-1] and s1[i-1].Position or Re or L4
local y9=s1[i+1] and s1[i+1].Position or Qe
local Rb=false
local f4=q-H6
local O2=math.sqrt(f4.X^2+f4.Z^2)
if y9 and O2>0.5 and not Qb and not L7 then
local E1=y9-q
local Se=f4.X*E1.X+f4.Z*E1.Z
Rb=Se>0.96*O2*math.sqrt(E1.X^2+E1.Z^2) and math.abs(E1.Y)<6
end
while true do
if P3() or t1 then return false end
if M7(F0,G6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
N7=N7 or b0
if b0-N7>1.5 then return false end
Z2.PreSimulation:Wait()
continue
elseif N7 then
return false
end
local d0=r.Position
local T0=q-d0
local d=math.sqrt(T0.X*T0.X+T0.Z*T0.Z)
local I2=h.FloorMaterial==Enum.Material.Air
local E5=Z0 and G6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if Rb and (I2 or math.abs(T0.Y)<5.5) and T0.Y<=3 then
local Sb=-(f4.X*T0.X+f4.Z*T0.Z)/O2
local Te=math.abs(f4.X*T0.Z-f4.Z*T0.X)/O2
if Sb>=0 and Sb<24 and Te<=4 then
h:MoveTo(y9)
if Z0 then return true end
break
end
end
local P7=false
do
local dx,dz=d0.X-Q3.X,d0.Z-Q3.Z
local t=math.clamp(((q.X-Q3.X)*dx+(q.Z-Q3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-Q3.X-t*dx,q.Z-Q3.Z-t*dz
P7=x*x+z*z<=E5*E5 and (math.abs(T0.Y)<=5.5 or (I2 and T0.Y<0))
end
local M4=w0.X*T0.X+w0.Z*T0.Z<=0
if Z0 and I2 and (D5 or P7 or d<=E5 or (M4 and d<=E5+3)) then
D5=D5 or b0
if b0-D5>2 then return false end
h:Move(Vector3.zero,false)
Q3=d0
Z2.PreSimulation:Wait()
continue
end
if Z0 and (D5 or (P7 and M4)) then
if math.abs(T0.Y)<=5.5 and d<=E5+(L7 and 1.5 or 2) then return true end
D5=nil
end
if (not Z0 and P7) or M7(q,E5) then
if O7 and not I2 and not Z0 then
h:MoveTo(s1[i+1].Position)
Pb(b0)
end
break
end
if I2 then
C2,x9=0,0
elseif d<D0-0.45 then
D0,j1,C5=d,b0,0
elseif b0-j1>1.45 then
return false
elseif (C5==0 and b0-j1>0.32) or (C5==1 and b0-j1>0.88) then
C2,x9=(L7 or C5==0) and 0 or m1*0.6,b0+0.25
m1=-m1
C5+=1
O7=C5==1
end
if b0>=x9 then C2=0 end
local x,z=T0.X,T0.Z
if d<0.5 then
local Tb=s1[i+1] and s1[i+1].Position or F0
x,z=Tb.X-d0.X,Tb.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local F5=math.max(0.001,math.sqrt((x*x+z*z)*(1+C2*C2)))
local N4=Vector3.new((x-z*C2)/F5,0,(z+x*C2)/F5)
h:MoveTo((L7 or Z0 or I2) and C2==0 and d>=0.5 and q or d0+N4*math.clamp(d,8,20))
if O7 and not I2 then
Pb(b0)
O7=false
end
Q3=d0
Z2.PreSimulation:Wait()
end
end
if M7(F0,G6) then h:MoveTo(F0);return true end
return false
end
local ok,s3=pcall(u1)
if (not ok or not s3) and r.Parent and h.Health>0 and U1==y1 and l0.Character==r.Parent then h:Move(Vector3.zero,false) end
if K4 then K4:Disconnect() end
if not ok then warn("BeeField travel",s3) end
return ok and s3
end
if P3() then return false end
if M7(F0,G6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not v9 then
for G5=1,3 do
if P3() then return false end
local S0
local ok,s1=pcall(function()
S0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=G5==1 and 8 or 5
})
S0:ComputeAsync(r.Position,F0)
if S0.Status==Enum.PathStatus.Success then return S0:GetWaypoints() end
end)
local Ub=false
if ok and s1 and #s1>0 and not P3() then
if (s1[#s1].Position-F0).Magnitude>G6 then table.insert(s1,{Position=F0}) end
Ub=Ob(s1,S0)
end
if S0 then S0:Destroy() end
if Ub then return true end
if P3() then return false end
if not ok or not s1 or #s1==0 then break end
end
end
if P3() then return false end
return Ob({{Position=F0}},nil)
end
local function z9(h,r,F0,i0)
return H1(h,r,F0,i0,4,false)
end
function a0.climbStump(h,r,i0)
local function I1(q,X3,A9)
if i0() then return false end
n0(y0,"Stump Field • "..X3)
return H1(h,r,q,i0,2.4,not A9,true)
end
local function I6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function J6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if I6(p)==0 then
if not I1(WP.chan_cau_thang_10,"Chân dốc",true) then
if i0() or I6(r.Position)==0 then return false end
end
p=r.Position
end
if I6(p)==1 then
if not I1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (I6(p)==2 and p.X<218 and p.Z>42) then
if not I1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if I6(p)~=2 then return false end
if not I1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for G5=1,2 do
if i0() then return false end
if J6() then return true end
if i0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,F0,S2)
local Q7=c0=="Pepper Patch"
local K6=Vector3.new(-365.53,97.8,485.64)
if not Q7 and c0~="Coconut Field" then return false end
local U1=y1
local function i0()
return y1~=U1 or S2() or not a0.scriptEnabled or not r.Parent
or l0.Character~=r.Parent or h.Health<=0
end
local function I1(x,y,z,o0)
if i0() then return false end
n0(y0,c0.." • "..o0)
return H1(h,r,Vector3.new(x,y,z),i0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=y1 or p.Y<76 then a0.middleRoot=nil end
if Q7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,y1
end
local function Ue()
local B9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Vb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local d1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then d1=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then d1=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then d1=2 end
for i=d1,#B9 do
local q=B9[i]
if i0() then return false end
n0(y0,c0.." • Bậc đá "..i.."/4")
if not Vb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local R7=Vector3.new(-272,5,318)
if not I1(R7.X,R7.Y,R7.Z,"Chân đá") and (i0() or (r.Position-R7).Magnitude>9) then return false end
n0(y0,c0.." • Bậc đá 1/4")
end
local Y0,g4=os.clock(),-math.huge
local D0,Wb=math.huge,Y0
while not Vb(q) do
if i0() then return false end
local b0=os.clock()
if b0-Y0>5 or (i>1 and r.Position.Y<B9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local T0=q-r.Position
local T1=math.sqrt(T0.X^2+T0.Z^2)
h:MoveTo(q)
if T1<D0-0.5 then D0,Wb=T1,b0 end
local Xb=b0-Wb>=0.35
local f3=T1<22 or (i==1 and T1<=28)
if T0.Y>3 and (f3 or (Xb and T1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-g4>0.32 then
g4=b0
h.Jump=true
if Xb then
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
if not Ue() or i0() then return false end
p=r.Position
end
local function Ve()
if not I1(-328,50,398,"Đến khe đá") or i0() then return false end
n0(y0,c0.." • Nhảy khe đá")
local Yb=Vector3.new(-339,81.5,455)
local Zb=Vector3.new(0,0,1)
local k0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function ac()
if not i0() then h:Move(Zb,false) end
end
local We=pcall(function()
Z2:BindToRenderStep(k0,Enum.RenderPriority.Input.Value+1,ac)
end)
local ok,l2=pcall(function()
local Y0=os.clock()
local g4=Y0-1
local H5,j1,bc=r.Position.Y,Y0,r.Position.Z
while not i0() do
local b0,d0=os.clock(),r.Position
local A2=h.FloorMaterial~=Enum.Material.Air
if A2 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>H5+1 then H5,j1=d0.Y,b0 end
if d0.Z>bc+0.8 then bc,j1=d0.Z,b0 end
if b0-Y0>9 or b0-j1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Yb.X-d0.X)/math.max(5,Yb.Z-d0.Z),-0.85,0.85)
elseif b0-j1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-j1)*7),-0.95,0.95)
end
Zb=Vector3.new(dx,0,1).Unit
ac()
if A2 and d0.Z>=403 and d0.Z<432 and b0-g4>=0.23 then
g4=b0
h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end)
if We then Z2:UnbindFromRenderStep(k0) end
if not ok then warn("BeeField gap",l2) end
if not i0() then h:Move(Vector3.zero,false) end
return ok and l2
end
local L6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
L6=Ve()
if i0() then return false end
p=r.Position
if not L6 then a0.gapRetry=os.clock()+20 end
end
if L6 and Q7 then a0.middleRoot,a0.middleTrip=r,y1 end
local cc=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not L6 and not cc and (p.Y<64 or p.Z<385) then
if not I1(-368,50,385,"Cổng 35") then return false end
if not I1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not cc then
if not I1(-423,50,405,"Chân bậc phải") then return false end
end
local function dc(x,y,z,o0)
n0(y0,c0.." • "..o0)
local q0=Vector3.new(x,y,z)
local Y0,g4=os.clock(),-math.huge
while not i0() do
local b0=os.clock()
local T0=q0-r.Position
local R3=h.FloorMaterial~=Enum.Material.Air
if R3 and math.abs(T0.Y)<3 and T0.X^2+T0.Z^2<=12 then return true end
if b0-Y0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(q0)
if R3 and T0.Y>3 and b0-g4>=0.3 then
g4=b0
h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end
if not dc(-427,59.6,419,"Bậc phải") then return false end
if not dc(-425,71.5,435,"Bậc đầu") then return false end
if not I1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if Q7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not I1(-315,71.5,512,"Mép Coconut") then return false end
if not I1(-383,71.5,455,"Chân bậc") then return false end
if not I1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,y1
end
if a0.middleRoot==r then
if (r.Position-K6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not I1(K6.X,K6.Y,K6.Z,"Spirit Bear") then return false end
end
if i0() or h.FloorMaterial==Enum.Material.Air or (r.Position-K6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not I1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not I1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not L6 then
if p.Y>90 and not I1(-385,97.5,483,"Spirit Bear") then return false end
if not I1(-381,71.5,453,"Xuống Coconut") then return false end
if not I1(-332,81.5,452,"Mép bậc") then return false end
end
if i0() then return false end
n0(y0,"→ "..c0)
return H1(h,r,F0,i0,4,false)
end
local function C9(h,r,s1,F0,o0,S2,Xe)
local U1=y1
local function i0()
return U1~=y1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or l0.Character~=r.Parent or h.Health<=0 or (S2 and S2())
end
n0(y0,o0)
if Xe and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,i0) then
if not i0() then task.wait(0.45) end
return false
end
s1={WP.cong_10}
end
if H1(h,r,F0,i0,4,false) then return true end
if i0() then return false end
n0(y0,o0.." • Đổi tuyến")
local Ye=r.Position
for i,p in ipairs(s1 or {}) do
if i0() then return false end
if (r.Position-F0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=Ib then continue end
if not H1(h,r,p,i0,4,true,false,s1[i+1] or F0,s1[i-1] or Ye) and not H1(h,r,p,i0,4,false) then break end
end
if i0() then return false end
local S7=H1(h,r,F0,i0,4,false)
if not S7 and not i0() then task.wait(0.4) end
return S7
end
function a0.field()
if a0.autoQuest then return a0.questField or N1[1] end
local b=a0.boost
if b and g0.followBoost and b.base==N1[1] and b.untilTime>os.clock() then return b.name end
return N1[1]
end
function a0.bagTrip(m0,K0,f0)
local g3=not f0
local P3=false
local function T7()
if P3 then return true end
if g3 then return false end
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
if dx*dx+dz*dz>144 then g3=true;return false end
local ec=j6.Value
if ec>0 and A4.Value<ec then
P3=true
e2=false
K0:MoveTo(p)
return true
end
return false
end
local function h4(i0)
local Y0=os.clock()
local A2
while not g3 do
if i0() or T7() then return false end
if g3 then break end
local b0=os.clock()
if K0.FloorMaterial~=Enum.Material.Air then
A2=A2 or b0
if b0-A2>=0.35 then break end
else
A2=nil
end
if b0-Y0>=2 then break end
task.wait(0.05)
end
return true
end
return T7,h4,function() g3=true end
end
local function fc()
local c0=a0.field()
return c0,b1[c0]
end
local function I5()
B2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
B2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function Ze(J1, D9)
J1    = J1    or 3
D9 = D9 or 0.3
for i = 1, J1 do
I5()
task.wait(D9)
end
end
local function gc(K0, u0)
local H2 = l0:FindFirstChild("SpawnPos")
if not H2 then return end
if (H2.Value.Position - E6).Magnitude > 0.1 then return end
local af = workspace:WaitForChild("HivePlatforms")
for _, i4 in ipairs(af:GetChildren()) do
if not a0.autoFarm then return end
local O4 = i4:FindFirstChild("PlayerRef")
if O4 and O4.Value == l0.Name then
local M6 = i4:FindFirstChild("Platform")
if M6 then z9(K0, u0, M6.Position, nil) end
return
end
if O4 and O4.Value ~= nil and O4.Value ~= "" then continue end
local M6 = i4:FindFirstChild("Platform")
if not M6 then continue end
if not z9(K0, u0, M6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
Ze(1, 0.3)
if (H2.Value.Position - E6).Magnitude > 0.1 then
print("✅ Claimed:", i4.Name); return
end
if O4 and O4.Value == l0.Name then
print("✅ Claimed (ref):", i4.Name); return
end
end
end
local function E9(L0)
if L0:IsA("BasePart") then return L0.Position end
if L0:IsA("Model") then
if L0.PrimaryPart then return L0.PrimaryPart.Position end
local bp = L0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, bf = pcall(function() return L0:GetPivot().Position end)
return ok and bf or nil
end
return nil
end
local function hc(L0)
local j4 = L0:FindFirstChild("Owner") or L0:FindFirstChild("Player")
if j4 then
if j4:IsA("ObjectValue") then return j4.Value == l0 end
if j4:IsA("StringValue") then return j4.Value == l0.Name end
if j4:IsA("IntValue") or j4:IsA("NumberValue") then return j4.Value == l0.UserId end
end
local F9 = L0:GetAttribute("Owner") or L0:GetAttribute("UserId")
if F9 ~= nil then
return F9 == l0.Name or F9 == l0.UserId
end
return nil
end
local function cf(i1, I0)
local P4 = workspace:FindFirstChild("Gadgets")
if not P4 then return false end
local N6 = E4[I0]
if N6 then
for i = #N6, 1, -1 do
local U7 = N6[i]
if not U7 or not U7.Parent or U7.Parent ~= P4 then
table.remove(N6, i)
else
local d0 = E9(U7)
if d0 and Z1(d0, i1) then
return true
end
end
end
if #N6 == 0 then E4[I0] = nil end
end
for _, s in ipairs(P4:GetChildren()) do
if hc(s) == true then
local d0 = E9(s)
if d0 and Z1(d0, i1) then
E4[I0] = E4[I0] or {}
if not table.find(E4[I0], s) then
table.insert(E4[I0], s)
end
return true
end
end
end
return false
end
local function df(K0, u0, i1, I0)
if not H7 then return end
if cf(i1, I0) then
F4[I0] = 0
w5[I0]  = nil
return
end
if (F4[I0] or 0) >= ue then return end
local ic = w5[I0]
if ic and os.clock() < ic then return end
local P4 = workspace:FindFirstChild("Gadgets")
if not P4 then return end
local J2 = i1.pos
if (u0.Position - J2).Magnitude > 8 then
local S7 = z9(K0, u0, J2, function()
return not a0.autoFarm or not H7 or a0.field()~=I0 or e2 or K0.Health <= 0
end)
if not S7 then return end
end
local S3 = {}
for _, L0 in ipairs(P4:GetChildren()) do
S3[L0] = true
end
B2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
B2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local V7 = {}
local E3 = os.clock() + 1.0
while os.clock() < E3 do
task.wait(0.1)
if not u0 or not u0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(K0,u0) then break end
for _, L0 in ipairs(P4:GetChildren()) do
if not S3[L0] and hc(L0) ~= false then
local d0 = E9(L0)
if d0 and Z1(d0, i1) and (d0 - u0.Position).Magnitude <= 18 then
table.insert(V7, L0)
end
end
end
if #V7 > 0 then break end
end
if #V7 > 0 then
E4[I0]      = V7
F4[I0] = 0
w5[I0]  = nil
else
F4[I0] = (F4[I0] or 0) + 1
w5[I0]  = os.clock() + ve
end
end
local J5      = {}
local W7 = true
local jc = nil
for _,t in ipairs(Z3) do if not k1.extra[t.id] then z7[t.id]=t.name end end
local K5 = X8
local k4={}
do
local K2=setmetatable({},{__mode="k"})
local ef={10,45,math.huge}
local function N2(t)
local a=K2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or r9(t)~=a.id then
K2[t]=nil
return nil
end
end
return a
end
function k4.allowed(t,b0)
if not t or t.Parent~=K5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=N2(t)
if a and b0<a.untilTime then return false end
local G9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if G9 and G9:IsA("Decal") then
if G9.Transparency>=0.99 then
local e4=t:FindFirstChild("BackDecal")
if not e4 or not e4:IsA("Decal") or e4.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function k4.mark(t,l4)
if t.Parent~=K5 then return end
local a=N2(t) or {id=r9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=l4 and math.huge or os.clock()+ef[math.min(a.tries,3)]
K2[t]=a
end
function k4.remove(t) K2[t]=nil end
end
local function ff()
table.clear(J5)
local I0 = a0.field()
if not I0 then return end
local i1 = b1[I0]
if not i1 then return end
for _, P0 in ipairs(K5:GetChildren()) do
if P0.Name == "C" and P0:IsA("BasePart") and Z1(P0.Position, i1) then
J5[P0] = true
end
end
W7 = false
end
a0.connect(K5.ChildAdded,function(P0)
if P0.Name ~= "C" or not P0:IsA("BasePart") then return end
local I0 = a0.field()
if not I0 then return end
local i1 = b1[I0]
if i1 and Z1(P0.Position, i1) then
J5[P0] = true
end
end)
a0.connect(K5.ChildRemoved,function(P0)
J5[P0] = nil
a0.decals[P0]=nil
k4.remove(P0)
end)
local z0={}
X3="Misc"
local function gf()
local L5,t1,Q4={}, {}, {}
local O6,kc={},{}
local H9=db
local R0,j1,D0,lc,m4,P6,h1,mc=nil,0,math.huge,0,nil,{},0,0
local X7=0
local function F1(p) return Vector3.new(p.X,0,p.Z) end
local function v1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local M5,n4,R4={},{},{}
local Y7=setmetatable({},{__mode="k"})
local t3=setmetatable({},{__mode="k"})
local N0,h3
local function Z7(p,b0,n1)
for _,b in ipairs(n4) do
if n1 and b.plant==n1 then return b end
end
local b={p=p,t=b0,plant=n1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(n4,b)
return b
end
local function hf(x,p,b0)
if t3[x] then return t3[x] end
local m2,V1=nil,math.huge
for n1,J2 in pairs(R4) do
local d=v1(p,J2)
if d<12 and d<V1 and math.abs(J2.Y-p.Y)<40 then
m2,V1=n1,d
end
end
if m2 then t3[x]=Z7(R4[m2],b0,m2);return t3[x] end
for _,b in ipairs(n4) do
local d=v1(p,b.p)
if math.abs((M5[x] or b0)-b.t)<1.4 and d<V1 and d<(b.plant and 40 or 22) then
m2,V1=b,d
end
end
t3[x]=m2 or Z7(p,b0,nil)
return t3[x]
end
local Q6=setmetatable({},{__mode="k"})
local nc=0
local function jf(b0)
for x,K3 in pairs(Q6) do
local L4=K3.origin
if not x.Parent then
Q6[x]=nil
elseif not x:IsDescendantOf(K3.plant) or v1(x.Position,L4)>3.5
or x.Position.Y-L4.Y>3.5 then
L5[x]="petal"
M5[x]=b0
Q6[x]=nil
t3[x]=Z7(K3.center,b0,K3.plant)
end
end
end
local function kf(b0)
if b0<nc then return end
nc=b0+0.10
jf(b0)
for i=#n4,1,-1 do
if b0-n4[i].t>12 then table.remove(n4,i) end
end
local o4=workspace:FindFirstChild("Happenings")
local d2=o4 and o4:FindFirstChild("PoppablePlants")
if not d2 then return end
for _,n1 in ipairs(d2:GetChildren()) do
if n1.Name=="Bloom" then
local J2=n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")
if J2 and J2:IsA("BasePart") then
R4[n1]=J2.Position
for _,s0 in ipairs(n1:GetDescendants()) do
if s0.Name=="Petal" and s0:IsA("BasePart") and not Q6[s0] and not L5[s0] then
Q6[s0]={origin=s0.Position,center=J2.Position,plant=n1}
end
end
end
end
end
for n1,p in pairs(R4) do
if n1.Parent~=d2 or not (n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")) then
Z7(p,b0,n1)
R4[n1]=nil
end
end
end
local function lf(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(K5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(H9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local a8=setmetatable({},{__mode="k"})
local oc={}
local mf={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function pc(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local v0=x
local S4=false
for _=1,4 do
if not v0 or v0==H9 or v0==workspace or v0.Name=="Crosshairs" then break end
for _,k0 in ipairs(mf) do
local A0=v0:GetAttribute(k0)
local T4=v0:FindFirstChild(k0)
if T4 and T4:IsA("ValueBase") then
local v=T4.Value
if v==nil or not (v==l0 or v==l0.Character or v==l0.Name or tonumber(v)==l0.UserId) then return false end
S4=true
end
if A0~=nil then
if A0~=l0.Name and tonumber(A0)~=l0.UserId then return false end
S4=true
end
end
if S4 then return true end
v0=v0.Parent
end
return true
end
local function qc(x)
if a8[x] then return end
local b0=os.clock()
local f0=k5(x) or "_"
local d2=oc[f0]
local z1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if z1~=1 and z1~=2 and z1~=3 then z1=nil end
if not d2 or b0-d2.time>1.5 or d2.n>=3 or (z1 and d2.used[z1]) then
d2={time=b0,n=0,used={}}
oc[f0]=d2
end
if not z1 then
z1=1
while d2.used[z1] do z1+=1 end
end
d2.used[z1]=true
d2.n+=1
a8[x]={index=z1,group=d2}
end
local function p4(x)
local k=lf(x)
if k=="effect" then O6[x]=true
elseif k then
if k=="precise" and pc(x) then qc(x) end
L5[x]=k;M5[x]=os.clock()
end
end
local function b8(x)
kc[x]=nil;O6[x]=nil;L5[x]=nil;t1[x]=nil;P6[x]=nil;M5[x]=nil;a8[x]=nil
end
local n2={}
local function N5(m0)
if not m0 then return end
table.insert(n2,m0.DescendantAdded:Connect(p4))
table.insert(n2,m0.DescendantRemoving:Connect(b8))
for _,x in ipairs(m0:GetDescendants()) do p4(x) end
end
N5(H9)
for _,c0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
N5(workspace:FindFirstChild(c0))
end
local o4=workspace:FindFirstChild("Happenings")
if o4 then
local function rc(x)
if not x:IsA("BasePart") then return end
local g1=x.Parent
while g1 and g1~=o4 do
if g1.Name=="Bloom" then return end
g1=g1.Parent
end
p4(x)
end
table.insert(n2,o4.DescendantAdded:Connect(rc))
table.insert(n2,o4.DescendantRemoving:Connect(b8))
for _,x in ipairs(o4:GetDescendants()) do rc(x) end
end
table.insert(n2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then N5(x)
elseif x:IsA("BasePart") then p4(x) end
end))
table.insert(n2,workspace.ChildRemoved:Connect(b8))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then p4(x) end end
C1.Destroying:Connect(function()
for _,c in ipairs(n2) do c:Disconnect() end
table.clear(L5);table.clear(O6);table.clear(kc);table.clear(t1);table.clear(M5);table.clear(R4);table.clear(n4)
end)
local function sc(p,r)
table.insert(Q4,{p=F1(p),r=r})
end
local function nf(d0,b0)
if b0<X7 then return end
X7=b0+0.075
table.clear(Q4)
if g0.mobs then
for _,m in ipairs(z4:GetChildren()) do
local s0=m:IsA("BasePart") and m or K7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if s0 and (not h or h.Health>0) and math.abs(s0.Position.Y-d0.Y)<20 and v1(s0.Position,d0)<170 then
sc(s0.Position,g0.gap+1.5)
end
end
end
if g0.red then
for x in pairs(O6) do
if not x.Parent then O6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local u3=math.max(s.X,s.Z)
if u3<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local U4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if U4<=3 then
sc(x.Position,u3/2+2.5)
end
end
end
end
local function R6(p)
local v=math.huge
for _,h in ipairs(Q4) do v=math.min(v,v1(p,h.p)-h.r) end
return v
end
local function q4(a,b)
if #Q4==0 then return true end
local v=F1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(Q4) do
local t=math.clamp(F1(h.p-a):Dot(v)/d,0,1)
if v1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function q3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and Z1(p,f)
end
local function go(h,p,b0)
if not m4 or v1(m4,p)>0.8 or b0-lc>0.32 then
h:MoveTo(p); lc=b0; m4=p
end
end
function z0.escape(h,m0,f)
local b0,d0=os.clock(),m0.Position
nf(d0,b0)
if R6(d0)>=0 then return false end
local o1,V1=d0,R6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if q3(p,f) then
local m=math.min(4,R6(p))-r*0.06
if m>V1 and R6(d0:Lerp(p,0.5))>=R6(d0)-0.1 then o1,V1=p,m end
end
end
if V1>1 then break end
end
R0=nil; go(h,o1,b0)
n0(y0,"Né nguy hiểm")
n0(ui.live,"Đang né  ·  "..#Q4.." vùng")
return true
end
local e1,I9
local function O5()
e1=nil
N0=nil;h3=nil;R0=nil;m4=nil;X7=0
table.clear(t1);table.clear(P6);h1=0
end
z0.reset=O5
a0.avoidDuringMove=function(h,r)
if not g0.mobs and not g0.red then return false end
local _,f0=k5(r)
return z0.escape(h,r,f0)
end
function z0.tokenTurn()
if h3 then h3=nil end
end
function z0.safe(d0,p)
return not (g0.mobs or g0.red) or q4(d0,p)
end
local r4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function of(x,p,d0,R3,b0)
local a=Y7[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
Y7[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local U4=p.Y-R3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local L2=F1(d0-a.player)
local w2=F1(a.landing-a.player)
local J9=L2:Dot(L2)
if J9>0.0001 and J9<400 then
local u=math.clamp(w2:Dot(L2)/J9,0,1)
if (w2-L2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local pf=math.clamp(U4/math.max(12,-a.v.Y),0,0.42)
local S6=F1(a.v)*pf
if S6.Magnitude>9 then S6=S6*(9/S6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+S6,a.v.Y
end
local tc
local function qf(f)
local P5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if P5 and a0.questField==P5.field and f==b1[P5.field] then
return true,P5.mode,P5.colors,P5.key
end
return g0.petal,g0.petalMode,g0.petalColors,nil
end
function z0.step(h,r,f,rf)
local T6,k2,v3,K9=qf(f)
if K9~=tc then
N0=nil;h3=nil;X7=0;tc=K9
end
z0.preferred=nil
if not (g0.mobs or g0.red or T6 or g0.precise or g0.bubble) then
if R0 or N0 then O5() end
return false
end
local d0,b0=r.Position,os.clock()
local L9=I9 or b0
local H6=e1 and b0-I9<0.25 and v1(d0,e1)<20 and e1 or d0
e1,I9=d0,b0
local L2=F1(d0-H6)
local function sf(p,x)
local Y0=math.clamp(((M5[x] or L9)-L9)/math.max(0.001,b0-L9),0,1)
local t=math.clamp(F1(p-H6):Dot(L2)/math.max(0.001,L2:Dot(L2)),Y0,1)
return v1(H6+L2*t,p)<1.75
end
local function M4(q,V4,uc)
local F3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local K1=q+V4*F3
if q3(K1,f) and q4(d0,K1) and (not uc or uc(d0,K1)) then return K1 end
F3*=0.5
end
return q
end
if T6 then kf(b0) else N0=nil;h3=nil end
if (g0.mobs or g0.red) and z0.escape(h,r,f) then return true end
if not (g0.mobs or g0.red) then table.clear(Q4) end
if not g0.precise and not T6 and not g0.bubble then return false end
if h1>0 and b0-mc>5 then table.clear(P6);h1=0 end
if h3 and b0-h3>1.2 then h3=nil end
local U6,o1,A1,Q5=math.huge
local o2,q0=0,nil
local V6,W6=nil,math.huge
local c8,d8=nil,math.huge
local M9=false
local X6={}
for x,k in pairs(L5) do
if not x.Parent then b8(x);continue end
if k=="petal" then
if not T6 or h3 or x.Transparency>=0.99 then continue end
local p=x.Position
local R3=f and f.pos.Y or d0.Y-3
if p.Y<R3-5 or p.Y>R3+85 or not q3(Vector3.new(p.X,R3,p.Z),f) then continue end
local D4=k2~=1 and v3[tostring(ui.petalColor(x.Color))]
if k2==3 and not D4 then continue end
local b=hf(x,p,b0)
if N0 and b~=N0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=of(x,p,d0,R3,b0)
if not q then continue end
if not q3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local f1=Y7[x]
if f1.axis then
local e8=F1(f1.point-d0)
if e8:Dot(f1.axis)<=0 or b0>=f1.deadline then
f1.done=true
continue
end
if f1.refine and b0>f1.started+0.015 then
f1.refine=false
local f8=F1(q-d0)
if b0-f1.started<0.18 and e8.Magnitude>3.5
and f8:Dot(f1.axis)>0.7*f8.Magnitude and q4(d0,q) then
f1.point=q
f1.axis=f8*(1/math.max(0.001,f8.Magnitude))
end
end
q=f1.point
end
if v1(d0,q)<=2.2 then
f1.done=true
continue
end
f1.landing,f1.player,f1.sampleTime=q,d0,b0
if N0==b then o2+=1 end
if (t1[x] or 0)>b0 then continue end
if not q4(d0,q) then continue end
local d=v1(d0,q)
local Y1=k2==2 and D4==true
if (Y1 and not M9) or (Y1==M9 and d<U6) then
U6,o1,A1,Q5,M9=d,x,k,b,Y1
local V4=f1.axis or (F1(q-d0)*(1/d))
q0=M4(q,V4)
end
continue
end
if not g0[k] then continue end
local p=x.Position
if not q3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=v1(d0,p)
if k=="precise" then
if not pc(x) then
table.insert(X6,p)
continue
end
qc(x)
if g0.preciseLast and a8[x].index~=3 then
table.insert(X6,p)
continue
end
if P6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>g0.radius and R0~=x and not (h1>0 and h1<3) then continue end
elseif k=="bubble" then
if d>g0.radius then continue end
else continue end
if (t1[x] or 0)>b0 then continue end
if sf(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
P6[x]=true;h1=g0.preciseLast and 3 or h1%3+1;mc=b0
end
t1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not q4(d0,p) then continue end
if k=="precise" then
if d<d8 then c8,d8=x,d end
elseif d<W6 then V6,W6=x,d end
end
if N0 then
if o2>0 then N0.empty=nil else N0.empty=N0.empty or b0 end
if (N0.empty and b0-N0.empty>=0.38) or b0-N0.t>12 then
N0=nil;h3=b0;o1=nil
end
end
if c8 then
o1,A1,Q5,q0=c8,"precise",nil,c8.Position
if #X6>0 then
local function g8(a,b)
local M0=F1(b-a)
for _,p in ipairs(X6) do
local u=math.clamp(F1(p-a):Dot(M0)/math.max(0.001,M0:Dot(M0)),0,1)
if u>0 and v1(a+M0*u,p)<3.2 then return false end
end
return true
end
if not g8(d0,q0) then
local M0=F1(q0-d0)
local C2=Vector3.new(-M0.Z,0,M0.X)*(1/math.max(1,M0.Magnitude))
local N9,vc=nil,math.huge
for _,p in ipairs(X6) do
for _,w2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+C2*w2
local O2=v1(d0,q)+v1(q,q0)
if O2<vc and q3(q,f) and q4(d0,q) and q4(q,q0)
and g8(d0,q) and g8(q,q0) then N9,vc=q,O2 end
end
end
if N9 then q0=N9 else R0=nil;m4=nil;return false end
else
q0=M4(q0,F1(q0-d0)*(1/math.max(0.001,d8)),g8)
end
else
q0=M4(q0,F1(q0-d0)*(1/math.max(0.001,d8)))
end
else
if V6 and (not o1 or W6<U6) then
o1,A1,Q5,q0,U6=V6,"bubble",nil,M4(V6.Position,F1(V6.Position-d0)*(1/math.max(0.001,W6))),W6
end
if o1 or N0 then
local s4,n,Y1=z0.bestToken(r,f,rf)
if Y1 and (not o1 or v1(d0,s4.Position)<=U6) then
z0.preferred={s4,n}
R0=nil;m4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not o1 then
R0=nil
if T6 and (K9 or g0.digBloom) and not N0 and not h3 and f then
local n1,wc,m2=nil,nil,math.huge
for h8,J2 in pairs(R4) do
local q=Vector3.new(J2.X,d0.Y,J2.Z)
local d=v1(d0,q)
if not h8.Parent or d>g0.radius or d>=m2 or not q3(q,f) or not q4(d0,q) then continue end
local xc=false
for _,b in ipairs(n4) do if b.plant==h8 then xc=true;break end end
if not xc and (t1[h8] or 0)<=b0 then n1,wc,m2=h8,q,d end
end
if n1 then
if z0.tree~=n1 or m2<z0.treeBest-0.6 then
z0.tree,z0.treeBest,z0.treeAt=n1,m2,b0
elseif b0-z0.treeAt>(m2<=4 and 12 or 2) then
t1[n1]=b0+5;z0.tree=nil;return false
end
n0(y0,"Đào cây Petal")
if m2>4 then go(h,wc,b0)
else a0.digBloomOnce(b0) end
return true
end
end
z0.tree=nil;m4=nil
return false
end
if Q5 then N0=Q5 end
if Q5 then
local f1=Y7[o1]
if not f1.axis then
local V4=F1(f1.landing-d0)
f1.axis=V4*(1/math.max(0.001,V4.Magnitude))
f1.point=f1.landing
f1.started=b0
f1.refine=f1.v.Magnitude<0.01
f1.deadline=b0+math.clamp(V4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
R0=o1
n0(y0,"Petal • "..math.floor(v1(d0,q0)).." stud")
go(h,q0,b0)
return true
end
local d=v1(d0,o1.Position)
if R0~=o1 or d<D0-0.6 then R0=o1;j1=b0;D0=d
elseif b0-j1>1.15 then t1[o1]=b0+1.2;R0=nil;m4=nil;return false end
n0(y0,r4[A1].." • "..math.floor(d).." stud")
go(h,q0,b0)
return true
end
end
gf()
do
local W1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local f0,q0,Z0,z1,x0,O9=nil,nil,nil,0,0,0
local function T1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function z0.stopPatrol()
q0=nil
end
function z0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if f0~=f then f0,q0,z1=f,nil,0 end
local m1=math.clamp(h.WalkSpeed*0.13,4,12)
if q0 then
if T1(Z0,p)>1 then Z0,x0=p,b0 end
if T1(p,q0)>m1 and b0-x0<0.65 and z0.safe(p,q0) then
if b0-O9>0.45 then h:MoveTo(q0);O9=b0 end
return
end
q0=nil
end
for _,D6 in ipairs({0.29,0.15}) do
for _=1,#W1 do
z1=z1%#W1+1
local w2=W1[z1]
local q=Vector3.new(f.pos.X+w2[1]*f.sizeX*D6,p.Y,f.pos.Z+w2[2]*f.sizeZ*D6)
if T1(p,q)>m1+1 and Z1(q,f) and z0.safe(p,q) then
q0,Z0,x0,O9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function i8(u0,i1,tf)
if W7 then ff() end
local b0,d0=os.clock(),u0.Position
local D0,yc,Y1,T1=nil,nil,false,math.huge
for P0 in pairs(J5) do
if not P0.Parent then J5[P0]=nil;continue end
if P0==tf or not k4.allowed(P0,b0) then continue end
local p=P0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if Y1 and d>=T1 then continue end
local id=r9(P0)
local P9=id~=nil and h6[id]==true
if (Y1 and not P9) or (Y1==P9 and d>=T1) then continue end
if Z1(p,i1) and z0.safe(d0,p) then
D0,yc,Y1,T1=P0,id,P9,d
end
end
if D0 then return D0,z7[yc] or (Y1 and "⭐" or "🍯"),Y1 end
return nil,nil,false
end
z0.bestToken=i8
local function uf()
local Q9={}
local function W4(v) return Vector3.new(v.X,0,v.Z) end
local function vf(p,F0,c0)
local R9=F0.Y-p.Y
local S9=W4(F0-p).Magnitude
if S9<45 or S9>1100 then return nil end
if R9<=-32 then return "Glide" end
if c0=="Hive" or R9<24 then return nil end
local zc=workspace:FindFirstChild("Toys")
if not zc then return nil end
local D0,i4,V1=nil,nil,math.huge
for _,n3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local p2=zc:FindFirstChild(n3)
local C0=p2 and p2:FindFirstChild("Platform")
if not C0 or not C0:IsA("BasePart") then continue end
local L2=W4(C0.Position-p).Magnitude
local J6=C0.Position.Y-p.Y
if J6>22 or J6< -32 or L2>330 then continue end
local wf=W4(F0-C0.Position).Magnitude
local T9=L2+math.abs(J6)*2+wf*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and n3=="Red Cannon" then T9-=80 end
if T9<V1 and (L2<S9 or R9>70) then
D0,i4,V1=n3,C0,T9
end
end
return D0,i4
end
local function A9(h,r,C0,i0)
local function U9() return not C0.Parent or i0() end
if not H1(h,r,C0.Position,U9,3,false) or U9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not U9() and W4(C0.Position-r.Position).Magnitude<6 and math.abs(C0.Position.Y-r.Position.Y)<7
end
local function xf(h,r,F0,c0,Y6,i0)
local Y0=os.clock()
local L4=r.Position
local I2,R5=false,false
local A2
if Y6 then I5() else h:Move(W4(F0-L4).Unit,false);h.Jump=true end
while not i0() and os.clock()-Y0<32 do
local S5=os.clock()-Y0
local p,v=r.Position,r.AssemblyLinearVelocity
local T0=W4(F0-p)
local Z6=h.FloorMaterial==Enum.Material.Air
if Z6 and (not Y6 or p.Y-L4.Y>7 or v.Y>30) then I2=true end
if not I2 and S5>(Y6 and 2.4 or 0.9) then break end
if I2 and not Z6 then
A2=A2 or os.clock()
if os.clock()-A2>0.12 then break end
else A2=nil end
if I2 and Z6 then
local U4=p.Y-F0.Y
local Ac=W4(v)
local yf=v.Y< -1
local zf=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,U4)))/workspace.Gravity
local Af=(T0-Ac*zf).Magnitude
local Bf=Y6 and U4>0 and Af<27 and T0.Magnitude>12
if not R5 and yf and U4>6 and not Bf and not x2:GetFocusedTextBox() then
R5=true
B2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
B2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
n0(y0,"Dù • "..c0)
end
if R5 or not Y6 then
local N4=T0-Ac*0.14
h:Move(N4.Magnitude>2 and N4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return I2
end
function a0.airTravel(h,r,F0,c0,S2)
if not g0.air or os.clock()<(Q9[c0] or 0) then return end
local function i0()
return not a0.scriptEnabled or not g0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or l0.Character~=r.Parent or S2()
end
if i0() or x2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local k2,C0=vf(r.Position,F0,c0)
if not k2 then return end
Q9[c0]=os.clock()+25
local ok,Bc=pcall(function()
n0(y0,C0 and ("Đến "..k2) or ("Bay về "..c0))
if C0 and not A9(h,r,C0,i0) then return false end
if i0() or x2:GetFocusedTextBox() then return false end
return xf(h,r,F0,c0,C0~=nil,i0)
end)
Q9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",Bc) end
if not i0() and (not ok or not Bc) then y0.Text="Chuyển sang đường bộ" end
end
end
uf()
local function Cc(F0)
local E0=workspace:FindFirstChild("Balloons")
local a1=E0 and E0:FindFirstChild("HiveBalloons")
if not a1 then return nil end
local V9,a7=0,false
for _,b in ipairs(a1:GetChildren()) do
local m0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not m0 then a7=true; continue end
local T0=m0.Position-F0
if math.abs(T0.X)>14 or math.abs(T0.Z)>28 then continue end
local o0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
o0=o0:FindFirstChild(c0)
if not o0 then return nil end
end
local M1=o0.Text:gsub("<.->",""):match("^[^/]+") or ""
local j8=M1:match("[%d%.,]+")
if not j8 then return nil end
local T2=tonumber((j8:gsub("%D","")))
if not T2 then return nil end
V9+=T2
end
if a7 and V9==0 then return nil end
return V9
end
local function Cf(X4,P2,T2,b0,w3)
if X4>0 then return false,nil end
if not P2 then return true,nil end
if T2~=0 then return false,nil end
w3=w3 or b0
return b0-w3>=3,w3
end
local function W9()
local pg=l0:FindFirstChildOfClass("PlayerGui")
local q2=pg and pg:FindFirstChild("ScreenGui")
local L1=q2 and q2:FindFirstChild("ActivateButton")
local r1=L1 and L1:FindFirstChild("TextBox")
if not r1 or not L1.Visible then return nil end
local H0=r1.Text:lower()
if H0:find("stop making honey",1,true) then return "running" end
if H0:find("make honey",1,true) then return "start" end
end
local U2 = false
do
local Dc=game:GetService("ReplicatedStorage")
local Y4,k8,K2,X9,Y9
local function Ec(c0)
local L0=Dc:FindFirstChild(c0) or Dc:FindFirstChild(c0,true)
if not L0 or not L0:IsA("ModuleScript") then return end
local ok,Fc=pcall(require,L0)
if ok and type(Fc)=="table" then return Fc end
end
local function T5(L0,b7,k0)
if not L0 or type(L0[b7])~="function" then return end
local ok,v
if k0==nil then ok,v=pcall(L0[b7]) else ok,v=pcall(L0[b7],k0) end
if ok and type(v)=="table" then return v end
if k0==nil then ok,v=pcall(L0[b7],L0) else ok,v=pcall(L0[b7],L0,k0) end
if ok and type(v)=="table" then return v end
end
local function Gc()
local A0=workspace:FindFirstChild("OsTime")
local n=A0 and tonumber(A0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function Df()
local b0=os.clock()
if not X9 or b0-X9>15 then
X9=b0
Y4=Y4 or Ec("ClientStatCache")
end
if g0.followBoost and not k8 and (not Y9 or b0-Y9>15) then
Y9=b0
k8=Ec("BuffTileModule")
end
local w1=T5(Y4,"Get") or (Y4 and Y4.ToyTimes and Y4) or {}
local J1=w1.ToyTimes
if type(J1)~="table" then J1=T5(Y4,"Get","ToyTimes") end
if type(J1)=="table" and J1.ToyTimes then J1=J1.ToyTimes end
if type(J1)=="table" and not J1.CoreStats and not J1.Eggs then K2=J1 else K2=nil end
return w1
end
local function l8(e)
if not e.pad then return end
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
if not m0 or (m0.Position-e.pad.Position).Magnitude>6 then return end
local q2=pg:FindFirstChild("ScreenGui")
local L1=q2 and q2:FindFirstChild("ActivateButton")
local r1=L1 and L1:FindFirstChild("TextBox")
if not r1 or not L1.Visible then return end
local H0=r1.Text:lower():gsub("<[^>]+>","")
local c0=e.name:lower()
if not H0:find(c0,1,true) or H0:find("ticket") or H0:find("cost") or H0:find("buy") then return end
if c0=="field booster" and (H0:find("blue") or H0:find("red")) then return end
local h,m,s=H0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=H0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local Ef,Ff,Gf=H0:match("(%d+)%s*h"),H0:match("(%d+)%s*m"),H0:match("(%d+)%s*s")
local x3=(tonumber(Ef) or 0)*3600+(tonumber(Ff) or 0)*60+(tonumber(Gf) or 0)
if x3>0 then return x3 end
if H0:find("%d") or H0:find("wait") or H0:find("cooldown") or H0:find("require") then return end
if H0:find("use "..c0,1,true) or H0:find("use the "..c0,1,true) then return 0 end
end
local function Hf(w0,b0)
local X1=l8(w0)
if X1 and X1<=3600 then
w0.wealthUntil=b0+X1
elseif not w0.wealthUntil then
w0.wealthUntil=b0+math.max(0,3600-time())
end
local x0=K2 and K2[w0.name]
if type(x0)=="table" then x0=x0.LastUse or x0.Time or x0.LastUsed end
x0=tonumber(x0)
if x0 and x0>1e12 then x0=x0/1000 end
if x0 and x0>b0-3600 and x0<=b0 and x0>(w0.wealthStamp or 0) then
w0.wealthStamp=x0
if not X1 then w0.wealthUntil=math.max(w0.wealthUntil,x0+3600) end
end
return math.clamp(math.ceil(w0.wealthUntil-b0),0,3600)
end
local function e8(w0,p2,b0)
if w0.name=="Wealth Clock" then return Hf(w0,b0) end
if not p2 or p2:FindFirstChild("CostType") or p2:FindFirstChild("CostAmount") then return end
local Hc=p2:FindFirstChild("Cooldown")
local m8=Hc and tonumber(Hc.Value)
if not m8 or m8<=0 then return end
local X1=l8(w0)
if X1 and X1>0 and X1<=m8+1 then w0.observedUntil=b0+X1 end
if w0.observedUntil and w0.observedUntil>b0 then return math.ceil(w0.observedUntil-b0) end
local x0=K2 and K2[w0.name]
if x0==nil then
local a1=l0:FindFirstChild("ToyTimes")
local v=a1 and a1:FindFirstChild(w0.name)
if v then x0=v.Value elseif K2 then return 0
elseif w0.knownUntil and w0.knownUntil>b0 then return math.ceil(w0.knownUntil-b0)
elseif X1==0 then return 0 else return end
end
if type(x0)=="table" then x0=x0.LastUse or x0.Time or x0.LastUsed end
x0=tonumber(x0)
if not x0 then return end
if x0==0 then return 0 end
if x0>1e12 then x0=x0/1000 end
if x0<1000000000 or x0>b0+10 then return end
w0.knownUntil=m8+x0
return math.max(0,math.ceil(w0.knownUntil-b0))
end
local function Ic(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function n8(t,b0)
if type(t)~="table" then return end
local K1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local Y0=tonumber(t.TimerStart or t.StartTime or t.Start)
local x3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not K1 and Y0 and x3 then K1=Y0+x3 end
if K1 and K1>b0 and K1<b0+86400 then return K1 end
if Y0 and x3 and Y0>0 and Y0<1000000000 and x3>0 and x3<=86400 then
local o8=workspace:FindFirstChild("ServerTime")
local t0=o8 and tonumber(o8.Value)
if t0 and t0>=Y0 and t0<Y0+x3 then return b0+Y0+x3-t0 end
end
end
local function If(w1,b0)
local E1={}
for c0 in pairs(b1) do
local o0=c0.." Boost"
local p0=type(w1.FieldBoosts)=="table" and w1.FieldBoosts[c0]
local p8=w1.ActiveBuffs or w1.Buffs
local K1=n8(p0,b0) or n8(type(p8)=="table" and p8[o0],b0)
if not K1 and k8 then
local V2=T5(k8,"GetBuffTile",o0)
K1=n8(V2,b0) or n8(V2 and V2.Timer,b0)
end
if K1 then E1[c0]=K1 end
end
return E1
end
local y3={}
local function M3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(Df)
if ok then a0.machineStats=p0 else K2=nil end
a0.readingStats=false
end)
end
local w1=a0.machineStats or {}
local b0=Gc()
local a1=workspace:FindFirstChild("Toys")
local x5=false
for _,w0 in ipairs(ui.stations) do
local p2=a1 and a1:FindFirstChild(w0.name)
local C0=p2 and p2:FindFirstChild("Platform")
w0.pad=C0 and C0:IsA("BasePart") and C0 or nil
local cd=p2 and p2:FindFirstChild("Cooldown")
w0.free=p2 and (w0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not p2:FindFirstChild("CostType") and not p2:FindFirstChild("CostAmount")
w0.left=e8(w0,p2,b0)
w0.sample=os.clock()
x5=x5 or w0.left~=nil
local r0=Ic(w0.left)
if not w0.pad and w0.name~="Wealth Clock" then r0="Thiếu máy"
elseif w0.pad and not w0.free then r0="Bỏ qua"
elseif (w0.left or 0)==0 and (w0.retry or 0)>os.clock() then r0="Thử lại sau"
elseif w0.left==nil then r0=a0.usingStation==w0 and "Đang kiểm tra" or "Cần đến máy" end
n0(w0.clock,r0)
w0.clock.TextColor3=r0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if g0.followBoost then
local ok,p8=pcall(If,w1,b0)
if ok then y3=p8 end
end
if a0.boost and (not g0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=N1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..Ic(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not x5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not g0.autoBooster and not g0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function p1(H0)
a0.note=H0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=H0
end
local function P2()
local q2=pg:FindFirstChild("ScreenGui")
local L1=q2 and q2:FindFirstChild("ActivateButton")
if L1 and L1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if g0[e.key] and g0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if P2() then
local ok,W2=pcall(M3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
p1("Không đọc được cooldown")
if not a0.stationError then warn(W2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local Z9=0
local function Jc(e)
return g0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not x2:GetFocusedTextBox() and l8(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function Kc(e)
if not Jc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return g0[e.master] and not (e.booster and a0.boost and g0.followBoost)
end
local function aa()
local u1=a0.oneShot
if not u1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
p1("Use All • Đã xác nhận "..u1.ok.."/"..u1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then aa();return end
if a0.usingStation then p1("Đang sử dụng máy, hãy đợi hoàn tất");return end
M3()
local u1={pending={},total=0,ok=0}
local X0=0
for _,e in ipairs(ui.stations) do
if g0[e.key] then X0+=1 end
if Jc(e) then u1.pending[e]=true;u1.total+=1 end
end
if u1.total==0 then
p1(X0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=u1
ui.once.Text="Dừng Use All"
Z9=0
end)
local function m2(r)
if U2 or a0.usingStation or os.clock()<Z9 then return end
if e2 and a0.autoFarm then return end
if not a0.autoFarm and W9()=="running" then return end
local D0,T1=nil,math.huge
for _,e in ipairs(ui.stations) do
if Kc(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<T1 then D0,T1=e,d end
end
end
if not D0 and a0.oneShot then aa() end
return D0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return m2(r)~=nil
end
local function f2(e)
if x2:GetFocusedTextBox() then return false end
return l8(e)==0
end
function a0.visitStation(h,r)
local e=m2(r)
if not e then return false end
local C0,U1,p5=e.pad,y1,N1[1]
local ba=false
local u1=a0.oneShot
local function q8()
return U1~=y1 or not a0.scriptEnabled or U2 or (e2 and a0.autoFarm)
or a0.oneShot~=u1 or (not u1 and not g0[e.master])
or not g0[e.key] or not C0.Parent or not r.Parent or l0.Character~=r.Parent or h.Health<=0
or p5~=N1[1] or C0.Parent:FindFirstChild("CostType")~=nil or C0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function r8()
if q8() or not Kc(e) or e.pad~=C0 or not f2(e) then return end
local S3=y3
local Lc=os.clock()
I5()
repeat
task.wait(0.2)
if q8() then return end
if e.left and e.left>0 and e.sample>Lc then
ba=true
if e.booster and g0.followBoost then
for c0,K1 in pairs(y3) do
if K1>(S3[c0] or 0)+1 then
a0.boost={name=c0,expires=K1,base=p5,untilTime=os.clock()+K1-Gc()}
p1("Buff • "..c0)
return true
end
end
else
p1("Đã dùng "..e.short)
return true
end
end
until os.clock()-Lc>5
if ba then
p1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,l2=pcall(r8)
a0.usingStation=nil
if u1 and u1==a0.oneShot then
u1.pending[e]=nil
if ok and l2 then u1.ok+=1 end
if not next(u1.pending) then aa() end
end
Z9=os.clock()+1
if not ok then warn("BeeField station",l2) end
if (not ok or not l2) and (not u1 or u1==a0.oneShot or not next(u1.pending)) then
if not q8() or ba or (u1 and not next(u1.pending)) then e.retry=os.clock()+45 end
if not q8() then p1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local ca = false
local function s8()
z0.stopPatrol()
a0.autoFarm = not a0.autoFarm
y1+=1
z0.reset()
if not a0.autoFarm then
local h=l0.Character and l0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
n0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
ca = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
Je(a0.autoFarm)
end
local function Jf()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function B0(g1,x,y,w,h)
local f=Instance.new("Frame",g1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];G0(f,7)
if w>100 and h>28 then a0.rim(f,0.75) end
return f
end
local function o0(g1,x,y,w,h,B1,H0,n3)
local l=Instance.new("TextLabel",g1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=n3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=B1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=H0
return l
end
local j0=B0(Q2,253,231,237,32)
o0(j0,8,0,82,32,12,"Auto Quest")
local z2=W0(j0,u(139,3),u(94,26),"Danh sách ›")
z2.TextSize=12;z2.BackgroundColor3=e0[3];G0(z2,5)
local z3=B0(Q2,510,-65,338,335)
a0.shade(z3,4,1,90)
a0.rim(z3,0.42)
z3.Visible=false
local Q0=o0(z3,14,4,275,32,15,"Danh sách quest")
local f3=W0(z3,u(302,6),u(28,26),"×")
f3.TextSize=18;G0(f3,5)
local function Mc(on)
z3.Visible=on
z2.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
z2.Activated:Connect(function() Mc(not z3.Visible) end)
f3.Activated:Connect(function() Mc(false) end)
local p1=o0(z3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local t4=Instance.new("ScrollingFrame",z3)
t4.Position=u(10,40);t4.Size=u(318,263);t4.BackgroundTransparency=1
t4.BorderSizePixel=0;t4.ScrollBarThickness=4;t4.CanvasSize=u(0,0)
local w1=B0(Q2,253,99,237,127)
y0.Parent=w1
y0.Position=u(4,2);y0.Size=u(229,19)
y0.TextSize=11;y0.TextTruncate=Enum.TextTruncate.AtEnd
y0.BackgroundTransparency=1
local M0=B0(w1,124,25,1,96);M0.BackgroundColor3=e0[5]
local Kf=e0[6]
local da=c(255,208,83)
local Lf=B0(w1,126,22,108,103)
Lf.BackgroundColor3=e0[1]
local function t8(x,y,w,k0,Nc)
o0(w1,x,y,w,11,10,k0,Nc==da and da or (x>=126 and e0[6] or Kf))
return o0(w1,x,y+11,w,14,11,"—",Nc)
end
local D4=t8(7,24,114,"Field đã chọn")
local Mf=t8(7,51,114,"Field đang farm",e0[2])
local R0=t8(7,78,114,"Quest đang làm")
local U5=o0(w1,7,112,115,13,10,"P/s —  H/s —",e0[2])
U5.RichText=true
U5.BackgroundTransparency=0
U5.BackgroundColor3=e0[1]
U5.TextXAlignment=Enum.TextXAlignment.Center
G0(U5,4)
R0.Size=u(114,22);R0.TextWrapped=true;R0.TextYAlignment=Enum.TextYAlignment.Top
local c7={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
c7[i]=t8(131,24+(i-1)*25,104,k,i%2==0 and da or e0[2])
end
local y2,X0,t1,i3={},{},{},{}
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
local function u8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function ea(v0)
local s3={}
local function p4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=u8(x.Text)
if t~="" then table.insert(s3,t) end
end
end
p4(v0)
for _,x in ipairs(v0:GetDescendants()) do p4(x) end
return s3
end
local function q2() return pg:FindFirstChild("ScreenGui") end
local function d7(q)
return q.npc~=nil and table.find(V5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local v8,w8,fa
local x8,Z4={},{}
local function ga() fa=true end
local function Oc()
for _,K4 in ipairs(x8) do K4:Disconnect() end
table.clear(x8)
for _,K4 in pairs(Z4) do K4:Disconnect() end
table.clear(Z4)
end
local function N5(v)
ga()
if not Z4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
Z4[v]=v:GetPropertyChangedSignal("Text"):Connect(ga)
end
end
local function Nf(v)
ga()
if Z4[v] then Z4[v]:Disconnect();Z4[v]=nil end
end
C1.Destroying:Connect(Oc)
local function y8()
local m0=q2()
if w8 and v8 and m0 and v8:IsDescendantOf(m0) and not fa then return w8 end
local Pc=m0 and m0:FindFirstChild("Menus")
local ha=Pc and Pc:FindFirstChild("Quests",true)
local a5=ha and (ha:FindFirstChild("Content",true) or ha)
local E1={}
local Qc=a5~=v8
if Qc then
Oc()
v8=a5
w8=nil
if a5 then
x8[1]=a5.DescendantAdded:Connect(N5)
x8[2]=a5.DescendantRemoving:Connect(Nf)
end
end
if not a5 then return E1 end
local ia=a5:GetDescendants()
if Qc then for _,v in ipairs(ia) do N5(v) end end
local A3={}
for _,x1 in ipairs(ia) do
if x1.Name~="TitleBar" and not (x1.Name=="Title" and not x1.Parent:FindFirstChild("TitleBar") and x1.Parent.Name~="TitleBar") then continue end
local B0=x1.Parent
local c0=""
for _,s in ipairs(ea(x1)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or E1[c0] then continue end
local q={name=c0,tasks={}}
if x1:IsA("GuiObject") then
table.insert(A3,{y=x1.AbsolutePosition.Y,q=q})
end
for _,O0 in ipairs(V5) do if c0:find(O0,1,true) then q.npc=O0 end end
if not q.npc then
local ja=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local a1=ja and workspace:FindFirstChild("NPCs")
if a1 and a1:FindFirstChild(ja) then q.npc=ja end
end
local w1=a0.machineStats
local N0=w1 and type(w1.Quests)=="table" and w1.Quests.Active
if type(N0)=="table" then
for k0,T3 in pairs(N0) do
if type(T3)=="table" and (k0==c0 or T3.Name==c0 or T3.Title==c0) then
for _,O0 in ipairs(V5) do
if T3.NPC==O0 or T3.Giver==O0 then q.npc=O0 end
end
end
end
end
local X1,Rc=0,0
local ka={}
for _,x in ipairs(B0:GetDescendants()) do
if x==x1 or x:IsDescendantOf(x1) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=u8(x.Text):lower():gsub(",","")
if t=="" then continue end
local J0=x.Parent
if J0~=B0 and not ka[J0] then
local z8=table.concat(ea(J0)," "):lower():gsub(",","")
local _,n=z8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not z8:find("complete!",1,true)) or (n==0 and z8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=z8;ka[J0]=true
end
elseif ka[J0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local l2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(V5) do
if t:find(O0:lower(),1,true) then q.npc=O0;q.ready=true end
end
end
if a or l2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
X1+=1
if l2 then Rc+=1;continue end
local M0=t
if a and not t:find("%a") and x.Parent~=B0 then M0=table.concat(ea(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,M0)
end
end
q.ready=q.ready or (X1>0 and X1==Rc) or c0:lower():find("complete!",1,true)~=nil
E1[c0]=q
end
table.sort(A3,function(a,b)return a.y<b.y end)
if #A3>0 and (#A3==1 or A3[1].y<A3[#A3].y) then
local u4={}
for _,x in ipairs(ia) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=u8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#A3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if A3[m].y<=y then lo=m else hi=m-1 end
end
local q1=A3[lo]
if y<=q1.y or t==q1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(V5) do
if t:find(O0:lower(),1,true) and (not q1.q.npc or q1.q.npc==O0) then
q1.q.npc=O0;q1.q.handIn=true;q1.q.ready=true
end
end
end
local Sc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Sc or t:match("^%d+%s*/") or t=="complete!" then
u4[q1]=u4[q1] or {}
table.insert(u4[q1],{y=y,t=t,action=Sc})
end
end
for q1,y2 in pairs(u4) do
table.sort(y2,function(a,b)return a.y<b.y end)
local e7={}
local Tc,a7=0,0
local X1={}
for _,J0 in ipairs(y2) do
local t=J0.t
if not J0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local D0=24
local k6=""
for _,la in ipairs(y2) do
local d=math.abs(la.y-J0.y)
if not la.action and d<D0 then D0=d;k6=" "..la.t end
end
t=t..k6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Tc+=1;continue end
if not a then a7+=1 end
if a and not X1[t] then X1[t]=true;table.insert(e7,t) end
end
if q1.q.handIn then table.clear(q1.q.tasks);q1.q.ready=true
elseif #e7==0 and Tc>0 and a7==0 and #q1.q.tasks==0 then
q1.q.ready=true
elseif #e7>0 then
q1.q.ready=false
for _,M0 in ipairs(q1.q.tasks) do
if not X1[M0] and not M0:match("^%d+%s*/") and not M0:find("complete!",1,true) and not M0:match("^collect ") and not M0:match("^defeat ") then
table.insert(e7,M0)
end
end
q1.q.tasks=e7
end
end
end
w8,fa=E1,false
return E1
end
local function o8(sp)
local A8=sp:FindFirstChild("TimerGui",true)
local o0=A8 and A8:FindFirstChild("TimerLabel",true)
if A8 and A8.Enabled and o0 and o0.Visible then
local t=u8(o0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local w1=a0.machineStats
local J1=w1 and w1.MonsterTimes
local Z0=type(J1)=="table" and tonumber(J1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if Z0 and cd and Z0>1e9 then return math.max(0,math.ceil(Z0+cd.Value-workspace:GetServerTimeNow())) end
end
local ma,B8,na={},{},{}
local R1
local function oa(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local Of={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function Pf(j3)
local S4=false
local function Uc(A0)
return A0~=nil and (A0==l0 or A0==l0.Character or A0==l0.Name
or tonumber(A0)==l0.UserId or (typeof(A0)=="Instance" and l0.Character and A0:IsDescendantOf(l0.Character)))
end
for _,k0 in ipairs(Of) do
local T4=j3:FindFirstChild(k0)
if T4 and T4:IsA("ValueBase") then
if not Uc(T4.Value) then return false end
S4=true
end
local v=j3:GetAttribute(k0)
if v~=nil then
if not Uc(v) then return false end
S4=true
end
end
return S4
end
local function Qf(E0)
local b0=os.clock()
local pa={}
for c0,q in pairs(E0) do
if not X0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then pa[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local X2,B3={},{}
local function Vc(c0,f0,o2)
if not f0 or not o2 then return end
if o2==0 then
X2[c0]=X2[c0] or {};X2[c0][f0]=true
else B3[c0]=math.min(B3[c0] or math.huge,o2) end
end
local a1=workspace:FindFirstChild("MonsterSpawners")
local C8
for id,f0 in pairs(a3) do
local A1=oa(id)
local sp=a1 and a1:FindFirstChild(id)
local o2=sp and o8(sp)
if o2 and o2>0 then
ma[id]=b0+o2
B8[id]=nil
elseif ma[id] then
o2=math.max(0,math.ceil(ma[id]-b0))
end
if o2 and o2>0 then Vc(A1,f0,o2) end
if not pa[A1] then B8[id]=nil;continue end
if (o2 and o2>0) or B8[id] or (na[id] or 0)>b0 or (t1[f0] or 0)>b0 then continue end
if R1 and R1.id==id then
if b0-R1.start>75 then na[id]=b0+90 else C8=R1 end
elseif not C8 and b1[f0] then
C8={id=id,field=f0,start=b0}
end
end
R1=C8
if R1 then R1.quest=pa[oa(R1.id)] end
for _,j3 in ipairs(z4:GetChildren()) do
local s0=K7(j3)
if s0 and Pf(j3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if j3.Name:lower():find(c0,1,true) then
local f0=k5(s0)
Vc(c0,f0,0)
end
end
end
end
if R1 and X2[oa(R1.id)] then R1=nil end
return X2,B3
end
function a0.checkSpawn(h,r,f0)
if not a0.autoQuest or not R1 or R1.field~=f0 then return false end
local p=R1
local a1=workspace:FindFirstChild("MonsterSpawners")
local sp=a1 and a1:FindFirstChild(p.id)
local q0=b1[f0].pos
if sp then
local s0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if s0 then q0=s0.Position end
end
local Wc=q0-r.Position
local d=Vector3.new(Wc.X,0,Wc.Z).Magnitude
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
if sp then B8[p.id]=true else na[p.id]=os.clock()+90 end
R1=nil
end
end
return true
end
local Rf={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function Xc(t)
local f0
for f in pairs(b1) do
if t:find(f:lower(),1,true) and (not f0 or #f>#f0) then f0=f end
end
return f0
end
local function Sf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local f0=Xc(t)
if f0 then
local i,j=t:find(f0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local v3={}
for Tf in t:gmatch("%a+") do
local id=Rf[Tf]
if id then v3[tostring(id)]=true end
end
return f0 or N1[1] or "Sunflower Field",v3
end
local function Yc(E0,X2,B3,b0)
local f7={}
local qa,j1={},{}
local D8,t3={},nil
local sa=false
local k3,m1
local function ta(f0,t,ua)
if not f0 or not b1[f0] or (t1[f0] or 0)>b0 then return end
qa[f0]=(qa[f0] or 0)+ua
j1[f0]=j1[f0] or {}
table.insert(j1[f0],t)
if not D8[f0] or ua>D8[f0].weight then D8[f0]={name=t3,weight=ua} end
end
for c0,q in pairs(E0) do
if not X0[c0] then continue end
t3=c0
if q.ready and q.npc and (t1[q.npc] or 0)<=b0 then m1=m1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,A1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(A1,1,true) and not (A1=="rhino beetle" and t:find("rhino")) then continue end
for f0 in pairs(X2[A1] or {}) do ta(f0,t,3) end
if B3[A1] and (not k3 or B3[A1]<k3.time) then k3={name=A1,time=B3[A1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local f0,v3=Sf(t)
if f0 then
f7[f0]=f7[f0] or {}
for k in pairs(v3) do f7[f0][k]=true end
ta(f0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local f0=Xc(t)
if not f0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then f0="Rose Field"
elseif t:find("blue pollen") then f0="Pine Tree Forest"
elseif t:find("white pollen") then f0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then sa=c0 end
end
ta(f0,t,1)
end
end
end
local D0,V1=nil,0
for f0,n in pairs(qa) do
if n>V1 or (n==V1 and f0==a0.questField) then D0,V1=f0,n end
end
a0.questPetals=nil
if D0 and f7[D0] then
local v3=f7[D0]
local k0=D0
for i=1,11 do if v3[tostring(i)] then k0..=":"..i end end
a0.questPetals={field=D0,colors=v3,key=k0,mode=next(v3) and 3 or 1}
end
if D0 then table.sort(j1[D0]) elseif sa then return N1[1],"general",m1,k3,sa end
return D0,D0 and table.concat(j1[D0],"|"),m1,k3,D0 and D8[D0].name
end
local function Zc(E0)
for c0,q in pairs(E0) do
local g2=q.npc and i3[q.npc]
if not g2 or not d7(q) then continue end
if os.clock()>g2.expires then i3[q.npc]=nil;continue end
if (not E0[g2.old] and not g2.before[c0]) or (c0==g2.old and g2.removed and not q.ready) then
X0[g2.old]=nil;X0[c0]=true;i3[q.npc]=nil
end
end
end
local function Uf(E0)
for _,O0 in ipairs(V5) do
local ad=O0..":"
local g7
for c0,q in pairs(E0) do
if q.npc==O0 and d7(q) then
if g7 then g7=nil;break end
g7=c0
end
end
if g7 then
local j2={}
for c0,on in pairs(X0) do
if on and not E0[c0] and c0:sub(1,#ad)==ad then table.insert(j2,c0) end
end
if #j2>0 then
for _,c0 in ipairs(j2) do X0[c0]=nil end
X0[g7]=true
i3[O0]=nil
end
end
end
end
local y3,m1,x0,w3={},nil,nil,0
local h7,va,bd
local function M3()
if a0.talking then return end
local E0=y8()
y3=E0
a0.plannedQuest=nil
a0.questPetals=nil
Zc(E0)
Uf(E0)
local h1=0
for c0 in pairs(E0) do if X0[c0] then h1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and z3.Visible and os.clock()>=(a0.resumeUI or 0) then
if bd~=E0 or not h7 then
bd=E0
local r4={}
for c0 in pairs(E0) do table.insert(r4,c0) end
table.sort(r4,function(a,b)
if (X0[a]==true)~=(X0[b]==true) then return X0[a]==true end
return a<b
end)
local k0=tostring(h1).."|"..table.concat(r4,"\n")
if h7~=k0 then
for c0,b in pairs(y2) do if not E0[c0] then b:Destroy();y2[c0]=nil end end
for i,c0 in ipairs(r4) do
local b=y2[c0]
if not b then
b=W0(t4,u(0,0),u(310,34),"")
y2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;G0(b,5)
b.Activated:Connect(function()
X0[c0]=not X0[c0] or nil
h7=nil
if not X0[c0] and y3[c0] and d7(y3[c0]) then i3[y3[c0].npc]=nil end
a0.questField=nil;m1=nil;x0=nil;table.clear(t1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=X0[c0] and e0[3] or e0[4]
b.Text=(X0[c0] and "  ✓  " or "  ○  ")..c0
end
Q0.Text="Danh sách quest  ·  "..h1.."/"..#r4
t4.CanvasSize=u(0,#r4*38)
h7=k0
end
end
end
if not a0.autoQuest or not a0.autoFarm or h1==0 then
m1=nil;a0.questField=nil;x0=nil
n0(p1,not next(E0) and "Mở Quests trong game để đồng bộ" or h1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if U2 or e2 or a0.talking then
if U2 or e2 then p1.Text="Đợi nộp phấn và Balloon" end
w3=os.clock();return
end
if va and va(E0) then return end
for c0,q in pairs(E0) do
if X0[c0] and q.ready and q.npc and (t1[q.npc] or 0)<=os.clock() then
if not m1 then y1+=1;z0.stopPatrol() end
m1=q;a0.questField=nil;x0=nil
n0(p1,"Chờ tới NPC • "..q.npc)
return
end
end
local X2,B3=Qf(E0)
if R1 then
a0.questField=R1.field;m1=nil;x0=nil
a0.plannedQuest=R1.quest
n0(p1,"Dò • "..R1.id)
return
end
local b0=os.clock()
local f0,i7,O0,k3,dd=Yc(E0,X2,B3,b0)
if f0 and (i7~=x0 or f0~=a0.questField) then x0=i7;w3=b0 end
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
if f0 and (not m0 or not b1[f0] or not Z1(m0.Position,b1[f0])) then w3=b0 end
if f0 and i7~="general" and b0-w3>90 then
t1[f0]=b0+120
f0,i7,O0,k3,dd=Yc(E0,X2,B3,b0)
x0=i7;w3=b0
end
a0.questField=f0;m1=O0
a0.plannedQuest=f0 and dd or nil
local ed=N1[1] or "Chọn field dự phòng"
n0(p1,O0 and ("Trả • "..O0.npc) or (f0 and ("Quest → "..f0) or ("Dự phòng • "..ed)))
if k3 and not O0 and not f0 then p1.Text=string.format("%s %d:%02d · %s",k3.name,math.floor(k3.time/60),k3.time%60,f0 or ed) end
end
local v=Vector3.new
local wa={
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
local function Vf(W1,p)
local d1,v1=1,math.huge
for i=2,#W1 do
local a=W1[i-1]
local d=W1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local fd=p-(a+d*t)
local V1=fd.Magnitude+math.abs(fd.Y)
if V1<v1 then v1=V1;d1=i end
end
return d1,v1
end
local function Wf(h,r,q0,i0)
local Xf=os.clock()+6
local gd=0
local hd=-math.huge
while not i0() and os.clock()<Xf do
local p=r.Position
if math.abs(p.X-q0.X)>6 then return false end
local A2=h.FloorMaterial~=Enum.Material.Air
if p.Y>=q0.Y-1 and math.abs(p.Z-q0.Z)<4 then return true end
h:MoveTo(q0)
if A2 and p.Y<q0.Y-1 and os.clock()>gd and p.Y>hd+1 then
hd=p.Y;gd=os.clock()+0.5;h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end
local function jd(q,h,r,i0,E1)
local W1=wa[q.npc]
if not W1 then return true end
local d1,w2=Vf(W1,r.Position)
if not E1 and (w2>13 or d1==2 and (r.Position-W1[1]).Magnitude<14) then
n0(y0,"Đến cửa • "..q.npc)
if not H1(h,r,W1[1],i0,3,false) then return false end
d1=2
elseif E1 then
if w2>24 then return false end
if (r.Position-W1[#W1]).Magnitude<21 then d1=#W1 else d1-=1 end
end
local Yf=E1 and -1 or 1
for i=d1,E1 and 1 or #W1,Yf do
if i0() then return false end
n0(y0,(E1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#W1)
local q0=W1[i]
local ok=false
for G5=1,2 do
if i0() then return false end
if not E1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=Wf(h,r,q0,i0)
else
ok=H1(h,r,q0,i0,2.5,true,true)
end
if ok then break end
if not i0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function N0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and X0[q.name] and not e2 and not U2
end
local function Zf(h,r,C0,i0)
if (r.Position-C0.Position).Magnitude<7 then return true end
if g0.air and r.Position.Y<95 then a0.airTravel(h,r,C0.Position,"Polar Bear",i0) end
if i0() then return false end
if r.Position.Y<60 then
if not H1(h,r,WP.cong_15,i0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if i0() or not H1(h,r,p,i0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not H1(h,r,WP.chan_doc_mountain,i0,4,false) then return false end
if not H1(h,r,WP.giua_doc_mountain,i0,3,true,true) then return false end
end
if r.Position.Z< -162 and not H1(h,r,WP.giua_doc_mountain_2,i0,3,false,true) then return false end
if r.Position.Z< -130 and not H1(h,r,WP.giua_doc_mountain_3,i0,3,false,true) then return false end
if r.Position.Z< -100 and not H1(h,r,WP.giua_doc_mountain_4,i0,3,false,true) then return false end
return H1(h,r,C0.Position,i0,3,false,true)
end
local function xa(S1,O0)
if not S1 or not S1:IsA("GuiObject") or not S1.Visible then return end
local f2,l3,o1
local u4={}
for _,v in ipairs(S1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local v0=v
while v0 and v0~=S1 and (not v0:IsA("GuiObject") or v0.Visible) do v0=v0.Parent end
if v0~=S1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==O0:lower():gsub("^gifted ","") then l3=true end
if t:lower():find("click to continue",1,true) then
f2=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then o1=true end
table.insert(u4,t)
end
end
if #u4==0 and not f2 then return end
local i2=S1:FindFirstChild("ButtonOverlay") or S1:FindFirstChild("ButtonOverlay",true)
if i2 and (not i2:IsA("GuiButton") or not i2.Visible) then i2=nil end
return S1,l3 and not o1 and (f2 or i2),table.concat(u4,"\n"),l3,i2
end
local j7,W5=nil,0
local function E8(m0,O0)
if not m0 then return end
local F8=m0:FindFirstChild("NPC")
local d,p,M0,m,o=xa(F8,O0)
if m and p then return d,p,M0,m,o end
if j7 and j7.Parent then
local v0=j7
while v0 and v0:IsA("GuiObject") and v0.Visible do
local O1,U0,U3,ok,i2=xa(v0,O0)
if ok and U0 then return O1,U0,U3,ok,i2 end
v0=v0.Parent
end
end
if (F8 and F8:IsA("GuiObject") and not F8.Visible and not a0.talking) or not m0.GetDescendants or os.clock()<W5 then return d,p,M0,m,o end
W5=os.clock()+1.2
for _,v in ipairs(m0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local v0=v.Parent
local A5=true
while v0 and v0~=pg do
if (v0:IsA("GuiObject") and not v0.Visible) or (v0:IsA("ScreenGui") and not v0.Enabled) then A5=false;break end
v0=v0.Parent
end
if not A5 then continue end
v0=v.Parent
while v0 and v0:IsA("GuiObject") do
local O1,U0,U3,ok,i2=xa(v0,O0)
if ok then
j7=v0
return O1,U0,U3,ok,i2
end
v0=v0.Parent
end
j7=v.Parent
d=d or v.Parent
end
return d,p,M0,m,o
end
local function ag(S1,f2,i2,G5,O0,P1)
if not B2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local kd=game:GetService("GuiService"):GetGuiInset()
dx,dy=kd.X or 0,kd.Y or 0
end)
local function ya(x,y)
for _,X5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if X5==S1 or X5:IsDescendantOf(S1) then return true end
if X5.Active or X5:IsA("GuiButton") or X5:IsA("TextBox") then
return false,"Vướng "..X5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function ld(G1)
if not G1 or G1.AbsoluteSize.X<1 or G1.AbsoluteSize.Y<1 then return end
local p=G1.AbsolutePosition+G1.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,b5=ya(x,y)
if ok then
if G5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and b5=="Chưa khớp tọa độ" then
local cg,za=ya(x+dx,y+dy)
if cg then return x+dx,y+dy,x+dx,y+dy end
b5=za
end
return nil,b5
end
local d1=(G5~=1 and i2) or f2
local x,y,mx,my=ld(d1)
if not x and i2 and i2~=f2 then
local ax,ay,bx,by=ld(d1==f2 and i2 or f2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() B2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or x2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,za=ya(x,y)
if not ok then return false,za end
local X2,L1,R0,l3=E8(q2(),O0)
if R0~=P1 or X2~=S1 or not l3 or not L1 then return false,"UI đã đổi" end
B2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
B2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function md(q,h,r)
local R5,_,_,l3=E8(q2(),q.npc)
local k7=R5 and l3
local a1=workspace:FindFirstChild("NPCs")
local O0=a1 and a1:FindFirstChild(q.npc)
local C0=O0 and O0:FindFirstChild("Platform")
if C0 and not C0:IsA("BasePart") then C0=nil end
if not k7 and not C0 then p1.Text="Thiếu bệ • "..q.npc;return end
local E3=os.clock()+120
local g3=k7
local c5
local function i0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not X0[q.name]
or not r.Parent or l0.Character~=r.Parent or h.Health<=0 then return true end
if g3 then return false end
return not N0(q) or (not k7 and not C0.Parent) or os.clock()>E3
end
local function r0(U3)
n0(p1,U3)
n0(y0,U3)
end
r0("Đến bệ • "..q.npc)
if k7 then
r0("Tiếp tục thoại • "..q.npc)
elseif R5 then
n0(p1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not Zf(h,r,C0,i0) then return end
elseif wa[q.npc] then
if (r.Position-C0.Position).Magnitude>=7 then
if not jd(q,h,r,i0,false) or i0() then return end
if not H1(h,r,C0.Position,i0,3,true,true) then return end
end
elseif not C9(h,r,{},C0.Position,"Trả quest • "..q.npc,i0) then return end
if i0() then return end
if not k7 then r0("Kiểm tra E • "..q.npc) end
E3=os.clock()+40
local d5=d7(q)
local S3={}
for c0 in pairs(y8()) do S3[c0]=true end
local V3,Aa,nd=0,0,false
local Ba=false
local Ca,G8,e5=nil,0,0
while not i0() do
task.wait(0.35)
if i0() then return end
if x2:GetFocusedTextBox() then r0("Đang nhập chữ");continue end
local m0=q2()
if not m0 then c5=nil;r0("Chờ ScreenGui");continue end
local L1=m0:FindFirstChild("ActivateButton")
local r1=L1 and L1:FindFirstChild("TextBox",true)
local S1,f2,P1,l3,i2=E8(m0,q.npc)
if g3 and not S1 then
local O1=m0:FindFirstChild("NPC")
if O1 and O1:IsA("GuiObject") and O1.Visible then
c5=nil
r0("Chờ câu tiếp • "..q.npc)
continue
end
c5=c5 or os.clock()
if os.clock()-c5<3 then
r0("Xác nhận đóng • "..q.npc)
continue
end
g3=false
if i0() then return end
end
if S1 then
g3=true
c5=nil
E3=os.clock()+40
if not l3 then
r0("Chờ đóng hội thoại khác")
continue
end
if V3==0 then
V3=1
if d5 then i3[q.npc]={old=q.name,before=S3,expires=os.clock()+120} end
end
if d5 and i3[q.npc] then i3[q.npc].expires=os.clock()+120 end
Aa=os.clock()+1
if P1~=Ca then
r0("Đọc thoại • "..q.npc)
Ca,G8,e5=P1,os.clock()+0.2,0
continue
end
if not f2 then r0("Chờ nút • "..q.npc);continue end
if e5>=3 then
r0("Thử lại thoại • "..q.npc)
if os.clock()<G8+2 then continue end
e5=0
end
if os.clock()>=G8 then
local ok,od,b5=pcall(ag,S1,f2,i2,e5,q.npc,P1)
if ok and od then
e5+=1
r0("Click "..e5.." • "..q.npc)
elseif not ok then
r0("Lỗi click • "..q.npc)
warn("BeeField NPC click",od)
e5+=1
else
r0(b5.." • "..q.npc)
end
G8=os.clock()+1.5
end
elseif not C0 or not C0.Parent or (r.Position-C0.Position).Magnitude>=8 then
return
elseif os.clock()>Aa then
Ca=nil
local E0=y8()
if V3>0 then
if not d5 and not E0[q.name] then return end
if d5 then
local g2=i3[q.npc]
if not E0[q.name] and g2 then g2.removed=true end
for c0,Da in pairs(E0) do
if Da.npc==q.npc and d7(Da) and ((not S3[c0] and not E0[q.name]) or
(c0==q.name and g2 and g2.removed and not Da.ready)) then
r0("Đã nhận • "..q.npc)
return
end
end
if Ba then
r0("Chờ quest mới • "..q.npc)
continue
end
if not E0[q.name] then
r0("Nhận tiếp • "..q.npc)
end
end
if E0[q.name] or not d5 then
r0("Chưa thấy thoại • "..q.npc)
if V3>=2 or nd or not E0[q.name] or not E0[q.name].ready then continue end
if not r1 or not L1.Visible or not r1.Text:lower():find("talk") then continue end
nd=true;V3=0
end
end
if not L1 or not L1.Visible then r0("Chờ nút E • "..q.npc);continue end
local H0=r1 and r1.Text:lower() or ""
if not H0:find(q.npc:lower(),1,true) and L1.GetDescendants then
for _,v in ipairs(L1:GetDescendants()) do
if v:IsA("TextLabel") or v:IsA("TextButton") then
local A0=v.ContentText:lower()
if v.Visible and A0:find(q.npc:lower(),1,true) then H0=A0;break end
end
end
end
if not H0:find(q.npc:lower(),1,true) then r0("Chưa đúng E • "..q.npc);continue end
if not H0:find("talk") or H0:find("buy") or H0:find("cost") then return end
if V3>=2 then r0("Chờ quest mới • "..q.npc);continue end
if V3==0 then
if not E0[q.name] or not E0[q.name].ready then return end
if d5 then i3[q.npc]={old=q.name,before=S3,expires=os.clock()+120} end
end
Ba=V3>0 and d5
r0((Ba and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
g3=true;c5=nil
I5();V3+=1;Aa=os.clock()+2
end
end
end
local l7={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=m1
local f5=a0.retryQuest
if f5 then
if not N0(f5) or not y3[f5.name] or not y3[f5.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(t1[f5.npc] or 0) then
n0(p1,"Thử lại • "..f5.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or f5
end
end
if not q or not N0(q) then return false end
m1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,W2=pcall(md,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and X0[q.name]
and r.Parent and l0.Character==r.Parent and h.Health>0 do
local m0=q2()
local O1=m0 and m0:FindFirstChild("NPC")
if not O1 or not O1:IsA("GuiObject") or not O1.Visible then break end
n0(p1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,W2=pcall(md,q,h,r)
end
local Ea=false
local dg,m7=pcall(y8)
if dg then
local g2=i3[q.npc]
Ea=(not m7[q.name] and (next(m7)~=nil or (g2 and g2.removed))) or
(g2 and g2.removed and m7[q.name] and not m7[q.name].ready)
end
if Ea and wa[q.npc] and N0(q) and l0.Character==r.Parent and h.Health>0 then
local E3=os.clock()+45
local function eg()
return not N0(q) or not r.Parent or l0.Character~=r.Parent or h.Health<=0 or os.clock()>E3
end
local fg,l2=pcall(jd,q,h,r,eg,true)
if not fg or not l2 then p1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if Ea then
l7[q.name]=nil
t1[q.npc]=nil
Zc(m7)
pcall(M3)
elseif N0(q) then
l7[q.name]=(l7[q.name] or 0)+1
if l7[q.name]>=3 then
l7[q.name]=nil
t1[q.npc]=os.clock()+30
n0(p1,"Chưa trả được • "..q.npc)
else
t1[q.npc]=os.clock()+4
a0.retryQuest=q
n0(p1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",W2) end
return true
end
va=function(E0)
if a0.talking then return true end
local m0=q2()
for c0,q in pairs(E0) do
if not X0[c0] or not q.ready or not q.npc then continue end
local S1,_,_,l3=E8(m0,q.npc)
if not S1 or not l3 then continue end
local V0=l0.Character
local h=V0 and V0:FindFirstChildOfClass("Humanoid")
local r=V0 and V0:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
y1+=1
z0.stopPatrol()
m1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,I3=b3(j0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then s8() end
if not on then a0.questPetals=nil;a0.questField=nil;m1=nil;x0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) h7=nil;I3(on) end
task.spawn(function()
local M2=a0.formatAmount
local function pd(H0)
local j8,gg=H0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local A0=tonumber(j8)
if A0 then return A0*(({k=1e3,m=1e6,b=1e9,t=1e12})[gg] or 1) end
end
local v4,W5={},0
local n7,o7,n2=nil,{},{}
local function Fa()
for _,v in ipairs(n2) do v:Disconnect() end
table.clear(n2);o7={};table.clear(v4);n7=nil
end
C1.Destroying:Connect(Fa)
local function qd(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then o7[v]=true end
end
local function hg(m0,b0)
if not m0 then if n7 then Fa() end;return end
if not m0.Enabled then return end
if m0~=n7 then
Fa()
n7=m0;W5=0
n2[1]=m0.DescendantAdded:Connect(qd)
n2[2]=m0.DescendantRemoving:Connect(function(v) o7[v]=nil end)
for _,v in ipairs(m0:GetDescendants()) do qd(v) end
end
if (not v4[1] or not v4[2]) and b0>=W5 then
W5=b0+1
local rd=m0.AbsoluteSize.X/2
for v in pairs(o7) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-rd)>370 then continue end
if pd(v.ContentText) then
local z1=d0.X+v.AbsoluteSize.X/2<rd and 2 or 1
v4[z1]=v
end
end
end
local function T5(i)
local v=v4[i]
if not v or not v:IsDescendantOf(m0) then v4[i]=nil;if not n2[1] then n7=nil end;return nil end
local v0=v
while v0 and v0~=m0 do
if v0:IsA("GuiObject") and not v0.Visible then return 0 end
v0=v0.Parent
end
return pd(v.ContentText) or 0
end
if a0.eco and v4[1] and v4[2] and n2[1] then
for _,c in ipairs(n2) do c:Disconnect() end
table.clear(n2)
o7={}
end
return T5(1),T5(2)
end
local at=os.clock()
local Y5,Z5
local sd,td,Ga,Ha=0,0,0,0
local ud
while a0.scriptEnabled do
local b0=os.clock()
local vd=a0.autoFarm and not U2 and not a0.usingStation
local G1=vd and not e2 and not a0.talking and a0.field()
local V0=G1 and l0.Character
local m0=V0 and V0:FindFirstChild("HumanoidRootPart")
local K0=m0 and V0:FindFirstChildOfClass("Humanoid")
local f0=K0 and K0.Health>0 and Z1(m0.Position,b1[G1]) and G1
if f0 and f0==ud then
local S5=b0-at
if Y5 then sd+=Y5*S5; Ga+=S5 end
if Z5 then td+=Z5*S5; Ha+=S5 end
end
ud=f0
at=b0
if a0.updateStats then a0.updateStats() end
Y5,Z5=hg(q2(),b0)
if Y5 then a0.peakPollen=math.max(a0.peakPollen or 0,Y5) end
if Z5 then a0.peakHoney=math.max(a0.peakHoney or 0,Z5) end
if not a0.minimized and a0.activeTab=="farm" then
local p7
if vd and a0.autoQuest then
if a0.talking then p7=a0.dialogQuest
elseif not e2 and a0.questField and not m1 then p7=a0.plannedQuest end
end
n0(D4,N1[1] or "Chưa chọn")
n0(Mf,f0 or "Không farm")
n0(R0,p7 and X0[p7] and p7 or "Không làm")
n0(U5,'P/s '..M2(Y5)..'  <font color="#FFD053">H/s '..M2(Z5)..'</font>')
n0(c7[1],M2(Ga>0 and sd/Ga))
n0(c7[2],M2(Ha>0 and td/Ha))
n0(c7[3],M2(a0.peakPollen));n0(c7[4],M2(a0.peakHoney))
end
task.wait(a0.eco==3 and 0.75 or a0.eco==2 and 0.5 or 0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(X0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,W2=pcall(M3)
if not ok then
a0.questField=nil;m1=nil;p1.Text="Chưa đọc được quest"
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
local V0=l0.Character
local h=V0 and V0:FindFirstChildOfClass("Humanoid")
local r=V0 and V0:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if g0.standalone and (g0.red or g0.mobs) and not U2 then
local c=l0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not x2:GetFocusedTextBox() then
local _,f=k5(r)
if not z0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local V0 = l0.Character
if not V0 then continue end
local u0 = V0:FindFirstChild("HumanoidRootPart")
local K0 = V0:FindFirstChild("Humanoid")
if not u0 or not K0 or K0.Health <= 0 then continue end
if a0.talking then continue end
if not ca then
ca = true
gc(K0, u0)
end
if e2 then
if U2 then continue end
U2 = true
local ig=b1[a0.field()]
local U1=y1
task.spawn(function()
local ok, W2 = pcall(function()
local c2 = l0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local C3 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not C3 or C3.Health <= 0 then return end
local T7,h4,jg=a0.bagTrip(h2,C3,ig)
local function wd()
return U1~=y1 or not a0.autoFarm or not a0.scriptEnabled or l0.Character~=c2 or not h2.Parent or C3.Health<=0
end
if not h4(wd) then return end
local H2 = l0:FindFirstChild("SpawnPos")
if not H2 or (H2.Value.Position - E6).Magnitude < 1 then
gc(C3, h2)
H2 = l0:FindFirstChild("SpawnPos")
if not H2 or (H2.Value.Position - E6).Magnitude < 1 then
n0(y0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local F0 = H2.Value.Position
local function a6()
return wd() or T7() or (not e2 and not g0.balloon)
end
if a6() then return end
local function kg()
local c = l0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - F0).Magnitude <= 50 then return {} end
local xd = eb(h) or (#N1 > 0 and a0.field() or nil)
return xd and Pe(xd, h.Position) or {}
end
a0.airTravel(C3,h2,F0,"Hive",a6)
if a6() then return end
if not C9(C3,h2,kg(),F0,"🍯 Full → về hive",a6) then return end
if a6() or (h2.Position-F0).Magnitude>8 then return end
jg()
C3:MoveTo(h2.Position)
local lg=8
local mg  = 8
local og = 6
local qg     = 3
local yd = A4.Value
local H8 = 0
local zd  = mg
local Ia    = 0
n0(y0,"Đang nộp phấn...")
task.wait(0.25)
if a6() then return end
if W9()~="running" then I5() end
local q7,e1
local Ad=os.clock()
while task.wait(0.25) do
if U1~=y1 or not a0.scriptEnabled or not a0.autoFarm or l0.Character~=c2
or not h2.Parent or C3.Health<=0 then return end
if (h2.Position-F0).Magnitude>lg+2 then
q7=nil
C3:MoveTo(F0)
n0(y0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local X4=A4.Value
local T2
if g0.balloon then T2=Cc(F0) end
local l2
l2,q7=Cf(X4,g0.balloon,T2,b0,q7)
if l2 then
e2=false
n0(y0,"Đã nộp xong • Quay lại ruộng")
break
end
local j1=X4<yd or (T2 and e1 and T2<e1)
yd,e1=X4,T2
if j1 then
H8=0; Ia=0; zd=og
else
H8+=0.25
end
local o0="Phấn "..math.floor(X4)
if g0.balloon then
o0..="  •  Balloon "..(T2 and tostring(T2) or "chưa đọc được")
if q7 then o0..="  •  Xác nhận hết" end
end
n0(y0,o0)
if not q7 and H8>=zd and b0-Ad>=8 then
local f2=W9()
if f2=="start" or (X4>0 and f2==nil and Ia<qg) then
I5(); Ad=b0; Ia+=1; H8=0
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
if a0.field() ~= jc then
jc = a0.field();W7=true;a0.middleRoot=nil
z0.reset()
table.clear(w5)
table.clear(F4)
end
local I0, i1 = fc()
if not Z1(u0.Position,i1) then I0=nil end
if I0 then a0.middleRoot=nil end
if I0 and a0.checkSpawn(K0,u0,I0) then continue end
if not I0 then
local Y2, Ja = fc()
if not Y2 then
n0(y0,"Không tìm thấy field")
continue
end
if Z1(u0.Position, Ja) then continue end
local F6   = Ja.pos
local S2 = function() return not a0.autoFarm or e2 or a0.field()~=Y2 end
if Y2~="Pepper Patch" or a0.middleRoot~=u0 or a0.middleTrip~=y1 then
a0.airTravel(K0,u0,F6,Y2,S2)
end
if S2() or not u0.Parent or K0.Health<=0 then continue end
if Z1(u0.Position,Ja) then z0.reset();continue end
if a0.route35(K0,u0,Y2,F6,S2) or S2() then continue end
if (Y2=="Pepper Patch" or Y2=="Coconut Field") and (u0.Position.Y<66 or u0.Position.Z<423 or a0.middleRoot==u0) then task.wait(0.35);continue end
local S0      = nil
local Ka = eb(u0)
if Ka and Ka ~= Y2 then
S0 = Ne(Ka, Y2, u0.Position)
end
if not S0 then
S0 = Oe(Y2, u0.Position)
end
C9(K0, u0, S0, F6,
"→ Đến field: " .. Y2, S2,Y2=="Stump Field")
continue
end
if z0.step(K0,u0,i1) then z0.stopPatrol(); continue end
df(K0, u0, i1, I0)
if not a0.autoFarm or e2 or a0.field()~=I0 or not u0.Parent or K0.Health<=0 then z0.stopPatrol();continue end
local G1, c0, La = i8(u0, i1, nil)
if not G1 then
n0(y0,"[" .. I0 .. "] Đang di chuyển trong ruộng")
z0.patrol(K0,u0,i1)
continue
end
z0.stopPatrol()
local U1=y1
local Bd,Ma,I4=os.clock()+0.05,0,0
local e1,D0,j1,Cd,Dd
local function N4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local F3=math.clamp(K0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local q0=Vector3.new(q.X+dx*F3,d0.Y,q.Z+dz*F3)
if not Z1(q0,i1) or not z0.safe(d0,q0) then q0=q end
K0:MoveTo(q0)
Cd,Dd=q,b0
end
local function I8(t,n,Y1)
G1,c0,La=t,n,Y1
I4=os.clock()
Ma=I4+0.1
e1,D0,j1=u0.Position,math.huge,I4
N4(e1,t.Position,I4)
n0(y0,"["..I0.."] "..n..(Y1 and " ?" or ""))
end
I8(G1,c0,La)
while a0.scriptEnabled do
Z2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or y1~=U1 or e2
or a0.field()~=I0 or not u0.Parent or K0.Health<=0 or l0.Character~=V0 then break end
if a0.stationDue(u0) then break end
local b0=os.clock()
local d0=u0.Position
if not Z1(d0,i1) then break end
local J8=not k4.allowed(G1,b0)
local l4,K8=false,false
if not J8 then
local q=G1.Position
local dx,dz=d0.X-e1.X,d0.Z-e1.Z
local F5=dx*dx+dz*dz
local u=1
if F5>0.0001 and F5<400 then
u=math.clamp(((q.X-e1.X)*dx+(q.Z-e1.Z)*dz)/F5,0,1)
end
local x,z=e1.X+u*dx-q.X,e1.Z+u*dz-q.Z
local y=e1.Y+u*(d0.Y-e1.Y)-q.Y
local F1=x*x+z*z
l4=F1+y*y<16 or (F1<2.25 and math.abs(y)<5)
K8=not Z1(q,i1) or not z0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<D0-0.4 then D0,j1=d,b0 end
if not l4 and not K8 and b0-Dd>=0.14 and
((Cd-q).Magnitude>1.5 or b0-j1>=0.14) then N4(d0,q,b0) end
end
e1=d0
local Ed=b0-I4>Ke or b0-j1>0.38
local L8=J8 or l4 or K8 or Ed
if J8 or l4 then
if l4 then k4.mark(G1,true) end
z0.tokenTurn()
end
if Ed and not (J8 or l4 or K8) then k4.mark(G1,false) end
local r7
if L8 or b0>=Bd then
Bd=b0+0.05
if z0.step(K0,u0,i1,L8 and G1 or nil) then break end
r7=z0.preferred
end
if not L8 and r7 and r7[1]~=G1 then
I8(r7[1],r7[2],true)
elseif L8 then
local t,n,p=i8(u0,i1,G1)
if not t then
n0(y0,"["..I0.."] Đang di chuyển trong ruộng")
z0.patrol(K0,u0,i1)
break
end
I8(t,n,p)
elseif not La and b0>=Ma then
Ma=b0+0.1
local t,n,p=i8(u0,i1,G1)
if t and p then I8(t,n,p) end
end
end
end
end)
c4.MouseButton1Click:Connect(s8)
a0.connect(x2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or x2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then s8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local P1=a0.statsPage
local u=UDim2.fromOffset
local M8=Color3.fromRGB(255,208,83)
local N8=Color3.fromRGB(110,215,137)
local rg=Color3.fromRGB(255,93,69)
local function r1(x,y,w,h,c)
local b=Instance.new("Frame",P1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function o3(x,y,w,t,c,sg)
local b=m6(P1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=sg and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local w4={}
for i,x in ipairs({9,254}) do
local B0=r1(x,7,237,62)
G0(B0,6)
a0.shade(B0,4,7,70)
a0.rim(B0,0.7)
local c1=o3(x+8,29,32,i==1 and "🍯" or "🕒",e0[2])
c1.TextSize=23
for j,o0 in ipairs(i==1 and {"Honey 60 phút","Trung bình / giờ","Balloon trung bình"} or {"Honey hiện có","Honey cả phiên","Thời gian chạy"}) do
local y=12+17*(j-1)
o3(x+42,y,110,o0)
w4[#w4+1]=o3(x+150,y,79,"—",(j==3 and e0[2] or M8),true)
end
end
local O8,Na={},{}
for i,y in ipairs({76,170}) do
local bg=r1(9,y,482,89,e0[1])
G0(bg,6)
o3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and M8 or N8)
Na[i]=o3(245,y+2,237,"",nil,true)
for k=0,2 do
local M0=r1(18,y+21+24*k,464,1,e0[5])
M0.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
o3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
O8[i]={}
end
local b6=1
function a0.resizePlots()
b6=1+(a0.eco or 0)
local u3=120/b6
for i=1,2 do
local J0=O8[i]
for j=#J0,u3+1,-1 do
J0[j].b:Destroy()
J0[j]=nil
end
for j=1,#J0 do
local x1=J0[j]
local x=math.floor((j-1)*464/u3)
x1.b.Position=u(18+x,145+(i-1)*94)
x1.w=math.floor(j*464/u3)-x
x1.h=nil
end
end
end
local function J7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local M2=a0.formatAmount
local P8={}
for i=1,120 do P8[i]={id=-1} end
local Y0=os.clock()
local Z0,Fd,Gd=Y0,0,Y0
local g5=B7:FindFirstChild("Honey")
local e1=g5 and g5.Value
local Oa,Hd,h1=0,0,0
local J1,Id,d1,B1,Pa={},{},1,0,0
local function tg(id)
local s7=0
for _,b in ipairs(P8) do
if b.id>=0 and b.id>id-120 then s7=math.max(s7,b.gain/b.time) end
end
n0(Na[1],"Đỉnh  "..M2(s7).."/s")
n0(Na[2],"100%")
local u3=120/b6
for j=1,u3 do
local H5,Jd,Sa=0,0,0
for k=1,b6 do
local n=id-120+(j-1)*b6+k
local b=P8[n%120+1]
if n>=0 and b.id==n then
H5=math.max(H5,b.gain/b.time)
Jd+=b.fill
Sa+=b.time
end
end
for i=1,2 do
local r=i==1 and (s7>0 and H5/s7 or 0) or (Sa>0 and Jd/Sa or 0)
local x1=O8[i][j]
if not x1 then
local x=math.floor((j-1)*464/u3)
local w=math.floor(j*464/u3)-x
local s0=r1(18+x,145+(i-1)*94,w,0,N8)
s0.AnchorPoint=Vector2.new(0,1)
x1={b=s0,w=w}
O8[i][j]=x1
end
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if x1.h~=h then
x1.b.Size=u(x1.w,h)
x1.h=h
x1.b.BackgroundColor3=i==1 and (r>=0.7 and M8 or N8) or (r>=0.85 and rg or r>=0.55 and M8 or N8)
end
end
end
end
function a0.updateStats(C4)
local b0=os.clock()
local dt=b0-Z0
if dt<1 and not C4 then return end
local Q8=b0-Y0
local id=math.max(0,math.ceil(Q8/30)-1)
if dt>=1 then
Z0=b0
if not g5 or not g5.Parent then g5=B7:FindFirstChild("Honey") end
local A0=g5 and g5.Value
local t7=A0 and e1 and math.max(0,A0-e1) or 0
e1=A0
Oa+=t7
while B1>0 and b0-J1[d1]>=3600 do
Pa-=Id[d1]
d1=d1%3601+1
B1-=1
end
if t7>0 then
local Kd=(d1+B1-1)%3601+1
J1[Kd]=b0;Id[Kd]=t7
B1+=1;Pa+=t7
end
local b=P8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=t7
local Ld=j6.Value
if Ld>0 then b.fill+=math.clamp(A4.Value/Ld,0,1)*dt end
if b0>=Gd then
Gd=b0+15
local d0=l0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-E6).Magnitude>1 then
local ok,v=pcall(Cc,d0.Value.Position)
if ok and v and v>0 then Hd+=v;h1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
n0(w4[4],M2(e1))
n0(w4[5],M2(e1 and Oa))
n0(w4[6],J7(Q8))
if C4 or b0>=Fd then
Fd=b0+5*b6
n0(w4[1],M2(e1 and Pa))
n0(w4[2],M2(e1 and Q8>0 and Oa*3600/Q8 or nil))
n0(w4[3],M2(h1>0 and Hd/h1 or nil))
tg(id)
end
end
end
X3="Settings"
local u7="bss_field_v3_"..tostring(l0.UserId)..".json"
local R8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function Ta(v9)
if R8 and not v9 then return false end
g0.hold=g0.hold or 0.18
if not writefile then return false end
local p0={version=3,themeName=a0.themeName,userId=l0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
khoangcachpart=a0.khoangcachpart,autoSp=H7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=N1[1],discovered=table.clone(k1.extra),tokenPriority={},misc=table.clone(g0),panel=a0.farmPanel}
for _,t in ipairs(Z3) do p0.tokenPriority[t.id]=t.priority end
local ok,W2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(u7) then return end
local M1=U8:JSONEncode(p0)
writefile(u7,M1)
a0.savedData=U8:JSONDecode(M1)
end)
if not ok then warn(W2) end
return ok
end
local function ug()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local S0=isfile(u7) and u7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(S0) then
local M1=readfile(S0)
local Md=U8:JSONDecode(M1)
if S0==u7 then a0.savedData=Md end
return Md
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=l0.UserId then return nil end
return p0
end
local function vg(p0)
if not p0 then return false end
a0.applyTheme(p0.themeName)
local function Ua(x,j2,wg)
return type(x)=="number" and math.clamp(x,1,wg) or j2
end
a0.walkSpeed=Ua(p0.walkSpeed,a0.walkSpeed,g6.maxWalkSpeed)
a0.jumpPower=Ua(p0.jumpPower,a0.jumpPower,g6.maxJumpPower)
a0.khoangcachpart=Ua(p0.khoangcachpart,a0.khoangcachpart,50)
n5.Text=tostring(a0.walkSpeed); o5.Text=tostring(a0.jumpPower); q6.Text=tostring(a0.khoangcachpart)
a0.movementReady=false
a0.setOutsideOnly(p0.outsideOnly==true)
a0.setSpeed(p0.speedOn~=false)
a0.setJump(p0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local v7=type(p0.misc)=="table" and p0.misc or {}
g0.hold=v7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(v7)
for k,I3 in pairs(ui.set) do I3(v7[k]==true or (k=="air" and v7.air==nil)) end
for k,u6 in pairs(ui.boxes) do u6(v7[k]) end
we(p0.autoSp==true)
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
table.clear(N1)
if b1[p0.selectedField] then table.insert(N1,p0.selectedField) end
for c0,b in pairs(F7) do b.BackgroundColor3=c0==N1[1] and Y3 or r2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then k1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,b in ipairs(u2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=Z3[b.LayoutOrder]
if t and type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
h6[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and Y3 or r2
end
end
end
local s4=p0.panel~="field"
a0.farmPanel=s4 and "token" or "field"
u2.Visible=s4;v2.Visible=not s4
D2.BackgroundColor3=s4 and x7 or r2
E2.BackgroundColor3=s4 and r2 or y7
W7=true
z0.reset()
return true
end
do
local u=UDim2.fromOffset
do
local z2=W0(Q1,u(18,6),u(222,30),"Render + RAM  ▾")
z2.TextSize=13
do
local j0=Instance.new("Frame",Q1)
a0.renderMenu=j0
j0.Position=u(10,38);j0.Size=u(476,222)
j0.ZIndex=55;j0.BorderSizePixel=0;j0.Active=true;j0.Visible=false
G0(j0);a0.shade(j0,7,1,78);a0.rim(j0,0.42)
local t5=D1(j0,14,6,450,25,"Chọn mức tiết kiệm • Có thể đổi bất cứ lúc nào",true)
t5.ZIndex=56
local y2={}
local o1
local h4=W0(j0,u(246,176),u(216,34),"Áp dụng")
local e4=W0(j0,u(14,176),u(218,34),"Đóng")
h4.ZIndex=56;e4.ZIndex=56
local function Va(i)
o1=i
for j,b in ipairs(y2) do b.BackgroundColor3=j==i and e0[3] or e0[4] end
h4.Text=i and ("Xác nhận mức "..i) or "Chọn mức trước"
h4.BackgroundColor3=i and e0[3] or e0[5]
end
for i,t in ipairs({"1   •   Nhẹ     |     Giảm bóng, hậu kỳ và bộ nhớ Stats","2   •   Vừa     |     Giảm hạt, ánh sáng và cập nhật UI","3   •   Mạnh     |     Tối giản hiệu ứng, vẫn nhìn thấy game"}) do
local b=W0(j0,u(14,32+46*(i-1)),u(448,40),t)
b.ZIndex=56;b.TextSize=13
y2[i]=b
b.Activated:Connect(function() Va(i) end)
end
local c6=0
local S8={}
local h5=setmetatable({},{__mode="k"})
local function O5()
c6+=1
for _,xg in ipairs(S8) do xg:Disconnect() end
table.clear(S8)
for v,N2 in pairs(h5) do
if v.Parent and v[N2[1]]==N2[3] then v[N2[1]]=N2[2] end
end
table.clear(h5)
end
C1.Destroying:Connect(O5)
local function yg(W3)
if a0.eco==W3 then return true end
O5()
local U1=c6
local function d6(v,k,A0)
if v[k]==A0 then return end
if not h5[v] then h5[v]={k,v[k],A0} end
v[k]=A0
end
local Wa=game:GetService("Lighting")
local function Xa(v)
if U1==c6 and v:IsA("PostEffect") then d6(v,"Enabled",false) end
end
d6(Wa,"GlobalShadows",false)
for _,v in ipairs(Wa:GetChildren()) do Xa(v) end
S8[1]=Wa.ChildAdded:Connect(Xa)
if W3>=2 then
local function Nd(v)
if U1~=c6 then return end
if v:IsA("ParticleEmitter") then
if W3==3 then d6(v,"Enabled",false);v:Clear()
elseif v.Rate>8 then d6(v,"Rate",8) end
elseif v:IsA("Light") then
d6(v,"Shadows",false)
elseif v:IsA("PostEffect") then
Xa(v)
elseif W3==3 and (v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles")) then
d6(v,"Enabled",false)
end
end
S8[2]=workspace.DescendantAdded:Connect(Nd)
task.spawn(function()
local n=0
local function r8(g1)
for _,v in ipairs(g1:GetChildren()) do
if U1~=c6 then return end
if v.Parent then
Nd(v)
n+=1
if n%200==0 then task.wait();if U1~=c6 then return end end
r8(v)
end
end
end
r8(workspace)
end)
end
return true
end
z2.Activated:Connect(function()
a0.themeMenu.Visible=false
Va(a0.eco)
j0.Visible=not j0.Visible
end)
e4.Activated:Connect(function() j0.Visible=false end)
h4.Activated:Connect(function()
if not o1 then return end
local W3=o1
local ok,l2=pcall(yg,W3)
if not ok or not l2 then
O5()
a0.eco=nil
a0.resizePlots()
z2.Text="Render + RAM  ▾"
t5.Text="Không áp dụng được mức "..W3..". Hãy chọn mức khác."
Va(nil)
return
end
a0.eco=W3
a0.resizePlots()
z2.Text="Render + RAM  ·  Mức "..W3.."  ▾"
t5.Text="Chọn mức tiết kiệm • Có thể đổi bất cứ lúc nào"
j0.Visible=false
end)
end
end
do
local x4={{"Thanh Lam",table.clone(e0)},
{"Tử Sắc",{Color3.fromRGB(16,12,27),Color3.fromRGB(242,236,255),Color3.fromRGB(96,60,145),Color3.fromRGB(37,28,56),Color3.fromRGB(73,55,97),Color3.fromRGB(188,176,209),Color3.fromRGB(25,19,39),Color3.fromRGB(198,154,255)}},
{"Huyết Đỏ",{Color3.fromRGB(18,13,20),Color3.fromRGB(255,239,238),Color3.fromRGB(140,45,54),Color3.fromRGB(48,27,36),Color3.fromRGB(87,48,59),Color3.fromRGB(205,176,182),Color3.fromRGB(33,19,27),Color3.fromRGB(255,129,117)}},
{"Hoàng Kim",{Color3.fromRGB(16,15,17),Color3.fromRGB(255,245,221),Color3.fromRGB(119,81,28),Color3.fromRGB(42,36,31),Color3.fromRGB(81,69,49),Color3.fromRGB(205,191,158),Color3.fromRGB(28,25,23),Color3.fromRGB(255,212,119)}},
{"Lục Ngọc",{Color3.fromRGB(7,20,19),Color3.fromRGB(230,255,244),Color3.fromRGB(22,96,71),Color3.fromRGB(19,45,40),Color3.fromRGB(39,80,71),Color3.fromRGB(159,190,175),Color3.fromRGB(13,33,31),Color3.fromRGB(105,239,165)}},
{"Băng Sương",{Color3.fromRGB(7,17,30),Color3.fromRGB(234,249,255),Color3.fromRGB(22,96,137),Color3.fromRGB(19,44,64),Color3.fromRGB(43,74,97),Color3.fromRGB(164,196,216),Color3.fromRGB(11,31,49),Color3.fromRGB(131,229,255)}}}
local Ya=W0(Q1,u(254,6),u(224,30),"")
local j0=Instance.new("Frame",Q1)
j0.Position=u(10,38)
j0.Size=u(476,222)
j0.ZIndex=50
j0.BorderSizePixel=0
j0.Active=true
j0.Visible=false
G0(j0)
a0.shade(j0,7,1,78);a0.rim(j0,0.42)
local L3={}
function a0.applyTheme(id)
if type(id)=="string" then
for i,t in ipairs(x4) do if t[1]==id then id=i;break end end
end
if type(id)~="number" or not x4[id] then id=1 end
j0.Visible=false
if a0.theme==id then return end
local p=x4[id][2]
if a0.theme or id~=1 then
local function n0(o,k)
local j2=o[k]
for i,v in ipairs(e0) do
if j2==v then o[k]=p[i];return end
end
end
for _,o in ipairs(C1:GetDescendants()) do
if o:IsA("GuiObject") then
n0(o,"BackgroundColor3")
if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then n0(o,"TextColor3") end
if o:IsA("TextBox") then n0(o,"PlaceholderColor3") end
if o:IsA("ScrollingFrame") then n0(o,"ScrollBarImageColor3") end
if o:IsA("ImageLabel") or o:IsA("ImageButton") then n0(o,"ImageColor3") end
elseif o:IsA("UIStroke") and o.Name~="PreviewRim" then n0(o,"Color") end
end
for i,v in ipairs(p) do e0[i]=v end
Y3,r2,x7,y7=p[3],p[4],p[3],p[3]
for g,Od in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[Od[1]],p[Od[2]]) end
end
end
a0.theme=id
a0.themeName=x4[id][1]
Ya.Text="Màu giao diện  ·  "..x4[id][1].."  ▾"
Ya.TextSize=13
for i,b in ipairs(L3) do
b.Text=(i==id and "✓  " or "")..x4[i][1]
b.TextColor3=x4[i][2][8]
end
end
for i,T3 in ipairs(x4) do
local k=i-1
local b=W0(j0,u(10+k%2*232,12+math.floor(k/2)*68),u(224,60),"")
L3[i]=b
b.ZIndex=51
b.TextSize=15
local V2=Instance.new("Frame",j0)
V2.Size=b.Size
V2.Position=b.Position
V2.ZIndex=51
V2.BackgroundColor3=Color3.new(1,1,1)
V2.BorderSizePixel=0
G0(V2)
local Pd=a0.rim(V2,0.4)
Pd.Name="PreviewRim"
Pd.Color=T3[2][8]
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",V2)
g.Color=ColorSequence.new(T3[2][1],T3[2][3])
g.Rotation=24
b.Activated:Connect(function() a0.applyTheme(i) end)
end
a0.themeMenu=j0
Ya.Activated:Connect(function()
if a0.renderMenu then a0.renderMenu.Visible=false end
j0.Visible=not j0.Visible
end)
a0.applyTheme(1)
end
D1(Q1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,zg=b3(Q1,u(435,225),u(40,20),false,function(v) g0.standalone=v end)
ui.set.standalone=zg
local Za=l6(Q1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
g0.delay=math.clamp(tonumber(v) or g0.delay,0.12,1)
Za.Text=string.format("%.2f",g0.delay)
end
ui.boxes.delay(g0.delay)
Za.FocusLost:Connect(function() ui.boxes.delay(Za.Text) end)
D1(Q1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,Z6=b3(Q1,u(435,77),u(40,20),true,function(on) g0.air=on end)
ui.set.air=Z6
D1(Q1,18,106,400,22,"Speed chỉ ngoài field")
local _,Ag=b3(Q1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=Ag
local Qd=W0(Q1,u(18,140),u(222,38),"Lưu cấu hình")
Qd.BackgroundColor3=Y3
local Bg=W0(Q1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local m3=D1(Q1,18,192,466,25,"",true)
D1(Q1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function Cg()
local p0=ug()
if p0 and a0.autoFarm then s8() end
m3.Text=vg(p0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function Rd()
local ok,b5=pcall(Cg)
R8=not ok
if not ok then
m3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(b5))
end
end
Qd.Activated:Connect(function()
local h5=Ta(true)
if h5 then R8=false end
m3.Text=h5 and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
Bg.Activated:Connect(Rd)
Rd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not R8 and not Ta() then m3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(o6.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
o6.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
C7.MouseButton1Click:Connect(function()
Ta()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
local p = workspace:FindFirstChild(f6); if p then p:Destroy() end
C1:Destroy()
end)
f9.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(n5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,g6.maxWalkSpeed); n5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
g9.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(o5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,g6.maxJumpPower); o5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
lb.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(q6.Text); if not v then return end
a0.khoangcachpart = math.clamp(v,1,50); q6.Text = tostring(a0.khoangcachpart)
local p = workspace:FindFirstChild(f6)
if p then
local V0 = l0.Character
local q1 = V0 and V0:FindFirstChild("Head")
if q1 then p.CFrame = q1.CFrame * CFrame.new(0,a0.khoangcachpart,0) end
end
end)
do
local N0={}
function a0.refreshLocate()
local Sd={}
local function r3(s0,Q0,z5)
if not s0 or not s0:IsA("BasePart") then return end
Sd[s0]=true
Ge(s0,Q0,z5)
end
if N0.vic then
local z5=Color3.fromRGB(255,124,144)
local Td=j5:FindFirstChild("WaitingThorn")
if Td then r3(Td,"Vicious Thorn",z5)
else
for _,j3 in ipairs(z4:GetChildren()) do
if j3:IsA("Model") and j3.Name:lower():find("vicious") then
r3(K7(j3),"Vicious · Lv "..(j3.Name:match("%d+") or "?"),z5)
end
end
end
end
if N0.windy then
r3(A7:FindFirstChild("Windy"),"Windy · Lv "..(He() or "?"),Color3.fromRGB(103,202,255))
end
if N0.stickers then
local n=0
for _,s0 in ipairs(i6:GetChildren()) do
if s0.Name=="HiddenStickerPart" then
n+=1
r3(s0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for s0 in pairs(a0.markers) do if not Sd[s0] then y5(s0) end end
end
local function ab(l1,k0)
local m3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
l1.Activated:Connect(function()
if a0.minimized then return end
local on=not N0[k0]
N0[k0]=on or nil
l1.Thumb.BackgroundColor3=on and e0[1] or e0[2]
y4:Create(l1.Thumb,m3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
y4:Create(l1,m3,{BackgroundColor3=on and e0[8] or e0[5]}):Play()
a0.refreshLocate()
end)
end
ab(ie,"vic")
ab(je,"windy")
ab(ke,"stickers")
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
mb.MouseButton1Click:Connect(function()
if a0.minimized or workspace:FindFirstChild(f6) then return end
local V0 = l0.Character or l0.CharacterAdded:Wait()
local q1 = V0:WaitForChild("Head"); local m0 = V0:WaitForChild("HumanoidRootPart")
local s0 = Instance.new("Part")
s0.Name = f6; s0.Size = Vector3.new(6,0.5,6)
s0.Material = Enum.Material.Neon; s0.Color = Color3.fromRGB(0,255,0)
s0.Anchored = true; s0.CanCollide = true
s0.CFrame = q1.CFrame * CFrame.new(0,a0.khoangcachpart,0)
s0.Parent = workspace
y4:Create(m0, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
CFrame = s0.CFrame * CFrame.new(0,3,0)
}):Play()
end)
D7.MouseButton1Click:Connect(function()
if a0.minimized then return end
local p = workspace:FindFirstChild(f6); if p then p:Destroy() end
end)
end
local ok,W2=pcall(Y0)
bb()
if not ok then
if T8 then T8:Destroy() end
local U3="BeeField ["..X3.."] "..tostring(W2)
warn(U3)
if pg then
local j0=Instance.new("ScreenGui",pg)
j0.DisplayOrder=500
local b=Instance.new("TextButton",j0)
b.Size=UDim2.new(0.8,0,0,90)
b.Position=UDim2.fromScale(0.1,0.12)
b.BackgroundColor3=Color3.fromRGB(75,25,25)
b.TextColor3=Color3.new(1,1,1)
b.TextWrapped=true
b.TextSize=16
b.Text=U3
b.Activated:Connect(function() j0:Destroy() end)
j0.Name="BeeFieldError"
j0:SetAttribute("BeeFieldManaged",true)
j0.ResetOnSpawn=false
end
end
