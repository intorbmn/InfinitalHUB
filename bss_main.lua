local e4,pg,W8="Start"
local I3
local function bb()
if I3 then I3:Destroy() I3=nil end
end
local function k5(j0,c0)
e4=c0
local P0=j0:FindFirstChild(c0) or j0:WaitForChild(c0,15)
if not P0 and pg then
I3=Instance.new("ScreenGui")
I3.Name="BeeFieldLoading"
I3.ResetOnSpawn=false
I3.DisplayOrder=500
local o0=Instance.new("TextLabel",I3)
o0.Size=UDim2.fromOffset(330,36)
o0.Position=UDim2.fromOffset(12,90)
o0.BackgroundColor3=Color3.fromRGB(11,15,26)
o0.TextColor3=Color3.fromRGB(230,237,243)
o0.Text="BeeField • Đang chờ "..c0
I3.Parent=pg
end
if not P0 then P0=j0:WaitForChild(c0,75) end
bb()
if not P0 then error("Thiếu "..c0.." sau 90 giây",0) end
return P0
end
local function u7(j0,c0)
local b1=j0:FindFirstChild(c0)
if b1 then return b1 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function Z0()
local cb    = game:GetService("Players")
local x2        = game:GetService("UserInputService")
local l5 = game:GetService("TweenService")
local b3 = game:GetService("RunService")
local X8 = game:GetService("HttpService")
local B2
pcall(function() B2=game:GetService("VirtualInputManager") end)
local m0=cb.LocalPlayer
e4="LocalPlayer"
if not m0 then
local J3=os.clock()+60
repeat
task.wait(0.1)
m0=cb.LocalPlayer
until m0 or os.clock()>=J3
if not m0 then error("LocalPlayer unavailable",0) end
end
pg=k5(m0,"PlayerGui")
local Y8=pg:FindFirstChild("BeeFieldError")
if Y8 and Y8:GetAttribute("BeeFieldManaged")==true then Y8:Destroy() end
local g6 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(11,15,26),Color3.fromRGB(230,237,243),Color3.fromRGB(25,89,138),Color3.fromRGB(26,35,50),Color3.fromRGB(46,58,82),Color3.fromRGB(154,164,178),Color3.fromRGB(17,24,39),Color3.fromRGB(123,186,255)}
local E4  = e0[3]
local y2 = e0[4]
local v7 = e0[3]
local w7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local K3 = {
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
local h6, x7 = {}, {}
local c1={byId={},extra={}}
function c1.texture(L1)
if type(L1)~="string" then return nil end
local n=L1:match("[?&]id=(%d+)") or L1:match("^rbxassetid://(%d+)$") or L1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function c1.insert(L1,c0,Z1,L3)
local id=c1.texture(L1)
if not id then return end
if c1.byId[id] then return c1.byId[id] end
if L3 and #K3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=Z1==true,emoji=""}
table.insert(K3,t)
c1.byId[id]=t
if L3 then c1.extra[id]=t.name end
h6[id]=t.priority or nil
if not L3 then x7[id]=t.name end
if c1.draw then c1.draw() end
return t
end
function c1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local Z8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not Z8 or not Z8:IsA("Decal") then return end
local id=c1.texture(Z8.Texture)
if not id or c1.byId[id] then return end
local z1=x:GetAttribute("TokenType")
if type(z1)~="string" or #z1>32 or z1=="" then z1=nil end
c1.insert(id,z1,false,true)
end
for _, t in ipairs(K3) do
if t.priority then
h6[t.id] = true
end
x7[t.id] = t.emoji .. " " .. t.name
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
local a9 = k5(workspace,"Collectibles")
local db = k5(workspace,"Particles")
local y7 = u7(workspace,"NPCBees")
local i6 = u7(workspace,"HiddenStickers")
local m5 = u7(db,"WTs")
local F4 = u7(workspace,"Monsters")
local z7 = k5(m0,"CoreStats")
local G4 = k5(z7,"Pollen")
local j6 = k5(z7,"Capacity")
e4="UI"
do
local c3=workspace:FindFirstChild("FlowerZones")
if c3 then
for c0,p0 in pairs(d1) do
local r2=c3:FindFirstChild(c0)
if r2 and r2:IsA("BasePart") then
p0.zone=r2
p0.pos=r2.Position
end
end
end
end
local function a2(d0, f0)
if not f0 then return false end
if f0.zone and f0.zone.Parent then
local r2=f0.zone
local p=r2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=r2.Size.X/2 and math.abs(p.Z)<=r2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-f0.pos.Y)>=15 then return false end
local Ud = math.abs(d0.X - f0.pos.X)
local Vd = math.abs(d0.Z - f0.pos.Z)
return Ud <= f0.sizeX / 2 and Vd <= f0.sizeZ / 2
end
local function n5(u0)
local d0 = u0.Position
for c0, p0 in pairs(d1) do
if a2(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function eb(u0)
local n, _ = n5(u0)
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
local function n0(o0,F0)
if o0.Text~=F0 then o0.Text=F0 end
end
local function b9(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function H0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function d3(A1, d0, B1, Wd, gb)
local H4 = Instance.new("Frame")
H4.Size = B1
H4.Position = d0
H4.BackgroundTransparency = 1
H4.Parent = A1
local n1 = Instance.new("Frame")
n1.Size = UDim2.new(1, 0, 1, 0)
n1.BackgroundColor3 = e0[5]
n1.BorderSizePixel = 0
n1.Parent = H4
H0(n1, 999)
local b2 = Instance.new("Frame")
b2.Size = UDim2.new(1, -4, 1, -4)
b2.BackgroundColor3 = e0[2]
b2.BorderSizePixel = 0
b2.AnchorPoint = Vector2.new(0, 0.5)
b2.Parent = n1
H0(b2, 999)
local c9 = Instance.new("UIAspectRatioConstraint", b2)
c9.AspectRatio = 1
c9.AspectType = Enum.AspectType.ScaleWithParentSize
c9.DominantAxis = Enum.DominantAxis.Height
local F0 = Wd or false
local function Xd(on)
local Yd = n1.AbsoluteSize.X
local Zd  = n1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, Yd - Zd - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function d9(on, ae)
F0 = on
local hb  = Xd(on)
local ib = on and e0[8] or e0[5]
b2.BackgroundColor3=on and e0[1] or e0[2]
if ae then
local p3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
l5:Create(b2,  p3, {Position = hb}):Play()
l5:Create(n1, p3, {BackgroundColor3 = ib}):Play()
else
b2.Position = hb
n1.BackgroundColor3 = ib
end
if gb then gb(F0) end
end
local X0 = Instance.new("TextButton")
X0.Size = UDim2.new(1, 0, 1, 0)
X0.BackgroundTransparency = 1
X0.Text = ""
X0.Parent = H4
X0.MouseButton1Click:Connect(function()
d9(not F0, true)
end)
task.defer(function()
d9(F0, false)
end)
return H4, function(be) d9(be, true) end
end
local function f1(A1, d0, B1, I0)
local b = Instance.new("TextButton", A1)
b.Position, b.Size, b.Text = d0, B1, I0
b9(b); return b
end
local function A7(A1, d0, B1, ph)
local b = Instance.new("TextBox", A1)
b.Position, b.Size = d0, B1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
b9(b); return b
end
local function B7(A1, d0, B1, I0)
local l = Instance.new("TextLabel", A1)
l.Position, l.Size, l.Text = d0, B1, I0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
b9(l); return l
end
local function f9(A1, ce)
local u=UDim2.fromOffset
local N1=Instance.new("Frame",A1)
N1.Size=u(218,76)
N1.BackgroundColor3=e0[7]
N1.BorderSizePixel=0
H0(N1,10)
local l6=e0[8]
local function o0(x,y,w,h,Q0,B1,q3)
local l=Instance.new("TextLabel",N1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=Q0;l.TextColor3=q3;l.TextSize=B1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
o0(13,6,130,28,ce,15,l6)
local s0=o0(142,10,64,21,"",11,e0[2])
s0.TextXAlignment=Enum.TextXAlignment.Center
s0.BackgroundTransparency=0
H0(s0,7)
o0(13,38,90,28,"Locate",13,e0[6])
local n1=Instance.new("TextButton",N1)
n1.Size=u(48,24);n1.Position=u(158,40)
n1.Text="";n1.AutoButtonColor=false;n1.BackgroundColor3=e0[5]
H0(n1,12)
local b2=Instance.new("Frame",n1)
b2.Name="Thumb";b2.Size=u(18,18);b2.Position=u(3,3)
b2.BackgroundColor3=e0[2];b2.BorderSizePixel=0
H0(b2,9)
return N1,s0,n1
end
local O1 = Instance.new("ScreenGui", pg)
W8=O1
O1.Name = "PlayerControlUI"; O1.ResetOnSpawn = false
do
local g9,o5={},{}
a0.markers=o5
function a0.connect(de,ee)
table.insert(g9,de:Connect(ee))
end
local function fe()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(g9) do c:Disconnect() end
table.clear(g9)
for _,I4 in pairs(o5) do
I4.ind:Destroy()
end
table.clear(o5)
end
O1.Destroying:Connect(fe)
O1:SetAttribute("BeeFieldManaged",true)
for _,k2 in ipairs(O1.Parent:GetChildren()) do
if k2~=O1 and k2.Name==O1.Name and k2:GetAttribute("BeeFieldManaged")==true then k2:Destroy() end
end
end
local M3 = Instance.new("Frame", O1)
M3.Size = UDim2.fromOffset(500,35)
M3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,ge)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=ge
a0.gradients[g]={a,b}
end
M3.BorderSizePixel=0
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
for _,P2 in ipairs({6,17}) do
local p5=Instance.new("Frame",f)
p5.AnchorPoint=Vector2.new(C2,jb)
p5.Position=UDim2.fromScale(C2,jb)
p5.Size=UDim2.fromOffset(P2==6 and 2 or P2,P2==6 and P2 or 2)
p5.BackgroundColor3=e0[8]
p5.BorderSizePixel=0
p5.ZIndex=6
end
end
end
a0.shade(M3,1,3,8)
a0.trim(M3,0)
local Q0 = Instance.new("TextLabel", M3)
Q0.Size = UDim2.new(1,0,0,35); Q0.Position = UDim2.new(0,0,0,0)
Q0.BackgroundTransparency=1
Q0.Text = "   Infinital - Bee Swarm Simulator"
Q0.TextColor3 = e0[8]; Q0.Font = Enum.Font.GothamBold
Q0.TextSize = 16; Q0.TextTransparency = 0
Q0.TextXAlignment = Enum.TextXAlignment.Left
local C7 = f1(Q0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
C7.BackgroundColor3 = e0[1]; C7.Font = Enum.Font.GothamBold; C7.TextColor3=Color3.fromRGB(255,141,151)
local m6 = f1(Q0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
m6.BackgroundColor3 = e0[1]; m6.Font = Enum.Font.GothamBold; m6.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",M3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local n6 = Instance.new("Frame", a0.body)
n6.Size = UDim2.new(1,0,0,30); n6.Position = UDim2.fromOffset(0,0)
n6.BackgroundColor3 = e0[7]; n6.BorderSizePixel = 0
local f3 = Instance.new("Frame", a0.body)
f3.Size = UDim2.new(1,0,0,270); f3.Position = UDim2.fromOffset(0,30)
f3.BackgroundColor3 = e0[1]; f3.BorderSizePixel = 0
a0.shade(f3,7,1,78)
a0.trim(f3,1)
local Q2 = Instance.new("Frame", f3)
Q2.Size=UDim2.fromScale(1,1);Q2.BackgroundTransparency=1;Q2.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,117,"Tốc độ di chuyển"},{141,117,"Sức nhảy"}}) do
local A0=Instance.new("Frame",Q2)
A0.Size=u(246,v[2]);A0.Position=u(12,v[1])
A0.BorderSizePixel=0;A0.BackgroundColor3=e0[7]
H0(A0,10);a0.rim(A0,0.76)
local Q0=B7(A0,u(12,6),u(214,23),v[3])
Q0.BackgroundTransparency=1;Q0.TextXAlignment=Enum.TextXAlignment.Left
Q0.TextColor3=e0[2];Q0.TextSize=14
end
end
local f4 = Instance.new("Frame", Q2)
f4.Name = "BeeContainer"
f4.Position=UDim2.fromOffset(270,12);f4.Size=UDim2.fromOffset(218,246)
f4.BackgroundTransparency = 1
local h9 = Instance.new("UIListLayout", f4)
h9.Padding=UDim.new(0,9);h9.HorizontalAlignment=Enum.HorizontalAlignment.Center
h9.SortOrder = Enum.SortOrder.LayoutOrder
local q5  = A7(Q2, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local i9  = f1(Q2, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local r5  = A7(Q2, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local j9  = f1(Q2, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local R0,r3,a1,P1={},{},{},nil
local function N3(g0)
if a1[g0]~=nil and R0.Parent and R0[g0]==a1[g0] then
R0[g0]=r3[g0]
end
if g0=="JumpPower" and P1~=nil then
if R0.Parent and R0.UseJumpPower then R0.UseJumpPower=P1 end
P1=nil
end
a1[g0],r3[g0]=nil,nil
end
function a0.releaseMovement()
N3("WalkSpeed")
N3("JumpPower")
end
local function kb(g0,R2,F0,s3)
if not R2 then N3(g0);return end
if g0=="JumpPower" then
if P1==nil then P1=R0.UseJumpPower end
if not R0.UseJumpPower then R0.UseJumpPower=true end
end
local k9=R0[g0]
if k9~=a1[g0] then r3[g0]=k9;a1[g0]=nil end
if s3 or k9<F0 then
R0[g0]=F0
a1[g0]=R0[g0]
end
end
function a0.syncMovement(s3)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=m0.Character and m0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=R0 then
a0.releaseMovement()
R0=h
end
local R2=a0.speedOn
if R2 and a0.outsideOnly then
local j0=m0.Character:FindFirstChild("HumanoidRootPart")
R2=j0~=nil and n5(j0)==nil
end
kb("WalkSpeed",R2,a0.walkSpeed,s3=="WalkSpeed")
kb("JumpPower",a0.jumpOn,a0.jumpPower,s3=="JumpPower")
end
local u=UDim2.fromOffset
local function x0(y,o0,r1,X0,g0)
local l=B7(Q2,u(22,y),u(53,35),o0)
l.BackgroundTransparency=1;l.TextSize=13
r1.Position=u(77,y);r1.Size=u(70,35)
X0.Position=u(151,y);X0.Size=u(48,35)
local _,O3=d3(Q2,u(205,y+7),u(40,20),true,function(on)
a0[g0]=on
a0.syncMovement()
end)
return O3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=x0(66,"Speed",q5,i9,"speedOn")
a0.setJump=x0(195,"Jump",r5,j9,"jumpOn")
q5.Text=tostring(a0.walkSpeed)
r5.Text=tostring(a0.jumpPower)
end
for _,b in ipairs({q5,r5,i9,j9}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
local _, o6,    ie     = f9(f4, "Vicious Bee")
local _, l9,  je   = f9(f4, "Windy Bee")
local _, D7,   ke = f9(f4, "Sticker")
local D2 = Instance.new("Frame", f3)
D2.Size = UDim2.new(1,0,1,0); D2.BackgroundTransparency = 1; D2.Visible = false
local P3 = Instance.new("Frame", D2)
P3.Position = UDim2.fromOffset(253,10); P3.Size = UDim2.fromOffset(115,40)
P3.BackgroundColor3 = e0[7]; P3.BorderSizePixel = 0
P3.BackgroundTransparency = 0.3; H0(P3)
local g4 = Instance.new("TextLabel", P3)
g4.Position = UDim2.fromOffset(5,0); g4.Size = UDim2.fromOffset(63,40)
g4.BackgroundTransparency = 1; g4.Text = "Auto Farm"
g4.TextColor3 = e0[2]; g4.Font = Enum.Font.GothamBold
g4.TextSize = 11; g4.TextXAlignment = Enum.TextXAlignment.Left
local s2 = Instance.new("TextLabel", P3)
s2.Position = UDim2.fromOffset(69,7); s2.Size = UDim2.fromOffset(41,26)
s2.Text = "False"; s2.TextColor3 = e0[2]
s2.Font = Enum.Font.GothamBold; s2.TextSize = 11
s2.BackgroundColor3 = e0[1]; s2.BorderSizePixel = 0
H0(s2)
local h4 = f1(D2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
h4.BackgroundColor3 = e0[4]
local y0 = Instance.new("TextLabel", D2)
y0.Position = UDim2.new(0,253,0,100); y0.Size = UDim2.new(0.514,-20,0,25)
y0.BackgroundColor3 = e0[7]; y0.Text = "Mục tiêu: --"
y0.TextColor3 = e0[2]; y0.Font = Enum.Font.Gotham; y0.TextSize = 12
H0(y0)
local p6 = Instance.new("Frame", D2)
p6.Size = UDim2.new(0.486,0,1,0); p6.BackgroundTransparency = 1
local q6 = Instance.new("Frame", p6)
q6.Size = UDim2.new(1,0,0,30); q6.Position = UDim2.new(0,10,0,10)
q6.BackgroundTransparency = 1
local E2 = Instance.new("TextButton", q6)
E2.Size = UDim2.new(0.5,-5,1,0); E2.Position = UDim2.new(0,0,0,0)
E2.BackgroundColor3 = v7; E2.BorderSizePixel = 0
E2.Text = "Token"; E2.Font = Enum.Font.GothamBold
E2.TextSize = 13; E2.TextColor3 = e0[2]
H0(E2, 6)
local F2 = Instance.new("TextButton", q6)
F2.Size = UDim2.new(0.5,-5,1,0); F2.Position = UDim2.new(0.5,5,0,0)
F2.BackgroundColor3 = y2; F2.BorderSizePixel = 0
F2.Text = "Field"; F2.Font = Enum.Font.GothamBold
F2.TextSize = 13; F2.TextColor3 = e0[2]
H0(F2, 6)
local l2 = Instance.new("ScrollingFrame", p6)
l2.Size = UDim2.new(1,-20,0,210); l2.Position = UDim2.new(0,10,0,50)
l2.BackgroundColor3 = e0[1]; l2.BorderSizePixel = 0
l2.ScrollBarThickness = 6; l2.CanvasSize = UDim2.new(0,0,0,0)
H0(l2)
local t2 = Instance.new("ScrollingFrame", p6)
t2.Size = UDim2.new(1,-20,0,210); t2.Position = UDim2.new(0,10,0,50)
t2.BackgroundColor3 = e0[1]; t2.BorderSizePixel = 0
t2.ScrollBarThickness = 6; t2.CanvasSize = UDim2.new(0,0,0,0)
t2.Visible = false
H0(t2)
local s5 = Instance.new("UIGridLayout", t2)
s5.CellSize = UDim2.new(0,210,0,32)
s5.CellPadding = UDim2.new(0,4,0,4)
s5.HorizontalAlignment = Enum.HorizontalAlignment.Left
s5.SortOrder = Enum.SortOrder.LayoutOrder
local lb = Instance.new("UIPadding", t2)
lb.PaddingLeft = UDim.new(0,5); lb.PaddingTop = UDim.new(0,4)
do
local d2={}
local function le()
local X0=Instance.new("TextButton",l2)
X0.Size=UDim2.fromOffset(210,26)
X0.BorderSizePixel = 0
X0.Font = Enum.Font.Gotham
X0.TextSize = 11
X0.TextColor3 = e0[2]
X0.TextXAlignment = Enum.TextXAlignment.Left
H0(X0, 4)
local mb = Instance.new("UIPadding", X0)
mb.PaddingLeft = UDim.new(0,29)
mb.PaddingRight = UDim.new(0,4)
X0.TextTruncate = Enum.TextTruncate.AtEnd
local e1 = Instance.new("ImageLabel")
e1.Name = "TokenIcon"
e1.BackgroundTransparency = 1
e1.AnchorPoint = Vector2.new(0,0.5)
e1.Position = UDim2.new(0,-25,0.5,0)
e1.Size = UDim2.fromOffset(21,21)
e1.ScaleType = Enum.ScaleType.Fit
e1.Active = false
e1.Parent=X0
local x0={button=X0,icon=e1}
X0.Activated:Connect(function()
local t=x0.token
if not t then return end
t.priority=not t.priority
h6[t.id]=t.priority or nil
X0.BackgroundColor3=t.priority and E4 or y2
end)
return x0
end
local S0,t5
function c1.draw(s3)
local n=#K3
if t5~=n then
t5=n
l2.CanvasSize=UDim2.fromOffset(0,n*30+6)
end
if a0.activeTab~="farm" or not l2.Visible or a0.minimized then
S0=nil
return
end
local T0=math.clamp(math.floor(l2.CanvasPosition.Y/30),1,math.max(1,n-9))
if S0==T0 and s3~=true then return end
S0=T0
for k=1,10 do
local i=T0+k-1
local t=K3[i]
local x0=d2[(i-1)%10+1]
if not x0 then
x0=le()
d2[(i-1)%10+1]=x0
end
local b=x0.button
if t~=x0.token or s3==true then
x0.token=t
b.Visible=t~=nil
if t then
b.Position=UDim2.fromOffset(5,4+30*(i-1))
b.Text=t.name
b.BackgroundColor3=t.priority and E4 or y2
x0.icon.Image=t.id
end
end
end
end
for _,t in ipairs(K3) do c1.byId[t.id]=t end
l2:GetPropertyChangedSignal("CanvasPosition"):Connect(c1.draw)
l2:GetPropertyChangedSignal("Visible"):Connect(c1.draw)
D2:GetPropertyChangedSignal("Visible"):Connect(c1.draw)
a0.body:GetPropertyChangedSignal("Visible"):Connect(c1.draw)
c1.draw()
a0.connect(a9.DescendantAdded,function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then c1.observe(x.Parent)
elseif x.Name=="C" then c1.observe(x) end
end)
for _,x in ipairs(a9:GetChildren()) do c1.observe(x) end
end
local me = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local E7 = {}
local function ne(c0)
for _, n in ipairs(M1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(me) do
local fb = Instance.new("TextButton", t2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = y2
fb.LayoutOrder = i
H0(fb, 4)
local oe = Instance.new("UIPadding", fb)
oe.PaddingLeft = UDim.new(0,33)
E7[n] = fb
fb.MouseButton1Click:Connect(function()
if ne(n) then
table.clear(M1)
fb.BackgroundColor3 = y2
else
table.clear(M1)
table.insert(M1, n)
for c0, X0 in pairs(E7) do
X0.BackgroundColor3 = c0 == n and w7 or y2
end
end
end)
end
do
local pe={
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
local nb={}
local c3=workspace:FindFirstChild("FlowerZones")
for c0,X0 in pairs(E7) do
local e1=Instance.new("ImageLabel")
e1.Name="FieldIcon"
e1.BackgroundTransparency=1
e1.AnchorPoint=Vector2.new(0,0.5)
e1.Position=UDim2.new(0,-29,0.5,0)
e1.Size=UDim2.fromOffset(24,24)
e1.ScaleType=Enum.ScaleType.Fit
e1.Active=false
e1.Image=pe[c0] or ""
e1.Parent=X0
nb[c0]=e1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function ob(Q3,e1)
if not Q3 then return false end
local g3=Q3:FindFirstChild("FieldIcon") or Q3:FindFirstChild("Icon") or Q3
local L1
if g3:IsA("ImageLabel") or g3:IsA("ImageButton") then L1=g3.Image
elseif g3:IsA("Decal") then L1=g3.Texture
elseif g3:IsA("StringValue") then L1=g3.Value end
local id=L1 and c1.texture(L1)
if not id then return false end
e1.Image=id
if g3:IsA("ImageLabel") or g3:IsA("ImageButton") then
e1.ImageRectOffset=g3.ImageRectOffset
e1.ImageRectSize=g3.ImageRectSize
end
return true
end
local qe=game:GetService("ReplicatedStorage")
local F7={}
for _,j0 in ipairs({qe,m0.PlayerGui}) do
local b1=j0:FindFirstChild("FieldIcons",true)
if b1 then table.insert(F7,b1) end
end
for c0,e1 in pairs(nb) do
if ob(c3 and c3:FindFirstChild(c0),e1) then continue end
for _,b1 in ipairs(F7) do
if b1 and ob(b1:FindFirstChild(c0),e1) then break end
end
end
end)
end
s5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
t2.CanvasSize = UDim2.new(0,0,0, s5.AbsoluteContentSize.Y + 10)
end)
E2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
l2.Visible = true; t2.Visible = false
E2.BackgroundColor3 = v7
F2.BackgroundColor3 = y2
end)
F2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
l2.Visible = false; t2.Visible = true
E2.BackgroundColor3 = y2
F2.BackgroundColor3 = w7
end)
local G2=Instance.new("ScrollingFrame",f3)
G2.Size=UDim2.fromScale(1,1)
G2.BackgroundTransparency=1
G2.BorderSizePixel=0
G2.Visible=false
G2.Active=true
G2.ScrollingDirection=Enum.ScrollingDirection.X
G2.CanvasSize=UDim2.fromOffset(1000,0)
G2.ScrollBarThickness=6
G2.ScrollBarImageColor3=e0[6]
local H2=Instance.new("Frame",G2)
H2.Size=UDim2.fromOffset(500,270)
H2.BackgroundTransparency=1
local h0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function w1(A1,x,y,w,h,t3,l6)
local l=B7(A1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),t3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=l6 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=l6 and 12 or 13
l.TextColor3=l6 and e0[8] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function x0(x,y,g0,c0)
local A0=Instance.new("Frame",H2)
A0.Position=u(x,y); A0.Size=u(230,36); A0.BorderSizePixel=0
A0.BackgroundTransparency=1;A0.BackgroundColor3=y2; H0(A0,7)
w1(A0,10,0,g0=="petal" and 88 or 165,36,c0)
if g0=="petal" then
local u5=f1(A0,u(100,6),u(68,24),"config")
u5.TextSize=12
H0(u5,5)
ui.petalConfig=u5
end
if g0 then
local _,O3=d3(A0,u(178,8),u(40,20),false,function(v) h0[g0]=v end)
ui.set[g0]=O3
end
end
x0(12,7,"petal","Nhặt Petal")
w1(H2,36,42,152,20,"↳ Đào cây Petal")
local _,re=d3(H2,u(193,44),u(34,17),false,function(v) h0.digBloom=v end)
ui.set.digBloom=re
x0(12,70,"precise","Precise Bee")
w1(H2,36,99,148,20,"↳ Chỉ ô cuối")
local _,se=d3(H2,u(193,101),u(34,17),false,function(v) h0.preciseLast=v end)
ui.set.preciseLast=se
x0(12,118,"bubble","Chạm Bubble")
x0(256,7,"mobs","Giữ khoảng cách quái")
x0(256,49,"red","Né vùng đỏ")
x0(256,91,nil,"")
x0(12,160,nil,"Auto Sprinkler")
local function pb(g0,x,y,c0,lo,hi)
w1(H2,x+10,y,155,36,c0)
local r1=A7(H2,u(x+160,y+4),u(60,28),"")
r1.BackgroundColor3=e0[4]
local function r6(F0)
local n=tonumber(F0)
if n and n==n then h0[g0]=math.clamp(n,lo,hi) end
r1.Text=tostring(h0[g0])
end
ui.boxes[g0]=r6
r6(h0[g0])
r1.FocusLost:Connect(function() r6(r1.Text) end)
end
pb("gap",256,91,"Cách quái (stud)",6,36)
pb("radius",256,133,"Tầm nhặt (stud)",12,150)
x0(256,172,"balloon","Nộp cả Balloon")
ui.live=w1(H2,16,229,264,17,"Chờ Auto Farm",true)
local G7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local te,ue,s6=c:ToHSV()
local i4=te*360
if s6<=0.22 then return 11 end
if ue<0.16 then return s6>=0.72 and 1 or 10 end
if i4<15 or i4>=345 then return 2 end
if i4<43 then return 3 end
if i4<72 then return 4 end
if i4<158 then return 5 end
if i4<195 then return 6 end
if i4<253 then return 7 end
if i4<292 then return 8 end
return 9
end
local l0=Instance.new("Frame",H2)
l0.Size=UDim2.fromScale(1,1)
l0.BackgroundColor3=e0[1]
l0.BorderSizePixel=0
l0.Active=true
l0.ZIndex=30
l0.Visible=false
local m9={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local R3={}
local P1=f1(l0,u(16,12),u(320,32),"")
local h3=f1(l0,u(346,12),u(136,32),"Xong")
local t6=w1(l0,16,184,468,28,"")
local v5=w1(l0,16,219,468,32,"",true)
v5.TextWrapped=true
P1.ZIndex=31;h3.ZIndex=31;t6.ZIndex=31;v5.ZIndex=31
local w5=f1(l0,u(0,46),UDim2.new(1,0,1,-46),"")
w5.BackgroundTransparency=1
w5.AutoButtonColor=false
w5.ZIndex=32
w5.Visible=false
local u3=Instance.new("Frame",l0)
u3.Position=u(16,47)
u3.Size=u(320,110)
u3.BackgroundColor3=e0[4]
u3.BorderSizePixel=0
u3.ZIndex=33
u3.Visible=false
H0(u3,6)
local d2={}
local function u6(u2)
u3.Visible=u2
w5.Visible=u2
P1.Text="Chế độ: "..m9[h0.petalMode]..(u2 and "  ▲" or "  ▼")
for i,x0 in ipairs(d2) do
local J4=i==h0.petalMode
x0.Text=(J4 and "   ✓   " or "         ")..m9[i]
x0.BackgroundColor3=J4 and E4 or y2
end
end
local function S3()
local Y0={}
for i,b in ipairs(R3) do
local on=h0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..G7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(Y0,G7[i][1]) end
end
u6(false)
t6.Text=h0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or h0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
v5.Text=#Y0>0 and table.concat(Y0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(p0)
h0.petalMode=(p0.petalMode==2 or p0.petalMode==3) and p0.petalMode or 1
h0.petalColors={}
if type(p0.petalColors)=="table" then
for i=1,#G7 do
local g0=tostring(i)
if p0.petalColors[g0]==true then h0.petalColors[g0]=true end
end
end
S3()
end
for i,c in ipairs(G7) do
local b=f1(l0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
R3[i]=b
b.Activated:Connect(function()
local k=tostring(i)
h0.petalColors[k]=not h0.petalColors[k] or nil
S3()
end)
end
for i,o0 in ipairs(m9) do
local x0=f1(u3,u(4,4+(i-1)*35),u(312,32),o0)
x0.ZIndex=34
x0.TextXAlignment=Enum.TextXAlignment.Left
H0(x0,4)
d2[i]=x0
x0.Activated:Connect(function()
h0.petalMode=i
S3()
end)
end
P1.Activated:Connect(function() u6(not u3.Visible) end)
w5.Activated:Connect(function() u6(false) end)
ui.petalConfig.Activated:Connect(function() u6(false);l0.Visible=true end)
h3.Activated:Connect(function() u6(false);l0.Visible=false end)
ui.setPetalFilter({})
end
local H7 = false
local K4             = {}
local x5         = {}
local L4        = {}
local ve   = 3
local we = 8
local _, xe = d3(
H2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(s6)
H7 = s6
if s6 then
table.clear(x5)
table.clear(L4)
end
end
)
do
local y5={}
local function g0(c0)
return (c0:lower():gsub("[%s_%-]",""))
end
for c0 in string.gmatch("Bubble Wand|Clippers|Dark Scythe|Electro-Magnet|Golden Rake|Gummyballer|Honey Dipper|Magnet|Petal Wand|Porcelain Dipper|Pulsar|Rake|Scissors|Scooper|Scythe|Sticker-Seeker|Super-Scooper|Tide Popper|Vacuum","[^|]+") do
y5[g0(c0)]=true
end
local Q1,v6,I7,T3
local function ye(W0,b0)
local j4=W0:FindFirstChildOfClass("Tool")
if j4 then
if j4==Q1 and v6==j4.Name then return j4 end
Q1=nil
T3=nil
if not y5[g0(j4.Name)] then return nil,"Tool khác" end
Q1,v6,I7=j4,j4.Name,W0
return j4
end
if Q1 and Q1.Parent==W0 and Q1.Name==v6 and Q1:IsA("Accessory") then return Q1 end
if not Q1 and I7==W0 and T3 and b0<T3 then return nil,"Chờ dụng cụ" end
Q1,I7,T3=nil,W0,b0+0.5
for _,v2 in ipairs(W0:GetChildren()) do
if v2:IsA("Accessory") and y5[g0(v2.Name)] then
Q1,v6=v2,v2.Name
return v2
end
end
return nil,"Chờ dụng cụ"
end
local U3=Instance.new("Frame",D2)
U3.Position=UDim2.new(1,-125,0,10)
U3.Size=UDim2.fromOffset(115,40)
U3.BackgroundColor3=P3.BackgroundColor3
U3.BackgroundTransparency=0.3
U3.BorderSizePixel=0
H0(U3)
local M4=Instance.new("TextLabel",U3)
M4.BackgroundTransparency=1
M4.Size=UDim2.fromOffset(62,22)
M4.Position=UDim2.fromOffset(5,1)
M4.Text="Auto Dig"
M4.Font=Enum.Font.GothamBold
M4.TextSize=12
M4.TextColor3=e0[2]
local o0 = Instance.new("TextLabel", U3)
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
local w6, N3
local function x6()
local up = N3
if not up then return true end
local ok = pcall(up)
if ok then N3 = nil end
return ok
end
local function k0()
local k2 = w6
Q1,v6,I7,T3=nil,nil,nil,nil
w6 = nil
if k2 and k2 ~= coroutine.running() then pcall(task.cancel, k2) end
if not x6() then warn("Auto Dig: không nhả được input") end
if o0.Parent then s0("Tắt") end
end
local y6
local function v3(r2, ze)
local w2 = r2.CFrame:PointToObjectSpace(ze)
local J7 = r2.Size * 0.5
return math.abs(w2.X) <= J7.X and math.abs(w2.Z) <= J7.Z
and w2.Y >= -J7.Y - 3 and w2.Y <= J7.Y + 12
end
local function Ae(W0)
local j0 = W0:FindFirstChild("HumanoidRootPart")
local c3 = workspace:FindFirstChild("FlowerZones")
if not j0 or not c3 then s0("Chờ vùng hoa") return false end
local d0 = j0.Position
if y6 and y6.Parent == c3 and v3(y6, d0) then return true end
y6 = nil
for _, r2 in ipairs(c3:GetChildren()) do
if r2:IsA("BasePart") and v3(r2, d0) then
y6 = r2
return true
end
end
s0("Ngoài ruộng")
return false
end
local function qb()
if not x6() then error("Input release failed") end
if a0.usingStation or a0.talking then s0("Tạm dừng");return end
local W0 = m0.Character
local K0 = W0 and W0:FindFirstChildOfClass("Humanoid")
if not K0 or K0.Health <= 0 then s0("Chờ hồi sinh") return end
if not Ae(W0) then return end
if x2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or x2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
s0("Tạm dừng")
return
end
local V3,W3=ye(W0,os.clock())
if not V3 then s0(W3);return end
if V3:IsA("Tool") then
if not V3.Enabled then s0("Chờ Tool") return end
s0(V3.Name)
N3 = function() if V3.Parent then V3:Deactivate() end end
V3:Activate()
elseif V3:IsA("Accessory") then
if iswindowactive and not iswindowactive() then s0("Tạm dừng") return end
local d0 = x2:GetMouseLocation()
local pg = m0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, L0 in ipairs(pg:GetGuiObjectsAtPosition(d0.X,d0.Y)) do
if L0.Active or L0:IsA("GuiButton") or L0:IsDescendantOf(O1) then
s0("Trỏ ra ngoài UI")
return
end
end
s0(V3.Name)
if mouse1click then mouse1click() return end
if mouse1press and mouse1release then
N3 = mouse1release
mouse1press()
elseif click then
click()
return
else
N3 = function() B2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
B2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
end
else
s0("Sai dụng cụ")
return
end
task.wait(0.05)
if not x6() then error("Input release failed") end
end
local K7,rb=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or K7 or b0<rb then return end
K7=true
rb=b0+math.max(0.15,h0.delay)
task.spawn(function()
local ok=true
if a0.scriptEnabled and not a0.digEnabled then ok=pcall(qb) end
if not ok then x6() end
K7=false
if not a0.digEnabled and a0.scriptEnabled then s0("Tắt") end
end)
end
local function Be(R2)
a0.digEnabled=R2
k0()
if not R2 or not a0.scriptEnabled then return end
s0("Chuẩn bị")
w6 = task.defer(function()
task.wait(0.4)
while w6 == coroutine.running() and a0.scriptEnabled and O1.Parent do
local N4 = os.clock()
local ok=true
if not K7 then ok=pcall(qb) end
if not ok then
x6()
s0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, h0.delay - (os.clock() - N4)))
end
end
if w6 == coroutine.running() then k0() end
end)
end
s0("Tắt")
a0.stopDig = k0
O1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
k0()
end)
local _,Ce=d3(U3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, Be)
ui.dig=Ce
do
local u=UDim2.fromOffset
local R1=Instance.new("Frame",G2)
R1.Size=u(500,262)
R1.Position=u(500,0)
R1.BackgroundTransparency=1
local function z6(A1,x,y,w,Q0,to)
local b=f1(A1,u(x,y),u(w,24),Q0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
H0(b,5)
b.Activated:Connect(function()
l5:Create(G2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
z6(H2,286,234,198,"Booster & Dispenser  ›",500)
z6(R1,14,234,92,"‹  Misc",0)
local sb={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function n9(A1,x,y,g0)
local _,O3=d3(A1,u(x,y),u(36,18),false,function(on)
h0[g0]=on
if not on and g0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[g0]=O3
end
local function e2(y,Q0,g0,T0,a1,tb)
local A0=Instance.new("Frame",R1)
A0.Size=u(468,36);A0.Position=u(14,y)
A0.BackgroundColor3=e0[7]
A0.BorderSizePixel=0;H0(A0,6);a0.rim(A0,0.76)
w1(A0,10,0,122,36,Q0,true)
local v5=w1(A0,138,0,184,36,"")
v5.TextSize=11
local u5=f1(A0,u(328,6),u(76,24),"config")
H0(u5,5)
n9(A0,420,9,g0)
local l0=Instance.new("Frame",R1)
l0.Size=u(500,260);l0.BackgroundColor3=e0[1]
l0.Active=true;l0.BorderSizePixel=0;l0.Visible=false
w1(l0,15,7,310,26,Q0.."  /  Chọn máy",true)
local h3=f1(l0,u(395,7),u(88,26),"Xong")
H0(h3,4)
u5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=l0;l0.Visible=true
end)
h3.Activated:Connect(function() l0.Visible=false end)
for i=T0,a1 do
local s=sb[i]
local x=(i-T0)<5 and 12 or 260
local o9=40+((i-T0)%5)*35
local k="auto:"..s[1]
w1(l0,x,o9,115,26,s[2]).TextSize=12
local L7=w1(l0,x+113,o9,81,26,"Chưa rõ")
L7.TextSize=11
n9(l0,x+194,o9+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=L7,booster=tb,master=g0}
end
if tb then
w1(l0,260,40,195,26,"Farm field được buff",true)
n9(l0,454,44,"followBoost")
local ub=w1(l0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
ub.TextWrapped=true;ub.TextSize=12
end
for j,o0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=f1(l0,u(14+(j-1)*126,222),u(118,28),o0)
H0(b,4)
b.Activated:Connect(function()
for i=T0,a1 do ui.set[ui.stations[i].key](j==1) end
end)
end
l0.ZIndex=40
for _,x in ipairs(l0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,z5=0,0
for i=T0,a1 do
local e=ui.stations[i]
if h0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then z5+=1 end
end
end
v5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,a1-T0+1,z5)
end
end
local De=e2(44,"Auto Booster","autoBooster",1,3,true)
local Ee=e2(86,"Auto Dispenser","autoDispenser",4,#sb,false)
function ui.stationCounts() De();Ee() end
ui.stationCounts()
ui.once=f1(R1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=E4;H0(ui.once,5)
ui.stationInfo=w1(R1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local F1 = Instance.new("Frame", f3)
F1.Size = UDim2.new(1,0,1,0); F1.BackgroundTransparency = 1; F1.Visible = false
a0.statsPage=Instance.new("Frame",f3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local Fe={main=Q2,farm=D2,stats=a0.statsPage,misc=G2,setting=F1}
local R3,o5={},{}
local function vb(c0)
a0.activeTab=c0
for g0,R1 in pairs(Fe) do
R1.Visible=g0==c0
R3[g0].BackgroundColor3=g0==c0 and e0[3] or e0[7]
R3[g0].TextColor3=g0==c0 and e0[2] or e0[6]
o5[g0].Visible=g0==c0
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local g0=c0:lower()
local b=f1(n6,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
R3[g0]=b
local w3=Instance.new("Frame",b)
w3.Size=UDim2.new(1,-12,0,2)
w3.Position=UDim2.new(0,6,1,-2)
w3.BorderSizePixel=0
w3.BackgroundColor3=e0[8]
o5[g0]=w3
b.MouseButton1Click:Connect(function() vb(g0) end)
end
vb("main")
end
local p9, wb, A6
Q0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
p9 = true; wb = i.Position; A6 = M3.Position
end
end)
Q0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then p9 = false end
end)
a0.connect(x2.InputChanged,function(i)
if p9 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - wb
M3.Position = UDim2.new(A6.X.Scale, A6.X.Offset+d.X, A6.Y.Scale, A6.Y.Offset+d.Y)
end
end)
local function X3(xb, yb)
xb.Text=yb and "Có mặt" or "Vắng"
xb.BackgroundColor3=yb and e0[3] or e0[4]
end
local function q9()
for _, c in ipairs(F4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function Ge()
local w = y7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function M7(B6)
if not B6:IsA("Model") then return nil end
if B6.PrimaryPart then return B6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = B6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(B6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function A5(B0)
local I4=a0.markers[B0]
if I4 then
a0.markers[B0]=nil
I4.ind:Destroy()
end
end
local function He(B0,Q0,q3)
local r9=a0.markers[B0]
if r9 then
if r9.name.Text~=Q0 then r9.name.Text=Q0 end
return
end
local u=UDim2.fromOffset
local S2=Instance.new("Frame",O1)
S2.Name="LocateIndicator";S2.Size=u(144,40);S2.AnchorPoint=Vector2.new(0.5,0.5)
S2.Visible=false;S2.BorderSizePixel=0;S2.BackgroundTransparency=0.08
S2.BackgroundColor3=e0[1]
H0(S2,10)
local zb=Instance.new("UIStroke",S2)
zb.Color=q3;zb.Transparency=0.58
local function M0(x,y,w,h,t3,B1,B5)
local l=Instance.new("TextLabel",S2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=t3;l.TextColor3=B5
l.TextSize=B1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local z6=M0(5,8,24,24,"●",16,q3)
z6.TextXAlignment=Enum.TextXAlignment.Center
local c0=M0(33,3,108,17,Q0,12,Color3.new(1,1,1))
local V1=M0(33,20,108,16,"",11,e0[6])
local C6=Instance.new("UIScale",S2);C6.Scale=0.82
l5:Create(C6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[B0]={ind=S2,arrow=z6,name=c0,distance=V1,updated=0}
end
a0.connect(b3.RenderStepped,function(dt)
if not next(a0.markers) then return end
local Ab=workspace.CurrentCamera
local j0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for B0,m in pairs(a0.markers) do
if not B0.Parent then A5(B0);continue end
if not Ab or not j0 then m.ind.Visible=false;continue end
local pt,C5=Ab:WorldToScreenPoint(B0.Position)
local B1=O1.AbsoluteSize
local cx,cy=B1.X/2,B1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not C5 then
if dx==0 and dy==0 then dy=1 end
local Bb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/Bb,dy/Bb
else dy-=36 end
local r0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(r0,1-math.exp(-24*dt)) or r0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=C5 and "●" or "➤"
m.arrow.Rotation=C5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(B0.Position-j0.Position).Magnitude)
end
end
end)
local function Ie()
for _, c in ipairs(F4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function Cb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function Je()
if not a0.scriptEnabled then return end
X3(o6, m5:FindFirstChild("WaitingThorn") ~= nil or q9())
X3(l9, Ge())
local h1 = 0
for _, c in ipairs(i6:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
X3(D7, h1 > 0)
if h1 > 0 then D7.Text = tostring(h1) end
end
Je()
local function s9()
local h1 = 0
for _, c in ipairs(i6:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
D7.Text = h1 > 0 and tostring(h1) or "0"
D7.BackgroundColor3=h1>0 and e0[3] or e0[4]
end
s9()
a0.connect(i6.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then s9() end end)
a0.connect(i6.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then s9(); A5(c) end end)
a0.connect(m5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then X3(o6,true) end end)
a0.connect(m5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then A5(c); X3(o6,q9()) end end)
a0.connect(F4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not m5:FindFirstChild("WaitingThorn") then X3(o6,true) end
if string.find(ln,"windy") then Cb() end
end
end)
a0.connect(F4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = M7(c); if bp then A5(bp) end
X3(o6, m5:FindFirstChild("WaitingThorn") ~= nil or q9())
end
if string.find(ln,"windy") then Cb() end
end
end)
a0.connect(y7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then X3(l9,true) end end)
a0.connect(y7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then A5(c); X3(l9,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(g6.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function t9(P0)
local Q1=a0.decals[P0]
if Q1 and Q1.part.Parent==P0 and Q1.part.Name=="FrontDecal" and Q1.part.Texture==Q1.raw then return Q1.id end
local f=P0:FindFirstChild("FrontDecal") or P0:FindFirstChild("BackDecal")
if not f then return nil end
local id=c1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[P0]={part=f,raw=f.Texture,id=id} end
return id
end
local function Ke(on)
if on then
s2.Text = "True"; s2.BackgroundColor3 = e0[3]; s2.TextColor3=Color3.fromRGB(107,232,177)
h4.Text = "⏹ Tắt Auto Farm"; h4.BackgroundColor3 = e0[8]
h4.TextColor3=e0[1]
else
s2.Text = "False"; s2.BackgroundColor3 = e0[1]; s2.TextColor3=Color3.fromRGB(255,141,151)
h4.Text = "▶ Bật Auto Farm"; h4.BackgroundColor3 = e0[4]
h4.TextColor3=e0[2]
n0(y0,"Mục tiêu: --")
end
end
local Le = 2.5
local f2 = false
local Db = 6
local D6 = Vector3.new(0, -100000, 0)
local function u9()
if j6.Value > 0 and G4.Value >= j6.Value then
f2 = true
elseif G4.Value <= 0 then
f2 = false
end
end
a0.connect(G4:GetPropertyChangedSignal("Value"),u9)
a0.connect(j6:GetPropertyChangedSignal("Value"),u9)
u9()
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
local i0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, d1["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, d1["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local Eb = {
["Sunflower Field -> Dandelion Field"]  = i0[1],
["Sunflower Field -> Mushroom Field"]   = i0[1],
["Dandelion Field -> Mushroom Field"]   = i0[2],
["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Sunflower Field -> Spider Field"]        = i0[3],
["Sunflower Field -> Bamboo Field"]        = i0[3],
["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Dandelion Field -> Blue Flower Field"]   = i0[4],
["Dandelion Field -> Spider Field"]        = i0[5],
["Dandelion Field -> Bamboo Field"]        = i0[5],
["Dandelion Field -> Pineapple Patch"]     = i0[6],
["Mushroom Field -> Blue Flower Field"]    = i0[4],
["Mushroom Field -> Spider Field"]         = i0[5],
["Mushroom Field -> Bamboo Field"]         = i0[5],
["Mushroom Field -> Pineapple Patch"]      = i0[6],
["Blue Flower Field -> Spider Field"]      = i0[7],
["Blue Flower Field -> Bamboo Field"]      = i0[7],
["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Spider Field -> Bamboo Field"]           = i0[2],
["Spider Field -> Pineapple Patch"]        = { d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Bamboo Field -> Pineapple Patch"]        = { WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Blue Flower Field -> Strawberry Field"]  = i0[7],
["Spider Field -> Strawberry Field"]       = i0[2],
["Bamboo Field -> Strawberry Field"]       = i0[2],
["Pineapple Patch -> Strawberry Field"]    = i0[8],
["Strawberry Field -> Cactus Field"]       = i0[9],
["Strawberry Field -> Pumpkin Patch"]      = i0[9],
["Strawberry Field -> Pine Tree Forest"]   = i0[9],
["Strawberry Field -> Mountain Top Field"] = { WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
["Cactus Field -> Pumpkin Patch"]          = i0[2],
["Cactus Field -> Pine Tree Forest"]       = i0[2],
["Cactus Field -> Mountain Top Field"]     = i0[10],
["Pumpkin Patch -> Pine Tree Forest"]      = i0[2],
["Pumpkin Patch -> Mountain Top Field"]    = i0[10],
["Pine Tree Forest -> Mountain Top Field"] = i0[10],
["Rose Field -> Sunflower Field"]          = { WP.goc_rose_field },
["Rose Field -> Dandelion Field"]          = i0[11],
["Rose Field -> Mushroom Field"]           = i0[11],
["Rose Field -> Blue Flower Field"]        = { WP.goc_rose_field, WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Rose Field -> Spider Field"]             = i0[12],
["Rose Field -> Bamboo Field"]             = i0[12],
["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, d1["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Rose Field -> Strawberry Field"]         = i0[12],
["Rose Field -> Cactus Field"]             = i0[13],
["Rose Field -> Pumpkin Patch"]            = i0[13],
["Rose Field -> Pine Tree Forest"]         = i0[13],
["Rose Field -> Mountain Top Field"]       = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
["Sunflower Field -> Cactus Field"]        = i0[14],
["Sunflower Field -> Pumpkin Patch"]       = i0[14],
["Sunflower Field -> Pine Tree Forest"]    = i0[14],
["Dandelion Field -> Cactus Field"]        = i0[15],
["Dandelion Field -> Pumpkin Patch"]       = i0[15],
["Dandelion Field -> Pine Tree Forest"]    = i0[15],
["Mushroom Field -> Cactus Field"]         = i0[15],
["Mushroom Field -> Pumpkin Patch"]        = i0[15],
["Mushroom Field -> Pine Tree Forest"]     = i0[15],
["Sunflower Field -> Strawberry Field"]    = i0[3],
["Dandelion Field -> Strawberry Field"]    = i0[5],
["Mushroom Field -> Strawberry Field"]     = i0[5],
["Pineapple Patch -> Cactus Field"]        = i0[16],
["Pineapple Patch -> Pumpkin Patch"]       = i0[16],
["Pineapple Patch -> Pine Tree Forest"]    = i0[16],
["Stump Field -> Sunflower Field"]         = i0[8],
["Stump Field -> Dandelion Field"]         = i0[8],
["Stump Field -> Mushroom Field"]          = i0[8],
["Stump Field -> Blue Flower Field"]       = i0[8],
["Stump Field -> Spider Field"]            = i0[8],
["Stump Field -> Bamboo Field"]            = i0[8],
["Stump Field -> Strawberry Field"]        = i0[8],
["Stump Field -> Pineapple Patch"]         = i0[2],
["Stump Field -> Cactus Field"]            = i0[8],
["Stump Field -> Pumpkin Patch"]           = i0[8],
["Stump Field -> Pine Tree Forest"]        = i0[8],
["Stump Field -> Rose Field"]              = i0[8],
["Stump Field -> Mountain Top Field"]      = i0[8],
["Stump Field -> Coconut Field"]           = i0[8],
["Stump Field -> Pepper Patch"]            = i0[8],
["Coconut Field -> Pepper Patch"]          = i0[2],
["Sunflower Field -> Coconut Field"]       = i0[2],
["Dandelion Field -> Coconut Field"]       = i0[2],
["Mushroom Field -> Coconut Field"]        = i0[2],
["Rose Field -> Coconut Field"]            = i0[2],
["Spider Field -> Coconut Field"]          = i0[2],
["Sunflower Field -> Pepper Patch"]        = i0[2],
["Mushroom Field -> Pepper Patch"]         = i0[2],
}
local Fb = {
["Sunflower Field"]   = { WP.cong_1_sunflower },
["Dandelion Field"]   = i0[17],
["Mushroom Field"]    = i0[17],
["Clover Field"]      = { WP.gan_spawn_chung, d1["Dandelion Field"].pos },
["Spider Field"]      = i0[18],
["Strawberry Field"]  = i0[18],
["Bamboo Field"]      = i0[18],
["Pineapple Patch"]   = i0[19],
["Blue Flower Field"] = { WP.gan_spawn_chung, WP.dau_cong_5, WP.dau_blue_flower_field },
["Cactus Field"]      = i0[20],
["Pumpkin Patch"]     = i0[20],
["Pine Tree Forest"]  = i0[20],
["Rose Field"]        = { WP.cong_1_sunflower, WP.goc_rose_field },
["Mountain Top Field"]= { WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15, WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },
["Stump Field"]       = i0[19],
["Coconut Field"]     = i0[2],
["Pepper Patch"]      = i0[2],
["Ant Field"]         = i0[2],
}
local function Me(Gb, Hb, E6)
local Ib  = 1
local v9 = math.huge
for i, d0 in ipairs(Gb) do
local d = (d0 - Hb).Magnitude
if d < v9 then
v9 = d
Ib  = i
end
end
local Ne = (Hb - E6).Magnitude
if Ne < v9 then
return #Gb + 1
end
return Ib
end
local function w9(U0,d0,r0,k4)
if not U0 or #U0==0 then return {} end
if k4 then
local O4={}
for i=#U0,1,-1 do O4[#O4+1]=U0[i] end
U0=O4
end
local x3={}
for i=Me(U0,d0,r0 or d0),#U0 do
if (U0[i]-d0).Magnitude>Db then x3[#x3+1]=U0[i] end
end
return x3
end
local function Oe(a,b,d0)
local U0=Eb[a.." -> "..b]
local O4=not U0 and Eb[b.." -> "..a]
if not U0 and not O4 then return nil end
return w9(U0 or O4,d0,d1[b] and d1[b].pos,O4)
end
local function Pe(c0,d0)
return w9(Fb[c0],d0,d1[c0] and d1[c0].pos)
end
local function Qe(c0,d0)
local I2=m0:FindFirstChild("SpawnPos")
return w9(Fb[c0],d0,I2 and I2.Value.Position,true)
end
local x1=0
local function G1(h,r,G0,k0,F6,x9,N7,Re,Se)
local J2=x1
local o1=1
local function Y3()
return J2~=x1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or m0.Character~=r.Parent or h.Health<=0 or (k0 and k0())
end
local function O7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function Jb(s1,U0)
local y1,l1=1,false
local P4
if U0 then
P4=U0.Blocked:Connect(function(i) if i>=y1 then l1=true end end)
end
local function t1()
local P7
local Z3=r.Position
local Q4=Z3
local function Kb(b0)
local y9=a0.jumpOrigin
local p=r.Position
if y9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (y9.X-p.X)^2+(y9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(s1) do
y1=i
local q=wp.Position
local a1=i==#s1
local Lb=wp.Action==Enum.PathWaypointAction.Jump
local D0,m1,D5=math.huge,os.clock(),0
local C2,z9=0,0
local Q7=Lb
local E5
local q0=q-r.Position
local G6=s1[i-1] and s1[i-1].Position or Se or Q4
local A9=s1[i+1] and s1[i+1].Position or Re
local Mb=false
local l4=q-G6
local P2=math.sqrt(l4.X^2+l4.Z^2)
if A9 and P2>0.5 and not Lb and not N7 then
local C1=A9-q
local Te=l4.X*C1.X+l4.Z*C1.Z
Mb=Te>0.96*P2*math.sqrt(C1.X^2+C1.Z^2) and math.abs(C1.Y)<6
end
while true do
if Y3() or l1 then return false end
if O7(G0,F6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
P7=P7 or b0
if b0-P7>1.5 then return false end
b3.PreSimulation:Wait()
continue
elseif P7 then
return false
end
local d0=r.Position
local V0=q-d0
local d=math.sqrt(V0.X*V0.X+V0.Z*V0.Z)
local K2=h.FloorMaterial==Enum.Material.Air
local F5=a1 and F6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if Mb and (K2 or math.abs(V0.Y)<5.5) and V0.Y<=3 then
local Nb=-(l4.X*V0.X+l4.Z*V0.Z)/P2
local Ue=math.abs(l4.X*V0.Z-l4.Z*V0.X)/P2
if Nb>=0 and Nb<24 and Ue<=4 then
h:MoveTo(A9)
if a1 then return true end
break
end
end
local R7=false
do
local dx,dz=d0.X-Z3.X,d0.Z-Z3.Z
local t=math.clamp(((q.X-Z3.X)*dx+(q.Z-Z3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-Z3.X-t*dx,q.Z-Z3.Z-t*dz
R7=x*x+z*z<=F5*F5 and (math.abs(V0.Y)<=5.5 or (K2 and V0.Y<0))
end
local R4=q0.X*V0.X+q0.Z*V0.Z<=0
if a1 and K2 and (E5 or R7 or d<=F5 or (R4 and d<=F5+3)) then
E5=E5 or b0
if b0-E5>2 then return false end
h:Move(Vector3.zero,false)
Z3=d0
b3.PreSimulation:Wait()
continue
end
if a1 and (E5 or (R7 and R4)) then
if math.abs(V0.Y)<=5.5 and d<=F5+(N7 and 1.5 or 2) then return true end
E5=nil
end
if (not a1 and R7) or O7(q,F5) then
if Q7 and not K2 and not a1 then
h:MoveTo(s1[i+1].Position)
Kb(b0)
end
break
end
if K2 then
C2,z9=0,0
elseif d<D0-0.45 then
D0,m1,D5=d,b0,0
elseif b0-m1>1.45 then
return false
elseif (D5==0 and b0-m1>0.32) or (D5==1 and b0-m1>0.88) then
C2,z9=(N7 or D5==0) and 0 or o1*0.6,b0+0.25
o1=-o1
D5+=1
Q7=D5==1
end
if b0>=z9 then C2=0 end
local x,z=V0.X,V0.Z
if d<0.5 then
local Ob=s1[i+1] and s1[i+1].Position or G0
x,z=Ob.X-d0.X,Ob.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local G5=math.max(0.001,math.sqrt((x*x+z*z)*(1+C2*C2)))
local S4=Vector3.new((x-z*C2)/G5,0,(z+x*C2)/G5)
h:MoveTo((N7 or a1 or K2) and C2==0 and d>=0.5 and q or d0+S4*math.clamp(d,8,20))
if Q7 and not K2 then
Kb(b0)
Q7=false
end
Z3=d0
b3.PreSimulation:Wait()
end
end
if O7(G0,F6) then h:MoveTo(G0);return true end
return false
end
local ok,x3=pcall(t1)
if (not ok or not x3) and r.Parent and h.Health>0 and J2==x1 and m0.Character==r.Parent then h:Move(Vector3.zero,false) end
if P4 then P4:Disconnect() end
if not ok then warn("BeeField travel",x3) end
return ok and x3
end
if Y3() then return false end
if O7(G0,F6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not x9 then
for H5=1,3 do
if Y3() then return false end
local U0
local ok,s1=pcall(function()
U0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=H5==1 and 8 or 5
})
U0:ComputeAsync(r.Position,G0)
if U0.Status==Enum.PathStatus.Success then return U0:GetWaypoints() end
end)
local Pb=false
if ok and s1 and #s1>0 and not Y3() then
if (s1[#s1].Position-G0).Magnitude>F6 then table.insert(s1,{Position=G0}) end
Pb=Jb(s1,U0)
end
if U0 then U0:Destroy() end
if Pb then return true end
if Y3() then return false end
if not ok or not s1 or #s1==0 then break end
end
end
if Y3() then return false end
return Jb({{Position=G0}},nil)
end
local function B9(h,r,G0,k0)
return G1(h,r,G0,k0,4,false)
end
function a0.climbStump(h,r,k0)
local function H1(q,e4,C9)
if k0() then return false end
n0(y0,"Stump Field • "..e4)
return G1(h,r,q,k0,2.4,not C9,true)
end
local function H6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function I6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if H6(p)==0 then
if not H1(WP.chan_cau_thang_10,"Chân dốc",true) then
if k0() or H6(r.Position)==0 then return false end
end
p=r.Position
end
if H6(p)==1 then
if not H1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (H6(p)==2 and p.X<218 and p.Z>42) then
if not H1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if H6(p)~=2 then return false end
if not H1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for H5=1,2 do
if k0() then return false end
if I6() then return true end
if k0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,G0,T2)
local S7=c0=="Pepper Patch"
local J6=Vector3.new(-365.53,97.8,485.64)
if not S7 and c0~="Coconut Field" then return false end
local J2=x1
local function k0()
return x1~=J2 or T2() or not a0.scriptEnabled or not r.Parent
or m0.Character~=r.Parent or h.Health<=0
end
local function H1(x,y,z,o0)
if k0() then return false end
n0(y0,c0.." • "..o0)
return G1(h,r,Vector3.new(x,y,z),k0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=x1 or p.Y<76 then a0.middleRoot=nil end
if S7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,x1
end
local function Ve()
local D9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Qb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local T0=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then T0=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then T0=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then T0=2 end
for i=T0,#D9 do
local q=D9[i]
if k0() then return false end
n0(y0,c0.." • Bậc đá "..i.."/4")
if not Qb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local T7=Vector3.new(-272,5,318)
if not H1(T7.X,T7.Y,T7.Z,"Chân đá") and (k0() or (r.Position-T7).Magnitude>9) then return false end
n0(y0,c0.." • Bậc đá 1/4")
end
local Z0,m4=os.clock(),-math.huge
local D0,Rb=math.huge,Z0
while not Qb(q) do
if k0() then return false end
local b0=os.clock()
if b0-Z0>5 or (i>1 and r.Position.Y<D9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local V0=q-r.Position
local V1=math.sqrt(V0.X^2+V0.Z^2)
h:MoveTo(q)
if V1<D0-0.5 then D0,Rb=V1,b0 end
local Sb=b0-Rb>=0.35
local h3=V1<22 or (i==1 and V1<=28)
if V0.Y>3 and (h3 or (Sb and V1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-m4>0.32 then
m4=b0
h.Jump=true
if Sb then
n0(y0,c0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
b3.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not Ve() or k0() then return false end
p=r.Position
end
local function We()
if not H1(-328,50,398,"Đến khe đá") or k0() then return false end
n0(y0,c0.." • Nhảy khe đá")
local Tb=Vector3.new(-339,81.5,455)
local Ub=Vector3.new(0,0,1)
local g0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function Vb()
if not k0() then h:Move(Ub,false) end
end
local Xe=pcall(function()
b3:BindToRenderStep(g0,Enum.RenderPriority.Input.Value+1,Vb)
end)
local ok,m2=pcall(function()
local Z0=os.clock()
local m4=Z0-1
local I5,m1,Wb=r.Position.Y,Z0,r.Position.Z
while not k0() do
local b0,d0=os.clock(),r.Position
local z2=h.FloorMaterial~=Enum.Material.Air
if z2 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>I5+1 then I5,m1=d0.Y,b0 end
if d0.Z>Wb+0.8 then Wb,m1=d0.Z,b0 end
if b0-Z0>9 or b0-m1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Tb.X-d0.X)/math.max(5,Tb.Z-d0.Z),-0.85,0.85)
elseif b0-m1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-m1)*7),-0.95,0.95)
end
Ub=Vector3.new(dx,0,1).Unit
Vb()
if z2 and d0.Z>=403 and d0.Z<432 and b0-m4>=0.23 then
m4=b0
h.Jump=true
end
b3.PreSimulation:Wait()
end
return false
end)
if Xe then b3:UnbindFromRenderStep(g0) end
if not ok then warn("BeeField gap",m2) end
if not k0() then h:Move(Vector3.zero,false) end
return ok and m2
end
local K6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
K6=We()
if k0() then return false end
p=r.Position
if not K6 then a0.gapRetry=os.clock()+20 end
end
if K6 and S7 then a0.middleRoot,a0.middleTrip=r,x1 end
local Xb=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not K6 and not Xb and (p.Y<64 or p.Z<385) then
if not H1(-368,50,385,"Cổng 35") then return false end
if not H1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Xb then
if not H1(-423,50,405,"Chân bậc phải") then return false end
end
local function Yb(x,y,z,o0)
n0(y0,c0.." • "..o0)
local r0=Vector3.new(x,y,z)
local Z0,m4=os.clock(),-math.huge
while not k0() do
local b0=os.clock()
local V0=r0-r.Position
local a4=h.FloorMaterial~=Enum.Material.Air
if a4 and math.abs(V0.Y)<3 and V0.X^2+V0.Z^2<=12 then return true end
if b0-Z0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(r0)
if a4 and V0.Y>3 and b0-m4>=0.3 then
m4=b0
h.Jump=true
end
b3.PreSimulation:Wait()
end
return false
end
if not Yb(-427,59.6,419,"Bậc phải") then return false end
if not Yb(-425,71.5,435,"Bậc đầu") then return false end
if not H1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if S7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not H1(-315,71.5,512,"Mép Coconut") then return false end
if not H1(-383,71.5,455,"Chân bậc") then return false end
if not H1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,x1
end
if a0.middleRoot==r then
if (r.Position-J6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not H1(J6.X,J6.Y,J6.Z,"Spirit Bear") then return false end
end
if k0() or h.FloorMaterial==Enum.Material.Air or (r.Position-J6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not H1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not H1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not K6 then
if p.Y>90 and not H1(-385,97.5,483,"Spirit Bear") then return false end
if not H1(-381,71.5,453,"Xuống Coconut") then return false end
if not H1(-332,81.5,452,"Mép bậc") then return false end
end
if k0() then return false end
n0(y0,"→ "..c0)
return G1(h,r,G0,k0,4,false)
end
local function E9(h,r,s1,G0,o0,T2,Ye)
local J2=x1
local function k0()
return J2~=x1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or m0.Character~=r.Parent or h.Health<=0 or (T2 and T2())
end
n0(y0,o0)
if Ye and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,k0) then
if not k0() then task.wait(0.45) end
return false
end
s1={WP.cong_10}
end
if G1(h,r,G0,k0,4,false) then return true end
if k0() then return false end
n0(y0,o0.." • Đổi tuyến")
local Ze=r.Position
for i,p in ipairs(s1 or {}) do
if k0() then return false end
if (r.Position-G0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=Db then continue end
if not G1(h,r,p,k0,4,true,false,s1[i+1] or G0,s1[i-1] or Ze) and not G1(h,r,p,k0,4,false) then break end
end
if k0() then return false end
local U7=G1(h,r,G0,k0,4,false)
if not U7 and not k0() then task.wait(0.4) end
return U7
end
function a0.field()
if a0.autoQuest then return a0.questField or M1[1] end
local b=a0.boost
if b and h0.followBoost and b.base==M1[1] and b.untilTime>os.clock() then return b.name end
return M1[1]
end
function a0.bagTrip(j0,K0,f0)
local A2=not f0
local Y3=false
local function V7()
if Y3 then return true end
if A2 then return false end
local p=j0.Position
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
local Zb=j6.Value
if Zb>0 and G4.Value<Zb then
Y3=true
f2=false
K0:MoveTo(p)
return true
end
return false
end
local function n4(k0)
local Z0=os.clock()
local z2
while not A2 do
if k0() or V7() then return false end
if A2 then break end
local b0=os.clock()
if K0.FloorMaterial~=Enum.Material.Air then
z2=z2 or b0
if b0-z2>=0.35 then break end
else
z2=nil
end
if b0-Z0>=2 then break end
task.wait(0.05)
end
return true
end
return V7,n4,function() A2=true end
end
local function ac()
local c0=a0.field()
return c0,d1[c0]
end
local function J5()
B2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
B2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function af(I1, F9)
I1    = I1    or 3
F9 = F9 or 0.3
for i = 1, I1 do
J5()
task.wait(F9)
end
end
local function bc(K0, u0)
local I2 = m0:FindFirstChild("SpawnPos")
if not I2 then return end
if (I2.Value.Position - D6).Magnitude > 0.1 then return end
local bf = workspace:WaitForChild("HivePlatforms")
for _, o4 in ipairs(bf:GetChildren()) do
if not a0.autoFarm then return end
local T4 = o4:FindFirstChild("PlayerRef")
if T4 and T4.Value == m0.Name then
local L6 = o4:FindFirstChild("Platform")
if L6 then B9(K0, u0, L6.Position, nil) end
return
end
if T4 and T4.Value ~= nil and T4.Value ~= "" then continue end
local L6 = o4:FindFirstChild("Platform")
if not L6 then continue end
if not B9(K0, u0, L6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
af(1, 0.3)
if (I2.Value.Position - D6).Magnitude > 0.1 then
print("✅ Claimed:", o4.Name); return
end
if T4 and T4.Value == m0.Name then
print("✅ Claimed (ref):", o4.Name); return
end
end
end
local function G9(L0)
if L0:IsA("BasePart") then return L0.Position end
if L0:IsA("Model") then
if L0.PrimaryPart then return L0.PrimaryPart.Position end
local bp = L0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, cf = pcall(function() return L0:GetPivot().Position end)
return ok and cf or nil
end
return nil
end
local function cc(L0)
local p4 = L0:FindFirstChild("Owner") or L0:FindFirstChild("Player")
if p4 then
if p4:IsA("ObjectValue") then return p4.Value == m0 end
if p4:IsA("StringValue") then return p4.Value == m0.Name end
if p4:IsA("IntValue") or p4:IsA("NumberValue") then return p4.Value == m0.UserId end
end
local H9 = L0:GetAttribute("Owner") or L0:GetAttribute("UserId")
if H9 ~= nil then
return H9 == m0.Name or H9 == m0.UserId
end
return nil
end
local function df(i1, J0)
local U4 = workspace:FindFirstChild("Gadgets")
if not U4 then return false end
local M6 = K4[J0]
if M6 then
for i = #M6, 1, -1 do
local W7 = M6[i]
if not W7 or not W7.Parent or W7.Parent ~= U4 then
table.remove(M6, i)
else
local d0 = G9(W7)
if d0 and a2(d0, i1) then
return true
end
end
end
if #M6 == 0 then K4[J0] = nil end
end
for _, s in ipairs(U4:GetChildren()) do
if cc(s) == true then
local d0 = G9(s)
if d0 and a2(d0, i1) then
K4[J0] = K4[J0] or {}
if not table.find(K4[J0], s) then
table.insert(K4[J0], s)
end
return true
end
end
end
return false
end
local function ef(K0, u0, i1, J0)
if not H7 then return end
if df(i1, J0) then
L4[J0] = 0
x5[J0]  = nil
return
end
if (L4[J0] or 0) >= ve then return end
local dc = x5[J0]
if dc and os.clock() < dc then return end
local U4 = workspace:FindFirstChild("Gadgets")
if not U4 then return end
local L2 = i1.pos
if (u0.Position - L2).Magnitude > 8 then
local U7 = B9(K0, u0, L2, function()
return not a0.autoFarm or not H7 or a0.field()~=J0 or f2 or K0.Health <= 0
end)
if not U7 then return end
end
local b4 = {}
for _, L0 in ipairs(U4:GetChildren()) do
b4[L0] = true
end
B2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
B2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local X7 = {}
local J3 = os.clock() + 1.0
while os.clock() < J3 do
task.wait(0.1)
if not u0 or not u0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(K0,u0) then break end
for _, L0 in ipairs(U4:GetChildren()) do
if not b4[L0] and cc(L0) ~= false then
local d0 = G9(L0)
if d0 and a2(d0, i1) and (d0 - u0.Position).Magnitude <= 18 then
table.insert(X7, L0)
end
end
end
if #X7 > 0 then break end
end
if #X7 > 0 then
K4[J0]      = X7
L4[J0] = 0
x5[J0]  = nil
else
L4[J0] = (L4[J0] or 0) + 1
x5[J0]  = os.clock() + we
end
end
local K5      = {}
local Y7 = true
local ec = nil
for _,t in ipairs(K3) do if not c1.extra[t.id] then x7[t.id]=t.name end end
local L5 = a9
local q4={}
do
local M2=setmetatable({},{__mode="k"})
local ff={10,45,math.huge}
local function I4(t)
local a=M2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or t9(t)~=a.id then
M2[t]=nil
return nil
end
end
return a
end
function q4.allowed(t,b0)
if not t or t.Parent~=L5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=I4(t)
if a and b0<a.untilTime then return false end
local I9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if I9 and I9:IsA("Decal") then
if I9.Transparency>=0.99 then
local k4=t:FindFirstChild("BackDecal")
if not k4 or not k4:IsA("Decal") or k4.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function q4.mark(t,r4)
if t.Parent~=L5 then return end
local a=I4(t) or {id=t9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=r4 and math.huge or os.clock()+ff[math.min(a.tries,3)]
M2[t]=a
end
function q4.remove(t) M2[t]=nil end
end
local function gf()
table.clear(K5)
local J0 = a0.field()
if not J0 then return end
local i1 = d1[J0]
if not i1 then return end
for _, P0 in ipairs(L5:GetChildren()) do
if P0.Name == "C" and P0:IsA("BasePart") and a2(P0.Position, i1) then
K5[P0] = true
end
end
Y7 = false
end
a0.connect(L5.ChildAdded,function(P0)
if P0.Name ~= "C" or not P0:IsA("BasePart") then return end
local J0 = a0.field()
if not J0 then return end
local i1 = d1[J0]
if i1 and a2(P0.Position, i1) then
K5[P0] = true
end
end)
a0.connect(L5.ChildRemoved,function(P0)
K5[P0] = nil
a0.decals[P0]=nil
q4.remove(P0)
end)
local z0={}
e4="Misc"
local function hf()
local V4,l1,s4={}, {}, {}
local M5={}
local J9=db
local R0,m1,D0,fc,t4,N6,h1,gc=nil,0,math.huge,0,nil,{},0,0
local Z7=0
local function D1(p) return Vector3.new(p.X,0,p.Z) end
local function u1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local N5,u4,U2={},{},{}
local O6=setmetatable({},{__mode="k"})
local i3=setmetatable({},{__mode="k"})
local N0,j3
local function a8(p,b0,j1)
for _,b in ipairs(u4) do
if j1 and b.plant==j1 then return b end
end
local b={p=p,t=b0,plant=j1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(u4,b)
return b
end
local function jf(x,p,b0)
if i3[x] then return i3[x] end
local n2,W1=nil,math.huge
for j1,L2 in pairs(U2) do
local d=u1(p,L2)
if d<12 and d<W1 and math.abs(L2.Y-p.Y)<40 then
n2,W1=j1,d
end
end
if n2 then i3[x]=a8(U2[n2],b0,n2);return i3[x] end
for _,b in ipairs(u4) do
local d=u1(p,b.p)
if math.abs((N5[x] or b0)-b.t)<1.4 and d<W1 and d<(b.plant and 40 or 22) then
n2,W1=b,d
end
end
i3[x]=n2 or a8(p,b0,nil)
return i3[x]
end
local v4=setmetatable({},{__mode="k"})
local hc=0
local b8,ic=true,0
local function kf(b0)
for x,Q3 in pairs(v4) do
local Q4=Q3.origin
if not x.Parent then
v4[x]=nil
elseif not x:IsDescendantOf(Q3.plant) or u1(x.Position,Q4)>3.5
or x.Position.Y-Q4.Y>3.5 then
V4[x]="petal"
N5[x]=b0
v4[x]=nil
i3[x]=a8(Q3.center,b0,Q3.plant)
end
end
end
local function lf(b0)
if b0<hc then return end
hc=b0+0.10
kf(b0)
for i=#u4,1,-1 do
if b0-u4[i].t>12 then table.remove(u4,i) end
end
if not b8 and b0<ic then return end
b8=false
ic=b0+2
local jc=workspace:FindFirstChild("Happenings")
local e2=jc and jc:FindFirstChild("PoppablePlants")
if not e2 then
for j1 in pairs(U2) do l1[j1]=nil end
table.clear(U2)
return
end
for _,j1 in ipairs(e2:GetChildren()) do
if j1.Name=="Bloom" then
local L2=j1:FindFirstChild("Pistil") or j1:FindFirstChild("Stem")
if L2 and L2:IsA("BasePart") then
U2[j1]=L2.Position
for _,B0 in ipairs(j1:GetDescendants()) do
if B0.Name=="Petal" and B0:IsA("BasePart") and not v4[B0] and not V4[B0] then
v4[B0]={origin=B0.Position,center=L2.Position,plant=j1}
end
end
end
end
end
for j1,p in pairs(U2) do
if j1.Parent~=e2 or not (j1:FindFirstChild("Pistil") or j1:FindFirstChild("Stem")) then
a8(p,b0,j1)
U2[j1]=nil;l1[j1]=nil
end
end
end
local function mf(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(L5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(J9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local c8=setmetatable({},{__mode="k"})
local kc={}
local nf={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function lc(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local v0=x
local W4=false
for _=1,4 do
if not v0 or v0==J9 or v0==workspace or v0.Name=="Crosshairs" then break end
for _,g0 in ipairs(nf) do
local F0=v0:GetAttribute(g0)
local X4=v0:FindFirstChild(g0)
if X4 and X4:IsA("ValueBase") then
local v=X4.Value
if v==nil or not (v==m0 or v==m0.Character or v==m0.Name or tonumber(v)==m0.UserId) then return false end
W4=true
end
if F0~=nil then
if F0~=m0.Name and tonumber(F0)~=m0.UserId then return false end
W4=true
end
end
if W4 then return true end
v0=v0.Parent
end
return true
end
local function mc(x)
if c8[x] then return end
local b0=os.clock()
local f0=n5(x) or "_"
local e2=kc[f0]
local y1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if y1~=1 and y1~=2 and y1~=3 then y1=nil end
if not e2 or b0-e2.time>1.5 or e2.n>=3 or (y1 and e2.used[y1]) then
e2={time=b0,n=0,used={}}
kc[f0]=e2
end
if not y1 then
y1=1
while e2.used[y1] do y1+=1 end
end
e2.used[y1]=true
e2.n+=1
c8[x]={index=y1,group=e2}
end
local function P6(x)
local k=mf(x)
if k=="effect" then M5[x]=true
elseif k then
if k=="precise" and lc(x) then mc(x) end
V4[x]=k;N5[x]=os.clock()
end
end
local function d8(x)
O6[x]=nil;i3[x]=nil;M5[x]=nil;V4[x]=nil;l1[x]=nil;N6[x]=nil;N5[x]=nil;c8[x]=nil
end
local O5={}
local F7={Bubbles=true,Crosshairs=true,Petals=true,Warnings=true,Particles=true,Happenings=true}
local function e8(j0)
local P5=O5[j0]
if not P5 then return end
P5[1]:Disconnect()
P5[2]:Disconnect()
O5[j0]=nil
end
local function nc(j0)
if not F7[j0.Name] then
if j0:IsA("BasePart") then P6(j0) end
return
end
if O5[j0] or j0.Parent~=workspace then return end
if j0.Name=="Particles" then J9=j0 end
local Q5=j0.Name=="Happenings"
local function oc(x)
if not x:IsA("BasePart") then return end
if Q5 then
local p=x.Parent
while p and p~=j0 do
if p.Name=="Bloom" then b8=true;return end
p=p.Parent
end
end
P6(x)
end
local function of(x)
if Q5 and (U2[x] or v4[x] or x.Name=="Pistil" or x.Name=="Stem" or x.Name=="PoppablePlants") then b8=true end
d8(x)
end
O5[j0]={j0.DescendantAdded:Connect(oc),j0.DescendantRemoving:Connect(of)}
for _,x in ipairs(j0:GetDescendants()) do oc(x) end
end
a0.connect(workspace.ChildAdded,nc)
a0.connect(workspace.ChildRemoved,function(j0)
if O5[j0] then
e8(j0)
for _,f8 in ipairs({V4,M5,l1,U2,v4}) do
for x in pairs(f8) do
if not x:IsDescendantOf(workspace) then
d8(x);U2[x]=nil;v4[x]=nil
end
end
end
end
d8(j0)
end)
for _,x in ipairs(workspace:GetChildren()) do nc(x) end
O1.Destroying:Connect(function()
for j0 in pairs(O5) do e8(j0) end
table.clear(V4);table.clear(M5);table.clear(l1);table.clear(N5);table.clear(U2);table.clear(u4)
end)
local f8={}
local function pc(p,r)
local i=#s4+1
local q0=f8[i]
if not q0 then q0={};if i<=64 then f8[i]=q0 end end
q0.p=D1(p);q0.r=r
s4[i]=q0
end
local function pf(d0,b0)
if b0<Z7 then return end
Z7=b0+0.075
table.clear(s4)
if h0.mobs then
for _,m in ipairs(F4:GetChildren()) do
local B0=m:IsA("BasePart") and m or M7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if B0 and (not h or h.Health>0) and math.abs(B0.Position.Y-d0.Y)<20 and u1(B0.Position,d0)<170 then
pc(B0.Position,h0.gap+1.5)
end
end
end
if h0.red then
for x in pairs(M5) do
if not x.Parent then M5[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local y3=math.max(s.X,s.Z)
if y3<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local Y4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if Y4<=3 then
pc(x.Position,y3/2+2.5)
end
end
end
end
local function Q6(p)
local v=math.huge
for _,h in ipairs(s4) do v=math.min(v,u1(p,h.p)-h.r) end
return v
end
local function w4(a,b)
if #s4==0 then return true end
local v=D1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(s4) do
local t=math.clamp(D1(h.p-a):Dot(v)/d,0,1)
if u1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function v3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and a2(p,f)
end
local function go(h,p,b0)
if not t4 or u1(t4,p)>0.8 or b0-fc>0.32 then
h:MoveTo(p); fc=b0; t4=p
end
end
function z0.escape(h,j0,f)
local b0,d0=os.clock(),j0.Position
pf(d0,b0)
if Q6(d0)>=0 then return false end
local p1,W1=d0,Q6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if v3(p,f) then
local m=math.min(4,Q6(p))-r*0.06
if m>W1 and Q6(d0:Lerp(p,0.5))>=Q6(d0)-0.1 then p1,W1=p,m end
end
end
if W1>1 then break end
end
R0=nil; go(h,p1,b0)
n0(y0,"Né nguy hiểm")
n0(ui.live,"Đang né  ·  "..#s4.." vùng")
return true
end
local S0,K9
local function qc()
S0=nil
N0=nil;j3=nil;R0=nil;t4=nil;Z7=0
table.clear(l1);table.clear(N6);h1=0
end
z0.reset=qc
a0.avoidDuringMove=function(h,r)
if not h0.mobs and not h0.red then return false end
local _,f0=n5(r)
return z0.escape(h,r,f0)
end
function z0.tokenTurn()
if j3 then j3=nil end
end
function z0.safe(d0,p)
return not (h0.mobs or h0.red) or w4(d0,p)
end
local x4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function qf(x,p,d0,a4,b0)
local a=O6[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
O6[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local Y4=p.Y-a4
if a.landing and a.player and b0-a.sampleTime<0.45 then
local N2=D1(d0-a.player)
local w2=D1(a.landing-a.player)
local L9=N2:Dot(N2)
if L9>0.0001 and L9<400 then
local u=math.clamp(w2:Dot(N2)/L9,0,1)
if (w2-N2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local rf=math.clamp(Y4/math.max(12,-a.v.Y),0,0.42)
local R6=D1(a.v)*rf
if R6.Magnitude>9 then R6=R6*(9/R6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+R6,a.v.Y
end
local rc
local R5={}
local function sf(f)
local S5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if S5 and a0.questField==S5.field and f==d1[S5.field] then
return true,S5.mode,S5.colors,S5.key
end
return h0.petal,h0.petalMode,h0.petalColors,nil
end
function z0.step(h,r,f,tf)
local S6,P1,z3,Q5=sf(f)
if Q5~=rc then
N0=nil;j3=nil;Z7=0;rc=Q5
end
z0.preferred=nil
if not (h0.mobs or h0.red or S6 or h0.precise or h0.bubble) then
if R0 or N0 then qc() end
return false
end
local d0,b0=r.Position,os.clock()
local M9=K9 or b0
local G6=S0 and b0-K9<0.25 and u1(d0,S0)<20 and S0 or d0
S0,K9=d0,b0
local N2=D1(d0-G6)
local function uf(p,x)
local Z0=math.clamp(((N5[x] or M9)-M9)/math.max(0.001,b0-M9),0,1)
local t=math.clamp(D1(p-G6):Dot(N2)/math.max(0.001,N2:Dot(N2)),Z0,1)
return u1(G6+N2*t,p)<1.75
end
local function R4(q,Z4,y5)
local L3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local J1=q+Z4*L3
if v3(J1,f) and w4(d0,J1) and (not y5 or y5(d0,J1)) then return J1 end
L3*=0.5
end
return q
end
if S6 then lf(b0) else N0=nil;j3=nil end
if (h0.mobs or h0.red) and z0.escape(h,r,f) then return true end
if not (h0.mobs or h0.red) then table.clear(s4) end
if not h0.precise and not S6 and not h0.bubble then return false end
if h1>0 and b0-gc>5 then table.clear(N6);h1=0 end
if j3 and b0-j3>1.2 then j3=nil end
local T6,p1,z1,T5=math.huge
local o2,r0=0,nil
local U6,V6=nil,math.huge
local g8,h8=nil,math.huge
local N9=false
table.clear(R5)
for x,k in pairs(V4) do
if not x.Parent then d8(x);continue end
if k=="petal" then
if not S6 or j3 or x.Transparency>=0.99 then continue end
local p=x.Position
local a4=f and f.pos.Y or d0.Y-3
if p.Y<a4-5 or p.Y>a4+85 or not v3(Vector3.new(p.X,a4,p.Z),f) then continue end
local J4=P1~=1 and z3[tostring(ui.petalColor(x.Color))]
if P1==3 and not J4 then continue end
local b=jf(x,p,b0)
if N0 and b~=N0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=qf(x,p,d0,a4,b0)
if not q then continue end
if not v3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local g1=O6[x]
if g1.axis then
local i8=D1(g1.point-d0)
if i8:Dot(g1.axis)<=0 or b0>=g1.deadline then
g1.done=true
continue
end
if g1.refine and b0>g1.started+0.015 then
g1.refine=false
local j8=D1(q-d0)
if b0-g1.started<0.18 and i8.Magnitude>3.5
and j8:Dot(g1.axis)>0.7*j8.Magnitude and w4(d0,q) then
g1.point=q
g1.axis=j8*(1/math.max(0.001,j8.Magnitude))
end
end
q=g1.point
end
if u1(d0,q)<=2.2 then
g1.done=true
continue
end
g1.landing,g1.player,g1.sampleTime=q,d0,b0
if N0==b then o2+=1 end
if (l1[x] or 0)>b0 then continue end
if not w4(d0,q) then continue end
local d=u1(d0,q)
local Z1=P1==2 and J4==true
if (Z1 and not N9) or (Z1==N9 and d<T6) then
T6,p1,z1,T5,N9=d,x,k,b,Z1
local Z4=g1.axis or (D1(q-d0)*(1/d))
r0=R4(q,Z4)
end
continue
end
if not h0[k] then continue end
local p=x.Position
if not v3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=u1(d0,p)
if k=="precise" then
if not lc(x) then
table.insert(R5,p)
continue
end
mc(x)
if h0.preciseLast and c8[x].index~=3 then
table.insert(R5,p)
continue
end
if N6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>h0.radius and R0~=x and not (h1>0 and h1<3) then continue end
elseif k=="bubble" then
if d>h0.radius then continue end
else continue end
if (l1[x] or 0)>b0 then continue end
if uf(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
N6[x]=true;h1=h0.preciseLast and 3 or h1%3+1;gc=b0
end
l1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not w4(d0,p) then continue end
if k=="precise" then
if d<h8 then g8,h8=x,d end
elseif d<V6 then U6,V6=x,d end
end
if N0 then
if o2>0 then N0.empty=nil else N0.empty=N0.empty or b0 end
if (N0.empty and b0-N0.empty>=0.38) or b0-N0.t>12 then
N0=nil;j3=b0;p1=nil
end
end
if g8 then
p1,z1,T5,r0=g8,"precise",nil,g8.Position
if #R5>0 then
local function k8(a,b)
local M0=D1(b-a)
for _,p in ipairs(R5) do
local u=math.clamp(D1(p-a):Dot(M0)/math.max(0.001,M0:Dot(M0)),0,1)
if u>0 and u1(a+M0*u,p)<3.2 then return false end
end
return true
end
if not k8(d0,r0) then
local M0=D1(r0-d0)
local C2=Vector3.new(-M0.Z,0,M0.X)*(1/math.max(1,M0.Magnitude))
local O9,sc=nil,math.huge
for _,p in ipairs(R5) do
for _,w2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+C2*w2
local P2=u1(d0,q)+u1(q,r0)
if P2<sc and v3(q,f) and w4(d0,q) and w4(q,r0)
and k8(d0,q) and k8(q,r0) then O9,sc=q,P2 end
end
end
if O9 then r0=O9 else R0=nil;t4=nil;return false end
else
r0=R4(r0,D1(r0-d0)*(1/math.max(0.001,h8)),k8)
end
else
r0=R4(r0,D1(r0-d0)*(1/math.max(0.001,h8)))
end
else
if U6 and (not p1 or V6<T6) then
p1,z1,T5,r0,T6=U6,"bubble",nil,R4(U6.Position,D1(U6.Position-d0)*(1/math.max(0.001,V6))),V6
end
if p1 or N0 then
local y4,n,Z1=z0.bestToken(r,f,tf)
if Z1 and (not p1 or u1(d0,y4.Position)<=T6) then
z0.preferred={y4,n}
R0=nil;t4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not p1 then
R0=nil
if S6 and (Q5 or h0.digBloom) and not N0 and not j3 and f then
local j1,tc,n2=nil,nil,math.huge
for l8,L2 in pairs(U2) do
local q=Vector3.new(L2.X,d0.Y,L2.Z)
local d=u1(d0,q)
if not l8.Parent or d>h0.radius or d>=n2 or not v3(q,f) or not w4(d0,q) then continue end
local uc=false
for _,b in ipairs(u4) do if b.plant==l8 then uc=true;break end end
if not uc and (l1[l8] or 0)<=b0 then j1,tc,n2=l8,q,d end
end
if j1 then
if z0.tree~=j1 or n2<z0.treeBest-0.6 then
z0.tree,z0.treeBest,z0.treeAt=j1,n2,b0
elseif b0-z0.treeAt>(n2<=4 and 12 or 2) then
l1[j1]=b0+5;z0.tree=nil;return false
end
n0(y0,"Đào cây Petal")
if n2>4 then go(h,tc,b0)
else a0.digBloomOnce(b0) end
return true
end
end
z0.tree=nil;t4=nil
return false
end
if T5 then N0=T5 end
if T5 then
local g1=O6[p1]
if not g1.axis then
local Z4=D1(g1.landing-d0)
g1.axis=Z4*(1/math.max(0.001,Z4.Magnitude))
g1.point=g1.landing
g1.started=b0
g1.refine=g1.v.Magnitude<0.01
g1.deadline=b0+math.clamp(Z4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
R0=p1
n0(y0,"Petal • "..math.floor(u1(d0,r0)).." stud")
go(h,r0,b0)
return true
end
local d=u1(d0,p1.Position)
if R0~=p1 or d<D0-0.6 then R0=p1;m1=b0;D0=d
elseif b0-m1>1.15 then l1[p1]=b0+1.2;R0=nil;t4=nil;return false end
n0(y0,x4[z1].." • "..math.floor(d).." stud")
go(h,r0,b0)
return true
end
end
hf()
do
local X1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local f0,r0,a1,y1,w0,P9=nil,nil,nil,0,0,0
local function V1(a,b)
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
if V1(a1,p)>1 then a1,w0=p,b0 end
if V1(p,r0)>o1 and b0-w0<0.65 and z0.safe(p,r0) then
if b0-P9>0.45 then h:MoveTo(r0);P9=b0 end
return
end
r0=nil
end
for _,C6 in ipairs({0.29,0.15}) do
for _=1,#X1 do
y1=y1%#X1+1
local w2=X1[y1]
local q=Vector3.new(f.pos.X+w2[1]*f.sizeX*C6,p.Y,f.pos.Z+w2[2]*f.sizeZ*C6)
if V1(p,q)>o1+1 and a2(q,f) and z0.safe(p,q) then
r0,a1,w0,P9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function m8(u0,i1,vf)
if Y7 then gf() end
local b0,d0=os.clock(),u0.Position
local D0,vc,Z1,V1=nil,nil,false,math.huge
for P0 in pairs(K5) do
if not P0.Parent then K5[P0]=nil;continue end
if P0==vf or not q4.allowed(P0,b0) then continue end
local p=P0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if Z1 and d>=V1 then continue end
local id=t9(P0)
local Q9=id~=nil and h6[id]==true
if (Z1 and not Q9) or (Z1==Q9 and d>=V1) then continue end
if a2(p,i1) and z0.safe(d0,p) then
D0,vc,Z1,V1=P0,id,Q9,d
end
end
if D0 then return D0,x7[vc] or (Z1 and "⭐" or "🍯"),Z1 end
return nil,nil,false
end
z0.bestToken=m8
local function wf()
local R9={}
local function a5(v) return Vector3.new(v.X,0,v.Z) end
local function xf(p,G0,c0)
local S9=G0.Y-p.Y
local T9=a5(G0-p).Magnitude
if T9<45 or T9>1100 then return nil end
if S9<=-32 then return "Glide" end
if c0=="Hive" or S9<24 then return nil end
local wc=workspace:FindFirstChild("Toys")
if not wc then return nil end
local D0,o4,W1=nil,nil,math.huge
for _,q3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local p2=wc:FindFirstChild(q3)
local C0=p2 and p2:FindFirstChild("Platform")
if not C0 or not C0:IsA("BasePart") then continue end
local N2=a5(C0.Position-p).Magnitude
local I6=C0.Position.Y-p.Y
if I6>22 or I6< -32 or N2>330 then continue end
local yf=a5(G0-C0.Position).Magnitude
local U9=N2+math.abs(I6)*2+yf*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and q3=="Red Cannon" then U9-=80 end
if U9<W1 and (N2<T9 or S9>70) then
D0,o4,W1=q3,C0,U9
end
end
return D0,o4
end
local function C9(h,r,C0,k0)
local function V9() return not C0.Parent or k0() end
if not G1(h,r,C0.Position,V9,3,false) or V9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not V9() and a5(C0.Position-r.Position).Magnitude<6 and math.abs(C0.Position.Y-r.Position.Y)<7
end
local function zf(h,r,G0,c0,W6,k0)
local Z0=os.clock()
local Q4=r.Position
local K2,U5=false,false
local z2
if W6 then J5() else h:Move(a5(G0-Q4).Unit,false);h.Jump=true end
while not k0() and os.clock()-Z0<32 do
local V5=os.clock()-Z0
local p,v=r.Position,r.AssemblyLinearVelocity
local V0=a5(G0-p)
local X6=h.FloorMaterial==Enum.Material.Air
if X6 and (not W6 or p.Y-Q4.Y>7 or v.Y>30) then K2=true end
if not K2 and V5>(W6 and 2.4 or 0.9) then break end
if K2 and not X6 then
z2=z2 or os.clock()
if os.clock()-z2>0.12 then break end
else z2=nil end
if K2 and X6 then
local Y4=p.Y-G0.Y
local xc=a5(v)
local Af=v.Y< -1
local Bf=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,Y4)))/workspace.Gravity
local Cf=(V0-xc*Bf).Magnitude
local Df=W6 and Y4>0 and Cf<27 and V0.Magnitude>12
if not U5 and Af and Y4>6 and not Df and not x2:GetFocusedTextBox() then
U5=true
B2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
B2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
n0(y0,"Dù • "..c0)
end
if U5 or not W6 then
local S4=V0-xc*0.14
h:Move(S4.Magnitude>2 and S4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return K2
end
function a0.airTravel(h,r,G0,c0,T2)
if not h0.air or os.clock()<(R9[c0] or 0) then return end
local function k0()
return not a0.scriptEnabled or not h0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or m0.Character~=r.Parent or T2()
end
if k0() or x2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local P1,C0=xf(r.Position,G0,c0)
if not P1 then return end
R9[c0]=os.clock()+25
local ok,yc=pcall(function()
n0(y0,C0 and ("Đến "..P1) or ("Bay về "..c0))
if C0 and not C9(h,r,C0,k0) then return false end
if k0() or x2:GetFocusedTextBox() then return false end
return zf(h,r,G0,c0,C0~=nil,k0)
end)
R9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",yc) end
if not k0() and (not ok or not yc) then y0.Text="Chuyển sang đường bộ" end
end
end
wf()
local function zc(G0)
local E0=workspace:FindFirstChild("Balloons")
local b1=E0 and E0:FindFirstChild("HiveBalloons")
if not b1 then return nil end
local W9,Y6=0,false
for _,b in ipairs(b1:GetChildren()) do
local j0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not j0 then Y6=true; continue end
local V0=j0.Position-G0
if math.abs(V0.X)>14 or math.abs(V0.Z)>28 then continue end
local o0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
o0=o0:FindFirstChild(c0)
if not o0 then return nil end
end
local L1=o0.Text:gsub("<.->",""):match("^[^/]+") or ""
local n8=L1:match("[%d%.,]+")
if not n8 then return nil end
local V2=tonumber((n8:gsub("%D","")))
if not V2 then return nil end
W9+=V2
end
if Y6 and W9==0 then return nil end
return W9
end
local function Ef(b5,R2,V2,b0,A3)
if b5>0 then return false,nil end
if not R2 then return true,nil end
if V2~=0 then return false,nil end
A3=A3 or b0
return b0-A3>=3,A3
end
local function X9()
local pg=m0:FindFirstChildOfClass("PlayerGui")
local q2=pg and pg:FindFirstChild("ScreenGui")
local K1=q2 and q2:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox")
if not r1 or not K1.Visible then return nil end
local I0=r1.Text:lower()
if I0:find("stop making honey",1,true) then return "running" end
if I0:find("make honey",1,true) then return "start" end
end
local W2 = false
do
local Ac=game:GetService("ReplicatedStorage")
local c5,o8,M2,Y9,Z9
local function Bc(c0)
local L0=Ac:FindFirstChild(c0) or Ac:FindFirstChild(c0,true)
if not L0 or not L0:IsA("ModuleScript") then return end
local ok,Cc=pcall(require,L0)
if ok and type(Cc)=="table" then return Cc end
end
local function W5(L0,Z6,g0)
if not L0 or type(L0[Z6])~="function" then return end
local ok,v
if g0==nil then ok,v=pcall(L0[Z6]) else ok,v=pcall(L0[Z6],g0) end
if ok and type(v)=="table" then return v end
if g0==nil then ok,v=pcall(L0[Z6],L0) else ok,v=pcall(L0[Z6],L0,g0) end
if ok and type(v)=="table" then return v end
end
local function Dc()
local F0=workspace:FindFirstChild("OsTime")
local n=F0 and tonumber(F0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function Ff()
local b0=os.clock()
if not Y9 or b0-Y9>15 then
Y9=b0
c5=c5 or Bc("ClientStatCache")
end
if h0.followBoost and not o8 and (not Z9 or b0-Z9>15) then
Z9=b0
o8=Bc("BuffTileModule")
end
local k1=W5(c5,"Get") or (c5 and c5.ToyTimes and c5) or {}
local I1=k1.ToyTimes
if type(I1)~="table" then I1=W5(c5,"Get","ToyTimes") end
if type(I1)=="table" and I1.ToyTimes then I1=I1.ToyTimes end
if type(I1)=="table" and not I1.CoreStats and not I1.Eggs then M2=I1 else M2=nil end
return k1
end
local function p8(e)
if not e.pad then return end
local j0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
if not j0 or (j0.Position-e.pad.Position).Magnitude>6 then return end
local q2=pg:FindFirstChild("ScreenGui")
local K1=q2 and q2:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox")
if not r1 or not K1.Visible then return end
local I0=r1.Text:lower():gsub("<[^>]+>","")
local c0=e.name:lower()
if not I0:find(c0,1,true) or I0:find("ticket") or I0:find("cost") or I0:find("buy") then return end
if c0=="field booster" and (I0:find("blue") or I0:find("red")) then return end
local h,m,s=I0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=I0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local Gf,Hf,If=I0:match("(%d+)%s*h"),I0:match("(%d+)%s*m"),I0:match("(%d+)%s*s")
local B3=(tonumber(Gf) or 0)*3600+(tonumber(Hf) or 0)*60+(tonumber(If) or 0)
if B3>0 then return B3 end
if I0:find("%d") or I0:find("wait") or I0:find("cooldown") or I0:find("require") then return end
if I0:find("use "..c0,1,true) or I0:find("use the "..c0,1,true) then return 0 end
end
local function Jf(q0,b0)
local Y1=p8(q0)
if Y1 and Y1<=3600 then
q0.wealthUntil=b0+Y1
elseif not q0.wealthUntil then
q0.wealthUntil=b0+math.max(0,3600-time())
end
local w0=M2 and M2[q0.name]
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if w0 and w0>1e12 then w0=w0/1000 end
if w0 and w0>b0-3600 and w0<=b0 and w0>(q0.wealthStamp or 0) then
q0.wealthStamp=w0
if not Y1 then q0.wealthUntil=math.max(q0.wealthUntil,w0+3600) end
end
return math.clamp(math.ceil(q0.wealthUntil-b0),0,3600)
end
local function i8(q0,p2,b0)
if q0.name=="Wealth Clock" then return Jf(q0,b0) end
if not p2 or p2:FindFirstChild("CostType") or p2:FindFirstChild("CostAmount") then return end
local Ec=p2:FindFirstChild("Cooldown")
local q8=Ec and tonumber(Ec.Value)
if not q8 or q8<=0 then return end
local Y1=p8(q0)
if Y1 and Y1>0 and Y1<=q8+1 then q0.observedUntil=b0+Y1 end
if q0.observedUntil and q0.observedUntil>b0 then return math.ceil(q0.observedUntil-b0) end
local w0=M2 and M2[q0.name]
if w0==nil then
local b1=m0:FindFirstChild("ToyTimes")
local v=b1 and b1:FindFirstChild(q0.name)
if v then w0=v.Value elseif M2 then return 0
elseif q0.knownUntil and q0.knownUntil>b0 then return math.ceil(q0.knownUntil-b0)
elseif Y1==0 then return 0 else return end
end
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if not w0 then return end
if w0==0 then return 0 end
if w0>1e12 then w0=w0/1000 end
if w0<1000000000 or w0>b0+10 then return end
q0.knownUntil=q8+w0
return math.max(0,math.ceil(q0.knownUntil-b0))
end
local function Fc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function r8(t,b0)
if type(t)~="table" then return end
local J1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local Z0=tonumber(t.TimerStart or t.StartTime or t.Start)
local B3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not J1 and Z0 and B3 then J1=Z0+B3 end
if J1 and J1>b0 and J1<b0+86400 then return J1 end
if Z0 and B3 and Z0>0 and Z0<1000000000 and B3>0 and B3<=86400 then
local s8=workspace:FindFirstChild("ServerTime")
local t0=s8 and tonumber(s8.Value)
if t0 and t0>=Z0 and t0<Z0+B3 then return b0+Z0+B3-t0 end
end
end
local function Kf(k1,b0)
local C1={}
for c0 in pairs(d1) do
local o0=c0.." Boost"
local p0=type(k1.FieldBoosts)=="table" and k1.FieldBoosts[c0]
local t8=k1.ActiveBuffs or k1.Buffs
local J1=r8(p0,b0) or r8(type(t8)=="table" and t8[o0],b0)
if not J1 and o8 then
local X2=W5(o8,"GetBuffTile",o0)
J1=r8(X2,b0) or r8(X2 and X2.Timer,b0)
end
if J1 then C1[c0]=J1 end
end
return C1
end
local C3={}
local function S3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(Ff)
if ok then a0.machineStats=p0 else M2=nil end
a0.readingStats=false
end)
end
local k1=a0.machineStats or {}
local b0=Dc()
local b1=workspace:FindFirstChild("Toys")
local z5=false
for _,q0 in ipairs(ui.stations) do
local p2=b1 and b1:FindFirstChild(q0.name)
local C0=p2 and p2:FindFirstChild("Platform")
q0.pad=C0 and C0:IsA("BasePart") and C0 or nil
local cd=p2 and p2:FindFirstChild("Cooldown")
q0.free=p2 and (q0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not p2:FindFirstChild("CostType") and not p2:FindFirstChild("CostAmount")
q0.left=i8(q0,p2,b0)
q0.sample=os.clock()
z5=z5 or q0.left~=nil
local s0=Fc(q0.left)
if not q0.pad and q0.name~="Wealth Clock" then s0="Thiếu máy"
elseif q0.pad and not q0.free then s0="Bỏ qua"
elseif (q0.left or 0)==0 and (q0.retry or 0)>os.clock() then s0="Thử lại sau"
elseif q0.left==nil then s0=a0.usingStation==q0 and "Đang kiểm tra" or "Cần đến máy" end
n0(q0.clock,s0)
q0.clock.TextColor3=s0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if h0.followBoost then
local ok,t8=pcall(Kf,k1,b0)
if ok then C3=t8 end
end
if a0.boost and (not h0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=M1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..Fc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not z5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not h0.autoBooster and not h0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function q1(I0)
a0.note=I0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=I0
end
local function R2()
local q2=pg:FindFirstChild("ScreenGui")
local K1=q2 and q2:FindFirstChild("ActivateButton")
if K1 and K1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if h0[e.key] and h0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if R2() then
local ok,Y2=pcall(S3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
q1("Không đọc được cooldown")
if not a0.stationError then warn(Y2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local T3=0
local function Gc(e)
return h0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not x2:GetFocusedTextBox() and p8(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function Hc(e)
if not Gc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return h0[e.master] and not (e.booster and a0.boost and h0.followBoost)
end
local function aa()
local t1=a0.oneShot
if not t1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
q1("Use All • Đã xác nhận "..t1.ok.."/"..t1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then aa();return end
if a0.usingStation then q1("Đang sử dụng máy, hãy đợi hoàn tất");return end
S3()
local t1={pending={},total=0,ok=0}
local Y0=0
for _,e in ipairs(ui.stations) do
if h0[e.key] then Y0+=1 end
if Gc(e) then t1.pending[e]=true;t1.total+=1 end
end
if t1.total==0 then
q1(Y0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=t1
ui.once.Text="Dừng Use All"
T3=0
end)
local function n2(r)
if W2 or a0.usingStation or os.clock()<T3 then return end
if f2 and a0.autoFarm then return end
if not a0.autoFarm and X9()=="running" then return end
local D0,V1=nil,math.huge
for _,e in ipairs(ui.stations) do
if Hc(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<V1 then D0,V1=e,d end
end
end
if not D0 and a0.oneShot then aa() end
return D0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return n2(r)~=nil
end
local function g2(e)
if x2:GetFocusedTextBox() then return false end
return p8(e)==0
end
function a0.visitStation(h,r)
local e=n2(r)
if not e then return false end
local C0,J2,r3=e.pad,x1,M1[1]
local ba=false
local t1=a0.oneShot
local function u8()
return J2~=x1 or not a0.scriptEnabled or W2 or (f2 and a0.autoFarm)
or a0.oneShot~=t1 or (not t1 and not h0[e.master])
or not h0[e.key] or not C0.Parent or not r.Parent or m0.Character~=r.Parent or h.Health<=0
or r3~=M1[1] or C0.Parent:FindFirstChild("CostType")~=nil or C0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function v8()
if u8() or not Hc(e) or e.pad~=C0 or not g2(e) then return end
local b4=C3
local Ic=os.clock()
J5()
repeat
task.wait(0.2)
if u8() then return end
if e.left and e.left>0 and e.sample>Ic then
ba=true
if e.booster and h0.followBoost then
for c0,J1 in pairs(C3) do
if J1>(b4[c0] or 0)+1 then
a0.boost={name=c0,expires=J1,base=r3,untilTime=os.clock()+J1-Dc()}
q1("Buff • "..c0)
return true
end
end
else
q1("Đã dùng "..e.short)
return true
end
end
until os.clock()-Ic>5
if ba then
q1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,m2=pcall(v8)
a0.usingStation=nil
if t1 and t1==a0.oneShot then
t1.pending[e]=nil
if ok and m2 then t1.ok+=1 end
if not next(t1.pending) then aa() end
end
T3=os.clock()+1
if not ok then warn("BeeField station",m2) end
if (not ok or not m2) and (not t1 or t1==a0.oneShot or not next(t1.pending)) then
if not u8() or ba or (t1 and not next(t1.pending)) then e.retry=os.clock()+45 end
if not u8() then q1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local ca = false
local function w8()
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
ca = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
Ke(a0.autoFarm)
end
local function Lf()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function A0(A1,x,y,w,h)
local f=Instance.new("Frame",A1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];H0(f,7)
if w>100 and h>28 then a0.rim(f,0.75) end
return f
end
local function o0(A1,x,y,w,h,B1,I0,q3)
local l=Instance.new("TextLabel",A1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=q3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=B1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=I0
return l
end
local l0=A0(D2,253,231,237,32)
o0(l0,8,0,82,32,12,"Auto Quest")
local u2=f1(l0,u(139,3),u(94,26),"Danh sách ›")
u2.TextSize=12;u2.BackgroundColor3=e0[3];H0(u2,5)
local D3=A0(D2,510,-65,338,335)
a0.shade(D3,4,1,90)
a0.rim(D3,0.42)
D3.Visible=false
local Q0=o0(D3,14,4,275,32,15,"Danh sách quest")
local h3=f1(D3,u(302,6),u(28,26),"×")
h3.TextSize=18;H0(h3,5)
local function Jc(on)
D3.Visible=on
u2.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
u2.Activated:Connect(function() Jc(not D3.Visible) end)
h3.Activated:Connect(function() Jc(false) end)
local q1=o0(D3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local z4=Instance.new("ScrollingFrame",D3)
z4.Position=u(10,40);z4.Size=u(318,263);z4.BackgroundTransparency=1
z4.BorderSizePixel=0;z4.ScrollBarThickness=4;z4.CanvasSize=u(0,0)
local k1=A0(D2,253,99,237,127)
y0.Parent=k1
y0.Position=u(4,2);y0.Size=u(229,19)
y0.TextSize=11;y0.TextTruncate=Enum.TextTruncate.AtEnd
y0.BackgroundTransparency=1
local M0=A0(k1,124,25,1,96);M0.BackgroundColor3=e0[5]
local Mf=e0[6]
local da=c(255,208,83)
local Nf=A0(k1,126,22,108,103)
Nf.BackgroundColor3=e0[1]
local function x8(x,y,w,g0,Kc)
o0(k1,x,y,w,11,10,g0,Kc==da and da or (x>=126 and e0[6] or Mf))
return o0(k1,x,y+11,w,14,11,"—",Kc)
end
local J4=x8(7,24,114,"Field đã chọn")
local Of=x8(7,51,114,"Field đang farm",e0[2])
local R0=x8(7,78,114,"Quest đang làm")
local X5=o0(k1,7,112,115,13,10,"P/s —  H/s —",e0[2])
X5.RichText=true
X5.BackgroundTransparency=0
X5.BackgroundColor3=e0[1]
X5.TextXAlignment=Enum.TextXAlignment.Center
H0(X5,4)
R0.Size=u(114,22);R0.TextWrapped=true;R0.TextYAlignment=Enum.TextYAlignment.Top
local a7={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
a7[i]=x8(131,24+(i-1)*25,104,k,i%2==0 and da or e0[2])
end
local d2,Y0,l1,k3={},{},{},{}
a0.questChoices=Y0
local Y5={"Polar Bear","Bucko Bee","Riley Bee"}
local c3={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function y8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function ea(v0)
local x3={}
local function P6(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=y8(x.Text)
if t~="" then table.insert(x3,t) end
end
end
P6(v0)
for _,x in ipairs(v0:GetDescendants()) do P6(x) end
return x3
end
local function q2() return pg:FindFirstChild("ScreenGui") end
local function b7(q)
return q.npc~=nil and table.find(Y5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local z8,A8,fa
local B8,d5={},{}
local function ga() fa=true end
local function Lc()
for _,P4 in ipairs(B8) do P4:Disconnect() end
table.clear(B8)
for _,P4 in pairs(d5) do P4:Disconnect() end
table.clear(d5)
end
local function Mc(v)
ga()
if not d5[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
d5[v]=v:GetPropertyChangedSignal("Text"):Connect(ga)
end
end
local function e8(v)
ga()
if d5[v] then d5[v]:Disconnect();d5[v]=nil end
end
O1.Destroying:Connect(Lc)
local function C8()
local j0=q2()
if A8 and z8 and j0 and z8:IsDescendantOf(j0) and not fa then return A8 end
local Nc=j0 and j0:FindFirstChild("Menus")
local ha=Nc and Nc:FindFirstChild("Quests",true)
local e5=ha and (ha:FindFirstChild("Content",true) or ha)
local C1={}
local Oc=e5~=z8
if Oc then
Lc()
z8=e5
A8=nil
if e5 then
B8[1]=e5.DescendantAdded:Connect(Mc)
B8[2]=e5.DescendantRemoving:Connect(e8)
end
end
if not e5 then return C1 end
local ia=e5:GetDescendants()
if Oc then for _,v in ipairs(ia) do Mc(v) end end
local E3={}
for _,v1 in ipairs(ia) do
if v1.Name~="TitleBar" and not (v1.Name=="Title" and not v1.Parent:FindFirstChild("TitleBar") and v1.Parent.Name~="TitleBar") then continue end
local A0=v1.Parent
local c0=""
for _,s in ipairs(ea(v1)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or C1[c0] then continue end
local q={name=c0,tasks={}}
if v1:IsA("GuiObject") then
table.insert(E3,{y=v1.AbsolutePosition.Y,q=q})
end
for _,O0 in ipairs(Y5) do if c0:find(O0,1,true) then q.npc=O0 end end
if not q.npc then
local ja=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local b1=ja and workspace:FindFirstChild("NPCs")
if b1 and b1:FindFirstChild(ja) then q.npc=ja end
end
local k1=a0.machineStats
local N0=k1 and type(k1.Quests)=="table" and k1.Quests.Active
if type(N0)=="table" then
for g0,v2 in pairs(N0) do
if type(v2)=="table" and (g0==c0 or v2.Name==c0 or v2.Title==c0) then
for _,O0 in ipairs(Y5) do
if v2.NPC==O0 or v2.Giver==O0 then q.npc=O0 end
end
end
end
end
local Y1,Pc=0,0
local ka={}
for _,x in ipairs(A0:GetDescendants()) do
if x==v1 or x:IsDescendantOf(v1) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=y8(x.Text):lower():gsub(",","")
if t=="" then continue end
local x0=x.Parent
if x0~=A0 and not ka[x0] then
local D8=table.concat(ea(x0)," "):lower():gsub(",","")
local _,n=D8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not D8:find("complete!",1,true)) or (n==0 and D8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=D8;ka[x0]=true
end
elseif ka[x0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local m2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(Y5) do
if t:find(O0:lower(),1,true) then q.npc=O0;q.ready=true end
end
end
if a or m2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
Y1+=1
if m2 then Pc+=1;continue end
local M0=t
if a and not t:find("%a") and x.Parent~=A0 then M0=table.concat(ea(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,M0)
end
end
q.ready=q.ready or (Y1>0 and Y1==Pc) or c0:lower():find("complete!",1,true)~=nil
C1[c0]=q
end
table.sort(E3,function(a,b)return a.y<b.y end)
if #E3>0 and (#E3==1 or E3[1].y<E3[#E3].y) then
local A4={}
for _,x in ipairs(ia) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=y8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#E3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if E3[m].y<=y then lo=m else hi=m-1 end
end
local S1=E3[lo]
if y<=S1.y or t==S1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(Y5) do
if t:find(O0:lower(),1,true) and (not S1.q.npc or S1.q.npc==O0) then
S1.q.npc=O0;S1.q.handIn=true;S1.q.ready=true
end
end
end
local Qc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Qc or t:match("^%d+%s*/") or t=="complete!" then
A4[S1]=A4[S1] or {}
table.insert(A4[S1],{y=y,t=t,action=Qc})
end
end
for S1,d2 in pairs(A4) do
table.sort(d2,function(a,b)return a.y<b.y end)
local c7={}
local Rc,Y6=0,0
local Y1={}
for _,x0 in ipairs(d2) do
local t=x0.t
if not x0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local D0=24
local k6=""
for _,la in ipairs(d2) do
local d=math.abs(la.y-x0.y)
if not la.action and d<D0 then D0=d;k6=" "..la.t end
end
t=t..k6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Rc+=1;continue end
if not a then Y6+=1 end
if a and not Y1[t] then Y1[t]=true;table.insert(c7,t) end
end
if S1.q.handIn then table.clear(S1.q.tasks);S1.q.ready=true
elseif #c7==0 and Rc>0 and Y6==0 and #S1.q.tasks==0 then
S1.q.ready=true
elseif #c7>0 then
S1.q.ready=false
for _,M0 in ipairs(S1.q.tasks) do
if not Y1[M0] and not M0:match("^%d+%s*/") and not M0:find("complete!",1,true) and not M0:match("^collect ") and not M0:match("^defeat ") then
table.insert(c7,M0)
end
end
S1.q.tasks=c7
end
end
end
A8,fa=C1,false
return C1
end
local function s8(sp)
local E8=sp:FindFirstChild("TimerGui",true)
local o0=E8 and E8:FindFirstChild("TimerLabel",true)
if E8 and E8.Enabled and o0 and o0.Visible then
local t=y8(o0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local k1=a0.machineStats
local I1=k1 and k1.MonsterTimes
local a1=type(I1)=="table" and tonumber(I1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if a1 and cd and a1>1e9 then return math.max(0,math.ceil(a1+cd.Value-workspace:GetServerTimeNow())) end
end
local ma,F8,na={},{},{}
local T1
local function oa(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local Pf={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function Qf(l3)
local W4=false
local function Sc(F0)
return F0~=nil and (F0==m0 or F0==m0.Character or F0==m0.Name
or tonumber(F0)==m0.UserId or (typeof(F0)=="Instance" and m0.Character and F0:IsDescendantOf(m0.Character)))
end
for _,g0 in ipairs(Pf) do
local X4=l3:FindFirstChild(g0)
if X4 and X4:IsA("ValueBase") then
if not Sc(X4.Value) then return false end
W4=true
end
local v=l3:GetAttribute(g0)
if v~=nil then
if not Sc(v) then return false end
W4=true
end
end
return W4
end
local function Rf(E0)
local b0=os.clock()
local pa={}
for c0,q in pairs(E0) do
if not Y0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then pa[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local Z2,F3={},{}
local function Tc(c0,f0,o2)
if not f0 or not o2 then return end
if o2==0 then
Z2[c0]=Z2[c0] or {};Z2[c0][f0]=true
else F3[c0]=math.min(F3[c0] or math.huge,o2) end
end
local b1=workspace:FindFirstChild("MonsterSpawners")
local G8
for id,f0 in pairs(c3) do
local z1=oa(id)
local sp=b1 and b1:FindFirstChild(id)
local o2=sp and s8(sp)
if o2 and o2>0 then
ma[id]=b0+o2
F8[id]=nil
elseif ma[id] then
o2=math.max(0,math.ceil(ma[id]-b0))
end
if o2 and o2>0 then Tc(z1,f0,o2) end
if not pa[z1] then F8[id]=nil;continue end
if (o2 and o2>0) or F8[id] or (na[id] or 0)>b0 or (l1[f0] or 0)>b0 then continue end
if T1 and T1.id==id then
if b0-T1.start>75 then na[id]=b0+90 else G8=T1 end
elseif not G8 and d1[f0] then
G8={id=id,field=f0,start=b0}
end
end
T1=G8
if T1 then T1.quest=pa[oa(T1.id)] end
for _,l3 in ipairs(F4:GetChildren()) do
local B0=M7(l3)
if B0 and Qf(l3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if l3.Name:lower():find(c0,1,true) then
local f0=n5(B0)
Tc(c0,f0,0)
end
end
end
end
if T1 and Z2[oa(T1.id)] then T1=nil end
return Z2,F3
end
function a0.checkSpawn(h,r,f0)
if not a0.autoQuest or not T1 or T1.field~=f0 then return false end
local p=T1
local b1=workspace:FindFirstChild("MonsterSpawners")
local sp=b1 and b1:FindFirstChild(p.id)
local r0=d1[f0].pos
if sp then
local B0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if B0 then r0=B0.Position end
end
local Uc=r0-r.Position
local d=Vector3.new(Uc.X,0,Uc.Z).Magnitude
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
if sp then F8[p.id]=true else na[p.id]=os.clock()+90 end
T1=nil
end
end
return true
end
local Sf={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function Vc(t)
local f0
for f in pairs(d1) do
if t:find(f:lower(),1,true) and (not f0 or #f>#f0) then f0=f end
end
return f0
end
local function Tf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local f0=Vc(t)
if f0 then
local i,j=t:find(f0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local z3={}
for Uf in t:gmatch("%a+") do
local id=Sf[Uf]
if id then z3[tostring(id)]=true end
end
return f0 or M1[1] or "Sunflower Field",z3
end
local function Wc(E0,Z2,F3,b0)
local d7={}
local qa,m1={},{}
local H8,i3={},nil
local sa=false
local m3,o1
local function ta(f0,t,ua)
if not f0 or not d1[f0] or (l1[f0] or 0)>b0 then return end
qa[f0]=(qa[f0] or 0)+ua
m1[f0]=m1[f0] or {}
table.insert(m1[f0],t)
if not H8[f0] or ua>H8[f0].weight then H8[f0]={name=i3,weight=ua} end
end
for c0,q in pairs(E0) do
if not Y0[c0] then continue end
i3=c0
if q.ready and q.npc and (l1[q.npc] or 0)<=b0 then o1=o1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,z1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(z1,1,true) and not (z1=="rhino beetle" and t:find("rhino")) then continue end
for f0 in pairs(Z2[z1] or {}) do ta(f0,t,3) end
if F3[z1] and (not m3 or F3[z1]<m3.time) then m3={name=z1,time=F3[z1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local f0,z3=Tf(t)
if f0 then
d7[f0]=d7[f0] or {}
for k in pairs(z3) do d7[f0][k]=true end
ta(f0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local f0=Vc(t)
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
local D0,W1=nil,0
for f0,n in pairs(qa) do
if n>W1 or (n==W1 and f0==a0.questField) then D0,W1=f0,n end
end
a0.questPetals=nil
if D0 and d7[D0] then
local z3=d7[D0]
local g0=D0
for i=1,11 do if z3[tostring(i)] then g0..=":"..i end end
a0.questPetals={field=D0,colors=z3,key=g0,mode=next(z3) and 3 or 1}
end
if D0 then table.sort(m1[D0]) elseif sa then return M1[1],"general",o1,m3,sa end
return D0,D0 and table.concat(m1[D0],"|"),o1,m3,D0 and H8[D0].name
end
local function Xc(E0)
for c0,q in pairs(E0) do
local i2=q.npc and k3[q.npc]
if not i2 or not b7(q) then continue end
if os.clock()>i2.expires then k3[q.npc]=nil;continue end
if (not E0[i2.old] and not i2.before[c0]) or (c0==i2.old and i2.removed and not q.ready) then
Y0[i2.old]=nil;Y0[c0]=true;k3[q.npc]=nil
end
end
end
local function Vf(E0)
for _,O0 in ipairs(Y5) do
local Yc=O0..":"
local e7
for c0,q in pairs(E0) do
if q.npc==O0 and b7(q) then
if e7 then e7=nil;break end
e7=c0
end
end
if e7 then
local k2={}
for c0,on in pairs(Y0) do
if on and not E0[c0] and c0:sub(1,#Yc)==Yc then table.insert(k2,c0) end
end
if #k2>0 then
for _,c0 in ipairs(k2) do Y0[c0]=nil end
Y0[e7]=true
k3[O0]=nil
end
end
end
end
local C3,o1,w0,A3={},nil,nil,0
local f7,va,Zc
local function S3()
if a0.talking then return end
local E0=C8()
C3=E0
a0.plannedQuest=nil
a0.questPetals=nil
Xc(E0)
Vf(E0)
local h1=0
for c0 in pairs(E0) do if Y0[c0] then h1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and D3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Zc~=E0 or not f7 then
Zc=E0
local x4={}
for c0 in pairs(E0) do table.insert(x4,c0) end
table.sort(x4,function(a,b)
if (Y0[a]==true)~=(Y0[b]==true) then return Y0[a]==true end
return a<b
end)
local g0=tostring(h1).."|"..table.concat(x4,"\n")
if f7~=g0 then
for c0,b in pairs(d2) do if not E0[c0] then b:Destroy();d2[c0]=nil end end
for i,c0 in ipairs(x4) do
local b=d2[c0]
if not b then
b=f1(z4,u(0,0),u(310,34),"")
d2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;H0(b,5)
b.Activated:Connect(function()
Y0[c0]=not Y0[c0] or nil
f7=nil
if not Y0[c0] and C3[c0] and b7(C3[c0]) then k3[C3[c0].npc]=nil end
a0.questField=nil;o1=nil;w0=nil;table.clear(l1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=Y0[c0] and e0[3] or e0[4]
b.Text=(Y0[c0] and "  ✓  " or "  ○  ")..c0
end
Q0.Text="Danh sách quest  ·  "..h1.."/"..#x4
z4.CanvasSize=u(0,#x4*38)
f7=g0
end
end
end
if not a0.autoQuest or not a0.autoFarm or h1==0 then
o1=nil;a0.questField=nil;w0=nil
n0(q1,not next(E0) and "Mở Quests trong game để đồng bộ" or h1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if W2 or f2 or a0.talking then
if W2 or f2 then q1.Text="Đợi nộp phấn và Balloon" end
A3=os.clock();return
end
if va and va(E0) then return end
for c0,q in pairs(E0) do
if Y0[c0] and q.ready and q.npc and (l1[q.npc] or 0)<=os.clock() then
if not o1 then x1+=1;z0.stopPatrol() end
o1=q;a0.questField=nil;w0=nil
n0(q1,"Chờ tới NPC • "..q.npc)
return
end
end
local Z2,F3=Rf(E0)
if T1 then
a0.questField=T1.field;o1=nil;w0=nil
a0.plannedQuest=T1.quest
n0(q1,"Dò • "..T1.id)
return
end
local b0=os.clock()
local f0,g7,O0,m3,ad=Wc(E0,Z2,F3,b0)
if f0 and (g7~=w0 or f0~=a0.questField) then w0=g7;A3=b0 end
local j0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
if f0 and (not j0 or not d1[f0] or not a2(j0.Position,d1[f0])) then A3=b0 end
if f0 and g7~="general" and b0-A3>90 then
l1[f0]=b0+120
f0,g7,O0,m3,ad=Wc(E0,Z2,F3,b0)
w0=g7;A3=b0
end
a0.questField=f0;o1=O0
a0.plannedQuest=f0 and ad or nil
local bd=M1[1] or "Chọn field dự phòng"
n0(q1,O0 and ("Trả • "..O0.npc) or (f0 and ("Quest → "..f0) or ("Dự phòng • "..bd)))
if m3 and not O0 and not f0 then q1.Text=string.format("%s %d:%02d · %s",m3.name,math.floor(m3.time/60),m3.time%60,f0 or bd) end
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
local function Wf(X1,p)
local T0,u1=1,math.huge
for i=2,#X1 do
local a=X1[i-1]
local d=X1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local dd=p-(a+d*t)
local W1=dd.Magnitude+math.abs(dd.Y)
if W1<u1 then u1=W1;T0=i end
end
return T0,u1
end
local function Xf(h,r,r0,k0)
local Yf=os.clock()+6
local ed=0
local fd=-math.huge
while not k0() and os.clock()<Yf do
local p=r.Position
if math.abs(p.X-r0.X)>6 then return false end
local z2=h.FloorMaterial~=Enum.Material.Air
if p.Y>=r0.Y-1 and math.abs(p.Z-r0.Z)<4 then return true end
h:MoveTo(r0)
if z2 and p.Y<r0.Y-1 and os.clock()>ed and p.Y>fd+1 then
fd=p.Y;ed=os.clock()+0.5;h.Jump=true
end
b3.PreSimulation:Wait()
end
return false
end
local function gd(q,h,r,k0,C1)
local X1=wa[q.npc]
if not X1 then return true end
local T0,w2=Wf(X1,r.Position)
if not C1 and (w2>13 or T0==2 and (r.Position-X1[1]).Magnitude<14) then
n0(y0,"Đến cửa • "..q.npc)
if not G1(h,r,X1[1],k0,3,false) then return false end
T0=2
elseif C1 then
if w2>24 then return false end
if (r.Position-X1[#X1]).Magnitude<21 then T0=#X1 else T0-=1 end
end
local Zf=C1 and -1 or 1
for i=T0,C1 and 1 or #X1,Zf do
if k0() then return false end
n0(y0,(C1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#X1)
local r0=X1[i]
local ok=false
for H5=1,2 do
if k0() then return false end
if not C1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=Xf(h,r,r0,k0)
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
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and Y0[q.name] and not f2 and not W2
end
local function ag(h,r,C0,k0)
if (r.Position-C0.Position).Magnitude<7 then return true end
if h0.air and r.Position.Y<95 then a0.airTravel(h,r,C0.Position,"Polar Bear",k0) end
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
local function xa(U1,O0)
if not U1 or not U1:IsA("GuiObject") or not U1.Visible then return end
local g2,n3,p1
local A4={}
for _,v in ipairs(U1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local v0=v
while v0 and v0~=U1 and (not v0:IsA("GuiObject") or v0.Visible) do v0=v0.Parent end
if v0~=U1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==O0:lower():gsub("^gifted ","") then n3=true end
if t:lower():find("click to continue",1,true) then
g2=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then p1=true end
table.insert(A4,t)
end
end
if #A4==0 and not g2 then return end
local j2=U1:FindFirstChild("ButtonOverlay") or U1:FindFirstChild("ButtonOverlay",true)
if j2 and (not j2:IsA("GuiButton") or not j2.Visible) then j2=nil end
return U1,n3 and not p1 and (g2 or j2),table.concat(A4,"\n"),n3,j2
end
local h7,Z5=nil,0
local function I8(j0,O0)
if not j0 then return end
local J8=j0:FindFirstChild("NPC")
local d,p,M0,m,o=xa(J8,O0)
if m and p then return d,p,M0,m,o end
if h7 and h7.Parent then
local v0=h7
while v0 and v0:IsA("GuiObject") and v0.Visible do
local N1,X0,c4,ok,j2=xa(v0,O0)
if ok and X0 then return N1,X0,c4,ok,j2 end
v0=v0.Parent
end
end
if (J8 and J8:IsA("GuiObject") and not J8.Visible and not a0.talking) or not j0.GetDescendants or os.clock()<Z5 then return d,p,M0,m,o end
Z5=os.clock()+1.2
for _,v in ipairs(j0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local v0=v.Parent
local C5=true
while v0 and v0~=pg do
if (v0:IsA("GuiObject") and not v0.Visible) or (v0:IsA("ScreenGui") and not v0.Enabled) then C5=false;break end
v0=v0.Parent
end
if not C5 then continue end
v0=v.Parent
while v0 and v0:IsA("GuiObject") do
local N1,X0,c4,ok,j2=xa(v0,O0)
if ok then
h7=v0
return N1,X0,c4,ok,j2
end
v0=v0.Parent
end
h7=v.Parent
d=d or v.Parent
end
return d,p,M0,m,o
end
local function cg(U1,g2,j2,H5,O0,R1)
if not B2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local hd=game:GetService("GuiService"):GetGuiInset()
dx,dy=hd.X or 0,hd.Y or 0
end)
local function ya(x,y)
for _,a6 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if a6==U1 or a6:IsDescendantOf(U1) then return true end
if a6.Active or a6:IsA("GuiButton") or a6:IsA("TextBox") then
return false,"Vướng "..a6.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function jd(E1)
if not E1 or E1.AbsoluteSize.X<1 or E1.AbsoluteSize.Y<1 then return end
local p=E1.AbsolutePosition+E1.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,W3=ya(x,y)
if ok then
if H5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and W3=="Chưa khớp tọa độ" then
local dg,za=ya(x+dx,y+dy)
if dg then return x+dx,y+dy,x+dx,y+dy end
W3=za
end
return nil,W3
end
local T0=(H5~=1 and j2) or g2
local x,y,mx,my=jd(T0)
if not x and j2 and j2~=g2 then
local ax,ay,bx,by=jd(T0==g2 and j2 or g2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() B2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or x2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,za=ya(x,y)
if not ok then return false,za end
local Z2,K1,R0,n3=I8(q2(),O0)
if R0~=R1 or Z2~=U1 or not n3 or not K1 then return false,"UI đã đổi" end
B2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
B2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function kd(q,h,r)
local U5,_,_,n3=I8(q2(),q.npc)
local i7=U5 and n3
local b1=workspace:FindFirstChild("NPCs")
local O0=b1 and b1:FindFirstChild(q.npc)
local C0=O0 and O0:FindFirstChild("Platform")
if C0 and not C0:IsA("BasePart") then C0=nil end
if not i7 and not C0 then q1.Text="Thiếu bệ • "..q.npc;return end
local J3=os.clock()+120
local A2=i7
local f5
local function k0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not Y0[q.name]
or not r.Parent or m0.Character~=r.Parent or h.Health<=0 then return true end
if A2 then return false end
return not N0(q) or (not i7 and not C0.Parent) or os.clock()>J3
end
local function s0(c4)
n0(q1,c4)
n0(y0,c4)
end
s0("Đến bệ • "..q.npc)
if i7 then
s0("Tiếp tục thoại • "..q.npc)
elseif U5 then
n0(q1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not ag(h,r,C0,k0) then return end
elseif wa[q.npc] then
if (r.Position-C0.Position).Magnitude>=7 then
if not gd(q,h,r,k0,false) or k0() then return end
if not G1(h,r,C0.Position,k0,3,true,true) then return end
end
elseif not E9(h,r,{},C0.Position,"Trả quest • "..q.npc,k0) then return end
if k0() then return end
if not i7 then s0("Kiểm tra E • "..q.npc) end
J3=os.clock()+40
local g5=b7(q)
local b4={}
for c0 in pairs(C8()) do b4[c0]=true end
local d4,Aa,ld=0,0,false
local Ba=false
local Ca,K8,h5=nil,0,0
while not k0() do
task.wait(0.35)
if k0() then return end
if x2:GetFocusedTextBox() then s0("Đang nhập chữ");continue end
local j0=q2()
if not j0 then f5=nil;s0("Chờ ScreenGui");continue end
local K1=j0:FindFirstChild("ActivateButton")
local r1=K1 and K1:FindFirstChild("TextBox",true)
local U1,g2,R1,n3,j2=I8(j0,q.npc)
if A2 and not U1 then
local N1=j0:FindFirstChild("NPC")
if N1 and N1:IsA("GuiObject") and N1.Visible then
f5=nil
s0("Chờ câu tiếp • "..q.npc)
continue
end
f5=f5 or os.clock()
if os.clock()-f5<3 then
s0("Xác nhận đóng • "..q.npc)
continue
end
A2=false
if k0() then return end
end
if U1 then
A2=true
f5=nil
J3=os.clock()+40
if not n3 then
s0("Chờ đóng hội thoại khác")
continue
end
if d4==0 then
d4=1
if g5 then k3[q.npc]={old=q.name,before=b4,expires=os.clock()+120} end
end
if g5 and k3[q.npc] then k3[q.npc].expires=os.clock()+120 end
Aa=os.clock()+1
if R1~=Ca then
s0("Đọc thoại • "..q.npc)
Ca,K8,h5=R1,os.clock()+0.2,0
continue
end
if not g2 then s0("Chờ nút • "..q.npc);continue end
if h5>=3 then
s0("Thử lại thoại • "..q.npc)
if os.clock()<K8+2 then continue end
h5=0
end
if os.clock()>=K8 then
local ok,md,W3=pcall(cg,U1,g2,j2,h5,q.npc,R1)
if ok and md then
h5+=1
s0("Click "..h5.." • "..q.npc)
elseif not ok then
s0("Lỗi click • "..q.npc)
warn("BeeField NPC click",md)
h5+=1
else
s0(W3.." • "..q.npc)
end
K8=os.clock()+1.5
end
elseif not C0 or not C0.Parent or (r.Position-C0.Position).Magnitude>=8 then
return
elseif os.clock()>Aa then
Ca=nil
local E0=C8()
if d4>0 then
if not g5 and not E0[q.name] then return end
if g5 then
local i2=k3[q.npc]
if not E0[q.name] and i2 then i2.removed=true end
for c0,Da in pairs(E0) do
if Da.npc==q.npc and b7(Da) and ((not b4[c0] and not E0[q.name]) or
(c0==q.name and i2 and i2.removed and not Da.ready)) then
s0("Đã nhận • "..q.npc)
return
end
end
if Ba then
s0("Chờ quest mới • "..q.npc)
continue
end
if not E0[q.name] then
s0("Nhận tiếp • "..q.npc)
end
end
if E0[q.name] or not g5 then
s0("Chưa thấy thoại • "..q.npc)
if d4>=2 or ld or not E0[q.name] or not E0[q.name].ready then continue end
if not r1 or not K1.Visible or not r1.Text:lower():find("talk") then continue end
ld=true;d4=0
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
if d4>=2 then s0("Chờ quest mới • "..q.npc);continue end
if d4==0 then
if not E0[q.name] or not E0[q.name].ready then return end
if g5 then k3[q.npc]={old=q.name,before=b4,expires=os.clock()+120} end
end
Ba=d4>0 and g5
s0((Ba and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
A2=true;f5=nil
J5();d4+=1;Aa=os.clock()+2
end
end
end
local j7={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=o1
local i5=a0.retryQuest
if i5 then
if not N0(i5) or not C3[i5.name] or not C3[i5.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(l1[i5.npc] or 0) then
n0(q1,"Thử lại • "..i5.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or i5
end
end
if not q or not N0(q) then return false end
o1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,Y2=pcall(kd,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and Y0[q.name]
and r.Parent and m0.Character==r.Parent and h.Health>0 do
local j0=q2()
local N1=j0 and j0:FindFirstChild("NPC")
if not N1 or not N1:IsA("GuiObject") or not N1.Visible then break end
n0(q1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,Y2=pcall(kd,q,h,r)
end
local Ea=false
local eg,k7=pcall(C8)
if eg then
local i2=k3[q.npc]
Ea=(not k7[q.name] and (next(k7)~=nil or (i2 and i2.removed))) or
(i2 and i2.removed and k7[q.name] and not k7[q.name].ready)
end
if Ea and wa[q.npc] and N0(q) and m0.Character==r.Parent and h.Health>0 then
local J3=os.clock()+45
local function fg()
return not N0(q) or not r.Parent or m0.Character~=r.Parent or h.Health<=0 or os.clock()>J3
end
local gg,m2=pcall(gd,q,h,r,fg,true)
if not gg or not m2 then q1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if Ea then
j7[q.name]=nil
l1[q.npc]=nil
Xc(k7)
pcall(S3)
elseif N0(q) then
j7[q.name]=(j7[q.name] or 0)+1
if j7[q.name]>=3 then
j7[q.name]=nil
l1[q.npc]=os.clock()+30
n0(q1,"Chưa trả được • "..q.npc)
else
l1[q.npc]=os.clock()+4
a0.retryQuest=q
n0(q1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",Y2) end
return true
end
va=function(E0)
if a0.talking then return true end
local j0=q2()
for c0,q in pairs(E0) do
if not Y0[c0] or not q.ready or not q.npc then continue end
local U1,_,_,n3=I8(j0,q.npc)
if not U1 or not n3 then continue end
local W0=m0.Character
local h=W0 and W0:FindFirstChildOfClass("Humanoid")
local r=W0 and W0:FindFirstChild("HumanoidRootPart")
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
local _,O3=d3(l0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then w8() end
if not on then a0.questPetals=nil;a0.questField=nil;o1=nil;w0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) f7=nil;O3(on) end
task.spawn(function()
local O2=a0.formatAmount
local function nd(I0)
local n8,hg=I0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local F0=tonumber(n8)
if F0 then return F0*(({k=1e3,m=1e6,b=1e9,t=1e12})[hg] or 1) end
end
local G3,Z5={},0
local l7,m7,B4=nil,{},{}
local function Fa()
for _,v in ipairs(B4) do v:Disconnect() end
table.clear(B4);m7={};table.clear(G3);l7=nil
end
O1.Destroying:Connect(Fa)
local function od(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then m7[v]=true end
end
local function ig(j0,b0)
if not j0 then if l7 or G3[1] or G3[2] then Fa() end;return end
if not j0.Enabled then return end
if j0~=l7 then
Fa()
l7=j0;Z5=0
B4[1]=j0.DescendantAdded:Connect(od)
B4[2]=j0.DescendantRemoving:Connect(function(v) m7[v]=nil end)
for _,v in ipairs(j0:GetDescendants()) do od(v) end
end
if (not G3[1] or not G3[2]) and b0>=Z5 then
Z5=b0+1
local pd=j0.AbsoluteSize.X/2
for v in pairs(m7) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-pd)>370 then continue end
if nd(v.ContentText) then
local y1=d0.X+v.AbsoluteSize.X/2<pd and 2 or 1
G3[y1]=v
end
end
end
local function W5(i)
local v=G3[i]
if not v or not v:IsDescendantOf(j0) then G3[i]=nil;if not B4[1] then l7=nil end;return nil end
local v0=v
while v0 and v0~=j0 do
if v0:IsA("GuiObject") and not v0.Visible then return 0 end
v0=v0.Parent
end
return nd(v.ContentText) or 0
end
if G3[1] and G3[2] and B4[1] then
for _,c in ipairs(B4) do c:Disconnect() end
table.clear(B4)
m7={}
end
return W5(1),W5(2)
end
local at=os.clock()
local b6,c6
local qd,rd,Ga,Ha=0,0,0,0
local sd
while a0.scriptEnabled do
local b0=os.clock()
local td=a0.autoFarm and not W2 and not a0.usingStation
local E1=td and not f2 and not a0.talking and a0.field()
local W0=E1 and m0.Character
local j0=W0 and W0:FindFirstChild("HumanoidRootPart")
local K0=j0 and W0:FindFirstChildOfClass("Humanoid")
local f0=K0 and K0.Health>0 and a2(j0.Position,d1[E1]) and E1
if f0 and f0==sd then
local V5=b0-at
if b6 then qd+=b6*V5; Ga+=V5 end
if c6 then rd+=c6*V5; Ha+=V5 end
end
sd=f0
at=b0
if a0.updateStats then a0.updateStats() end
b6,c6=ig(q2(),b0)
if b6 then a0.peakPollen=math.max(a0.peakPollen or 0,b6) end
if c6 then a0.peakHoney=math.max(a0.peakHoney or 0,c6) end
if not a0.minimized and a0.activeTab=="farm" then
local n7
if td and a0.autoQuest then
if a0.talking then n7=a0.dialogQuest
elseif not f2 and a0.questField and not o1 then n7=a0.plannedQuest end
end
n0(J4,M1[1] or "Chưa chọn")
n0(Of,f0 or "Không farm")
n0(R0,n7 and Y0[n7] and n7 or "Không làm")
n0(X5,'P/s '..O2(b6)..'  <font color="#FFD053">H/s '..O2(c6)..'</font>')
n0(a7[1],O2(Ga>0 and qd/Ga))
n0(a7[2],O2(Ha>0 and rd/Ha))
n0(a7[3],O2(a0.peakPollen));n0(a7[4],O2(a0.peakHoney))
end
task.wait(a0.eco==3 and 0.75 or a0.eco==2 and 0.5 or 0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(Y0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,Y2=pcall(S3)
if not ok then
a0.questField=nil;o1=nil;q1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",Y2) end
end
end
task.wait(1)
end
end)
end
Lf()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (W2 and 0.15 or 0.05) or (h0.standalone and (h0.red or h0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or h0.autoBooster or h0.autoDispenser then
local W0=m0.Character
local h=W0 and W0:FindFirstChildOfClass("Humanoid")
local r=W0 and W0:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if h0.standalone and (h0.red or h0.mobs) and not W2 then
local c=m0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not x2:GetFocusedTextBox() then
local _,f=n5(r)
if not z0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local W0 = m0.Character
if not W0 then continue end
local u0 = W0:FindFirstChild("HumanoidRootPart")
local K0 = W0:FindFirstChild("Humanoid")
if not u0 or not K0 or K0.Health <= 0 then continue end
if a0.talking then continue end
if not ca then
ca = true
bc(K0, u0)
end
if f2 then
if W2 then continue end
W2 = true
local jg=d1[a0.field()]
local J2=x1
task.spawn(function()
local ok, Y2 = pcall(function()
local c2 = m0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local H3 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not H3 or H3.Health <= 0 then return end
local V7,n4,kg=a0.bagTrip(h2,H3,jg)
local function ud()
return J2~=x1 or not a0.autoFarm or not a0.scriptEnabled or m0.Character~=c2 or not h2.Parent or H3.Health<=0
end
if not n4(ud) then return end
local I2 = m0:FindFirstChild("SpawnPos")
if not I2 or (I2.Value.Position - D6).Magnitude < 1 then
bc(H3, h2)
I2 = m0:FindFirstChild("SpawnPos")
if not I2 or (I2.Value.Position - D6).Magnitude < 1 then
n0(y0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local G0 = I2.Value.Position
local function d6()
return ud() or V7() or (not f2 and not h0.balloon)
end
if d6() then return end
local function lg()
local c = m0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - G0).Magnitude <= 50 then return {} end
local vd = eb(h) or (#M1 > 0 and a0.field() or nil)
return vd and Qe(vd, h.Position) or {}
end
a0.airTravel(H3,h2,G0,"Hive",d6)
if d6() then return end
if not E9(H3,h2,lg(),G0,"🍯 Full → về hive",d6) then return end
if d6() or (h2.Position-G0).Magnitude>8 then return end
kg()
H3:MoveTo(h2.Position)
local mg=8
local og  = 8
local qg = 6
local rg     = 3
local wd = G4.Value
local L8 = 0
local xd  = og
local Ia    = 0
n0(y0,"Đang nộp phấn...")
task.wait(0.25)
if d6() then return end
if X9()~="running" then J5() end
local o7,S0
local yd=os.clock()
while task.wait(0.25) do
if J2~=x1 or not a0.scriptEnabled or not a0.autoFarm or m0.Character~=c2
or not h2.Parent or H3.Health<=0 then return end
if (h2.Position-G0).Magnitude>mg+2 then
o7=nil
H3:MoveTo(G0)
n0(y0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local b5=G4.Value
local V2
if h0.balloon then V2=zc(G0) end
local m2
m2,o7=Ef(b5,h0.balloon,V2,b0,o7)
if m2 then
f2=false
n0(y0,"Đã nộp xong • Quay lại ruộng")
break
end
local m1=b5<wd or (V2 and S0 and V2<S0)
wd,S0=b5,V2
if m1 then
L8=0; Ia=0; xd=qg
else
L8+=0.25
end
local o0="Phấn "..math.floor(b5)
if h0.balloon then
o0..="  •  Balloon "..(V2 and tostring(V2) or "chưa đọc được")
if o7 then o0..="  •  Xác nhận hết" end
end
n0(y0,o0)
if not o7 and L8>=xd and b0-yd>=8 then
local g2=X9()
if g2=="start" or (b5>0 and g2==nil and Ia<rg) then
J5(); yd=b0; Ia+=1; L8=0
elseif g2~="running" then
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
if a0.turnQuest(K0,u0) then continue end
if a0.visitStation(K0,u0) then continue end
if not a0.field() then
n0(y0,"Chưa chọn field nào")
K0:MoveTo(u0.Position)
continue
end
if a0.field() ~= ec then
ec = a0.field();Y7=true;a0.middleRoot=nil
z0.reset()
table.clear(x5)
table.clear(L4)
end
local J0, i1 = ac()
if not a2(u0.Position,i1) then J0=nil end
if J0 then a0.middleRoot=nil end
if J0 and a0.checkSpawn(K0,u0,J0) then continue end
if not J0 then
local a3, Ja = ac()
if not a3 then
n0(y0,"Không tìm thấy field")
continue
end
if a2(u0.Position, Ja) then continue end
local E6   = Ja.pos
local T2 = function() return not a0.autoFarm or f2 or a0.field()~=a3 end
if a3~="Pepper Patch" or a0.middleRoot~=u0 or a0.middleTrip~=x1 then
a0.airTravel(K0,u0,E6,a3,T2)
end
if T2() or not u0.Parent or K0.Health<=0 then continue end
if a2(u0.Position,Ja) then z0.reset();continue end
if a0.route35(K0,u0,a3,E6,T2) or T2() then continue end
if (a3=="Pepper Patch" or a3=="Coconut Field") and (u0.Position.Y<66 or u0.Position.Z<423 or a0.middleRoot==u0) then task.wait(0.35);continue end
local U0      = nil
local Ka = eb(u0)
if Ka and Ka ~= a3 then
U0 = Oe(Ka, a3, u0.Position)
end
if not U0 then
U0 = Pe(a3, u0.Position)
end
E9(K0, u0, U0, E6,
"→ Đến field: " .. a3, T2,a3=="Stump Field")
continue
end
if z0.step(K0,u0,i1) then z0.stopPatrol(); continue end
ef(K0, u0, i1, J0)
if not a0.autoFarm or f2 or a0.field()~=J0 or not u0.Parent or K0.Health<=0 then z0.stopPatrol();continue end
local E1, c0, La = m8(u0, i1, nil)
if not E1 then
n0(y0,"[" .. J0 .. "] Đang di chuyển trong ruộng")
z0.patrol(K0,u0,i1)
continue
end
z0.stopPatrol()
local J2=x1
local zd,Ma,N4=os.clock()+0.05,0,0
local S0,D0,m1,Ad,Bd
local function S4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local L3=math.clamp(K0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local r0=Vector3.new(q.X+dx*L3,d0.Y,q.Z+dz*L3)
if not a2(r0,i1) or not z0.safe(d0,r0) then r0=q end
K0:MoveTo(r0)
Ad,Bd=q,b0
end
local function M8(t,n,Z1)
E1,c0,La=t,n,Z1
N4=os.clock()
Ma=N4+0.1
S0,D0,m1=u0.Position,math.huge,N4
S4(S0,t.Position,N4)
n0(y0,"["..J0.."] "..n..(Z1 and " ?" or ""))
end
M8(E1,c0,La)
while a0.scriptEnabled do
b3.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or x1~=J2 or f2
or a0.field()~=J0 or not u0.Parent or K0.Health<=0 or m0.Character~=W0 then break end
if a0.stationDue(u0) then break end
local b0=os.clock()
local d0=u0.Position
if not a2(d0,i1) then break end
local N8=not q4.allowed(E1,b0)
local r4,O8=false,false
if not N8 then
local q=E1.Position
local dx,dz=d0.X-S0.X,d0.Z-S0.Z
local G5=dx*dx+dz*dz
local u=1
if G5>0.0001 and G5<400 then
u=math.clamp(((q.X-S0.X)*dx+(q.Z-S0.Z)*dz)/G5,0,1)
end
local x,z=S0.X+u*dx-q.X,S0.Z+u*dz-q.Z
local y=S0.Y+u*(d0.Y-S0.Y)-q.Y
local D1=x*x+z*z
r4=D1+y*y<16 or (D1<2.25 and math.abs(y)<5)
O8=not a2(q,i1) or not z0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<D0-0.4 then D0,m1=d,b0 end
if not r4 and not O8 and b0-Bd>=0.14 and
((Ad-q).Magnitude>1.5 or b0-m1>=0.14) then S4(d0,q,b0) end
end
S0=d0
local Cd=b0-N4>Le or b0-m1>0.38
local P8=N8 or r4 or O8 or Cd
if N8 or r4 then
if r4 then q4.mark(E1,true) end
z0.tokenTurn()
end
if Cd and not (N8 or r4 or O8) then q4.mark(E1,false) end
local p7
if P8 or b0>=zd then
zd=b0+0.05
if z0.step(K0,u0,i1,P8 and E1 or nil) then break end
p7=z0.preferred
end
if not P8 and p7 and p7[1]~=E1 then
M8(p7[1],p7[2],true)
elseif P8 then
local t,n,p=m8(u0,i1,E1)
if not t then
n0(y0,"["..J0.."] Đang di chuyển trong ruộng")
z0.patrol(K0,u0,i1)
break
end
M8(t,n,p)
elseif not La and b0>=Ma then
Ma=b0+0.1
local t,n,p=m8(u0,i1,E1)
if t and p then M8(t,n,p) end
end
end
end
end)
h4.MouseButton1Click:Connect(w8)
a0.connect(x2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or x2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then w8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local R1=a0.statsPage
local u=UDim2.fromOffset
local Q8=Color3.fromRGB(255,208,83)
local R8=Color3.fromRGB(110,215,137)
local sg=Color3.fromRGB(255,93,69)
local function r1(x,y,w,h,c)
local b=Instance.new("Frame",R1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function t3(x,y,w,t,c,tg)
local b=B7(R1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=tg and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local C4={}
for i,x in ipairs({9,254}) do
local A0=r1(x,7,237,62)
H0(A0,6)
a0.shade(A0,4,7,70)
a0.rim(A0,0.7)
local e1=t3(x+8,29,32,i==1 and "🍯" or "🕒",e0[2])
e1.TextSize=23
for j,o0 in ipairs(i==1 and {"Honey 60 phút","Trung bình / giờ","Balloon trung bình"} or {"Honey hiện có","Honey cả phiên","Thời gian chạy"}) do
local y=12+17*(j-1)
t3(x+42,y,110,o0)
C4[#C4+1]=t3(x+150,y,79,"—",(j==3 and e0[2] or Q8),true)
end
end
local S8,Na={},{}
for i,y in ipairs({76,170}) do
local bg=r1(9,y,482,89,e0[1])
H0(bg,6)
t3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and Q8 or R8)
Na[i]=t3(245,y+2,237,"",nil,true)
for k=0,2 do
local M0=r1(18,y+21+24*k,464,1,e0[5])
M0.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
t3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
S8[i]={}
end
local f6=1
function a0.resizePlots()
f6=1+(a0.eco or 0)
local y3=120/f6
for i=1,2 do
local x0=S8[i]
for j=#x0,y3+1,-1 do
x0[j].b:Destroy()
x0[j]=nil
end
for j=1,#x0 do
local v1=x0[j]
local x=math.floor((j-1)*464/y3)
v1.b.Position=u(18+x,145+(i-1)*94)
v1.w=math.floor(j*464/y3)-x
v1.h=nil
end
end
end
local function L7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local O2=a0.formatAmount
local T8={}
for i=1,120 do T8[i]={id=-1} end
local Z0=os.clock()
local a1,Dd,Ed=Z0,0,Z0
local j5=z7:FindFirstChild("Honey")
local S0=j5 and j5.Value
local Oa,Fd,h1=0,0,0
local I1,Gd,T0,B1,Pa={},{},1,0,0
local function ug(id)
local q7=0
for _,b in ipairs(T8) do
if b.id>=0 and b.id>id-120 then q7=math.max(q7,b.gain/b.time) end
end
n0(Na[1],"Đỉnh  "..O2(q7).."/s")
n0(Na[2],"100%")
local y3=120/f6
for j=1,y3 do
local I5,Hd,Sa=0,0,0
for k=1,f6 do
local n=id-120+(j-1)*f6+k
local b=T8[n%120+1]
if n>=0 and b.id==n then
I5=math.max(I5,b.gain/b.time)
Hd+=b.fill
Sa+=b.time
end
end
for i=1,2 do
local r=i==1 and (q7>0 and I5/q7 or 0) or (Sa>0 and Hd/Sa or 0)
local v1=S8[i][j]
if not v1 then
local x=math.floor((j-1)*464/y3)
local w=math.floor(j*464/y3)-x
local B0=r1(18+x,145+(i-1)*94,w,0,R8)
B0.AnchorPoint=Vector2.new(0,1)
v1={b=B0,w=w}
S8[i][j]=v1
end
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if v1.h~=h then
v1.b.Size=u(v1.w,h)
v1.h=h
v1.b.BackgroundColor3=i==1 and (r>=0.7 and Q8 or R8) or (r>=0.85 and sg or r>=0.55 and Q8 or R8)
end
end
end
end
function a0.updateStats(s3)
local b0=os.clock()
local dt=b0-a1
if dt<1 and not s3 then return end
local U8=b0-Z0
local id=math.max(0,math.ceil(U8/30)-1)
if dt>=1 then
a1=b0
if not j5 or not j5.Parent then j5=z7:FindFirstChild("Honey") end
local F0=j5 and j5.Value
local r7=F0 and S0 and math.max(0,F0-S0) or 0
S0=F0
Oa+=r7
while B1>0 and b0-I1[T0]>=3600 do
Pa-=Gd[T0]
T0=T0%3601+1
B1-=1
end
if r7>0 then
local Id=(T0+B1-1)%3601+1
I1[Id]=b0;Gd[Id]=r7
B1+=1;Pa+=r7
end
local b=T8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=r7
local Jd=j6.Value
if Jd>0 then b.fill+=math.clamp(G4.Value/Jd,0,1)*dt end
if b0>=Ed then
Ed=b0+15
local d0=m0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-D6).Magnitude>1 then
local ok,v=pcall(zc,d0.Value.Position)
if ok and v and v>0 then Fd+=v;h1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
n0(C4[4],O2(S0))
n0(C4[5],O2(S0 and Oa))
n0(C4[6],L7(U8))
if s3 or b0>=Dd then
Dd=b0+5*f6
n0(C4[1],O2(S0 and Pa))
n0(C4[2],O2(S0 and U8>0 and Oa*3600/U8 or nil))
n0(C4[3],O2(h1>0 and Fd/h1 or nil))
ug(id)
end
end
end
e4="Settings"
local s7="bss_field_v3_"..tostring(m0.UserId)..".json"
local V8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function Ta(x9)
if V8 and not x9 then return false end
h0.hold=h0.hold or 0.18
if not writefile then return false end
local p0={version=3,themeName=a0.themeName,userId=m0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
autoSp=H7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=M1[1],discovered=table.clone(c1.extra),tokenPriority={},misc=table.clone(h0),panel=a0.farmPanel}
for _,t in ipairs(K3) do p0.tokenPriority[t.id]=t.priority end
local ok,Y2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(s7) then return end
local L1=X8:JSONEncode(p0)
writefile(s7,L1)
a0.savedData=X8:JSONDecode(L1)
end)
if not ok then warn(Y2) end
return ok
end
local function vg()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local U0=isfile(s7) and s7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(U0) then
local L1=readfile(U0)
local Kd=X8:JSONDecode(L1)
if U0==s7 then a0.savedData=Kd end
return Kd
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=m0.UserId then return nil end
return p0
end
local function wg(p0)
if not p0 then return false end
a0.applyTheme(p0.themeName)
local function Ld(x,k2,xg)
return type(x)=="number" and math.clamp(x,1,xg) or k2
end
a0.walkSpeed=Ld(p0.walkSpeed,a0.walkSpeed,g6.maxWalkSpeed)
a0.jumpPower=Ld(p0.jumpPower,a0.jumpPower,g6.maxJumpPower)
q5.Text=tostring(a0.walkSpeed); r5.Text=tostring(a0.jumpPower)
a0.movementReady=false
a0.setOutsideOnly(p0.outsideOnly==true)
a0.setSpeed(p0.speedOn~=false)
a0.setJump(p0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local t7=type(p0.misc)=="table" and p0.misc or {}
h0.hold=t7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(t7)
for k,O3 in pairs(ui.set) do O3(t7[k]==true or (k=="air" and t7.air==nil)) end
for k,r6 in pairs(ui.boxes) do r6(t7[k]) end
xe(p0.autoSp==true)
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
if d1[p0.selectedField] then table.insert(M1,p0.selectedField) end
for c0,b in pairs(E7) do b.BackgroundColor3=c0==M1[1] and E4 or y2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then c1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,t in ipairs(K3) do
if type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
h6[t.id]=t.priority or nil
end
end
c1.draw(true)
end
local y4=p0.panel~="field"
a0.farmPanel=y4 and "token" or "field"
l2.Visible=y4;t2.Visible=not y4
E2.BackgroundColor3=y4 and v7 or y2
F2.BackgroundColor3=y4 and y2 or w7
Y7=true
z0.reset()
return true
end
do
local u=UDim2.fromOffset
do
local g0="BeeFieldRenderMode61"
local u2=f1(F1,u(18,6),u(222,30),"Render + RAM  ▾")
u2.TextSize=13
local P1=workspace:GetAttribute(g0)
local function A2(o3)
a0.eco=o3
if a0.resizePlots then a0.resizePlots() end
u2.Text="Render + RAM  ·  Mức "..o3.."  •  Đã khóa"
u2.Active=false
u2.AutoButtonColor=false
end
if P1 then
A2(P1)
else
local l0=Instance.new("Frame",F1)
a0.renderMenu=l0
l0.Position=u(10,38);l0.Size=u(476,222)
l0.ZIndex=55;l0.BorderSizePixel=0;l0.Active=true;l0.Visible=false
H0(l0);a0.shade(l0,7,1,78);a0.rim(l0,0.42)
local t6=w1(l0,14,6,450,25,"Chọn một mức • Chỉ khôi phục khi rời game rồi vào lại",true)
t6.ZIndex=56
local d2={}
local p1
local n4=f1(l0,u(246,176),u(216,34),"Áp dụng")
local k4=f1(l0,u(14,176),u(218,34),"Đóng")
n4.ZIndex=56;k4.ZIndex=56
local function Ua(i)
p1=i
for j,b in ipairs(d2) do b.BackgroundColor3=j==i and e0[3] or e0[4] end
n4.Text=i and ("Xác nhận mức "..i) or "Chọn mức trước"
n4.BackgroundColor3=i and e0[3] or e0[5]
end
for i,t in ipairs({"1   •   Nhẹ     |     Giảm bóng, hậu kỳ và bộ nhớ Stats","2   •   Vừa     |     Giảm hạt, ánh sáng và cập nhật UI","3   •   Mạnh     |     Tối giản hiệu ứng, vẫn nhìn thấy game"}) do
local b=f1(l0,u(14,32+46*(i-1)),u(448,40),t)
b.ZIndex=56;b.TextSize=13
d2[i]=b
b.Activated:Connect(function() Ua(i) end)
end
local function yg(o3)
local Va=game:GetService("Lighting")
local function Wa(v)
if v:IsA("PostEffect") then v.Enabled=false end
end
Va.GlobalShadows=false
for _,v in ipairs(Va:GetChildren()) do Wa(v) end
Va.ChildAdded:Connect(Wa)
if o3>=2 then
local function Md(v)
if v:IsA("ParticleEmitter") then
if o3==3 then v.Enabled=false;v:Clear()
elseif v.Rate>8 then v.Rate=8 end
elseif v:IsA("Light") then
v.Shadows=false
elseif v:IsA("PostEffect") then
Wa(v)
elseif o3==3 and (v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles")) then
v.Enabled=false
end
end
workspace.DescendantAdded:Connect(Md)
task.spawn(function()
local n=0
local function v8(A1)
for _,v in ipairs(A1:GetChildren()) do
if v.Parent then
Md(v)
n+=1
if n%200==0 then task.wait() end
v8(v)
end
end
end
v8(workspace)
end)
end
return true
end
u2.Activated:Connect(function()
if workspace:GetAttribute(g0) then return end
a0.themeMenu.Visible=false
Ua(nil)
l0.Visible=not l0.Visible
end)
k4.Activated:Connect(function() l0.Visible=false end)
n4.Activated:Connect(function()
if not p1 or workspace:GetAttribute(g0) then return end
local o3=p1
local ok,m2=pcall(yg,o3)
if not ok or not m2 then
t6.Text="Không áp dụng được mức "..o3..". Hãy chọn mức khác."
Ua(nil)
return
end
workspace:SetAttribute(g0,o3)
A2(o3)
l0.Visible=false
end)
end
end
do
local D4={{"Thanh Lam",table.clone(e0)},
{"Tử Sắc",{Color3.fromRGB(16,12,27),Color3.fromRGB(242,236,255),Color3.fromRGB(96,60,145),Color3.fromRGB(37,28,56),Color3.fromRGB(73,55,97),Color3.fromRGB(188,176,209),Color3.fromRGB(25,19,39),Color3.fromRGB(198,154,255)}},
{"Huyết Đỏ",{Color3.fromRGB(18,13,20),Color3.fromRGB(255,239,238),Color3.fromRGB(140,45,54),Color3.fromRGB(48,27,36),Color3.fromRGB(87,48,59),Color3.fromRGB(205,176,182),Color3.fromRGB(33,19,27),Color3.fromRGB(255,129,117)}},
{"Hoàng Kim",{Color3.fromRGB(16,15,17),Color3.fromRGB(255,245,221),Color3.fromRGB(119,81,28),Color3.fromRGB(42,36,31),Color3.fromRGB(81,69,49),Color3.fromRGB(205,191,158),Color3.fromRGB(28,25,23),Color3.fromRGB(255,212,119)}},
{"Lục Ngọc",{Color3.fromRGB(7,20,19),Color3.fromRGB(230,255,244),Color3.fromRGB(22,96,71),Color3.fromRGB(19,45,40),Color3.fromRGB(39,80,71),Color3.fromRGB(159,190,175),Color3.fromRGB(13,33,31),Color3.fromRGB(105,239,165)}},
{"Băng Sương",{Color3.fromRGB(7,17,30),Color3.fromRGB(234,249,255),Color3.fromRGB(22,96,137),Color3.fromRGB(19,44,64),Color3.fromRGB(43,74,97),Color3.fromRGB(164,196,216),Color3.fromRGB(11,31,49),Color3.fromRGB(131,229,255)}}}
local Xa=f1(F1,u(254,6),u(224,30),"")
local l0=Instance.new("Frame",F1)
l0.Position=u(10,38)
l0.Size=u(476,222)
l0.ZIndex=50
l0.BorderSizePixel=0
l0.Active=true
l0.Visible=false
H0(l0)
a0.shade(l0,7,1,78);a0.rim(l0,0.42)
local R3={}
function a0.applyTheme(id)
if type(id)=="string" then
for i,t in ipairs(D4) do if t[1]==id then id=i;break end end
end
if type(id)~="number" or not D4[id] then id=1 end
l0.Visible=false
if a0.theme==id then return end
local p=D4[id][2]
if a0.theme or id~=1 then
local function n0(o,k)
local k2=o[k]
for i,v in ipairs(e0) do
if k2==v then o[k]=p[i];return end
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
E4,y2,v7,w7=p[3],p[4],p[3],p[3]
for g,P5 in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[P5[1]],p[P5[2]]) end
end
end
a0.theme=id
a0.themeName=D4[id][1]
Xa.Text="Màu giao diện  ·  "..D4[id][1].."  ▾"
Xa.TextSize=13
for i,b in ipairs(R3) do
b.Text=(i==id and "✓  " or "")..D4[i][1]
b.TextColor3=D4[i][2][8]
end
end
for i,v2 in ipairs(D4) do
local k=i-1
local b=f1(l0,u(10+k%2*232,12+math.floor(k/2)*68),u(224,60),"")
R3[i]=b
b.ZIndex=51
b.TextSize=15
local X2=Instance.new("Frame",l0)
X2.Size=b.Size
X2.Position=b.Position
X2.ZIndex=51
X2.BackgroundColor3=Color3.new(1,1,1)
X2.BorderSizePixel=0
H0(X2)
local Nd=a0.rim(X2,0.4)
Nd.Name="PreviewRim"
Nd.Color=v2[2][8]
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",X2)
g.Color=ColorSequence.new(v2[2][1],v2[2][3])
g.Rotation=24
b.Activated:Connect(function() a0.applyTheme(i) end)
end
a0.themeMenu=l0
Xa.Activated:Connect(function()
if a0.renderMenu then a0.renderMenu.Visible=false end
l0.Visible=not l0.Visible
end)
a0.applyTheme(1)
end
w1(F1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,zg=d3(F1,u(435,225),u(40,20),false,function(v) h0.standalone=v end)
ui.set.standalone=zg
local Ya=A7(F1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
h0.delay=math.clamp(tonumber(v) or h0.delay,0.12,1)
Ya.Text=string.format("%.2f",h0.delay)
end
ui.boxes.delay(h0.delay)
Ya.FocusLost:Connect(function() ui.boxes.delay(Ya.Text) end)
w1(F1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,X6=d3(F1,u(435,77),u(40,20),true,function(on) h0.air=on end)
ui.set.air=X6
w1(F1,18,106,400,22,"Speed chỉ ngoài field")
local _,Ag=d3(F1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=Ag
local Od=f1(F1,u(18,140),u(222,38),"Lưu cấu hình")
Od.BackgroundColor3=E4
local Bg=f1(F1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local p3=w1(F1,18,192,466,25,"",true)
w1(F1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local Pd=w1(F1,18,245,465,21,"",true)
Pd.TextSize=11
local function Cg()
local p0=vg()
if p0 and a0.autoFarm then w8() end
p3.Text=wg(p0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function Qd()
local ok,W3=pcall(Cg)
V8=not ok
if not ok then
p3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(W3))
end
end
Od.Activated:Connect(function()
local Rd=Ta(true)
if Rd then V8=false end
p3.Text=Rd and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
Bg.Activated:Connect(Qd)
Qd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
local k1=game:GetService("Stats")
local r3
local function Dg()
local t5=k1:GetTotalMemoryUsageMb()
r3=r3 or t5
if a0.minimized or a0.activeTab~="setting" then return end
local ok,Za=pcall(function() return k1:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.LuaHeap) end)
local Eg=ok and Za and Za>0 and string.format("%.0f MB",Za) or "—"
n0(Pd,string.format("Roblox  %.0f MB (%+.0f)    •    Lua  %s    •    Instances  %d",t5,t5-r3,Eg,k1.InstanceCount))
end
while a0.scriptEnabled do
pcall(Dg)
task.wait(10)
if a0.scriptEnabled and not V8 and not Ta() then p3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(m6.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
m6.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
C7.MouseButton1Click:Connect(function()
Ta()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
O1:Destroy()
end)
i9.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(q5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,g6.maxWalkSpeed); q5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
j9.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(r5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,g6.maxJumpPower); r5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
do
local N0={}
function a0.refreshLocate()
local Sd={}
local function w3(B0,Q0,B5)
if not B0 or not B0:IsA("BasePart") then return end
Sd[B0]=true
He(B0,Q0,B5)
end
if N0.vic then
local B5=Color3.fromRGB(255,124,144)
local Td=m5:FindFirstChild("WaitingThorn")
if Td then w3(Td,"Vicious Thorn",B5)
else
for _,l3 in ipairs(F4:GetChildren()) do
if l3:IsA("Model") and l3.Name:lower():find("vicious") then
w3(M7(l3),"Vicious · Lv "..(l3.Name:match("%d+") or "?"),B5)
end
end
end
end
if N0.windy then
w3(y7:FindFirstChild("Windy"),"Windy · Lv "..(Ie() or "?"),Color3.fromRGB(103,202,255))
end
if N0.stickers then
local n=0
for _,B0 in ipairs(i6:GetChildren()) do
if B0.Name=="HiddenStickerPart" then
n+=1
w3(B0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for B0 in pairs(a0.markers) do if not Sd[B0] then A5(B0) end end
end
local function ab(n1,g0)
local p3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
n1.Activated:Connect(function()
if a0.minimized then return end
local on=not N0[g0]
N0[g0]=on or nil
n1.Thumb.BackgroundColor3=on and e0[1] or e0[2]
l5:Create(n1.Thumb,p3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
l5:Create(n1,p3,{BackgroundColor3=on and e0[8] or e0[5]}):Play()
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
a0.connect(m0.CharacterAdded,function()
task.wait(0.1)
if not a0.scriptEnabled then return end
z0.reset()
a0.syncMovement()
end)
end
local ok,Y2=pcall(Z0)
bb()
if not ok then
if W8 then W8:Destroy() end
local c4="BeeField ["..e4.."] "..tostring(Y2)
warn(c4)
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
b.Text=c4
b.Activated:Connect(function() l0:Destroy() end)
l0.Name="BeeFieldError"
l0:SetAttribute("BeeFieldManaged",true)
l0.ResetOnSpawn=false
end
end
