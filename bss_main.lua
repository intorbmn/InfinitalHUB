local W3,pg,O8="Start"
local D3
local function Wa()
if D3 then D3:Destroy() D3=nil end
end
local function h5(m0,c0)
W3=c0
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
Wa()
if not P0 then error("Thiếu "..c0.." sau 90 giây",0) end
return P0
end
local function s7(m0,c0)
local a1=m0:FindFirstChild(c0)
if a1 then return a1 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function Y0()
local Xa    = game:GetService("Players")
local x2        = game:GetService("UserInputService")
local x4 = game:GetService("TweenService")
local Z2 = game:GetService("RunService")
local P8 = game:GetService("HttpService")
local B2
pcall(function() B2=game:GetService("VirtualInputManager") end)
local l0=Xa.LocalPlayer
W3="LocalPlayer"
if not l0 then
local E3=os.clock()+60
repeat
task.wait(0.1)
l0=Xa.LocalPlayer
until l0 or os.clock()>=E3
if not l0 then error("LocalPlayer unavailable",0) end
end
pg=h5(l0,"PlayerGui")
local Q8=pg:FindFirstChild("BeeFieldError")
if Q8 and Q8:GetAttribute("BeeFieldManaged")==true then Q8:Destroy() end
local Z5 = "HeadPlatform_" .. l0.UserId
local a6 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(11,15,26),Color3.fromRGB(230,237,243),Color3.fromRGB(25,89,138),Color3.fromRGB(26,35,50),Color3.fromRGB(46,58,82),Color3.fromRGB(154,164,178),Color3.fromRGB(17,24,39),Color3.fromRGB(123,186,255)}
local X3  = e0[3]
local q2 = e0[4]
local t7 = e0[3]
local u7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90, khoangcachpart = 5,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local Y3 = {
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
local b6, v7 = {}, {}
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
if F3 and #Y3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=Y1==true,emoji=""}
table.insert(Y3,t)
k1.byId[id]=t
if F3 then k1.extra[id]=t.name end
b6[id]=t.priority or nil
if not F3 then v7[id]=t.name end
if k1.draw then k1.draw(t,#Y3) end
return t
end
function k1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local R8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not R8 or not R8:IsA("Decal") then return end
local id=k1.texture(R8.Texture)
if not id or k1.byId[id] then return end
local A1=x:GetAttribute("TokenType")
if type(A1)~="string" or #A1>32 or A1=="" then A1=nil end
k1.insert(id,A1,false,true)
end
for _, t in ipairs(Y3) do
if t.priority then
b6[t.id] = true
end
v7[t.id] = t.emoji .. " " .. t.name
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
local S8 = h5(workspace,"Collectibles")
local Ya = h5(workspace,"Particles")
local w7 = s7(workspace,"NPCBees")
local c6 = s7(workspace,"HiddenStickers")
local i5 = s7(Ya,"WTs")
local y4 = s7(workspace,"Monsters")
local x7 = h5(l0,"CoreStats")
local z4 = h5(x7,"Pollen")
local d6 = h5(x7,"Capacity")
W3="UI"
do
local a3=workspace:FindFirstChild("FlowerZones")
if a3 then
for c0,p0 in pairs(b1) do
local r2=a3:FindFirstChild(c0)
if r2 and r2:IsA("BasePart") then
p0.zone=r2
p0.pos=r2.Position
end
end
end
end
local function Z1(d0, f0)
if not f0 then return false end
if f0.zone and f0.zone.Parent then
local r2=f0.zone
local p=r2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=r2.Size.X/2 and math.abs(p.Z)<=r2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-f0.pos.Y)>=15 then return false end
local Rd = math.abs(d0.X - f0.pos.X)
local Sd = math.abs(d0.Z - f0.pos.Z)
return Rd <= f0.sizeX / 2 and Sd <= f0.sizeZ / 2
end
local function j5(u0)
local d0 = u0.Position
for c0, p0 in pairs(b1) do
if Z1(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function Za(u0)
local n, _ = j5(u0)
return n
end
function a0.formatAmount(n)
if not n then return "—" end
for _,f6 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return f6=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,f6) end
n=n/1000
end
return "999+ Qi"
end
local function n0(o0,E0)
if o0.Text~=E0 then o0.Text=E0 end
end
local function T8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function G0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function b3(g1, d0, B1, Td, ab)
local A4 = Instance.new("Frame")
A4.Size = B1
A4.Position = d0
A4.BackgroundTransparency = 1
A4.Parent = g1
local l1 = Instance.new("Frame")
l1.Size = UDim2.new(1, 0, 1, 0)
l1.BackgroundColor3 = e0[5]
l1.BorderSizePixel = 0
l1.Parent = A4
G0(l1, 999)
local a2 = Instance.new("Frame")
a2.Size = UDim2.new(1, -4, 1, -4)
a2.BackgroundColor3 = e0[2]
a2.BorderSizePixel = 0
a2.AnchorPoint = Vector2.new(0, 0.5)
a2.Parent = l1
G0(a2, 999)
local U8 = Instance.new("UIAspectRatioConstraint", a2)
U8.AspectRatio = 1
U8.AspectType = Enum.AspectType.ScaleWithParentSize
U8.DominantAxis = Enum.DominantAxis.Height
local E0 = Td or false
local function Ud(on)
local Vd = l1.AbsoluteSize.X
local Wd  = l1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, Vd - Wd - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function V8(on, Xd)
E0 = on
local bb  = Ud(on)
local cb = on and e0[8] or e0[5]
a2.BackgroundColor3=on and e0[1] or e0[2]
if Xd then
local m3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
x4:Create(a2,  m3, {Position = bb}):Play()
x4:Create(l1, m3, {BackgroundColor3 = cb}):Play()
else
a2.Position = bb
l1.BackgroundColor3 = cb
end
if ab then ab(E0) end
end
local U0 = Instance.new("TextButton")
U0.Size = UDim2.new(1, 0, 1, 0)
U0.BackgroundTransparency = 1
U0.Text = ""
U0.Parent = A4
U0.MouseButton1Click:Connect(function()
V8(not E0, true)
end)
task.defer(function()
V8(E0, false)
end)
return A4, function(Yd) V8(Yd, true) end
end
local function W0(g1, d0, B1, H0)
local b = Instance.new("TextButton", g1)
b.Position, b.Size, b.Text = d0, B1, H0
T8(b); return b
end
local function g6(g1, d0, B1, ph)
local b = Instance.new("TextBox", g1)
b.Position, b.Size = d0, B1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
T8(b); return b
end
local function h6(g1, d0, B1, H0)
local l = Instance.new("TextLabel", g1)
l.Position, l.Size, l.Text = d0, B1, H0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
T8(l); return l
end
local function W8(g1, Zd)
local u=UDim2.fromOffset
local O1=Instance.new("Frame",g1)
O1.Size=u(218,76)
O1.BackgroundColor3=e0[7]
O1.BorderSizePixel=0
G0(O1,10)
local i6=e0[8]
local function o0(x,y,w,h,Q0,B1,n3)
local l=Instance.new("TextLabel",O1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=Q0;l.TextColor3=n3;l.TextSize=B1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
o0(13,6,130,28,Zd,15,i6)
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
local G1 = Instance.new("ScreenGui", pg)
O8=G1
G1.Name = "PlayerControlUI"; G1.ResetOnSpawn = false
do
local X8,k5={},{}
a0.markers=k5
function a0.connect(ae,be)
table.insert(X8,ae:Connect(be))
end
local function ce()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(X8) do c:Disconnect() end
table.clear(X8)
for _,B4 in pairs(k5) do
B4.ind:Destroy()
end
table.clear(k5)
end
G1.Destroying:Connect(ce)
G1:SetAttribute("BeeFieldManaged",true)
for _,j2 in ipairs(G1.Parent:GetChildren()) do
if j2~=G1 and j2.Name==G1.Name and j2:GetAttribute("BeeFieldManaged")==true then j2:Destroy() end
end
end
local G3 = Instance.new("Frame", G1)
G3.Size = UDim2.fromOffset(500,35)
G3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,de)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=de
a0.gradients[g]={a,b}
end
G3.BorderSizePixel=0
function a0.rim(f,ee)
local M0=Instance.new("UIStroke",f)
M0.Color=e0[8]
M0.Thickness=1
M0.Transparency=ee
return M0
end
function a0.trim(f,db)
a0.rim(f,0.55)
for _,C2 in ipairs({0,1}) do
for _,O2 in ipairs({6,17}) do
local l5=Instance.new("Frame",f)
l5.AnchorPoint=Vector2.new(C2,db)
l5.Position=UDim2.fromScale(C2,db)
l5.Size=UDim2.fromOffset(O2==6 and 2 or O2,O2==6 and O2 or 2)
l5.BackgroundColor3=e0[8]
l5.BorderSizePixel=0
l5.ZIndex=6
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
local y7 = W0(Q0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
y7.BackgroundColor3 = e0[1]; y7.Font = Enum.Font.GothamBold; y7.TextColor3=Color3.fromRGB(255,141,151)
local j6 = W0(Q0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
j6.BackgroundColor3 = e0[1]; j6.Font = Enum.Font.GothamBold; j6.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",G3)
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
local b2 = Instance.new("Frame", c3)
b2.Size=UDim2.fromScale(1,1);b2.BackgroundTransparency=1;b2.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,122,"Di chuyển"},{143,115,"Bệ dịch chuyển"}}) do
local A0=Instance.new("Frame",b2)
A0.Size=u(246,v[2]);A0.Position=u(12,v[1])
A0.BorderSizePixel=0;A0.BackgroundColor3=e0[7]
G0(A0,10);a0.rim(A0,0.76)
local Q0=h6(A0,u(12,6),u(214,23),v[3])
Q0.BackgroundTransparency=1;Q0.TextXAlignment=Enum.TextXAlignment.Left
Q0.TextColor3=e0[2];Q0.TextSize=14
end
end
local Z3 = Instance.new("Frame", b2)
Z3.Name = "BeeContainer"
Z3.Position=UDim2.fromOffset(270,12);Z3.Size=UDim2.fromOffset(218,246)
Z3.BackgroundTransparency = 1
local Y8 = Instance.new("UIListLayout", Z3)
Y8.Padding=UDim.new(0,9);Y8.HorizontalAlignment=Enum.HorizontalAlignment.Center
Y8.SortOrder = Enum.SortOrder.LayoutOrder
local m5  = g6(b2, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local Z8  = W0(b2, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local n5  = g6(b2, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local a9  = W0(b2, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local R0,o5,Z0,P1={},{},{},nil
local function H3(i0)
if Z0[i0]~=nil and R0.Parent and R0[i0]==Z0[i0] then
R0[i0]=o5[i0]
end
if i0=="JumpPower" and P1~=nil then
if R0.Parent and R0.UseJumpPower then R0.UseJumpPower=P1 end
P1=nil
end
Z0[i0],o5[i0]=nil,nil
end
function a0.releaseMovement()
H3("WalkSpeed")
H3("JumpPower")
end
local function eb(i0,P2,E0,C4)
if not P2 then H3(i0);return end
if i0=="JumpPower" then
if P1==nil then P1=R0.UseJumpPower end
if not R0.UseJumpPower then R0.UseJumpPower=true end
end
local b9=R0[i0]
if b9~=Z0[i0] then o5[i0]=b9;Z0[i0]=nil end
if C4 or b9<E0 then
R0[i0]=E0
Z0[i0]=R0[i0]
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
P2=m0~=nil and j5(m0)==nil
end
eb("WalkSpeed",P2,a0.walkSpeed,C4=="WalkSpeed")
eb("JumpPower",a0.jumpOn,a0.jumpPower,C4=="JumpPower")
end
local u=UDim2.fromOffset
local function J0(y,o0,r1,U0,i0)
local l=h6(b2,u(22,y),u(53,35),o0)
l.BackgroundTransparency=1;l.TextSize=13
r1.Position=u(77,y);r1.Size=u(70,35)
U0.Position=u(151,y);U0.Size=u(48,35)
local _,I3=b3(b2,u(205,y+7),u(40,20),true,function(on)
a0[i0]=on
a0.syncMovement()
end)
return I3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=J0(46,"Speed",m5,Z8,"speedOn")
a0.setJump=J0(88,"Jump",n5,a9,"jumpOn")
m5.Text=tostring(a0.walkSpeed)
n5.Text=tostring(a0.jumpPower)
end
h6(b2,UDim2.fromOffset(20,177),UDim2.fromOffset(86,30),"Độ cao").BackgroundTransparency=1
local l6=g6(b2,UDim2.fromOffset(109,177),UDim2.fromOffset(70,30),"1–50")
l6.Text=tostring(a0.khoangcachpart)
local gb=W0(b2,UDim2.fromOffset(185,177),UDim2.fromOffset(60,30),"Apply")
local hb=W0(b2,UDim2.fromOffset(24,215),UDim2.fromOffset(128,32),"Tạo / TP")
local z7=W0(b2,UDim2.fromOffset(159,215),UDim2.fromOffset(86,32),"Xóa bệ")
for _,b in ipairs({m5,n5,l6,Z8,a9,gb,hb,z7}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
z7.BackgroundColor3=e0[1];z7.TextColor3=Color3.fromRGB(255,141,151)
local _, m6,    fe     = W8(Z3, "Vicious Bee")
local _, c9,  ge   = W8(Z3, "Windy Bee")
local _, A7,   he = W8(Z3, "Sticker")
local Q2 = Instance.new("Frame", c3)
Q2.Size = UDim2.new(1,0,1,0); Q2.BackgroundTransparency = 1; Q2.Visible = false
local J3 = Instance.new("Frame", Q2)
J3.Position = UDim2.fromOffset(253,10); J3.Size = UDim2.fromOffset(115,40)
J3.BackgroundColor3 = e0[7]; J3.BorderSizePixel = 0
J3.BackgroundTransparency = 0.3; G0(J3)
local a4 = Instance.new("TextLabel", J3)
a4.Position = UDim2.fromOffset(5,0); a4.Size = UDim2.fromOffset(63,40)
a4.BackgroundTransparency = 1; a4.Text = "Auto Farm"
a4.TextColor3 = e0[2]; a4.Font = Enum.Font.GothamBold
a4.TextSize = 11; a4.TextXAlignment = Enum.TextXAlignment.Left
local s2 = Instance.new("TextLabel", J3)
s2.Position = UDim2.fromOffset(69,7); s2.Size = UDim2.fromOffset(41,26)
s2.Text = "False"; s2.TextColor3 = e0[2]
s2.Font = Enum.Font.GothamBold; s2.TextSize = 11
s2.BackgroundColor3 = e0[1]; s2.BorderSizePixel = 0
G0(s2)
local b4 = W0(Q2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
b4.BackgroundColor3 = e0[4]
local y0 = Instance.new("TextLabel", Q2)
y0.Position = UDim2.new(0,253,0,100); y0.Size = UDim2.new(0.514,-20,0,25)
y0.BackgroundColor3 = e0[7]; y0.Text = "Mục tiêu: --"
y0.TextColor3 = e0[2]; y0.Font = Enum.Font.Gotham; y0.TextSize = 12
G0(y0)
local n6 = Instance.new("Frame", Q2)
n6.Size = UDim2.new(0.486,0,1,0); n6.BackgroundTransparency = 1
local o6 = Instance.new("Frame", n6)
o6.Size = UDim2.new(1,0,0,30); o6.Position = UDim2.new(0,10,0,10)
o6.BackgroundTransparency = 1
local D2 = Instance.new("TextButton", o6)
D2.Size = UDim2.new(0.5,-5,1,0); D2.Position = UDim2.new(0,0,0,0)
D2.BackgroundColor3 = t7; D2.BorderSizePixel = 0
D2.Text = "Token"; D2.Font = Enum.Font.GothamBold
D2.TextSize = 13; D2.TextColor3 = e0[2]
G0(D2, 6)
local E2 = Instance.new("TextButton", o6)
E2.Size = UDim2.new(0.5,-5,1,0); E2.Position = UDim2.new(0.5,5,0,0)
E2.BackgroundColor3 = q2; E2.BorderSizePixel = 0
E2.Text = "Field"; E2.Font = Enum.Font.GothamBold
E2.TextSize = 13; E2.TextColor3 = e0[2]
G0(E2, 6)
local t2 = Instance.new("ScrollingFrame", n6)
t2.Size = UDim2.new(1,-20,0,210); t2.Position = UDim2.new(0,10,0,50)
t2.BackgroundColor3 = e0[1]; t2.BorderSizePixel = 0
t2.ScrollBarThickness = 6; t2.CanvasSize = UDim2.new(0,0,0,0)
G0(t2)
local p5 = Instance.new("UIGridLayout", t2)
p5.CellSize = UDim2.new(0,210,0,26)
p5.CellPadding = UDim2.new(0,4,0,4)
p5.HorizontalAlignment = Enum.HorizontalAlignment.Left
p5.SortOrder = Enum.SortOrder.LayoutOrder
local ib = Instance.new("UIPadding", t2)
ib.PaddingLeft = UDim.new(0,5); ib.PaddingTop = UDim.new(0,4)
local u2 = Instance.new("ScrollingFrame", n6)
u2.Size = UDim2.new(1,-20,0,210); u2.Position = UDim2.new(0,10,0,50)
u2.BackgroundColor3 = e0[1]; u2.BorderSizePixel = 0
u2.ScrollBarThickness = 6; u2.CanvasSize = UDim2.new(0,0,0,0)
u2.Visible = false
G0(u2)
local q5 = Instance.new("UIGridLayout", u2)
q5.CellSize = UDim2.new(0,210,0,32)
q5.CellPadding = UDim2.new(0,4,0,4)
q5.HorizontalAlignment = Enum.HorizontalAlignment.Left
q5.SortOrder = Enum.SortOrder.LayoutOrder
local jb = Instance.new("UIPadding", u2)
jb.PaddingLeft = UDim.new(0,5); jb.PaddingTop = UDim.new(0,4)
function k1.draw(t,i)
local U0 = Instance.new("TextButton", t2)
U0.BackgroundColor3 = t.priority and X3 or q2
U0.BorderSizePixel = 0
U0.Text = t.name
U0.Font = Enum.Font.Gotham
U0.TextSize = 11
U0.TextColor3 = e0[2]
U0.TextXAlignment = Enum.TextXAlignment.Left
U0.LayoutOrder = i
G0(U0, 4)
local kb = Instance.new("UIPadding", U0)
kb.PaddingLeft = UDim.new(0,29)
kb.PaddingRight = UDim.new(0,4)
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
b6[t.id] = t.priority or nil
U0.BackgroundColor3 = t.priority and X3 or q2
end)
end
for i,t in ipairs(Y3) do k1.byId[t.id]=t;k1.draw(t,i) end
do
local c=S8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(k1.observe,x.Parent)
elseif x.Name=="C" then task.defer(k1.observe,x) end
end)
G1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(S8:GetChildren()) do k1.observe(x) end
end
p5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
t2.CanvasSize = UDim2.new(0,0,0, p5.AbsoluteContentSize.Y + 10)
end)
local ie = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local B7 = {}
local function je(c0)
for _, n in ipairs(N1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(ie) do
local fb = Instance.new("TextButton", u2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = q2
fb.LayoutOrder = i
G0(fb, 4)
local ke = Instance.new("UIPadding", fb)
ke.PaddingLeft = UDim.new(0,33)
B7[n] = fb
fb.MouseButton1Click:Connect(function()
if je(n) then
table.clear(N1)
fb.BackgroundColor3 = q2
else
table.clear(N1)
table.insert(N1, n)
for c0, U0 in pairs(B7) do
U0.BackgroundColor3 = c0 == n and u7 or q2
end
end
end)
end
do
local le={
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
local lb={}
local a3=workspace:FindFirstChild("FlowerZones")
for c0,U0 in pairs(B7) do
local c1=Instance.new("ImageLabel")
c1.Name="FieldIcon"
c1.BackgroundTransparency=1
c1.AnchorPoint=Vector2.new(0,0.5)
c1.Position=UDim2.new(0,-29,0.5,0)
c1.Size=UDim2.fromOffset(24,24)
c1.ScaleType=Enum.ScaleType.Fit
c1.Active=false
c1.Image=le[c0] or ""
c1.Parent=U0
lb[c0]=c1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function mb(K3,c1)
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
local me=game:GetService("ReplicatedStorage")
local nb={}
for _,m0 in ipairs({me,l0.PlayerGui}) do
local a1=m0:FindFirstChild("FieldIcons",true)
if a1 then table.insert(nb,a1) end
end
for c0,c1 in pairs(lb) do
if mb(a3 and a3:FindFirstChild(c0),c1) then continue end
for _,a1 in ipairs(nb) do
if a1 and mb(a1:FindFirstChild(c0),c1) then break end
end
end
end)
end
q5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
u2.CanvasSize = UDim2.new(0,0,0, q5.AbsoluteContentSize.Y + 10)
end)
D2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
t2.Visible = true; u2.Visible = false
D2.BackgroundColor3 = t7
E2.BackgroundColor3 = q2
end)
E2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
t2.Visible = false; u2.Visible = true
D2.BackgroundColor3 = q2
E2.BackgroundColor3 = u7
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
local function C1(g1,x,y,w,h,o3,i6)
local l=h6(g1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),o3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=i6 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=i6 and 12 or 13
l.TextColor3=i6 and e0[8] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function J0(x,y,i0,c0)
local A0=Instance.new("Frame",G2)
A0.Position=u(x,y); A0.Size=u(230,36); A0.BorderSizePixel=0
A0.BackgroundTransparency=1;A0.BackgroundColor3=q2; G0(A0,7)
C1(A0,10,0,i0=="petal" and 88 or 165,36,c0)
if i0=="petal" then
local r5=W0(A0,u(100,6),u(68,24),"config")
r5.TextSize=12
G0(r5,5)
ui.petalConfig=r5
end
if i0 then
local _,I3=b3(A0,u(178,8),u(40,20),false,function(v) g0[i0]=v end)
ui.set[i0]=I3
end
end
J0(12,7,"petal","Nhặt Petal")
C1(G2,36,42,152,20,"↳ Đào cây Petal")
local _,ne=b3(G2,u(193,44),u(34,17),false,function(v) g0.digBloom=v end)
ui.set.digBloom=ne
J0(12,70,"precise","Precise Bee")
C1(G2,36,99,148,20,"↳ Chỉ ô cuối")
local _,oe=b3(G2,u(193,101),u(34,17),false,function(v) g0.preciseLast=v end)
ui.set.preciseLast=oe
J0(12,118,"bubble","Chạm Bubble")
J0(256,7,"mobs","Giữ khoảng cách quái")
J0(256,49,"red","Né vùng đỏ")
J0(256,91,nil,"")
J0(12,160,nil,"Auto Sprinkler")
local function ob(i0,x,y,c0,lo,hi)
C1(G2,x+10,y,155,36,c0)
local r1=g6(G2,u(x+160,y+4),u(60,28),"")
r1.BackgroundColor3=e0[4]
local function p6(E0)
local n=tonumber(E0)
if n and n==n then g0[i0]=math.clamp(n,lo,hi) end
r1.Text=tostring(g0[i0])
end
ui.boxes[i0]=p6
p6(g0[i0])
r1.FocusLost:Connect(function() p6(r1.Text) end)
end
ob("gap",256,91,"Cách quái (stud)",6,36)
ob("radius",256,133,"Tầm nhặt (stud)",12,150)
J0(256,172,"balloon","Nộp cả Balloon")
ui.live=C1(G2,16,229,264,17,"Chờ Auto Farm",true)
local C7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local pe,qe,q6=c:ToHSV()
local c4=pe*360
if q6<=0.22 then return 11 end
if qe<0.16 then return q6>=0.72 and 1 or 10 end
if c4<15 or c4>=345 then return 2 end
if c4<43 then return 3 end
if c4<72 then return 4 end
if c4<158 then return 5 end
if c4<195 then return 6 end
if c4<253 then return 7 end
if c4<292 then return 8 end
return 9
end
local k0=Instance.new("Frame",G2)
k0.Size=UDim2.fromScale(1,1)
k0.BackgroundColor3=e0[1]
k0.BorderSizePixel=0
k0.Active=true
k0.ZIndex=30
k0.Visible=false
local d9={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local L3={}
local P1=W0(k0,u(16,12),u(320,32),"")
local f3=W0(k0,u(346,12),u(136,32),"Xong")
local r6=C1(k0,16,184,468,28,"")
local s5=C1(k0,16,219,468,32,"",true)
s5.TextWrapped=true
P1.ZIndex=31;f3.ZIndex=31;r6.ZIndex=31;s5.ZIndex=31
local t5=W0(k0,u(0,46),UDim2.new(1,0,1,-46),"")
t5.BackgroundTransparency=1
t5.AutoButtonColor=false
t5.ZIndex=32
t5.Visible=false
local p3=Instance.new("Frame",k0)
p3.Position=u(16,47)
p3.Size=u(320,110)
p3.BackgroundColor3=e0[4]
p3.BorderSizePixel=0
p3.ZIndex=33
p3.Visible=false
G0(p3,6)
local y2={}
local function s6(v2)
p3.Visible=v2
t5.Visible=v2
P1.Text="Chế độ: "..d9[g0.petalMode]..(v2 and "  ▲" or "  ▼")
for i,J0 in ipairs(y2) do
local D4=i==g0.petalMode
J0.Text=(D4 and "   ✓   " or "         ")..d9[i]
J0.BackgroundColor3=D4 and X3 or q2
end
end
local function M3()
local X0={}
for i,b in ipairs(L3) do
local on=g0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..C7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(X0,C7[i][1]) end
end
s6(false)
r6.Text=g0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or g0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
s5.Text=#X0>0 and table.concat(X0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(p0)
g0.petalMode=(p0.petalMode==2 or p0.petalMode==3) and p0.petalMode or 1
g0.petalColors={}
if type(p0.petalColors)=="table" then
for i=1,#C7 do
local i0=tostring(i)
if p0.petalColors[i0]==true then g0.petalColors[i0]=true end
end
end
M3()
end
for i,c in ipairs(C7) do
local b=W0(k0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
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
for i,o0 in ipairs(d9) do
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
P1.Activated:Connect(function() s6(not p3.Visible) end)
t5.Activated:Connect(function() s6(false) end)
ui.petalConfig.Activated:Connect(function() s6(false);k0.Visible=true end)
f3.Activated:Connect(function() s6(false);k0.Visible=false end)
ui.setPetalFilter({})
end
local D7 = false
local E4             = {}
local u5         = {}
local F4        = {}
local re   = 3
local se = 8
local _, te = b3(
G2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(q6)
D7 = q6
if q6 then
table.clear(u5)
table.clear(F4)
end
end
)
do
local ue = "Petal Wand"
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
local function r0(E0)
a0.digStatus = E0
end
local t6, H3
local function u6()
local up = H3
if not up then return true end
local ok = pcall(up)
if ok then H3 = nil end
return ok
end
local function j0()
local j2 = t6
t6 = nil
if j2 and j2 ~= coroutine.running() then pcall(task.cancel, j2) end
if not u6() then warn("Auto Dig: không nhả được input") end
if o0.Parent then r0("Tắt") end
end
local v6
local function q3(r2, ve)
local w2 = r2.CFrame:PointToObjectSpace(ve)
local E7 = r2.Size * 0.5
return math.abs(w2.X) <= E7.X and math.abs(w2.Z) <= E7.Z
and w2.Y >= -E7.Y - 3 and w2.Y <= E7.Y + 12
end
local function we(V0)
local m0 = V0:FindFirstChild("HumanoidRootPart")
local a3 = workspace:FindFirstChild("FlowerZones")
if not m0 or not a3 then r0("Chờ vùng hoa") return false end
local d0 = m0.Position
if v6 and v6.Parent == a3 and q3(v6, d0) then return true end
v6 = nil
for _, r2 in ipairs(a3:GetChildren()) do
if r2:IsA("BasePart") and q3(r2, d0) then
v6 = r2
return true
end
end
r0("Ngoài ruộng")
return false
end
local function pb()
if not u6() then error("Input release failed") end
if a0.usingStation then r0("Tạm dừng");return end
local V0 = l0.Character
local K0 = V0 and V0:FindFirstChildOfClass("Humanoid")
if not K0 or K0.Health <= 0 then r0("Chờ hồi sinh") return end
if not we(V0) then return end
if x2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or x2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
r0("Tạm dừng")
return
end
local H4 = V0:FindFirstChild(ue)
if not H4 then r0("Chờ gậy") return end
local qb = V0:FindFirstChildOfClass("Tool")
if qb and qb ~= H4 then r0("Tool khác") return end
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
if L0.Active or L0:IsA("GuiButton") or L0:IsDescendantOf(G1) then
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
if not u6() then error("Input release failed") end
end
local f9,rb=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or f9 or b0<rb then return end
f9=true
rb=b0+math.max(0.15,g0.delay)
task.spawn(function()
local ok=pcall(pb)
if not ok then u6() end
f9=false
if not a0.digEnabled and a0.scriptEnabled then r0("Tắt") end
end)
end
local function xe(P2)
a0.digEnabled=P2
j0()
if not P2 or not a0.scriptEnabled then return end
r0("Chuẩn bị")
t6 = task.defer(function()
task.wait(0.4)
while t6 == coroutine.running() and a0.scriptEnabled and G1.Parent do
local I4 = os.clock()
local ok = pcall(pb)
if not ok then
u6()
r0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, g0.delay - (os.clock() - I4)))
end
end
if t6 == coroutine.running() then j0() end
end)
end
r0("Tắt")
a0.stopDig = j0
G1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
j0()
end)
local _,ye=b3(N3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, xe)
ui.dig=ye
do
local u=UDim2.fromOffset
local Q1=Instance.new("Frame",F2)
Q1.Size=u(500,262)
Q1.Position=u(500,0)
Q1.BackgroundTransparency=1
local function w6(g1,x,y,w,Q0,to)
local b=W0(g1,u(x,y),u(w,24),Q0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
G0(b,5)
b.Activated:Connect(function()
x4:Create(F2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
w6(G2,286,234,198,"Booster & Dispenser  ›",500)
w6(Q1,14,234,92,"‹  Misc",0)
local sb={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function g9(g1,x,y,i0)
local _,I3=b3(g1,u(x,y),u(36,18),false,function(on)
g0[i0]=on
if not on and i0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[i0]=I3
end
local function d2(y,Q0,i0,d1,Z0,tb)
local A0=Instance.new("Frame",Q1)
A0.Size=u(468,36);A0.Position=u(14,y)
A0.BackgroundColor3=e0[7]
A0.BorderSizePixel=0;G0(A0,6);a0.rim(A0,0.76)
C1(A0,10,0,122,36,Q0,true)
local s5=C1(A0,138,0,184,36,"")
s5.TextSize=11
local r5=W0(A0,u(328,6),u(76,24),"config")
G0(r5,5)
g9(A0,420,9,i0)
local k0=Instance.new("Frame",Q1)
k0.Size=u(500,260);k0.BackgroundColor3=e0[1]
k0.Active=true;k0.BorderSizePixel=0;k0.Visible=false
C1(k0,15,7,310,26,Q0.."  /  Chọn máy",true)
local f3=W0(k0,u(395,7),u(88,26),"Xong")
G0(f3,4)
r5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=k0;k0.Visible=true
end)
f3.Activated:Connect(function() k0.Visible=false end)
for i=d1,Z0 do
local s=sb[i]
local x=(i-d1)<5 and 12 or 260
local h9=40+((i-d1)%5)*35
local k="auto:"..s[1]
C1(k0,x,h9,115,26,s[2]).TextSize=12
local F7=C1(k0,x+113,h9,81,26,"Chưa rõ")
F7.TextSize=11
g9(k0,x+194,h9+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=F7,booster=tb,master=i0}
end
if tb then
C1(k0,260,40,195,26,"Farm field được buff",true)
g9(k0,454,44,"followBoost")
local ub=C1(k0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
ub.TextWrapped=true;ub.TextSize=12
end
for j,o0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=W0(k0,u(14+(j-1)*126,222),u(118,28),o0)
G0(b,4)
b.Activated:Connect(function()
for i=d1,Z0 do ui.set[ui.stations[i].key](j==1) end
end)
end
k0.ZIndex=40
for _,x in ipairs(k0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,v5=0,0
for i=d1,Z0 do
local e=ui.stations[i]
if g0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then v5+=1 end
end
end
s5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,Z0-d1+1,v5)
end
end
local ze=d2(44,"Auto Booster","autoBooster",1,3,true)
local Ae=d2(86,"Auto Dispenser","autoDispenser",4,#sb,false)
function ui.stationCounts() ze();Ae() end
ui.stationCounts()
ui.once=W0(Q1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=X3;G0(ui.once,5)
ui.stationInfo=C1(Q1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local R1 = Instance.new("Frame", c3)
R1.Size = UDim2.new(1,0,1,0); R1.BackgroundTransparency = 1; R1.Visible = false
a0.statsPage=Instance.new("Frame",c3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local Be={main=b2,farm=Q2,stats=a0.statsPage,misc=F2,setting=R1}
local L3,k5={},{}
local function vb(c0)
a0.activeTab=c0
for i0,Q1 in pairs(Be) do
Q1.Visible=i0==c0
L3[i0].BackgroundColor3=i0==c0 and e0[3] or e0[7]
L3[i0].TextColor3=i0==c0 and e0[2] or e0[6]
k5[i0].Visible=i0==c0
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local i0=c0:lower()
local b=W0(k6,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
L3[i0]=b
local r3=Instance.new("Frame",b)
r3.Size=UDim2.new(1,-12,0,2)
r3.Position=UDim2.new(0,6,1,-2)
r3.BorderSizePixel=0
r3.BackgroundColor3=e0[8]
k5[i0]=r3
b.MouseButton1Click:Connect(function() vb(i0) end)
end
vb("main")
end
local i9, wb, x6
Q0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
i9 = true; wb = i.Position; x6 = G3.Position
end
end)
Q0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then i9 = false end
end)
a0.connect(x2.InputChanged,function(i)
if i9 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - wb
G3.Position = UDim2.new(x6.X.Scale, x6.X.Offset+d.X, x6.Y.Scale, x6.Y.Offset+d.Y)
end
end)
local function O3(xb, yb)
xb.Text=yb and "Có mặt" or "Vắng"
xb.BackgroundColor3=yb and e0[3] or e0[4]
end
local function j9()
for _, c in ipairs(y4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function Ce()
local w = w7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function G7(y6)
if not y6:IsA("Model") then return nil end
if y6.PrimaryPart then return y6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = y6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(y6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function w5(s0)
local B4=a0.markers[s0]
if B4 then
a0.markers[s0]=nil
B4.ind:Destroy()
end
end
local function De(s0,Q0,n3)
local k9=a0.markers[s0]
if k9 then
if k9.name.Text~=Q0 then k9.name.Text=Q0 end
return
end
local u=UDim2.fromOffset
local R2=Instance.new("Frame",G1)
R2.Name="LocateIndicator";R2.Size=u(144,40);R2.AnchorPoint=Vector2.new(0.5,0.5)
R2.Visible=false;R2.BorderSizePixel=0;R2.BackgroundTransparency=0.08
R2.BackgroundColor3=e0[1]
G0(R2,10)
local zb=Instance.new("UIStroke",R2)
zb.Color=n3;zb.Transparency=0.58
local function M0(x,y,w,h,o3,B1,x5)
local l=Instance.new("TextLabel",R2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=o3;l.TextColor3=x5
l.TextSize=B1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local w6=M0(5,8,24,24,"●",16,n3)
w6.TextXAlignment=Enum.TextXAlignment.Center
local c0=M0(33,3,108,17,Q0,12,Color3.new(1,1,1))
local U1=M0(33,20,108,16,"",11,e0[6])
local z6=Instance.new("UIScale",R2);z6.Scale=0.82
x4:Create(z6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[s0]={ind=R2,arrow=w6,name=c0,distance=U1,updated=0}
end
a0.connect(Z2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local Ab=workspace.CurrentCamera
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for s0,m in pairs(a0.markers) do
if not s0.Parent then w5(s0);continue end
if not Ab or not m0 then m.ind.Visible=false;continue end
local pt,y5=Ab:WorldToScreenPoint(s0.Position)
local B1=G1.AbsoluteSize
local cx,cy=B1.X/2,B1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not y5 then
if dx==0 and dy==0 then dy=1 end
local Bb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/Bb,dy/Bb
else dy-=36 end
local q0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(q0,1-math.exp(-24*dt)) or q0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=y5 and "●" or "➤"
m.arrow.Rotation=y5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(s0.Position-m0.Position).Magnitude)
end
end
end)
local function Ee()
for _, c in ipairs(y4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function Cb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function Fe()
if not a0.scriptEnabled then return end
O3(m6, i5:FindFirstChild("WaitingThorn") ~= nil or j9())
O3(c9, Ce())
local h1 = 0
for _, c in ipairs(c6:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
O3(A7, h1 > 0)
if h1 > 0 then A7.Text = tostring(h1) end
end
Fe()
local function l9()
local h1 = 0
for _, c in ipairs(c6:GetChildren()) do if c.Name == "HiddenStickerPart" then h1 += 1 end end
A7.Text = h1 > 0 and tostring(h1) or "0"
A7.BackgroundColor3=h1>0 and e0[3] or e0[4]
end
l9()
a0.connect(c6.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then l9() end end)
a0.connect(c6.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then l9(); w5(c) end end)
a0.connect(i5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then O3(m6,true) end end)
a0.connect(i5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then w5(c); O3(m6,j9()) end end)
a0.connect(y4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not i5:FindFirstChild("WaitingThorn") then O3(m6,true) end
if string.find(ln,"windy") then Cb() end
end
end)
a0.connect(y4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = G7(c); if bp then w5(bp) end
O3(m6, i5:FindFirstChild("WaitingThorn") ~= nil or j9())
end
if string.find(ln,"windy") then Cb() end
end
end)
a0.connect(w7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then O3(c9,true) end end)
a0.connect(w7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then w5(c); O3(c9,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(a6.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function m9(P0)
local z5=a0.decals[P0]
if z5 and z5.part.Parent==P0 and z5.part.Name=="FrontDecal" and z5.part.Texture==z5.raw then return z5.id end
local f=P0:FindFirstChild("FrontDecal") or P0:FindFirstChild("BackDecal")
if not f then return nil end
local id=k1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[P0]={part=f,raw=f.Texture,id=id} end
return id
end
local function Ge(on)
if on then
s2.Text = "True"; s2.BackgroundColor3 = e0[3]; s2.TextColor3=Color3.fromRGB(107,232,177)
b4.Text = "⏹ Tắt Auto Farm"; b4.BackgroundColor3 = e0[8]
b4.TextColor3=e0[1]
else
s2.Text = "False"; s2.BackgroundColor3 = e0[1]; s2.TextColor3=Color3.fromRGB(255,141,151)
b4.Text = "▶ Bật Auto Farm"; b4.BackgroundColor3 = e0[4]
b4.TextColor3=e0[2]
n0(y0,"Mục tiêu: --")
end
end
local He = 2.5
local e2 = false
local Db = 6
local A6 = Vector3.new(0, -100000, 0)
local function n9()
if d6.Value > 0 and z4.Value >= d6.Value then
e2 = true
elseif z4.Value <= 0 then
e2 = false
end
end
a0.connect(z4:GetPropertyChangedSignal("Value"),n9)
a0.connect(d6:GetPropertyChangedSignal("Value"),n9)
n9()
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
local Eb = {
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
local Fb = {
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
local function Ie(Gb, Hb, B6)
local Ib  = 1
local o9 = math.huge
for i, d0 in ipairs(Gb) do
local d = (d0 - Hb).Magnitude
if d < o9 then
o9 = d
Ib  = i
end
end
local Je = (Hb - B6).Magnitude
if Je < o9 then
return #Gb + 1
end
return Ib
end
local function p9(S0,d0,q0,d4)
if not S0 or #S0==0 then return {} end
if d4 then
local J4={}
for i=#S0,1,-1 do J4[#J4+1]=S0[i] end
S0=J4
end
local s3={}
for i=Ie(S0,d0,q0 or d0),#S0 do
if (S0[i]-d0).Magnitude>Db then s3[#s3+1]=S0[i] end
end
return s3
end
local function Ke(a,b,d0)
local S0=Eb[a.." -> "..b]
local J4=not S0 and Eb[b.." -> "..a]
if not S0 and not J4 then return nil end
return p9(S0 or J4,d0,b1[b] and b1[b].pos,J4)
end
local function Le(c0,d0)
return p9(Fb[c0],d0,b1[c0] and b1[c0].pos)
end
local function Me(c0,d0)
local H2=l0:FindFirstChild("SpawnPos")
return p9(Fb[c0],d0,H2 and H2.Value.Position,true)
end
local y1=0
local function H1(h,r,F0,j0,C6,q9,H7,Ne,Oe)
local I2=y1
local m1=1
local function P3()
return I2~=y1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or l0.Character~=r.Parent or h.Health<=0 or (j0 and j0())
end
local function I7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function Jb(s1,S0)
local z1,t1=1,false
local K4
if S0 then
K4=S0.Blocked:Connect(function(i) if i>=z1 then t1=true end end)
end
local function u1()
local J7
local Q3=r.Position
local L4=Q3
local function Kb(b0)
local r9=a0.jumpOrigin
local p=r.Position
if r9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (r9.X-p.X)^2+(r9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(s1) do
z1=i
local q=wp.Position
local Z0=i==#s1
local Lb=wp.Action==Enum.PathWaypointAction.Jump
local C0,j1,A5=math.huge,os.clock(),0
local C2,s9=0,0
local K7=Lb
local B5
local w0=q-r.Position
local D6=s1[i-1] and s1[i-1].Position or Oe or L4
local t9=s1[i+1] and s1[i+1].Position or Ne
local Mb=false
local e4=q-D6
local O2=math.sqrt(e4.X^2+e4.Z^2)
if t9 and O2>0.5 and not Lb and not H7 then
local D1=t9-q
local Pe=e4.X*D1.X+e4.Z*D1.Z
Mb=Pe>0.96*O2*math.sqrt(D1.X^2+D1.Z^2) and math.abs(D1.Y)<6
end
while true do
if P3() or t1 then return false end
if I7(F0,C6) and h.FloorMaterial~=Enum.Material.Air then return true end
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
local T0=q-d0
local d=math.sqrt(T0.X*T0.X+T0.Z*T0.Z)
local J2=h.FloorMaterial==Enum.Material.Air
local C5=Z0 and C6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if Mb and (J2 or math.abs(T0.Y)<5.5) and T0.Y<=3 then
local Nb=-(e4.X*T0.X+e4.Z*T0.Z)/O2
local Qe=math.abs(e4.X*T0.Z-e4.Z*T0.X)/O2
if Nb>=0 and Nb<24 and Qe<=4 then
h:MoveTo(t9)
if Z0 then return true end
break
end
end
local L7=false
do
local dx,dz=d0.X-Q3.X,d0.Z-Q3.Z
local t=math.clamp(((q.X-Q3.X)*dx+(q.Z-Q3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-Q3.X-t*dx,q.Z-Q3.Z-t*dz
L7=x*x+z*z<=C5*C5 and (math.abs(T0.Y)<=5.5 or (J2 and T0.Y<0))
end
local M4=w0.X*T0.X+w0.Z*T0.Z<=0
if Z0 and J2 and (B5 or L7 or d<=C5 or (M4 and d<=C5+3)) then
B5=B5 or b0
if b0-B5>2 then return false end
h:Move(Vector3.zero,false)
Q3=d0
Z2.PreSimulation:Wait()
continue
end
if Z0 and (B5 or (L7 and M4)) then
if math.abs(T0.Y)<=5.5 and d<=C5+(H7 and 1.5 or 2) then return true end
B5=nil
end
if (not Z0 and L7) or I7(q,C5) then
if K7 and not J2 and not Z0 then
h:MoveTo(s1[i+1].Position)
Kb(b0)
end
break
end
if J2 then
C2,s9=0,0
elseif d<C0-0.45 then
C0,j1,A5=d,b0,0
elseif b0-j1>1.45 then
return false
elseif (A5==0 and b0-j1>0.32) or (A5==1 and b0-j1>0.88) then
C2,s9=(H7 or A5==0) and 0 or m1*0.6,b0+0.25
m1=-m1
A5+=1
K7=A5==1
end
if b0>=s9 then C2=0 end
local x,z=T0.X,T0.Z
if d<0.5 then
local Ob=s1[i+1] and s1[i+1].Position or F0
x,z=Ob.X-d0.X,Ob.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local D5=math.max(0.001,math.sqrt((x*x+z*z)*(1+C2*C2)))
local N4=Vector3.new((x-z*C2)/D5,0,(z+x*C2)/D5)
h:MoveTo((H7 or Z0 or J2) and C2==0 and d>=0.5 and q or d0+N4*math.clamp(d,8,20))
if K7 and not J2 then
Kb(b0)
K7=false
end
Q3=d0
Z2.PreSimulation:Wait()
end
end
if I7(F0,C6) then h:MoveTo(F0);return true end
return false
end
local ok,s3=pcall(u1)
if (not ok or not s3) and r.Parent and h.Health>0 and I2==y1 and l0.Character==r.Parent then h:Move(Vector3.zero,false) end
if K4 then K4:Disconnect() end
if not ok then warn("BeeField travel",s3) end
return ok and s3
end
if P3() then return false end
if I7(F0,C6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not q9 then
for E5=1,3 do
if P3() then return false end
local S0
local ok,s1=pcall(function()
S0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=E5==1 and 8 or 5
})
S0:ComputeAsync(r.Position,F0)
if S0.Status==Enum.PathStatus.Success then return S0:GetWaypoints() end
end)
local Pb=false
if ok and s1 and #s1>0 and not P3() then
if (s1[#s1].Position-F0).Magnitude>C6 then table.insert(s1,{Position=F0}) end
Pb=Jb(s1,S0)
end
if S0 then S0:Destroy() end
if Pb then return true end
if P3() then return false end
if not ok or not s1 or #s1==0 then break end
end
end
if P3() then return false end
return Jb({{Position=F0}},nil)
end
local function u9(h,r,F0,j0)
return H1(h,r,F0,j0,4,false)
end
function a0.climbStump(h,r,j0)
local function I1(q,W3,v9)
if j0() then return false end
n0(y0,"Stump Field • "..W3)
return H1(h,r,q,j0,2.4,not v9,true)
end
local function E6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function F6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if E6(p)==0 then
if not I1(WP.chan_cau_thang_10,"Chân dốc",true) then
if j0() or E6(r.Position)==0 then return false end
end
p=r.Position
end
if E6(p)==1 then
if not I1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (E6(p)==2 and p.X<218 and p.Z>42) then
if not I1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if E6(p)~=2 then return false end
if not I1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for E5=1,2 do
if j0() then return false end
if F6() then return true end
if j0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,F0,S2)
local M7=c0=="Pepper Patch"
local G6=Vector3.new(-365.53,97.8,485.64)
if not M7 and c0~="Coconut Field" then return false end
local I2=y1
local function j0()
return y1~=I2 or S2() or not a0.scriptEnabled or not r.Parent
or l0.Character~=r.Parent or h.Health<=0
end
local function I1(x,y,z,o0)
if j0() then return false end
n0(y0,c0.." • "..o0)
return H1(h,r,Vector3.new(x,y,z),j0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=y1 or p.Y<76 then a0.middleRoot=nil end
if M7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,y1
end
local function Re()
local w9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Qb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local d1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then d1=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then d1=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then d1=2 end
for i=d1,#w9 do
local q=w9[i]
if j0() then return false end
n0(y0,c0.." • Bậc đá "..i.."/4")
if not Qb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local N7=Vector3.new(-272,5,318)
if not I1(N7.X,N7.Y,N7.Z,"Chân đá") and (j0() or (r.Position-N7).Magnitude>9) then return false end
n0(y0,c0.." • Bậc đá 1/4")
end
local Y0,f4=os.clock(),-math.huge
local C0,Rb=math.huge,Y0
while not Qb(q) do
if j0() then return false end
local b0=os.clock()
if b0-Y0>5 or (i>1 and r.Position.Y<w9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local T0=q-r.Position
local U1=math.sqrt(T0.X^2+T0.Z^2)
h:MoveTo(q)
if U1<C0-0.5 then C0,Rb=U1,b0 end
local Sb=b0-Rb>=0.35
local f3=U1<22 or (i==1 and U1<=28)
if T0.Y>3 and (f3 or (Sb and U1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-f4>0.32 then
f4=b0
h.Jump=true
if Sb then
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
if not Re() or j0() then return false end
p=r.Position
end
local function Se()
if not I1(-328,50,398,"Đến khe đá") or j0() then return false end
n0(y0,c0.." • Nhảy khe đá")
local Tb=Vector3.new(-339,81.5,455)
local Ub=Vector3.new(0,0,1)
local i0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function Vb()
if not j0() then h:Move(Ub,false) end
end
local Te=pcall(function()
Z2:BindToRenderStep(i0,Enum.RenderPriority.Input.Value+1,Vb)
end)
local ok,k2=pcall(function()
local Y0=os.clock()
local f4=Y0-1
local F5,j1,Wb=r.Position.Y,Y0,r.Position.Z
while not j0() do
local b0,d0=os.clock(),r.Position
local z2=h.FloorMaterial~=Enum.Material.Air
if z2 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>F5+1 then F5,j1=d0.Y,b0 end
if d0.Z>Wb+0.8 then Wb,j1=d0.Z,b0 end
if b0-Y0>9 or b0-j1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Tb.X-d0.X)/math.max(5,Tb.Z-d0.Z),-0.85,0.85)
elseif b0-j1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-j1)*7),-0.95,0.95)
end
Ub=Vector3.new(dx,0,1).Unit
Vb()
if z2 and d0.Z>=403 and d0.Z<432 and b0-f4>=0.23 then
f4=b0
h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end)
if Te then Z2:UnbindFromRenderStep(i0) end
if not ok then warn("BeeField gap",k2) end
if not j0() then h:Move(Vector3.zero,false) end
return ok and k2
end
local H6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
H6=Se()
if j0() then return false end
p=r.Position
if not H6 then a0.gapRetry=os.clock()+20 end
end
if H6 and M7 then a0.middleRoot,a0.middleTrip=r,y1 end
local Xb=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not H6 and not Xb and (p.Y<64 or p.Z<385) then
if not I1(-368,50,385,"Cổng 35") then return false end
if not I1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Xb then
if not I1(-423,50,405,"Chân bậc phải") then return false end
end
local function Yb(x,y,z,o0)
n0(y0,c0.." • "..o0)
local q0=Vector3.new(x,y,z)
local Y0,f4=os.clock(),-math.huge
while not j0() do
local b0=os.clock()
local T0=q0-r.Position
local R3=h.FloorMaterial~=Enum.Material.Air
if R3 and math.abs(T0.Y)<3 and T0.X^2+T0.Z^2<=12 then return true end
if b0-Y0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(q0)
if R3 and T0.Y>3 and b0-f4>=0.3 then
f4=b0
h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end
if not Yb(-427,59.6,419,"Bậc phải") then return false end
if not Yb(-425,71.5,435,"Bậc đầu") then return false end
if not I1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if M7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not I1(-315,71.5,512,"Mép Coconut") then return false end
if not I1(-383,71.5,455,"Chân bậc") then return false end
if not I1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,y1
end
if a0.middleRoot==r then
if (r.Position-G6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not I1(G6.X,G6.Y,G6.Z,"Spirit Bear") then return false end
end
if j0() or h.FloorMaterial==Enum.Material.Air or (r.Position-G6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not I1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not I1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not H6 then
if p.Y>90 and not I1(-385,97.5,483,"Spirit Bear") then return false end
if not I1(-381,71.5,453,"Xuống Coconut") then return false end
if not I1(-332,81.5,452,"Mép bậc") then return false end
end
if j0() then return false end
n0(y0,"→ "..c0)
return H1(h,r,F0,j0,4,false)
end
local function x9(h,r,s1,F0,o0,S2,Ue)
local I2=y1
local function j0()
return I2~=y1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or l0.Character~=r.Parent or h.Health<=0 or (S2 and S2())
end
n0(y0,o0)
if Ue and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,j0) then
if not j0() then task.wait(0.45) end
return false
end
s1={WP.cong_10}
end
if H1(h,r,F0,j0,4,false) then return true end
if j0() then return false end
n0(y0,o0.." • Đổi tuyến")
local Ve=r.Position
for i,p in ipairs(s1 or {}) do
if j0() then return false end
if (r.Position-F0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=Db then continue end
if not H1(h,r,p,j0,4,true,false,s1[i+1] or F0,s1[i-1] or Ve) and not H1(h,r,p,j0,4,false) then break end
end
if j0() then return false end
local O7=H1(h,r,F0,j0,4,false)
if not O7 and not j0() then task.wait(0.4) end
return O7
end
function a0.field()
if a0.autoQuest then return a0.questField or N1[1] end
local b=a0.boost
if b and g0.followBoost and b.base==N1[1] and b.untilTime>os.clock() then return b.name end
return N1[1]
end
function a0.bagTrip(m0,K0,f0)
local A2=not f0
local P3=false
local function P7()
if P3 then return true end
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
local Zb=d6.Value
if Zb>0 and z4.Value<Zb then
P3=true
e2=false
K0:MoveTo(p)
return true
end
return false
end
local function g4(j0)
local Y0=os.clock()
local z2
while not A2 do
if j0() or P7() then return false end
if A2 then break end
local b0=os.clock()
if K0.FloorMaterial~=Enum.Material.Air then
z2=z2 or b0
if b0-z2>=0.35 then break end
else
z2=nil
end
if b0-Y0>=2 then break end
task.wait(0.05)
end
return true
end
return P7,g4,function() A2=true end
end
local function ac()
local c0=a0.field()
return c0,b1[c0]
end
local function G5()
B2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
B2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function We(J1, y9)
J1    = J1    or 3
y9 = y9 or 0.3
for i = 1, J1 do
G5()
task.wait(y9)
end
end
local function bc(K0, u0)
local H2 = l0:FindFirstChild("SpawnPos")
if not H2 then return end
if (H2.Value.Position - A6).Magnitude > 0.1 then return end
local Xe = workspace:WaitForChild("HivePlatforms")
for _, h4 in ipairs(Xe:GetChildren()) do
if not a0.autoFarm then return end
local O4 = h4:FindFirstChild("PlayerRef")
if O4 and O4.Value == l0.Name then
local I6 = h4:FindFirstChild("Platform")
if I6 then u9(K0, u0, I6.Position, nil) end
return
end
if O4 and O4.Value ~= nil and O4.Value ~= "" then continue end
local I6 = h4:FindFirstChild("Platform")
if not I6 then continue end
if not u9(K0, u0, I6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
We(1, 0.3)
if (H2.Value.Position - A6).Magnitude > 0.1 then
print("✅ Claimed:", h4.Name); return
end
if O4 and O4.Value == l0.Name then
print("✅ Claimed (ref):", h4.Name); return
end
end
end
local function z9(L0)
if L0:IsA("BasePart") then return L0.Position end
if L0:IsA("Model") then
if L0.PrimaryPart then return L0.PrimaryPart.Position end
local bp = L0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, Ye = pcall(function() return L0:GetPivot().Position end)
return ok and Ye or nil
end
return nil
end
local function cc(L0)
local i4 = L0:FindFirstChild("Owner") or L0:FindFirstChild("Player")
if i4 then
if i4:IsA("ObjectValue") then return i4.Value == l0 end
if i4:IsA("StringValue") then return i4.Value == l0.Name end
if i4:IsA("IntValue") or i4:IsA("NumberValue") then return i4.Value == l0.UserId end
end
local A9 = L0:GetAttribute("Owner") or L0:GetAttribute("UserId")
if A9 ~= nil then
return A9 == l0.Name or A9 == l0.UserId
end
return nil
end
local function Ze(i1, I0)
local P4 = workspace:FindFirstChild("Gadgets")
if not P4 then return false end
local J6 = E4[I0]
if J6 then
for i = #J6, 1, -1 do
local Q7 = J6[i]
if not Q7 or not Q7.Parent or Q7.Parent ~= P4 then
table.remove(J6, i)
else
local d0 = z9(Q7)
if d0 and Z1(d0, i1) then
return true
end
end
end
if #J6 == 0 then E4[I0] = nil end
end
for _, s in ipairs(P4:GetChildren()) do
if cc(s) == true then
local d0 = z9(s)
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
local function af(K0, u0, i1, I0)
if not D7 then return end
if Ze(i1, I0) then
F4[I0] = 0
u5[I0]  = nil
return
end
if (F4[I0] or 0) >= re then return end
local dc = u5[I0]
if dc and os.clock() < dc then return end
local P4 = workspace:FindFirstChild("Gadgets")
if not P4 then return end
local K2 = i1.pos
if (u0.Position - K2).Magnitude > 8 then
local O7 = u9(K0, u0, K2, function()
return not a0.autoFarm or not D7 or a0.field()~=I0 or e2 or K0.Health <= 0
end)
if not O7 then return end
end
local S3 = {}
for _, L0 in ipairs(P4:GetChildren()) do
S3[L0] = true
end
B2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
B2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local R7 = {}
local E3 = os.clock() + 1.0
while os.clock() < E3 do
task.wait(0.1)
if not u0 or not u0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(K0,u0) then break end
for _, L0 in ipairs(P4:GetChildren()) do
if not S3[L0] and cc(L0) ~= false then
local d0 = z9(L0)
if d0 and Z1(d0, i1) and (d0 - u0.Position).Magnitude <= 18 then
table.insert(R7, L0)
end
end
end
if #R7 > 0 then break end
end
if #R7 > 0 then
E4[I0]      = R7
F4[I0] = 0
u5[I0]  = nil
else
F4[I0] = (F4[I0] or 0) + 1
u5[I0]  = os.clock() + se
end
end
local H5      = {}
local S7 = true
local ec = nil
for _,t in ipairs(Y3) do if not k1.extra[t.id] then v7[t.id]=t.name end end
local I5 = S8
local j4={}
do
local L2=setmetatable({},{__mode="k"})
local bf={10,45,math.huge}
local function B4(t)
local a=L2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or m9(t)~=a.id then
L2[t]=nil
return nil
end
end
return a
end
function j4.allowed(t,b0)
if not t or t.Parent~=I5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=B4(t)
if a and b0<a.untilTime then return false end
local B9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if B9 and B9:IsA("Decal") then
if B9.Transparency>=0.99 then
local d4=t:FindFirstChild("BackDecal")
if not d4 or not d4:IsA("Decal") or d4.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function j4.mark(t,k4)
if t.Parent~=I5 then return end
local a=B4(t) or {id=m9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=k4 and math.huge or os.clock()+bf[math.min(a.tries,3)]
L2[t]=a
end
function j4.remove(t) L2[t]=nil end
end
local function cf()
table.clear(H5)
local I0 = a0.field()
if not I0 then return end
local i1 = b1[I0]
if not i1 then return end
for _, P0 in ipairs(I5:GetChildren()) do
if P0.Name == "C" and P0:IsA("BasePart") and Z1(P0.Position, i1) then
H5[P0] = true
end
end
S7 = false
end
a0.connect(I5.ChildAdded,function(P0)
if P0.Name ~= "C" or not P0:IsA("BasePart") then return end
local I0 = a0.field()
if not I0 then return end
local i1 = b1[I0]
if i1 and Z1(P0.Position, i1) then
H5[P0] = true
end
end)
a0.connect(I5.ChildRemoved,function(P0)
H5[P0] = nil
a0.decals[P0]=nil
j4.remove(P0)
end)
local z0={}
W3="Misc"
local function df()
local J5,t1,Q4={}, {}, {}
local K6,fc={},{}
local C9=Ya
local R0,j1,C0,gc,l4,L6,h1,hc=nil,0,math.huge,0,nil,{},0,0
local T7=0
local function E1(p) return Vector3.new(p.X,0,p.Z) end
local function v1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local K5,m4,R4={},{},{}
local U7=setmetatable({},{__mode="k"})
local t3=setmetatable({},{__mode="k"})
local N0,g3
local function V7(p,b0,n1)
for _,b in ipairs(m4) do
if n1 and b.plant==n1 then return b end
end
local b={p=p,t=b0,plant=n1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(m4,b)
return b
end
local function ef(x,p,b0)
if t3[x] then return t3[x] end
local l2,V1=nil,math.huge
for n1,K2 in pairs(R4) do
local d=v1(p,K2)
if d<12 and d<V1 and math.abs(K2.Y-p.Y)<40 then
l2,V1=n1,d
end
end
if l2 then t3[x]=V7(R4[l2],b0,l2);return t3[x] end
for _,b in ipairs(m4) do
local d=v1(p,b.p)
if math.abs((K5[x] or b0)-b.t)<1.4 and d<V1 and d<(b.plant and 40 or 22) then
l2,V1=b,d
end
end
t3[x]=l2 or V7(p,b0,nil)
return t3[x]
end
local M6=setmetatable({},{__mode="k"})
local ic=0
local function ff(b0)
for x,K3 in pairs(M6) do
local L4=K3.origin
if not x.Parent then
M6[x]=nil
elseif not x:IsDescendantOf(K3.plant) or v1(x.Position,L4)>3.5
or x.Position.Y-L4.Y>3.5 then
J5[x]="petal"
K5[x]=b0
M6[x]=nil
t3[x]=V7(K3.center,b0,K3.plant)
end
end
end
local function gf(b0)
if b0<ic then return end
ic=b0+0.10
ff(b0)
for i=#m4,1,-1 do
if b0-m4[i].t>12 then table.remove(m4,i) end
end
local n4=workspace:FindFirstChild("Happenings")
local d2=n4 and n4:FindFirstChild("PoppablePlants")
if not d2 then return end
for _,n1 in ipairs(d2:GetChildren()) do
if n1.Name=="Bloom" then
local K2=n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")
if K2 and K2:IsA("BasePart") then
R4[n1]=K2.Position
for _,s0 in ipairs(n1:GetDescendants()) do
if s0.Name=="Petal" and s0:IsA("BasePart") and not M6[s0] and not J5[s0] then
M6[s0]={origin=s0.Position,center=K2.Position,plant=n1}
end
end
end
end
end
for n1,p in pairs(R4) do
if n1.Parent~=d2 or not (n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")) then
V7(p,b0,n1)
R4[n1]=nil
end
end
end
local function hf(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(I5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(C9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local W7=setmetatable({},{__mode="k"})
local jc={}
local jf={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function kc(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local v0=x
local S4=false
for _=1,4 do
if not v0 or v0==C9 or v0==workspace or v0.Name=="Crosshairs" then break end
for _,i0 in ipairs(jf) do
local E0=v0:GetAttribute(i0)
local T4=v0:FindFirstChild(i0)
if T4 and T4:IsA("ValueBase") then
local v=T4.Value
if v==nil or not (v==l0 or v==l0.Character or v==l0.Name or tonumber(v)==l0.UserId) then return false end
S4=true
end
if E0~=nil then
if E0~=l0.Name and tonumber(E0)~=l0.UserId then return false end
S4=true
end
end
if S4 then return true end
v0=v0.Parent
end
return true
end
local function lc(x)
if W7[x] then return end
local b0=os.clock()
local f0=j5(x) or "_"
local d2=jc[f0]
local z1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if z1~=1 and z1~=2 and z1~=3 then z1=nil end
if not d2 or b0-d2.time>1.5 or d2.n>=3 or (z1 and d2.used[z1]) then
d2={time=b0,n=0,used={}}
jc[f0]=d2
end
if not z1 then
z1=1
while d2.used[z1] do z1+=1 end
end
d2.used[z1]=true
d2.n+=1
W7[x]={index=z1,group=d2}
end
local function o4(x)
local k=hf(x)
if k=="effect" then K6[x]=true
elseif k then
if k=="precise" and kc(x) then lc(x) end
J5[x]=k;K5[x]=os.clock()
end
end
local function X7(x)
fc[x]=nil;K6[x]=nil;J5[x]=nil;t1[x]=nil;L6[x]=nil;K5[x]=nil;W7[x]=nil
end
local m2={}
local function L5(m0)
if not m0 then return end
table.insert(m2,m0.DescendantAdded:Connect(o4))
table.insert(m2,m0.DescendantRemoving:Connect(X7))
for _,x in ipairs(m0:GetDescendants()) do o4(x) end
end
L5(C9)
for _,c0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
L5(workspace:FindFirstChild(c0))
end
local n4=workspace:FindFirstChild("Happenings")
if n4 then
local function mc(x)
if not x:IsA("BasePart") then return end
local g1=x.Parent
while g1 and g1~=n4 do
if g1.Name=="Bloom" then return end
g1=g1.Parent
end
o4(x)
end
table.insert(m2,n4.DescendantAdded:Connect(mc))
table.insert(m2,n4.DescendantRemoving:Connect(X7))
for _,x in ipairs(n4:GetDescendants()) do mc(x) end
end
table.insert(m2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then L5(x)
elseif x:IsA("BasePart") then o4(x) end
end))
table.insert(m2,workspace.ChildRemoved:Connect(X7))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then o4(x) end end
G1.Destroying:Connect(function()
for _,c in ipairs(m2) do c:Disconnect() end
table.clear(J5);table.clear(K6);table.clear(fc);table.clear(t1);table.clear(K5);table.clear(R4);table.clear(m4)
end)
local function nc(p,r)
table.insert(Q4,{p=E1(p),r=r})
end
local function kf(d0,b0)
if b0<T7 then return end
T7=b0+0.075
table.clear(Q4)
if g0.mobs then
for _,m in ipairs(y4:GetChildren()) do
local s0=m:IsA("BasePart") and m or G7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if s0 and (not h or h.Health>0) and math.abs(s0.Position.Y-d0.Y)<20 and v1(s0.Position,d0)<170 then
nc(s0.Position,g0.gap+1.5)
end
end
end
if g0.red then
for x in pairs(K6) do
if not x.Parent then K6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local u3=math.max(s.X,s.Z)
if u3<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local U4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if U4<=3 then
nc(x.Position,u3/2+2.5)
end
end
end
end
local function N6(p)
local v=math.huge
for _,h in ipairs(Q4) do v=math.min(v,v1(p,h.p)-h.r) end
return v
end
local function p4(a,b)
if #Q4==0 then return true end
local v=E1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(Q4) do
local t=math.clamp(E1(h.p-a):Dot(v)/d,0,1)
if v1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function q3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and Z1(p,f)
end
local function go(h,p,b0)
if not l4 or v1(l4,p)>0.8 or b0-gc>0.32 then
h:MoveTo(p); gc=b0; l4=p
end
end
function z0.escape(h,m0,f)
local b0,d0=os.clock(),m0.Position
kf(d0,b0)
if N6(d0)>=0 then return false end
local o1,V1=d0,N6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if q3(p,f) then
local m=math.min(4,N6(p))-r*0.06
if m>V1 and N6(d0:Lerp(p,0.5))>=N6(d0)-0.1 then o1,V1=p,m end
end
end
if V1>1 then break end
end
R0=nil; go(h,o1,b0)
n0(y0,"Né nguy hiểm")
n0(ui.live,"Đang né  ·  "..#Q4.." vùng")
return true
end
local e1,D9
local function oc()
e1=nil
N0=nil;g3=nil;R0=nil;l4=nil;T7=0
table.clear(t1);table.clear(L6);h1=0
end
z0.reset=oc
a0.avoidDuringMove=function(h,r)
if not g0.mobs and not g0.red then return false end
local _,f0=j5(r)
return z0.escape(h,r,f0)
end
function z0.tokenTurn()
if g3 then g3=nil end
end
function z0.safe(d0,p)
return not (g0.mobs or g0.red) or p4(d0,p)
end
local q4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function lf(x,p,d0,R3,b0)
local a=U7[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
U7[x]=a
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
local M2=E1(d0-a.player)
local w2=E1(a.landing-a.player)
local E9=M2:Dot(M2)
if E9>0.0001 and E9<400 then
local u=math.clamp(w2:Dot(M2)/E9,0,1)
if (w2-M2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local mf=math.clamp(U4/math.max(12,-a.v.Y),0,0.42)
local O6=E1(a.v)*mf
if O6.Magnitude>9 then O6=O6*(9/O6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+O6,a.v.Y
end
local pc
local function nf(f)
local M5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if M5 and a0.questField==M5.field and f==b1[M5.field] then
return true,M5.mode,M5.colors,M5.key
end
return g0.petal,g0.petalMode,g0.petalColors,nil
end
function z0.step(h,r,f,of)
local P6,P1,v3,F9=nf(f)
if F9~=pc then
N0=nil;g3=nil;T7=0;pc=F9
end
z0.preferred=nil
if not (g0.mobs or g0.red or P6 or g0.precise or g0.bubble) then
if R0 or N0 then oc() end
return false
end
local d0,b0=r.Position,os.clock()
local G9=D9 or b0
local D6=e1 and b0-D9<0.25 and v1(d0,e1)<20 and e1 or d0
e1,D9=d0,b0
local M2=E1(d0-D6)
local function pf(p,x)
local Y0=math.clamp(((K5[x] or G9)-G9)/math.max(0.001,b0-G9),0,1)
local t=math.clamp(E1(p-D6):Dot(M2)/math.max(0.001,M2:Dot(M2)),Y0,1)
return v1(D6+M2*t,p)<1.75
end
local function M4(q,V4,qc)
local F3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local K1=q+V4*F3
if q3(K1,f) and p4(d0,K1) and (not qc or qc(d0,K1)) then return K1 end
F3*=0.5
end
return q
end
if P6 then gf(b0) else N0=nil;g3=nil end
if (g0.mobs or g0.red) and z0.escape(h,r,f) then return true end
if not (g0.mobs or g0.red) then table.clear(Q4) end
if not g0.precise and not P6 and not g0.bubble then return false end
if h1>0 and b0-hc>5 then table.clear(L6);h1=0 end
if g3 and b0-g3>1.2 then g3=nil end
local Q6,o1,A1,N5=math.huge
local n2,q0=0,nil
local R6,S6=nil,math.huge
local Y7,Z7=nil,math.huge
local H9=false
local T6={}
for x,k in pairs(J5) do
if not x.Parent then X7(x);continue end
if k=="petal" then
if not P6 or g3 or x.Transparency>=0.99 then continue end
local p=x.Position
local R3=f and f.pos.Y or d0.Y-3
if p.Y<R3-5 or p.Y>R3+85 or not q3(Vector3.new(p.X,R3,p.Z),f) then continue end
local D4=P1~=1 and v3[tostring(ui.petalColor(x.Color))]
if P1==3 and not D4 then continue end
local b=ef(x,p,b0)
if N0 and b~=N0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=lf(x,p,d0,R3,b0)
if not q then continue end
if not q3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local f1=U7[x]
if f1.axis then
local a8=E1(f1.point-d0)
if a8:Dot(f1.axis)<=0 or b0>=f1.deadline then
f1.done=true
continue
end
if f1.refine and b0>f1.started+0.015 then
f1.refine=false
local b8=E1(q-d0)
if b0-f1.started<0.18 and a8.Magnitude>3.5
and b8:Dot(f1.axis)>0.7*b8.Magnitude and p4(d0,q) then
f1.point=q
f1.axis=b8*(1/math.max(0.001,b8.Magnitude))
end
end
q=f1.point
end
if v1(d0,q)<=2.2 then
f1.done=true
continue
end
f1.landing,f1.player,f1.sampleTime=q,d0,b0
if N0==b then n2+=1 end
if (t1[x] or 0)>b0 then continue end
if not p4(d0,q) then continue end
local d=v1(d0,q)
local Y1=P1==2 and D4==true
if (Y1 and not H9) or (Y1==H9 and d<Q6) then
Q6,o1,A1,N5,H9=d,x,k,b,Y1
local V4=f1.axis or (E1(q-d0)*(1/d))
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
if not kc(x) then
table.insert(T6,p)
continue
end
lc(x)
if g0.preciseLast and W7[x].index~=3 then
table.insert(T6,p)
continue
end
if L6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>g0.radius and R0~=x and not (h1>0 and h1<3) then continue end
elseif k=="bubble" then
if d>g0.radius then continue end
else continue end
if (t1[x] or 0)>b0 then continue end
if pf(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
L6[x]=true;h1=g0.preciseLast and 3 or h1%3+1;hc=b0
end
t1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not p4(d0,p) then continue end
if k=="precise" then
if d<Z7 then Y7,Z7=x,d end
elseif d<S6 then R6,S6=x,d end
end
if N0 then
if n2>0 then N0.empty=nil else N0.empty=N0.empty or b0 end
if (N0.empty and b0-N0.empty>=0.38) or b0-N0.t>12 then
N0=nil;g3=b0;o1=nil
end
end
if Y7 then
o1,A1,N5,q0=Y7,"precise",nil,Y7.Position
if #T6>0 then
local function c8(a,b)
local M0=E1(b-a)
for _,p in ipairs(T6) do
local u=math.clamp(E1(p-a):Dot(M0)/math.max(0.001,M0:Dot(M0)),0,1)
if u>0 and v1(a+M0*u,p)<3.2 then return false end
end
return true
end
if not c8(d0,q0) then
local M0=E1(q0-d0)
local C2=Vector3.new(-M0.Z,0,M0.X)*(1/math.max(1,M0.Magnitude))
local I9,rc=nil,math.huge
for _,p in ipairs(T6) do
for _,w2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+C2*w2
local O2=v1(d0,q)+v1(q,q0)
if O2<rc and q3(q,f) and p4(d0,q) and p4(q,q0)
and c8(d0,q) and c8(q,q0) then I9,rc=q,O2 end
end
end
if I9 then q0=I9 else R0=nil;l4=nil;return false end
else
q0=M4(q0,E1(q0-d0)*(1/math.max(0.001,Z7)),c8)
end
else
q0=M4(q0,E1(q0-d0)*(1/math.max(0.001,Z7)))
end
else
if R6 and (not o1 or S6<Q6) then
o1,A1,N5,q0,Q6=R6,"bubble",nil,M4(R6.Position,E1(R6.Position-d0)*(1/math.max(0.001,S6))),S6
end
if o1 or N0 then
local r4,n,Y1=z0.bestToken(r,f,of)
if Y1 and (not o1 or v1(d0,r4.Position)<=Q6) then
z0.preferred={r4,n}
R0=nil;l4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not o1 then
R0=nil
if P6 and (F9 or g0.digBloom) and not N0 and not g3 and f then
local n1,sc,l2=nil,nil,math.huge
for d8,K2 in pairs(R4) do
local q=Vector3.new(K2.X,d0.Y,K2.Z)
local d=v1(d0,q)
if not d8.Parent or d>g0.radius or d>=l2 or not q3(q,f) or not p4(d0,q) then continue end
local tc=false
for _,b in ipairs(m4) do if b.plant==d8 then tc=true;break end end
if not tc and (t1[d8] or 0)<=b0 then n1,sc,l2=d8,q,d end
end
if n1 then
if z0.tree~=n1 or l2<z0.treeBest-0.6 then
z0.tree,z0.treeBest,z0.treeAt=n1,l2,b0
elseif b0-z0.treeAt>(l2<=4 and 12 or 2) then
t1[n1]=b0+5;z0.tree=nil;return false
end
n0(y0,"Đào cây Petal")
if l2>4 then go(h,sc,b0)
else a0.digBloomOnce(b0) end
return true
end
end
z0.tree=nil;l4=nil
return false
end
if N5 then N0=N5 end
if N5 then
local f1=U7[o1]
if not f1.axis then
local V4=E1(f1.landing-d0)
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
if R0~=o1 or d<C0-0.6 then R0=o1;j1=b0;C0=d
elseif b0-j1>1.15 then t1[o1]=b0+1.2;R0=nil;l4=nil;return false end
n0(y0,q4[A1].." • "..math.floor(d).." stud")
go(h,q0,b0)
return true
end
end
df()
do
local W1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local f0,q0,Z0,z1,x0,J9=nil,nil,nil,0,0,0
local function U1(a,b)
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
if U1(Z0,p)>1 then Z0,x0=p,b0 end
if U1(p,q0)>m1 and b0-x0<0.65 and z0.safe(p,q0) then
if b0-J9>0.45 then h:MoveTo(q0);J9=b0 end
return
end
q0=nil
end
for _,z6 in ipairs({0.29,0.15}) do
for _=1,#W1 do
z1=z1%#W1+1
local w2=W1[z1]
local q=Vector3.new(f.pos.X+w2[1]*f.sizeX*z6,p.Y,f.pos.Z+w2[2]*f.sizeZ*z6)
if U1(p,q)>m1+1 and Z1(q,f) and z0.safe(p,q) then
q0,Z0,x0,J9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function e8(u0,i1,qf)
if S7 then cf() end
local b0,d0=os.clock(),u0.Position
local C0,uc,Y1,U1=nil,nil,false,math.huge
for P0 in pairs(H5) do
if not P0.Parent then H5[P0]=nil;continue end
if P0==qf or not j4.allowed(P0,b0) then continue end
local p=P0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if Y1 and d>=U1 then continue end
local id=m9(P0)
local K9=id~=nil and b6[id]==true
if (Y1 and not K9) or (Y1==K9 and d>=U1) then continue end
if Z1(p,i1) and z0.safe(d0,p) then
C0,uc,Y1,U1=P0,id,K9,d
end
end
if C0 then return C0,v7[uc] or (Y1 and "⭐" or "🍯"),Y1 end
return nil,nil,false
end
z0.bestToken=e8
local function rf()
local L9={}
local function W4(v) return Vector3.new(v.X,0,v.Z) end
local function sf(p,F0,c0)
local M9=F0.Y-p.Y
local N9=W4(F0-p).Magnitude
if N9<45 or N9>1100 then return nil end
if M9<=-32 then return "Glide" end
if c0=="Hive" or M9<24 then return nil end
local vc=workspace:FindFirstChild("Toys")
if not vc then return nil end
local C0,h4,V1=nil,nil,math.huge
for _,n3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local o2=vc:FindFirstChild(n3)
local B0=o2 and o2:FindFirstChild("Platform")
if not B0 or not B0:IsA("BasePart") then continue end
local M2=W4(B0.Position-p).Magnitude
local F6=B0.Position.Y-p.Y
if F6>22 or F6< -32 or M2>330 then continue end
local tf=W4(F0-B0.Position).Magnitude
local O9=M2+math.abs(F6)*2+tf*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and n3=="Red Cannon" then O9-=80 end
if O9<V1 and (M2<N9 or M9>70) then
C0,h4,V1=n3,B0,O9
end
end
return C0,h4
end
local function v9(h,r,B0,j0)
local function P9() return not B0.Parent or j0() end
if not H1(h,r,B0.Position,P9,3,false) or P9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not P9() and W4(B0.Position-r.Position).Magnitude<6 and math.abs(B0.Position.Y-r.Position.Y)<7
end
local function uf(h,r,F0,c0,U6,j0)
local Y0=os.clock()
local L4=r.Position
local J2,O5=false,false
local z2
if U6 then G5() else h:Move(W4(F0-L4).Unit,false);h.Jump=true end
while not j0() and os.clock()-Y0<32 do
local P5=os.clock()-Y0
local p,v=r.Position,r.AssemblyLinearVelocity
local T0=W4(F0-p)
local V6=h.FloorMaterial==Enum.Material.Air
if V6 and (not U6 or p.Y-L4.Y>7 or v.Y>30) then J2=true end
if not J2 and P5>(U6 and 2.4 or 0.9) then break end
if J2 and not V6 then
z2=z2 or os.clock()
if os.clock()-z2>0.12 then break end
else z2=nil end
if J2 and V6 then
local U4=p.Y-F0.Y
local wc=W4(v)
local vf=v.Y< -1
local wf=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,U4)))/workspace.Gravity
local xf=(T0-wc*wf).Magnitude
local yf=U6 and U4>0 and xf<27 and T0.Magnitude>12
if not O5 and vf and U4>6 and not yf and not x2:GetFocusedTextBox() then
O5=true
B2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
B2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
n0(y0,"Dù • "..c0)
end
if O5 or not U6 then
local N4=T0-wc*0.14
h:Move(N4.Magnitude>2 and N4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return J2
end
function a0.airTravel(h,r,F0,c0,S2)
if not g0.air or os.clock()<(L9[c0] or 0) then return end
local function j0()
return not a0.scriptEnabled or not g0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or l0.Character~=r.Parent or S2()
end
if j0() or x2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local P1,B0=sf(r.Position,F0,c0)
if not P1 then return end
L9[c0]=os.clock()+25
local ok,xc=pcall(function()
n0(y0,B0 and ("Đến "..P1) or ("Bay về "..c0))
if B0 and not v9(h,r,B0,j0) then return false end
if j0() or x2:GetFocusedTextBox() then return false end
return uf(h,r,F0,c0,B0~=nil,j0)
end)
L9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",xc) end
if not j0() and (not ok or not xc) then y0.Text="Chuyển sang đường bộ" end
end
end
rf()
local function yc(F0)
local D0=workspace:FindFirstChild("Balloons")
local a1=D0 and D0:FindFirstChild("HiveBalloons")
if not a1 then return nil end
local Q9,W6=0,false
for _,b in ipairs(a1:GetChildren()) do
local m0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not m0 then W6=true; continue end
local T0=m0.Position-F0
if math.abs(T0.X)>14 or math.abs(T0.Z)>28 then continue end
local o0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
o0=o0:FindFirstChild(c0)
if not o0 then return nil end
end
local M1=o0.Text:gsub("<.->",""):match("^[^/]+") or ""
local f8=M1:match("[%d%.,]+")
if not f8 then return nil end
local T2=tonumber((f8:gsub("%D","")))
if not T2 then return nil end
Q9+=T2
end
if W6 and Q9==0 then return nil end
return Q9
end
local function zf(X4,P2,T2,b0,w3)
if X4>0 then return false,nil end
if not P2 then return true,nil end
if T2~=0 then return false,nil end
w3=w3 or b0
return b0-w3>=3,w3
end
local function R9()
local pg=l0:FindFirstChildOfClass("PlayerGui")
local p2=pg and pg:FindFirstChild("ScreenGui")
local L1=p2 and p2:FindFirstChild("ActivateButton")
local r1=L1 and L1:FindFirstChild("TextBox")
if not r1 or not L1.Visible then return nil end
local H0=r1.Text:lower()
if H0:find("stop making honey",1,true) then return "running" end
if H0:find("make honey",1,true) then return "start" end
end
local U2 = false
do
local zc=game:GetService("ReplicatedStorage")
local Y4,g8,L2,S9,T9
local function Ac(c0)
local L0=zc:FindFirstChild(c0) or zc:FindFirstChild(c0,true)
if not L0 or not L0:IsA("ModuleScript") then return end
local ok,Bc=pcall(require,L0)
if ok and type(Bc)=="table" then return Bc end
end
local function Q5(L0,X6,i0)
if not L0 or type(L0[X6])~="function" then return end
local ok,v
if i0==nil then ok,v=pcall(L0[X6]) else ok,v=pcall(L0[X6],i0) end
if ok and type(v)=="table" then return v end
if i0==nil then ok,v=pcall(L0[X6],L0) else ok,v=pcall(L0[X6],L0,i0) end
if ok and type(v)=="table" then return v end
end
local function Cc()
local E0=workspace:FindFirstChild("OsTime")
local n=E0 and tonumber(E0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function Af()
local b0=os.clock()
if not S9 or b0-S9>15 then
S9=b0
Y4=Y4 or Ac("ClientStatCache")
end
if g0.followBoost and not g8 and (not T9 or b0-T9>15) then
T9=b0
g8=Ac("BuffTileModule")
end
local w1=Q5(Y4,"Get") or (Y4 and Y4.ToyTimes and Y4) or {}
local J1=w1.ToyTimes
if type(J1)~="table" then J1=Q5(Y4,"Get","ToyTimes") end
if type(J1)=="table" and J1.ToyTimes then J1=J1.ToyTimes end
if type(J1)=="table" and not J1.CoreStats and not J1.Eggs then L2=J1 else L2=nil end
return w1
end
local function h8(e)
if not e.pad then return end
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
if not m0 or (m0.Position-e.pad.Position).Magnitude>6 then return end
local p2=pg:FindFirstChild("ScreenGui")
local L1=p2 and p2:FindFirstChild("ActivateButton")
local r1=L1 and L1:FindFirstChild("TextBox")
if not r1 or not L1.Visible then return end
local H0=r1.Text:lower():gsub("<[^>]+>","")
local c0=e.name:lower()
if not H0:find(c0,1,true) or H0:find("ticket") or H0:find("cost") or H0:find("buy") then return end
if c0=="field booster" and (H0:find("blue") or H0:find("red")) then return end
local h,m,s=H0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=H0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local Bf,Cf,Df=H0:match("(%d+)%s*h"),H0:match("(%d+)%s*m"),H0:match("(%d+)%s*s")
local x3=(tonumber(Bf) or 0)*3600+(tonumber(Cf) or 0)*60+(tonumber(Df) or 0)
if x3>0 then return x3 end
if H0:find("%d") or H0:find("wait") or H0:find("cooldown") or H0:find("require") then return end
if H0:find("use "..c0,1,true) or H0:find("use the "..c0,1,true) then return 0 end
end
local function Ef(w0,b0)
local X1=h8(w0)
if X1 and X1<=3600 then
w0.wealthUntil=b0+X1
elseif not w0.wealthUntil then
w0.wealthUntil=b0+math.max(0,3600-time())
end
local x0=L2 and L2[w0.name]
if type(x0)=="table" then x0=x0.LastUse or x0.Time or x0.LastUsed end
x0=tonumber(x0)
if x0 and x0>1e12 then x0=x0/1000 end
if x0 and x0>b0-3600 and x0<=b0 and x0>(w0.wealthStamp or 0) then
w0.wealthStamp=x0
if not X1 then w0.wealthUntil=math.max(w0.wealthUntil,x0+3600) end
end
return math.clamp(math.ceil(w0.wealthUntil-b0),0,3600)
end
local function a8(w0,o2,b0)
if w0.name=="Wealth Clock" then return Ef(w0,b0) end
if not o2 or o2:FindFirstChild("CostType") or o2:FindFirstChild("CostAmount") then return end
local Dc=o2:FindFirstChild("Cooldown")
local i8=Dc and tonumber(Dc.Value)
if not i8 or i8<=0 then return end
local X1=h8(w0)
if X1 and X1>0 and X1<=i8+1 then w0.observedUntil=b0+X1 end
if w0.observedUntil and w0.observedUntil>b0 then return math.ceil(w0.observedUntil-b0) end
local x0=L2 and L2[w0.name]
if x0==nil then
local a1=l0:FindFirstChild("ToyTimes")
local v=a1 and a1:FindFirstChild(w0.name)
if v then x0=v.Value elseif L2 then return 0
elseif w0.knownUntil and w0.knownUntil>b0 then return math.ceil(w0.knownUntil-b0)
elseif X1==0 then return 0 else return end
end
if type(x0)=="table" then x0=x0.LastUse or x0.Time or x0.LastUsed end
x0=tonumber(x0)
if not x0 then return end
if x0==0 then return 0 end
if x0>1e12 then x0=x0/1000 end
if x0<1000000000 or x0>b0+10 then return end
w0.knownUntil=i8+x0
return math.max(0,math.ceil(w0.knownUntil-b0))
end
local function Ec(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function j8(t,b0)
if type(t)~="table" then return end
local K1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local Y0=tonumber(t.TimerStart or t.StartTime or t.Start)
local x3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not K1 and Y0 and x3 then K1=Y0+x3 end
if K1 and K1>b0 and K1<b0+86400 then return K1 end
if Y0 and x3 and Y0>0 and Y0<1000000000 and x3>0 and x3<=86400 then
local k8=workspace:FindFirstChild("ServerTime")
local t0=k8 and tonumber(k8.Value)
if t0 and t0>=Y0 and t0<Y0+x3 then return b0+Y0+x3-t0 end
end
end
local function Ff(w1,b0)
local D1={}
for c0 in pairs(b1) do
local o0=c0.." Boost"
local p0=type(w1.FieldBoosts)=="table" and w1.FieldBoosts[c0]
local l8=w1.ActiveBuffs or w1.Buffs
local K1=j8(p0,b0) or j8(type(l8)=="table" and l8[o0],b0)
if not K1 and g8 then
local V2=Q5(g8,"GetBuffTile",o0)
K1=j8(V2,b0) or j8(V2 and V2.Timer,b0)
end
if K1 then D1[c0]=K1 end
end
return D1
end
local y3={}
local function M3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(Af)
if ok then a0.machineStats=p0 else L2=nil end
a0.readingStats=false
end)
end
local w1=a0.machineStats or {}
local b0=Cc()
local a1=workspace:FindFirstChild("Toys")
local v5=false
for _,w0 in ipairs(ui.stations) do
local o2=a1 and a1:FindFirstChild(w0.name)
local B0=o2 and o2:FindFirstChild("Platform")
w0.pad=B0 and B0:IsA("BasePart") and B0 or nil
local cd=o2 and o2:FindFirstChild("Cooldown")
w0.free=o2 and (w0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not o2:FindFirstChild("CostType") and not o2:FindFirstChild("CostAmount")
w0.left=a8(w0,o2,b0)
w0.sample=os.clock()
v5=v5 or w0.left~=nil
local r0=Ec(w0.left)
if not w0.pad and w0.name~="Wealth Clock" then r0="Thiếu máy"
elseif w0.pad and not w0.free then r0="Bỏ qua"
elseif (w0.left or 0)==0 and (w0.retry or 0)>os.clock() then r0="Thử lại sau"
elseif w0.left==nil then r0=a0.usingStation==w0 and "Đang kiểm tra" or "Cần đến máy" end
n0(w0.clock,r0)
w0.clock.TextColor3=r0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if g0.followBoost then
local ok,l8=pcall(Ff,w1,b0)
if ok then y3=l8 end
end
if a0.boost and (not g0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=N1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..Ec(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not v5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not g0.autoBooster and not g0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function p1(H0)
a0.note=H0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=H0
end
local function P2()
local p2=pg:FindFirstChild("ScreenGui")
local L1=p2 and p2:FindFirstChild("ActivateButton")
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
local U9=0
local function Fc(e)
return g0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not x2:GetFocusedTextBox() and h8(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function Gc(e)
if not Fc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return g0[e.master] and not (e.booster and a0.boost and g0.followBoost)
end
local function V9()
local u1=a0.oneShot
if not u1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
p1("Use All • Đã xác nhận "..u1.ok.."/"..u1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then V9();return end
if a0.usingStation then p1("Đang sử dụng máy, hãy đợi hoàn tất");return end
M3()
local u1={pending={},total=0,ok=0}
local X0=0
for _,e in ipairs(ui.stations) do
if g0[e.key] then X0+=1 end
if Fc(e) then u1.pending[e]=true;u1.total+=1 end
end
if u1.total==0 then
p1(X0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=u1
ui.once.Text="Dừng Use All"
U9=0
end)
local function l2(r)
if U2 or a0.usingStation or os.clock()<U9 then return end
if e2 and a0.autoFarm then return end
if not a0.autoFarm and R9()=="running" then return end
local C0,U1=nil,math.huge
for _,e in ipairs(ui.stations) do
if Gc(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<U1 then C0,U1=e,d end
end
end
if not C0 and a0.oneShot then V9() end
return C0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return l2(r)~=nil
end
local function f2(e)
if x2:GetFocusedTextBox() then return false end
return h8(e)==0
end
function a0.visitStation(h,r)
local e=l2(r)
if not e then return false end
local B0,I2,o5=e.pad,y1,N1[1]
local W9=false
local u1=a0.oneShot
local function m8()
return I2~=y1 or not a0.scriptEnabled or U2 or (e2 and a0.autoFarm)
or a0.oneShot~=u1 or (not u1 and not g0[e.master])
or not g0[e.key] or not B0.Parent or not r.Parent or l0.Character~=r.Parent or h.Health<=0
or o5~=N1[1] or B0.Parent:FindFirstChild("CostType")~=nil or B0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function n8()
if m8() or not Gc(e) or e.pad~=B0 or not f2(e) then return end
local S3=y3
local Hc=os.clock()
G5()
repeat
task.wait(0.2)
if m8() then return end
if e.left and e.left>0 and e.sample>Hc then
W9=true
if e.booster and g0.followBoost then
for c0,K1 in pairs(y3) do
if K1>(S3[c0] or 0)+1 then
a0.boost={name=c0,expires=K1,base=o5,untilTime=os.clock()+K1-Cc()}
p1("Buff • "..c0)
return true
end
end
else
p1("Đã dùng "..e.short)
return true
end
end
until os.clock()-Hc>5
if W9 then
p1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,k2=pcall(n8)
a0.usingStation=nil
if u1 and u1==a0.oneShot then
u1.pending[e]=nil
if ok and k2 then u1.ok+=1 end
if not next(u1.pending) then V9() end
end
U9=os.clock()+1
if not ok then warn("BeeField station",k2) end
if (not ok or not k2) and (not u1 or u1==a0.oneShot or not next(u1.pending)) then
if not m8() or W9 or (u1 and not next(u1.pending)) then e.retry=os.clock()+45 end
if not m8() then p1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local X9 = false
local function o8()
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
X9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
Ge(a0.autoFarm)
end
local function Gf()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function A0(g1,x,y,w,h)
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
local k0=A0(Q2,253,231,237,32)
o0(k0,8,0,82,32,12,"Auto Quest")
local v2=W0(k0,u(139,3),u(94,26),"Danh sách ›")
v2.TextSize=12;v2.BackgroundColor3=e0[3];G0(v2,5)
local z3=A0(Q2,510,-65,338,335)
a0.shade(z3,4,1,90)
a0.rim(z3,0.42)
z3.Visible=false
local Q0=o0(z3,14,4,275,32,15,"Danh sách quest")
local f3=W0(z3,u(302,6),u(28,26),"×")
f3.TextSize=18;G0(f3,5)
local function Ic(on)
z3.Visible=on
v2.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
v2.Activated:Connect(function() Ic(not z3.Visible) end)
f3.Activated:Connect(function() Ic(false) end)
local p1=o0(z3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local s4=Instance.new("ScrollingFrame",z3)
s4.Position=u(10,40);s4.Size=u(318,263);s4.BackgroundTransparency=1
s4.BorderSizePixel=0;s4.ScrollBarThickness=4;s4.CanvasSize=u(0,0)
local w1=A0(Q2,253,99,237,127)
y0.Parent=w1
y0.Position=u(4,2);y0.Size=u(229,19)
y0.TextSize=11;y0.TextTruncate=Enum.TextTruncate.AtEnd
y0.BackgroundTransparency=1
local M0=A0(w1,124,25,1,96);M0.BackgroundColor3=e0[5]
local Hf=e0[6]
local Y9=c(255,208,83)
local If=A0(w1,126,22,108,103)
If.BackgroundColor3=e0[1]
local function p8(x,y,w,i0,Jc)
o0(w1,x,y,w,11,10,i0,Jc==Y9 and Y9 or (x>=126 and e0[6] or Hf))
return o0(w1,x,y+11,w,14,11,"—",Jc)
end
local D4=p8(7,24,114,"Field đã chọn")
local Jf=p8(7,51,114,"Field đang farm",e0[2])
local R0=p8(7,78,114,"Quest đang làm")
local R5=o0(w1,7,112,115,13,10,"P/s —  H/s —",e0[2])
R5.RichText=true
R5.BackgroundTransparency=0
R5.BackgroundColor3=e0[1]
R5.TextXAlignment=Enum.TextXAlignment.Center
G0(R5,4)
R0.Size=u(114,22);R0.TextWrapped=true;R0.TextYAlignment=Enum.TextYAlignment.Top
local Y6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
Y6[i]=p8(131,24+(i-1)*25,104,k,i%2==0 and Y9 or e0[2])
end
local y2,X0,t1,h3={},{},{},{}
a0.questChoices=X0
local S5={"Polar Bear","Bucko Bee","Riley Bee"}
local a3={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function q8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function Z9(v0)
local s3={}
local function o4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=q8(x.Text)
if t~="" then table.insert(s3,t) end
end
end
o4(v0)
for _,x in ipairs(v0:GetDescendants()) do o4(x) end
return s3
end
local function p2() return pg:FindFirstChild("ScreenGui") end
local function Z6(q)
return q.npc~=nil and table.find(S5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local r8,s8,aa
local t8,Z4={},{}
local function ba() aa=true end
local function Kc()
for _,K4 in ipairs(t8) do K4:Disconnect() end
table.clear(t8)
for _,K4 in pairs(Z4) do K4:Disconnect() end
table.clear(Z4)
end
local function L5(v)
ba()
if not Z4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
Z4[v]=v:GetPropertyChangedSignal("Text"):Connect(ba)
end
end
local function Kf(v)
ba()
if Z4[v] then Z4[v]:Disconnect();Z4[v]=nil end
end
G1.Destroying:Connect(Kc)
local function u8()
local m0=p2()
if s8 and r8 and m0 and r8:IsDescendantOf(m0) and not aa then return s8 end
local Lc=m0 and m0:FindFirstChild("Menus")
local ca=Lc and Lc:FindFirstChild("Quests",true)
local a5=ca and (ca:FindFirstChild("Content",true) or ca)
local D1={}
local Mc=a5~=r8
if Mc then
Kc()
r8=a5
s8=nil
if a5 then
t8[1]=a5.DescendantAdded:Connect(L5)
t8[2]=a5.DescendantRemoving:Connect(Kf)
end
end
if not a5 then return D1 end
local da=a5:GetDescendants()
if Mc then for _,v in ipairs(da) do L5(v) end end
local A3={}
for _,x1 in ipairs(da) do
if x1.Name~="TitleBar" and not (x1.Name=="Title" and not x1.Parent:FindFirstChild("TitleBar") and x1.Parent.Name~="TitleBar") then continue end
local A0=x1.Parent
local c0=""
for _,s in ipairs(Z9(x1)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or D1[c0] then continue end
local q={name=c0,tasks={}}
if x1:IsA("GuiObject") then
table.insert(A3,{y=x1.AbsolutePosition.Y,q=q})
end
for _,O0 in ipairs(S5) do if c0:find(O0,1,true) then q.npc=O0 end end
if not q.npc then
local ea=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local a1=ea and workspace:FindFirstChild("NPCs")
if a1 and a1:FindFirstChild(ea) then q.npc=ea end
end
local w1=a0.machineStats
local N0=w1 and type(w1.Quests)=="table" and w1.Quests.Active
if type(N0)=="table" then
for i0,T3 in pairs(N0) do
if type(T3)=="table" and (i0==c0 or T3.Name==c0 or T3.Title==c0) then
for _,O0 in ipairs(S5) do
if T3.NPC==O0 or T3.Giver==O0 then q.npc=O0 end
end
end
end
end
local X1,Nc=0,0
local fa={}
for _,x in ipairs(A0:GetDescendants()) do
if x==x1 or x:IsDescendantOf(x1) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=q8(x.Text):lower():gsub(",","")
if t=="" then continue end
local J0=x.Parent
if J0~=A0 and not fa[J0] then
local v8=table.concat(Z9(J0)," "):lower():gsub(",","")
local _,n=v8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not v8:find("complete!",1,true)) or (n==0 and v8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=v8;fa[J0]=true
end
elseif fa[J0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local k2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(S5) do
if t:find(O0:lower(),1,true) then q.npc=O0;q.ready=true end
end
end
if a or k2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
X1+=1
if k2 then Nc+=1;continue end
local M0=t
if a and not t:find("%a") and x.Parent~=A0 then M0=table.concat(Z9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,M0)
end
end
q.ready=q.ready or (X1>0 and X1==Nc) or c0:lower():find("complete!",1,true)~=nil
D1[c0]=q
end
table.sort(A3,function(a,b)return a.y<b.y end)
if #A3>0 and (#A3==1 or A3[1].y<A3[#A3].y) then
local t4={}
for _,x in ipairs(da) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=q8(x.ContentText or x.Text):lower():gsub(",","")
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
for _,O0 in ipairs(S5) do
if t:find(O0:lower(),1,true) and (not q1.q.npc or q1.q.npc==O0) then
q1.q.npc=O0;q1.q.handIn=true;q1.q.ready=true
end
end
end
local Oc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Oc or t:match("^%d+%s*/") or t=="complete!" then
t4[q1]=t4[q1] or {}
table.insert(t4[q1],{y=y,t=t,action=Oc})
end
end
for q1,y2 in pairs(t4) do
table.sort(y2,function(a,b)return a.y<b.y end)
local a7={}
local Pc,W6=0,0
local X1={}
for _,J0 in ipairs(y2) do
local t=J0.t
if not J0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local C0=24
local f6=""
for _,ga in ipairs(y2) do
local d=math.abs(ga.y-J0.y)
if not ga.action and d<C0 then C0=d;f6=" "..ga.t end
end
t=t..f6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Pc+=1;continue end
if not a then W6+=1 end
if a and not X1[t] then X1[t]=true;table.insert(a7,t) end
end
if q1.q.handIn then table.clear(q1.q.tasks);q1.q.ready=true
elseif #a7==0 and Pc>0 and W6==0 and #q1.q.tasks==0 then
q1.q.ready=true
elseif #a7>0 then
q1.q.ready=false
for _,M0 in ipairs(q1.q.tasks) do
if not X1[M0] and not M0:match("^%d+%s*/") and not M0:find("complete!",1,true) and not M0:match("^collect ") and not M0:match("^defeat ") then
table.insert(a7,M0)
end
end
q1.q.tasks=a7
end
end
end
s8,aa=D1,false
return D1
end
local function k8(sp)
local w8=sp:FindFirstChild("TimerGui",true)
local o0=w8 and w8:FindFirstChild("TimerLabel",true)
if w8 and w8.Enabled and o0 and o0.Visible then
local t=q8(o0.Text)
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
local ha,x8,ia={},{},{}
local S1
local function ja(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local Lf={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function Mf(i3)
local S4=false
local function Qc(E0)
return E0~=nil and (E0==l0 or E0==l0.Character or E0==l0.Name
or tonumber(E0)==l0.UserId or (typeof(E0)=="Instance" and l0.Character and E0:IsDescendantOf(l0.Character)))
end
for _,i0 in ipairs(Lf) do
local T4=i3:FindFirstChild(i0)
if T4 and T4:IsA("ValueBase") then
if not Qc(T4.Value) then return false end
S4=true
end
local v=i3:GetAttribute(i0)
if v~=nil then
if not Qc(v) then return false end
S4=true
end
end
return S4
end
local function Nf(D0)
local b0=os.clock()
local ka={}
for c0,q in pairs(D0) do
if not X0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then ka[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local X2,B3={},{}
local function Rc(c0,f0,n2)
if not f0 or not n2 then return end
if n2==0 then
X2[c0]=X2[c0] or {};X2[c0][f0]=true
else B3[c0]=math.min(B3[c0] or math.huge,n2) end
end
local a1=workspace:FindFirstChild("MonsterSpawners")
local y8
for id,f0 in pairs(a3) do
local A1=ja(id)
local sp=a1 and a1:FindFirstChild(id)
local n2=sp and k8(sp)
if n2 and n2>0 then
ha[id]=b0+n2
x8[id]=nil
elseif ha[id] then
n2=math.max(0,math.ceil(ha[id]-b0))
end
if n2 and n2>0 then Rc(A1,f0,n2) end
if not ka[A1] then x8[id]=nil;continue end
if (n2 and n2>0) or x8[id] or (ia[id] or 0)>b0 or (t1[f0] or 0)>b0 then continue end
if S1 and S1.id==id then
if b0-S1.start>75 then ia[id]=b0+90 else y8=S1 end
elseif not y8 and b1[f0] then
y8={id=id,field=f0,start=b0}
end
end
S1=y8
if S1 then S1.quest=ka[ja(S1.id)] end
for _,i3 in ipairs(y4:GetChildren()) do
local s0=G7(i3)
if s0 and Mf(i3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if i3.Name:lower():find(c0,1,true) then
local f0=j5(s0)
Rc(c0,f0,0)
end
end
end
end
if S1 and X2[ja(S1.id)] then S1=nil end
return X2,B3
end
function a0.checkSpawn(h,r,f0)
if not a0.autoQuest or not S1 or S1.field~=f0 then return false end
local p=S1
local a1=workspace:FindFirstChild("MonsterSpawners")
local sp=a1 and a1:FindFirstChild(p.id)
local q0=b1[f0].pos
if sp then
local s0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if s0 then q0=s0.Position end
end
local Sc=q0-r.Position
local d=Vector3.new(Sc.X,0,Sc.Z).Magnitude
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
if sp then x8[p.id]=true else ia[p.id]=os.clock()+90 end
S1=nil
end
end
return true
end
local Of={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function Tc(t)
local f0
for f in pairs(b1) do
if t:find(f:lower(),1,true) and (not f0 or #f>#f0) then f0=f end
end
return f0
end
local function Pf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local f0=Tc(t)
if f0 then
local i,j=t:find(f0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local v3={}
for Qf in t:gmatch("%a+") do
local id=Of[Qf]
if id then v3[tostring(id)]=true end
end
return f0 or N1[1] or "Sunflower Field",v3
end
local function Uc(D0,X2,B3,b0)
local b7={}
local la,j1={},{}
local z8,t3={},nil
local ma=false
local j3,m1
local function na(f0,t,oa)
if not f0 or not b1[f0] or (t1[f0] or 0)>b0 then return end
la[f0]=(la[f0] or 0)+oa
j1[f0]=j1[f0] or {}
table.insert(j1[f0],t)
if not z8[f0] or oa>z8[f0].weight then z8[f0]={name=t3,weight=oa} end
end
for c0,q in pairs(D0) do
if not X0[c0] then continue end
t3=c0
if q.ready and q.npc and (t1[q.npc] or 0)<=b0 then m1=m1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,A1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(A1,1,true) and not (A1=="rhino beetle" and t:find("rhino")) then continue end
for f0 in pairs(X2[A1] or {}) do na(f0,t,3) end
if B3[A1] and (not j3 or B3[A1]<j3.time) then j3={name=A1,time=B3[A1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local f0,v3=Pf(t)
if f0 then
b7[f0]=b7[f0] or {}
for k in pairs(v3) do b7[f0][k]=true end
na(f0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local f0=Tc(t)
if not f0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then f0="Rose Field"
elseif t:find("blue pollen") then f0="Pine Tree Forest"
elseif t:find("white pollen") then f0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then ma=c0 end
end
na(f0,t,1)
end
end
end
local C0,V1=nil,0
for f0,n in pairs(la) do
if n>V1 or (n==V1 and f0==a0.questField) then C0,V1=f0,n end
end
a0.questPetals=nil
if C0 and b7[C0] then
local v3=b7[C0]
local i0=C0
for i=1,11 do if v3[tostring(i)] then i0..=":"..i end end
a0.questPetals={field=C0,colors=v3,key=i0,mode=next(v3) and 3 or 1}
end
if C0 then table.sort(j1[C0]) elseif ma then return N1[1],"general",m1,j3,ma end
return C0,C0 and table.concat(j1[C0],"|"),m1,j3,C0 and z8[C0].name
end
local function Vc(D0)
for c0,q in pairs(D0) do
local g2=q.npc and h3[q.npc]
if not g2 or not Z6(q) then continue end
if os.clock()>g2.expires then h3[q.npc]=nil;continue end
if (not D0[g2.old] and not g2.before[c0]) or (c0==g2.old and g2.removed and not q.ready) then
X0[g2.old]=nil;X0[c0]=true;h3[q.npc]=nil
end
end
end
local function Rf(D0)
for _,O0 in ipairs(S5) do
local Wc=O0..":"
local c7
for c0,q in pairs(D0) do
if q.npc==O0 and Z6(q) then
if c7 then c7=nil;break end
c7=c0
end
end
if c7 then
local j2={}
for c0,on in pairs(X0) do
if on and not D0[c0] and c0:sub(1,#Wc)==Wc then table.insert(j2,c0) end
end
if #j2>0 then
for _,c0 in ipairs(j2) do X0[c0]=nil end
X0[c7]=true
h3[O0]=nil
end
end
end
end
local y3,m1,x0,w3={},nil,nil,0
local d7,pa,Xc
local function M3()
if a0.talking then return end
local D0=u8()
y3=D0
a0.plannedQuest=nil
a0.questPetals=nil
Vc(D0)
Rf(D0)
local h1=0
for c0 in pairs(D0) do if X0[c0] then h1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and z3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Xc~=D0 or not d7 then
Xc=D0
local q4={}
for c0 in pairs(D0) do table.insert(q4,c0) end
table.sort(q4,function(a,b)
if (X0[a]==true)~=(X0[b]==true) then return X0[a]==true end
return a<b
end)
local i0=tostring(h1).."|"..table.concat(q4,"\n")
if d7~=i0 then
for c0,b in pairs(y2) do if not D0[c0] then b:Destroy();y2[c0]=nil end end
for i,c0 in ipairs(q4) do
local b=y2[c0]
if not b then
b=W0(s4,u(0,0),u(310,34),"")
y2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;G0(b,5)
b.Activated:Connect(function()
X0[c0]=not X0[c0] or nil
d7=nil
if not X0[c0] and y3[c0] and Z6(y3[c0]) then h3[y3[c0].npc]=nil end
a0.questField=nil;m1=nil;x0=nil;table.clear(t1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=X0[c0] and e0[3] or e0[4]
b.Text=(X0[c0] and "  ✓  " or "  ○  ")..c0
end
Q0.Text="Danh sách quest  ·  "..h1.."/"..#q4
s4.CanvasSize=u(0,#q4*38)
d7=i0
end
end
end
if not a0.autoQuest or not a0.autoFarm or h1==0 then
m1=nil;a0.questField=nil;x0=nil
n0(p1,not next(D0) and "Mở Quests trong game để đồng bộ" or h1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if U2 or e2 or a0.talking then
if U2 or e2 then p1.Text="Đợi nộp phấn và Balloon" end
w3=os.clock();return
end
if pa and pa(D0) then return end
for c0,q in pairs(D0) do
if X0[c0] and q.ready and q.npc and (t1[q.npc] or 0)<=os.clock() then
if not m1 then y1+=1;z0.stopPatrol() end
m1=q;a0.questField=nil;x0=nil
n0(p1,"Chờ tới NPC • "..q.npc)
return
end
end
local X2,B3=Nf(D0)
if S1 then
a0.questField=S1.field;m1=nil;x0=nil
a0.plannedQuest=S1.quest
n0(p1,"Dò • "..S1.id)
return
end
local b0=os.clock()
local f0,e7,O0,j3,Yc=Uc(D0,X2,B3,b0)
if f0 and (e7~=x0 or f0~=a0.questField) then x0=e7;w3=b0 end
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
if f0 and (not m0 or not b1[f0] or not Z1(m0.Position,b1[f0])) then w3=b0 end
if f0 and e7~="general" and b0-w3>90 then
t1[f0]=b0+120
f0,e7,O0,j3,Yc=Uc(D0,X2,B3,b0)
x0=e7;w3=b0
end
a0.questField=f0;m1=O0
a0.plannedQuest=f0 and Yc or nil
local Zc=N1[1] or "Chọn field dự phòng"
n0(p1,O0 and ("Trả • "..O0.npc) or (f0 and ("Quest → "..f0) or ("Dự phòng • "..Zc)))
if j3 and not O0 and not f0 then p1.Text=string.format("%s %d:%02d · %s",j3.name,math.floor(j3.time/60),j3.time%60,f0 or Zc) end
end
local v=Vector3.new
local qa={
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
local function Sf(W1,p)
local d1,v1=1,math.huge
for i=2,#W1 do
local a=W1[i-1]
local d=W1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local ad=p-(a+d*t)
local V1=ad.Magnitude+math.abs(ad.Y)
if V1<v1 then v1=V1;d1=i end
end
return d1,v1
end
local function Tf(h,r,q0,j0)
local Uf=os.clock()+6
local bd=0
local dd=-math.huge
while not j0() and os.clock()<Uf do
local p=r.Position
if math.abs(p.X-q0.X)>6 then return false end
local z2=h.FloorMaterial~=Enum.Material.Air
if p.Y>=q0.Y-1 and math.abs(p.Z-q0.Z)<4 then return true end
h:MoveTo(q0)
if z2 and p.Y<q0.Y-1 and os.clock()>bd and p.Y>dd+1 then
dd=p.Y;bd=os.clock()+0.5;h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end
local function ed(q,h,r,j0,D1)
local W1=qa[q.npc]
if not W1 then return true end
local d1,w2=Sf(W1,r.Position)
if not D1 and (w2>13 or d1==2 and (r.Position-W1[1]).Magnitude<14) then
n0(y0,"Đến cửa • "..q.npc)
if not H1(h,r,W1[1],j0,3,false) then return false end
d1=2
elseif D1 then
if w2>24 then return false end
if (r.Position-W1[#W1]).Magnitude<21 then d1=#W1 else d1-=1 end
end
local Vf=D1 and -1 or 1
for i=d1,D1 and 1 or #W1,Vf do
if j0() then return false end
n0(y0,(D1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#W1)
local q0=W1[i]
local ok=false
for E5=1,2 do
if j0() then return false end
if not D1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=Tf(h,r,q0,j0)
else
ok=H1(h,r,q0,j0,2.5,true,true)
end
if ok then break end
if not j0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function N0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and X0[q.name] and not e2 and not U2
end
local function Wf(h,r,B0,j0)
if (r.Position-B0.Position).Magnitude<7 then return true end
if g0.air and r.Position.Y<95 then a0.airTravel(h,r,B0.Position,"Polar Bear",j0) end
if j0() then return false end
if r.Position.Y<60 then
if not H1(h,r,WP.cong_15,j0,4,false) then
for _,p in ipairs({WP.dau_cau_thang_strawberry,WP.giua_cau_thang_strawberry,WP.cong_15}) do
if j0() or not H1(h,r,p,j0,3,false,true) then return false end
end
end
end
if r.Position.Y<111 then
if not H1(h,r,WP.chan_doc_mountain,j0,4,false) then return false end
if not H1(h,r,WP.giua_doc_mountain,j0,3,true,true) then return false end
end
if r.Position.Z< -162 and not H1(h,r,WP.giua_doc_mountain_2,j0,3,false,true) then return false end
if r.Position.Z< -130 and not H1(h,r,WP.giua_doc_mountain_3,j0,3,false,true) then return false end
if r.Position.Z< -100 and not H1(h,r,WP.giua_doc_mountain_4,j0,3,false,true) then return false end
return H1(h,r,B0.Position,j0,3,false,true)
end
local function sa(T1,O0)
if not T1 or not T1:IsA("GuiObject") or not T1.Visible then return end
local f2,k3,o1
local t4={}
for _,v in ipairs(T1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local v0=v
while v0 and v0~=T1 and (not v0:IsA("GuiObject") or v0.Visible) do v0=v0.Parent end
if v0~=T1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==O0:lower():gsub("^gifted ","") then k3=true end
if t:lower():find("click to continue",1,true) then
f2=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then o1=true end
table.insert(t4,t)
end
end
if #t4==0 and not f2 then return end
local i2=T1:FindFirstChild("ButtonOverlay") or T1:FindFirstChild("ButtonOverlay",true)
if i2 and (not i2:IsA("GuiButton") or not i2.Visible) then i2=nil end
return T1,k3 and not o1 and (f2 or i2),table.concat(t4,"\n"),k3,i2
end
local f7,T5=nil,0
local function A8(m0,O0)
if not m0 then return end
local B8=m0:FindFirstChild("NPC")
local d,p,M0,m,o=sa(B8,O0)
if m and p then return d,p,M0,m,o end
if f7 and f7.Parent then
local v0=f7
while v0 and v0:IsA("GuiObject") and v0.Visible do
local O1,U0,U3,ok,i2=sa(v0,O0)
if ok and U0 then return O1,U0,U3,ok,i2 end
v0=v0.Parent
end
end
if (B8 and B8:IsA("GuiObject") and not B8.Visible and not a0.talking) or not m0.GetDescendants or os.clock()<T5 then return d,p,M0,m,o end
T5=os.clock()+1.2
for _,v in ipairs(m0:GetDescendants()) do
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
local O1,U0,U3,ok,i2=sa(v0,O0)
if ok then
f7=v0
return O1,U0,U3,ok,i2
end
v0=v0.Parent
end
f7=v.Parent
d=d or v.Parent
end
return d,p,M0,m,o
end
local function Xf(T1,f2,i2,E5,O0,Q1)
if not B2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local fd=game:GetService("GuiService"):GetGuiInset()
dx,dy=fd.X or 0,fd.Y or 0
end)
local function ta(x,y)
for _,U5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if U5==T1 or U5:IsDescendantOf(T1) then return true end
if U5.Active or U5:IsA("GuiButton") or U5:IsA("TextBox") then
return false,"Vướng "..U5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function gd(F1)
if not F1 or F1.AbsoluteSize.X<1 or F1.AbsoluteSize.Y<1 then return end
local p=F1.AbsolutePosition+F1.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,b5=ta(x,y)
if ok then
if E5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and b5=="Chưa khớp tọa độ" then
local Yf,ua=ta(x+dx,y+dy)
if Yf then return x+dx,y+dy,x+dx,y+dy end
b5=ua
end
return nil,b5
end
local d1=(E5~=1 and i2) or f2
local x,y,mx,my=gd(d1)
if not x and i2 and i2~=f2 then
local ax,ay,bx,by=gd(d1==f2 and i2 or f2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() B2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or x2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,ua=ta(x,y)
if not ok then return false,ua end
local X2,L1,R0,k3=A8(p2(),O0)
if R0~=Q1 or X2~=T1 or not k3 or not L1 then return false,"UI đã đổi" end
B2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
B2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function hd(q,h,r)
local O5,_,_,k3=A8(p2(),q.npc)
local g7=O5 and k3
local a1=workspace:FindFirstChild("NPCs")
local O0=a1 and a1:FindFirstChild(q.npc)
local B0=O0 and O0:FindFirstChild("Platform")
if B0 and not B0:IsA("BasePart") then B0=nil end
if not g7 and not B0 then p1.Text="Thiếu bệ • "..q.npc;return end
local E3=os.clock()+120
local A2=g7
local c5
local function j0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not X0[q.name]
or not r.Parent or l0.Character~=r.Parent or h.Health<=0 then return true end
if A2 then return false end
return not N0(q) or (not g7 and not B0.Parent) or os.clock()>E3
end
local function r0(U3)
n0(p1,U3)
n0(y0,U3)
end
r0("Đến bệ • "..q.npc)
if g7 then
r0("Tiếp tục thoại • "..q.npc)
elseif O5 then
n0(p1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not Wf(h,r,B0,j0) then return end
elseif qa[q.npc] then
if (r.Position-B0.Position).Magnitude>=7 then
if not ed(q,h,r,j0,false) or j0() then return end
if not H1(h,r,B0.Position,j0,3,true,true) then return end
end
elseif not x9(h,r,{},B0.Position,"Trả quest • "..q.npc,j0) then return end
if j0() then return end
if not g7 then r0("Kiểm tra E • "..q.npc) end
E3=os.clock()+40
local d5=Z6(q)
local S3={}
for c0 in pairs(u8()) do S3[c0]=true end
local V3,va,jd=0,0,false
local wa=false
local xa,C8,e5=nil,0,0
while not j0() do
task.wait(0.35)
if j0() then return end
if x2:GetFocusedTextBox() then r0("Đang nhập chữ");continue end
local m0=p2()
if not m0 then c5=nil;r0("Chờ ScreenGui");continue end
local L1=m0:FindFirstChild("ActivateButton")
local r1=L1 and L1:FindFirstChild("TextBox",true)
local T1,f2,Q1,k3,i2=A8(m0,q.npc)
if A2 and not T1 then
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
A2=false
if j0() then return end
end
if T1 then
A2=true
c5=nil
E3=os.clock()+40
if not k3 then
r0("Chờ đóng hội thoại khác")
continue
end
if V3==0 then
V3=1
if d5 then h3[q.npc]={old=q.name,before=S3,expires=os.clock()+120} end
end
if d5 and h3[q.npc] then h3[q.npc].expires=os.clock()+120 end
va=os.clock()+1
if Q1~=xa then
r0("Đọc thoại • "..q.npc)
xa,C8,e5=Q1,os.clock()+0.2,0
continue
end
if not f2 then r0("Chờ nút • "..q.npc);continue end
if e5>=3 then
r0("Thử lại thoại • "..q.npc)
if os.clock()<C8+2 then continue end
e5=0
end
if os.clock()>=C8 then
local ok,kd,b5=pcall(Xf,T1,f2,i2,e5,q.npc,Q1)
if ok and kd then
e5+=1
r0("Click "..e5.." • "..q.npc)
elseif not ok then
r0("Lỗi click • "..q.npc)
warn("BeeField NPC click",kd)
e5+=1
else
r0(b5.." • "..q.npc)
end
C8=os.clock()+1.5
end
elseif not B0 or not B0.Parent or (r.Position-B0.Position).Magnitude>=8 then
return
elseif os.clock()>va then
xa=nil
local D0=u8()
if V3>0 then
if not d5 and not D0[q.name] then return end
if d5 then
local g2=h3[q.npc]
if not D0[q.name] and g2 then g2.removed=true end
for c0,ya in pairs(D0) do
if ya.npc==q.npc and Z6(ya) and ((not S3[c0] and not D0[q.name]) or
(c0==q.name and g2 and g2.removed and not ya.ready)) then
r0("Đã nhận • "..q.npc)
return
end
end
if wa then
r0("Chờ quest mới • "..q.npc)
continue
end
if not D0[q.name] then
r0("Nhận tiếp • "..q.npc)
end
end
if D0[q.name] or not d5 then
r0("Chưa thấy thoại • "..q.npc)
if V3>=2 or jd or not D0[q.name] or not D0[q.name].ready then continue end
if not r1 or not L1.Visible or not r1.Text:lower():find("talk") then continue end
jd=true;V3=0
end
end
if not L1 or not L1.Visible then r0("Chờ nút E • "..q.npc);continue end
local H0=r1 and r1.Text:lower() or ""
if not H0:find(q.npc:lower(),1,true) and L1.GetDescendants then
for _,v in ipairs(L1:GetDescendants()) do
if v:IsA("TextLabel") or v:IsA("TextButton") then
local E0=v.ContentText:lower()
if v.Visible and E0:find(q.npc:lower(),1,true) then H0=E0;break end
end
end
end
if not H0:find(q.npc:lower(),1,true) then r0("Chưa đúng E • "..q.npc);continue end
if not H0:find("talk") or H0:find("buy") or H0:find("cost") then return end
if V3>=2 then r0("Chờ quest mới • "..q.npc);continue end
if V3==0 then
if not D0[q.name] or not D0[q.name].ready then return end
if d5 then h3[q.npc]={old=q.name,before=S3,expires=os.clock()+120} end
end
wa=V3>0 and d5
r0((wa and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
A2=true;c5=nil
G5();V3+=1;va=os.clock()+2
end
end
end
local h7={}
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
local ok,W2=pcall(hd,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and X0[q.name]
and r.Parent and l0.Character==r.Parent and h.Health>0 do
local m0=p2()
local O1=m0 and m0:FindFirstChild("NPC")
if not O1 or not O1:IsA("GuiObject") or not O1.Visible then break end
n0(p1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,W2=pcall(hd,q,h,r)
end
local za=false
local Zf,i7=pcall(u8)
if Zf then
local g2=h3[q.npc]
za=(not i7[q.name] and (next(i7)~=nil or (g2 and g2.removed))) or
(g2 and g2.removed and i7[q.name] and not i7[q.name].ready)
end
if za and qa[q.npc] and N0(q) and l0.Character==r.Parent and h.Health>0 then
local E3=os.clock()+45
local function ag()
return not N0(q) or not r.Parent or l0.Character~=r.Parent or h.Health<=0 or os.clock()>E3
end
local cg,k2=pcall(ed,q,h,r,ag,true)
if not cg or not k2 then p1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if za then
h7[q.name]=nil
t1[q.npc]=nil
Vc(i7)
pcall(M3)
elseif N0(q) then
h7[q.name]=(h7[q.name] or 0)+1
if h7[q.name]>=3 then
h7[q.name]=nil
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
pa=function(D0)
if a0.talking then return true end
local m0=p2()
for c0,q in pairs(D0) do
if not X0[c0] or not q.ready or not q.npc then continue end
local T1,_,_,k3=A8(m0,q.npc)
if not T1 or not k3 then continue end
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
local _,I3=b3(k0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then o8() end
if not on then a0.questPetals=nil;a0.questField=nil;m1=nil;x0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) d7=nil;I3(on) end
task.spawn(function()
local N2=a0.formatAmount
local function ld(H0)
local f8,dg=H0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local E0=tonumber(f8)
if E0 then return E0*(({k=1e3,m=1e6,b=1e9,t=1e12})[dg] or 1) end
end
local u4,T5={},0
local j7,k7,m2=nil,{},{}
local function Aa()
for _,v in ipairs(m2) do v:Disconnect() end
table.clear(m2);k7={};table.clear(u4);j7=nil
end
G1.Destroying:Connect(Aa)
local function md(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then k7[v]=true end
end
local function eg(m0,b0)
if not m0 then if j7 then Aa() end;return end
if not m0.Enabled then return end
if m0~=j7 then
Aa()
j7=m0;T5=0
m2[1]=m0.DescendantAdded:Connect(md)
m2[2]=m0.DescendantRemoving:Connect(function(v) k7[v]=nil end)
for _,v in ipairs(m0:GetDescendants()) do md(v) end
end
if (not u4[1] or not u4[2]) and b0>=T5 then
T5=b0+1
local nd=m0.AbsoluteSize.X/2
for v in pairs(k7) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-nd)>370 then continue end
if ld(v.ContentText) then
local z1=d0.X+v.AbsoluteSize.X/2<nd and 2 or 1
u4[z1]=v
end
end
end
local function Q5(i)
local v=u4[i]
if not v or not v:IsDescendantOf(m0) then u4[i]=nil;if not m2[1] then j7=nil end;return nil end
local v0=v
while v0 and v0~=m0 do
if v0:IsA("GuiObject") and not v0.Visible then return 0 end
v0=v0.Parent
end
return ld(v.ContentText) or 0
end
if a0.eco and u4[1] and u4[2] and m2[1] then
for _,c in ipairs(m2) do c:Disconnect() end
table.clear(m2)
k7={}
end
return Q5(1),Q5(2)
end
local at=os.clock()
local V5,W5
local od,pd,Ba,Ca=0,0,0,0
local qd
while a0.scriptEnabled do
local b0=os.clock()
local rd=a0.autoFarm and not U2 and not a0.usingStation
local F1=rd and not e2 and not a0.talking and a0.field()
local V0=F1 and l0.Character
local m0=V0 and V0:FindFirstChild("HumanoidRootPart")
local K0=m0 and V0:FindFirstChildOfClass("Humanoid")
local f0=K0 and K0.Health>0 and Z1(m0.Position,b1[F1]) and F1
if f0 and f0==qd then
local P5=b0-at
if V5 then od+=V5*P5; Ba+=P5 end
if W5 then pd+=W5*P5; Ca+=P5 end
end
qd=f0
at=b0
if a0.updateStats then a0.updateStats() end
V5,W5=eg(p2(),b0)
if V5 then a0.peakPollen=math.max(a0.peakPollen or 0,V5) end
if W5 then a0.peakHoney=math.max(a0.peakHoney or 0,W5) end
if not a0.minimized and a0.activeTab=="farm" then
local l7
if rd and a0.autoQuest then
if a0.talking then l7=a0.dialogQuest
elseif not e2 and a0.questField and not m1 then l7=a0.plannedQuest end
end
n0(D4,N1[1] or "Chưa chọn")
n0(Jf,f0 or "Không farm")
n0(R0,l7 and X0[l7] and l7 or "Không làm")
n0(R5,'P/s '..N2(V5)..'  <font color="#FFD053">H/s '..N2(W5)..'</font>')
n0(Y6[1],N2(Ba>0 and od/Ba))
n0(Y6[2],N2(Ca>0 and pd/Ca))
n0(Y6[3],N2(a0.peakPollen));n0(Y6[4],N2(a0.peakHoney))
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
Gf()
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
local _,f=j5(r)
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
if not X9 then
X9 = true
bc(K0, u0)
end
if e2 then
if U2 then continue end
U2 = true
local fg=b1[a0.field()]
local I2=y1
task.spawn(function()
local ok, W2 = pcall(function()
local c2 = l0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local C3 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not C3 or C3.Health <= 0 then return end
local P7,g4,gg=a0.bagTrip(h2,C3,fg)
local function sd()
return I2~=y1 or not a0.autoFarm or not a0.scriptEnabled or l0.Character~=c2 or not h2.Parent or C3.Health<=0
end
if not g4(sd) then return end
local H2 = l0:FindFirstChild("SpawnPos")
if not H2 or (H2.Value.Position - A6).Magnitude < 1 then
bc(C3, h2)
H2 = l0:FindFirstChild("SpawnPos")
if not H2 or (H2.Value.Position - A6).Magnitude < 1 then
n0(y0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local F0 = H2.Value.Position
local function X5()
return sd() or P7() or (not e2 and not g0.balloon)
end
if X5() then return end
local function hg()
local c = l0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - F0).Magnitude <= 50 then return {} end
local td = Za(h) or (#N1 > 0 and a0.field() or nil)
return td and Me(td, h.Position) or {}
end
a0.airTravel(C3,h2,F0,"Hive",X5)
if X5() then return end
if not x9(C3,h2,hg(),F0,"🍯 Full → về hive",X5) then return end
if X5() or (h2.Position-F0).Magnitude>8 then return end
gg()
C3:MoveTo(h2.Position)
local ig=8
local jg  = 8
local kg = 6
local lg     = 3
local ud = z4.Value
local D8 = 0
local vd  = jg
local Da    = 0
n0(y0,"Đang nộp phấn...")
task.wait(0.25)
if X5() then return end
if R9()~="running" then G5() end
local m7,e1
local wd=os.clock()
while task.wait(0.25) do
if I2~=y1 or not a0.scriptEnabled or not a0.autoFarm or l0.Character~=c2
or not h2.Parent or C3.Health<=0 then return end
if (h2.Position-F0).Magnitude>ig+2 then
m7=nil
C3:MoveTo(F0)
n0(y0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local X4=z4.Value
local T2
if g0.balloon then T2=yc(F0) end
local k2
k2,m7=zf(X4,g0.balloon,T2,b0,m7)
if k2 then
e2=false
n0(y0,"Đã nộp xong • Quay lại ruộng")
break
end
local j1=X4<ud or (T2 and e1 and T2<e1)
ud,e1=X4,T2
if j1 then
D8=0; Da=0; vd=kg
else
D8+=0.25
end
local o0="Phấn "..math.floor(X4)
if g0.balloon then
o0..="  •  Balloon "..(T2 and tostring(T2) or "chưa đọc được")
if m7 then o0..="  •  Xác nhận hết" end
end
n0(y0,o0)
if not m7 and D8>=vd and b0-wd>=8 then
local f2=R9()
if f2=="start" or (X4>0 and f2==nil and Da<lg) then
G5(); wd=b0; Da+=1; D8=0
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
if a0.field() ~= ec then
ec = a0.field();S7=true;a0.middleRoot=nil
z0.reset()
table.clear(u5)
table.clear(F4)
end
local I0, i1 = ac()
if not Z1(u0.Position,i1) then I0=nil end
if I0 then a0.middleRoot=nil end
if I0 and a0.checkSpawn(K0,u0,I0) then continue end
if not I0 then
local Y2, Ea = ac()
if not Y2 then
n0(y0,"Không tìm thấy field")
continue
end
if Z1(u0.Position, Ea) then continue end
local B6   = Ea.pos
local S2 = function() return not a0.autoFarm or e2 or a0.field()~=Y2 end
if Y2~="Pepper Patch" or a0.middleRoot~=u0 or a0.middleTrip~=y1 then
a0.airTravel(K0,u0,B6,Y2,S2)
end
if S2() or not u0.Parent or K0.Health<=0 then continue end
if Z1(u0.Position,Ea) then z0.reset();continue end
if a0.route35(K0,u0,Y2,B6,S2) or S2() then continue end
if (Y2=="Pepper Patch" or Y2=="Coconut Field") and (u0.Position.Y<66 or u0.Position.Z<423 or a0.middleRoot==u0) then task.wait(0.35);continue end
local S0      = nil
local Fa = Za(u0)
if Fa and Fa ~= Y2 then
S0 = Ke(Fa, Y2, u0.Position)
end
if not S0 then
S0 = Le(Y2, u0.Position)
end
x9(K0, u0, S0, B6,
"→ Đến field: " .. Y2, S2,Y2=="Stump Field")
continue
end
if z0.step(K0,u0,i1) then z0.stopPatrol(); continue end
af(K0, u0, i1, I0)
if not a0.autoFarm or e2 or a0.field()~=I0 or not u0.Parent or K0.Health<=0 then z0.stopPatrol();continue end
local F1, c0, Ga = e8(u0, i1, nil)
if not F1 then
n0(y0,"[" .. I0 .. "] Đang di chuyển trong ruộng")
z0.patrol(K0,u0,i1)
continue
end
z0.stopPatrol()
local I2=y1
local xd,Ha,I4=os.clock()+0.05,0,0
local e1,C0,j1,yd,zd
local function N4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local F3=math.clamp(K0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local q0=Vector3.new(q.X+dx*F3,d0.Y,q.Z+dz*F3)
if not Z1(q0,i1) or not z0.safe(d0,q0) then q0=q end
K0:MoveTo(q0)
yd,zd=q,b0
end
local function E8(t,n,Y1)
F1,c0,Ga=t,n,Y1
I4=os.clock()
Ha=I4+0.1
e1,C0,j1=u0.Position,math.huge,I4
N4(e1,t.Position,I4)
n0(y0,"["..I0.."] "..n..(Y1 and " ?" or ""))
end
E8(F1,c0,Ga)
while a0.scriptEnabled do
Z2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or y1~=I2 or e2
or a0.field()~=I0 or not u0.Parent or K0.Health<=0 or l0.Character~=V0 then break end
if a0.stationDue(u0) then break end
local b0=os.clock()
local d0=u0.Position
if not Z1(d0,i1) then break end
local F8=not j4.allowed(F1,b0)
local k4,G8=false,false
if not F8 then
local q=F1.Position
local dx,dz=d0.X-e1.X,d0.Z-e1.Z
local D5=dx*dx+dz*dz
local u=1
if D5>0.0001 and D5<400 then
u=math.clamp(((q.X-e1.X)*dx+(q.Z-e1.Z)*dz)/D5,0,1)
end
local x,z=e1.X+u*dx-q.X,e1.Z+u*dz-q.Z
local y=e1.Y+u*(d0.Y-e1.Y)-q.Y
local E1=x*x+z*z
k4=E1+y*y<16 or (E1<2.25 and math.abs(y)<5)
G8=not Z1(q,i1) or not z0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<C0-0.4 then C0,j1=d,b0 end
if not k4 and not G8 and b0-zd>=0.14 and
((yd-q).Magnitude>1.5 or b0-j1>=0.14) then N4(d0,q,b0) end
end
e1=d0
local Ad=b0-I4>He or b0-j1>0.38
local H8=F8 or k4 or G8 or Ad
if F8 or k4 then
if k4 then j4.mark(F1,true) end
z0.tokenTurn()
end
if Ad and not (F8 or k4 or G8) then j4.mark(F1,false) end
local n7
if H8 or b0>=xd then
xd=b0+0.05
if z0.step(K0,u0,i1,H8 and F1 or nil) then break end
n7=z0.preferred
end
if not H8 and n7 and n7[1]~=F1 then
E8(n7[1],n7[2],true)
elseif H8 then
local t,n,p=e8(u0,i1,F1)
if not t then
n0(y0,"["..I0.."] Đang di chuyển trong ruộng")
z0.patrol(K0,u0,i1)
break
end
E8(t,n,p)
elseif not Ga and b0>=Ha then
Ha=b0+0.1
local t,n,p=e8(u0,i1,F1)
if t and p then E8(t,n,p) end
end
end
end
end)
b4.MouseButton1Click:Connect(o8)
a0.connect(x2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or x2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then o8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local Q1=a0.statsPage
local u=UDim2.fromOffset
local I8=Color3.fromRGB(255,208,83)
local J8=Color3.fromRGB(110,215,137)
local mg=Color3.fromRGB(255,93,69)
local function r1(x,y,w,h,c)
local b=Instance.new("Frame",Q1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function o3(x,y,w,t,c,og)
local b=h6(Q1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=og and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local v4={}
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
v4[#v4+1]=o3(x+150,y,79,"—",(j==3 and e0[2] or I8),true)
end
end
local K8,Ia={},{}
for i,y in ipairs({76,170}) do
local bg=r1(9,y,482,89,e0[1])
G0(bg,6)
o3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and I8 or J8)
Ia[i]=o3(245,y+2,237,"",nil,true)
for k=0,2 do
local M0=r1(18,y+21+24*k,464,1,e0[5])
M0.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
o3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
K8[i]={}
end
local Y5=1
function a0.resizePlots()
Y5=1+(a0.eco or 0)
local u3=120/Y5
for i=1,2 do
local J0=K8[i]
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
local function F7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local N2=a0.formatAmount
local L8={}
for i=1,120 do L8[i]={id=-1} end
local Y0=os.clock()
local Z0,Bd,Cd=Y0,0,Y0
local g5=x7:FindFirstChild("Honey")
local e1=g5 and g5.Value
local Ja,Dd,h1=0,0,0
local J1,Ed,d1,B1,Ka={},{},1,0,0
local function qg(id)
local o7=0
for _,b in ipairs(L8) do
if b.id>=0 and b.id>id-120 then o7=math.max(o7,b.gain/b.time) end
end
n0(Ia[1],"Đỉnh  "..N2(o7).."/s")
n0(Ia[2],"100%")
local u3=120/Y5
for j=1,u3 do
local F5,Fd,La=0,0,0
for k=1,Y5 do
local n=id-120+(j-1)*Y5+k
local b=L8[n%120+1]
if n>=0 and b.id==n then
F5=math.max(F5,b.gain/b.time)
Fd+=b.fill
La+=b.time
end
end
for i=1,2 do
local r=i==1 and (o7>0 and F5/o7 or 0) or (La>0 and Fd/La or 0)
local x1=K8[i][j]
if not x1 then
local x=math.floor((j-1)*464/u3)
local w=math.floor(j*464/u3)-x
local s0=r1(18+x,145+(i-1)*94,w,0,J8)
s0.AnchorPoint=Vector2.new(0,1)
x1={b=s0,w=w}
K8[i][j]=x1
end
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if x1.h~=h then
x1.b.Size=u(x1.w,h)
x1.h=h
x1.b.BackgroundColor3=i==1 and (r>=0.7 and I8 or J8) or (r>=0.85 and mg or r>=0.55 and I8 or J8)
end
end
end
end
function a0.updateStats(C4)
local b0=os.clock()
local dt=b0-Z0
if dt<1 and not C4 then return end
local M8=b0-Y0
local id=math.max(0,math.ceil(M8/30)-1)
if dt>=1 then
Z0=b0
if not g5 or not g5.Parent then g5=x7:FindFirstChild("Honey") end
local E0=g5 and g5.Value
local p7=E0 and e1 and math.max(0,E0-e1) or 0
e1=E0
Ja+=p7
while B1>0 and b0-J1[d1]>=3600 do
Ka-=Ed[d1]
d1=d1%3601+1
B1-=1
end
if p7>0 then
local Gd=(d1+B1-1)%3601+1
J1[Gd]=b0;Ed[Gd]=p7
B1+=1;Ka+=p7
end
local b=L8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=p7
local Hd=d6.Value
if Hd>0 then b.fill+=math.clamp(z4.Value/Hd,0,1)*dt end
if b0>=Cd then
Cd=b0+15
local d0=l0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-A6).Magnitude>1 then
local ok,v=pcall(yc,d0.Value.Position)
if ok and v and v>0 then Dd+=v;h1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
n0(v4[4],N2(e1))
n0(v4[5],N2(e1 and Ja))
n0(v4[6],F7(M8))
if C4 or b0>=Bd then
Bd=b0+5*Y5
n0(v4[1],N2(e1 and Ka))
n0(v4[2],N2(e1 and M8>0 and Ja*3600/M8 or nil))
n0(v4[3],N2(h1>0 and Dd/h1 or nil))
qg(id)
end
end
end
W3="Settings"
local q7="bss_field_v3_"..tostring(l0.UserId)..".json"
local N8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function Ma(q9)
if N8 and not q9 then return false end
g0.hold=g0.hold or 0.18
if not writefile then return false end
local p0={version=3,themeName=a0.themeName,userId=l0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
khoangcachpart=a0.khoangcachpart,autoSp=D7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=N1[1],discovered=table.clone(k1.extra),tokenPriority={},misc=table.clone(g0),panel=a0.farmPanel}
for _,t in ipairs(Y3) do p0.tokenPriority[t.id]=t.priority end
local ok,W2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(q7) then return end
local M1=P8:JSONEncode(p0)
writefile(q7,M1)
a0.savedData=P8:JSONDecode(M1)
end)
if not ok then warn(W2) end
return ok
end
local function rg()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local S0=isfile(q7) and q7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(S0) then
local M1=readfile(S0)
local Id=P8:JSONDecode(M1)
if S0==q7 then a0.savedData=Id end
return Id
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=l0.UserId then return nil end
return p0
end
local function sg(p0)
if not p0 then return false end
a0.applyTheme(p0.themeName)
local function Na(x,j2,tg)
return type(x)=="number" and math.clamp(x,1,tg) or j2
end
a0.walkSpeed=Na(p0.walkSpeed,a0.walkSpeed,a6.maxWalkSpeed)
a0.jumpPower=Na(p0.jumpPower,a0.jumpPower,a6.maxJumpPower)
a0.khoangcachpart=Na(p0.khoangcachpart,a0.khoangcachpart,50)
m5.Text=tostring(a0.walkSpeed); n5.Text=tostring(a0.jumpPower); l6.Text=tostring(a0.khoangcachpart)
a0.movementReady=false
a0.setOutsideOnly(p0.outsideOnly==true)
a0.setSpeed(p0.speedOn~=false)
a0.setJump(p0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local r7=type(p0.misc)=="table" and p0.misc or {}
g0.hold=r7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(r7)
for k,I3 in pairs(ui.set) do I3(r7[k]==true or (k=="air" and r7.air==nil)) end
for k,p6 in pairs(ui.boxes) do p6(r7[k]) end
te(p0.autoSp==true)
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
for c0,b in pairs(B7) do b.BackgroundColor3=c0==N1[1] and X3 or q2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then k1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,b in ipairs(t2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=Y3[b.LayoutOrder]
if t and type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
b6[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and X3 or q2
end
end
end
local r4=p0.panel~="field"
a0.farmPanel=r4 and "token" or "field"
t2.Visible=r4;u2.Visible=not r4
D2.BackgroundColor3=r4 and t7 or q2
E2.BackgroundColor3=r4 and q2 or u7
S7=true
z0.reset()
return true
end
do
local u=UDim2.fromOffset
do
local i0="BeeFieldRenderMode61"
local v2=W0(R1,u(18,6),u(222,30),"Render + RAM  ▾")
v2.TextSize=13
local P1=workspace:GetAttribute(i0)
local function A2(l3)
a0.eco=l3
if a0.resizePlots then a0.resizePlots() end
v2.Text="Render + RAM  ·  Mức "..l3.."  •  Đã khóa"
v2.Active=false
v2.AutoButtonColor=false
end
if P1 then
A2(P1)
else
local k0=Instance.new("Frame",R1)
a0.renderMenu=k0
k0.Position=u(10,38);k0.Size=u(476,222)
k0.ZIndex=55;k0.BorderSizePixel=0;k0.Active=true;k0.Visible=false
G0(k0);a0.shade(k0,7,1,78);a0.rim(k0,0.42)
local r6=C1(k0,14,6,450,25,"Chọn một mức • Chỉ khôi phục khi rời game rồi vào lại",true)
r6.ZIndex=56
local y2={}
local o1
local g4=W0(k0,u(246,176),u(216,34),"Áp dụng")
local d4=W0(k0,u(14,176),u(218,34),"Đóng")
g4.ZIndex=56;d4.ZIndex=56
local function Oa(i)
o1=i
for j,b in ipairs(y2) do b.BackgroundColor3=j==i and e0[3] or e0[4] end
g4.Text=i and ("Xác nhận mức "..i) or "Chọn mức trước"
g4.BackgroundColor3=i and e0[3] or e0[5]
end
for i,t in ipairs({"1   •   Nhẹ     |     Giảm bóng, hậu kỳ và bộ nhớ Stats","2   •   Vừa     |     Giảm hạt, ánh sáng và cập nhật UI","3   •   Mạnh     |     Tối giản hiệu ứng, vẫn nhìn thấy game"}) do
local b=W0(k0,u(14,32+46*(i-1)),u(448,40),t)
b.ZIndex=56;b.TextSize=13
y2[i]=b
b.Activated:Connect(function() Oa(i) end)
end
local function ug(l3)
local Pa=game:GetService("Lighting")
local function Sa(v)
if v:IsA("PostEffect") then v.Enabled=false end
end
Pa.GlobalShadows=false
for _,v in ipairs(Pa:GetChildren()) do Sa(v) end
Pa.ChildAdded:Connect(Sa)
if l3>=2 then
local function Jd(v)
if v:IsA("ParticleEmitter") then
if l3==3 then v.Enabled=false;v:Clear()
elseif v.Rate>8 then v.Rate=8 end
elseif v:IsA("Light") then
v.Shadows=false
elseif v:IsA("PostEffect") then
Sa(v)
elseif l3==3 and (v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles")) then
v.Enabled=false
end
end
workspace.DescendantAdded:Connect(Jd)
task.spawn(function()
local n=0
local function n8(g1)
for _,v in ipairs(g1:GetChildren()) do
if v.Parent then
Jd(v)
n+=1
if n%200==0 then task.wait() end
n8(v)
end
end
end
n8(workspace)
end)
end
return true
end
v2.Activated:Connect(function()
if workspace:GetAttribute(i0) then return end
a0.themeMenu.Visible=false
Oa(nil)
k0.Visible=not k0.Visible
end)
d4.Activated:Connect(function() k0.Visible=false end)
g4.Activated:Connect(function()
if not o1 or workspace:GetAttribute(i0) then return end
local l3=o1
local ok,k2=pcall(ug,l3)
if not ok or not k2 then
r6.Text="Không áp dụng được mức "..l3..". Hãy chọn mức khác."
Oa(nil)
return
end
workspace:SetAttribute(i0,l3)
A2(l3)
k0.Visible=false
end)
end
end
do
local w4={{"Thanh Lam",table.clone(e0)},
{"Tử Sắc",{Color3.fromRGB(16,12,27),Color3.fromRGB(242,236,255),Color3.fromRGB(96,60,145),Color3.fromRGB(37,28,56),Color3.fromRGB(73,55,97),Color3.fromRGB(188,176,209),Color3.fromRGB(25,19,39),Color3.fromRGB(198,154,255)}},
{"Huyết Đỏ",{Color3.fromRGB(18,13,20),Color3.fromRGB(255,239,238),Color3.fromRGB(140,45,54),Color3.fromRGB(48,27,36),Color3.fromRGB(87,48,59),Color3.fromRGB(205,176,182),Color3.fromRGB(33,19,27),Color3.fromRGB(255,129,117)}},
{"Hoàng Kim",{Color3.fromRGB(16,15,17),Color3.fromRGB(255,245,221),Color3.fromRGB(119,81,28),Color3.fromRGB(42,36,31),Color3.fromRGB(81,69,49),Color3.fromRGB(205,191,158),Color3.fromRGB(28,25,23),Color3.fromRGB(255,212,119)}},
{"Lục Ngọc",{Color3.fromRGB(7,20,19),Color3.fromRGB(230,255,244),Color3.fromRGB(22,96,71),Color3.fromRGB(19,45,40),Color3.fromRGB(39,80,71),Color3.fromRGB(159,190,175),Color3.fromRGB(13,33,31),Color3.fromRGB(105,239,165)}},
{"Băng Sương",{Color3.fromRGB(7,17,30),Color3.fromRGB(234,249,255),Color3.fromRGB(22,96,137),Color3.fromRGB(19,44,64),Color3.fromRGB(43,74,97),Color3.fromRGB(164,196,216),Color3.fromRGB(11,31,49),Color3.fromRGB(131,229,255)}}}
local Ta=W0(R1,u(254,6),u(224,30),"")
local k0=Instance.new("Frame",R1)
k0.Position=u(10,38)
k0.Size=u(476,222)
k0.ZIndex=50
k0.BorderSizePixel=0
k0.Active=true
k0.Visible=false
G0(k0)
a0.shade(k0,7,1,78);a0.rim(k0,0.42)
local L3={}
function a0.applyTheme(id)
if type(id)=="string" then
for i,t in ipairs(w4) do if t[1]==id then id=i;break end end
end
if type(id)~="number" or not w4[id] then id=1 end
k0.Visible=false
if a0.theme==id then return end
local p=w4[id][2]
if a0.theme or id~=1 then
local function n0(o,k)
local j2=o[k]
for i,v in ipairs(e0) do
if j2==v then o[k]=p[i];return end
end
end
for _,o in ipairs(G1:GetDescendants()) do
if o:IsA("GuiObject") then
n0(o,"BackgroundColor3")
if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then n0(o,"TextColor3") end
if o:IsA("TextBox") then n0(o,"PlaceholderColor3") end
if o:IsA("ScrollingFrame") then n0(o,"ScrollBarImageColor3") end
if o:IsA("ImageLabel") or o:IsA("ImageButton") then n0(o,"ImageColor3") end
elseif o:IsA("UIStroke") and o.Name~="PreviewRim" then n0(o,"Color") end
end
for i,v in ipairs(p) do e0[i]=v end
X3,q2,t7,u7=p[3],p[4],p[3],p[3]
for g,Kd in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[Kd[1]],p[Kd[2]]) end
end
end
a0.theme=id
a0.themeName=w4[id][1]
Ta.Text="Màu giao diện  ·  "..w4[id][1].."  ▾"
Ta.TextSize=13
for i,b in ipairs(L3) do
b.Text=(i==id and "✓  " or "")..w4[i][1]
b.TextColor3=w4[i][2][8]
end
end
for i,T3 in ipairs(w4) do
local k=i-1
local b=W0(k0,u(10+k%2*232,12+math.floor(k/2)*68),u(224,60),"")
L3[i]=b
b.ZIndex=51
b.TextSize=15
local V2=Instance.new("Frame",k0)
V2.Size=b.Size
V2.Position=b.Position
V2.ZIndex=51
V2.BackgroundColor3=Color3.new(1,1,1)
V2.BorderSizePixel=0
G0(V2)
local Ld=a0.rim(V2,0.4)
Ld.Name="PreviewRim"
Ld.Color=T3[2][8]
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",V2)
g.Color=ColorSequence.new(T3[2][1],T3[2][3])
g.Rotation=24
b.Activated:Connect(function() a0.applyTheme(i) end)
end
a0.themeMenu=k0
Ta.Activated:Connect(function()
if a0.renderMenu then a0.renderMenu.Visible=false end
k0.Visible=not k0.Visible
end)
a0.applyTheme(1)
end
C1(R1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,vg=b3(R1,u(435,225),u(40,20),false,function(v) g0.standalone=v end)
ui.set.standalone=vg
local Ua=g6(R1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
g0.delay=math.clamp(tonumber(v) or g0.delay,0.12,1)
Ua.Text=string.format("%.2f",g0.delay)
end
ui.boxes.delay(g0.delay)
Ua.FocusLost:Connect(function() ui.boxes.delay(Ua.Text) end)
C1(R1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,V6=b3(R1,u(435,77),u(40,20),true,function(on) g0.air=on end)
ui.set.air=V6
C1(R1,18,106,400,22,"Speed chỉ ngoài field")
local _,wg=b3(R1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=wg
local Md=W0(R1,u(18,140),u(222,38),"Lưu cấu hình")
Md.BackgroundColor3=X3
local xg=W0(R1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local m3=C1(R1,18,192,466,25,"",true)
C1(R1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function yg()
local p0=rg()
if p0 and a0.autoFarm then o8() end
m3.Text=sg(p0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function Nd()
local ok,b5=pcall(yg)
N8=not ok
if not ok then
m3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(b5))
end
end
Md.Activated:Connect(function()
local Od=Ma(true)
if Od then N8=false end
m3.Text=Od and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
xg.Activated:Connect(Nd)
Nd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not N8 and not Ma() then m3.Text="Tự lưu thất bại" end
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
Ma()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
local p = workspace:FindFirstChild(Z5); if p then p:Destroy() end
G1:Destroy()
end)
Z8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(m5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,a6.maxWalkSpeed); m5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
a9.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(n5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,a6.maxJumpPower); n5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
gb.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(l6.Text); if not v then return end
a0.khoangcachpart = math.clamp(v,1,50); l6.Text = tostring(a0.khoangcachpart)
local p = workspace:FindFirstChild(Z5)
if p then
local V0 = l0.Character
local q1 = V0 and V0:FindFirstChild("Head")
if q1 then p.CFrame = q1.CFrame * CFrame.new(0,a0.khoangcachpart,0) end
end
end)
do
local N0={}
function a0.refreshLocate()
local Pd={}
local function r3(s0,Q0,x5)
if not s0 or not s0:IsA("BasePart") then return end
Pd[s0]=true
De(s0,Q0,x5)
end
if N0.vic then
local x5=Color3.fromRGB(255,124,144)
local Qd=i5:FindFirstChild("WaitingThorn")
if Qd then r3(Qd,"Vicious Thorn",x5)
else
for _,i3 in ipairs(y4:GetChildren()) do
if i3:IsA("Model") and i3.Name:lower():find("vicious") then
r3(G7(i3),"Vicious · Lv "..(i3.Name:match("%d+") or "?"),x5)
end
end
end
end
if N0.windy then
r3(w7:FindFirstChild("Windy"),"Windy · Lv "..(Ee() or "?"),Color3.fromRGB(103,202,255))
end
if N0.stickers then
local n=0
for _,s0 in ipairs(c6:GetChildren()) do
if s0.Name=="HiddenStickerPart" then
n+=1
r3(s0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for s0 in pairs(a0.markers) do if not Pd[s0] then w5(s0) end end
end
local function Va(l1,i0)
local m3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
l1.Activated:Connect(function()
if a0.minimized then return end
local on=not N0[i0]
N0[i0]=on or nil
l1.Thumb.BackgroundColor3=on and e0[1] or e0[2]
x4:Create(l1.Thumb,m3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
x4:Create(l1,m3,{BackgroundColor3=on and e0[8] or e0[5]}):Play()
a0.refreshLocate()
end)
end
Va(fe,"vic")
Va(ge,"windy")
Va(he,"stickers")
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
hb.MouseButton1Click:Connect(function()
if a0.minimized or workspace:FindFirstChild(Z5) then return end
local V0 = l0.Character or l0.CharacterAdded:Wait()
local q1 = V0:WaitForChild("Head"); local m0 = V0:WaitForChild("HumanoidRootPart")
local s0 = Instance.new("Part")
s0.Name = Z5; s0.Size = Vector3.new(6,0.5,6)
s0.Material = Enum.Material.Neon; s0.Color = Color3.fromRGB(0,255,0)
s0.Anchored = true; s0.CanCollide = true
s0.CFrame = q1.CFrame * CFrame.new(0,a0.khoangcachpart,0)
s0.Parent = workspace
x4:Create(m0, TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.Out), {
CFrame = s0.CFrame * CFrame.new(0,3,0)
}):Play()
end)
z7.MouseButton1Click:Connect(function()
if a0.minimized then return end
local p = workspace:FindFirstChild(Z5); if p then p:Destroy() end
end)
end
local ok,W2=pcall(Y0)
Wa()
if not ok then
if O8 then O8:Destroy() end
local U3="BeeField ["..W3.."] "..tostring(W2)
warn(U3)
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
b.Text=U3
b.Activated:Connect(function() k0:Destroy() end)
k0.Name="BeeFieldError"
k0:SetAttribute("BeeFieldManaged",true)
k0.ResetOnSpawn=false
end
end
