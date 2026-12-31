local f4,pg,W8="Start"
local K3
local function cb()
if K3 then K3:Destroy() K3=nil end
end
local function m5(j0,c0)
f4=c0
local Q0=j0:FindFirstChild(c0) or j0:WaitForChild(c0,15)
if not Q0 and pg then
K3=Instance.new("ScreenGui")
K3.Name="BeeFieldLoading"
K3.ResetOnSpawn=false
K3.DisplayOrder=500
local o0=Instance.new("TextLabel",K3)
o0.Size=UDim2.fromOffset(330,36)
o0.Position=UDim2.fromOffset(12,90)
o0.BackgroundColor3=Color3.fromRGB(11,15,26)
o0.TextColor3=Color3.fromRGB(230,237,243)
o0.Text="BeeField • Đang chờ "..c0
K3.Parent=pg
end
if not Q0 then Q0=j0:WaitForChild(c0,75) end
cb()
if not Q0 then error("Thiếu "..c0.." sau 90 giây",0) end
return Q0
end
local function u7(j0,c0)
local b1=j0:FindFirstChild(c0)
if b1 then return b1 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function Z0()
local db    = game:GetService("Players")
local x2        = game:GetService("UserInputService")
local n5 = game:GetService("TweenService")
local c3 = game:GetService("RunService")
local X8 = game:GetService("HttpService")
local y2
pcall(function() y2=game:GetService("VirtualInputManager") end)
local m0=db.LocalPlayer
f4="LocalPlayer"
if not m0 then
local L3=os.clock()+60
repeat
task.wait(0.1)
m0=db.LocalPlayer
until m0 or os.clock()>=L3
if not m0 then error("LocalPlayer unavailable",0) end
end
pg=m5(m0,"PlayerGui")
local Y8=pg:FindFirstChild("BeeFieldError")
if Y8 and Y8:GetAttribute("BeeFieldManaged")==true then Y8:Destroy() end
local h6 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(11,15,26),Color3.fromRGB(230,237,243),Color3.fromRGB(25,89,138),Color3.fromRGB(26,35,50),Color3.fromRGB(46,58,82),Color3.fromRGB(154,164,178),Color3.fromRGB(17,24,39),Color3.fromRGB(123,186,255)}
local F4  = e0[3]
local z2 = e0[4]
local v7 = e0[3]
local w7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local M3 = {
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
local i6, x7 = {}, {}
local c1={byId={},extra={}}
function c1.texture(M1)
if type(M1)~="string" then return nil end
local n=M1:match("[?&]id=(%d+)") or M1:match("^rbxassetid://(%d+)$") or M1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function c1.insert(M1,c0,a2,N3)
local id=c1.texture(M1)
if not id then return end
if c1.byId[id] then return c1.byId[id] end
if N3 and #M3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=a2==true,emoji=""}
table.insert(M3,t)
c1.byId[id]=t
if N3 then c1.extra[id]=t.name end
i6[id]=t.priority or nil
if not N3 then x7[id]=t.name end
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
local A1=x:GetAttribute("TokenType")
if type(A1)~="string" or #A1>32 or A1=="" then A1=nil end
c1.insert(id,A1,false,true)
end
for _, t in ipairs(M3) do
if t.priority then
i6[t.id] = true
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
local N1 = {}
local a9 = m5(workspace,"Collectibles")
local eb = m5(workspace,"Particles")
local y7 = u7(workspace,"NPCBees")
local j6 = u7(workspace,"HiddenStickers")
local o5 = u7(eb,"WTs")
local G4 = u7(workspace,"Monsters")
local z7 = m5(m0,"CoreStats")
local H4 = m5(z7,"Pollen")
local k6 = m5(z7,"Capacity")
f4="UI"
do
local d3=workspace:FindFirstChild("FlowerZones")
if d3 then
for c0,p0 in pairs(d1) do
local s2=d3:FindFirstChild(c0)
if s2 and s2:IsA("BasePart") then
p0.zone=s2
p0.pos=s2.Position
end
end
end
end
local function b2(d0, f0)
if not f0 then return false end
if f0.zone and f0.zone.Parent then
local s2=f0.zone
local p=s2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=s2.Size.X/2 and math.abs(p.Z)<=s2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-f0.pos.Y)>=15 then return false end
local Zd = math.abs(d0.X - f0.pos.X)
local ae = math.abs(d0.Z - f0.pos.Z)
return Zd <= f0.sizeX / 2 and ae <= f0.sizeZ / 2
end
local function p5(u0)
local d0 = u0.Position
for c0, p0 in pairs(d1) do
if b2(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function gb(u0)
local n, _ = p5(u0)
return n
end
function a0.formatAmount(n)
if not n then return "—" end
for _,l6 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return l6=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,l6) end
n=n/1000
end
return "999+ Qi"
end
local function n0(o0,E0)
if o0.Text~=E0 then o0.Text=E0 end
end
local function b9(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function I0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function f3(B1, d0, C1, be, hb)
local I4 = Instance.new("Frame")
I4.Size = C1
I4.Position = d0
I4.BackgroundTransparency = 1
I4.Parent = B1
local o1 = Instance.new("Frame")
o1.Size = UDim2.new(1, 0, 1, 0)
o1.BackgroundColor3 = e0[5]
o1.BorderSizePixel = 0
o1.Parent = I4
I0(o1, 999)
local d2 = Instance.new("Frame")
d2.Size = UDim2.new(1, -4, 1, -4)
d2.BackgroundColor3 = e0[2]
d2.BorderSizePixel = 0
d2.AnchorPoint = Vector2.new(0, 0.5)
d2.Parent = o1
I0(d2, 999)
local c9 = Instance.new("UIAspectRatioConstraint", d2)
c9.AspectRatio = 1
c9.AspectType = Enum.AspectType.ScaleWithParentSize
c9.DominantAxis = Enum.DominantAxis.Height
local E0 = be or false
local function ce(on)
local de = o1.AbsoluteSize.X
local ee  = o1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, de - ee - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function d9(on, fe)
E0 = on
local ib  = ce(on)
local jb = on and e0[8] or e0[5]
d2.BackgroundColor3=on and e0[1] or e0[2]
if fe then
local q3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
n5:Create(d2,  q3, {Position = ib}):Play()
n5:Create(o1, q3, {BackgroundColor3 = jb}):Play()
else
d2.Position = ib
o1.BackgroundColor3 = jb
end
if hb then hb(E0) end
end
local X0 = Instance.new("TextButton")
X0.Size = UDim2.new(1, 0, 1, 0)
X0.BackgroundTransparency = 1
X0.Text = ""
X0.Parent = I4
X0.MouseButton1Click:Connect(function()
d9(not E0, true)
end)
task.defer(function()
d9(E0, false)
end)
return I4, function(ge) d9(ge, true) end
end
local function f1(B1, d0, C1, D0)
local b = Instance.new("TextButton", B1)
b.Position, b.Size, b.Text = d0, C1, D0
b9(b); return b
end
local function A7(B1, d0, C1, ph)
local b = Instance.new("TextBox", B1)
b.Position, b.Size = d0, C1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
b9(b); return b
end
local function B7(B1, d0, C1, D0)
local l = Instance.new("TextLabel", B1)
l.Position, l.Size, l.Text = d0, C1, D0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
b9(l); return l
end
local function f9(B1, he)
local u=UDim2.fromOffset
local O1=Instance.new("Frame",B1)
O1.Size=u(218,76)
O1.BackgroundColor3=e0[7]
O1.BorderSizePixel=0
I0(O1,10)
local m6=e0[8]
local function o0(x,y,w,h,R0,C1,r3)
local l=Instance.new("TextLabel",O1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=R0;l.TextColor3=r3;l.TextSize=C1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
o0(13,6,130,28,he,15,m6)
local s0=o0(142,10,64,21,"",11,e0[2])
s0.TextXAlignment=Enum.TextXAlignment.Center
s0.BackgroundTransparency=0
I0(s0,7)
o0(13,38,90,28,"Locate",13,e0[6])
local o1=Instance.new("TextButton",O1)
o1.Size=u(48,24);o1.Position=u(158,40)
o1.Text="";o1.AutoButtonColor=false;o1.BackgroundColor3=e0[5]
I0(o1,12)
local d2=Instance.new("Frame",o1)
d2.Name="Thumb";d2.Size=u(18,18);d2.Position=u(3,3)
d2.BackgroundColor3=e0[2];d2.BorderSizePixel=0
I0(d2,9)
return O1,s0,o1
end
local P1 = Instance.new("ScreenGui", pg)
W8=P1
P1.Name = "PlayerControlUI"; P1.ResetOnSpawn = false
do
local g9,q5={},{}
a0.markers=q5
function a0.connect(ie,je)
table.insert(g9,ie:Connect(je))
end
local function ke()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(g9) do c:Disconnect() end
table.clear(g9)
for _,J4 in pairs(q5) do
J4.ind:Destroy()
end
table.clear(q5)
end
P1.Destroying:Connect(ke)
P1:SetAttribute("BeeFieldManaged",true)
for _,l2 in ipairs(P1.Parent:GetChildren()) do
if l2~=P1 and l2.Name==P1.Name and l2:GetAttribute("BeeFieldManaged")==true then l2:Destroy() end
end
end
local O3 = Instance.new("Frame", P1)
O3.Size = UDim2.fromOffset(500,35)
O3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,le)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=le
a0.gradients[g]={a,b}
end
O3.BorderSizePixel=0
function a0.rim(f,me)
local M0=Instance.new("UIStroke",f)
M0.Color=e0[8]
M0.Thickness=1
M0.Transparency=me
return M0
end
function a0.trim(f,kb)
a0.rim(f,0.55)
for _,D2 in ipairs({0,1}) do
for _,Q2 in ipairs({6,17}) do
local r5=Instance.new("Frame",f)
r5.AnchorPoint=Vector2.new(D2,kb)
r5.Position=UDim2.fromScale(D2,kb)
r5.Size=UDim2.fromOffset(Q2==6 and 2 or Q2,Q2==6 and Q2 or 2)
r5.BackgroundColor3=e0[8]
r5.BorderSizePixel=0
r5.ZIndex=6
end
end
end
a0.shade(O3,1,3,8)
a0.trim(O3,0)
local R0 = Instance.new("TextLabel", O3)
R0.Size = UDim2.new(1,0,0,35); R0.Position = UDim2.new(0,0,0,0)
R0.BackgroundTransparency=1
R0.Text = "   Infinital - Bee Swarm Simulator"
R0.TextColor3 = e0[8]; R0.Font = Enum.Font.GothamBold
R0.TextSize = 16; R0.TextTransparency = 0
R0.TextXAlignment = Enum.TextXAlignment.Left
local C7 = f1(R0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
C7.BackgroundColor3 = e0[1]; C7.Font = Enum.Font.GothamBold; C7.TextColor3=Color3.fromRGB(255,141,151)
local n6 = f1(R0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
n6.BackgroundColor3 = e0[1]; n6.Font = Enum.Font.GothamBold; n6.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",O3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local o6 = Instance.new("Frame", a0.body)
o6.Size = UDim2.new(1,0,0,30); o6.Position = UDim2.fromOffset(0,0)
o6.BackgroundColor3 = e0[7]; o6.BorderSizePixel = 0
local g3 = Instance.new("Frame", a0.body)
g3.Size = UDim2.new(1,0,0,270); g3.Position = UDim2.fromOffset(0,30)
g3.BackgroundColor3 = e0[1]; g3.BorderSizePixel = 0
a0.shade(g3,7,1,78)
a0.trim(g3,1)
local R2 = Instance.new("Frame", g3)
R2.Size=UDim2.fromScale(1,1);R2.BackgroundTransparency=1;R2.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,117,"Tốc độ di chuyển"},{141,117,"Sức nhảy"}}) do
local A0=Instance.new("Frame",R2)
A0.Size=u(246,v[2]);A0.Position=u(12,v[1])
A0.BorderSizePixel=0;A0.BackgroundColor3=e0[7]
I0(A0,10);a0.rim(A0,0.76)
local R0=B7(A0,u(12,6),u(214,23),v[3])
R0.BackgroundTransparency=1;R0.TextXAlignment=Enum.TextXAlignment.Left
R0.TextColor3=e0[2];R0.TextSize=14
end
end
local g4 = Instance.new("Frame", R2)
g4.Name = "BeeContainer"
g4.Position=UDim2.fromOffset(270,12);g4.Size=UDim2.fromOffset(218,246)
g4.BackgroundTransparency = 1
local h9 = Instance.new("UIListLayout", g4)
h9.Padding=UDim.new(0,9);h9.HorizontalAlignment=Enum.HorizontalAlignment.Center
h9.SortOrder = Enum.SortOrder.LayoutOrder
local s5  = A7(R2, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local i9  = f1(R2, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local t5  = A7(R2, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local j9  = f1(R2, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local S0,s3,a1,Q1={},{},{},nil
local function P3(g0)
if a1[g0]~=nil and S0.Parent and S0[g0]==a1[g0] then
S0[g0]=s3[g0]
end
if g0=="JumpPower" and Q1~=nil then
if S0.Parent and S0.UseJumpPower then S0.UseJumpPower=Q1 end
Q1=nil
end
a1[g0],s3[g0]=nil,nil
end
function a0.releaseMovement()
P3("WalkSpeed")
P3("JumpPower")
end
local function lb(g0,S2,E0,t3)
if not S2 then P3(g0);return end
if g0=="JumpPower" then
if Q1==nil then Q1=S0.UseJumpPower end
if not S0.UseJumpPower then S0.UseJumpPower=true end
end
local k9=S0[g0]
if k9~=a1[g0] then s3[g0]=k9;a1[g0]=nil end
if t3 or k9<E0 then
S0[g0]=E0
a1[g0]=S0[g0]
end
end
function a0.syncMovement(t3)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=m0.Character and m0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=S0 then
a0.releaseMovement()
S0=h
end
local S2=a0.speedOn
if S2 and a0.outsideOnly then
local j0=m0.Character:FindFirstChild("HumanoidRootPart")
S2=j0~=nil and p5(j0)==nil
end
lb("WalkSpeed",S2,a0.walkSpeed,t3=="WalkSpeed")
lb("JumpPower",a0.jumpOn,a0.jumpPower,t3=="JumpPower")
end
local u=UDim2.fromOffset
local function x0(y,o0,s1,X0,g0)
local l=B7(R2,u(22,y),u(53,35),o0)
l.BackgroundTransparency=1;l.TextSize=13
s1.Position=u(77,y);s1.Size=u(70,35)
X0.Position=u(151,y);X0.Size=u(48,35)
local _,Q3=f3(R2,u(205,y+7),u(40,20),true,function(on)
a0[g0]=on
a0.syncMovement()
end)
return Q3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=x0(66,"Speed",s5,i9,"speedOn")
a0.setJump=x0(195,"Jump",t5,j9,"jumpOn")
s5.Text=tostring(a0.walkSpeed)
t5.Text=tostring(a0.jumpPower)
end
for _,b in ipairs({s5,t5,i9,j9}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
local _, p6,    ne     = f9(g4, "Vicious Bee")
local _, l9,  oe   = f9(g4, "Windy Bee")
local _, D7,   pe = f9(g4, "Sticker")
local E2 = Instance.new("Frame", g3)
E2.Size = UDim2.new(1,0,1,0); E2.BackgroundTransparency = 1; E2.Visible = false
local R3 = Instance.new("Frame", E2)
R3.Position = UDim2.fromOffset(253,10); R3.Size = UDim2.fromOffset(115,40)
R3.BackgroundColor3 = e0[7]; R3.BorderSizePixel = 0
R3.BackgroundTransparency = 0.3; I0(R3)
local h4 = Instance.new("TextLabel", R3)
h4.Position = UDim2.fromOffset(5,0); h4.Size = UDim2.fromOffset(63,40)
h4.BackgroundTransparency = 1; h4.Text = "Auto Farm"
h4.TextColor3 = e0[2]; h4.Font = Enum.Font.GothamBold
h4.TextSize = 11; h4.TextXAlignment = Enum.TextXAlignment.Left
local t2 = Instance.new("TextLabel", R3)
t2.Position = UDim2.fromOffset(69,7); t2.Size = UDim2.fromOffset(41,26)
t2.Text = "False"; t2.TextColor3 = e0[2]
t2.Font = Enum.Font.GothamBold; t2.TextSize = 11
t2.BackgroundColor3 = e0[1]; t2.BorderSizePixel = 0
I0(t2)
local i4 = f1(E2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
i4.BackgroundColor3 = e0[4]
local y0 = Instance.new("TextLabel", E2)
y0.Position = UDim2.new(0,253,0,100); y0.Size = UDim2.new(0.514,-20,0,25)
y0.BackgroundColor3 = e0[7]; y0.Text = "Mục tiêu: --"
y0.TextColor3 = e0[2]; y0.Font = Enum.Font.Gotham; y0.TextSize = 12
I0(y0)
local q6 = Instance.new("Frame", E2)
q6.Size = UDim2.new(0.486,0,1,0); q6.BackgroundTransparency = 1
local r6 = Instance.new("Frame", q6)
r6.Size = UDim2.new(1,0,0,30); r6.Position = UDim2.new(0,10,0,10)
r6.BackgroundTransparency = 1
local F2 = Instance.new("TextButton", r6)
F2.Size = UDim2.new(0.5,-5,1,0); F2.Position = UDim2.new(0,0,0,0)
F2.BackgroundColor3 = v7; F2.BorderSizePixel = 0
F2.Text = "Token"; F2.Font = Enum.Font.GothamBold
F2.TextSize = 13; F2.TextColor3 = e0[2]
I0(F2, 6)
local G2 = Instance.new("TextButton", r6)
G2.Size = UDim2.new(0.5,-5,1,0); G2.Position = UDim2.new(0.5,5,0,0)
G2.BackgroundColor3 = z2; G2.BorderSizePixel = 0
G2.Text = "Field"; G2.Font = Enum.Font.GothamBold
G2.TextSize = 13; G2.TextColor3 = e0[2]
I0(G2, 6)
local m2 = Instance.new("ScrollingFrame", q6)
m2.Size = UDim2.new(1,-20,0,210); m2.Position = UDim2.new(0,10,0,50)
m2.BackgroundColor3 = e0[1]; m2.BorderSizePixel = 0
m2.ScrollBarThickness = 6; m2.CanvasSize = UDim2.new(0,0,0,0)
I0(m2)
local u2 = Instance.new("ScrollingFrame", q6)
u2.Size = UDim2.new(1,-20,0,210); u2.Position = UDim2.new(0,10,0,50)
u2.BackgroundColor3 = e0[1]; u2.BorderSizePixel = 0
u2.ScrollBarThickness = 6; u2.CanvasSize = UDim2.new(0,0,0,0)
u2.Visible = false
I0(u2)
local u5 = Instance.new("UIGridLayout", u2)
u5.CellSize = UDim2.new(0,210,0,32)
u5.CellPadding = UDim2.new(0,4,0,4)
u5.HorizontalAlignment = Enum.HorizontalAlignment.Left
u5.SortOrder = Enum.SortOrder.LayoutOrder
local mb = Instance.new("UIPadding", u2)
mb.PaddingLeft = UDim.new(0,5); mb.PaddingTop = UDim.new(0,4)
do
local e2={}
local function qe()
local X0=Instance.new("TextButton",m2)
X0.Size=UDim2.fromOffset(210,26)
X0.BorderSizePixel = 0
X0.Font = Enum.Font.Gotham
X0.TextSize = 11
X0.TextColor3 = e0[2]
X0.TextXAlignment = Enum.TextXAlignment.Left
I0(X0, 4)
local nb = Instance.new("UIPadding", X0)
nb.PaddingLeft = UDim.new(0,29)
nb.PaddingRight = UDim.new(0,4)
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
i6[t.id]=t.priority or nil
X0.BackgroundColor3=t.priority and F4 or z2
end)
return x0
end
local T0,v5
function c1.draw(t3)
local n=#M3
if v5~=n then
v5=n
m2.CanvasSize=UDim2.fromOffset(0,n*30+6)
end
if a0.activeTab~="farm" or not m2.Visible or a0.minimized then
T0=nil
return
end
local U0=math.clamp(math.floor(m2.CanvasPosition.Y/30),1,math.max(1,n-9))
if T0==U0 and t3~=true then return end
T0=U0
for k=1,10 do
local i=U0+k-1
local t=M3[i]
local x0=e2[(i-1)%10+1]
if not x0 then
x0=qe()
e2[(i-1)%10+1]=x0
end
local b=x0.button
if t~=x0.token or t3==true then
x0.token=t
b.Visible=t~=nil
if t then
b.Position=UDim2.fromOffset(5,4+30*(i-1))
b.Text=t.name
b.BackgroundColor3=t.priority and F4 or z2
x0.icon.Image=t.id
end
end
end
end
for _,t in ipairs(M3) do c1.byId[t.id]=t end
m2:GetPropertyChangedSignal("CanvasPosition"):Connect(c1.draw)
m2:GetPropertyChangedSignal("Visible"):Connect(c1.draw)
E2:GetPropertyChangedSignal("Visible"):Connect(c1.draw)
a0.body:GetPropertyChangedSignal("Visible"):Connect(c1.draw)
c1.draw()
a0.connect(a9.DescendantAdded,function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then c1.observe(x.Parent)
elseif x.Name=="C" then c1.observe(x) end
end)
for _,x in ipairs(a9:GetChildren()) do c1.observe(x) end
end
local re = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local E7 = {}
local function se(c0)
for _, n in ipairs(N1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(re) do
local fb = Instance.new("TextButton", u2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = z2
fb.LayoutOrder = i
I0(fb, 4)
local te = Instance.new("UIPadding", fb)
te.PaddingLeft = UDim.new(0,33)
E7[n] = fb
fb.MouseButton1Click:Connect(function()
if se(n) then
table.clear(N1)
fb.BackgroundColor3 = z2
else
table.clear(N1)
table.insert(N1, n)
for c0, X0 in pairs(E7) do
X0.BackgroundColor3 = c0 == n and w7 or z2
end
end
end)
end
do
local ue={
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
local ob={}
local d3=workspace:FindFirstChild("FlowerZones")
for c0,X0 in pairs(E7) do
local e1=Instance.new("ImageLabel")
e1.Name="FieldIcon"
e1.BackgroundTransparency=1
e1.AnchorPoint=Vector2.new(0,0.5)
e1.Position=UDim2.new(0,-29,0.5,0)
e1.Size=UDim2.fromOffset(24,24)
e1.ScaleType=Enum.ScaleType.Fit
e1.Active=false
e1.Image=ue[c0] or ""
e1.Parent=X0
ob[c0]=e1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function pb(S3,e1)
if not S3 then return false end
local h3=S3:FindFirstChild("FieldIcon") or S3:FindFirstChild("Icon") or S3
local M1
if h3:IsA("ImageLabel") or h3:IsA("ImageButton") then M1=h3.Image
elseif h3:IsA("Decal") then M1=h3.Texture
elseif h3:IsA("StringValue") then M1=h3.Value end
local id=M1 and c1.texture(M1)
if not id then return false end
e1.Image=id
if h3:IsA("ImageLabel") or h3:IsA("ImageButton") then
e1.ImageRectOffset=h3.ImageRectOffset
e1.ImageRectSize=h3.ImageRectSize
end
return true
end
local ve=game:GetService("ReplicatedStorage")
local F7={}
for _,j0 in ipairs({ve,m0.PlayerGui}) do
local b1=j0:FindFirstChild("FieldIcons",true)
if b1 then table.insert(F7,b1) end
end
for c0,e1 in pairs(ob) do
if pb(d3 and d3:FindFirstChild(c0),e1) then continue end
for _,b1 in ipairs(F7) do
if b1 and pb(b1:FindFirstChild(c0),e1) then break end
end
end
end)
end
u5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
u2.CanvasSize = UDim2.new(0,0,0, u5.AbsoluteContentSize.Y + 10)
end)
F2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
m2.Visible = true; u2.Visible = false
F2.BackgroundColor3 = v7
G2.BackgroundColor3 = z2
end)
G2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
m2.Visible = false; u2.Visible = true
F2.BackgroundColor3 = z2
G2.BackgroundColor3 = w7
end)
local H2=Instance.new("ScrollingFrame",g3)
H2.Size=UDim2.fromScale(1,1)
H2.BackgroundTransparency=1
H2.BorderSizePixel=0
H2.Visible=false
H2.Active=true
H2.ScrollingDirection=Enum.ScrollingDirection.X
H2.CanvasSize=UDim2.fromOffset(1000,0)
H2.ScrollBarThickness=6
H2.ScrollBarImageColor3=e0[6]
local I2=Instance.new("Frame",H2)
I2.Size=UDim2.fromOffset(500,270)
I2.BackgroundTransparency=1
local h0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function x1(B1,x,y,w,h,u3,m6)
local l=B7(B1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),u3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=m6 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=m6 and 12 or 13
l.TextColor3=m6 and e0[8] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function x0(x,y,g0,c0)
local A0=Instance.new("Frame",I2)
A0.Position=u(x,y); A0.Size=u(230,36); A0.BorderSizePixel=0
A0.BackgroundTransparency=1;A0.BackgroundColor3=z2; I0(A0,7)
x1(A0,10,0,g0=="petal" and 88 or 165,36,c0)
if g0=="petal" then
local w5=f1(A0,u(100,6),u(68,24),"config")
w5.TextSize=12
I0(w5,5)
ui.petalConfig=w5
end
if g0 then
local _,Q3=f3(A0,u(178,8),u(40,20),false,function(v) h0[g0]=v end)
ui.set[g0]=Q3
end
end
x0(12,7,"petal","Nhặt Petal")
x1(I2,36,42,152,20,"↳ Đào cây Petal")
local _,we=f3(I2,u(193,44),u(34,17),false,function(v) h0.digBloom=v end)
ui.set.digBloom=we
x0(12,70,"precise","Precise Bee")
x1(I2,36,99,148,20,"↳ Chỉ ô cuối")
local _,xe=f3(I2,u(193,101),u(34,17),false,function(v) h0.preciseLast=v end)
ui.set.preciseLast=xe
x0(12,118,"bubble","Chạm Bubble")
x0(256,7,"mobs","Giữ khoảng cách quái")
x0(256,49,"red","Né vùng đỏ")
x0(256,91,nil,"")
x0(12,160,nil,"Auto Sprinkler")
local function qb(g0,x,y,c0,lo,hi)
x1(I2,x+10,y,155,36,c0)
local s1=A7(I2,u(x+160,y+4),u(60,28),"")
s1.BackgroundColor3=e0[4]
local function s6(E0)
local n=tonumber(E0)
if n and n==n then h0[g0]=math.clamp(n,lo,hi) end
s1.Text=tostring(h0[g0])
end
ui.boxes[g0]=s6
s6(h0[g0])
s1.FocusLost:Connect(function() s6(s1.Text) end)
end
qb("gap",256,91,"Cách quái (stud)",6,36)
qb("radius",256,133,"Tầm nhặt (stud)",12,150)
x0(256,172,"balloon","Nộp cả Balloon")
ui.live=x1(I2,16,229,264,17,"Chờ Auto Farm",true)
local G7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local ye,ze,t6=c:ToHSV()
local j4=ye*360
if t6<=0.22 then return 11 end
if ze<0.16 then return t6>=0.72 and 1 or 10 end
if j4<15 or j4>=345 then return 2 end
if j4<43 then return 3 end
if j4<72 then return 4 end
if j4<158 then return 5 end
if j4<195 then return 6 end
if j4<253 then return 7 end
if j4<292 then return 8 end
return 9
end
local l0=Instance.new("Frame",I2)
l0.Size=UDim2.fromScale(1,1)
l0.BackgroundColor3=e0[1]
l0.BorderSizePixel=0
l0.Active=true
l0.ZIndex=30
l0.Visible=false
local m9={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local T3={}
local Q1=f1(l0,u(16,12),u(320,32),"")
local i3=f1(l0,u(346,12),u(136,32),"Xong")
local u6=x1(l0,16,184,468,28,"")
local x5=x1(l0,16,219,468,32,"",true)
x5.TextWrapped=true
Q1.ZIndex=31;i3.ZIndex=31;u6.ZIndex=31;x5.ZIndex=31
local y5=f1(l0,u(0,46),UDim2.new(1,0,1,-46),"")
y5.BackgroundTransparency=1
y5.AutoButtonColor=false
y5.ZIndex=32
y5.Visible=false
local v3=Instance.new("Frame",l0)
v3.Position=u(16,47)
v3.Size=u(320,110)
v3.BackgroundColor3=e0[4]
v3.BorderSizePixel=0
v3.ZIndex=33
v3.Visible=false
I0(v3,6)
local e2={}
local function v6(v2)
v3.Visible=v2
y5.Visible=v2
Q1.Text="Chế độ: "..m9[h0.petalMode]..(v2 and "  ▲" or "  ▼")
for i,x0 in ipairs(e2) do
local K4=i==h0.petalMode
x0.Text=(K4 and "   ✓   " or "         ")..m9[i]
x0.BackgroundColor3=K4 and F4 or z2
end
end
local function U3()
local Y0={}
for i,b in ipairs(T3) do
local on=h0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..G7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(Y0,G7[i][1]) end
end
v6(false)
u6.Text=h0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or h0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
x5.Text=#Y0>0 and table.concat(Y0,", ") or "Chưa chọn màu"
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
U3()
end
for i,c in ipairs(G7) do
local b=f1(l0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
T3[i]=b
b.Activated:Connect(function()
local k=tostring(i)
h0.petalColors[k]=not h0.petalColors[k] or nil
U3()
end)
end
for i,o0 in ipairs(m9) do
local x0=f1(v3,u(4,4+(i-1)*35),u(312,32),o0)
x0.ZIndex=34
x0.TextXAlignment=Enum.TextXAlignment.Left
I0(x0,4)
e2[i]=x0
x0.Activated:Connect(function()
h0.petalMode=i
U3()
end)
end
Q1.Activated:Connect(function() v6(not v3.Visible) end)
y5.Activated:Connect(function() v6(false) end)
ui.petalConfig.Activated:Connect(function() v6(false);l0.Visible=true end)
i3.Activated:Connect(function() v6(false);l0.Visible=false end)
ui.setPetalFilter({})
end
local H7 = false
local L4             = {}
local z5         = {}
local M4        = {}
local Ae   = 3
local Be = 8
local _, Ce = f3(
I2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(t6)
H7 = t6
if t6 then
table.clear(z5)
table.clear(M4)
end
end
)
do
local A5={}
local function g0(c0)
return (c0:lower():gsub("[%s_%-]",""))
end
for c0 in string.gmatch("Bubble Wand|Clippers|Dark Scythe|Electro-Magnet|Golden Rake|Gummyballer|Honey Dipper|Magnet|Petal Wand|Porcelain Dipper|Pulsar|Rake|Scissors|Scooper|Scythe|Spark Staff|Sticker-Seeker|Super-Scooper|Tide Popper|Vacuum","[^|]+") do
A5[g0(c0)]=true
end
local R1,w6,I7,V3
local De={"Collector","CollectorName","ToolName"}
local function rb(n1)
if A5[g0(n1.Name)] then return true end
if n1.GetAttribute then
for _,sb in ipairs(De) do
local v=n1:GetAttribute(sb)
if type(v)~="string" and n1.FindFirstChild then
local n9=n1:FindFirstChild(sb)
if n9 and n9:IsA("StringValue") then v=n9.Value end
end
if type(v)=="string" and A5[g0(v)] then return true end
end
end
return false
end
local function tb(n1)
return n1:IsA("Accessory") or n1:IsA("Model") or n1:IsA("BasePart")
end
local function Ee(O0,b0)
local k4=O0:FindFirstChildOfClass("Tool")
if k4 then
if k4==R1 and w6==k4.Name then return k4 end
R1=nil
V3=nil
if not rb(k4) then return nil,"Tool khác" end
R1,w6,I7=k4,k4.Name,O0
return k4
end
if R1 and R1.Parent==O0 and R1.Name==w6 and tb(R1) then return R1 end
if not R1 and I7==O0 and V3 and b0<V3 then return nil,"Chờ dụng cụ" end
R1,I7,V3=nil,O0,b0+0.5
for _,n1 in ipairs(O0:GetChildren()) do
if tb(n1) and rb(n1) then
R1,w6=n1,n1.Name
return n1
end
end
return nil,"Chờ dụng cụ"
end
local W3=Instance.new("Frame",E2)
W3.Position=UDim2.new(1,-125,0,10)
W3.Size=UDim2.fromOffset(115,40)
W3.BackgroundColor3=R3.BackgroundColor3
W3.BackgroundTransparency=0.3
W3.BorderSizePixel=0
I0(W3)
local N4=Instance.new("TextLabel",W3)
N4.BackgroundTransparency=1
N4.Size=UDim2.fromOffset(62,22)
N4.Position=UDim2.fromOffset(5,1)
N4.Text="Auto Dig"
N4.Font=Enum.Font.GothamBold
N4.TextSize=12
N4.TextColor3=e0[2]
local o0 = Instance.new("TextLabel", W3)
o0.Size = UDim2.fromOffset(107,15)
o0.Position = UDim2.fromOffset(4,23)
o0.BackgroundTransparency = 1
o0.TextColor3 = e0[2]
o0.TextSize = 11
o0.TextColor3=e0[6]
o0.Text = "phím tắt P"
o0.TextTruncate=Enum.TextTruncate.AtEnd
local function s0(E0)
a0.digStatus = E0
if o0.Parent then
local D0=a0.digEnabled and "P · "..E0 or "phím tắt P"
if o0.Text~=D0 then o0.Text=D0 end
end
end
local x6, P3
local function O4()
local up = P3
if not up then return true end
local ok = pcall(up)
if ok then P3 = nil end
return ok
end
local function k0()
local l2 = x6
R1,w6,I7,V3=nil,nil,nil,nil
x6 = nil
if l2 and l2 ~= coroutine.running() then pcall(task.cancel, l2) end
if not O4() then warn("Auto Dig: không nhả được input") end
if o0.Parent then s0("Tắt") end
end
local y6
local function w3(s2, Fe)
local w2 = s2.CFrame:PointToObjectSpace(Fe)
local J7 = s2.Size * 0.5
return math.abs(w2.X) <= J7.X and math.abs(w2.Z) <= J7.Z
and w2.Y >= -J7.Y - 3 and w2.Y <= J7.Y + 12
end
local function Ge(O0)
local j0 = O0:FindFirstChild("HumanoidRootPart")
local d3 = workspace:FindFirstChild("FlowerZones")
if not j0 or not d3 then s0("Chờ vùng hoa") return false end
local d0 = j0.Position
if y6 and y6.Parent == d3 and w3(y6, d0) then return true end
y6 = nil
for _, s2 in ipairs(d3:GetChildren()) do
if s2:IsA("BasePart") and w3(s2, d0) then
y6 = s2
return true
end
end
s0("Ngoài ruộng")
return false
end
local ub={}
local function x3(id,fn)
if type(fn)~="function" or os.clock()<(ub[id] or 0) then return false end
local ok,A2=pcall(fn)
if ok and A2~=false then return true end
ub[id]=os.clock()+10
return false
end
local function vb()
if not O4() then error("Input release failed") end
if a0.usingStation or a0.talking then s0("Tạm dừng");return end
local O0 = m0.Character
local K0 = O0 and O0:FindFirstChildOfClass("Humanoid")
if not K0 or K0.Health <= 0 then s0("Chờ hồi sinh") return end
if not Ge(O0) then return end
if x2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or x2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
s0("Tạm dừng")
return
end
local y3,X3=Ee(O0,os.clock())
if not y3 then s0(X3);return end
if y3:IsA("Tool") then
if not y3.Enabled then s0("Chờ Tool") return end
s0(y3.Name)
P3 = function() if y3.Parent then y3:Deactivate() end end
local ok,A2=pcall(y3.Activate,y3)
if ok and A2~=false then
task.wait(0.05)
if not O4() then error("Input release failed") end
return
end
if not O4() then error("Input release failed") end
end
if y3.Parent~=O0 or O0~=m0.Character then return end
do
if iswindowactive and not iswindowactive() then s0("Tạm dừng") return end
local d0 = x2:GetMouseLocation()
local pg = m0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, L0 in ipairs(pg:GetGuiObjectsAtPosition(d0.X,d0.Y)) do
if L0.Active or L0:IsA("GuiButton") or L0:IsDescendantOf(P1) then
s0("Trỏ ra ngoài UI")
return
end
end
s0(y3.Name)
if x3(1,mouse1click) then return end
if type(mouse1release)=="function" and x3(2,mouse1press) then
P3=mouse1release
elseif x3(3,click) then return
elseif y2 then
P3=function() y2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
y2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
else
s0("Lỗi input")
return
end
end
task.wait(0.05)
if not O4() then error("Input release failed") end
end
local K7,wb=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or K7 or b0<wb then return end
K7=true
wb=b0+math.max(0.15,h0.delay)
task.spawn(function()
local ok=true
if a0.scriptEnabled and not a0.digEnabled then ok=pcall(vb) end
if not ok then O4() end
K7=false
if not a0.digEnabled and a0.scriptEnabled then s0("Tắt") end
end)
end
local function He(S2)
a0.digEnabled=S2
k0()
if not S2 or not a0.scriptEnabled then return end
s0("Chuẩn bị")
x6 = task.defer(function()
task.wait(0.4)
while x6 == coroutine.running() and a0.scriptEnabled and P1.Parent do
local P4 = os.clock()
local ok=true
if not K7 then ok=pcall(vb) end
if not ok then
O4()
s0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, h0.delay - (os.clock() - P4)))
end
end
if x6 == coroutine.running() then k0() end
end)
end
s0("Tắt")
a0.stopDig = k0
P1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
k0()
end)
local _,Ie=f3(W3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, He)
ui.dig=Ie
do
local u=UDim2.fromOffset
local S1=Instance.new("Frame",H2)
S1.Size=u(500,262)
S1.Position=u(500,0)
S1.BackgroundTransparency=1
local function z6(B1,x,y,w,R0,to)
local b=f1(B1,u(x,y),u(w,24),R0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
I0(b,5)
b.Activated:Connect(function()
n5:Create(H2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
z6(I2,286,234,198,"Booster & Dispenser  ›",500)
z6(S1,14,234,92,"‹  Misc",0)
local xb={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function o9(B1,x,y,g0)
local _,Q3=f3(B1,u(x,y),u(36,18),false,function(on)
h0[g0]=on
if not on and g0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[g0]=Q3
end
local function f2(y,R0,g0,U0,a1,yb)
local A0=Instance.new("Frame",S1)
A0.Size=u(468,36);A0.Position=u(14,y)
A0.BackgroundColor3=e0[7]
A0.BorderSizePixel=0;I0(A0,6);a0.rim(A0,0.76)
x1(A0,10,0,122,36,R0,true)
local x5=x1(A0,138,0,184,36,"")
x5.TextSize=11
local w5=f1(A0,u(328,6),u(76,24),"config")
I0(w5,5)
o9(A0,420,9,g0)
local l0=Instance.new("Frame",S1)
l0.Size=u(500,260);l0.BackgroundColor3=e0[1]
l0.Active=true;l0.BorderSizePixel=0;l0.Visible=false
x1(l0,15,7,310,26,R0.."  /  Chọn máy",true)
local i3=f1(l0,u(395,7),u(88,26),"Xong")
I0(i3,4)
w5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=l0;l0.Visible=true
end)
i3.Activated:Connect(function() l0.Visible=false end)
for i=U0,a1 do
local s=xb[i]
local x=(i-U0)<5 and 12 or 260
local p9=40+((i-U0)%5)*35
local k="auto:"..s[1]
x1(l0,x,p9,115,26,s[2]).TextSize=12
local L7=x1(l0,x+113,p9,81,26,"Chưa rõ")
L7.TextSize=11
o9(l0,x+194,p9+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=L7,booster=yb,master=g0}
end
if yb then
x1(l0,260,40,195,26,"Farm field được buff",true)
o9(l0,454,44,"followBoost")
local zb=x1(l0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
zb.TextWrapped=true;zb.TextSize=12
end
for j,o0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=f1(l0,u(14+(j-1)*126,222),u(118,28),o0)
I0(b,4)
b.Activated:Connect(function()
for i=U0,a1 do ui.set[ui.stations[i].key](j==1) end
end)
end
l0.ZIndex=40
for _,x in ipairs(l0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,B5=0,0
for i=U0,a1 do
local e=ui.stations[i]
if h0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then B5+=1 end
end
end
x5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,a1-U0+1,B5)
end
end
local Je=f2(44,"Auto Booster","autoBooster",1,3,true)
local Ke=f2(86,"Auto Dispenser","autoDispenser",4,#xb,false)
function ui.stationCounts() Je();Ke() end
ui.stationCounts()
ui.once=f1(S1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=F4;I0(ui.once,5)
ui.stationInfo=x1(S1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local G1 = Instance.new("Frame", g3)
G1.Size = UDim2.new(1,0,1,0); G1.BackgroundTransparency = 1; G1.Visible = false
a0.statsPage=Instance.new("Frame",g3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local Le={main=R2,farm=E2,stats=a0.statsPage,misc=H2,setting=G1}
local T3,q5={},{}
local function Ab(c0)
a0.activeTab=c0
for g0,S1 in pairs(Le) do
S1.Visible=g0==c0
T3[g0].BackgroundColor3=g0==c0 and e0[3] or e0[7]
T3[g0].TextColor3=g0==c0 and e0[2] or e0[6]
q5[g0].Visible=g0==c0
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local g0=c0:lower()
local b=f1(o6,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
T3[g0]=b
local z3=Instance.new("Frame",b)
z3.Size=UDim2.new(1,-12,0,2)
z3.Position=UDim2.new(0,6,1,-2)
z3.BorderSizePixel=0
z3.BackgroundColor3=e0[8]
q5[g0]=z3
b.MouseButton1Click:Connect(function() Ab(g0) end)
end
Ab("main")
end
local q9, Bb, A6
R0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
q9 = true; Bb = i.Position; A6 = O3.Position
end
end)
R0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then q9 = false end
end)
a0.connect(x2.InputChanged,function(i)
if q9 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - Bb
O3.Position = UDim2.new(A6.X.Scale, A6.X.Offset+d.X, A6.Y.Scale, A6.Y.Offset+d.Y)
end
end)
local function Y3(Cb, Db)
Cb.Text=Db and "Có mặt" or "Vắng"
Cb.BackgroundColor3=Db and e0[3] or e0[4]
end
local function r9()
for _, c in ipairs(G4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function Me()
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
local function C5(B0)
local J4=a0.markers[B0]
if J4 then
a0.markers[B0]=nil
J4.ind:Destroy()
end
end
local function Ne(B0,R0,r3)
local s9=a0.markers[B0]
if s9 then
if s9.name.Text~=R0 then s9.name.Text=R0 end
return
end
local u=UDim2.fromOffset
local T2=Instance.new("Frame",P1)
T2.Name="LocateIndicator";T2.Size=u(144,40);T2.AnchorPoint=Vector2.new(0.5,0.5)
T2.Visible=false;T2.BorderSizePixel=0;T2.BackgroundTransparency=0.08
T2.BackgroundColor3=e0[1]
I0(T2,10)
local Eb=Instance.new("UIStroke",T2)
Eb.Color=r3;Eb.Transparency=0.58
local function M0(x,y,w,h,u3,C1,D5)
local l=Instance.new("TextLabel",T2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=u3;l.TextColor3=D5
l.TextSize=C1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local z6=M0(5,8,24,24,"●",16,r3)
z6.TextXAlignment=Enum.TextXAlignment.Center
local c0=M0(33,3,108,17,R0,12,Color3.new(1,1,1))
local W1=M0(33,20,108,16,"",11,e0[6])
local C6=Instance.new("UIScale",T2);C6.Scale=0.82
n5:Create(C6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[B0]={ind=T2,arrow=z6,name=c0,distance=W1,updated=0}
end
a0.connect(c3.RenderStepped,function(dt)
if not next(a0.markers) then return end
local Fb=workspace.CurrentCamera
local j0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for B0,m in pairs(a0.markers) do
if not B0.Parent then C5(B0);continue end
if not Fb or not j0 then m.ind.Visible=false;continue end
local pt,E5=Fb:WorldToScreenPoint(B0.Position)
local C1=P1.AbsoluteSize
local cx,cy=C1.X/2,C1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not E5 then
if dx==0 and dy==0 then dy=1 end
local Gb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/Gb,dy/Gb
else dy-=36 end
local r0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(r0,1-math.exp(-24*dt)) or r0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=E5 and "●" or "➤"
m.arrow.Rotation=E5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(B0.Position-j0.Position).Magnitude)
end
end
end)
local function Oe()
for _, c in ipairs(G4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function Hb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function Pe()
if not a0.scriptEnabled then return end
Y3(p6, o5:FindFirstChild("WaitingThorn") ~= nil or r9())
Y3(l9, Me())
local h1 = 0
for _, c in ipairs(j6:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
Y3(D7, h1 > 0)
if h1 > 0 then D7.Text = tostring(h1) end
end
Pe()
local function t9()
local h1 = 0
for _, c in ipairs(j6:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
D7.Text = h1 > 0 and tostring(h1) or "0"
D7.BackgroundColor3=h1>0 and e0[3] or e0[4]
end
t9()
a0.connect(j6.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then t9() end end)
a0.connect(j6.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then t9(); C5(c) end end)
a0.connect(o5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then Y3(p6,true) end end)
a0.connect(o5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then C5(c); Y3(p6,r9()) end end)
a0.connect(G4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not o5:FindFirstChild("WaitingThorn") then Y3(p6,true) end
if string.find(ln,"windy") then Hb() end
end
end)
a0.connect(G4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = M7(c); if bp then C5(bp) end
Y3(p6, o5:FindFirstChild("WaitingThorn") ~= nil or r9())
end
if string.find(ln,"windy") then Hb() end
end
end)
a0.connect(y7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then Y3(l9,true) end end)
a0.connect(y7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then C5(c); Y3(l9,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(h6.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function u9(Q0)
local R1=a0.decals[Q0]
if R1 and R1.part.Parent==Q0 and R1.part.Name=="FrontDecal" and R1.part.Texture==R1.raw then return R1.id end
local f=Q0:FindFirstChild("FrontDecal") or Q0:FindFirstChild("BackDecal")
if not f then return nil end
local id=c1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[Q0]={part=f,raw=f.Texture,id=id} end
return id
end
local function Qe(on)
if on then
t2.Text = "True"; t2.BackgroundColor3 = e0[3]; t2.TextColor3=Color3.fromRGB(107,232,177)
i4.Text = "⏹ Tắt Auto Farm"; i4.BackgroundColor3 = e0[8]
i4.TextColor3=e0[1]
else
t2.Text = "False"; t2.BackgroundColor3 = e0[1]; t2.TextColor3=Color3.fromRGB(255,141,151)
i4.Text = "▶ Bật Auto Farm"; i4.BackgroundColor3 = e0[4]
i4.TextColor3=e0[2]
n0(y0,"Mục tiêu: --")
end
end
local Re = 2.5
local g2 = false
local Ib = 6
local D6 = Vector3.new(0, -100000, 0)
local function v9()
if k6.Value > 0 and H4.Value >= k6.Value then
g2 = true
elseif H4.Value <= 0 then
g2 = false
end
end
a0.connect(H4:GetPropertyChangedSignal("Value"),v9)
a0.connect(k6:GetPropertyChangedSignal("Value"),v9)
v9()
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
local Jb = {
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
local Kb = {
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
local function Se(Lb, Mb, E6)
local Nb  = 1
local w9 = math.huge
for i, d0 in ipairs(Lb) do
local d = (d0 - Mb).Magnitude
if d < w9 then
w9 = d
Nb  = i
end
end
local Te = (Mb - E6).Magnitude
if Te < w9 then
return #Lb + 1
end
return Nb
end
local function x9(V0,d0,r0,l4)
if not V0 or #V0==0 then return {} end
if l4 then
local Q4={}
for i=#V0,1,-1 do Q4[#Q4+1]=V0[i] end
V0=Q4
end
local A2={}
for i=Se(V0,d0,r0 or d0),#V0 do
if (V0[i]-d0).Magnitude>Ib then A2[#A2+1]=V0[i] end
end
return A2
end
local function Ue(a,b,d0)
local V0=Jb[a.." -> "..b]
local Q4=not V0 and Jb[b.." -> "..a]
if not V0 and not Q4 then return nil end
return x9(V0 or Q4,d0,d1[b] and d1[b].pos,Q4)
end
local function Ve(c0,d0)
return x9(Kb[c0],d0,d1[c0] and d1[c0].pos)
end
local function We(c0,d0)
local J2=m0:FindFirstChild("SpawnPos")
return x9(Kb[c0],d0,J2 and J2.Value.Position,true)
end
local y1=0
local function H1(h,r,H0,k0,F6,y9,N7,Xe,Ye)
local K2=y1
local p1=1
local function Z3()
return K2~=y1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or m0.Character~=r.Parent or h.Health<=0 or (k0 and k0())
end
local function O7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function Ob(t1,V0)
local z1,l1=1,false
local R4
if V0 then
R4=V0.Blocked:Connect(function(i) if i>=z1 then l1=true end end)
end
local function u1()
local P7
local a4=r.Position
local S4=a4
local function Pb(b0)
local z9=a0.jumpOrigin
local p=r.Position
if z9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (z9.X-p.X)^2+(z9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(t1) do
z1=i
local q=wp.Position
local a1=i==#t1
local Qb=wp.Action==Enum.PathWaypointAction.Jump
local F0,m1,F5=math.huge,os.clock(),0
local D2,A9=0,0
local Q7=Qb
local G5
local q0=q-r.Position
local G6=t1[i-1] and t1[i-1].Position or Ye or S4
local B9=t1[i+1] and t1[i+1].Position or Xe
local Rb=false
local m4=q-G6
local Q2=math.sqrt(m4.X^2+m4.Z^2)
if B9 and Q2>0.5 and not Qb and not N7 then
local D1=B9-q
local Ze=m4.X*D1.X+m4.Z*D1.Z
Rb=Ze>0.96*Q2*math.sqrt(D1.X^2+D1.Z^2) and math.abs(D1.Y)<6
end
while true do
if Z3() or l1 then return false end
if O7(H0,F6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
P7=P7 or b0
if b0-P7>1.5 then return false end
c3.PreSimulation:Wait()
continue
elseif P7 then
return false
end
local d0=r.Position
local W0=q-d0
local d=math.sqrt(W0.X*W0.X+W0.Z*W0.Z)
local L2=h.FloorMaterial==Enum.Material.Air
local H5=a1 and F6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if Rb and (L2 or math.abs(W0.Y)<5.5) and W0.Y<=3 then
local Sb=-(m4.X*W0.X+m4.Z*W0.Z)/Q2
local af=math.abs(m4.X*W0.Z-m4.Z*W0.X)/Q2
if Sb>=0 and Sb<24 and af<=4 then
h:MoveTo(B9)
if a1 then return true end
break
end
end
local R7=false
do
local dx,dz=d0.X-a4.X,d0.Z-a4.Z
local t=math.clamp(((q.X-a4.X)*dx+(q.Z-a4.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-a4.X-t*dx,q.Z-a4.Z-t*dz
R7=x*x+z*z<=H5*H5 and (math.abs(W0.Y)<=5.5 or (L2 and W0.Y<0))
end
local T4=q0.X*W0.X+q0.Z*W0.Z<=0
if a1 and L2 and (G5 or R7 or d<=H5 or (T4 and d<=H5+3)) then
G5=G5 or b0
if b0-G5>2 then return false end
h:Move(Vector3.zero,false)
a4=d0
c3.PreSimulation:Wait()
continue
end
if a1 and (G5 or (R7 and T4)) then
if math.abs(W0.Y)<=5.5 and d<=H5+(N7 and 1.5 or 2) then return true end
G5=nil
end
if (not a1 and R7) or O7(q,H5) then
if Q7 and not L2 and not a1 then
h:MoveTo(t1[i+1].Position)
Pb(b0)
end
break
end
if L2 then
D2,A9=0,0
elseif d<F0-0.45 then
F0,m1,F5=d,b0,0
elseif b0-m1>1.45 then
return false
elseif (F5==0 and b0-m1>0.32) or (F5==1 and b0-m1>0.88) then
D2,A9=(N7 or F5==0) and 0 or p1*0.6,b0+0.25
p1=-p1
F5+=1
Q7=F5==1
end
if b0>=A9 then D2=0 end
local x,z=W0.X,W0.Z
if d<0.5 then
local Tb=t1[i+1] and t1[i+1].Position or H0
x,z=Tb.X-d0.X,Tb.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local I5=math.max(0.001,math.sqrt((x*x+z*z)*(1+D2*D2)))
local U4=Vector3.new((x-z*D2)/I5,0,(z+x*D2)/I5)
h:MoveTo((N7 or a1 or L2) and D2==0 and d>=0.5 and q or d0+U4*math.clamp(d,8,20))
if Q7 and not L2 then
Pb(b0)
Q7=false
end
a4=d0
c3.PreSimulation:Wait()
end
end
if O7(H0,F6) then h:MoveTo(H0);return true end
return false
end
local ok,A2=pcall(u1)
if (not ok or not A2) and r.Parent and h.Health>0 and K2==y1 and m0.Character==r.Parent then h:Move(Vector3.zero,false) end
if R4 then R4:Disconnect() end
if not ok then warn("BeeField travel",A2) end
return ok and A2
end
if Z3() then return false end
if O7(H0,F6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not y9 then
for x3=1,3 do
if Z3() then return false end
local V0
local ok,t1=pcall(function()
V0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=x3==1 and 8 or 5
})
V0:ComputeAsync(r.Position,H0)
if V0.Status==Enum.PathStatus.Success then return V0:GetWaypoints() end
end)
local Ub=false
if ok and t1 and #t1>0 and not Z3() then
if (t1[#t1].Position-H0).Magnitude>F6 then table.insert(t1,{Position=H0}) end
Ub=Ob(t1,V0)
end
if V0 then V0:Destroy() end
if Ub then return true end
if Z3() then return false end
if not ok or not t1 or #t1==0 then break end
end
end
if Z3() then return false end
return Ob({{Position=H0}},nil)
end
local function C9(h,r,H0,k0)
return H1(h,r,H0,k0,4,false)
end
function a0.climbStump(h,r,k0)
local function I1(q,f4,D9)
if k0() then return false end
n0(y0,"Stump Field • "..f4)
return H1(h,r,q,k0,2.4,not D9,true)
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
if not I1(WP.chan_cau_thang_10,"Chân dốc",true) then
if k0() or H6(r.Position)==0 then return false end
end
p=r.Position
end
if H6(p)==1 then
if not I1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (H6(p)==2 and p.X<218 and p.Z>42) then
if not I1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if H6(p)~=2 then return false end
if not I1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for x3=1,2 do
if k0() then return false end
if I6() then return true end
if k0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,H0,U2)
local S7=c0=="Pepper Patch"
local J6=Vector3.new(-365.53,97.8,485.64)
if not S7 and c0~="Coconut Field" then return false end
local K2=y1
local function k0()
return y1~=K2 or U2() or not a0.scriptEnabled or not r.Parent
or m0.Character~=r.Parent or h.Health<=0
end
local function I1(x,y,z,o0)
if k0() then return false end
n0(y0,c0.." • "..o0)
return H1(h,r,Vector3.new(x,y,z),k0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=y1 or p.Y<76 then a0.middleRoot=nil end
if S7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,y1
end
local function bf()
local E9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Vb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local U0=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then U0=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then U0=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then U0=2 end
for i=U0,#E9 do
local q=E9[i]
if k0() then return false end
n0(y0,c0.." • Bậc đá "..i.."/4")
if not Vb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local T7=Vector3.new(-272,5,318)
if not I1(T7.X,T7.Y,T7.Z,"Chân đá") and (k0() or (r.Position-T7).Magnitude>9) then return false end
n0(y0,c0.." • Bậc đá 1/4")
end
local Z0,n4=os.clock(),-math.huge
local F0,Wb=math.huge,Z0
while not Vb(q) do
if k0() then return false end
local b0=os.clock()
if b0-Z0>5 or (i>1 and r.Position.Y<E9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local W0=q-r.Position
local W1=math.sqrt(W0.X^2+W0.Z^2)
h:MoveTo(q)
if W1<F0-0.5 then F0,Wb=W1,b0 end
local Xb=b0-Wb>=0.35
local i3=W1<22 or (i==1 and W1<=28)
if W0.Y>3 and (i3 or (Xb and W1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-n4>0.32 then
n4=b0
h.Jump=true
if Xb then
n0(y0,c0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
c3.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not bf() or k0() then return false end
p=r.Position
end
local function cf()
if not I1(-328,50,398,"Đến khe đá") or k0() then return false end
n0(y0,c0.." • Nhảy khe đá")
local Yb=Vector3.new(-339,81.5,455)
local Zb=Vector3.new(0,0,1)
local g0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function ac()
if not k0() then h:Move(Zb,false) end
end
local df=pcall(function()
c3:BindToRenderStep(g0,Enum.RenderPriority.Input.Value+1,ac)
end)
local ok,n2=pcall(function()
local Z0=os.clock()
local n4=Z0-1
local J5,m1,bc=r.Position.Y,Z0,r.Position.Z
while not k0() do
local b0,d0=os.clock(),r.Position
local B2=h.FloorMaterial~=Enum.Material.Air
if B2 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>J5+1 then J5,m1=d0.Y,b0 end
if d0.Z>bc+0.8 then bc,m1=d0.Z,b0 end
if b0-Z0>9 or b0-m1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Yb.X-d0.X)/math.max(5,Yb.Z-d0.Z),-0.85,0.85)
elseif b0-m1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-m1)*7),-0.95,0.95)
end
Zb=Vector3.new(dx,0,1).Unit
ac()
if B2 and d0.Z>=403 and d0.Z<432 and b0-n4>=0.23 then
n4=b0
h.Jump=true
end
c3.PreSimulation:Wait()
end
return false
end)
if df then c3:UnbindFromRenderStep(g0) end
if not ok then warn("BeeField gap",n2) end
if not k0() then h:Move(Vector3.zero,false) end
return ok and n2
end
local K6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
K6=cf()
if k0() then return false end
p=r.Position
if not K6 then a0.gapRetry=os.clock()+20 end
end
if K6 and S7 then a0.middleRoot,a0.middleTrip=r,y1 end
local cc=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not K6 and not cc and (p.Y<64 or p.Z<385) then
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
local r0=Vector3.new(x,y,z)
local Z0,n4=os.clock(),-math.huge
while not k0() do
local b0=os.clock()
local W0=r0-r.Position
local b4=h.FloorMaterial~=Enum.Material.Air
if b4 and math.abs(W0.Y)<3 and W0.X^2+W0.Z^2<=12 then return true end
if b0-Z0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(r0)
if b4 and W0.Y>3 and b0-n4>=0.3 then
n4=b0
h.Jump=true
end
c3.PreSimulation:Wait()
end
return false
end
if not dc(-427,59.6,419,"Bậc phải") then return false end
if not dc(-425,71.5,435,"Bậc đầu") then return false end
if not I1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if S7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not I1(-315,71.5,512,"Mép Coconut") then return false end
if not I1(-383,71.5,455,"Chân bậc") then return false end
if not I1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,y1
end
if a0.middleRoot==r then
if (r.Position-J6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not I1(J6.X,J6.Y,J6.Z,"Spirit Bear") then return false end
end
if k0() or h.FloorMaterial==Enum.Material.Air or (r.Position-J6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not I1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not I1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not K6 then
if p.Y>90 and not I1(-385,97.5,483,"Spirit Bear") then return false end
if not I1(-381,71.5,453,"Xuống Coconut") then return false end
if not I1(-332,81.5,452,"Mép bậc") then return false end
end
if k0() then return false end
n0(y0,"→ "..c0)
return H1(h,r,H0,k0,4,false)
end
local function F9(h,r,t1,H0,o0,U2,ef)
local K2=y1
local function k0()
return K2~=y1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or m0.Character~=r.Parent or h.Health<=0 or (U2 and U2())
end
n0(y0,o0)
if ef and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,k0) then
if not k0() then task.wait(0.45) end
return false
end
t1={WP.cong_10}
end
if H1(h,r,H0,k0,4,false) then return true end
if k0() then return false end
n0(y0,o0.." • Đổi tuyến")
local ff=r.Position
for i,p in ipairs(t1 or {}) do
if k0() then return false end
if (r.Position-H0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=Ib then continue end
if not H1(h,r,p,k0,4,true,false,t1[i+1] or H0,t1[i-1] or ff) and not H1(h,r,p,k0,4,false) then break end
end
if k0() then return false end
local U7=H1(h,r,H0,k0,4,false)
if not U7 and not k0() then task.wait(0.4) end
return U7
end
function a0.field()
if a0.autoQuest then return a0.questField or N1[1] end
local b=a0.boost
if b and h0.followBoost and b.base==N1[1] and b.untilTime>os.clock() then return b.name end
return N1[1]
end
function a0.bagTrip(j0,K0,f0)
local C2=not f0
local Z3=false
local function V7()
if Z3 then return true end
if C2 then return false end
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
if dx*dx+dz*dz>144 then C2=true;return false end
local ec=k6.Value
if ec>0 and H4.Value<ec then
Z3=true
g2=false
K0:MoveTo(p)
return true
end
return false
end
local function o4(k0)
local Z0=os.clock()
local B2
while not C2 do
if k0() or V7() then return false end
if C2 then break end
local b0=os.clock()
if K0.FloorMaterial~=Enum.Material.Air then
B2=B2 or b0
if b0-B2>=0.35 then break end
else
B2=nil
end
if b0-Z0>=2 then break end
task.wait(0.05)
end
return true
end
return V7,o4,function() C2=true end
end
local function fc()
local c0=a0.field()
return c0,d1[c0]
end
local function K5()
y2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
y2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function gf(J1, G9)
J1    = J1    or 3
G9 = G9 or 0.3
for i = 1, J1 do
K5()
task.wait(G9)
end
end
local function gc(K0, u0)
local J2 = m0:FindFirstChild("SpawnPos")
if not J2 then return end
if (J2.Value.Position - D6).Magnitude > 0.1 then return end
local hf = workspace:WaitForChild("HivePlatforms")
for _, p4 in ipairs(hf:GetChildren()) do
if not a0.autoFarm then return end
local V4 = p4:FindFirstChild("PlayerRef")
if V4 and V4.Value == m0.Name then
local L6 = p4:FindFirstChild("Platform")
if L6 then C9(K0, u0, L6.Position, nil) end
return
end
if V4 and V4.Value ~= nil and V4.Value ~= "" then continue end
local L6 = p4:FindFirstChild("Platform")
if not L6 then continue end
if not C9(K0, u0, L6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
gf(1, 0.3)
if (J2.Value.Position - D6).Magnitude > 0.1 then
print("✅ Claimed:", p4.Name); return
end
if V4 and V4.Value == m0.Name then
print("✅ Claimed (ref):", p4.Name); return
end
end
end
local function H9(L0)
if L0:IsA("BasePart") then return L0.Position end
if L0:IsA("Model") then
if L0.PrimaryPart then return L0.PrimaryPart.Position end
local bp = L0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, jf = pcall(function() return L0:GetPivot().Position end)
return ok and jf or nil
end
return nil
end
local function hc(L0)
local q4 = L0:FindFirstChild("Owner") or L0:FindFirstChild("Player")
if q4 then
if q4:IsA("ObjectValue") then return q4.Value == m0 end
if q4:IsA("StringValue") then return q4.Value == m0.Name end
if q4:IsA("IntValue") or q4:IsA("NumberValue") then return q4.Value == m0.UserId end
end
local I9 = L0:GetAttribute("Owner") or L0:GetAttribute("UserId")
if I9 ~= nil then
return I9 == m0.Name or I9 == m0.UserId
end
return nil
end
local function kf(i1, J0)
local W4 = workspace:FindFirstChild("Gadgets")
if not W4 then return false end
local M6 = L4[J0]
if M6 then
for i = #M6, 1, -1 do
local W7 = M6[i]
if not W7 or not W7.Parent or W7.Parent ~= W4 then
table.remove(M6, i)
else
local d0 = H9(W7)
if d0 and b2(d0, i1) then
return true
end
end
end
if #M6 == 0 then L4[J0] = nil end
end
for _, s in ipairs(W4:GetChildren()) do
if hc(s) == true then
local d0 = H9(s)
if d0 and b2(d0, i1) then
L4[J0] = L4[J0] or {}
if not table.find(L4[J0], s) then
table.insert(L4[J0], s)
end
return true
end
end
end
return false
end
local function lf(K0, u0, i1, J0)
if not H7 then return end
if kf(i1, J0) then
M4[J0] = 0
z5[J0]  = nil
return
end
if (M4[J0] or 0) >= Ae then return end
local ic = z5[J0]
if ic and os.clock() < ic then return end
local W4 = workspace:FindFirstChild("Gadgets")
if not W4 then return end
local M2 = i1.pos
if (u0.Position - M2).Magnitude > 8 then
local U7 = C9(K0, u0, M2, function()
return not a0.autoFarm or not H7 or a0.field()~=J0 or g2 or K0.Health <= 0
end)
if not U7 then return end
end
local c4 = {}
for _, L0 in ipairs(W4:GetChildren()) do
c4[L0] = true
end
y2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
y2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local X7 = {}
local L3 = os.clock() + 1.0
while os.clock() < L3 do
task.wait(0.1)
if not u0 or not u0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(K0,u0) then break end
for _, L0 in ipairs(W4:GetChildren()) do
if not c4[L0] and hc(L0) ~= false then
local d0 = H9(L0)
if d0 and b2(d0, i1) and (d0 - u0.Position).Magnitude <= 18 then
table.insert(X7, L0)
end
end
end
if #X7 > 0 then break end
end
if #X7 > 0 then
L4[J0]      = X7
M4[J0] = 0
z5[J0]  = nil
else
M4[J0] = (M4[J0] or 0) + 1
z5[J0]  = os.clock() + Be
end
end
local L5      = {}
local Y7 = true
local jc = nil
for _,t in ipairs(M3) do if not c1.extra[t.id] then x7[t.id]=t.name end end
local M5 = a9
local r4={}
do
local N2=setmetatable({},{__mode="k"})
local mf={10,45,math.huge}
local function J4(t)
local a=N2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or u9(t)~=a.id then
N2[t]=nil
return nil
end
end
return a
end
function r4.allowed(t,b0)
if not t or t.Parent~=M5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=J4(t)
if a and b0<a.untilTime then return false end
local J9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if J9 and J9:IsA("Decal") then
if J9.Transparency>=0.99 then
local l4=t:FindFirstChild("BackDecal")
if not l4 or not l4:IsA("Decal") or l4.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function r4.mark(t,s4)
if t.Parent~=M5 then return end
local a=J4(t) or {id=u9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=s4 and math.huge or os.clock()+mf[math.min(a.tries,3)]
N2[t]=a
end
function r4.remove(t) N2[t]=nil end
end
local function nf()
table.clear(L5)
local J0 = a0.field()
if not J0 then return end
local i1 = d1[J0]
if not i1 then return end
for _, Q0 in ipairs(M5:GetChildren()) do
if Q0.Name == "C" and Q0:IsA("BasePart") and b2(Q0.Position, i1) then
L5[Q0] = true
end
end
Y7 = false
end
a0.connect(M5.ChildAdded,function(Q0)
if Q0.Name ~= "C" or not Q0:IsA("BasePart") then return end
local J0 = a0.field()
if not J0 then return end
local i1 = d1[J0]
if i1 and b2(Q0.Position, i1) then
L5[Q0] = true
end
end)
a0.connect(M5.ChildRemoved,function(Q0)
L5[Q0] = nil
a0.decals[Q0]=nil
r4.remove(Q0)
end)
local z0={}
f4="Misc"
local function of()
local X4,l1,t4={}, {}, {}
local N5={}
local K9=eb
local S0,m1,F0,kc,u4,N6,h1,lc=nil,0,math.huge,0,nil,{},0,0
local Z7=0
local function E1(p) return Vector3.new(p.X,0,p.Z) end
local function v1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local O5,v4,V2={},{},{}
local O6=setmetatable({},{__mode="k"})
local j3=setmetatable({},{__mode="k"})
local N0,k3
local function a8(p,b0,j1)
for _,b in ipairs(v4) do
if j1 and b.plant==j1 then return b end
end
local b={p=p,t=b0,plant=j1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(v4,b)
return b
end
local function pf(x,p,b0)
if j3[x] then return j3[x] end
local o2,X1=nil,math.huge
for j1,M2 in pairs(V2) do
local d=v1(p,M2)
if d<12 and d<X1 and math.abs(M2.Y-p.Y)<40 then
o2,X1=j1,d
end
end
if o2 then j3[x]=a8(V2[o2],b0,o2);return j3[x] end
for _,b in ipairs(v4) do
local d=v1(p,b.p)
if math.abs((O5[x] or b0)-b.t)<1.4 and d<X1 and d<(b.plant and 40 or 22) then
o2,X1=b,d
end
end
j3[x]=o2 or a8(p,b0,nil)
return j3[x]
end
local w4=setmetatable({},{__mode="k"})
local mc=0
local b8,nc=true,0
local function qf(b0)
for x,S3 in pairs(w4) do
local S4=S3.origin
if not x.Parent then
w4[x]=nil
elseif not x:IsDescendantOf(S3.plant) or v1(x.Position,S4)>3.5
or x.Position.Y-S4.Y>3.5 then
X4[x]="petal"
O5[x]=b0
w4[x]=nil
j3[x]=a8(S3.center,b0,S3.plant)
end
end
end
local function rf(b0)
if b0<mc then return end
mc=b0+0.10
qf(b0)
for i=#v4,1,-1 do
if b0-v4[i].t>12 then table.remove(v4,i) end
end
if not b8 and b0<nc then return end
b8=false
nc=b0+2
local oc=workspace:FindFirstChild("Happenings")
local f2=oc and oc:FindFirstChild("PoppablePlants")
if not f2 then
for j1 in pairs(V2) do l1[j1]=nil end
table.clear(V2)
return
end
for _,j1 in ipairs(f2:GetChildren()) do
if j1.Name=="Bloom" then
local M2=j1:FindFirstChild("Pistil") or j1:FindFirstChild("Stem")
if M2 and M2:IsA("BasePart") then
V2[j1]=M2.Position
for _,B0 in ipairs(j1:GetDescendants()) do
if B0.Name=="Petal" and B0:IsA("BasePart") and not w4[B0] and not X4[B0] then
w4[B0]={origin=B0.Position,center=M2.Position,plant=j1}
end
end
end
end
end
for j1,p in pairs(V2) do
if j1.Parent~=f2 or not (j1:FindFirstChild("Pistil") or j1:FindFirstChild("Stem")) then
a8(p,b0,j1)
V2[j1]=nil;l1[j1]=nil
end
end
end
local function sf(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(M5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(K9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local c8=setmetatable({},{__mode="k"})
local pc={}
local tf={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function qc(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local v0=x
local Y4=false
for _=1,4 do
if not v0 or v0==K9 or v0==workspace or v0.Name=="Crosshairs" then break end
for _,g0 in ipairs(tf) do
local E0=v0:GetAttribute(g0)
local Z4=v0:FindFirstChild(g0)
if Z4 and Z4:IsA("ValueBase") then
local v=Z4.Value
if v==nil or not (v==m0 or v==m0.Character or v==m0.Name or tonumber(v)==m0.UserId) then return false end
Y4=true
end
if E0~=nil then
if E0~=m0.Name and tonumber(E0)~=m0.UserId then return false end
Y4=true
end
end
if Y4 then return true end
v0=v0.Parent
end
return true
end
local function rc(x)
if c8[x] then return end
local b0=os.clock()
local f0=p5(x) or "_"
local f2=pc[f0]
local z1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if z1~=1 and z1~=2 and z1~=3 then z1=nil end
if not f2 or b0-f2.time>1.5 or f2.n>=3 or (z1 and f2.used[z1]) then
f2={time=b0,n=0,used={}}
pc[f0]=f2
end
if not z1 then
z1=1
while f2.used[z1] do z1+=1 end
end
f2.used[z1]=true
f2.n+=1
c8[x]={index=z1,group=f2}
end
local function P6(x)
local k=sf(x)
if k=="effect" then N5[x]=true
elseif k then
if k=="precise" and qc(x) then rc(x) end
X4[x]=k;O5[x]=os.clock()
end
end
local function d8(x)
O6[x]=nil;j3[x]=nil;N5[x]=nil;X4[x]=nil;l1[x]=nil;N6[x]=nil;O5[x]=nil;c8[x]=nil
end
local P5={}
local F7={Bubbles=true,Crosshairs=true,Petals=true,Warnings=true,Particles=true,Happenings=true}
local function e8(j0)
local Q5=P5[j0]
if not Q5 then return end
Q5[1]:Disconnect()
Q5[2]:Disconnect()
P5[j0]=nil
end
local function sc(j0)
if not F7[j0.Name] then
if j0:IsA("BasePart") then P6(j0) end
return
end
if P5[j0] or j0.Parent~=workspace then return end
if j0.Name=="Particles" then K9=j0 end
local R5=j0.Name=="Happenings"
local function tc(x)
if not x:IsA("BasePart") then return end
if R5 then
local p=x.Parent
while p and p~=j0 do
if p.Name=="Bloom" then b8=true;return end
p=p.Parent
end
end
P6(x)
end
local function uf(x)
if R5 and (V2[x] or w4[x] or x.Name=="Pistil" or x.Name=="Stem" or x.Name=="PoppablePlants") then b8=true end
d8(x)
end
P5[j0]={j0.DescendantAdded:Connect(tc),j0.DescendantRemoving:Connect(uf)}
for _,x in ipairs(j0:GetDescendants()) do tc(x) end
end
a0.connect(workspace.ChildAdded,sc)
a0.connect(workspace.ChildRemoved,function(j0)
if P5[j0] then
e8(j0)
for _,f8 in ipairs({X4,N5,l1,V2,w4}) do
for x in pairs(f8) do
if not x:IsDescendantOf(workspace) then
d8(x);V2[x]=nil;w4[x]=nil
end
end
end
end
d8(j0)
end)
for _,x in ipairs(workspace:GetChildren()) do sc(x) end
P1.Destroying:Connect(function()
for j0 in pairs(P5) do e8(j0) end
table.clear(X4);table.clear(N5);table.clear(l1);table.clear(O5);table.clear(V2);table.clear(v4)
end)
local f8={}
local function uc(p,r)
local i=#t4+1
local q0=f8[i]
if not q0 then q0={};if i<=64 then f8[i]=q0 end end
q0.p=E1(p);q0.r=r
t4[i]=q0
end
local function vf(d0,b0)
if b0<Z7 then return end
Z7=b0+0.075
table.clear(t4)
if h0.mobs then
for _,m in ipairs(G4:GetChildren()) do
local B0=m:IsA("BasePart") and m or M7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if B0 and (not h or h.Health>0) and math.abs(B0.Position.Y-d0.Y)<20 and v1(B0.Position,d0)<170 then
uc(B0.Position,h0.gap+1.5)
end
end
end
if h0.red then
for x in pairs(N5) do
if not x.Parent then N5[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local A3=math.max(s.X,s.Z)
if A3<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local a5=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if a5<=3 then
uc(x.Position,A3/2+2.5)
end
end
end
end
local function Q6(p)
local v=math.huge
for _,h in ipairs(t4) do v=math.min(v,v1(p,h.p)-h.r) end
return v
end
local function x4(a,b)
if #t4==0 then return true end
local v=E1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(t4) do
local t=math.clamp(E1(h.p-a):Dot(v)/d,0,1)
if v1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function w3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and b2(p,f)
end
local function go(h,p,b0)
if not u4 or v1(u4,p)>0.8 or b0-kc>0.32 then
h:MoveTo(p); kc=b0; u4=p
end
end
function z0.escape(h,j0,f)
local b0,d0=os.clock(),j0.Position
vf(d0,b0)
if Q6(d0)>=0 then return false end
local q1,X1=d0,Q6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if w3(p,f) then
local m=math.min(4,Q6(p))-r*0.06
if m>X1 and Q6(d0:Lerp(p,0.5))>=Q6(d0)-0.1 then q1,X1=p,m end
end
end
if X1>1 then break end
end
S0=nil; go(h,q1,b0)
n0(y0,"Né nguy hiểm")
n0(ui.live,"Đang né  ·  "..#t4.." vùng")
return true
end
local T0,L9
local function vc()
T0=nil
N0=nil;k3=nil;S0=nil;u4=nil;Z7=0
table.clear(l1);table.clear(N6);h1=0
end
z0.reset=vc
a0.avoidDuringMove=function(h,r)
if not h0.mobs and not h0.red then return false end
local _,f0=p5(r)
return z0.escape(h,r,f0)
end
function z0.tokenTurn()
if k3 then k3=nil end
end
function z0.safe(d0,p)
return not (h0.mobs or h0.red) or x4(d0,p)
end
local y4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function wf(x,p,d0,b4,b0)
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
local a5=p.Y-b4
if a.landing and a.player and b0-a.sampleTime<0.45 then
local O2=E1(d0-a.player)
local w2=E1(a.landing-a.player)
local M9=O2:Dot(O2)
if M9>0.0001 and M9<400 then
local u=math.clamp(w2:Dot(O2)/M9,0,1)
if (w2-O2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local xf=math.clamp(a5/math.max(12,-a.v.Y),0,0.42)
local R6=E1(a.v)*xf
if R6.Magnitude>9 then R6=R6*(9/R6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+R6,a.v.Y
end
local wc
local S5={}
local function yf(f)
local T5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if T5 and a0.questField==T5.field and f==d1[T5.field] then
return true,T5.mode,T5.colors,T5.key
end
return h0.petal,h0.petalMode,h0.petalColors,nil
end
function z0.step(h,r,f,zf)
local S6,Q1,B3,R5=yf(f)
if R5~=wc then
N0=nil;k3=nil;Z7=0;wc=R5
end
z0.preferred=nil
if not (h0.mobs or h0.red or S6 or h0.precise or h0.bubble) then
if S0 or N0 then vc() end
return false
end
local d0,b0=r.Position,os.clock()
local N9=L9 or b0
local G6=T0 and b0-L9<0.25 and v1(d0,T0)<20 and T0 or d0
T0,L9=d0,b0
local O2=E1(d0-G6)
local function Af(p,x)
local Z0=math.clamp(((O5[x] or N9)-N9)/math.max(0.001,b0-N9),0,1)
local t=math.clamp(E1(p-G6):Dot(O2)/math.max(0.001,O2:Dot(O2)),Z0,1)
return v1(G6+O2*t,p)<1.75
end
local function T4(q,b5,A5)
local N3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local K1=q+b5*N3
if w3(K1,f) and x4(d0,K1) and (not A5 or A5(d0,K1)) then return K1 end
N3*=0.5
end
return q
end
if S6 then rf(b0) else N0=nil;k3=nil end
if (h0.mobs or h0.red) and z0.escape(h,r,f) then return true end
if not (h0.mobs or h0.red) then table.clear(t4) end
if not h0.precise and not S6 and not h0.bubble then return false end
if h1>0 and b0-lc>5 then table.clear(N6);h1=0 end
if k3 and b0-k3>1.2 then k3=nil end
local T6,q1,A1,U5=math.huge
local p2,r0=0,nil
local U6,V6=nil,math.huge
local g8,h8=nil,math.huge
local O9=false
table.clear(S5)
for x,k in pairs(X4) do
if not x.Parent then d8(x);continue end
if k=="petal" then
if not S6 or k3 or x.Transparency>=0.99 then continue end
local p=x.Position
local b4=f and f.pos.Y or d0.Y-3
if p.Y<b4-5 or p.Y>b4+85 or not w3(Vector3.new(p.X,b4,p.Z),f) then continue end
local K4=Q1~=1 and B3[tostring(ui.petalColor(x.Color))]
if Q1==3 and not K4 then continue end
local b=pf(x,p,b0)
if N0 and b~=N0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=wf(x,p,d0,b4,b0)
if not q then continue end
if not w3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local g1=O6[x]
if g1.axis then
local i8=E1(g1.point-d0)
if i8:Dot(g1.axis)<=0 or b0>=g1.deadline then
g1.done=true
continue
end
if g1.refine and b0>g1.started+0.015 then
g1.refine=false
local j8=E1(q-d0)
if b0-g1.started<0.18 and i8.Magnitude>3.5
and j8:Dot(g1.axis)>0.7*j8.Magnitude and x4(d0,q) then
g1.point=q
g1.axis=j8*(1/math.max(0.001,j8.Magnitude))
end
end
q=g1.point
end
if v1(d0,q)<=2.2 then
g1.done=true
continue
end
g1.landing,g1.player,g1.sampleTime=q,d0,b0
if N0==b then p2+=1 end
if (l1[x] or 0)>b0 then continue end
if not x4(d0,q) then continue end
local d=v1(d0,q)
local a2=Q1==2 and K4==true
if (a2 and not O9) or (a2==O9 and d<T6) then
T6,q1,A1,U5,O9=d,x,k,b,a2
local b5=g1.axis or (E1(q-d0)*(1/d))
r0=T4(q,b5)
end
continue
end
if not h0[k] then continue end
local p=x.Position
if not w3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=v1(d0,p)
if k=="precise" then
if not qc(x) then
table.insert(S5,p)
continue
end
rc(x)
if h0.preciseLast and c8[x].index~=3 then
table.insert(S5,p)
continue
end
if N6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>h0.radius and S0~=x and not (h1>0 and h1<3) then continue end
elseif k=="bubble" then
if d>h0.radius then continue end
else continue end
if (l1[x] or 0)>b0 then continue end
if Af(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
N6[x]=true;h1=h0.preciseLast and 3 or h1%3+1;lc=b0
end
l1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not x4(d0,p) then continue end
if k=="precise" then
if d<h8 then g8,h8=x,d end
elseif d<V6 then U6,V6=x,d end
end
if N0 then
if p2>0 then N0.empty=nil else N0.empty=N0.empty or b0 end
if (N0.empty and b0-N0.empty>=0.38) or b0-N0.t>12 then
N0=nil;k3=b0;q1=nil
end
end
if g8 then
q1,A1,U5,r0=g8,"precise",nil,g8.Position
if #S5>0 then
local function k8(a,b)
local M0=E1(b-a)
for _,p in ipairs(S5) do
local u=math.clamp(E1(p-a):Dot(M0)/math.max(0.001,M0:Dot(M0)),0,1)
if u>0 and v1(a+M0*u,p)<3.2 then return false end
end
return true
end
if not k8(d0,r0) then
local M0=E1(r0-d0)
local D2=Vector3.new(-M0.Z,0,M0.X)*(1/math.max(1,M0.Magnitude))
local P9,xc=nil,math.huge
for _,p in ipairs(S5) do
for _,w2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+D2*w2
local Q2=v1(d0,q)+v1(q,r0)
if Q2<xc and w3(q,f) and x4(d0,q) and x4(q,r0)
and k8(d0,q) and k8(q,r0) then P9,xc=q,Q2 end
end
end
if P9 then r0=P9 else S0=nil;u4=nil;return false end
else
r0=T4(r0,E1(r0-d0)*(1/math.max(0.001,h8)),k8)
end
else
r0=T4(r0,E1(r0-d0)*(1/math.max(0.001,h8)))
end
else
if U6 and (not q1 or V6<T6) then
q1,A1,U5,r0,T6=U6,"bubble",nil,T4(U6.Position,E1(U6.Position-d0)*(1/math.max(0.001,V6))),V6
end
if q1 or N0 then
local z4,n,a2=z0.bestToken(r,f,zf)
if a2 and (not q1 or v1(d0,z4.Position)<=T6) then
z0.preferred={z4,n}
S0=nil;u4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not q1 then
S0=nil
if S6 and (R5 or h0.digBloom) and not N0 and not k3 and f then
local j1,yc,o2=nil,nil,math.huge
for l8,M2 in pairs(V2) do
local q=Vector3.new(M2.X,d0.Y,M2.Z)
local d=v1(d0,q)
if not l8.Parent or d>h0.radius or d>=o2 or not w3(q,f) or not x4(d0,q) then continue end
local zc=false
for _,b in ipairs(v4) do if b.plant==l8 then zc=true;break end end
if not zc and (l1[l8] or 0)<=b0 then j1,yc,o2=l8,q,d end
end
if j1 then
if z0.tree~=j1 or o2<z0.treeBest-0.6 then
z0.tree,z0.treeBest,z0.treeAt=j1,o2,b0
elseif b0-z0.treeAt>(o2<=4 and 12 or 2) then
l1[j1]=b0+5;z0.tree=nil;return false
end
n0(y0,"Đào cây Petal")
if o2>4 then go(h,yc,b0)
else a0.digBloomOnce(b0) end
return true
end
end
z0.tree=nil;u4=nil
return false
end
if U5 then N0=U5 end
if U5 then
local g1=O6[q1]
if not g1.axis then
local b5=E1(g1.landing-d0)
g1.axis=b5*(1/math.max(0.001,b5.Magnitude))
g1.point=g1.landing
g1.started=b0
g1.refine=g1.v.Magnitude<0.01
g1.deadline=b0+math.clamp(b5.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
S0=q1
n0(y0,"Petal • "..math.floor(v1(d0,r0)).." stud")
go(h,r0,b0)
return true
end
local d=v1(d0,q1.Position)
if S0~=q1 or d<F0-0.6 then S0=q1;m1=b0;F0=d
elseif b0-m1>1.15 then l1[q1]=b0+1.2;S0=nil;u4=nil;return false end
n0(y0,y4[A1].." • "..math.floor(d).." stud")
go(h,r0,b0)
return true
end
end
of()
do
local Y1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local f0,r0,a1,z1,w0,Q9=nil,nil,nil,0,0,0
local function W1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function z0.stopPatrol()
r0=nil
end
function z0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if f0~=f then f0,r0,z1=f,nil,0 end
local p1=math.clamp(h.WalkSpeed*0.13,4,12)
if r0 then
if W1(a1,p)>1 then a1,w0=p,b0 end
if W1(p,r0)>p1 and b0-w0<0.65 and z0.safe(p,r0) then
if b0-Q9>0.45 then h:MoveTo(r0);Q9=b0 end
return
end
r0=nil
end
for _,C6 in ipairs({0.29,0.15}) do
for _=1,#Y1 do
z1=z1%#Y1+1
local w2=Y1[z1]
local q=Vector3.new(f.pos.X+w2[1]*f.sizeX*C6,p.Y,f.pos.Z+w2[2]*f.sizeZ*C6)
if W1(p,q)>p1+1 and b2(q,f) and z0.safe(p,q) then
r0,a1,w0,Q9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function m8(u0,i1,Bf)
if Y7 then nf() end
local b0,d0=os.clock(),u0.Position
local F0,Ac,a2,W1=nil,nil,false,math.huge
for Q0 in pairs(L5) do
if not Q0.Parent then L5[Q0]=nil;continue end
if Q0==Bf or not r4.allowed(Q0,b0) then continue end
local p=Q0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if a2 and d>=W1 then continue end
local id=u9(Q0)
local R9=id~=nil and i6[id]==true
if (a2 and not R9) or (a2==R9 and d>=W1) then continue end
if b2(p,i1) and z0.safe(d0,p) then
F0,Ac,a2,W1=Q0,id,R9,d
end
end
if F0 then return F0,x7[Ac] or (a2 and "⭐" or "🍯"),a2 end
return nil,nil,false
end
z0.bestToken=m8
local function Cf()
local S9={}
local function c5(v) return Vector3.new(v.X,0,v.Z) end
local function Df(p,H0,c0)
local T9=H0.Y-p.Y
local U9=c5(H0-p).Magnitude
if U9<45 or U9>1100 then return nil end
if T9<=-32 then return "Glide" end
if c0=="Hive" or T9<24 then return nil end
local Bc=workspace:FindFirstChild("Toys")
if not Bc then return nil end
local F0,p4,X1=nil,nil,math.huge
for _,r3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local q2=Bc:FindFirstChild(r3)
local C0=q2 and q2:FindFirstChild("Platform")
if not C0 or not C0:IsA("BasePart") then continue end
local O2=c5(C0.Position-p).Magnitude
local I6=C0.Position.Y-p.Y
if I6>22 or I6< -32 or O2>330 then continue end
local Ef=c5(H0-C0.Position).Magnitude
local V9=O2+math.abs(I6)*2+Ef*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and r3=="Red Cannon" then V9-=80 end
if V9<X1 and (O2<U9 or T9>70) then
F0,p4,X1=r3,C0,V9
end
end
return F0,p4
end
local function D9(h,r,C0,k0)
local function W9() return not C0.Parent or k0() end
if not H1(h,r,C0.Position,W9,3,false) or W9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not W9() and c5(C0.Position-r.Position).Magnitude<6 and math.abs(C0.Position.Y-r.Position.Y)<7
end
local function Ff(h,r,H0,c0,W6,k0)
local Z0=os.clock()
local S4=r.Position
local L2,V5=false,false
local B2
if W6 then K5() else h:Move(c5(H0-S4).Unit,false);h.Jump=true end
while not k0() and os.clock()-Z0<32 do
local W5=os.clock()-Z0
local p,v=r.Position,r.AssemblyLinearVelocity
local W0=c5(H0-p)
local X6=h.FloorMaterial==Enum.Material.Air
if X6 and (not W6 or p.Y-S4.Y>7 or v.Y>30) then L2=true end
if not L2 and W5>(W6 and 2.4 or 0.9) then break end
if L2 and not X6 then
B2=B2 or os.clock()
if os.clock()-B2>0.12 then break end
else B2=nil end
if L2 and X6 then
local a5=p.Y-H0.Y
local Cc=c5(v)
local Gf=v.Y< -1
local Hf=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,a5)))/workspace.Gravity
local If=(W0-Cc*Hf).Magnitude
local Jf=W6 and a5>0 and If<27 and W0.Magnitude>12
if not V5 and Gf and a5>6 and not Jf and not x2:GetFocusedTextBox() then
V5=true
y2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
y2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
n0(y0,"Dù • "..c0)
end
if V5 or not W6 then
local U4=W0-Cc*0.14
h:Move(U4.Magnitude>2 and U4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return L2
end
function a0.airTravel(h,r,H0,c0,U2)
if not h0.air or os.clock()<(S9[c0] or 0) then return end
local function k0()
return not a0.scriptEnabled or not h0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or m0.Character~=r.Parent or U2()
end
if k0() or x2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local Q1,C0=Df(r.Position,H0,c0)
if not Q1 then return end
S9[c0]=os.clock()+25
local ok,Dc=pcall(function()
n0(y0,C0 and ("Đến "..Q1) or ("Bay về "..c0))
if C0 and not D9(h,r,C0,k0) then return false end
if k0() or x2:GetFocusedTextBox() then return false end
return Ff(h,r,H0,c0,C0~=nil,k0)
end)
S9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",Dc) end
if not k0() and (not ok or not Dc) then y0.Text="Chuyển sang đường bộ" end
end
end
Cf()
local function Ec(H0)
local G0=workspace:FindFirstChild("Balloons")
local b1=G0 and G0:FindFirstChild("HiveBalloons")
if not b1 then return nil end
local X9,Y6=0,false
for _,b in ipairs(b1:GetChildren()) do
local j0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not j0 then Y6=true; continue end
local W0=j0.Position-H0
if math.abs(W0.X)>14 or math.abs(W0.Z)>28 then continue end
local o0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
o0=o0:FindFirstChild(c0)
if not o0 then return nil end
end
local M1=o0.Text:gsub("<.->",""):match("^[^/]+") or ""
local n8=M1:match("[%d%.,]+")
if not n8 then return nil end
local W2=tonumber((n8:gsub("%D","")))
if not W2 then return nil end
X9+=W2
end
if Y6 and X9==0 then return nil end
return X9
end
local function Kf(d5,S2,W2,b0,C3)
if d5>0 then return false,nil end
if not S2 then return true,nil end
if W2~=0 then return false,nil end
C3=C3 or b0
return b0-C3>=3,C3
end
local function Y9()
local pg=m0:FindFirstChildOfClass("PlayerGui")
local r2=pg and pg:FindFirstChild("ScreenGui")
local L1=r2 and r2:FindFirstChild("ActivateButton")
local s1=L1 and L1:FindFirstChild("TextBox")
if not s1 or not L1.Visible then return nil end
local D0=s1.Text:lower()
if D0:find("stop making honey",1,true) then return "running" end
if D0:find("make honey",1,true) then return "start" end
end
local X2 = false
do
local Fc=game:GetService("ReplicatedStorage")
local e5,o8,N2,Z9,aa
local function Gc(c0)
local L0=Fc:FindFirstChild(c0) or Fc:FindFirstChild(c0,true)
if not L0 or not L0:IsA("ModuleScript") then return end
local ok,Hc=pcall(require,L0)
if ok and type(Hc)=="table" then return Hc end
end
local function X5(L0,Z6,g0)
if not L0 or type(L0[Z6])~="function" then return end
local ok,v
if g0==nil then ok,v=pcall(L0[Z6]) else ok,v=pcall(L0[Z6],g0) end
if ok and type(v)=="table" then return v end
if g0==nil then ok,v=pcall(L0[Z6],L0) else ok,v=pcall(L0[Z6],L0,g0) end
if ok and type(v)=="table" then return v end
end
local function Ic()
local E0=workspace:FindFirstChild("OsTime")
local n=E0 and tonumber(E0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function Lf()
local b0=os.clock()
if not Z9 or b0-Z9>15 then
Z9=b0
e5=e5 or Gc("ClientStatCache")
end
if h0.followBoost and not o8 and (not aa or b0-aa>15) then
aa=b0
o8=Gc("BuffTileModule")
end
local k1=X5(e5,"Get") or (e5 and e5.ToyTimes and e5) or {}
local J1=k1.ToyTimes
if type(J1)~="table" then J1=X5(e5,"Get","ToyTimes") end
if type(J1)=="table" and J1.ToyTimes then J1=J1.ToyTimes end
if type(J1)=="table" and not J1.CoreStats and not J1.Eggs then N2=J1 else N2=nil end
return k1
end
local function p8(e)
if not e.pad then return end
local j0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
if not j0 or (j0.Position-e.pad.Position).Magnitude>6 then return end
local r2=pg:FindFirstChild("ScreenGui")
local L1=r2 and r2:FindFirstChild("ActivateButton")
local s1=L1 and L1:FindFirstChild("TextBox")
if not s1 or not L1.Visible then return end
local D0=s1.Text:lower():gsub("<[^>]+>","")
local c0=e.name:lower()
if not D0:find(c0,1,true) or D0:find("ticket") or D0:find("cost") or D0:find("buy") then return end
if c0=="field booster" and (D0:find("blue") or D0:find("red")) then return end
local h,m,s=D0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=D0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local Mf,Nf,Of=D0:match("(%d+)%s*h"),D0:match("(%d+)%s*m"),D0:match("(%d+)%s*s")
local D3=(tonumber(Mf) or 0)*3600+(tonumber(Nf) or 0)*60+(tonumber(Of) or 0)
if D3>0 then return D3 end
if D0:find("%d") or D0:find("wait") or D0:find("cooldown") or D0:find("require") then return end
if D0:find("use "..c0,1,true) or D0:find("use the "..c0,1,true) then return 0 end
end
local function Pf(q0,b0)
local Z1=p8(q0)
if Z1 and Z1<=3600 then
q0.wealthUntil=b0+Z1
elseif not q0.wealthUntil then
q0.wealthUntil=b0+math.max(0,3600-time())
end
local w0=N2 and N2[q0.name]
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if w0 and w0>1e12 then w0=w0/1000 end
if w0 and w0>b0-3600 and w0<=b0 and w0>(q0.wealthStamp or 0) then
q0.wealthStamp=w0
if not Z1 then q0.wealthUntil=math.max(q0.wealthUntil,w0+3600) end
end
return math.clamp(math.ceil(q0.wealthUntil-b0),0,3600)
end
local function i8(q0,q2,b0)
if q0.name=="Wealth Clock" then return Pf(q0,b0) end
if not q2 or q2:FindFirstChild("CostType") or q2:FindFirstChild("CostAmount") then return end
local Jc=q2:FindFirstChild("Cooldown")
local q8=Jc and tonumber(Jc.Value)
if not q8 or q8<=0 then return end
local Z1=p8(q0)
if Z1 and Z1>0 and Z1<=q8+1 then q0.observedUntil=b0+Z1 end
if q0.observedUntil and q0.observedUntil>b0 then return math.ceil(q0.observedUntil-b0) end
local w0=N2 and N2[q0.name]
if w0==nil then
local b1=m0:FindFirstChild("ToyTimes")
local v=b1 and b1:FindFirstChild(q0.name)
if v then w0=v.Value elseif N2 then return 0
elseif q0.knownUntil and q0.knownUntil>b0 then return math.ceil(q0.knownUntil-b0)
elseif Z1==0 then return 0 else return end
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
local function Kc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function r8(t,b0)
if type(t)~="table" then return end
local K1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local Z0=tonumber(t.TimerStart or t.StartTime or t.Start)
local D3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not K1 and Z0 and D3 then K1=Z0+D3 end
if K1 and K1>b0 and K1<b0+86400 then return K1 end
if Z0 and D3 and Z0>0 and Z0<1000000000 and D3>0 and D3<=86400 then
local s8=workspace:FindFirstChild("ServerTime")
local t0=s8 and tonumber(s8.Value)
if t0 and t0>=Z0 and t0<Z0+D3 then return b0+Z0+D3-t0 end
end
end
local function Qf(k1,b0)
local D1={}
for c0 in pairs(d1) do
local o0=c0.." Boost"
local p0=type(k1.FieldBoosts)=="table" and k1.FieldBoosts[c0]
local t8=k1.ActiveBuffs or k1.Buffs
local K1=r8(p0,b0) or r8(type(t8)=="table" and t8[o0],b0)
if not K1 and o8 then
local Y2=X5(o8,"GetBuffTile",o0)
K1=r8(Y2,b0) or r8(Y2 and Y2.Timer,b0)
end
if K1 then D1[c0]=K1 end
end
return D1
end
local E3={}
local function U3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(Lf)
if ok then a0.machineStats=p0 else N2=nil end
a0.readingStats=false
end)
end
local k1=a0.machineStats or {}
local b0=Ic()
local b1=workspace:FindFirstChild("Toys")
local B5=false
for _,q0 in ipairs(ui.stations) do
local q2=b1 and b1:FindFirstChild(q0.name)
local C0=q2 and q2:FindFirstChild("Platform")
q0.pad=C0 and C0:IsA("BasePart") and C0 or nil
local cd=q2 and q2:FindFirstChild("Cooldown")
q0.free=q2 and (q0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not q2:FindFirstChild("CostType") and not q2:FindFirstChild("CostAmount")
q0.left=i8(q0,q2,b0)
q0.sample=os.clock()
B5=B5 or q0.left~=nil
local s0=Kc(q0.left)
if not q0.pad and q0.name~="Wealth Clock" then s0="Thiếu máy"
elseif q0.pad and not q0.free then s0="Bỏ qua"
elseif (q0.left or 0)==0 and (q0.retry or 0)>os.clock() then s0="Thử lại sau"
elseif q0.left==nil then s0=a0.usingStation==q0 and "Đang kiểm tra" or "Cần đến máy" end
n0(q0.clock,s0)
q0.clock.TextColor3=s0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if h0.followBoost then
local ok,t8=pcall(Qf,k1,b0)
if ok then E3=t8 end
end
if a0.boost and (not h0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=N1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..Kc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not B5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not h0.autoBooster and not h0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function r1(D0)
a0.note=D0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=D0
end
local function S2()
local r2=pg:FindFirstChild("ScreenGui")
local L1=r2 and r2:FindFirstChild("ActivateButton")
if L1 and L1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if h0[e.key] and h0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if S2() then
local ok,Z2=pcall(U3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
r1("Không đọc được cooldown")
if not a0.stationError then warn(Z2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local V3=0
local function Lc(e)
return h0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not x2:GetFocusedTextBox() and p8(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function Mc(e)
if not Lc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return h0[e.master] and not (e.booster and a0.boost and h0.followBoost)
end
local function ba()
local u1=a0.oneShot
if not u1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
r1("Use All • Đã xác nhận "..u1.ok.."/"..u1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then ba();return end
if a0.usingStation then r1("Đang sử dụng máy, hãy đợi hoàn tất");return end
U3()
local u1={pending={},total=0,ok=0}
local Y0=0
for _,e in ipairs(ui.stations) do
if h0[e.key] then Y0+=1 end
if Lc(e) then u1.pending[e]=true;u1.total+=1 end
end
if u1.total==0 then
r1(Y0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=u1
ui.once.Text="Dừng Use All"
V3=0
end)
local function o2(r)
if X2 or a0.usingStation or os.clock()<V3 then return end
if g2 and a0.autoFarm then return end
if not a0.autoFarm and Y9()=="running" then return end
local F0,W1=nil,math.huge
for _,e in ipairs(ui.stations) do
if Mc(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<W1 then F0,W1=e,d end
end
end
if not F0 and a0.oneShot then ba() end
return F0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return o2(r)~=nil
end
local function i2(e)
if x2:GetFocusedTextBox() then return false end
return p8(e)==0
end
function a0.visitStation(h,r)
local e=o2(r)
if not e then return false end
local C0,K2,s3=e.pad,y1,N1[1]
local ca=false
local u1=a0.oneShot
local function u8()
return K2~=y1 or not a0.scriptEnabled or X2 or (g2 and a0.autoFarm)
or a0.oneShot~=u1 or (not u1 and not h0[e.master])
or not h0[e.key] or not C0.Parent or not r.Parent or m0.Character~=r.Parent or h.Health<=0
or s3~=N1[1] or C0.Parent:FindFirstChild("CostType")~=nil or C0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function v8()
if u8() or not Mc(e) or e.pad~=C0 or not i2(e) then return end
local c4=E3
local Nc=os.clock()
K5()
repeat
task.wait(0.2)
if u8() then return end
if e.left and e.left>0 and e.sample>Nc then
ca=true
if e.booster and h0.followBoost then
for c0,K1 in pairs(E3) do
if K1>(c4[c0] or 0)+1 then
a0.boost={name=c0,expires=K1,base=s3,untilTime=os.clock()+K1-Ic()}
r1("Buff • "..c0)
return true
end
end
else
r1("Đã dùng "..e.short)
return true
end
end
until os.clock()-Nc>5
if ca then
r1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,n2=pcall(v8)
a0.usingStation=nil
if u1 and u1==a0.oneShot then
u1.pending[e]=nil
if ok and n2 then u1.ok+=1 end
if not next(u1.pending) then ba() end
end
V3=os.clock()+1
if not ok then warn("BeeField station",n2) end
if (not ok or not n2) and (not u1 or u1==a0.oneShot or not next(u1.pending)) then
if not u8() or ca or (u1 and not next(u1.pending)) then e.retry=os.clock()+45 end
if not u8() then r1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local da = false
local function w8()
z0.stopPatrol()
a0.autoFarm = not a0.autoFarm
y1+=1
z0.reset()
if not a0.autoFarm then
local h=m0.Character and m0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
n0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
da = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
Qe(a0.autoFarm)
end
local function Rf()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function A0(B1,x,y,w,h)
local f=Instance.new("Frame",B1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];I0(f,7)
if w>100 and h>28 then a0.rim(f,0.75) end
return f
end
local function o0(B1,x,y,w,h,C1,D0,r3)
local l=Instance.new("TextLabel",B1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=r3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=C1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=D0
return l
end
local l0=A0(E2,253,231,237,32)
o0(l0,8,0,82,32,12,"Auto Quest")
local v2=f1(l0,u(139,3),u(94,26),"Danh sách ›")
v2.TextSize=12;v2.BackgroundColor3=e0[3];I0(v2,5)
local F3=A0(E2,510,-65,338,335)
a0.shade(F3,4,1,90)
a0.rim(F3,0.42)
F3.Visible=false
local R0=o0(F3,14,4,275,32,15,"Danh sách quest")
local i3=f1(F3,u(302,6),u(28,26),"×")
i3.TextSize=18;I0(i3,5)
local function Oc(on)
F3.Visible=on
v2.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
v2.Activated:Connect(function() Oc(not F3.Visible) end)
i3.Activated:Connect(function() Oc(false) end)
local r1=o0(F3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local A4=Instance.new("ScrollingFrame",F3)
A4.Position=u(10,40);A4.Size=u(318,263);A4.BackgroundTransparency=1
A4.BorderSizePixel=0;A4.ScrollBarThickness=4;A4.CanvasSize=u(0,0)
local k1=A0(E2,253,99,237,127)
y0.Parent=k1
y0.Position=u(4,2);y0.Size=u(229,19)
y0.TextSize=11;y0.TextTruncate=Enum.TextTruncate.AtEnd
y0.BackgroundTransparency=1
local M0=A0(k1,124,25,1,96);M0.BackgroundColor3=e0[5]
local Sf=e0[6]
local ea=c(255,208,83)
local Tf=A0(k1,126,22,108,103)
Tf.BackgroundColor3=e0[1]
local function x8(x,y,w,g0,Pc)
o0(k1,x,y,w,11,10,g0,Pc==ea and ea or (x>=126 and e0[6] or Sf))
return o0(k1,x,y+11,w,14,11,"—",Pc)
end
local K4=x8(7,24,114,"Field đã chọn")
local Uf=x8(7,51,114,"Field đang farm",e0[2])
local S0=x8(7,78,114,"Quest đang làm")
local Y5=o0(k1,7,112,115,13,10,"P/s —  H/s —",e0[2])
Y5.RichText=true
Y5.BackgroundTransparency=0
Y5.BackgroundColor3=e0[1]
Y5.TextXAlignment=Enum.TextXAlignment.Center
I0(Y5,4)
S0.Size=u(114,22);S0.TextWrapped=true;S0.TextYAlignment=Enum.TextYAlignment.Top
local a7={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
a7[i]=x8(131,24+(i-1)*25,104,k,i%2==0 and ea or e0[2])
end
local e2,Y0,l1,l3={},{},{},{}
a0.questChoices=Y0
local Z5={"Polar Bear","Bucko Bee","Riley Bee"}
local d3={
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
local function fa(v0)
local A2={}
local function P6(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=y8(x.Text)
if t~="" then table.insert(A2,t) end
end
end
P6(v0)
for _,x in ipairs(v0:GetDescendants()) do P6(x) end
return A2
end
local function r2() return pg:FindFirstChild("ScreenGui") end
local function b7(q)
return q.npc~=nil and table.find(Z5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local z8,A8,ga
local B8,f5={},{}
local function ha() ga=true end
local function Qc()
for _,R4 in ipairs(B8) do R4:Disconnect() end
table.clear(B8)
for _,R4 in pairs(f5) do R4:Disconnect() end
table.clear(f5)
end
local function Rc(v)
ha()
if not f5[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
f5[v]=v:GetPropertyChangedSignal("Text"):Connect(ha)
end
end
local function e8(v)
ha()
if f5[v] then f5[v]:Disconnect();f5[v]=nil end
end
P1.Destroying:Connect(Qc)
local function C8()
local j0=r2()
if A8 and z8 and j0 and z8:IsDescendantOf(j0) and not ga then return A8 end
local Sc=j0 and j0:FindFirstChild("Menus")
local ia=Sc and Sc:FindFirstChild("Quests",true)
local g5=ia and (ia:FindFirstChild("Content",true) or ia)
local D1={}
local Tc=g5~=z8
if Tc then
Qc()
z8=g5
A8=nil
if g5 then
B8[1]=g5.DescendantAdded:Connect(Rc)
B8[2]=g5.DescendantRemoving:Connect(e8)
end
end
if not g5 then return D1 end
local ja=g5:GetDescendants()
if Tc then for _,v in ipairs(ja) do Rc(v) end end
local G3={}
for _,w1 in ipairs(ja) do
if w1.Name~="TitleBar" and not (w1.Name=="Title" and not w1.Parent:FindFirstChild("TitleBar") and w1.Parent.Name~="TitleBar") then continue end
local A0=w1.Parent
local c0=""
for _,s in ipairs(fa(w1)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or D1[c0] then continue end
local q={name=c0,tasks={}}
if w1:IsA("GuiObject") then
table.insert(G3,{y=w1.AbsolutePosition.Y,q=q})
end
for _,P0 in ipairs(Z5) do if c0:find(P0,1,true) then q.npc=P0 end end
if not q.npc then
local ka=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local b1=ka and workspace:FindFirstChild("NPCs")
if b1 and b1:FindFirstChild(ka) then q.npc=ka end
end
local k1=a0.machineStats
local N0=k1 and type(k1.Quests)=="table" and k1.Quests.Active
if type(N0)=="table" then
for g0,n1 in pairs(N0) do
if type(n1)=="table" and (g0==c0 or n1.Name==c0 or n1.Title==c0) then
for _,P0 in ipairs(Z5) do
if n1.NPC==P0 or n1.Giver==P0 then q.npc=P0 end
end
end
end
end
local Z1,Uc=0,0
local la={}
for _,x in ipairs(A0:GetDescendants()) do
if x==w1 or x:IsDescendantOf(w1) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=y8(x.Text):lower():gsub(",","")
if t=="" then continue end
local x0=x.Parent
if x0~=A0 and not la[x0] then
local D8=table.concat(fa(x0)," "):lower():gsub(",","")
local _,n=D8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not D8:find("complete!",1,true)) or (n==0 and D8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=D8;la[x0]=true
end
elseif la[x0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local n2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,P0 in ipairs(Z5) do
if t:find(P0:lower(),1,true) then q.npc=P0;q.ready=true end
end
end
if a or n2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
Z1+=1
if n2 then Uc+=1;continue end
local M0=t
if a and not t:find("%a") and x.Parent~=A0 then M0=table.concat(fa(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,M0)
end
end
q.ready=q.ready or (Z1>0 and Z1==Uc) or c0:lower():find("complete!",1,true)~=nil
D1[c0]=q
end
table.sort(G3,function(a,b)return a.y<b.y end)
if #G3>0 and (#G3==1 or G3[1].y<G3[#G3].y) then
local B4={}
for _,x in ipairs(ja) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=y8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#G3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if G3[m].y<=y then lo=m else hi=m-1 end
end
local T1=G3[lo]
if y<=T1.y or t==T1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,P0 in ipairs(Z5) do
if t:find(P0:lower(),1,true) and (not T1.q.npc or T1.q.npc==P0) then
T1.q.npc=P0;T1.q.handIn=true;T1.q.ready=true
end
end
end
local Vc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Vc or t:match("^%d+%s*/") or t=="complete!" then
B4[T1]=B4[T1] or {}
table.insert(B4[T1],{y=y,t=t,action=Vc})
end
end
for T1,e2 in pairs(B4) do
table.sort(e2,function(a,b)return a.y<b.y end)
local c7={}
local Wc,Y6=0,0
local Z1={}
for _,x0 in ipairs(e2) do
local t=x0.t
if not x0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local F0=24
local l6=""
for _,ma in ipairs(e2) do
local d=math.abs(ma.y-x0.y)
if not ma.action and d<F0 then F0=d;l6=" "..ma.t end
end
t=t..l6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Wc+=1;continue end
if not a then Y6+=1 end
if a and not Z1[t] then Z1[t]=true;table.insert(c7,t) end
end
if T1.q.handIn then table.clear(T1.q.tasks);T1.q.ready=true
elseif #c7==0 and Wc>0 and Y6==0 and #T1.q.tasks==0 then
T1.q.ready=true
elseif #c7>0 then
T1.q.ready=false
for _,M0 in ipairs(T1.q.tasks) do
if not Z1[M0] and not M0:match("^%d+%s*/") and not M0:find("complete!",1,true) and not M0:match("^collect ") and not M0:match("^defeat ") then
table.insert(c7,M0)
end
end
T1.q.tasks=c7
end
end
end
A8,ga=D1,false
return D1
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
local J1=k1 and k1.MonsterTimes
local a1=type(J1)=="table" and tonumber(J1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if a1 and cd and a1>1e9 then return math.max(0,math.ceil(a1+cd.Value-workspace:GetServerTimeNow())) end
end
local na,F8,oa={},{},{}
local U1
local function pa(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local Vf={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function Wf(m3)
local Y4=false
local function Xc(E0)
return E0~=nil and (E0==m0 or E0==m0.Character or E0==m0.Name
or tonumber(E0)==m0.UserId or (typeof(E0)=="Instance" and m0.Character and E0:IsDescendantOf(m0.Character)))
end
for _,g0 in ipairs(Vf) do
local Z4=m3:FindFirstChild(g0)
if Z4 and Z4:IsA("ValueBase") then
if not Xc(Z4.Value) then return false end
Y4=true
end
local v=m3:GetAttribute(g0)
if v~=nil then
if not Xc(v) then return false end
Y4=true
end
end
return Y4
end
local function Xf(G0)
local b0=os.clock()
local qa={}
for c0,q in pairs(G0) do
if not Y0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then qa[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local a3,H3={},{}
local function Yc(c0,f0,p2)
if not f0 or not p2 then return end
if p2==0 then
a3[c0]=a3[c0] or {};a3[c0][f0]=true
else H3[c0]=math.min(H3[c0] or math.huge,p2) end
end
local b1=workspace:FindFirstChild("MonsterSpawners")
local G8
for id,f0 in pairs(d3) do
local A1=pa(id)
local sp=b1 and b1:FindFirstChild(id)
local p2=sp and s8(sp)
if p2 and p2>0 then
na[id]=b0+p2
F8[id]=nil
elseif na[id] then
p2=math.max(0,math.ceil(na[id]-b0))
end
if p2 and p2>0 then Yc(A1,f0,p2) end
if not qa[A1] then F8[id]=nil;continue end
if (p2 and p2>0) or F8[id] or (oa[id] or 0)>b0 or (l1[f0] or 0)>b0 then continue end
if U1 and U1.id==id then
if b0-U1.start>75 then oa[id]=b0+90 else G8=U1 end
elseif not G8 and d1[f0] then
G8={id=id,field=f0,start=b0}
end
end
U1=G8
if U1 then U1.quest=qa[pa(U1.id)] end
for _,m3 in ipairs(G4:GetChildren()) do
local B0=M7(m3)
if B0 and Wf(m3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if m3.Name:lower():find(c0,1,true) then
local f0=p5(B0)
Yc(c0,f0,0)
end
end
end
end
if U1 and a3[pa(U1.id)] then U1=nil end
return a3,H3
end
function a0.checkSpawn(h,r,f0)
if not a0.autoQuest or not U1 or U1.field~=f0 then return false end
local p=U1
local b1=workspace:FindFirstChild("MonsterSpawners")
local sp=b1 and b1:FindFirstChild(p.id)
local r0=d1[f0].pos
if sp then
local B0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if B0 then r0=B0.Position end
end
local Zc=r0-r.Position
local d=Vector3.new(Zc.X,0,Zc.Z).Magnitude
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
if sp then F8[p.id]=true else oa[p.id]=os.clock()+90 end
U1=nil
end
end
return true
end
local Yf={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function ad(t)
local f0
for f in pairs(d1) do
if t:find(f:lower(),1,true) and (not f0 or #f>#f0) then f0=f end
end
return f0
end
local function Zf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local f0=ad(t)
if f0 then
local i,j=t:find(f0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local B3={}
for ag in t:gmatch("%a+") do
local id=Yf[ag]
if id then B3[tostring(id)]=true end
end
return f0 or N1[1] or "Sunflower Field",B3
end
local function bd(G0,a3,H3,b0)
local d7={}
local sa,m1={},{}
local H8,j3={},nil
local ta=false
local n3,p1
local function ua(f0,t,va)
if not f0 or not d1[f0] or (l1[f0] or 0)>b0 then return end
sa[f0]=(sa[f0] or 0)+va
m1[f0]=m1[f0] or {}
table.insert(m1[f0],t)
if not H8[f0] or va>H8[f0].weight then H8[f0]={name=j3,weight=va} end
end
for c0,q in pairs(G0) do
if not Y0[c0] then continue end
j3=c0
if q.ready and q.npc and (l1[q.npc] or 0)<=b0 then p1=p1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,A1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(A1,1,true) and not (A1=="rhino beetle" and t:find("rhino")) then continue end
for f0 in pairs(a3[A1] or {}) do ua(f0,t,3) end
if H3[A1] and (not n3 or H3[A1]<n3.time) then n3={name=A1,time=H3[A1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local f0,B3=Zf(t)
if f0 then
d7[f0]=d7[f0] or {}
for k in pairs(B3) do d7[f0][k]=true end
ua(f0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local f0=ad(t)
if not f0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then f0="Rose Field"
elseif t:find("blue pollen") then f0="Pine Tree Forest"
elseif t:find("white pollen") then f0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then ta=c0 end
end
ua(f0,t,1)
end
end
end
local F0,X1=nil,0
for f0,n in pairs(sa) do
if n>X1 or (n==X1 and f0==a0.questField) then F0,X1=f0,n end
end
a0.questPetals=nil
if F0 and d7[F0] then
local B3=d7[F0]
local g0=F0
for i=1,11 do if B3[tostring(i)] then g0..=":"..i end end
a0.questPetals={field=F0,colors=B3,key=g0,mode=next(B3) and 3 or 1}
end
if F0 then table.sort(m1[F0]) elseif ta then return N1[1],"general",p1,n3,ta end
return F0,F0 and table.concat(m1[F0],"|"),p1,n3,F0 and H8[F0].name
end
local function dd(G0)
for c0,q in pairs(G0) do
local j2=q.npc and l3[q.npc]
if not j2 or not b7(q) then continue end
if os.clock()>j2.expires then l3[q.npc]=nil;continue end
if (not G0[j2.old] and not j2.before[c0]) or (c0==j2.old and j2.removed and not q.ready) then
Y0[j2.old]=nil;Y0[c0]=true;l3[q.npc]=nil
end
end
end
local function cg(G0)
for _,P0 in ipairs(Z5) do
local ed=P0..":"
local e7
for c0,q in pairs(G0) do
if q.npc==P0 and b7(q) then
if e7 then e7=nil;break end
e7=c0
end
end
if e7 then
local l2={}
for c0,on in pairs(Y0) do
if on and not G0[c0] and c0:sub(1,#ed)==ed then table.insert(l2,c0) end
end
if #l2>0 then
for _,c0 in ipairs(l2) do Y0[c0]=nil end
Y0[e7]=true
l3[P0]=nil
end
end
end
end
local E3,p1,w0,C3={},nil,nil,0
local f7,wa,fd
local function U3()
if a0.talking then return end
local G0=C8()
E3=G0
a0.plannedQuest=nil
a0.questPetals=nil
dd(G0)
cg(G0)
local h1=0
for c0 in pairs(G0) do if Y0[c0] then h1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and F3.Visible and os.clock()>=(a0.resumeUI or 0) then
if fd~=G0 or not f7 then
fd=G0
local y4={}
for c0 in pairs(G0) do table.insert(y4,c0) end
table.sort(y4,function(a,b)
if (Y0[a]==true)~=(Y0[b]==true) then return Y0[a]==true end
return a<b
end)
local g0=tostring(h1).."|"..table.concat(y4,"\n")
if f7~=g0 then
for c0,b in pairs(e2) do if not G0[c0] then b:Destroy();e2[c0]=nil end end
for i,c0 in ipairs(y4) do
local b=e2[c0]
if not b then
b=f1(A4,u(0,0),u(310,34),"")
e2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;I0(b,5)
b.Activated:Connect(function()
Y0[c0]=not Y0[c0] or nil
f7=nil
if not Y0[c0] and E3[c0] and b7(E3[c0]) then l3[E3[c0].npc]=nil end
a0.questField=nil;p1=nil;w0=nil;table.clear(l1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=Y0[c0] and e0[3] or e0[4]
b.Text=(Y0[c0] and "  ✓  " or "  ○  ")..c0
end
R0.Text="Danh sách quest  ·  "..h1.."/"..#y4
A4.CanvasSize=u(0,#y4*38)
f7=g0
end
end
end
if not a0.autoQuest or not a0.autoFarm or h1==0 then
p1=nil;a0.questField=nil;w0=nil
n0(r1,not next(G0) and "Mở Quests trong game để đồng bộ" or h1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if X2 or g2 or a0.talking then
if X2 or g2 then r1.Text="Đợi nộp phấn và Balloon" end
C3=os.clock();return
end
if wa and wa(G0) then return end
for c0,q in pairs(G0) do
if Y0[c0] and q.ready and q.npc and (l1[q.npc] or 0)<=os.clock() then
if not p1 then y1+=1;z0.stopPatrol() end
p1=q;a0.questField=nil;w0=nil
n0(r1,"Chờ tới NPC • "..q.npc)
return
end
end
local a3,H3=Xf(G0)
if U1 then
a0.questField=U1.field;p1=nil;w0=nil
a0.plannedQuest=U1.quest
n0(r1,"Dò • "..U1.id)
return
end
local b0=os.clock()
local f0,g7,P0,n3,gd=bd(G0,a3,H3,b0)
if f0 and (g7~=w0 or f0~=a0.questField) then w0=g7;C3=b0 end
local j0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
if f0 and (not j0 or not d1[f0] or not b2(j0.Position,d1[f0])) then C3=b0 end
if f0 and g7~="general" and b0-C3>90 then
l1[f0]=b0+120
f0,g7,P0,n3,gd=bd(G0,a3,H3,b0)
w0=g7;C3=b0
end
a0.questField=f0;p1=P0
a0.plannedQuest=f0 and gd or nil
local hd=N1[1] or "Chọn field dự phòng"
n0(r1,P0 and ("Trả • "..P0.npc) or (f0 and ("Quest → "..f0) or ("Dự phòng • "..hd)))
if n3 and not P0 and not f0 then r1.Text=string.format("%s %d:%02d · %s",n3.name,math.floor(n3.time/60),n3.time%60,f0 or hd) end
end
local v=Vector3.new
local xa={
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
local function dg(Y1,p)
local U0,v1=1,math.huge
for i=2,#Y1 do
local a=Y1[i-1]
local d=Y1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local jd=p-(a+d*t)
local X1=jd.Magnitude+math.abs(jd.Y)
if X1<v1 then v1=X1;U0=i end
end
return U0,v1
end
local function eg(h,r,r0,k0)
local fg=os.clock()+6
local kd=0
local ld=-math.huge
while not k0() and os.clock()<fg do
local p=r.Position
if math.abs(p.X-r0.X)>6 then return false end
local B2=h.FloorMaterial~=Enum.Material.Air
if p.Y>=r0.Y-1 and math.abs(p.Z-r0.Z)<4 then return true end
h:MoveTo(r0)
if B2 and p.Y<r0.Y-1 and os.clock()>kd and p.Y>ld+1 then
ld=p.Y;kd=os.clock()+0.5;h.Jump=true
end
c3.PreSimulation:Wait()
end
return false
end
local function md(q,h,r,k0,D1)
local Y1=xa[q.npc]
if not Y1 then return true end
local U0,w2=dg(Y1,r.Position)
if not D1 and (w2>13 or U0==2 and (r.Position-Y1[1]).Magnitude<14) then
n0(y0,"Đến cửa • "..q.npc)
if not H1(h,r,Y1[1],k0,3,false) then return false end
U0=2
elseif D1 then
if w2>24 then return false end
if (r.Position-Y1[#Y1]).Magnitude<21 then U0=#Y1 else U0-=1 end
end
local gg=D1 and -1 or 1
for i=U0,D1 and 1 or #Y1,gg do
if k0() then return false end
n0(y0,(D1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#Y1)
local r0=Y1[i]
local ok=false
for x3=1,2 do
if k0() then return false end
if not D1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=eg(h,r,r0,k0)
else
ok=H1(h,r,r0,k0,2.5,true,true)
end
if ok then break end
if not k0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function N0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and Y0[q.name] and not g2 and not X2
end
local function hg(h,r,C0,k0)
if (r.Position-C0.Position).Magnitude<7 then return true end
if h0.air and r.Position.Y<95 then a0.airTravel(h,r,C0.Position,"Polar Bear",k0) end
if k0() then return false end
if r.Position.Y<60 then
if not H1(h,r,WP.cong_15,k0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if k0() or not H1(h,r,p,k0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not H1(h,r,WP.chan_doc_mountain,k0,4,false) then return false end
if not H1(h,r,WP.giua_doc_mountain,k0,3,true,true) then return false end
end
if r.Position.Z< -162 and not H1(h,r,WP.giua_doc_mountain_2,k0,3,false,true) then return false end
if r.Position.Z< -130 and not H1(h,r,WP.giua_doc_mountain_3,k0,3,false,true) then return false end
if r.Position.Z< -100 and not H1(h,r,WP.giua_doc_mountain_4,k0,3,false,true) then return false end
return H1(h,r,C0.Position,k0,3,false,true)
end
local function ya(V1,P0)
if not V1 or not V1:IsA("GuiObject") or not V1.Visible then return end
local i2,o3,q1
local B4={}
for _,v in ipairs(V1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local v0=v
while v0 and v0~=V1 and (not v0:IsA("GuiObject") or v0.Visible) do v0=v0.Parent end
if v0~=V1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==P0:lower():gsub("^gifted ","") then o3=true end
if t:lower():find("click to continue",1,true) then
i2=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then q1=true end
table.insert(B4,t)
end
end
if #B4==0 and not i2 then return end
local k2=V1:FindFirstChild("ButtonOverlay") or V1:FindFirstChild("ButtonOverlay",true)
if k2 and (not k2:IsA("GuiButton") or not k2.Visible) then k2=nil end
return V1,o3 and not q1 and (i2 or k2),table.concat(B4,"\n"),o3,k2
end
local h7,a6=nil,0
local function I8(j0,P0)
if not j0 then return end
local J8=j0:FindFirstChild("NPC")
local d,p,M0,m,o=ya(J8,P0)
if m and p then return d,p,M0,m,o end
if h7 and h7.Parent then
local v0=h7
while v0 and v0:IsA("GuiObject") and v0.Visible do
local O1,X0,d4,ok,k2=ya(v0,P0)
if ok and X0 then return O1,X0,d4,ok,k2 end
v0=v0.Parent
end
end
if (J8 and J8:IsA("GuiObject") and not J8.Visible and not a0.talking) or not j0.GetDescendants or os.clock()<a6 then return d,p,M0,m,o end
a6=os.clock()+1.2
for _,v in ipairs(j0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local v0=v.Parent
local E5=true
while v0 and v0~=pg do
if (v0:IsA("GuiObject") and not v0.Visible) or (v0:IsA("ScreenGui") and not v0.Enabled) then E5=false;break end
v0=v0.Parent
end
if not E5 then continue end
v0=v.Parent
while v0 and v0:IsA("GuiObject") do
local O1,X0,d4,ok,k2=ya(v0,P0)
if ok then
h7=v0
return O1,X0,d4,ok,k2
end
v0=v0.Parent
end
h7=v.Parent
d=d or v.Parent
end
return d,p,M0,m,o
end
local function ig(V1,i2,k2,x3,P0,S1)
if not y2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local nd=game:GetService("GuiService"):GetGuiInset()
dx,dy=nd.X or 0,nd.Y or 0
end)
local function za(x,y)
for _,b6 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if b6==V1 or b6:IsDescendantOf(V1) then return true end
if b6.Active or b6:IsA("GuiButton") or b6:IsA("TextBox") then
return false,"Vướng "..b6.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function od(F1)
if not F1 or F1.AbsoluteSize.X<1 or F1.AbsoluteSize.Y<1 then return end
local p=F1.AbsolutePosition+F1.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,X3=za(x,y)
if ok then
if x3==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and X3=="Chưa khớp tọa độ" then
local jg,Aa=za(x+dx,y+dy)
if jg then return x+dx,y+dy,x+dx,y+dy end
X3=Aa
end
return nil,X3
end
local U0=(x3~=1 and k2) or i2
local x,y,mx,my=od(U0)
if not x and k2 and k2~=i2 then
local ax,ay,bx,by=od(U0==i2 and k2 or i2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() y2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or x2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,Aa=za(x,y)
if not ok then return false,Aa end
local a3,L1,S0,o3=I8(r2(),P0)
if S0~=S1 or a3~=V1 or not o3 or not L1 then return false,"UI đã đổi" end
y2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
y2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function pd(q,h,r)
local V5,_,_,o3=I8(r2(),q.npc)
local i7=V5 and o3
local b1=workspace:FindFirstChild("NPCs")
local P0=b1 and b1:FindFirstChild(q.npc)
local C0=P0 and P0:FindFirstChild("Platform")
if C0 and not C0:IsA("BasePart") then C0=nil end
if not i7 and not C0 then r1.Text="Thiếu bệ • "..q.npc;return end
local L3=os.clock()+120
local C2=i7
local h5
local function k0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not Y0[q.name]
or not r.Parent or m0.Character~=r.Parent or h.Health<=0 then return true end
if C2 then return false end
return not N0(q) or (not i7 and not C0.Parent) or os.clock()>L3
end
local function s0(d4)
n0(r1,d4)
n0(y0,d4)
end
s0("Đến bệ • "..q.npc)
if i7 then
s0("Tiếp tục thoại • "..q.npc)
elseif V5 then
n0(r1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not hg(h,r,C0,k0) then return end
elseif xa[q.npc] then
if (r.Position-C0.Position).Magnitude>=7 then
if not md(q,h,r,k0,false) or k0() then return end
if not H1(h,r,C0.Position,k0,3,true,true) then return end
end
elseif not F9(h,r,{},C0.Position,"Trả quest • "..q.npc,k0) then return end
if k0() then return end
if not i7 then s0("Kiểm tra E • "..q.npc) end
L3=os.clock()+40
local i5=b7(q)
local c4={}
for c0 in pairs(C8()) do c4[c0]=true end
local e4,Ba,qd=0,0,false
local Ca=false
local Da,K8,j5=nil,0,0
while not k0() do
task.wait(0.35)
if k0() then return end
if x2:GetFocusedTextBox() then s0("Đang nhập chữ");continue end
local j0=r2()
if not j0 then h5=nil;s0("Chờ ScreenGui");continue end
local L1=j0:FindFirstChild("ActivateButton")
local s1=L1 and L1:FindFirstChild("TextBox",true)
local V1,i2,S1,o3,k2=I8(j0,q.npc)
if C2 and not V1 then
local O1=j0:FindFirstChild("NPC")
if O1 and O1:IsA("GuiObject") and O1.Visible then
h5=nil
s0("Chờ câu tiếp • "..q.npc)
continue
end
h5=h5 or os.clock()
if os.clock()-h5<3 then
s0("Xác nhận đóng • "..q.npc)
continue
end
C2=false
if k0() then return end
end
if V1 then
C2=true
h5=nil
L3=os.clock()+40
if not o3 then
s0("Chờ đóng hội thoại khác")
continue
end
if e4==0 then
e4=1
if i5 then l3[q.npc]={old=q.name,before=c4,expires=os.clock()+120} end
end
if i5 and l3[q.npc] then l3[q.npc].expires=os.clock()+120 end
Ba=os.clock()+1
if S1~=Da then
s0("Đọc thoại • "..q.npc)
Da,K8,j5=S1,os.clock()+0.2,0
continue
end
if not i2 then s0("Chờ nút • "..q.npc);continue end
if j5>=3 then
s0("Thử lại thoại • "..q.npc)
if os.clock()<K8+2 then continue end
j5=0
end
if os.clock()>=K8 then
local ok,rd,X3=pcall(ig,V1,i2,k2,j5,q.npc,S1)
if ok and rd then
j5+=1
s0("Click "..j5.." • "..q.npc)
elseif not ok then
s0("Lỗi click • "..q.npc)
warn("BeeField NPC click",rd)
j5+=1
else
s0(X3.." • "..q.npc)
end
K8=os.clock()+1.5
end
elseif not C0 or not C0.Parent or (r.Position-C0.Position).Magnitude>=8 then
return
elseif os.clock()>Ba then
Da=nil
local G0=C8()
if e4>0 then
if not i5 and not G0[q.name] then return end
if i5 then
local j2=l3[q.npc]
if not G0[q.name] and j2 then j2.removed=true end
for c0,Ea in pairs(G0) do
if Ea.npc==q.npc and b7(Ea) and ((not c4[c0] and not G0[q.name]) or
(c0==q.name and j2 and j2.removed and not Ea.ready)) then
s0("Đã nhận • "..q.npc)
return
end
end
if Ca then
s0("Chờ quest mới • "..q.npc)
continue
end
if not G0[q.name] then
s0("Nhận tiếp • "..q.npc)
end
end
if G0[q.name] or not i5 then
s0("Chưa thấy thoại • "..q.npc)
if e4>=2 or qd or not G0[q.name] or not G0[q.name].ready then continue end
if not s1 or not L1.Visible or not s1.Text:lower():find("talk") then continue end
qd=true;e4=0
end
end
if not L1 or not L1.Visible then s0("Chờ nút E • "..q.npc);continue end
local D0=s1 and s1.Text:lower() or ""
if not D0:find(q.npc:lower(),1,true) and L1.GetDescendants then
for _,v in ipairs(L1:GetDescendants()) do
if v:IsA("TextLabel") or v:IsA("TextButton") then
local E0=v.ContentText:lower()
if v.Visible and E0:find(q.npc:lower(),1,true) then D0=E0;break end
end
end
end
if not D0:find(q.npc:lower(),1,true) then s0("Chưa đúng E • "..q.npc);continue end
if not D0:find("talk") or D0:find("buy") or D0:find("cost") then return end
if e4>=2 then s0("Chờ quest mới • "..q.npc);continue end
if e4==0 then
if not G0[q.name] or not G0[q.name].ready then return end
if i5 then l3[q.npc]={old=q.name,before=c4,expires=os.clock()+120} end
end
Ca=e4>0 and i5
s0((Ca and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
C2=true;h5=nil
K5();e4+=1;Ba=os.clock()+2
end
end
end
local j7={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=p1
local k5=a0.retryQuest
if k5 then
if not N0(k5) or not E3[k5.name] or not E3[k5.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(l1[k5.npc] or 0) then
n0(r1,"Thử lại • "..k5.npc)
task.wait(0.15)
return true
else
a0.retryQuest=nil
q=q or k5
end
end
if not q or not N0(q) then return false end
p1=nil;a0.talking=true;a0.dialogQuest=q.name
local ok,Z2=pcall(pd,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and Y0[q.name]
and r.Parent and m0.Character==r.Parent and h.Health>0 do
local j0=r2()
local O1=j0 and j0:FindFirstChild("NPC")
if not O1 or not O1:IsA("GuiObject") or not O1.Visible then break end
n0(r1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,Z2=pcall(pd,q,h,r)
end
local Fa=false
local kg,k7=pcall(C8)
if kg then
local j2=l3[q.npc]
Fa=(not k7[q.name] and (next(k7)~=nil or (j2 and j2.removed))) or
(j2 and j2.removed and k7[q.name] and not k7[q.name].ready)
end
if Fa and xa[q.npc] and N0(q) and m0.Character==r.Parent and h.Health>0 then
local L3=os.clock()+45
local function lg()
return not N0(q) or not r.Parent or m0.Character~=r.Parent or h.Health<=0 or os.clock()>L3
end
local mg,n2=pcall(md,q,h,r,lg,true)
if not mg or not n2 then r1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if Fa then
j7[q.name]=nil
l1[q.npc]=nil
dd(k7)
pcall(U3)
elseif N0(q) then
j7[q.name]=(j7[q.name] or 0)+1
if j7[q.name]>=3 then
j7[q.name]=nil
l1[q.npc]=os.clock()+30
n0(r1,"Chưa trả được • "..q.npc)
else
l1[q.npc]=os.clock()+4
a0.retryQuest=q
n0(r1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",Z2) end
return true
end
wa=function(G0)
if a0.talking then return true end
local j0=r2()
for c0,q in pairs(G0) do
if not Y0[c0] or not q.ready or not q.npc then continue end
local V1,_,_,o3=I8(j0,q.npc)
if not V1 or not o3 then continue end
local O0=m0.Character
local h=O0 and O0:FindFirstChildOfClass("Humanoid")
local r=O0 and O0:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
y1+=1
z0.stopPatrol()
p1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,Q3=f3(l0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then w8() end
if not on then a0.questPetals=nil;a0.questField=nil;p1=nil;w0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) f7=nil;Q3(on) end
task.spawn(function()
local P2=a0.formatAmount
local function sd(D0)
local n8,og=D0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local E0=tonumber(n8)
if E0 then return E0*(({k=1e3,m=1e6,b=1e9,t=1e12})[og] or 1) end
end
local I3,a6={},0
local l7,m7,C4=nil,{},{}
local function Ga()
for _,v in ipairs(C4) do v:Disconnect() end
table.clear(C4);m7={};table.clear(I3);l7=nil
end
P1.Destroying:Connect(Ga)
local function td(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then m7[v]=true end
end
local function qg(j0,b0)
if not j0 then if l7 or I3[1] or I3[2] then Ga() end;return end
if not j0.Enabled then return end
if j0~=l7 then
Ga()
l7=j0;a6=0
C4[1]=j0.DescendantAdded:Connect(td)
C4[2]=j0.DescendantRemoving:Connect(function(v) m7[v]=nil end)
for _,v in ipairs(j0:GetDescendants()) do td(v) end
end
if (not I3[1] or not I3[2]) and b0>=a6 then
a6=b0+1
local ud=j0.AbsoluteSize.X/2
for v in pairs(m7) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-ud)>370 then continue end
if sd(v.ContentText) then
local z1=d0.X+v.AbsoluteSize.X/2<ud and 2 or 1
I3[z1]=v
end
end
end
local function X5(i)
local v=I3[i]
if not v or not v:IsDescendantOf(j0) then I3[i]=nil;if not C4[1] then l7=nil end;return nil end
local v0=v
while v0 and v0~=j0 do
if v0:IsA("GuiObject") and not v0.Visible then return 0 end
v0=v0.Parent
end
return sd(v.ContentText) or 0
end
if I3[1] and I3[2] and C4[1] then
for _,c in ipairs(C4) do c:Disconnect() end
table.clear(C4)
m7={}
end
return X5(1),X5(2)
end
local at=os.clock()
local c6,d6
local vd,wd,Ha,Ia=0,0,0,0
local xd
while a0.scriptEnabled do
local b0=os.clock()
local yd=a0.autoFarm and not X2 and not a0.usingStation
local F1=yd and not g2 and not a0.talking and a0.field()
local O0=F1 and m0.Character
local j0=O0 and O0:FindFirstChild("HumanoidRootPart")
local K0=j0 and O0:FindFirstChildOfClass("Humanoid")
local f0=K0 and K0.Health>0 and b2(j0.Position,d1[F1]) and F1
if f0 and f0==xd then
local W5=b0-at
if c6 then vd+=c6*W5; Ha+=W5 end
if d6 then wd+=d6*W5; Ia+=W5 end
end
xd=f0
at=b0
if a0.updateStats then a0.updateStats() end
c6,d6=qg(r2(),b0)
if c6 then a0.peakPollen=math.max(a0.peakPollen or 0,c6) end
if d6 then a0.peakHoney=math.max(a0.peakHoney or 0,d6) end
if not a0.minimized and a0.activeTab=="farm" then
local n7
if yd and a0.autoQuest then
if a0.talking then n7=a0.dialogQuest
elseif not g2 and a0.questField and not p1 then n7=a0.plannedQuest end
end
n0(K4,N1[1] or "Chưa chọn")
n0(Uf,f0 or "Không farm")
n0(S0,n7 and Y0[n7] and n7 or "Không làm")
n0(Y5,'P/s '..P2(c6)..'  <font color="#FFD053">H/s '..P2(d6)..'</font>')
n0(a7[1],P2(Ha>0 and vd/Ha))
n0(a7[2],P2(Ia>0 and wd/Ia))
n0(a7[3],P2(a0.peakPollen));n0(a7[4],P2(a0.peakHoney))
end
task.wait(a0.eco==3 and 0.75 or a0.eco==2 and 0.5 or 0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(Y0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,Z2=pcall(U3)
if not ok then
a0.questField=nil;p1=nil;r1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",Z2) end
end
end
task.wait(1)
end
end)
end
Rf()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (X2 and 0.15 or 0.05) or (h0.standalone and (h0.red or h0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or h0.autoBooster or h0.autoDispenser then
local O0=m0.Character
local h=O0 and O0:FindFirstChildOfClass("Humanoid")
local r=O0 and O0:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if h0.standalone and (h0.red or h0.mobs) and not X2 then
local c=m0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not x2:GetFocusedTextBox() then
local _,f=p5(r)
if not z0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local O0 = m0.Character
if not O0 then continue end
local u0 = O0:FindFirstChild("HumanoidRootPart")
local K0 = O0:FindFirstChild("Humanoid")
if not u0 or not K0 or K0.Health <= 0 then continue end
if a0.talking then continue end
if not da then
da = true
gc(K0, u0)
end
if g2 then
if X2 then continue end
X2 = true
local rg=d1[a0.field()]
local K2=y1
task.spawn(function()
local ok, Z2 = pcall(function()
local c2 = m0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local J3 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not J3 or J3.Health <= 0 then return end
local V7,o4,sg=a0.bagTrip(h2,J3,rg)
local function zd()
return K2~=y1 or not a0.autoFarm or not a0.scriptEnabled or m0.Character~=c2 or not h2.Parent or J3.Health<=0
end
if not o4(zd) then return end
local J2 = m0:FindFirstChild("SpawnPos")
if not J2 or (J2.Value.Position - D6).Magnitude < 1 then
gc(J3, h2)
J2 = m0:FindFirstChild("SpawnPos")
if not J2 or (J2.Value.Position - D6).Magnitude < 1 then
n0(y0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local H0 = J2.Value.Position
local function f6()
return zd() or V7() or (not g2 and not h0.balloon)
end
if f6() then return end
local function tg()
local c = m0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - H0).Magnitude <= 50 then return {} end
local Ad = gb(h) or (#N1 > 0 and a0.field() or nil)
return Ad and We(Ad, h.Position) or {}
end
a0.airTravel(J3,h2,H0,"Hive",f6)
if f6() then return end
if not F9(J3,h2,tg(),H0,"🍯 Full → về hive",f6) then return end
if f6() or (h2.Position-H0).Magnitude>8 then return end
sg()
J3:MoveTo(h2.Position)
local ug=8
local vg  = 8
local wg = 6
local xg     = 3
local Bd = H4.Value
local L8 = 0
local Cd  = vg
local Ja    = 0
n0(y0,"Đang nộp phấn...")
task.wait(0.25)
if f6() then return end
if Y9()~="running" then K5() end
local o7,T0
local Dd=os.clock()
while task.wait(0.25) do
if K2~=y1 or not a0.scriptEnabled or not a0.autoFarm or m0.Character~=c2
or not h2.Parent or J3.Health<=0 then return end
if (h2.Position-H0).Magnitude>ug+2 then
o7=nil
J3:MoveTo(H0)
n0(y0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local d5=H4.Value
local W2
if h0.balloon then W2=Ec(H0) end
local n2
n2,o7=Kf(d5,h0.balloon,W2,b0,o7)
if n2 then
g2=false
n0(y0,"Đã nộp xong • Quay lại ruộng")
break
end
local m1=d5<Bd or (W2 and T0 and W2<T0)
Bd,T0=d5,W2
if m1 then
L8=0; Ja=0; Cd=wg
else
L8+=0.25
end
local o0="Phấn "..math.floor(d5)
if h0.balloon then
o0..="  •  Balloon "..(W2 and tostring(W2) or "chưa đọc được")
if o7 then o0..="  •  Xác nhận hết" end
end
n0(y0,o0)
if not o7 and L8>=Cd and b0-Dd>=8 then
local i2=Y9()
if i2=="start" or (d5>0 and i2==nil and Ja<xg) then
K5(); Dd=b0; Ja+=1; L8=0
elseif i2~="running" then
n0(y0,o0.."  •  Kiểm tra nút E")
end
end
end
end)
if not ok then
warn("❌ Lỗi khi nộp phấn:", Z2)
end
X2 = false
end)
continue
end
if X2 then continue end
if a0.turnQuest(K0,u0) then continue end
if a0.visitStation(K0,u0) then continue end
if not a0.field() then
n0(y0,"Chưa chọn field nào")
K0:MoveTo(u0.Position)
continue
end
if a0.field() ~= jc then
jc = a0.field();Y7=true;a0.middleRoot=nil
z0.reset()
table.clear(z5)
table.clear(M4)
end
local J0, i1 = fc()
if not b2(u0.Position,i1) then J0=nil end
if J0 then a0.middleRoot=nil end
if J0 and a0.checkSpawn(K0,u0,J0) then continue end
if not J0 then
local b3, Ka = fc()
if not b3 then
n0(y0,"Không tìm thấy field")
continue
end
if b2(u0.Position, Ka) then continue end
local E6   = Ka.pos
local U2 = function() return not a0.autoFarm or g2 or a0.field()~=b3 end
if b3~="Pepper Patch" or a0.middleRoot~=u0 or a0.middleTrip~=y1 then
a0.airTravel(K0,u0,E6,b3,U2)
end
if U2() or not u0.Parent or K0.Health<=0 then continue end
if b2(u0.Position,Ka) then z0.reset();continue end
if a0.route35(K0,u0,b3,E6,U2) or U2() then continue end
if (b3=="Pepper Patch" or b3=="Coconut Field") and (u0.Position.Y<66 or u0.Position.Z<423 or a0.middleRoot==u0) then task.wait(0.35);continue end
local V0      = nil
local La = gb(u0)
if La and La ~= b3 then
V0 = Ue(La, b3, u0.Position)
end
if not V0 then
V0 = Ve(b3, u0.Position)
end
F9(K0, u0, V0, E6,
"→ Đến field: " .. b3, U2,b3=="Stump Field")
continue
end
if z0.step(K0,u0,i1) then z0.stopPatrol(); continue end
lf(K0, u0, i1, J0)
if not a0.autoFarm or g2 or a0.field()~=J0 or not u0.Parent or K0.Health<=0 then z0.stopPatrol();continue end
local F1, c0, Ma = m8(u0, i1, nil)
if not F1 then
n0(y0,"[" .. J0 .. "] Đang di chuyển trong ruộng")
z0.patrol(K0,u0,i1)
continue
end
z0.stopPatrol()
local K2=y1
local Ed,Na,P4=os.clock()+0.05,0,0
local T0,F0,m1,Fd,Gd
local function U4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local N3=math.clamp(K0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local r0=Vector3.new(q.X+dx*N3,d0.Y,q.Z+dz*N3)
if not b2(r0,i1) or not z0.safe(d0,r0) then r0=q end
K0:MoveTo(r0)
Fd,Gd=q,b0
end
local function M8(t,n,a2)
F1,c0,Ma=t,n,a2
P4=os.clock()
Na=P4+0.1
T0,F0,m1=u0.Position,math.huge,P4
U4(T0,t.Position,P4)
n0(y0,"["..J0.."] "..n..(a2 and " ?" or ""))
end
M8(F1,c0,Ma)
while a0.scriptEnabled do
c3.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or y1~=K2 or g2
or a0.field()~=J0 or not u0.Parent or K0.Health<=0 or m0.Character~=O0 then break end
if a0.stationDue(u0) then break end
local b0=os.clock()
local d0=u0.Position
if not b2(d0,i1) then break end
local N8=not r4.allowed(F1,b0)
local s4,O8=false,false
if not N8 then
local q=F1.Position
local dx,dz=d0.X-T0.X,d0.Z-T0.Z
local I5=dx*dx+dz*dz
local u=1
if I5>0.0001 and I5<400 then
u=math.clamp(((q.X-T0.X)*dx+(q.Z-T0.Z)*dz)/I5,0,1)
end
local x,z=T0.X+u*dx-q.X,T0.Z+u*dz-q.Z
local y=T0.Y+u*(d0.Y-T0.Y)-q.Y
local E1=x*x+z*z
s4=E1+y*y<16 or (E1<2.25 and math.abs(y)<5)
O8=not b2(q,i1) or not z0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<F0-0.4 then F0,m1=d,b0 end
if not s4 and not O8 and b0-Gd>=0.14 and
((Fd-q).Magnitude>1.5 or b0-m1>=0.14) then U4(d0,q,b0) end
end
T0=d0
local Hd=b0-P4>Re or b0-m1>0.38
local P8=N8 or s4 or O8 or Hd
if N8 or s4 then
if s4 then r4.mark(F1,true) end
z0.tokenTurn()
end
if Hd and not (N8 or s4 or O8) then r4.mark(F1,false) end
local p7
if P8 or b0>=Ed then
Ed=b0+0.05
if z0.step(K0,u0,i1,P8 and F1 or nil) then break end
p7=z0.preferred
end
if not P8 and p7 and p7[1]~=F1 then
M8(p7[1],p7[2],true)
elseif P8 then
local t,n,p=m8(u0,i1,F1)
if not t then
n0(y0,"["..J0.."] Đang di chuyển trong ruộng")
z0.patrol(K0,u0,i1)
break
end
M8(t,n,p)
elseif not Ma and b0>=Na then
Na=b0+0.1
local t,n,p=m8(u0,i1,F1)
if t and p then M8(t,n,p) end
end
end
end
end)
i4.MouseButton1Click:Connect(w8)
a0.connect(x2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or x2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then w8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local S1=a0.statsPage
local u=UDim2.fromOffset
local Q8=Color3.fromRGB(255,208,83)
local R8=Color3.fromRGB(110,215,137)
local yg=Color3.fromRGB(255,93,69)
local function s1(x,y,w,h,c)
local b=Instance.new("Frame",S1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function u3(x,y,w,t,c,zg)
local b=B7(S1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=zg and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local D4={}
for i,x in ipairs({9,254}) do
local A0=s1(x,7,237,62)
I0(A0,6)
a0.shade(A0,4,7,70)
a0.rim(A0,0.7)
local e1=u3(x+8,29,32,i==1 and "🍯" or "🕒",e0[2])
e1.TextSize=23
for j,o0 in ipairs(i==1 and {"Honey 60 phút","Trung bình / giờ","Balloon trung bình"} or {"Honey hiện có","Honey cả phiên","Thời gian chạy"}) do
local y=12+17*(j-1)
u3(x+42,y,110,o0)
D4[#D4+1]=u3(x+150,y,79,"—",(j==3 and e0[2] or Q8),true)
end
end
local S8,Oa={},{}
for i,y in ipairs({76,170}) do
local bg=s1(9,y,482,89,e0[1])
I0(bg,6)
u3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and Q8 or R8)
Oa[i]=u3(245,y+2,237,"",nil,true)
for k=0,2 do
local M0=s1(18,y+21+24*k,464,1,e0[5])
M0.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
u3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
S8[i]={}
end
local g6=1
function a0.resizePlots()
g6=1+(a0.eco or 0)
local A3=120/g6
for i=1,2 do
local x0=S8[i]
for j=#x0,A3+1,-1 do
x0[j].b:Destroy()
x0[j]=nil
end
for j=1,#x0 do
local w1=x0[j]
local x=math.floor((j-1)*464/A3)
w1.b.Position=u(18+x,145+(i-1)*94)
w1.w=math.floor(j*464/A3)-x
w1.h=nil
end
end
end
local function L7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local P2=a0.formatAmount
local T8={}
for i=1,120 do T8[i]={id=-1} end
local Z0=os.clock()
local a1,Id,Jd=Z0,0,Z0
local l5=z7:FindFirstChild("Honey")
local T0=l5 and l5.Value
local Pa,Kd,h1=0,0,0
local J1,Ld,U0,C1,Sa={},{},1,0,0
local function Ag(id)
local q7=0
for _,b in ipairs(T8) do
if b.id>=0 and b.id>id-120 then q7=math.max(q7,b.gain/b.time) end
end
n0(Oa[1],"Đỉnh  "..P2(q7).."/s")
n0(Oa[2],"100%")
local A3=120/g6
for j=1,A3 do
local J5,Md,Ta=0,0,0
for k=1,g6 do
local n=id-120+(j-1)*g6+k
local b=T8[n%120+1]
if n>=0 and b.id==n then
J5=math.max(J5,b.gain/b.time)
Md+=b.fill
Ta+=b.time
end
end
for i=1,2 do
local r=i==1 and (q7>0 and J5/q7 or 0) or (Ta>0 and Md/Ta or 0)
local w1=S8[i][j]
if not w1 then
local x=math.floor((j-1)*464/A3)
local w=math.floor(j*464/A3)-x
local B0=s1(18+x,145+(i-1)*94,w,0,R8)
B0.AnchorPoint=Vector2.new(0,1)
w1={b=B0,w=w}
S8[i][j]=w1
end
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if w1.h~=h then
w1.b.Size=u(w1.w,h)
w1.h=h
w1.b.BackgroundColor3=i==1 and (r>=0.7 and Q8 or R8) or (r>=0.85 and yg or r>=0.55 and Q8 or R8)
end
end
end
end
function a0.updateStats(t3)
local b0=os.clock()
local dt=b0-a1
if dt<1 and not t3 then return end
local U8=b0-Z0
local id=math.max(0,math.ceil(U8/30)-1)
if dt>=1 then
a1=b0
if not l5 or not l5.Parent then l5=z7:FindFirstChild("Honey") end
local E0=l5 and l5.Value
local r7=E0 and T0 and math.max(0,E0-T0) or 0
T0=E0
Pa+=r7
while C1>0 and b0-J1[U0]>=3600 do
Sa-=Ld[U0]
U0=U0%3601+1
C1-=1
end
if r7>0 then
local Nd=(U0+C1-1)%3601+1
J1[Nd]=b0;Ld[Nd]=r7
C1+=1;Sa+=r7
end
local b=T8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=r7
local Od=k6.Value
if Od>0 then b.fill+=math.clamp(H4.Value/Od,0,1)*dt end
if b0>=Jd then
Jd=b0+15
local d0=m0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-D6).Magnitude>1 then
local ok,v=pcall(Ec,d0.Value.Position)
if ok and v and v>0 then Kd+=v;h1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
n0(D4[4],P2(T0))
n0(D4[5],P2(T0 and Pa))
n0(D4[6],L7(U8))
if t3 or b0>=Id then
Id=b0+5*g6
n0(D4[1],P2(T0 and Sa))
n0(D4[2],P2(T0 and U8>0 and Pa*3600/U8 or nil))
n0(D4[3],P2(h1>0 and Kd/h1 or nil))
Ag(id)
end
end
end
f4="Settings"
local s7="bss_field_v3_"..tostring(m0.UserId)..".json"
local V8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function Ua(y9)
if V8 and not y9 then return false end
h0.hold=h0.hold or 0.18
if not writefile then return false end
local p0={version=3,themeName=a0.themeName,userId=m0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
autoSp=H7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=N1[1],discovered=table.clone(c1.extra),tokenPriority={},misc=table.clone(h0),panel=a0.farmPanel}
for _,t in ipairs(M3) do p0.tokenPriority[t.id]=t.priority end
local ok,Z2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(s7) then return end
local M1=X8:JSONEncode(p0)
writefile(s7,M1)
a0.savedData=X8:JSONDecode(M1)
end)
if not ok then warn(Z2) end
return ok
end
local function Bg()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local V0=isfile(s7) and s7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(V0) then
local M1=readfile(V0)
local Pd=X8:JSONDecode(M1)
if V0==s7 then a0.savedData=Pd end
return Pd
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=m0.UserId then return nil end
return p0
end
local function Cg(p0)
if not p0 then return false end
a0.applyTheme(p0.themeName)
local function Qd(x,l2,Dg)
return type(x)=="number" and math.clamp(x,1,Dg) or l2
end
a0.walkSpeed=Qd(p0.walkSpeed,a0.walkSpeed,h6.maxWalkSpeed)
a0.jumpPower=Qd(p0.jumpPower,a0.jumpPower,h6.maxJumpPower)
s5.Text=tostring(a0.walkSpeed); t5.Text=tostring(a0.jumpPower)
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
for k,Q3 in pairs(ui.set) do Q3(t7[k]==true or (k=="air" and t7.air==nil)) end
for k,s6 in pairs(ui.boxes) do s6(t7[k]) end
Ce(p0.autoSp==true)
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
table.clear(N1)
if d1[p0.selectedField] then table.insert(N1,p0.selectedField) end
for c0,b in pairs(E7) do b.BackgroundColor3=c0==N1[1] and F4 or z2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then c1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,t in ipairs(M3) do
if type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
i6[t.id]=t.priority or nil
end
end
c1.draw(true)
end
local z4=p0.panel~="field"
a0.farmPanel=z4 and "token" or "field"
m2.Visible=z4;u2.Visible=not z4
F2.BackgroundColor3=z4 and v7 or z2
G2.BackgroundColor3=z4 and z2 or w7
Y7=true
z0.reset()
return true
end
do
local u=UDim2.fromOffset
do
local g0="BeeFieldRenderMode61"
local v2=f1(G1,u(18,6),u(222,30),"Render + RAM  ▾")
v2.TextSize=13
local Q1=workspace:GetAttribute(g0)
local function C2(p3)
a0.eco=p3
if a0.resizePlots then a0.resizePlots() end
v2.Text="Render + RAM  ·  Mức "..p3.."  •  Đã khóa"
v2.Active=false
v2.AutoButtonColor=false
end
if Q1 then
C2(Q1)
else
local l0=Instance.new("Frame",G1)
a0.renderMenu=l0
l0.Position=u(10,38);l0.Size=u(476,222)
l0.ZIndex=55;l0.BorderSizePixel=0;l0.Active=true;l0.Visible=false
I0(l0);a0.shade(l0,7,1,78);a0.rim(l0,0.42)
local u6=x1(l0,14,6,450,25,"Chọn một mức • Chỉ khôi phục khi rời game rồi vào lại",true)
u6.ZIndex=56
local e2={}
local q1
local o4=f1(l0,u(246,176),u(216,34),"Áp dụng")
local l4=f1(l0,u(14,176),u(218,34),"Đóng")
o4.ZIndex=56;l4.ZIndex=56
local function Va(i)
q1=i
for j,b in ipairs(e2) do b.BackgroundColor3=j==i and e0[3] or e0[4] end
o4.Text=i and ("Xác nhận mức "..i) or "Chọn mức trước"
o4.BackgroundColor3=i and e0[3] or e0[5]
end
for i,t in ipairs({"1   •   Nhẹ     |     Giảm bóng, hậu kỳ và bộ nhớ Stats","2   •   Vừa     |     Giảm hạt, ánh sáng và cập nhật UI","3   •   Mạnh     |     Tối giản hiệu ứng, vẫn nhìn thấy game"}) do
local b=f1(l0,u(14,32+46*(i-1)),u(448,40),t)
b.ZIndex=56;b.TextSize=13
e2[i]=b
b.Activated:Connect(function() Va(i) end)
end
local function Eg(p3)
local Wa=game:GetService("Lighting")
local function Xa(v)
if v:IsA("PostEffect") then v.Enabled=false end
end
Wa.GlobalShadows=false
for _,v in ipairs(Wa:GetChildren()) do Xa(v) end
Wa.ChildAdded:Connect(Xa)
if p3>=2 then
local function Rd(v)
if v:IsA("ParticleEmitter") then
if p3==3 then v.Enabled=false;v:Clear()
elseif v.Rate>8 then v.Rate=8 end
elseif v:IsA("Light") then
v.Shadows=false
elseif v:IsA("PostEffect") then
Xa(v)
elseif p3==3 and (v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles")) then
v.Enabled=false
end
end
workspace.DescendantAdded:Connect(Rd)
task.spawn(function()
local n=0
local function v8(B1)
for _,v in ipairs(B1:GetChildren()) do
if v.Parent then
Rd(v)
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
v2.Activated:Connect(function()
if workspace:GetAttribute(g0) then return end
a0.themeMenu.Visible=false
Va(nil)
l0.Visible=not l0.Visible
end)
l4.Activated:Connect(function() l0.Visible=false end)
o4.Activated:Connect(function()
if not q1 or workspace:GetAttribute(g0) then return end
local p3=q1
local ok,n2=pcall(Eg,p3)
if not ok or not n2 then
u6.Text="Không áp dụng được mức "..p3..". Hãy chọn mức khác."
Va(nil)
return
end
workspace:SetAttribute(g0,p3)
C2(p3)
l0.Visible=false
end)
end
end
do
local E4={{"Thanh Lam",table.clone(e0)},
{"Tử Sắc",{Color3.fromRGB(16,12,27),Color3.fromRGB(242,236,255),Color3.fromRGB(96,60,145),Color3.fromRGB(37,28,56),Color3.fromRGB(73,55,97),Color3.fromRGB(188,176,209),Color3.fromRGB(25,19,39),Color3.fromRGB(198,154,255)}},
{"Huyết Đỏ",{Color3.fromRGB(18,13,20),Color3.fromRGB(255,239,238),Color3.fromRGB(140,45,54),Color3.fromRGB(48,27,36),Color3.fromRGB(87,48,59),Color3.fromRGB(205,176,182),Color3.fromRGB(33,19,27),Color3.fromRGB(255,129,117)}},
{"Hoàng Kim",{Color3.fromRGB(16,15,17),Color3.fromRGB(255,245,221),Color3.fromRGB(119,81,28),Color3.fromRGB(42,36,31),Color3.fromRGB(81,69,49),Color3.fromRGB(205,191,158),Color3.fromRGB(28,25,23),Color3.fromRGB(255,212,119)}},
{"Lục Ngọc",{Color3.fromRGB(7,20,19),Color3.fromRGB(230,255,244),Color3.fromRGB(22,96,71),Color3.fromRGB(19,45,40),Color3.fromRGB(39,80,71),Color3.fromRGB(159,190,175),Color3.fromRGB(13,33,31),Color3.fromRGB(105,239,165)}},
{"Băng Sương",{Color3.fromRGB(7,17,30),Color3.fromRGB(234,249,255),Color3.fromRGB(22,96,137),Color3.fromRGB(19,44,64),Color3.fromRGB(43,74,97),Color3.fromRGB(164,196,216),Color3.fromRGB(11,31,49),Color3.fromRGB(131,229,255)}}}
local Ya=f1(G1,u(254,6),u(224,30),"")
local l0=Instance.new("Frame",G1)
l0.Position=u(10,38)
l0.Size=u(476,222)
l0.ZIndex=50
l0.BorderSizePixel=0
l0.Active=true
l0.Visible=false
I0(l0)
a0.shade(l0,7,1,78);a0.rim(l0,0.42)
local T3={}
function a0.applyTheme(id)
if type(id)=="string" then
for i,t in ipairs(E4) do if t[1]==id then id=i;break end end
end
if type(id)~="number" or not E4[id] then id=1 end
l0.Visible=false
if a0.theme==id then return end
local p=E4[id][2]
if a0.theme or id~=1 then
local function n0(o,k)
local l2=o[k]
for i,v in ipairs(e0) do
if l2==v then o[k]=p[i];return end
end
end
for _,o in ipairs(P1:GetDescendants()) do
if o:IsA("GuiObject") then
n0(o,"BackgroundColor3")
if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then n0(o,"TextColor3") end
if o:IsA("TextBox") then n0(o,"PlaceholderColor3") end
if o:IsA("ScrollingFrame") then n0(o,"ScrollBarImageColor3") end
if o:IsA("ImageLabel") or o:IsA("ImageButton") then n0(o,"ImageColor3") end
elseif o:IsA("UIStroke") and o.Name~="PreviewRim" then n0(o,"Color") end
end
for i,v in ipairs(p) do e0[i]=v end
F4,z2,v7,w7=p[3],p[4],p[3],p[3]
for g,Q5 in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[Q5[1]],p[Q5[2]]) end
end
end
a0.theme=id
a0.themeName=E4[id][1]
Ya.Text="Màu giao diện  ·  "..E4[id][1].."  ▾"
Ya.TextSize=13
for i,b in ipairs(T3) do
b.Text=(i==id and "✓  " or "")..E4[i][1]
b.TextColor3=E4[i][2][8]
end
end
for i,n1 in ipairs(E4) do
local k=i-1
local b=f1(l0,u(10+k%2*232,12+math.floor(k/2)*68),u(224,60),"")
T3[i]=b
b.ZIndex=51
b.TextSize=15
local Y2=Instance.new("Frame",l0)
Y2.Size=b.Size
Y2.Position=b.Position
Y2.ZIndex=51
Y2.BackgroundColor3=Color3.new(1,1,1)
Y2.BorderSizePixel=0
I0(Y2)
local Sd=a0.rim(Y2,0.4)
Sd.Name="PreviewRim"
Sd.Color=n1[2][8]
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",Y2)
g.Color=ColorSequence.new(n1[2][1],n1[2][3])
g.Rotation=24
b.Activated:Connect(function() a0.applyTheme(i) end)
end
a0.themeMenu=l0
Ya.Activated:Connect(function()
if a0.renderMenu then a0.renderMenu.Visible=false end
l0.Visible=not l0.Visible
end)
a0.applyTheme(1)
end
x1(G1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,Fg=f3(G1,u(435,225),u(40,20),false,function(v) h0.standalone=v end)
ui.set.standalone=Fg
local Za=A7(G1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
h0.delay=math.clamp(tonumber(v) or h0.delay,0.12,1)
Za.Text=string.format("%.2f",h0.delay)
end
ui.boxes.delay(h0.delay)
Za.FocusLost:Connect(function() ui.boxes.delay(Za.Text) end)
x1(G1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,X6=f3(G1,u(435,77),u(40,20),true,function(on) h0.air=on end)
ui.set.air=X6
x1(G1,18,106,400,22,"Speed chỉ ngoài field")
local _,Gg=f3(G1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=Gg
local Td=f1(G1,u(18,140),u(222,38),"Lưu cấu hình")
Td.BackgroundColor3=F4
local Hg=f1(G1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local q3=x1(G1,18,192,466,25,"",true)
x1(G1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local Ud=x1(G1,18,245,465,21,"",true)
Ud.TextSize=11
local function Ig()
local p0=Bg()
if p0 and a0.autoFarm then w8() end
q3.Text=Cg(p0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function Vd()
local ok,X3=pcall(Ig)
V8=not ok
if not ok then
q3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(X3))
end
end
Td.Activated:Connect(function()
local Wd=Ua(true)
if Wd then V8=false end
q3.Text=Wd and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
Hg.Activated:Connect(Vd)
Vd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
local k1=game:GetService("Stats")
local s3
local function Jg()
local v5=k1:GetTotalMemoryUsageMb()
s3=s3 or v5
if a0.minimized or a0.activeTab~="setting" then return end
local ok,ab=pcall(function() return k1:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.LuaHeap) end)
local Kg=ok and ab and ab>0 and string.format("%.0f MB",ab) or "—"
n0(Ud,string.format("Roblox  %.0f MB (%+.0f)    •    Lua  %s    •    Instances  %d",v5,v5-s3,Kg,k1.InstanceCount))
end
while a0.scriptEnabled do
pcall(Jg)
task.wait(10)
if a0.scriptEnabled and not V8 and not Ua() then q3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(n6.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
n6.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
C7.MouseButton1Click:Connect(function()
Ua()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
P1:Destroy()
end)
i9.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(s5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,h6.maxWalkSpeed); s5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
j9.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(t5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,h6.maxJumpPower); t5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
do
local N0={}
function a0.refreshLocate()
local Xd={}
local function z3(B0,R0,D5)
if not B0 or not B0:IsA("BasePart") then return end
Xd[B0]=true
Ne(B0,R0,D5)
end
if N0.vic then
local D5=Color3.fromRGB(255,124,144)
local Yd=o5:FindFirstChild("WaitingThorn")
if Yd then z3(Yd,"Vicious Thorn",D5)
else
for _,m3 in ipairs(G4:GetChildren()) do
if m3:IsA("Model") and m3.Name:lower():find("vicious") then
z3(M7(m3),"Vicious · Lv "..(m3.Name:match("%d+") or "?"),D5)
end
end
end
end
if N0.windy then
z3(y7:FindFirstChild("Windy"),"Windy · Lv "..(Oe() or "?"),Color3.fromRGB(103,202,255))
end
if N0.stickers then
local n=0
for _,B0 in ipairs(j6:GetChildren()) do
if B0.Name=="HiddenStickerPart" then
n+=1
z3(B0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for B0 in pairs(a0.markers) do if not Xd[B0] then C5(B0) end end
end
local function bb(o1,g0)
local q3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
o1.Activated:Connect(function()
if a0.minimized then return end
local on=not N0[g0]
N0[g0]=on or nil
o1.Thumb.BackgroundColor3=on and e0[1] or e0[2]
n5:Create(o1.Thumb,q3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
n5:Create(o1,q3,{BackgroundColor3=on and e0[8] or e0[5]}):Play()
a0.refreshLocate()
end)
end
bb(ne,"vic")
bb(oe,"windy")
bb(pe,"stickers")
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
local ok,Z2=pcall(Z0)
cb()
if not ok then
if W8 then W8:Destroy() end
local d4="BeeField ["..f4.."] "..tostring(Z2)
warn(d4)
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
b.Text=d4
b.Activated:Connect(function() l0:Destroy() end)
l0.Name="BeeFieldError"
l0:SetAttribute("BeeFieldManaged",true)
l0.ResetOnSpawn=false
end
end
