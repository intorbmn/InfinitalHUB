local W3,pg,L8="Start"
local D3
local function Sa()
if D3 then D3:Destroy() D3=nil end
end
local function g5(m0,c0)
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
Sa()
if not P0 then error("Thiếu "..c0.." sau 90 giây",0) end
return P0
end
local function o7(m0,c0)
local Y0=m0:FindFirstChild(c0)
if Y0 then return Y0 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function W0()
local Ta    = game:GetService("Players")
local w2        = game:GetService("UserInputService")
local h5 = game:GetService("TweenService")
local Z2 = game:GetService("RunService")
local M8 = game:GetService("HttpService")
local A2
pcall(function() A2=game:GetService("VirtualInputManager") end)
local l0=Ta.LocalPlayer
W3="LocalPlayer"
if not l0 then
local E3=os.clock()+60
repeat
task.wait(0.1)
l0=Ta.LocalPlayer
until l0 or os.clock()>=E3
if not l0 then error("LocalPlayer unavailable",0) end
end
pg=g5(l0,"PlayerGui")
local N8=pg:FindFirstChild("BeeFieldError")
if N8 and N8:GetAttribute("BeeFieldManaged")==true then N8:Destroy() end
local Z5 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(11,15,26),Color3.fromRGB(230,237,243),Color3.fromRGB(25,89,138),Color3.fromRGB(26,35,50),Color3.fromRGB(46,58,82),Color3.fromRGB(154,164,178),Color3.fromRGB(17,24,39),Color3.fromRGB(123,186,255)}
local X3  = e0[3]
local p2 = e0[4]
local p7 = e0[3]
local q7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90,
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
local a6, r7 = {}, {}
local k1={byId={},extra={}}
function k1.texture(L1)
if type(L1)~="string" then return nil end
local n=L1:match("[?&]id=(%d+)") or L1:match("^rbxassetid://(%d+)$") or L1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function k1.insert(L1,c0,Y1,F3)
local id=k1.texture(L1)
if not id then return end
if k1.byId[id] then return k1.byId[id] end
if F3 and #Y3>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=Y1==true,emoji=""}
table.insert(Y3,t)
k1.byId[id]=t
if F3 then k1.extra[id]=t.name end
a6[id]=t.priority or nil
if not F3 then r7[id]=t.name end
if k1.draw then k1.draw(t,#Y3) end
return t
end
function k1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local O8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not O8 or not O8:IsA("Decal") then return end
local id=k1.texture(O8.Texture)
if not id or k1.byId[id] then return end
local z1=x:GetAttribute("TokenType")
if type(z1)~="string" or #z1>32 or z1=="" then z1=nil end
k1.insert(id,z1,false,true)
end
for _, t in ipairs(Y3) do
if t.priority then
a6[t.id] = true
end
r7[t.id] = t.emoji .. " " .. t.name
end
local Z0 = {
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
local P8 = g5(workspace,"Collectibles")
local Ua = g5(workspace,"Particles")
local s7 = o7(workspace,"NPCBees")
local b6 = o7(workspace,"HiddenStickers")
local i5 = o7(Ua,"WTs")
local x4 = o7(workspace,"Monsters")
local t7 = g5(l0,"CoreStats")
local y4 = g5(t7,"Pollen")
local c6 = g5(t7,"Capacity")
W3="UI"
do
local a3=workspace:FindFirstChild("FlowerZones")
if a3 then
for c0,p0 in pairs(Z0) do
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
local Md = math.abs(d0.X - f0.pos.X)
local Nd = math.abs(d0.Z - f0.pos.Z)
return Md <= f0.sizeX / 2 and Nd <= f0.sizeZ / 2
end
local function j5(s0)
local d0 = s0.Position
for c0, p0 in pairs(Z0) do
if Z1(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function Va(s0)
local n, _ = j5(s0)
return n
end
function a0.formatAmount(n)
if not n then return "—" end
for _,d6 in ipairs({"","K","M","B","T","Qa","Qi"}) do
if n<1000 then return d6=="" and tostring(math.floor(n+0.5)) or string.format("%.2f%s",n,d6) end
n=n/1000
end
return "999+ Qi"
end
local function n0(o0,E0)
if o0.Text~=E0 then o0.Text=E0 end
end
local function Q8(e)
e.BackgroundColor3 = e0[4]; e.BorderSizePixel = 0
e.Font = Enum.Font.Gotham; e.TextColor3 = e0[2]; e.TextSize = 14
end
local function G0(e, r)
local c = Instance.new("UICorner", e); c.CornerRadius = UDim.new(0, r or 6); return c
end
local function b3(f1, d0, A1, Od, Wa)
local z4 = Instance.new("Frame")
z4.Size = A1
z4.Position = d0
z4.BackgroundTransparency = 1
z4.Parent = f1
local l1 = Instance.new("Frame")
l1.Size = UDim2.new(1, 0, 1, 0)
l1.BackgroundColor3 = e0[5]
l1.BorderSizePixel = 0
l1.Parent = z4
G0(l1, 999)
local a2 = Instance.new("Frame")
a2.Size = UDim2.new(1, -4, 1, -4)
a2.BackgroundColor3 = e0[2]
a2.BorderSizePixel = 0
a2.AnchorPoint = Vector2.new(0, 0.5)
a2.Parent = l1
G0(a2, 999)
local R8 = Instance.new("UIAspectRatioConstraint", a2)
R8.AspectRatio = 1
R8.AspectType = Enum.AspectType.ScaleWithParentSize
R8.DominantAxis = Enum.DominantAxis.Height
local E0 = Od or false
local function Pd(on)
local Qd = l1.AbsoluteSize.X
local Rd  = l1.AbsoluteSize.Y - 4
if on then
return UDim2.new(0, Qd - Rd - 2, 0.5, 0)
else
return UDim2.new(0, 2, 0.5, 0)
end
end
local function S8(on, Sd)
E0 = on
local Xa  = Pd(on)
local Ya = on and e0[8] or e0[5]
a2.BackgroundColor3=on and e0[1] or e0[2]
if Sd then
local m3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
h5:Create(a2,  m3, {Position = Xa}):Play()
h5:Create(l1, m3, {BackgroundColor3 = Ya}):Play()
else
a2.Position = Xa
l1.BackgroundColor3 = Ya
end
if Wa then Wa(E0) end
end
local U0 = Instance.new("TextButton")
U0.Size = UDim2.new(1, 0, 1, 0)
U0.BackgroundTransparency = 1
U0.Text = ""
U0.Parent = z4
U0.MouseButton1Click:Connect(function()
S8(not E0, true)
end)
task.defer(function()
S8(E0, false)
end)
return z4, function(Td) S8(Td, true) end
end
local function d1(f1, d0, A1, H0)
local b = Instance.new("TextButton", f1)
b.Position, b.Size, b.Text = d0, A1, H0
Q8(b); return b
end
local function u7(f1, d0, A1, ph)
local b = Instance.new("TextBox", f1)
b.Position, b.Size = d0, A1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
Q8(b); return b
end
local function v7(f1, d0, A1, H0)
local l = Instance.new("TextLabel", f1)
l.Position, l.Size, l.Text = d0, A1, H0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
Q8(l); return l
end
local function T8(f1, Ud)
local u=UDim2.fromOffset
local N1=Instance.new("Frame",f1)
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
o0(13,6,130,28,Ud,15,f6)
local r0=o0(142,10,64,21,"",11,e0[2])
r0.TextXAlignment=Enum.TextXAlignment.Center
r0.BackgroundTransparency=0
G0(r0,7)
o0(13,38,90,28,"Locate",13,e0[6])
local l1=Instance.new("TextButton",N1)
l1.Size=u(48,24);l1.Position=u(158,40)
l1.Text="";l1.AutoButtonColor=false;l1.BackgroundColor3=e0[5]
G0(l1,12)
local a2=Instance.new("Frame",l1)
a2.Name="Thumb";a2.Size=u(18,18);a2.Position=u(3,3)
a2.BackgroundColor3=e0[2];a2.BorderSizePixel=0
G0(a2,9)
return N1,r0,l1
end
local F1 = Instance.new("ScreenGui", pg)
L8=F1
F1.Name = "PlayerControlUI"; F1.ResetOnSpawn = false
do
local U8,k5={},{}
a0.markers=k5
function a0.connect(Vd,Wd)
table.insert(U8,Vd:Connect(Wd))
end
local function Xd()
if a0.closed then return end
a0.closed=true;a0.autoFarm=false;a0.scriptEnabled=false
if a0.releaseMovement then a0.releaseMovement() end
if a0.stopDig then a0.stopDig() end
for _,c in ipairs(U8) do c:Disconnect() end
table.clear(U8)
for _,A4 in pairs(k5) do
A4.ind:Destroy()
end
table.clear(k5)
end
F1.Destroying:Connect(Xd)
F1:SetAttribute("BeeFieldManaged",true)
for _,i2 in ipairs(F1.Parent:GetChildren()) do
if i2~=F1 and i2.Name==F1.Name and i2:GetAttribute("BeeFieldManaged")==true then i2:Destroy() end
end
end
local G3 = Instance.new("Frame", F1)
G3.Size = UDim2.fromOffset(500,35)
G3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,Yd)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=Yd
a0.gradients[g]={a,b}
end
G3.BorderSizePixel=0
function a0.rim(f,Zd)
local M0=Instance.new("UIStroke",f)
M0.Color=e0[8]
M0.Thickness=1
M0.Transparency=Zd
return M0
end
function a0.trim(f,Za)
a0.rim(f,0.55)
for _,B2 in ipairs({0,1}) do
for _,N2 in ipairs({6,17}) do
local l5=Instance.new("Frame",f)
l5.AnchorPoint=Vector2.new(B2,Za)
l5.Position=UDim2.fromScale(B2,Za)
l5.Size=UDim2.fromOffset(N2==6 and 2 or N2,N2==6 and N2 or 2)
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
local w7 = d1(Q0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
w7.BackgroundColor3 = e0[1]; w7.Font = Enum.Font.GothamBold; w7.TextColor3=Color3.fromRGB(255,141,151)
local g6 = d1(Q0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
g6.BackgroundColor3 = e0[1]; g6.Font = Enum.Font.GothamBold; g6.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",G3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local h6 = Instance.new("Frame", a0.body)
h6.Size = UDim2.new(1,0,0,30); h6.Position = UDim2.fromOffset(0,0)
h6.BackgroundColor3 = e0[7]; h6.BorderSizePixel = 0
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
local z0=Instance.new("Frame",O2)
z0.Size=u(246,v[2]);z0.Position=u(12,v[1])
z0.BorderSizePixel=0;z0.BackgroundColor3=e0[7]
G0(z0,10);a0.rim(z0,0.76)
local Q0=v7(z0,u(12,6),u(214,23),v[3])
Q0.BackgroundTransparency=1;Q0.TextXAlignment=Enum.TextXAlignment.Left
Q0.TextColor3=e0[2];Q0.TextSize=14
end
end
local Z3 = Instance.new("Frame", O2)
Z3.Name = "BeeContainer"
Z3.Position=UDim2.fromOffset(270,12);Z3.Size=UDim2.fromOffset(218,246)
Z3.BackgroundTransparency = 1
local V8 = Instance.new("UIListLayout", Z3)
V8.Padding=UDim.new(0,9);V8.HorizontalAlignment=Enum.HorizontalAlignment.Center
V8.SortOrder = Enum.SortOrder.LayoutOrder
local m5  = u7(O2, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local W8  = d1(O2, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local n5  = u7(O2, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local X8  = d1(O2, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local R0,o5,X0,O1={},{},{},nil
local function H3(i0)
if X0[i0]~=nil and R0.Parent and R0[i0]==X0[i0] then
R0[i0]=o5[i0]
end
if i0=="JumpPower" and O1~=nil then
if R0.Parent and R0.UseJumpPower then R0.UseJumpPower=O1 end
O1=nil
end
X0[i0],o5[i0]=nil,nil
end
function a0.releaseMovement()
H3("WalkSpeed")
H3("JumpPower")
end
local function ab(i0,P2,E0,B4)
if not P2 then H3(i0);return end
if i0=="JumpPower" then
if O1==nil then O1=R0.UseJumpPower end
if not R0.UseJumpPower then R0.UseJumpPower=true end
end
local Y8=R0[i0]
if Y8~=X0[i0] then o5[i0]=Y8;X0[i0]=nil end
if B4 or Y8<E0 then
R0[i0]=E0
X0[i0]=R0[i0]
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
P2=m0~=nil and j5(m0)==nil
end
ab("WalkSpeed",P2,a0.walkSpeed,B4=="WalkSpeed")
ab("JumpPower",a0.jumpOn,a0.jumpPower,B4=="JumpPower")
end
local u=UDim2.fromOffset
local function J0(y,o0,q1,U0,i0)
local l=v7(O2,u(22,y),u(53,35),o0)
l.BackgroundTransparency=1;l.TextSize=13
q1.Position=u(77,y);q1.Size=u(70,35)
U0.Position=u(151,y);U0.Size=u(48,35)
local _,I3=b3(O2,u(205,y+7),u(40,20),true,function(on)
a0[i0]=on
a0.syncMovement()
end)
return I3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=J0(66,"Speed",m5,W8,"speedOn")
a0.setJump=J0(195,"Jump",n5,X8,"jumpOn")
m5.Text=tostring(a0.walkSpeed)
n5.Text=tostring(a0.jumpPower)
end
for _,b in ipairs({m5,n5,W8,X8}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
local _, i6,    ae     = T8(Z3, "Vicious Bee")
local _, Z8,  be   = T8(Z3, "Windy Bee")
local _, x7,   ce = T8(Z3, "Sticker")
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
local r2 = Instance.new("TextLabel", J3)
r2.Position = UDim2.fromOffset(69,7); r2.Size = UDim2.fromOffset(41,26)
r2.Text = "False"; r2.TextColor3 = e0[2]
r2.Font = Enum.Font.GothamBold; r2.TextSize = 11
r2.BackgroundColor3 = e0[1]; r2.BorderSizePixel = 0
G0(r2)
local b4 = d1(Q2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
b4.BackgroundColor3 = e0[4]
local x0 = Instance.new("TextLabel", Q2)
x0.Position = UDim2.new(0,253,0,100); x0.Size = UDim2.new(0.514,-20,0,25)
x0.BackgroundColor3 = e0[7]; x0.Text = "Mục tiêu: --"
x0.TextColor3 = e0[2]; x0.Font = Enum.Font.Gotham; x0.TextSize = 12
G0(x0)
local j6 = Instance.new("Frame", Q2)
j6.Size = UDim2.new(0.486,0,1,0); j6.BackgroundTransparency = 1
local k6 = Instance.new("Frame", j6)
k6.Size = UDim2.new(1,0,0,30); k6.Position = UDim2.new(0,10,0,10)
k6.BackgroundTransparency = 1
local C2 = Instance.new("TextButton", k6)
C2.Size = UDim2.new(0.5,-5,1,0); C2.Position = UDim2.new(0,0,0,0)
C2.BackgroundColor3 = p7; C2.BorderSizePixel = 0
C2.Text = "Token"; C2.Font = Enum.Font.GothamBold
C2.TextSize = 13; C2.TextColor3 = e0[2]
G0(C2, 6)
local D2 = Instance.new("TextButton", k6)
D2.Size = UDim2.new(0.5,-5,1,0); D2.Position = UDim2.new(0.5,5,0,0)
D2.BackgroundColor3 = p2; D2.BorderSizePixel = 0
D2.Text = "Field"; D2.Font = Enum.Font.GothamBold
D2.TextSize = 13; D2.TextColor3 = e0[2]
G0(D2, 6)
local s2 = Instance.new("ScrollingFrame", j6)
s2.Size = UDim2.new(1,-20,0,210); s2.Position = UDim2.new(0,10,0,50)
s2.BackgroundColor3 = e0[1]; s2.BorderSizePixel = 0
s2.ScrollBarThickness = 6; s2.CanvasSize = UDim2.new(0,0,0,0)
G0(s2)
local p5 = Instance.new("UIGridLayout", s2)
p5.CellSize = UDim2.new(0,210,0,26)
p5.CellPadding = UDim2.new(0,4,0,4)
p5.HorizontalAlignment = Enum.HorizontalAlignment.Left
p5.SortOrder = Enum.SortOrder.LayoutOrder
local bb = Instance.new("UIPadding", s2)
bb.PaddingLeft = UDim.new(0,5); bb.PaddingTop = UDim.new(0,4)
local t2 = Instance.new("ScrollingFrame", j6)
t2.Size = UDim2.new(1,-20,0,210); t2.Position = UDim2.new(0,10,0,50)
t2.BackgroundColor3 = e0[1]; t2.BorderSizePixel = 0
t2.ScrollBarThickness = 6; t2.CanvasSize = UDim2.new(0,0,0,0)
t2.Visible = false
G0(t2)
local q5 = Instance.new("UIGridLayout", t2)
q5.CellSize = UDim2.new(0,210,0,32)
q5.CellPadding = UDim2.new(0,4,0,4)
q5.HorizontalAlignment = Enum.HorizontalAlignment.Left
q5.SortOrder = Enum.SortOrder.LayoutOrder
local cb = Instance.new("UIPadding", t2)
cb.PaddingLeft = UDim.new(0,5); cb.PaddingTop = UDim.new(0,4)
function k1.draw(t,i)
local U0 = Instance.new("TextButton", s2)
U0.BackgroundColor3 = t.priority and X3 or p2
U0.BorderSizePixel = 0
U0.Text = t.name
U0.Font = Enum.Font.Gotham
U0.TextSize = 11
U0.TextColor3 = e0[2]
U0.TextXAlignment = Enum.TextXAlignment.Left
U0.LayoutOrder = i
G0(U0, 4)
local db = Instance.new("UIPadding", U0)
db.PaddingLeft = UDim.new(0,29)
db.PaddingRight = UDim.new(0,4)
U0.TextTruncate = Enum.TextTruncate.AtEnd
local a1 = Instance.new("ImageLabel")
a1.Name = "TokenIcon"
a1.BackgroundTransparency = 1
a1.AnchorPoint = Vector2.new(0,0.5)
a1.Position = UDim2.new(0,-25,0.5,0)
a1.Size = UDim2.fromOffset(21,21)
a1.ScaleType = Enum.ScaleType.Fit
a1.Active = false
a1.Image = t.id
a1.Parent = U0
U0.MouseButton1Click:Connect(function()
t.priority = not t.priority
a6[t.id] = t.priority or nil
U0.BackgroundColor3 = t.priority and X3 or p2
end)
end
for i,t in ipairs(Y3) do k1.byId[t.id]=t;k1.draw(t,i) end
do
local c=P8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(k1.observe,x.Parent)
elseif x.Name=="C" then task.defer(k1.observe,x) end
end)
F1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(P8:GetChildren()) do k1.observe(x) end
end
p5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
s2.CanvasSize = UDim2.new(0,0,0, p5.AbsoluteContentSize.Y + 10)
end)
local de = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local y7 = {}
local function ee(c0)
for _, n in ipairs(M1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(de) do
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
local fe = Instance.new("UIPadding", fb)
fe.PaddingLeft = UDim.new(0,33)
y7[n] = fb
fb.MouseButton1Click:Connect(function()
if ee(n) then
table.clear(M1)
fb.BackgroundColor3 = p2
else
table.clear(M1)
table.insert(M1, n)
for c0, U0 in pairs(y7) do
U0.BackgroundColor3 = c0 == n and q7 or p2
end
end
end)
end
do
local ge={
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
local eb={}
local a3=workspace:FindFirstChild("FlowerZones")
for c0,U0 in pairs(y7) do
local a1=Instance.new("ImageLabel")
a1.Name="FieldIcon"
a1.BackgroundTransparency=1
a1.AnchorPoint=Vector2.new(0,0.5)
a1.Position=UDim2.new(0,-29,0.5,0)
a1.Size=UDim2.fromOffset(24,24)
a1.ScaleType=Enum.ScaleType.Fit
a1.Active=false
a1.Image=ge[c0] or ""
a1.Parent=U0
eb[c0]=a1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function gb(K3,a1)
if not K3 then return false end
local d3=K3:FindFirstChild("FieldIcon") or K3:FindFirstChild("Icon") or K3
local L1
if d3:IsA("ImageLabel") or d3:IsA("ImageButton") then L1=d3.Image
elseif d3:IsA("Decal") then L1=d3.Texture
elseif d3:IsA("StringValue") then L1=d3.Value end
local id=L1 and k1.texture(L1)
if not id then return false end
a1.Image=id
if d3:IsA("ImageLabel") or d3:IsA("ImageButton") then
a1.ImageRectOffset=d3.ImageRectOffset
a1.ImageRectSize=d3.ImageRectSize
end
return true
end
local he=game:GetService("ReplicatedStorage")
local hb={}
for _,m0 in ipairs({he,l0.PlayerGui}) do
local Y0=m0:FindFirstChild("FieldIcons",true)
if Y0 then table.insert(hb,Y0) end
end
for c0,a1 in pairs(eb) do
if gb(a3 and a3:FindFirstChild(c0),a1) then continue end
for _,Y0 in ipairs(hb) do
if Y0 and gb(Y0:FindFirstChild(c0),a1) then break end
end
end
end)
end
q5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
t2.CanvasSize = UDim2.new(0,0,0, q5.AbsoluteContentSize.Y + 10)
end)
C2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
s2.Visible = true; t2.Visible = false
C2.BackgroundColor3 = p7
D2.BackgroundColor3 = p2
end)
D2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
s2.Visible = false; t2.Visible = true
C2.BackgroundColor3 = p2
D2.BackgroundColor3 = q7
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
local function B1(f1,x,y,w,h,o3,f6)
local l=v7(f1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),o3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=f6 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=f6 and 12 or 13
l.TextColor3=f6 and e0[8] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function J0(x,y,i0,c0)
local z0=Instance.new("Frame",F2)
z0.Position=u(x,y); z0.Size=u(230,36); z0.BorderSizePixel=0
z0.BackgroundTransparency=1;z0.BackgroundColor3=p2; G0(z0,7)
B1(z0,10,0,i0=="petal" and 88 or 165,36,c0)
if i0=="petal" then
local r5=d1(z0,u(100,6),u(68,24),"config")
r5.TextSize=12
G0(r5,5)
ui.petalConfig=r5
end
if i0 then
local _,I3=b3(z0,u(178,8),u(40,20),false,function(v) g0[i0]=v end)
ui.set[i0]=I3
end
end
J0(12,7,"petal","Nhặt Petal")
B1(F2,36,42,152,20,"↳ Đào cây Petal")
local _,ie=b3(F2,u(193,44),u(34,17),false,function(v) g0.digBloom=v end)
ui.set.digBloom=ie
J0(12,70,"precise","Precise Bee")
B1(F2,36,99,148,20,"↳ Chỉ ô cuối")
local _,je=b3(F2,u(193,101),u(34,17),false,function(v) g0.preciseLast=v end)
ui.set.preciseLast=je
J0(12,118,"bubble","Chạm Bubble")
J0(256,7,"mobs","Giữ khoảng cách quái")
J0(256,49,"red","Né vùng đỏ")
J0(256,91,nil,"")
J0(12,160,nil,"Auto Sprinkler")
local function ib(i0,x,y,c0,lo,hi)
B1(F2,x+10,y,155,36,c0)
local q1=u7(F2,u(x+160,y+4),u(60,28),"")
q1.BackgroundColor3=e0[4]
local function l6(E0)
local n=tonumber(E0)
if n and n==n then g0[i0]=math.clamp(n,lo,hi) end
q1.Text=tostring(g0[i0])
end
ui.boxes[i0]=l6
l6(g0[i0])
q1.FocusLost:Connect(function() l6(q1.Text) end)
end
ib("gap",256,91,"Cách quái (stud)",6,36)
ib("radius",256,133,"Tầm nhặt (stud)",12,150)
J0(256,172,"balloon","Nộp cả Balloon")
ui.live=B1(F2,16,229,264,17,"Chờ Auto Farm",true)
local z7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local ke,le,m6=c:ToHSV()
local c4=ke*360
if m6<=0.22 then return 11 end
if le<0.16 then return m6>=0.72 and 1 or 10 end
if c4<15 or c4>=345 then return 2 end
if c4<43 then return 3 end
if c4<72 then return 4 end
if c4<158 then return 5 end
if c4<195 then return 6 end
if c4<253 then return 7 end
if c4<292 then return 8 end
return 9
end
local k0=Instance.new("Frame",F2)
k0.Size=UDim2.fromScale(1,1)
k0.BackgroundColor3=e0[1]
k0.BorderSizePixel=0
k0.Active=true
k0.ZIndex=30
k0.Visible=false
local a9={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local L3={}
local O1=d1(k0,u(16,12),u(320,32),"")
local f3=d1(k0,u(346,12),u(136,32),"Xong")
local n6=B1(k0,16,184,468,28,"")
local s5=B1(k0,16,219,468,32,"",true)
s5.TextWrapped=true
O1.ZIndex=31;f3.ZIndex=31;n6.ZIndex=31;s5.ZIndex=31
local t5=d1(k0,u(0,46),UDim2.new(1,0,1,-46),"")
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
local x2={}
local function o6(u2)
p3.Visible=u2
t5.Visible=u2
O1.Text="Chế độ: "..a9[g0.petalMode]..(u2 and "  ▲" or "  ▼")
for i,J0 in ipairs(x2) do
local C4=i==g0.petalMode
J0.Text=(C4 and "   ✓   " or "         ")..a9[i]
J0.BackgroundColor3=C4 and X3 or p2
end
end
local function M3()
local V0={}
for i,b in ipairs(L3) do
local on=g0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..z7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(V0,z7[i][1]) end
end
o6(false)
n6.Text=g0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or g0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
s5.Text=#V0>0 and table.concat(V0,", ") or "Chưa chọn màu"
end
function ui.setPetalFilter(p0)
g0.petalMode=(p0.petalMode==2 or p0.petalMode==3) and p0.petalMode or 1
g0.petalColors={}
if type(p0.petalColors)=="table" then
for i=1,#z7 do
local i0=tostring(i)
if p0.petalColors[i0]==true then g0.petalColors[i0]=true end
end
end
M3()
end
for i,c in ipairs(z7) do
local b=d1(k0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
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
for i,o0 in ipairs(a9) do
local J0=d1(p3,u(4,4+(i-1)*35),u(312,32),o0)
J0.ZIndex=34
J0.TextXAlignment=Enum.TextXAlignment.Left
G0(J0,4)
x2[i]=J0
J0.Activated:Connect(function()
g0.petalMode=i
M3()
end)
end
O1.Activated:Connect(function() o6(not p3.Visible) end)
t5.Activated:Connect(function() o6(false) end)
ui.petalConfig.Activated:Connect(function() o6(false);k0.Visible=true end)
f3.Activated:Connect(function() o6(false);k0.Visible=false end)
ui.setPetalFilter({})
end
local A7 = false
local D4             = {}
local u5         = {}
local E4        = {}
local me   = 3
local ne = 8
local _, oe = b3(
F2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(m6)
A7 = m6
if m6 then
table.clear(u5)
table.clear(E4)
end
end
)
do
local pe = "Petal Wand"
local N3=Instance.new("Frame",Q2)
N3.Position=UDim2.new(1,-125,0,10)
N3.Size=UDim2.fromOffset(115,40)
N3.BackgroundColor3=J3.BackgroundColor3
N3.BackgroundTransparency=0.3
N3.BorderSizePixel=0
G0(N3)
local F4=Instance.new("TextLabel",N3)
F4.BackgroundTransparency=1
F4.Size=UDim2.fromOffset(62,22)
F4.Position=UDim2.fromOffset(5,1)
F4.Text="Auto Dig"
F4.Font=Enum.Font.GothamBold
F4.TextSize=12
F4.TextColor3=e0[2]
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
local p6, H3
local function q6()
local up = H3
if not up then return true end
local ok = pcall(up)
if ok then H3 = nil end
return ok
end
local function j0()
local i2 = p6
p6 = nil
if i2 and i2 ~= coroutine.running() then pcall(task.cancel, i2) end
if not q6() then warn("Auto Dig: không nhả được input") end
if o0.Parent then r0("Tắt") end
end
local r6
local function q3(q2, qe)
local v2 = q2.CFrame:PointToObjectSpace(qe)
local B7 = q2.Size * 0.5
return math.abs(v2.X) <= B7.X and math.abs(v2.Z) <= B7.Z
and v2.Y >= -B7.Y - 3 and v2.Y <= B7.Y + 12
end
local function re(i1)
local m0 = i1:FindFirstChild("HumanoidRootPart")
local a3 = workspace:FindFirstChild("FlowerZones")
if not m0 or not a3 then r0("Chờ vùng hoa") return false end
local d0 = m0.Position
if r6 and r6.Parent == a3 and q3(r6, d0) then return true end
r6 = nil
for _, q2 in ipairs(a3:GetChildren()) do
if q2:IsA("BasePart") and q3(q2, d0) then
r6 = q2
return true
end
end
r0("Ngoài ruộng")
return false
end
local function jb()
if not q6() then error("Input release failed") end
if a0.usingStation then r0("Tạm dừng");return end
local i1 = l0.Character
local K0 = i1 and i1:FindFirstChildOfClass("Humanoid")
if not K0 or K0.Health <= 0 then r0("Chờ hồi sinh") return end
if not re(i1) then return end
if w2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or w2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
r0("Tạm dừng")
return
end
local G4 = i1:FindFirstChild(pe)
if not G4 then r0("Chờ gậy") return end
local kb = i1:FindFirstChildOfClass("Tool")
if kb and kb ~= G4 then r0("Tool khác") return end
if G4:IsA("Tool") then
if not G4.Enabled then r0("Chờ Tool") return end
r0("Tool")
H3 = function() G4:Deactivate() end
G4:Activate()
elseif G4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then r0("Tạm dừng") return end
local d0 = w2:GetMouseLocation()
local pg = l0:FindFirstChildOfClass("PlayerGui")
if not pg then return end
for _, L0 in ipairs(pg:GetGuiObjectsAtPosition(d0.X,d0.Y)) do
if L0.Active or L0:IsA("GuiButton") or L0:IsDescendantOf(F1) then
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
H3 = function() A2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
A2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
end
else
r0("Sai loại gậy")
return
end
task.wait(0.05)
if not q6() then error("Input release failed") end
end
local b9,lb=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or b9 or b0<lb then return end
b9=true
lb=b0+math.max(0.15,g0.delay)
task.spawn(function()
local ok=pcall(jb)
if not ok then q6() end
b9=false
if not a0.digEnabled and a0.scriptEnabled then r0("Tắt") end
end)
end
local function se(P2)
a0.digEnabled=P2
j0()
if not P2 or not a0.scriptEnabled then return end
r0("Chuẩn bị")
p6 = task.defer(function()
task.wait(0.4)
while p6 == coroutine.running() and a0.scriptEnabled and F1.Parent do
local H4 = os.clock()
local ok = pcall(jb)
if not ok then
q6()
r0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, g0.delay - (os.clock() - H4)))
end
end
if p6 == coroutine.running() then j0() end
end)
end
r0("Tắt")
a0.stopDig = j0
F1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
j0()
end)
local _,te=b3(N3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, se)
ui.dig=te
do
local u=UDim2.fromOffset
local P1=Instance.new("Frame",E2)
P1.Size=u(500,262)
P1.Position=u(500,0)
P1.BackgroundTransparency=1
local function s6(f1,x,y,w,Q0,to)
local b=d1(f1,u(x,y),u(w,24),Q0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
G0(b,5)
b.Activated:Connect(function()
h5:Create(E2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
s6(F2,286,234,198,"Booster & Dispenser  ›",500)
s6(P1,14,234,92,"‹  Misc",0)
local mb={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function c9(f1,x,y,i0)
local _,I3=b3(f1,u(x,y),u(36,18),false,function(on)
g0[i0]=on
if not on and i0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[i0]=I3
end
local function b2(y,Q0,i0,b1,X0,nb)
local z0=Instance.new("Frame",P1)
z0.Size=u(468,36);z0.Position=u(14,y)
z0.BackgroundColor3=e0[7]
z0.BorderSizePixel=0;G0(z0,6);a0.rim(z0,0.76)
B1(z0,10,0,122,36,Q0,true)
local s5=B1(z0,138,0,184,36,"")
s5.TextSize=11
local r5=d1(z0,u(328,6),u(76,24),"config")
G0(r5,5)
c9(z0,420,9,i0)
local k0=Instance.new("Frame",P1)
k0.Size=u(500,260);k0.BackgroundColor3=e0[1]
k0.Active=true;k0.BorderSizePixel=0;k0.Visible=false
B1(k0,15,7,310,26,Q0.."  /  Chọn máy",true)
local f3=d1(k0,u(395,7),u(88,26),"Xong")
G0(f3,4)
r5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=k0;k0.Visible=true
end)
f3.Activated:Connect(function() k0.Visible=false end)
for i=b1,X0 do
local s=mb[i]
local x=(i-b1)<5 and 12 or 260
local d9=40+((i-b1)%5)*35
local k="auto:"..s[1]
B1(k0,x,d9,115,26,s[2]).TextSize=12
local C7=B1(k0,x+113,d9,81,26,"Chưa rõ")
C7.TextSize=11
c9(k0,x+194,d9+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=C7,booster=nb,master=i0}
end
if nb then
B1(k0,260,40,195,26,"Farm field được buff",true)
c9(k0,454,44,"followBoost")
local ob=B1(k0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
ob.TextWrapped=true;ob.TextSize=12
end
for j,o0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=d1(k0,u(14+(j-1)*126,222),u(118,28),o0)
G0(b,4)
b.Activated:Connect(function()
for i=b1,X0 do ui.set[ui.stations[i].key](j==1) end
end)
end
k0.ZIndex=40
for _,x in ipairs(k0:GetDescendants()) do
if x:IsA("GuiObject") then x.ZIndex+=40 end
end
return function()
local n,v5=0,0
for i=b1,X0 do
local e=ui.stations[i]
if g0[e.key] then
n+=1
if e.left==0 and e.pad and (e.retry or 0)<=os.clock() then v5+=1 end
end
end
s5.Text=string.format("Chọn %d/%d  •  Sẵn sàng %d",n,X0-b1+1,v5)
end
end
local ue=b2(44,"Auto Booster","autoBooster",1,3,true)
local ve=b2(86,"Auto Dispenser","autoDispenser",4,#mb,false)
function ui.stationCounts() ue();ve() end
ui.stationCounts()
ui.once=d1(P1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=X3;G0(ui.once,5)
ui.stationInfo=B1(P1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local Q1 = Instance.new("Frame", c3)
Q1.Size = UDim2.new(1,0,1,0); Q1.BackgroundTransparency = 1; Q1.Visible = false
a0.statsPage=Instance.new("Frame",c3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local we={main=O2,farm=Q2,stats=a0.statsPage,misc=E2,setting=Q1}
local L3,k5={},{}
local function pb(c0)
a0.activeTab=c0
for i0,P1 in pairs(we) do
P1.Visible=i0==c0
L3[i0].BackgroundColor3=i0==c0 and e0[3] or e0[7]
L3[i0].TextColor3=i0==c0 and e0[2] or e0[6]
k5[i0].Visible=i0==c0
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local i0=c0:lower()
local b=d1(h6,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
L3[i0]=b
local r3=Instance.new("Frame",b)
r3.Size=UDim2.new(1,-12,0,2)
r3.Position=UDim2.new(0,6,1,-2)
r3.BorderSizePixel=0
r3.BackgroundColor3=e0[8]
k5[i0]=r3
b.MouseButton1Click:Connect(function() pb(i0) end)
end
pb("main")
end
local f9, qb, t6
Q0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
f9 = true; qb = i.Position; t6 = G3.Position
end
end)
Q0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then f9 = false end
end)
a0.connect(w2.InputChanged,function(i)
if f9 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - qb
G3.Position = UDim2.new(t6.X.Scale, t6.X.Offset+d.X, t6.Y.Scale, t6.Y.Offset+d.Y)
end
end)
local function O3(rb, sb)
rb.Text=sb and "Có mặt" or "Vắng"
rb.BackgroundColor3=sb and e0[3] or e0[4]
end
local function g9()
for _, c in ipairs(x4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function xe()
local w = s7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function D7(u6)
if not u6:IsA("Model") then return nil end
if u6.PrimaryPart then return u6.PrimaryPart end
for _, n in ipairs({"Head","Torso","HumanoidRootPart","UpperTorso","LowerTorso"}) do
local p = u6:FindFirstChild(n)
if p and p:IsA("BasePart") then return p end
end
for _, c in ipairs(u6:GetDescendants()) do
if c:IsA("BasePart") then return c end
end
end
local function w5(A0)
local A4=a0.markers[A0]
if A4 then
a0.markers[A0]=nil
A4.ind:Destroy()
end
end
local function ye(A0,Q0,n3)
local h9=a0.markers[A0]
if h9 then
if h9.name.Text~=Q0 then h9.name.Text=Q0 end
return
end
local u=UDim2.fromOffset
local R2=Instance.new("Frame",F1)
R2.Name="LocateIndicator";R2.Size=u(144,40);R2.AnchorPoint=Vector2.new(0.5,0.5)
R2.Visible=false;R2.BorderSizePixel=0;R2.BackgroundTransparency=0.08
R2.BackgroundColor3=e0[1]
G0(R2,10)
local tb=Instance.new("UIStroke",R2)
tb.Color=n3;tb.Transparency=0.58
local function M0(x,y,w,h,o3,A1,x5)
local l=Instance.new("TextLabel",R2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=o3;l.TextColor3=x5
l.TextSize=A1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local s6=M0(5,8,24,24,"●",16,n3)
s6.TextXAlignment=Enum.TextXAlignment.Center
local c0=M0(33,3,108,17,Q0,12,Color3.new(1,1,1))
local U1=M0(33,20,108,16,"",11,e0[6])
local v6=Instance.new("UIScale",R2);v6.Scale=0.82
h5:Create(v6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[A0]={ind=R2,arrow=s6,name=c0,distance=U1,updated=0}
end
a0.connect(Z2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local ub=workspace.CurrentCamera
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for A0,m in pairs(a0.markers) do
if not A0.Parent then w5(A0);continue end
if not ub or not m0 then m.ind.Visible=false;continue end
local pt,y5=ub:WorldToScreenPoint(A0.Position)
local A1=F1.AbsoluteSize
local cx,cy=A1.X/2,A1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not y5 then
if dx==0 and dy==0 then dy=1 end
local vb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/vb,dy/vb
else dy-=36 end
local q0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(q0,1-math.exp(-24*dt)) or q0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=y5 and "●" or "➤"
m.arrow.Rotation=y5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(A0.Position-m0.Position).Magnitude)
end
end
end)
local function ze()
for _, c in ipairs(x4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function wb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function Ae()
if not a0.scriptEnabled then return end
O3(i6, i5:FindFirstChild("WaitingThorn") ~= nil or g9())
O3(Z8, xe())
local g1 = 0
for _, c in ipairs(b6:GetChildren()) do if c.Name == "HiddenStickerPart" then g1 += 1 end end
O3(x7, g1 > 0)
if g1 > 0 then x7.Text = tostring(g1) end
end
Ae()
local function i9()
local g1 = 0
for _, c in ipairs(b6:GetChildren()) do if c.Name == "HiddenStickerPart" then g1 += 1 end end
x7.Text = g1 > 0 and tostring(g1) or "0"
x7.BackgroundColor3=g1>0 and e0[3] or e0[4]
end
i9()
a0.connect(b6.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then i9() end end)
a0.connect(b6.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then i9(); w5(c) end end)
a0.connect(i5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then O3(i6,true) end end)
a0.connect(i5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then w5(c); O3(i6,g9()) end end)
a0.connect(x4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not i5:FindFirstChild("WaitingThorn") then O3(i6,true) end
if string.find(ln,"windy") then wb() end
end
end)
a0.connect(x4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = D7(c); if bp then w5(bp) end
O3(i6, i5:FindFirstChild("WaitingThorn") ~= nil or g9())
end
if string.find(ln,"windy") then wb() end
end
end)
a0.connect(s7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then O3(Z8,true) end end)
a0.connect(s7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then w5(c); O3(Z8,false) end end)
task.spawn(function()
while a0.scriptEnabled do
a0.syncMovement()
task.wait(Z5.checkInterval)
end
end)
a0.decals=setmetatable({},{__mode="k"})
local function j9(P0)
local z5=a0.decals[P0]
if z5 and z5.part.Parent==P0 and z5.part.Name=="FrontDecal" and z5.part.Texture==z5.raw then return z5.id end
local f=P0:FindFirstChild("FrontDecal") or P0:FindFirstChild("BackDecal")
if not f then return nil end
local id=k1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[P0]={part=f,raw=f.Texture,id=id} end
return id
end
local function Be(on)
if on then
r2.Text = "True"; r2.BackgroundColor3 = e0[3]; r2.TextColor3=Color3.fromRGB(107,232,177)
b4.Text = "⏹ Tắt Auto Farm"; b4.BackgroundColor3 = e0[8]
b4.TextColor3=e0[1]
else
r2.Text = "False"; r2.BackgroundColor3 = e0[1]; r2.TextColor3=Color3.fromRGB(255,141,151)
b4.Text = "▶ Bật Auto Farm"; b4.BackgroundColor3 = e0[4]
b4.TextColor3=e0[2]
n0(x0,"Mục tiêu: --")
end
end
local Ce = 2.5
local d2 = false
local xb = 6
local w6 = Vector3.new(0, -100000, 0)
local function k9()
if c6.Value > 0 and y4.Value >= c6.Value then
d2 = true
elseif y4.Value <= 0 then
d2 = false
end
end
a0.connect(y4:GetPropertyChangedSignal("Value"),k9)
a0.connect(c6:GetPropertyChangedSignal("Value"),k9)
k9()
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
local h0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, Z0["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, Z0["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local yb = {
["Sunflower Field -> Dandelion Field"]  = h0[1],
["Sunflower Field -> Mushroom Field"]   = h0[1],
["Dandelion Field -> Mushroom Field"]   = h0[2],
["Sunflower Field -> Blue Flower Field"]   = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.dau_blue_flower_field },
["Sunflower Field -> Spider Field"]        = h0[3],
["Sunflower Field -> Bamboo Field"]        = h0[3],
["Sunflower Field -> Pineapple Patch"]     = { WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Blue Flower Field -> Pineapple Patch"]   = { WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
["Spider Field -> Bamboo Field"]           = h0[2],
["Spider Field -> Pineapple Patch"]        = { Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
["Rose Field -> Pineapple Patch"]          = { WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },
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
local zb = {
["Sunflower Field"]   = { WP.cong_1_sunflower },
["Dandelion Field"]   = h0[17],
["Mushroom Field"]    = h0[17],
["Clover Field"]      = { WP.gan_spawn_chung, Z0["Dandelion Field"].pos },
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
local function De(Ab, Bb, x6)
local Cb  = 1
local l9 = math.huge
for i, d0 in ipairs(Ab) do
local d = (d0 - Bb).Magnitude
if d < l9 then
l9 = d
Cb  = i
end
end
local Ee = (Bb - x6).Magnitude
if Ee < l9 then
return #Ab + 1
end
return Cb
end
local function m9(S0,d0,q0,d4)
if not S0 or #S0==0 then return {} end
if d4 then
local I4={}
for i=#S0,1,-1 do I4[#I4+1]=S0[i] end
S0=I4
end
local s3={}
for i=De(S0,d0,q0 or d0),#S0 do
if (S0[i]-d0).Magnitude>xb then s3[#s3+1]=S0[i] end
end
return s3
end
local function Fe(a,b,d0)
local S0=yb[a.." -> "..b]
local I4=not S0 and yb[b.." -> "..a]
if not S0 and not I4 then return nil end
return m9(S0 or I4,d0,Z0[b] and Z0[b].pos,I4)
end
local function Ge(c0,d0)
return m9(zb[c0],d0,Z0[c0] and Z0[c0].pos)
end
local function He(c0,d0)
local G2=l0:FindFirstChild("SpawnPos")
return m9(zb[c0],d0,G2 and G2.Value.Position,true)
end
local x1=0
local function G1(h,r,F0,j0,y6,n9,E7,Ie,Je)
local H2=x1
local m1=1
local function P3()
return H2~=x1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or l0.Character~=r.Parent or h.Health<=0 or (j0 and j0())
end
local function F7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function Db(r1,S0)
local y1,s1=1,false
local J4
if S0 then
J4=S0.Blocked:Connect(function(i) if i>=y1 then s1=true end end)
end
local function t1()
local G7
local Q3=r.Position
local K4=Q3
local function Eb(b0)
local o9=a0.jumpOrigin
local p=r.Position
if o9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (o9.X-p.X)^2+(o9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(r1) do
y1=i
local q=wp.Position
local X0=i==#r1
local Fb=wp.Action==Enum.PathWaypointAction.Jump
local C0,j1,A5=math.huge,os.clock(),0
local B2,p9=0,0
local H7=Fb
local B5
local v0=q-r.Position
local z6=r1[i-1] and r1[i-1].Position or Je or K4
local q9=r1[i+1] and r1[i+1].Position or Ie
local Gb=false
local e4=q-z6
local N2=math.sqrt(e4.X^2+e4.Z^2)
if q9 and N2>0.5 and not Fb and not E7 then
local C1=q9-q
local Ke=e4.X*C1.X+e4.Z*C1.Z
Gb=Ke>0.96*N2*math.sqrt(C1.X^2+C1.Z^2) and math.abs(C1.Y)<6
end
while true do
if P3() or s1 then return false end
if F7(F0,y6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
G7=G7 or b0
if b0-G7>1.5 then return false end
Z2.PreSimulation:Wait()
continue
elseif G7 then
return false
end
local d0=r.Position
local T0=q-d0
local d=math.sqrt(T0.X*T0.X+T0.Z*T0.Z)
local I2=h.FloorMaterial==Enum.Material.Air
local C5=X0 and y6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if Gb and (I2 or math.abs(T0.Y)<5.5) and T0.Y<=3 then
local Hb=-(e4.X*T0.X+e4.Z*T0.Z)/N2
local Le=math.abs(e4.X*T0.Z-e4.Z*T0.X)/N2
if Hb>=0 and Hb<24 and Le<=4 then
h:MoveTo(q9)
if X0 then return true end
break
end
end
local I7=false
do
local dx,dz=d0.X-Q3.X,d0.Z-Q3.Z
local t=math.clamp(((q.X-Q3.X)*dx+(q.Z-Q3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-Q3.X-t*dx,q.Z-Q3.Z-t*dz
I7=x*x+z*z<=C5*C5 and (math.abs(T0.Y)<=5.5 or (I2 and T0.Y<0))
end
local L4=v0.X*T0.X+v0.Z*T0.Z<=0
if X0 and I2 and (B5 or I7 or d<=C5 or (L4 and d<=C5+3)) then
B5=B5 or b0
if b0-B5>2 then return false end
h:Move(Vector3.zero,false)
Q3=d0
Z2.PreSimulation:Wait()
continue
end
if X0 and (B5 or (I7 and L4)) then
if math.abs(T0.Y)<=5.5 and d<=C5+(E7 and 1.5 or 2) then return true end
B5=nil
end
if (not X0 and I7) or F7(q,C5) then
if H7 and not I2 and not X0 then
h:MoveTo(r1[i+1].Position)
Eb(b0)
end
break
end
if I2 then
B2,p9=0,0
elseif d<C0-0.45 then
C0,j1,A5=d,b0,0
elseif b0-j1>1.45 then
return false
elseif (A5==0 and b0-j1>0.32) or (A5==1 and b0-j1>0.88) then
B2,p9=(E7 or A5==0) and 0 or m1*0.6,b0+0.25
m1=-m1
A5+=1
H7=A5==1
end
if b0>=p9 then B2=0 end
local x,z=T0.X,T0.Z
if d<0.5 then
local Ib=r1[i+1] and r1[i+1].Position or F0
x,z=Ib.X-d0.X,Ib.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local D5=math.max(0.001,math.sqrt((x*x+z*z)*(1+B2*B2)))
local M4=Vector3.new((x-z*B2)/D5,0,(z+x*B2)/D5)
h:MoveTo((E7 or X0 or I2) and B2==0 and d>=0.5 and q or d0+M4*math.clamp(d,8,20))
if H7 and not I2 then
Eb(b0)
H7=false
end
Q3=d0
Z2.PreSimulation:Wait()
end
end
if F7(F0,y6) then h:MoveTo(F0);return true end
return false
end
local ok,s3=pcall(t1)
if (not ok or not s3) and r.Parent and h.Health>0 and H2==x1 and l0.Character==r.Parent then h:Move(Vector3.zero,false) end
if J4 then J4:Disconnect() end
if not ok then warn("BeeField travel",s3) end
return ok and s3
end
if P3() then return false end
if F7(F0,y6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not n9 then
for E5=1,3 do
if P3() then return false end
local S0
local ok,r1=pcall(function()
S0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=E5==1 and 8 or 5
})
S0:ComputeAsync(r.Position,F0)
if S0.Status==Enum.PathStatus.Success then return S0:GetWaypoints() end
end)
local Jb=false
if ok and r1 and #r1>0 and not P3() then
if (r1[#r1].Position-F0).Magnitude>y6 then table.insert(r1,{Position=F0}) end
Jb=Db(r1,S0)
end
if S0 then S0:Destroy() end
if Jb then return true end
if P3() then return false end
if not ok or not r1 or #r1==0 then break end
end
end
if P3() then return false end
return Db({{Position=F0}},nil)
end
local function r9(h,r,F0,j0)
return G1(h,r,F0,j0,4,false)
end
function a0.climbStump(h,r,j0)
local function H1(q,W3,s9)
if j0() then return false end
n0(x0,"Stump Field • "..W3)
return G1(h,r,q,j0,2.4,not s9,true)
end
local function A6(p)
if p.X>=212 and p.X<=248 and p.Y>=38 and p.Z>=-36 and p.Z<=61 then return 2 end
if p.X>=198 and p.X<212 and p.Y>=16 and p.Z>=-36 and p.Z<=61 then return 1 end
return 0
end
local function B6()
local p=r.Position
if p.Y>=63 and p.Z< -34 then return true end
if A6(p)==0 then
if not H1(WP.chan_cau_thang_10,"Chân dốc",true) then
if j0() or A6(r.Position)==0 then return false end
end
p=r.Position
end
if A6(p)==1 then
if not H1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (A6(p)==2 and p.X<218 and p.Z>42) then
if not H1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if A6(p)~=2 then return false end
if not H1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for E5=1,2 do
if j0() then return false end
if B6() then return true end
if j0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,F0,S2)
local J7=c0=="Pepper Patch"
local C6=Vector3.new(-365.53,97.8,485.64)
if not J7 and c0~="Coconut Field" then return false end
local H2=x1
local function j0()
return x1~=H2 or S2() or not a0.scriptEnabled or not r.Parent
or l0.Character~=r.Parent or h.Health<=0
end
local function H1(x,y,z,o0)
if j0() then return false end
n0(x0,c0.." • "..o0)
return G1(h,r,Vector3.new(x,y,z),j0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=x1 or p.Y<76 then a0.middleRoot=nil end
if J7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,x1
end
local function Me()
local t9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Kb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local b1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then b1=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then b1=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then b1=2 end
for i=b1,#t9 do
local q=t9[i]
if j0() then return false end
n0(x0,c0.." • Bậc đá "..i.."/4")
if not Kb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local K7=Vector3.new(-272,5,318)
if not H1(K7.X,K7.Y,K7.Z,"Chân đá") and (j0() or (r.Position-K7).Magnitude>9) then return false end
n0(x0,c0.." • Bậc đá 1/4")
end
local W0,f4=os.clock(),-math.huge
local C0,Lb=math.huge,W0
while not Kb(q) do
if j0() then return false end
local b0=os.clock()
if b0-W0>5 or (i>1 and r.Position.Y<t9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local T0=q-r.Position
local U1=math.sqrt(T0.X^2+T0.Z^2)
h:MoveTo(q)
if U1<C0-0.5 then C0,Lb=U1,b0 end
local Mb=b0-Lb>=0.35
local f3=U1<22 or (i==1 and U1<=28)
if T0.Y>3 and (f3 or (Mb and U1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-f4>0.32 then
f4=b0
h.Jump=true
if Mb then
n0(x0,c0.." • Nhảy bậc "..i.."/4")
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
if not Me() or j0() then return false end
p=r.Position
end
local function Ne()
if not H1(-328,50,398,"Đến khe đá") or j0() then return false end
n0(x0,c0.." • Nhảy khe đá")
local Nb=Vector3.new(-339,81.5,455)
local Ob=Vector3.new(0,0,1)
local i0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function Pb()
if not j0() then h:Move(Ob,false) end
end
local Oe=pcall(function()
Z2:BindToRenderStep(i0,Enum.RenderPriority.Input.Value+1,Pb)
end)
local ok,j2=pcall(function()
local W0=os.clock()
local f4=W0-1
local F5,j1,Qb=r.Position.Y,W0,r.Position.Z
while not j0() do
local b0,d0=os.clock(),r.Position
local y2=h.FloorMaterial~=Enum.Material.Air
if y2 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>F5+1 then F5,j1=d0.Y,b0 end
if d0.Z>Qb+0.8 then Qb,j1=d0.Z,b0 end
if b0-W0>9 or b0-j1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Nb.X-d0.X)/math.max(5,Nb.Z-d0.Z),-0.85,0.85)
elseif b0-j1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-j1)*7),-0.95,0.95)
end
Ob=Vector3.new(dx,0,1).Unit
Pb()
if y2 and d0.Z>=403 and d0.Z<432 and b0-f4>=0.23 then
f4=b0
h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end)
if Oe then Z2:UnbindFromRenderStep(i0) end
if not ok then warn("BeeField gap",j2) end
if not j0() then h:Move(Vector3.zero,false) end
return ok and j2
end
local D6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
D6=Ne()
if j0() then return false end
p=r.Position
if not D6 then a0.gapRetry=os.clock()+20 end
end
if D6 and J7 then a0.middleRoot,a0.middleTrip=r,x1 end
local Rb=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not D6 and not Rb and (p.Y<64 or p.Z<385) then
if not H1(-368,50,385,"Cổng 35") then return false end
if not H1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Rb then
if not H1(-423,50,405,"Chân bậc phải") then return false end
end
local function Sb(x,y,z,o0)
n0(x0,c0.." • "..o0)
local q0=Vector3.new(x,y,z)
local W0,f4=os.clock(),-math.huge
while not j0() do
local b0=os.clock()
local T0=q0-r.Position
local R3=h.FloorMaterial~=Enum.Material.Air
if R3 and math.abs(T0.Y)<3 and T0.X^2+T0.Z^2<=12 then return true end
if b0-W0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(q0)
if R3 and T0.Y>3 and b0-f4>=0.3 then
f4=b0
h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end
if not Sb(-427,59.6,419,"Bậc phải") then return false end
if not Sb(-425,71.5,435,"Bậc đầu") then return false end
if not H1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if J7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not H1(-315,71.5,512,"Mép Coconut") then return false end
if not H1(-383,71.5,455,"Chân bậc") then return false end
if not H1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,x1
end
if a0.middleRoot==r then
if (r.Position-C6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not H1(C6.X,C6.Y,C6.Z,"Spirit Bear") then return false end
end
if j0() or h.FloorMaterial==Enum.Material.Air or (r.Position-C6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not H1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not H1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not D6 then
if p.Y>90 and not H1(-385,97.5,483,"Spirit Bear") then return false end
if not H1(-381,71.5,453,"Xuống Coconut") then return false end
if not H1(-332,81.5,452,"Mép bậc") then return false end
end
if j0() then return false end
n0(x0,"→ "..c0)
return G1(h,r,F0,j0,4,false)
end
local function u9(h,r,r1,F0,o0,S2,Pe)
local H2=x1
local function j0()
return H2~=x1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or l0.Character~=r.Parent or h.Health<=0 or (S2 and S2())
end
n0(x0,o0)
if Pe and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,j0) then
if not j0() then task.wait(0.45) end
return false
end
r1={WP.cong_10}
end
if G1(h,r,F0,j0,4,false) then return true end
if j0() then return false end
n0(x0,o0.." • Đổi tuyến")
local Qe=r.Position
for i,p in ipairs(r1 or {}) do
if j0() then return false end
if (r.Position-F0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=xb then continue end
if not G1(h,r,p,j0,4,true,false,r1[i+1] or F0,r1[i-1] or Qe) and not G1(h,r,p,j0,4,false) then break end
end
if j0() then return false end
local L7=G1(h,r,F0,j0,4,false)
if not L7 and not j0() then task.wait(0.4) end
return L7
end
function a0.field()
if a0.autoQuest then return a0.questField or M1[1] end
local b=a0.boost
if b and g0.followBoost and b.base==M1[1] and b.untilTime>os.clock() then return b.name end
return M1[1]
end
function a0.bagTrip(m0,K0,f0)
local z2=not f0
local P3=false
local function M7()
if P3 then return true end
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
local Tb=c6.Value
if Tb>0 and y4.Value<Tb then
P3=true
d2=false
K0:MoveTo(p)
return true
end
return false
end
local function g4(j0)
local W0=os.clock()
local y2
while not z2 do
if j0() or M7() then return false end
if z2 then break end
local b0=os.clock()
if K0.FloorMaterial~=Enum.Material.Air then
y2=y2 or b0
if b0-y2>=0.35 then break end
else
y2=nil
end
if b0-W0>=2 then break end
task.wait(0.05)
end
return true
end
return M7,g4,function() z2=true end
end
local function Ub()
local c0=a0.field()
return c0,Z0[c0]
end
local function G5()
A2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
A2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function Re(I1, v9)
I1    = I1    or 3
v9 = v9 or 0.3
for i = 1, I1 do
G5()
task.wait(v9)
end
end
local function Vb(K0, s0)
local G2 = l0:FindFirstChild("SpawnPos")
if not G2 then return end
if (G2.Value.Position - w6).Magnitude > 0.1 then return end
local Se = workspace:WaitForChild("HivePlatforms")
for _, h4 in ipairs(Se:GetChildren()) do
if not a0.autoFarm then return end
local N4 = h4:FindFirstChild("PlayerRef")
if N4 and N4.Value == l0.Name then
local E6 = h4:FindFirstChild("Platform")
if E6 then r9(K0, s0, E6.Position, nil) end
return
end
if N4 and N4.Value ~= nil and N4.Value ~= "" then continue end
local E6 = h4:FindFirstChild("Platform")
if not E6 then continue end
if not r9(K0, s0, E6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
Re(1, 0.3)
if (G2.Value.Position - w6).Magnitude > 0.1 then
print("✅ Claimed:", h4.Name); return
end
if N4 and N4.Value == l0.Name then
print("✅ Claimed (ref):", h4.Name); return
end
end
end
local function w9(L0)
if L0:IsA("BasePart") then return L0.Position end
if L0:IsA("Model") then
if L0.PrimaryPart then return L0.PrimaryPart.Position end
local bp = L0:FindFirstChildWhichIsA("BasePart", true)
if bp then return bp.Position end
local ok, Te = pcall(function() return L0:GetPivot().Position end)
return ok and Te or nil
end
return nil
end
local function Wb(L0)
local i4 = L0:FindFirstChild("Owner") or L0:FindFirstChild("Player")
if i4 then
if i4:IsA("ObjectValue") then return i4.Value == l0 end
if i4:IsA("StringValue") then return i4.Value == l0.Name end
if i4:IsA("IntValue") or i4:IsA("NumberValue") then return i4.Value == l0.UserId end
end
local x9 = L0:GetAttribute("Owner") or L0:GetAttribute("UserId")
if x9 ~= nil then
return x9 == l0.Name or x9 == l0.UserId
end
return nil
end
local function Ue(h1, I0)
local O4 = workspace:FindFirstChild("Gadgets")
if not O4 then return false end
local F6 = D4[I0]
if F6 then
for i = #F6, 1, -1 do
local N7 = F6[i]
if not N7 or not N7.Parent or N7.Parent ~= O4 then
table.remove(F6, i)
else
local d0 = w9(N7)
if d0 and Z1(d0, h1) then
return true
end
end
end
if #F6 == 0 then D4[I0] = nil end
end
for _, s in ipairs(O4:GetChildren()) do
if Wb(s) == true then
local d0 = w9(s)
if d0 and Z1(d0, h1) then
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
local function Ve(K0, s0, h1, I0)
if not A7 then return end
if Ue(h1, I0) then
E4[I0] = 0
u5[I0]  = nil
return
end
if (E4[I0] or 0) >= me then return end
local Xb = u5[I0]
if Xb and os.clock() < Xb then return end
local O4 = workspace:FindFirstChild("Gadgets")
if not O4 then return end
local J2 = h1.pos
if (s0.Position - J2).Magnitude > 8 then
local L7 = r9(K0, s0, J2, function()
return not a0.autoFarm or not A7 or a0.field()~=I0 or d2 or K0.Health <= 0
end)
if not L7 then return end
end
local S3 = {}
for _, L0 in ipairs(O4:GetChildren()) do
S3[L0] = true
end
A2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
A2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local O7 = {}
local E3 = os.clock() + 1.0
while os.clock() < E3 do
task.wait(0.1)
if not s0 or not s0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(K0,s0) then break end
for _, L0 in ipairs(O4:GetChildren()) do
if not S3[L0] and Wb(L0) ~= false then
local d0 = w9(L0)
if d0 and Z1(d0, h1) and (d0 - s0.Position).Magnitude <= 18 then
table.insert(O7, L0)
end
end
end
if #O7 > 0 then break end
end
if #O7 > 0 then
D4[I0]      = O7
E4[I0] = 0
u5[I0]  = nil
else
E4[I0] = (E4[I0] or 0) + 1
u5[I0]  = os.clock() + ne
end
end
local H5      = {}
local P7 = true
local Yb = nil
for _,t in ipairs(Y3) do if not k1.extra[t.id] then r7[t.id]=t.name end end
local I5 = P8
local j4={}
do
local K2=setmetatable({},{__mode="k"})
local We={10,45,math.huge}
local function A4(t)
local a=K2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or j9(t)~=a.id then
K2[t]=nil
return nil
end
end
return a
end
function j4.allowed(t,b0)
if not t or t.Parent~=I5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=A4(t)
if a and b0<a.untilTime then return false end
local y9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if y9 and y9:IsA("Decal") then
if y9.Transparency>=0.99 then
local d4=t:FindFirstChild("BackDecal")
if not d4 or not d4:IsA("Decal") or d4.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function j4.mark(t,k4)
if t.Parent~=I5 then return end
local a=A4(t) or {id=j9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=k4 and math.huge or os.clock()+We[math.min(a.tries,3)]
K2[t]=a
end
function j4.remove(t) K2[t]=nil end
end
local function Xe()
table.clear(H5)
local I0 = a0.field()
if not I0 then return end
local h1 = Z0[I0]
if not h1 then return end
for _, P0 in ipairs(I5:GetChildren()) do
if P0.Name == "C" and P0:IsA("BasePart") and Z1(P0.Position, h1) then
H5[P0] = true
end
end
P7 = false
end
a0.connect(I5.ChildAdded,function(P0)
if P0.Name ~= "C" or not P0:IsA("BasePart") then return end
local I0 = a0.field()
if not I0 then return end
local h1 = Z0[I0]
if h1 and Z1(P0.Position, h1) then
H5[P0] = true
end
end)
a0.connect(I5.ChildRemoved,function(P0)
H5[P0] = nil
a0.decals[P0]=nil
j4.remove(P0)
end)
local y0={}
W3="Misc"
local function Ye()
local J5,s1,P4={}, {}, {}
local G6,Zb={},{}
local z9=Ua
local R0,j1,C0,ac,l4,H6,g1,bc=nil,0,math.huge,0,nil,{},0,0
local Q7=0
local function D1(p) return Vector3.new(p.X,0,p.Z) end
local function u1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local K5,m4,Q4={},{},{}
local R7=setmetatable({},{__mode="k"})
local t3=setmetatable({},{__mode="k"})
local N0,g3
local function S7(p,b0,n1)
for _,b in ipairs(m4) do
if n1 and b.plant==n1 then return b end
end
local b={p=p,t=b0,plant=n1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(m4,b)
return b
end
local function Ze(x,p,b0)
if t3[x] then return t3[x] end
local k2,V1=nil,math.huge
for n1,J2 in pairs(Q4) do
local d=u1(p,J2)
if d<12 and d<V1 and math.abs(J2.Y-p.Y)<40 then
k2,V1=n1,d
end
end
if k2 then t3[x]=S7(Q4[k2],b0,k2);return t3[x] end
for _,b in ipairs(m4) do
local d=u1(p,b.p)
if math.abs((K5[x] or b0)-b.t)<1.4 and d<V1 and d<(b.plant and 40 or 22) then
k2,V1=b,d
end
end
t3[x]=k2 or S7(p,b0,nil)
return t3[x]
end
local I6=setmetatable({},{__mode="k"})
local cc=0
local function af(b0)
for x,K3 in pairs(I6) do
local K4=K3.origin
if not x.Parent then
I6[x]=nil
elseif not x:IsDescendantOf(K3.plant) or u1(x.Position,K4)>3.5
or x.Position.Y-K4.Y>3.5 then
J5[x]="petal"
K5[x]=b0
I6[x]=nil
t3[x]=S7(K3.center,b0,K3.plant)
end
end
end
local function bf(b0)
if b0<cc then return end
cc=b0+0.10
af(b0)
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
for _,A0 in ipairs(n1:GetDescendants()) do
if A0.Name=="Petal" and A0:IsA("BasePart") and not I6[A0] and not J5[A0] then
I6[A0]={origin=A0.Position,center=J2.Position,plant=n1}
end
end
end
end
end
for n1,p in pairs(Q4) do
if n1.Parent~=b2 or not (n1:FindFirstChild("Pistil") or n1:FindFirstChild("Stem")) then
S7(p,b0,n1)
Q4[n1]=nil
end
end
end
local function cf(x)
if not x:IsA("BasePart") then return end
local n=x.Name:lower():gsub("[%s_%-]","")
if x:IsDescendantOf(I5) then return end
if n=="crosshair" or n=="precisetarget" or n=="targetpractice" then return "precise" end
if n=="bubble" or n=="bubblepart" then return "bubble" end
if n=="petal" or n=="bloompetal" or n=="petaldrop" or n=="petalpart" then return "petal" end
if x:IsDescendantOf(z9) or (x.Parent and x.Parent.Name=="Warnings") then return "effect" end
end
local T7=setmetatable({},{__mode="k"})
local dc={}
local df={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function ec(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local u0=x
local R4=false
for _=1,4 do
if not u0 or u0==z9 or u0==workspace or u0.Name=="Crosshairs" then break end
for _,i0 in ipairs(df) do
local E0=u0:GetAttribute(i0)
local S4=u0:FindFirstChild(i0)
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
u0=u0.Parent
end
return true
end
local function fc(x)
if T7[x] then return end
local b0=os.clock()
local f0=j5(x) or "_"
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
T7[x]={index=y1,group=b2}
end
local function o4(x)
local k=cf(x)
if k=="effect" then G6[x]=true
elseif k then
if k=="precise" and ec(x) then fc(x) end
J5[x]=k;K5[x]=os.clock()
end
end
local function U7(x)
Zb[x]=nil;G6[x]=nil;J5[x]=nil;s1[x]=nil;H6[x]=nil;K5[x]=nil;T7[x]=nil
end
local l2={}
local function L5(m0)
if not m0 then return end
table.insert(l2,m0.DescendantAdded:Connect(o4))
table.insert(l2,m0.DescendantRemoving:Connect(U7))
for _,x in ipairs(m0:GetDescendants()) do o4(x) end
end
L5(z9)
for _,c0 in ipairs({"Bubbles","Crosshairs","Petals","Warnings"}) do
L5(workspace:FindFirstChild(c0))
end
local n4=workspace:FindFirstChild("Happenings")
if n4 then
local function gc(x)
if not x:IsA("BasePart") then return end
local f1=x.Parent
while f1 and f1~=n4 do
if f1.Name=="Bloom" then return end
f1=f1.Parent
end
o4(x)
end
table.insert(l2,n4.DescendantAdded:Connect(gc))
table.insert(l2,n4.DescendantRemoving:Connect(U7))
for _,x in ipairs(n4:GetDescendants()) do gc(x) end
end
table.insert(l2,workspace.ChildAdded:Connect(function(x)
if table.find({"Bubbles","Crosshairs","Petals","Warnings"},x.Name) then L5(x)
elseif x:IsA("BasePart") then o4(x) end
end))
table.insert(l2,workspace.ChildRemoved:Connect(U7))
for _,x in ipairs(workspace:GetChildren()) do if x:IsA("BasePart") then o4(x) end end
F1.Destroying:Connect(function()
for _,c in ipairs(l2) do c:Disconnect() end
table.clear(J5);table.clear(G6);table.clear(Zb);table.clear(s1);table.clear(K5);table.clear(Q4);table.clear(m4)
end)
local function hc(p,r)
table.insert(P4,{p=D1(p),r=r})
end
local function ef(d0,b0)
if b0<Q7 then return end
Q7=b0+0.075
table.clear(P4)
if g0.mobs then
for _,m in ipairs(x4:GetChildren()) do
local A0=m:IsA("BasePart") and m or D7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if A0 and (not h or h.Health>0) and math.abs(A0.Position.Y-d0.Y)<20 and u1(A0.Position,d0)<170 then
hc(A0.Position,g0.gap+1.5)
end
end
end
if g0.red then
for x in pairs(G6) do
if not x.Parent then G6[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local u3=math.max(s.X,s.Z)
if u3<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local T4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if T4<=3 then
hc(x.Position,u3/2+2.5)
end
end
end
end
local function J6(p)
local v=math.huge
for _,h in ipairs(P4) do v=math.min(v,u1(p,h.p)-h.r) end
return v
end
local function p4(a,b)
if #P4==0 then return true end
local v=D1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(P4) do
local t=math.clamp(D1(h.p-a):Dot(v)/d,0,1)
if u1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function q3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and Z1(p,f)
end
local function go(h,p,b0)
if not l4 or u1(l4,p)>0.8 or b0-ac>0.32 then
h:MoveTo(p); ac=b0; l4=p
end
end
function y0.escape(h,m0,f)
local b0,d0=os.clock(),m0.Position
ef(d0,b0)
if J6(d0)>=0 then return false end
local o1,V1=d0,J6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if q3(p,f) then
local m=math.min(4,J6(p))-r*0.06
if m>V1 and J6(d0:Lerp(p,0.5))>=J6(d0)-0.1 then o1,V1=p,m end
end
end
if V1>1 then break end
end
R0=nil; go(h,o1,b0)
n0(x0,"Né nguy hiểm")
n0(ui.live,"Đang né  ·  "..#P4.." vùng")
return true
end
local c1,A9
local function ic()
c1=nil
N0=nil;g3=nil;R0=nil;l4=nil;Q7=0
table.clear(s1);table.clear(H6);g1=0
end
y0.reset=ic
a0.avoidDuringMove=function(h,r)
if not g0.mobs and not g0.red then return false end
local _,f0=j5(r)
return y0.escape(h,r,f0)
end
function y0.tokenTurn()
if g3 then g3=nil end
end
function y0.safe(d0,p)
return not (g0.mobs or g0.red) or p4(d0,p)
end
local q4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function ff(x,p,d0,R3,b0)
local a=R7[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
R7[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local T4=p.Y-R3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local L2=D1(d0-a.player)
local v2=D1(a.landing-a.player)
local B9=L2:Dot(L2)
if B9>0.0001 and B9<400 then
local u=math.clamp(v2:Dot(L2)/B9,0,1)
if (v2-L2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local gf=math.clamp(T4/math.max(12,-a.v.Y),0,0.42)
local K6=D1(a.v)*gf
if K6.Magnitude>9 then K6=K6*(9/K6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+K6,a.v.Y
end
local jc
local function hf(f)
local M5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if M5 and a0.questField==M5.field and f==Z0[M5.field] then
return true,M5.mode,M5.colors,M5.key
end
return g0.petal,g0.petalMode,g0.petalColors,nil
end
function y0.step(h,r,f,jf)
local L6,O1,v3,C9=hf(f)
if C9~=jc then
N0=nil;g3=nil;Q7=0;jc=C9
end
y0.preferred=nil
if not (g0.mobs or g0.red or L6 or g0.precise or g0.bubble) then
if R0 or N0 then ic() end
return false
end
local d0,b0=r.Position,os.clock()
local D9=A9 or b0
local z6=c1 and b0-A9<0.25 and u1(d0,c1)<20 and c1 or d0
c1,A9=d0,b0
local L2=D1(d0-z6)
local function kf(p,x)
local W0=math.clamp(((K5[x] or D9)-D9)/math.max(0.001,b0-D9),0,1)
local t=math.clamp(D1(p-z6):Dot(L2)/math.max(0.001,L2:Dot(L2)),W0,1)
return u1(z6+L2*t,p)<1.75
end
local function L4(q,U4,kc)
local F3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local J1=q+U4*F3
if q3(J1,f) and p4(d0,J1) and (not kc or kc(d0,J1)) then return J1 end
F3*=0.5
end
return q
end
if L6 then bf(b0) else N0=nil;g3=nil end
if (g0.mobs or g0.red) and y0.escape(h,r,f) then return true end
if not (g0.mobs or g0.red) then table.clear(P4) end
if not g0.precise and not L6 and not g0.bubble then return false end
if g1>0 and b0-bc>5 then table.clear(H6);g1=0 end
if g3 and b0-g3>1.2 then g3=nil end
local M6,o1,z1,N5=math.huge
local m2,q0=0,nil
local N6,O6=nil,math.huge
local V7,W7=nil,math.huge
local E9=false
local P6={}
for x,k in pairs(J5) do
if not x.Parent then U7(x);continue end
if k=="petal" then
if not L6 or g3 or x.Transparency>=0.99 then continue end
local p=x.Position
local R3=f and f.pos.Y or d0.Y-3
if p.Y<R3-5 or p.Y>R3+85 or not q3(Vector3.new(p.X,R3,p.Z),f) then continue end
local C4=O1~=1 and v3[tostring(ui.petalColor(x.Color))]
if O1==3 and not C4 then continue end
local b=Ze(x,p,b0)
if N0 and b~=N0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=ff(x,p,d0,R3,b0)
if not q then continue end
if not q3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local e1=R7[x]
if e1.axis then
local X7=D1(e1.point-d0)
if X7:Dot(e1.axis)<=0 or b0>=e1.deadline then
e1.done=true
continue
end
if e1.refine and b0>e1.started+0.015 then
e1.refine=false
local Y7=D1(q-d0)
if b0-e1.started<0.18 and X7.Magnitude>3.5
and Y7:Dot(e1.axis)>0.7*Y7.Magnitude and p4(d0,q) then
e1.point=q
e1.axis=Y7*(1/math.max(0.001,Y7.Magnitude))
end
end
q=e1.point
end
if u1(d0,q)<=2.2 then
e1.done=true
continue
end
e1.landing,e1.player,e1.sampleTime=q,d0,b0
if N0==b then m2+=1 end
if (s1[x] or 0)>b0 then continue end
if not p4(d0,q) then continue end
local d=u1(d0,q)
local Y1=O1==2 and C4==true
if (Y1 and not E9) or (Y1==E9 and d<M6) then
M6,o1,z1,N5,E9=d,x,k,b,Y1
local U4=e1.axis or (D1(q-d0)*(1/d))
q0=L4(q,U4)
end
continue
end
if not g0[k] then continue end
local p=x.Position
if not q3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=u1(d0,p)
if k=="precise" then
if not ec(x) then
table.insert(P6,p)
continue
end
fc(x)
if g0.preciseLast and T7[x].index~=3 then
table.insert(P6,p)
continue
end
if H6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>g0.radius and R0~=x and not (g1>0 and g1<3) then continue end
elseif k=="bubble" then
if d>g0.radius then continue end
else continue end
if (s1[x] or 0)>b0 then continue end
if kf(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
H6[x]=true;g1=g0.preciseLast and 3 or g1%3+1;bc=b0
end
s1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not p4(d0,p) then continue end
if k=="precise" then
if d<W7 then V7,W7=x,d end
elseif d<O6 then N6,O6=x,d end
end
if N0 then
if m2>0 then N0.empty=nil else N0.empty=N0.empty or b0 end
if (N0.empty and b0-N0.empty>=0.38) or b0-N0.t>12 then
N0=nil;g3=b0;o1=nil
end
end
if V7 then
o1,z1,N5,q0=V7,"precise",nil,V7.Position
if #P6>0 then
local function Z7(a,b)
local M0=D1(b-a)
for _,p in ipairs(P6) do
local u=math.clamp(D1(p-a):Dot(M0)/math.max(0.001,M0:Dot(M0)),0,1)
if u>0 and u1(a+M0*u,p)<3.2 then return false end
end
return true
end
if not Z7(d0,q0) then
local M0=D1(q0-d0)
local B2=Vector3.new(-M0.Z,0,M0.X)*(1/math.max(1,M0.Magnitude))
local F9,lc=nil,math.huge
for _,p in ipairs(P6) do
for _,v2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+B2*v2
local N2=u1(d0,q)+u1(q,q0)
if N2<lc and q3(q,f) and p4(d0,q) and p4(q,q0)
and Z7(d0,q) and Z7(q,q0) then F9,lc=q,N2 end
end
end
if F9 then q0=F9 else R0=nil;l4=nil;return false end
else
q0=L4(q0,D1(q0-d0)*(1/math.max(0.001,W7)),Z7)
end
else
q0=L4(q0,D1(q0-d0)*(1/math.max(0.001,W7)))
end
else
if N6 and (not o1 or O6<M6) then
o1,z1,N5,q0,M6=N6,"bubble",nil,L4(N6.Position,D1(N6.Position-d0)*(1/math.max(0.001,O6))),O6
end
if o1 or N0 then
local r4,n,Y1=y0.bestToken(r,f,jf)
if Y1 and (not o1 or u1(d0,r4.Position)<=M6) then
y0.preferred={r4,n}
R0=nil;l4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not o1 then
R0=nil
if L6 and (C9 or g0.digBloom) and not N0 and not g3 and f then
local n1,mc,k2=nil,nil,math.huge
for a8,J2 in pairs(Q4) do
local q=Vector3.new(J2.X,d0.Y,J2.Z)
local d=u1(d0,q)
if not a8.Parent or d>g0.radius or d>=k2 or not q3(q,f) or not p4(d0,q) then continue end
local nc=false
for _,b in ipairs(m4) do if b.plant==a8 then nc=true;break end end
if not nc and (s1[a8] or 0)<=b0 then n1,mc,k2=a8,q,d end
end
if n1 then
if y0.tree~=n1 or k2<y0.treeBest-0.6 then
y0.tree,y0.treeBest,y0.treeAt=n1,k2,b0
elseif b0-y0.treeAt>(k2<=4 and 12 or 2) then
s1[n1]=b0+5;y0.tree=nil;return false
end
n0(x0,"Đào cây Petal")
if k2>4 then go(h,mc,b0)
else a0.digBloomOnce(b0) end
return true
end
end
y0.tree=nil;l4=nil
return false
end
if N5 then N0=N5 end
if N5 then
local e1=R7[o1]
if not e1.axis then
local U4=D1(e1.landing-d0)
e1.axis=U4*(1/math.max(0.001,U4.Magnitude))
e1.point=e1.landing
e1.started=b0
e1.refine=e1.v.Magnitude<0.01
e1.deadline=b0+math.clamp(U4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
R0=o1
n0(x0,"Petal • "..math.floor(u1(d0,q0)).." stud")
go(h,q0,b0)
return true
end
local d=u1(d0,o1.Position)
if R0~=o1 or d<C0-0.6 then R0=o1;j1=b0;C0=d
elseif b0-j1>1.15 then s1[o1]=b0+1.2;R0=nil;l4=nil;return false end
n0(x0,q4[z1].." • "..math.floor(d).." stud")
go(h,q0,b0)
return true
end
end
Ye()
do
local W1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local f0,q0,X0,y1,w0,G9=nil,nil,nil,0,0,0
local function U1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function y0.stopPatrol()
q0=nil
end
function y0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if f0~=f then f0,q0,y1=f,nil,0 end
local m1=math.clamp(h.WalkSpeed*0.13,4,12)
if q0 then
if U1(X0,p)>1 then X0,w0=p,b0 end
if U1(p,q0)>m1 and b0-w0<0.65 and y0.safe(p,q0) then
if b0-G9>0.45 then h:MoveTo(q0);G9=b0 end
return
end
q0=nil
end
for _,v6 in ipairs({0.29,0.15}) do
for _=1,#W1 do
y1=y1%#W1+1
local v2=W1[y1]
local q=Vector3.new(f.pos.X+v2[1]*f.sizeX*v6,p.Y,f.pos.Z+v2[2]*f.sizeZ*v6)
if U1(p,q)>m1+1 and Z1(q,f) and y0.safe(p,q) then
q0,X0,w0,G9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function b8(s0,h1,lf)
if P7 then Xe() end
local b0,d0=os.clock(),s0.Position
local C0,oc,Y1,U1=nil,nil,false,math.huge
for P0 in pairs(H5) do
if not P0.Parent then H5[P0]=nil;continue end
if P0==lf or not j4.allowed(P0,b0) then continue end
local p=P0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if Y1 and d>=U1 then continue end
local id=j9(P0)
local H9=id~=nil and a6[id]==true
if (Y1 and not H9) or (Y1==H9 and d>=U1) then continue end
if Z1(p,h1) and y0.safe(d0,p) then
C0,oc,Y1,U1=P0,id,H9,d
end
end
if C0 then return C0,r7[oc] or (Y1 and "⭐" or "🍯"),Y1 end
return nil,nil,false
end
y0.bestToken=b8
local function mf()
local I9={}
local function V4(v) return Vector3.new(v.X,0,v.Z) end
local function nf(p,F0,c0)
local J9=F0.Y-p.Y
local K9=V4(F0-p).Magnitude
if K9<45 or K9>1100 then return nil end
if J9<=-32 then return "Glide" end
if c0=="Hive" or J9<24 then return nil end
local pc=workspace:FindFirstChild("Toys")
if not pc then return nil end
local C0,h4,V1=nil,nil,math.huge
for _,n3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local n2=pc:FindFirstChild(n3)
local B0=n2 and n2:FindFirstChild("Platform")
if not B0 or not B0:IsA("BasePart") then continue end
local L2=V4(B0.Position-p).Magnitude
local B6=B0.Position.Y-p.Y
if B6>22 or B6< -32 or L2>330 then continue end
local of=V4(F0-B0.Position).Magnitude
local L9=L2+math.abs(B6)*2+of*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and n3=="Red Cannon" then L9-=80 end
if L9<V1 and (L2<K9 or J9>70) then
C0,h4,V1=n3,B0,L9
end
end
return C0,h4
end
local function s9(h,r,B0,j0)
local function M9() return not B0.Parent or j0() end
if not G1(h,r,B0.Position,M9,3,false) or M9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not M9() and V4(B0.Position-r.Position).Magnitude<6 and math.abs(B0.Position.Y-r.Position.Y)<7
end
local function pf(h,r,F0,c0,Q6,j0)
local W0=os.clock()
local K4=r.Position
local I2,O5=false,false
local y2
if Q6 then G5() else h:Move(V4(F0-K4).Unit,false);h.Jump=true end
while not j0() and os.clock()-W0<32 do
local P5=os.clock()-W0
local p,v=r.Position,r.AssemblyLinearVelocity
local T0=V4(F0-p)
local R6=h.FloorMaterial==Enum.Material.Air
if R6 and (not Q6 or p.Y-K4.Y>7 or v.Y>30) then I2=true end
if not I2 and P5>(Q6 and 2.4 or 0.9) then break end
if I2 and not R6 then
y2=y2 or os.clock()
if os.clock()-y2>0.12 then break end
else y2=nil end
if I2 and R6 then
local T4=p.Y-F0.Y
local qc=V4(v)
local qf=v.Y< -1
local rf=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,T4)))/workspace.Gravity
local sf=(T0-qc*rf).Magnitude
local tf=Q6 and T4>0 and sf<27 and T0.Magnitude>12
if not O5 and qf and T4>6 and not tf and not w2:GetFocusedTextBox() then
O5=true
A2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
A2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
n0(x0,"Dù • "..c0)
end
if O5 or not Q6 then
local M4=T0-qc*0.14
h:Move(M4.Magnitude>2 and M4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return I2
end
function a0.airTravel(h,r,F0,c0,S2)
if not g0.air or os.clock()<(I9[c0] or 0) then return end
local function j0()
return not a0.scriptEnabled or not g0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or l0.Character~=r.Parent or S2()
end
if j0() or w2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local O1,B0=nf(r.Position,F0,c0)
if not O1 then return end
I9[c0]=os.clock()+25
local ok,rc=pcall(function()
n0(x0,B0 and ("Đến "..O1) or ("Bay về "..c0))
if B0 and not s9(h,r,B0,j0) then return false end
if j0() or w2:GetFocusedTextBox() then return false end
return pf(h,r,F0,c0,B0~=nil,j0)
end)
I9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",rc) end
if not j0() and (not ok or not rc) then x0.Text="Chuyển sang đường bộ" end
end
end
mf()
local function sc(F0)
local D0=workspace:FindFirstChild("Balloons")
local Y0=D0 and D0:FindFirstChild("HiveBalloons")
if not Y0 then return nil end
local N9,S6=0,false
for _,b in ipairs(Y0:GetChildren()) do
local m0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not m0 then S6=true; continue end
local T0=m0.Position-F0
if math.abs(T0.X)>14 or math.abs(T0.Z)>28 then continue end
local o0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
o0=o0:FindFirstChild(c0)
if not o0 then return nil end
end
local L1=o0.Text:gsub("<.->",""):match("^[^/]+") or ""
local c8=L1:match("[%d%.,]+")
if not c8 then return nil end
local T2=tonumber((c8:gsub("%D","")))
if not T2 then return nil end
N9+=T2
end
if S6 and N9==0 then return nil end
return N9
end
local function uf(W4,P2,T2,b0,w3)
if W4>0 then return false,nil end
if not P2 then return true,nil end
if T2~=0 then return false,nil end
w3=w3 or b0
return b0-w3>=3,w3
end
local function O9()
local pg=l0:FindFirstChildOfClass("PlayerGui")
local o2=pg and pg:FindFirstChild("ScreenGui")
local K1=o2 and o2:FindFirstChild("ActivateButton")
local q1=K1 and K1:FindFirstChild("TextBox")
if not q1 or not K1.Visible then return nil end
local H0=q1.Text:lower()
if H0:find("stop making honey",1,true) then return "running" end
if H0:find("make honey",1,true) then return "start" end
end
local U2 = false
do
local tc=game:GetService("ReplicatedStorage")
local X4,d8,K2,P9,Q9
local function uc(c0)
local L0=tc:FindFirstChild(c0) or tc:FindFirstChild(c0,true)
if not L0 or not L0:IsA("ModuleScript") then return end
local ok,vc=pcall(require,L0)
if ok and type(vc)=="table" then return vc end
end
local function Q5(L0,T6,i0)
if not L0 or type(L0[T6])~="function" then return end
local ok,v
if i0==nil then ok,v=pcall(L0[T6]) else ok,v=pcall(L0[T6],i0) end
if ok and type(v)=="table" then return v end
if i0==nil then ok,v=pcall(L0[T6],L0) else ok,v=pcall(L0[T6],L0,i0) end
if ok and type(v)=="table" then return v end
end
local function wc()
local E0=workspace:FindFirstChild("OsTime")
local n=E0 and tonumber(E0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function vf()
local b0=os.clock()
if not P9 or b0-P9>15 then
P9=b0
X4=X4 or uc("ClientStatCache")
end
if g0.followBoost and not d8 and (not Q9 or b0-Q9>15) then
Q9=b0
d8=uc("BuffTileModule")
end
local v1=Q5(X4,"Get") or (X4 and X4.ToyTimes and X4) or {}
local I1=v1.ToyTimes
if type(I1)~="table" then I1=Q5(X4,"Get","ToyTimes") end
if type(I1)=="table" and I1.ToyTimes then I1=I1.ToyTimes end
if type(I1)=="table" and not I1.CoreStats and not I1.Eggs then K2=I1 else K2=nil end
return v1
end
local function e8(e)
if not e.pad then return end
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
if not m0 or (m0.Position-e.pad.Position).Magnitude>6 then return end
local o2=pg:FindFirstChild("ScreenGui")
local K1=o2 and o2:FindFirstChild("ActivateButton")
local q1=K1 and K1:FindFirstChild("TextBox")
if not q1 or not K1.Visible then return end
local H0=q1.Text:lower():gsub("<[^>]+>","")
local c0=e.name:lower()
if not H0:find(c0,1,true) or H0:find("ticket") or H0:find("cost") or H0:find("buy") then return end
if c0=="field booster" and (H0:find("blue") or H0:find("red")) then return end
local h,m,s=H0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=H0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local wf,xf,yf=H0:match("(%d+)%s*h"),H0:match("(%d+)%s*m"),H0:match("(%d+)%s*s")
local x3=(tonumber(wf) or 0)*3600+(tonumber(xf) or 0)*60+(tonumber(yf) or 0)
if x3>0 then return x3 end
if H0:find("%d") or H0:find("wait") or H0:find("cooldown") or H0:find("require") then return end
if H0:find("use "..c0,1,true) or H0:find("use the "..c0,1,true) then return 0 end
end
local function zf(v0,b0)
local X1=e8(v0)
if X1 and X1<=3600 then
v0.wealthUntil=b0+X1
elseif not v0.wealthUntil then
v0.wealthUntil=b0+math.max(0,3600-time())
end
local w0=K2 and K2[v0.name]
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if w0 and w0>1e12 then w0=w0/1000 end
if w0 and w0>b0-3600 and w0<=b0 and w0>(v0.wealthStamp or 0) then
v0.wealthStamp=w0
if not X1 then v0.wealthUntil=math.max(v0.wealthUntil,w0+3600) end
end
return math.clamp(math.ceil(v0.wealthUntil-b0),0,3600)
end
local function X7(v0,n2,b0)
if v0.name=="Wealth Clock" then return zf(v0,b0) end
if not n2 or n2:FindFirstChild("CostType") or n2:FindFirstChild("CostAmount") then return end
local xc=n2:FindFirstChild("Cooldown")
local f8=xc and tonumber(xc.Value)
if not f8 or f8<=0 then return end
local X1=e8(v0)
if X1 and X1>0 and X1<=f8+1 then v0.observedUntil=b0+X1 end
if v0.observedUntil and v0.observedUntil>b0 then return math.ceil(v0.observedUntil-b0) end
local w0=K2 and K2[v0.name]
if w0==nil then
local Y0=l0:FindFirstChild("ToyTimes")
local v=Y0 and Y0:FindFirstChild(v0.name)
if v then w0=v.Value elseif K2 then return 0
elseif v0.knownUntil and v0.knownUntil>b0 then return math.ceil(v0.knownUntil-b0)
elseif X1==0 then return 0 else return end
end
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if not w0 then return end
if w0==0 then return 0 end
if w0>1e12 then w0=w0/1000 end
if w0<1000000000 or w0>b0+10 then return end
v0.knownUntil=f8+w0
return math.max(0,math.ceil(v0.knownUntil-b0))
end
local function yc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function g8(t,b0)
if type(t)~="table" then return end
local J1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local W0=tonumber(t.TimerStart or t.StartTime or t.Start)
local x3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not J1 and W0 and x3 then J1=W0+x3 end
if J1 and J1>b0 and J1<b0+86400 then return J1 end
if W0 and x3 and W0>0 and W0<1000000000 and x3>0 and x3<=86400 then
local h8=workspace:FindFirstChild("ServerTime")
local t0=h8 and tonumber(h8.Value)
if t0 and t0>=W0 and t0<W0+x3 then return b0+W0+x3-t0 end
end
end
local function Af(v1,b0)
local C1={}
for c0 in pairs(Z0) do
local o0=c0.." Boost"
local p0=type(v1.FieldBoosts)=="table" and v1.FieldBoosts[c0]
local i8=v1.ActiveBuffs or v1.Buffs
local J1=g8(p0,b0) or g8(type(i8)=="table" and i8[o0],b0)
if not J1 and d8 then
local V2=Q5(d8,"GetBuffTile",o0)
J1=g8(V2,b0) or g8(V2 and V2.Timer,b0)
end
if J1 then C1[c0]=J1 end
end
return C1
end
local y3={}
local function M3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(vf)
if ok then a0.machineStats=p0 else K2=nil end
a0.readingStats=false
end)
end
local v1=a0.machineStats or {}
local b0=wc()
local Y0=workspace:FindFirstChild("Toys")
local v5=false
for _,v0 in ipairs(ui.stations) do
local n2=Y0 and Y0:FindFirstChild(v0.name)
local B0=n2 and n2:FindFirstChild("Platform")
v0.pad=B0 and B0:IsA("BasePart") and B0 or nil
local cd=n2 and n2:FindFirstChild("Cooldown")
v0.free=n2 and (v0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not n2:FindFirstChild("CostType") and not n2:FindFirstChild("CostAmount")
v0.left=X7(v0,n2,b0)
v0.sample=os.clock()
v5=v5 or v0.left~=nil
local r0=yc(v0.left)
if not v0.pad and v0.name~="Wealth Clock" then r0="Thiếu máy"
elseif v0.pad and not v0.free then r0="Bỏ qua"
elseif (v0.left or 0)==0 and (v0.retry or 0)>os.clock() then r0="Thử lại sau"
elseif v0.left==nil then r0=a0.usingStation==v0 and "Đang kiểm tra" or "Cần đến máy" end
n0(v0.clock,r0)
v0.clock.TextColor3=r0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if g0.followBoost then
local ok,i8=pcall(Af,v1,b0)
if ok then y3=i8 end
end
if a0.boost and (not g0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=M1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..yc(math.ceil(a0.boost.expires-b0))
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
local R9=0
local function zc(e)
return g0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not w2:GetFocusedTextBox() and e8(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function Ac(e)
if not zc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return g0[e.master] and not (e.booster and a0.boost and g0.followBoost)
end
local function S9()
local t1=a0.oneShot
if not t1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
p1("Use All • Đã xác nhận "..t1.ok.."/"..t1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then S9();return end
if a0.usingStation then p1("Đang sử dụng máy, hãy đợi hoàn tất");return end
M3()
local t1={pending={},total=0,ok=0}
local V0=0
for _,e in ipairs(ui.stations) do
if g0[e.key] then V0+=1 end
if zc(e) then t1.pending[e]=true;t1.total+=1 end
end
if t1.total==0 then
p1(V0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=t1
ui.once.Text="Dừng Use All"
R9=0
end)
local function k2(r)
if U2 or a0.usingStation or os.clock()<R9 then return end
if d2 and a0.autoFarm then return end
if not a0.autoFarm and O9()=="running" then return end
local C0,U1=nil,math.huge
for _,e in ipairs(ui.stations) do
if Ac(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<U1 then C0,U1=e,d end
end
end
if not C0 and a0.oneShot then S9() end
return C0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return k2(r)~=nil
end
local function e2(e)
if w2:GetFocusedTextBox() then return false end
return e8(e)==0
end
function a0.visitStation(h,r)
local e=k2(r)
if not e then return false end
local B0,H2,o5=e.pad,x1,M1[1]
local T9=false
local t1=a0.oneShot
local function j8()
return H2~=x1 or not a0.scriptEnabled or U2 or (d2 and a0.autoFarm)
or a0.oneShot~=t1 or (not t1 and not g0[e.master])
or not g0[e.key] or not B0.Parent or not r.Parent or l0.Character~=r.Parent or h.Health<=0
or o5~=M1[1] or B0.Parent:FindFirstChild("CostType")~=nil or B0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function k8()
if j8() or not Ac(e) or e.pad~=B0 or not e2(e) then return end
local S3=y3
local Bc=os.clock()
G5()
repeat
task.wait(0.2)
if j8() then return end
if e.left and e.left>0 and e.sample>Bc then
T9=true
if e.booster and g0.followBoost then
for c0,J1 in pairs(y3) do
if J1>(S3[c0] or 0)+1 then
a0.boost={name=c0,expires=J1,base=o5,untilTime=os.clock()+J1-wc()}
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
if T9 then
p1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,j2=pcall(k8)
a0.usingStation=nil
if t1 and t1==a0.oneShot then
t1.pending[e]=nil
if ok and j2 then t1.ok+=1 end
if not next(t1.pending) then S9() end
end
R9=os.clock()+1
if not ok then warn("BeeField station",j2) end
if (not ok or not j2) and (not t1 or t1==a0.oneShot or not next(t1.pending)) then
if not j8() or T9 or (t1 and not next(t1.pending)) then e.retry=os.clock()+45 end
if not j8() then p1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local U9 = false
local function l8()
y0.stopPatrol()
a0.autoFarm = not a0.autoFarm
x1+=1
y0.reset()
if not a0.autoFarm then
local h=l0.Character and l0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
n0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
U9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
Be(a0.autoFarm)
end
local function Bf()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function z0(f1,x,y,w,h)
local f=Instance.new("Frame",f1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];G0(f,7)
if w>100 and h>28 then a0.rim(f,0.75) end
return f
end
local function o0(f1,x,y,w,h,A1,H0,n3)
local l=Instance.new("TextLabel",f1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=n3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=A1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=H0
return l
end
local k0=z0(Q2,253,231,237,32)
o0(k0,8,0,82,32,12,"Auto Quest")
local u2=d1(k0,u(139,3),u(94,26),"Danh sách ›")
u2.TextSize=12;u2.BackgroundColor3=e0[3];G0(u2,5)
local z3=z0(Q2,510,-65,338,335)
a0.shade(z3,4,1,90)
a0.rim(z3,0.42)
z3.Visible=false
local Q0=o0(z3,14,4,275,32,15,"Danh sách quest")
local f3=d1(z3,u(302,6),u(28,26),"×")
f3.TextSize=18;G0(f3,5)
local function Cc(on)
z3.Visible=on
u2.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
u2.Activated:Connect(function() Cc(not z3.Visible) end)
f3.Activated:Connect(function() Cc(false) end)
local p1=o0(z3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local s4=Instance.new("ScrollingFrame",z3)
s4.Position=u(10,40);s4.Size=u(318,263);s4.BackgroundTransparency=1
s4.BorderSizePixel=0;s4.ScrollBarThickness=4;s4.CanvasSize=u(0,0)
local v1=z0(Q2,253,99,237,127)
x0.Parent=v1
x0.Position=u(4,2);x0.Size=u(229,19)
x0.TextSize=11;x0.TextTruncate=Enum.TextTruncate.AtEnd
x0.BackgroundTransparency=1
local M0=z0(v1,124,25,1,96);M0.BackgroundColor3=e0[5]
local Cf=e0[6]
local V9=c(255,208,83)
local Df=z0(v1,126,22,108,103)
Df.BackgroundColor3=e0[1]
local function m8(x,y,w,i0,Dc)
o0(v1,x,y,w,11,10,i0,Dc==V9 and V9 or (x>=126 and e0[6] or Cf))
return o0(v1,x,y+11,w,14,11,"—",Dc)
end
local C4=m8(7,24,114,"Field đã chọn")
local Ef=m8(7,51,114,"Field đang farm",e0[2])
local R0=m8(7,78,114,"Quest đang làm")
local R5=o0(v1,7,112,115,13,10,"P/s —  H/s —",e0[2])
R5.RichText=true
R5.BackgroundTransparency=0
R5.BackgroundColor3=e0[1]
R5.TextXAlignment=Enum.TextXAlignment.Center
G0(R5,4)
R0.Size=u(114,22);R0.TextWrapped=true;R0.TextYAlignment=Enum.TextYAlignment.Top
local U6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
U6[i]=m8(131,24+(i-1)*25,104,k,i%2==0 and V9 or e0[2])
end
local x2,V0,s1,h3={},{},{},{}
a0.questChoices=V0
local S5={"Polar Bear","Bucko Bee","Riley Bee"}
local a3={
MushroomBush="Mushroom Field",["Ladybug Bush"]="Clover Field",["Rhino Bush"]="Clover Field",
["Ladybug Bush 2"]="Strawberry Field",["Ladybug Bush 3"]="Strawberry Field",
["Rhino Cave 1"]="Blue Flower Field",["Rhino Cave 2"]="Bamboo Field",["Rhino Cave 3"]="Bamboo Field",
PineappleBeetle="Pineapple Patch",PineappleMantis1="Pineapple Patch",
ForestMantis1="Pine Tree Forest",ForestMantis2="Pine Tree Forest",
["Spider Cave"]="Spider Field",RoseBush="Rose Field",RoseBush2="Rose Field"
}
local function n8(s)
return (s:gsub("<[^>]->",""):gsub("%s+"," "):match("^%s*(.-)%s*$"))
end
local function W9(u0)
local s3={}
local function o4(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=n8(x.Text)
if t~="" then table.insert(s3,t) end
end
end
o4(u0)
for _,x in ipairs(u0:GetDescendants()) do o4(x) end
return s3
end
local function o2() return pg:FindFirstChild("ScreenGui") end
local function V6(q)
return q.npc~=nil and table.find(S5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local o8,p8,X9
local q8,Y4={},{}
local function Y9() X9=true end
local function Ec()
for _,J4 in ipairs(q8) do J4:Disconnect() end
table.clear(q8)
for _,J4 in pairs(Y4) do J4:Disconnect() end
table.clear(Y4)
end
local function L5(v)
Y9()
if not Y4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
Y4[v]=v:GetPropertyChangedSignal("Text"):Connect(Y9)
end
end
local function Ff(v)
Y9()
if Y4[v] then Y4[v]:Disconnect();Y4[v]=nil end
end
F1.Destroying:Connect(Ec)
local function r8()
local m0=o2()
if p8 and o8 and m0 and o8:IsDescendantOf(m0) and not X9 then return p8 end
local Fc=m0 and m0:FindFirstChild("Menus")
local Z9=Fc and Fc:FindFirstChild("Quests",true)
local Z4=Z9 and (Z9:FindFirstChild("Content",true) or Z9)
local C1={}
local Gc=Z4~=o8
if Gc then
Ec()
o8=Z4
p8=nil
if Z4 then
q8[1]=Z4.DescendantAdded:Connect(L5)
q8[2]=Z4.DescendantRemoving:Connect(Ff)
end
end
if not Z4 then return C1 end
local aa=Z4:GetDescendants()
if Gc then for _,v in ipairs(aa) do L5(v) end end
local A3={}
for _,w1 in ipairs(aa) do
if w1.Name~="TitleBar" and not (w1.Name=="Title" and not w1.Parent:FindFirstChild("TitleBar") and w1.Parent.Name~="TitleBar") then continue end
local z0=w1.Parent
local c0=""
for _,s in ipairs(W9(w1)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or C1[c0] then continue end
local q={name=c0,tasks={}}
if w1:IsA("GuiObject") then
table.insert(A3,{y=w1.AbsolutePosition.Y,q=q})
end
for _,O0 in ipairs(S5) do if c0:find(O0,1,true) then q.npc=O0 end end
if not q.npc then
local ba=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local Y0=ba and workspace:FindFirstChild("NPCs")
if Y0 and Y0:FindFirstChild(ba) then q.npc=ba end
end
local v1=a0.machineStats
local N0=v1 and type(v1.Quests)=="table" and v1.Quests.Active
if type(N0)=="table" then
for i0,T3 in pairs(N0) do
if type(T3)=="table" and (i0==c0 or T3.Name==c0 or T3.Title==c0) then
for _,O0 in ipairs(S5) do
if T3.NPC==O0 or T3.Giver==O0 then q.npc=O0 end
end
end
end
end
local X1,Hc=0,0
local ca={}
for _,x in ipairs(z0:GetDescendants()) do
if x==w1 or x:IsDescendantOf(w1) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=n8(x.Text):lower():gsub(",","")
if t=="" then continue end
local J0=x.Parent
if J0~=z0 and not ca[J0] then
local s8=table.concat(W9(J0)," "):lower():gsub(",","")
local _,n=s8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not s8:find("complete!",1,true)) or (n==0 and s8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=s8;ca[J0]=true
end
elseif ca[J0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local j2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(S5) do
if t:find(O0:lower(),1,true) then q.npc=O0;q.ready=true end
end
end
if a or j2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
X1+=1
if j2 then Hc+=1;continue end
local M0=t
if a and not t:find("%a") and x.Parent~=z0 then M0=table.concat(W9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,M0)
end
end
q.ready=q.ready or (X1>0 and X1==Hc) or c0:lower():find("complete!",1,true)~=nil
C1[c0]=q
end
table.sort(A3,function(a,b)return a.y<b.y end)
if #A3>0 and (#A3==1 or A3[1].y<A3[#A3].y) then
local t4={}
for _,x in ipairs(aa) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=n8(x.ContentText or x.Text):lower():gsub(",","")
if t=="" then continue end
local y=x.AbsolutePosition.Y+x.AbsoluteSize.Y/2
local lo,hi=1,#A3
while lo<hi do
local m=math.ceil((lo+hi)/2)
if A3[m].y<=y then lo=m else hi=m-1 end
end
local R1=A3[lo]
if y<=R1.y or t==R1.q.name:lower():gsub(",","") then continue end
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(S5) do
if t:find(O0:lower(),1,true) and (not R1.q.npc or R1.q.npc==O0) then
R1.q.npc=O0;R1.q.handIn=true;R1.q.ready=true
end
end
end
local Ic=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Ic or t:match("^%d+%s*/") or t=="complete!" then
t4[R1]=t4[R1] or {}
table.insert(t4[R1],{y=y,t=t,action=Ic})
end
end
for R1,x2 in pairs(t4) do
table.sort(x2,function(a,b)return a.y<b.y end)
local W6={}
local Jc,S6=0,0
local X1={}
for _,J0 in ipairs(x2) do
local t=J0.t
if not J0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local C0=24
local d6=""
for _,da in ipairs(x2) do
local d=math.abs(da.y-J0.y)
if not da.action and d<C0 then C0=d;d6=" "..da.t end
end
t=t..d6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Jc+=1;continue end
if not a then S6+=1 end
if a and not X1[t] then X1[t]=true;table.insert(W6,t) end
end
if R1.q.handIn then table.clear(R1.q.tasks);R1.q.ready=true
elseif #W6==0 and Jc>0 and S6==0 and #R1.q.tasks==0 then
R1.q.ready=true
elseif #W6>0 then
R1.q.ready=false
for _,M0 in ipairs(R1.q.tasks) do
if not X1[M0] and not M0:match("^%d+%s*/") and not M0:find("complete!",1,true) and not M0:match("^collect ") and not M0:match("^defeat ") then
table.insert(W6,M0)
end
end
R1.q.tasks=W6
end
end
end
p8,X9=C1,false
return C1
end
local function h8(sp)
local t8=sp:FindFirstChild("TimerGui",true)
local o0=t8 and t8:FindFirstChild("TimerLabel",true)
if t8 and t8.Enabled and o0 and o0.Visible then
local t=n8(o0.Text)
local h,m,s=t:match("(%d+):(%d+):(%d+)")
if not h then m,s=t:match("(%d+):(%d+)") end
if m then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
end
local v1=a0.machineStats
local I1=v1 and v1.MonsterTimes
local X0=type(I1)=="table" and tonumber(I1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if X0 and cd and X0>1e9 then return math.max(0,math.ceil(X0+cd.Value-workspace:GetServerTimeNow())) end
end
local ea,u8,fa={},{},{}
local S1
local function ga(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local Gf={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function Hf(i3)
local R4=false
local function Kc(E0)
return E0~=nil and (E0==l0 or E0==l0.Character or E0==l0.Name
or tonumber(E0)==l0.UserId or (typeof(E0)=="Instance" and l0.Character and E0:IsDescendantOf(l0.Character)))
end
for _,i0 in ipairs(Gf) do
local S4=i3:FindFirstChild(i0)
if S4 and S4:IsA("ValueBase") then
if not Kc(S4.Value) then return false end
R4=true
end
local v=i3:GetAttribute(i0)
if v~=nil then
if not Kc(v) then return false end
R4=true
end
end
return R4
end
local function If(D0)
local b0=os.clock()
local ha={}
for c0,q in pairs(D0) do
if not V0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then ha[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local X2,B3={},{}
local function Lc(c0,f0,m2)
if not f0 or not m2 then return end
if m2==0 then
X2[c0]=X2[c0] or {};X2[c0][f0]=true
else B3[c0]=math.min(B3[c0] or math.huge,m2) end
end
local Y0=workspace:FindFirstChild("MonsterSpawners")
local v8
for id,f0 in pairs(a3) do
local z1=ga(id)
local sp=Y0 and Y0:FindFirstChild(id)
local m2=sp and h8(sp)
if m2 and m2>0 then
ea[id]=b0+m2
u8[id]=nil
elseif ea[id] then
m2=math.max(0,math.ceil(ea[id]-b0))
end
if m2 and m2>0 then Lc(z1,f0,m2) end
if not ha[z1] then u8[id]=nil;continue end
if (m2 and m2>0) or u8[id] or (fa[id] or 0)>b0 or (s1[f0] or 0)>b0 then continue end
if S1 and S1.id==id then
if b0-S1.start>75 then fa[id]=b0+90 else v8=S1 end
elseif not v8 and Z0[f0] then
v8={id=id,field=f0,start=b0}
end
end
S1=v8
if S1 then S1.quest=ha[ga(S1.id)] end
for _,i3 in ipairs(x4:GetChildren()) do
local A0=D7(i3)
if A0 and Hf(i3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if i3.Name:lower():find(c0,1,true) then
local f0=j5(A0)
Lc(c0,f0,0)
end
end
end
end
if S1 and X2[ga(S1.id)] then S1=nil end
return X2,B3
end
function a0.checkSpawn(h,r,f0)
if not a0.autoQuest or not S1 or S1.field~=f0 then return false end
local p=S1
local Y0=workspace:FindFirstChild("MonsterSpawners")
local sp=Y0 and Y0:FindFirstChild(p.id)
local q0=Z0[f0].pos
if sp then
local A0=sp:IsA("BasePart") and sp or sp:FindFirstChildWhichIsA("BasePart",true)
if A0 then q0=A0.Position end
end
local Mc=q0-r.Position
local d=Vector3.new(Mc.X,0,Mc.Z).Magnitude
n0(x0,"Kiểm tra • "..p.id)
if d>14 then
p.arrived=nil
if not p.move or os.clock()-p.move>0.5 then
p.move=os.clock()
h:MoveTo(Vector3.new(q0.X,r.Position.Y,q0.Z))
end
else
p.arrived=p.arrived or os.clock()
if os.clock()-p.arrived>=3 then
if sp then u8[p.id]=true else fa[p.id]=os.clock()+90 end
S1=nil
end
end
return true
end
local Jf={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function Nc(t)
local f0
for f in pairs(Z0) do
if t:find(f:lower(),1,true) and (not f0 or #f>#f0) then f0=f end
end
return f0
end
local function Kf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local f0=Nc(t)
if f0 then
local i,j=t:find(f0:lower(),1,true)
t=t:sub(1,i-1).." "..t:sub(j+1)
elseif not t:find("any field") and (t:find(" field") or t:find(" patch") or t:find(" forest")) then return end
local v3={}
for Lf in t:gmatch("%a+") do
local id=Jf[Lf]
if id then v3[tostring(id)]=true end
end
return f0 or M1[1] or "Sunflower Field",v3
end
local function Oc(D0,X2,B3,b0)
local X6={}
local ia,j1={},{}
local w8,t3={},nil
local ja=false
local j3,m1
local function ka(f0,t,la)
if not f0 or not Z0[f0] or (s1[f0] or 0)>b0 then return end
ia[f0]=(ia[f0] or 0)+la
j1[f0]=j1[f0] or {}
table.insert(j1[f0],t)
if not w8[f0] or la>w8[f0].weight then w8[f0]={name=t3,weight=la} end
end
for c0,q in pairs(D0) do
if not V0[c0] then continue end
t3=c0
if q.ready and q.npc and (s1[q.npc] or 0)<=b0 then m1=m1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,z1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(z1,1,true) and not (z1=="rhino beetle" and t:find("rhino")) then continue end
for f0 in pairs(X2[z1] or {}) do ka(f0,t,3) end
if B3[z1] and (not j3 or B3[z1]<j3.time) then j3={name=z1,time=B3[z1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local f0,v3=Kf(t)
if f0 then
X6[f0]=X6[f0] or {}
for k in pairs(v3) do X6[f0][k]=true end
ka(f0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local f0=Nc(t)
if not f0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then f0="Rose Field"
elseif t:find("blue pollen") then f0="Pine Tree Forest"
elseif t:find("white pollen") then f0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then ja=c0 end
end
ka(f0,t,1)
end
end
end
local C0,V1=nil,0
for f0,n in pairs(ia) do
if n>V1 or (n==V1 and f0==a0.questField) then C0,V1=f0,n end
end
a0.questPetals=nil
if C0 and X6[C0] then
local v3=X6[C0]
local i0=C0
for i=1,11 do if v3[tostring(i)] then i0..=":"..i end end
a0.questPetals={field=C0,colors=v3,key=i0,mode=next(v3) and 3 or 1}
end
if C0 then table.sort(j1[C0]) elseif ja then return M1[1],"general",m1,j3,ja end
return C0,C0 and table.concat(j1[C0],"|"),m1,j3,C0 and w8[C0].name
end
local function Pc(D0)
for c0,q in pairs(D0) do
local f2=q.npc and h3[q.npc]
if not f2 or not V6(q) then continue end
if os.clock()>f2.expires then h3[q.npc]=nil;continue end
if (not D0[f2.old] and not f2.before[c0]) or (c0==f2.old and f2.removed and not q.ready) then
V0[f2.old]=nil;V0[c0]=true;h3[q.npc]=nil
end
end
end
local function Mf(D0)
for _,O0 in ipairs(S5) do
local Qc=O0..":"
local Y6
for c0,q in pairs(D0) do
if q.npc==O0 and V6(q) then
if Y6 then Y6=nil;break end
Y6=c0
end
end
if Y6 then
local i2={}
for c0,on in pairs(V0) do
if on and not D0[c0] and c0:sub(1,#Qc)==Qc then table.insert(i2,c0) end
end
if #i2>0 then
for _,c0 in ipairs(i2) do V0[c0]=nil end
V0[Y6]=true
h3[O0]=nil
end
end
end
end
local y3,m1,w0,w3={},nil,nil,0
local Z6,ma,Rc
local function M3()
if a0.talking then return end
local D0=r8()
y3=D0
a0.plannedQuest=nil
a0.questPetals=nil
Pc(D0)
Mf(D0)
local g1=0
for c0 in pairs(D0) do if V0[c0] then g1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and z3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Rc~=D0 or not Z6 then
Rc=D0
local q4={}
for c0 in pairs(D0) do table.insert(q4,c0) end
table.sort(q4,function(a,b)
if (V0[a]==true)~=(V0[b]==true) then return V0[a]==true end
return a<b
end)
local i0=tostring(g1).."|"..table.concat(q4,"\n")
if Z6~=i0 then
for c0,b in pairs(x2) do if not D0[c0] then b:Destroy();x2[c0]=nil end end
for i,c0 in ipairs(q4) do
local b=x2[c0]
if not b then
b=d1(s4,u(0,0),u(310,34),"")
x2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;G0(b,5)
b.Activated:Connect(function()
V0[c0]=not V0[c0] or nil
Z6=nil
if not V0[c0] and y3[c0] and V6(y3[c0]) then h3[y3[c0].npc]=nil end
a0.questField=nil;m1=nil;w0=nil;table.clear(s1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=V0[c0] and e0[3] or e0[4]
b.Text=(V0[c0] and "  ✓  " or "  ○  ")..c0
end
Q0.Text="Danh sách quest  ·  "..g1.."/"..#q4
s4.CanvasSize=u(0,#q4*38)
Z6=i0
end
end
end
if not a0.autoQuest or not a0.autoFarm or g1==0 then
m1=nil;a0.questField=nil;w0=nil
n0(p1,not next(D0) and "Mở Quests trong game để đồng bộ" or g1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if U2 or d2 or a0.talking then
if U2 or d2 then p1.Text="Đợi nộp phấn và Balloon" end
w3=os.clock();return
end
if ma and ma(D0) then return end
for c0,q in pairs(D0) do
if V0[c0] and q.ready and q.npc and (s1[q.npc] or 0)<=os.clock() then
if not m1 then x1+=1;y0.stopPatrol() end
m1=q;a0.questField=nil;w0=nil
n0(p1,"Chờ tới NPC • "..q.npc)
return
end
end
local X2,B3=If(D0)
if S1 then
a0.questField=S1.field;m1=nil;w0=nil
a0.plannedQuest=S1.quest
n0(p1,"Dò • "..S1.id)
return
end
local b0=os.clock()
local f0,a7,O0,j3,Sc=Oc(D0,X2,B3,b0)
if f0 and (a7~=w0 or f0~=a0.questField) then w0=a7;w3=b0 end
local m0=l0.Character and l0.Character:FindFirstChild("HumanoidRootPart")
if f0 and (not m0 or not Z0[f0] or not Z1(m0.Position,Z0[f0])) then w3=b0 end
if f0 and a7~="general" and b0-w3>90 then
s1[f0]=b0+120
f0,a7,O0,j3,Sc=Oc(D0,X2,B3,b0)
w0=a7;w3=b0
end
a0.questField=f0;m1=O0
a0.plannedQuest=f0 and Sc or nil
local Tc=M1[1] or "Chọn field dự phòng"
n0(p1,O0 and ("Trả • "..O0.npc) or (f0 and ("Quest → "..f0) or ("Dự phòng • "..Tc)))
if j3 and not O0 and not f0 then p1.Text=string.format("%s %d:%02d · %s",j3.name,math.floor(j3.time/60),j3.time%60,f0 or Tc) end
end
local v=Vector3.new
local na={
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
local function Nf(W1,p)
local b1,u1=1,math.huge
for i=2,#W1 do
local a=W1[i-1]
local d=W1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local Uc=p-(a+d*t)
local V1=Uc.Magnitude+math.abs(Uc.Y)
if V1<u1 then u1=V1;b1=i end
end
return b1,u1
end
local function Of(h,r,q0,j0)
local Pf=os.clock()+6
local Vc=0
local Wc=-math.huge
while not j0() and os.clock()<Pf do
local p=r.Position
if math.abs(p.X-q0.X)>6 then return false end
local y2=h.FloorMaterial~=Enum.Material.Air
if p.Y>=q0.Y-1 and math.abs(p.Z-q0.Z)<4 then return true end
h:MoveTo(q0)
if y2 and p.Y<q0.Y-1 and os.clock()>Vc and p.Y>Wc+1 then
Wc=p.Y;Vc=os.clock()+0.5;h.Jump=true
end
Z2.PreSimulation:Wait()
end
return false
end
local function Xc(q,h,r,j0,C1)
local W1=na[q.npc]
if not W1 then return true end
local b1,v2=Nf(W1,r.Position)
if not C1 and (v2>13 or b1==2 and (r.Position-W1[1]).Magnitude<14) then
n0(x0,"Đến cửa • "..q.npc)
if not G1(h,r,W1[1],j0,3,false) then return false end
b1=2
elseif C1 then
if v2>24 then return false end
if (r.Position-W1[#W1]).Magnitude<21 then b1=#W1 else b1-=1 end
end
local Qf=C1 and -1 or 1
for i=b1,C1 and 1 or #W1,Qf do
if j0() then return false end
n0(x0,(C1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#W1)
local q0=W1[i]
local ok=false
for E5=1,2 do
if j0() then return false end
if not C1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=Of(h,r,q0,j0)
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
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and V0[q.name] and not d2 and not U2
end
local function Rf(h,r,B0,j0)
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
local function oa(T1,O0)
if not T1 or not T1:IsA("GuiObject") or not T1.Visible then return end
local e2,k3,o1
local t4={}
for _,v in ipairs(T1:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) then continue end
local u0=v
while u0 and u0~=T1 and (not u0:IsA("GuiObject") or u0.Visible) do u0=u0.Parent end
if u0~=T1 then continue end
local t=(v.ContentText or v.Text):gsub("%s+"," "):match("^%s*(.-)%s*$")
if t=="" then continue end
if t:lower():gsub("^gifted ",""):gsub(":$","")==O0:lower():gsub("^gifted ","") then k3=true end
if t:lower():find("click to continue",1,true) then
e2=v
else
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then o1=true end
table.insert(t4,t)
end
end
if #t4==0 and not e2 then return end
local g2=T1:FindFirstChild("ButtonOverlay") or T1:FindFirstChild("ButtonOverlay",true)
if g2 and (not g2:IsA("GuiButton") or not g2.Visible) then g2=nil end
return T1,k3 and not o1 and (e2 or g2),table.concat(t4,"\n"),k3,g2
end
local b7,T5=nil,0
local function x8(m0,O0)
if not m0 then return end
local y8=m0:FindFirstChild("NPC")
local d,p,M0,m,o=oa(y8,O0)
if m and p then return d,p,M0,m,o end
if b7 and b7.Parent then
local u0=b7
while u0 and u0:IsA("GuiObject") and u0.Visible do
local N1,U0,U3,ok,g2=oa(u0,O0)
if ok and U0 then return N1,U0,U3,ok,g2 end
u0=u0.Parent
end
end
if (y8 and y8:IsA("GuiObject") and not y8.Visible and not a0.talking) or not m0.GetDescendants or os.clock()<T5 then return d,p,M0,m,o end
T5=os.clock()+1.2
for _,v in ipairs(m0:GetDescendants()) do
if not (v:IsA("TextLabel") or v:IsA("TextButton")) or not v.Visible then continue end
if not v.ContentText:lower():gsub("%s+"," "):find("click to continue",1,true) then continue end
local u0=v.Parent
local y5=true
while u0 and u0~=pg do
if (u0:IsA("GuiObject") and not u0.Visible) or (u0:IsA("ScreenGui") and not u0.Enabled) then y5=false;break end
u0=u0.Parent
end
if not y5 then continue end
u0=v.Parent
while u0 and u0:IsA("GuiObject") do
local N1,U0,U3,ok,g2=oa(u0,O0)
if ok then
b7=u0
return N1,U0,U3,ok,g2
end
u0=u0.Parent
end
b7=v.Parent
d=d or v.Parent
end
return d,p,M0,m,o
end
local function Sf(T1,e2,g2,E5,O0,P1)
if not A2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local Yc=game:GetService("GuiService"):GetGuiInset()
dx,dy=Yc.X or 0,Yc.Y or 0
end)
local function pa(x,y)
for _,U5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if U5==T1 or U5:IsDescendantOf(T1) then return true end
if U5.Active or U5:IsA("GuiButton") or U5:IsA("TextBox") then
return false,"Vướng "..U5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function Zc(E1)
if not E1 or E1.AbsoluteSize.X<1 or E1.AbsoluteSize.Y<1 then return end
local p=E1.AbsolutePosition+E1.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,a5=pa(x,y)
if ok then
if E5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and a5=="Chưa khớp tọa độ" then
local Tf,qa=pa(x+dx,y+dy)
if Tf then return x+dx,y+dy,x+dx,y+dy end
a5=qa
end
return nil,a5
end
local b1=(E5~=1 and g2) or e2
local x,y,mx,my=Zc(b1)
if not x and g2 and g2~=e2 then
local ax,ay,bx,by=Zc(b1==e2 and g2 or e2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() A2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or w2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,qa=pa(x,y)
if not ok then return false,qa end
local X2,K1,R0,k3=x8(o2(),O0)
if R0~=P1 or X2~=T1 or not k3 or not K1 then return false,"UI đã đổi" end
A2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
A2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function ad(q,h,r)
local O5,_,_,k3=x8(o2(),q.npc)
local c7=O5 and k3
local Y0=workspace:FindFirstChild("NPCs")
local O0=Y0 and Y0:FindFirstChild(q.npc)
local B0=O0 and O0:FindFirstChild("Platform")
if B0 and not B0:IsA("BasePart") then B0=nil end
if not c7 and not B0 then p1.Text="Thiếu bệ • "..q.npc;return end
local E3=os.clock()+120
local z2=c7
local b5
local function j0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not V0[q.name]
or not r.Parent or l0.Character~=r.Parent or h.Health<=0 then return true end
if z2 then return false end
return not N0(q) or (not c7 and not B0.Parent) or os.clock()>E3
end
local function r0(U3)
n0(p1,U3)
n0(x0,U3)
end
r0("Đến bệ • "..q.npc)
if c7 then
r0("Tiếp tục thoại • "..q.npc)
elseif O5 then
n0(p1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not Rf(h,r,B0,j0) then return end
elseif na[q.npc] then
if (r.Position-B0.Position).Magnitude>=7 then
if not Xc(q,h,r,j0,false) or j0() then return end
if not G1(h,r,B0.Position,j0,3,true,true) then return end
end
elseif not u9(h,r,{},B0.Position,"Trả quest • "..q.npc,j0) then return end
if j0() then return end
if not c7 then r0("Kiểm tra E • "..q.npc) end
E3=os.clock()+40
local c5=V6(q)
local S3={}
for c0 in pairs(r8()) do S3[c0]=true end
local V3,sa,bd=0,0,false
local ta=false
local ua,z8,d5=nil,0,0
while not j0() do
task.wait(0.35)
if j0() then return end
if w2:GetFocusedTextBox() then r0("Đang nhập chữ");continue end
local m0=o2()
if not m0 then b5=nil;r0("Chờ ScreenGui");continue end
local K1=m0:FindFirstChild("ActivateButton")
local q1=K1 and K1:FindFirstChild("TextBox",true)
local T1,e2,P1,k3,g2=x8(m0,q.npc)
if z2 and not T1 then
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
if T1 then
z2=true
b5=nil
E3=os.clock()+40
if not k3 then
r0("Chờ đóng hội thoại khác")
continue
end
if V3==0 then
V3=1
if c5 then h3[q.npc]={old=q.name,before=S3,expires=os.clock()+120} end
end
if c5 and h3[q.npc] then h3[q.npc].expires=os.clock()+120 end
sa=os.clock()+1
if P1~=ua then
r0("Đọc thoại • "..q.npc)
ua,z8,d5=P1,os.clock()+0.2,0
continue
end
if not e2 then r0("Chờ nút • "..q.npc);continue end
if d5>=3 then
r0("Thử lại thoại • "..q.npc)
if os.clock()<z8+2 then continue end
d5=0
end
if os.clock()>=z8 then
local ok,dd,a5=pcall(Sf,T1,e2,g2,d5,q.npc,P1)
if ok and dd then
d5+=1
r0("Click "..d5.." • "..q.npc)
elseif not ok then
r0("Lỗi click • "..q.npc)
warn("BeeField NPC click",dd)
d5+=1
else
r0(a5.." • "..q.npc)
end
z8=os.clock()+1.5
end
elseif not B0 or not B0.Parent or (r.Position-B0.Position).Magnitude>=8 then
return
elseif os.clock()>sa then
ua=nil
local D0=r8()
if V3>0 then
if not c5 and not D0[q.name] then return end
if c5 then
local f2=h3[q.npc]
if not D0[q.name] and f2 then f2.removed=true end
for c0,va in pairs(D0) do
if va.npc==q.npc and V6(va) and ((not S3[c0] and not D0[q.name]) or
(c0==q.name and f2 and f2.removed and not va.ready)) then
r0("Đã nhận • "..q.npc)
return
end
end
if ta then
r0("Chờ quest mới • "..q.npc)
continue
end
if not D0[q.name] then
r0("Nhận tiếp • "..q.npc)
end
end
if D0[q.name] or not c5 then
r0("Chưa thấy thoại • "..q.npc)
if V3>=2 or bd or not D0[q.name] or not D0[q.name].ready then continue end
if not q1 or not K1.Visible or not q1.Text:lower():find("talk") then continue end
bd=true;V3=0
end
end
if not K1 or not K1.Visible then r0("Chờ nút E • "..q.npc);continue end
local H0=q1 and q1.Text:lower() or ""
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
if V3>=2 then r0("Chờ quest mới • "..q.npc);continue end
if V3==0 then
if not D0[q.name] or not D0[q.name].ready then return end
if c5 then h3[q.npc]={old=q.name,before=S3,expires=os.clock()+120} end
end
ta=V3>0 and c5
r0((ta and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
z2=true;b5=nil
G5();V3+=1;sa=os.clock()+2
end
end
end
local d7={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=m1
local e5=a0.retryQuest
if e5 then
if not N0(e5) or not y3[e5.name] or not y3[e5.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(s1[e5.npc] or 0) then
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
local wa=false
local Uf,e7=pcall(r8)
if Uf then
local f2=h3[q.npc]
wa=(not e7[q.name] and (next(e7)~=nil or (f2 and f2.removed))) or
(f2 and f2.removed and e7[q.name] and not e7[q.name].ready)
end
if wa and na[q.npc] and N0(q) and l0.Character==r.Parent and h.Health>0 then
local E3=os.clock()+45
local function Vf()
return not N0(q) or not r.Parent or l0.Character~=r.Parent or h.Health<=0 or os.clock()>E3
end
local Wf,j2=pcall(Xc,q,h,r,Vf,true)
if not Wf or not j2 then p1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if wa then
d7[q.name]=nil
s1[q.npc]=nil
Pc(e7)
pcall(M3)
elseif N0(q) then
d7[q.name]=(d7[q.name] or 0)+1
if d7[q.name]>=3 then
d7[q.name]=nil
s1[q.npc]=os.clock()+30
n0(p1,"Chưa trả được • "..q.npc)
else
s1[q.npc]=os.clock()+4
a0.retryQuest=q
n0(p1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",W2) end
return true
end
ma=function(D0)
if a0.talking then return true end
local m0=o2()
for c0,q in pairs(D0) do
if not V0[c0] or not q.ready or not q.npc then continue end
local T1,_,_,k3=x8(m0,q.npc)
if not T1 or not k3 then continue end
local i1=l0.Character
local h=i1 and i1:FindFirstChildOfClass("Humanoid")
local r=i1 and i1:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
x1+=1
y0.stopPatrol()
m1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,I3=b3(k0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then l8() end
if not on then a0.questPetals=nil;a0.questField=nil;m1=nil;w0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) Z6=nil;I3(on) end
task.spawn(function()
local M2=a0.formatAmount
local function ed(H0)
local c8,Xf=H0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local E0=tonumber(c8)
if E0 then return E0*(({k=1e3,m=1e6,b=1e9,t=1e12})[Xf] or 1) end
end
local u4,T5={},0
local f7,g7,l2=nil,{},{}
local function xa()
for _,v in ipairs(l2) do v:Disconnect() end
table.clear(l2);g7={};table.clear(u4);f7=nil
end
F1.Destroying:Connect(xa)
local function fd(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then g7[v]=true end
end
local function Yf(m0,b0)
if not m0 then if f7 then xa() end;return end
if not m0.Enabled then return end
if m0~=f7 then
xa()
f7=m0;T5=0
l2[1]=m0.DescendantAdded:Connect(fd)
l2[2]=m0.DescendantRemoving:Connect(function(v) g7[v]=nil end)
for _,v in ipairs(m0:GetDescendants()) do fd(v) end
end
if (not u4[1] or not u4[2]) and b0>=T5 then
T5=b0+1
local gd=m0.AbsoluteSize.X/2
for v in pairs(g7) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-gd)>370 then continue end
if ed(v.ContentText) then
local y1=d0.X+v.AbsoluteSize.X/2<gd and 2 or 1
u4[y1]=v
end
end
end
local function Q5(i)
local v=u4[i]
if not v or not v:IsDescendantOf(m0) then u4[i]=nil;if not l2[1] then f7=nil end;return nil end
local u0=v
while u0 and u0~=m0 do
if u0:IsA("GuiObject") and not u0.Visible then return 0 end
u0=u0.Parent
end
return ed(v.ContentText) or 0
end
if a0.eco and u4[1] and u4[2] and l2[1] then
for _,c in ipairs(l2) do c:Disconnect() end
table.clear(l2)
g7={}
end
return Q5(1),Q5(2)
end
local at=os.clock()
local V5,W5
local hd,jd,ya,za=0,0,0,0
local kd
while a0.scriptEnabled do
local b0=os.clock()
local ld=a0.autoFarm and not U2 and not a0.usingStation
local E1=ld and not d2 and not a0.talking and a0.field()
local i1=E1 and l0.Character
local m0=i1 and i1:FindFirstChild("HumanoidRootPart")
local K0=m0 and i1:FindFirstChildOfClass("Humanoid")
local f0=K0 and K0.Health>0 and Z1(m0.Position,Z0[E1]) and E1
if f0 and f0==kd then
local P5=b0-at
if V5 then hd+=V5*P5; ya+=P5 end
if W5 then jd+=W5*P5; za+=P5 end
end
kd=f0
at=b0
if a0.updateStats then a0.updateStats() end
V5,W5=Yf(o2(),b0)
if V5 then a0.peakPollen=math.max(a0.peakPollen or 0,V5) end
if W5 then a0.peakHoney=math.max(a0.peakHoney or 0,W5) end
if not a0.minimized and a0.activeTab=="farm" then
local h7
if ld and a0.autoQuest then
if a0.talking then h7=a0.dialogQuest
elseif not d2 and a0.questField and not m1 then h7=a0.plannedQuest end
end
n0(C4,M1[1] or "Chưa chọn")
n0(Ef,f0 or "Không farm")
n0(R0,h7 and V0[h7] and h7 or "Không làm")
n0(R5,'P/s '..M2(V5)..'  <font color="#FFD053">H/s '..M2(W5)..'</font>')
n0(U6[1],M2(ya>0 and hd/ya))
n0(U6[2],M2(za>0 and jd/za))
n0(U6[3],M2(a0.peakPollen));n0(U6[4],M2(a0.peakHoney))
end
task.wait(a0.eco==3 and 0.75 or a0.eco==2 and 0.5 or 0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(V0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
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
Bf()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (U2 and 0.15 or 0.05) or (g0.standalone and (g0.red or g0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or g0.autoBooster or g0.autoDispenser then
local i1=l0.Character
local h=i1 and i1:FindFirstChildOfClass("Humanoid")
local r=i1 and i1:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if g0.standalone and (g0.red or g0.mobs) and not U2 then
local c=l0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not w2:GetFocusedTextBox() then
local _,f=j5(r)
if not y0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local i1 = l0.Character
if not i1 then continue end
local s0 = i1:FindFirstChild("HumanoidRootPart")
local K0 = i1:FindFirstChild("Humanoid")
if not s0 or not K0 or K0.Health <= 0 then continue end
if a0.talking then continue end
if not U9 then
U9 = true
Vb(K0, s0)
end
if d2 then
if U2 then continue end
U2 = true
local Zf=Z0[a0.field()]
local H2=x1
task.spawn(function()
local ok, W2 = pcall(function()
local c2 = l0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local C3 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not C3 or C3.Health <= 0 then return end
local M7,g4,ag=a0.bagTrip(h2,C3,Zf)
local function md()
return H2~=x1 or not a0.autoFarm or not a0.scriptEnabled or l0.Character~=c2 or not h2.Parent or C3.Health<=0
end
if not g4(md) then return end
local G2 = l0:FindFirstChild("SpawnPos")
if not G2 or (G2.Value.Position - w6).Magnitude < 1 then
Vb(C3, h2)
G2 = l0:FindFirstChild("SpawnPos")
if not G2 or (G2.Value.Position - w6).Magnitude < 1 then
n0(x0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local F0 = G2.Value.Position
local function X5()
return md() or M7() or (not d2 and not g0.balloon)
end
if X5() then return end
local function cg()
local c = l0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - F0).Magnitude <= 50 then return {} end
local nd = Va(h) or (#M1 > 0 and a0.field() or nil)
return nd and He(nd, h.Position) or {}
end
a0.airTravel(C3,h2,F0,"Hive",X5)
if X5() then return end
if not u9(C3,h2,cg(),F0,"🍯 Full → về hive",X5) then return end
if X5() or (h2.Position-F0).Magnitude>8 then return end
ag()
C3:MoveTo(h2.Position)
local dg=8
local eg  = 8
local fg = 6
local gg     = 3
local od = y4.Value
local A8 = 0
local pd  = eg
local Aa    = 0
n0(x0,"Đang nộp phấn...")
task.wait(0.25)
if X5() then return end
if O9()~="running" then G5() end
local i7,c1
local qd=os.clock()
while task.wait(0.25) do
if H2~=x1 or not a0.scriptEnabled or not a0.autoFarm or l0.Character~=c2
or not h2.Parent or C3.Health<=0 then return end
if (h2.Position-F0).Magnitude>dg+2 then
i7=nil
C3:MoveTo(F0)
n0(x0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local W4=y4.Value
local T2
if g0.balloon then T2=sc(F0) end
local j2
j2,i7=uf(W4,g0.balloon,T2,b0,i7)
if j2 then
d2=false
n0(x0,"Đã nộp xong • Quay lại ruộng")
break
end
local j1=W4<od or (T2 and c1 and T2<c1)
od,c1=W4,T2
if j1 then
A8=0; Aa=0; pd=fg
else
A8+=0.25
end
local o0="Phấn "..math.floor(W4)
if g0.balloon then
o0..="  •  Balloon "..(T2 and tostring(T2) or "chưa đọc được")
if i7 then o0..="  •  Xác nhận hết" end
end
n0(x0,o0)
if not i7 and A8>=pd and b0-qd>=8 then
local e2=O9()
if e2=="start" or (W4>0 and e2==nil and Aa<gg) then
G5(); qd=b0; Aa+=1; A8=0
elseif e2~="running" then
n0(x0,o0.."  •  Kiểm tra nút E")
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
if a0.turnQuest(K0,s0) then continue end
if a0.visitStation(K0,s0) then continue end
if not a0.field() then
n0(x0,"Chưa chọn field nào")
K0:MoveTo(s0.Position)
continue
end
if a0.field() ~= Yb then
Yb = a0.field();P7=true;a0.middleRoot=nil
y0.reset()
table.clear(u5)
table.clear(E4)
end
local I0, h1 = Ub()
if not Z1(s0.Position,h1) then I0=nil end
if I0 then a0.middleRoot=nil end
if I0 and a0.checkSpawn(K0,s0,I0) then continue end
if not I0 then
local Y2, Ba = Ub()
if not Y2 then
n0(x0,"Không tìm thấy field")
continue
end
if Z1(s0.Position, Ba) then continue end
local x6   = Ba.pos
local S2 = function() return not a0.autoFarm or d2 or a0.field()~=Y2 end
if Y2~="Pepper Patch" or a0.middleRoot~=s0 or a0.middleTrip~=x1 then
a0.airTravel(K0,s0,x6,Y2,S2)
end
if S2() or not s0.Parent or K0.Health<=0 then continue end
if Z1(s0.Position,Ba) then y0.reset();continue end
if a0.route35(K0,s0,Y2,x6,S2) or S2() then continue end
if (Y2=="Pepper Patch" or Y2=="Coconut Field") and (s0.Position.Y<66 or s0.Position.Z<423 or a0.middleRoot==s0) then task.wait(0.35);continue end
local S0      = nil
local Ca = Va(s0)
if Ca and Ca ~= Y2 then
S0 = Fe(Ca, Y2, s0.Position)
end
if not S0 then
S0 = Ge(Y2, s0.Position)
end
u9(K0, s0, S0, x6,
"→ Đến field: " .. Y2, S2,Y2=="Stump Field")
continue
end
if y0.step(K0,s0,h1) then y0.stopPatrol(); continue end
Ve(K0, s0, h1, I0)
if not a0.autoFarm or d2 or a0.field()~=I0 or not s0.Parent or K0.Health<=0 then y0.stopPatrol();continue end
local E1, c0, Da = b8(s0, h1, nil)
if not E1 then
n0(x0,"[" .. I0 .. "] Đang di chuyển trong ruộng")
y0.patrol(K0,s0,h1)
continue
end
y0.stopPatrol()
local H2=x1
local rd,Ea,H4=os.clock()+0.05,0,0
local c1,C0,j1,sd,td
local function M4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local F3=math.clamp(K0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local q0=Vector3.new(q.X+dx*F3,d0.Y,q.Z+dz*F3)
if not Z1(q0,h1) or not y0.safe(d0,q0) then q0=q end
K0:MoveTo(q0)
sd,td=q,b0
end
local function B8(t,n,Y1)
E1,c0,Da=t,n,Y1
H4=os.clock()
Ea=H4+0.1
c1,C0,j1=s0.Position,math.huge,H4
M4(c1,t.Position,H4)
n0(x0,"["..I0.."] "..n..(Y1 and " ?" or ""))
end
B8(E1,c0,Da)
while a0.scriptEnabled do
Z2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or x1~=H2 or d2
or a0.field()~=I0 or not s0.Parent or K0.Health<=0 or l0.Character~=i1 then break end
if a0.stationDue(s0) then break end
local b0=os.clock()
local d0=s0.Position
if not Z1(d0,h1) then break end
local C8=not j4.allowed(E1,b0)
local k4,D8=false,false
if not C8 then
local q=E1.Position
local dx,dz=d0.X-c1.X,d0.Z-c1.Z
local D5=dx*dx+dz*dz
local u=1
if D5>0.0001 and D5<400 then
u=math.clamp(((q.X-c1.X)*dx+(q.Z-c1.Z)*dz)/D5,0,1)
end
local x,z=c1.X+u*dx-q.X,c1.Z+u*dz-q.Z
local y=c1.Y+u*(d0.Y-c1.Y)-q.Y
local D1=x*x+z*z
k4=D1+y*y<16 or (D1<2.25 and math.abs(y)<5)
D8=not Z1(q,h1) or not y0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<C0-0.4 then C0,j1=d,b0 end
if not k4 and not D8 and b0-td>=0.14 and
((sd-q).Magnitude>1.5 or b0-j1>=0.14) then M4(d0,q,b0) end
end
c1=d0
local ud=b0-H4>Ce or b0-j1>0.38
local E8=C8 or k4 or D8 or ud
if C8 or k4 then
if k4 then j4.mark(E1,true) end
y0.tokenTurn()
end
if ud and not (C8 or k4 or D8) then j4.mark(E1,false) end
local j7
if E8 or b0>=rd then
rd=b0+0.05
if y0.step(K0,s0,h1,E8 and E1 or nil) then break end
j7=y0.preferred
end
if not E8 and j7 and j7[1]~=E1 then
B8(j7[1],j7[2],true)
elseif E8 then
local t,n,p=b8(s0,h1,E1)
if not t then
n0(x0,"["..I0.."] Đang di chuyển trong ruộng")
y0.patrol(K0,s0,h1)
break
end
B8(t,n,p)
elseif not Da and b0>=Ea then
Ea=b0+0.1
local t,n,p=b8(s0,h1,E1)
if t and p then B8(t,n,p) end
end
end
end
end)
b4.MouseButton1Click:Connect(l8)
a0.connect(w2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or w2:GetFocusedTextBox() then return end
if i.KeyCode == Enum.KeyCode.T then l8()
elseif i.KeyCode == Enum.KeyCode.P then ui.dig(not a0.digEnabled) end
end)
do
local P1=a0.statsPage
local u=UDim2.fromOffset
local F8=Color3.fromRGB(255,208,83)
local G8=Color3.fromRGB(110,215,137)
local hg=Color3.fromRGB(255,93,69)
local function q1(x,y,w,h,c)
local b=Instance.new("Frame",P1)
b.Position=u(x,y);b.Size=u(w,h);b.BorderSizePixel=0
b.BackgroundColor3=c or e0[4]
return b
end
local function o3(x,y,w,t,c,ig)
local b=v7(P1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=ig and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local v4={}
for i,x in ipairs({9,254}) do
local z0=q1(x,7,237,62)
G0(z0,6)
a0.shade(z0,4,7,70)
a0.rim(z0,0.7)
local a1=o3(x+8,29,32,i==1 and "🍯" or "🕒",e0[2])
a1.TextSize=23
for j,o0 in ipairs(i==1 and {"Honey 60 phút","Trung bình / giờ","Balloon trung bình"} or {"Honey hiện có","Honey cả phiên","Thời gian chạy"}) do
local y=12+17*(j-1)
o3(x+42,y,110,o0)
v4[#v4+1]=o3(x+150,y,79,"—",(j==3 and e0[2] or F8),true)
end
end
local H8,Fa={},{}
for i,y in ipairs({76,170}) do
local bg=q1(9,y,482,89,e0[1])
G0(bg,6)
o3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and F8 or G8)
Fa[i]=o3(245,y+2,237,"",nil,true)
for k=0,2 do
local M0=q1(18,y+21+24*k,464,1,e0[5])
M0.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
o3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
H8[i]={}
end
local Y5=1
function a0.resizePlots()
Y5=1+(a0.eco or 0)
local u3=120/Y5
for i=1,2 do
local J0=H8[i]
for j=#J0,u3+1,-1 do
J0[j].b:Destroy()
J0[j]=nil
end
for j=1,#J0 do
local w1=J0[j]
local x=math.floor((j-1)*464/u3)
w1.b.Position=u(18+x,145+(i-1)*94)
w1.w=math.floor(j*464/u3)-x
w1.h=nil
end
end
end
local function C7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local M2=a0.formatAmount
local I8={}
for i=1,120 do I8[i]={id=-1} end
local W0=os.clock()
local X0,vd,wd=W0,0,W0
local f5=t7:FindFirstChild("Honey")
local c1=f5 and f5.Value
local Ga,xd,g1=0,0,0
local I1,yd,b1,A1,Ha={},{},1,0,0
local function jg(id)
local k7=0
for _,b in ipairs(I8) do
if b.id>=0 and b.id>id-120 then k7=math.max(k7,b.gain/b.time) end
end
n0(Fa[1],"Đỉnh  "..M2(k7).."/s")
n0(Fa[2],"100%")
local u3=120/Y5
for j=1,u3 do
local F5,zd,Ia=0,0,0
for k=1,Y5 do
local n=id-120+(j-1)*Y5+k
local b=I8[n%120+1]
if n>=0 and b.id==n then
F5=math.max(F5,b.gain/b.time)
zd+=b.fill
Ia+=b.time
end
end
for i=1,2 do
local r=i==1 and (k7>0 and F5/k7 or 0) or (Ia>0 and zd/Ia or 0)
local w1=H8[i][j]
if not w1 then
local x=math.floor((j-1)*464/u3)
local w=math.floor(j*464/u3)-x
local A0=q1(18+x,145+(i-1)*94,w,0,G8)
A0.AnchorPoint=Vector2.new(0,1)
w1={b=A0,w=w}
H8[i][j]=w1
end
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if w1.h~=h then
w1.b.Size=u(w1.w,h)
w1.h=h
w1.b.BackgroundColor3=i==1 and (r>=0.7 and F8 or G8) or (r>=0.85 and hg or r>=0.55 and F8 or G8)
end
end
end
end
function a0.updateStats(B4)
local b0=os.clock()
local dt=b0-X0
if dt<1 and not B4 then return end
local J8=b0-W0
local id=math.max(0,math.ceil(J8/30)-1)
if dt>=1 then
X0=b0
if not f5 or not f5.Parent then f5=t7:FindFirstChild("Honey") end
local E0=f5 and f5.Value
local l7=E0 and c1 and math.max(0,E0-c1) or 0
c1=E0
Ga+=l7
while A1>0 and b0-I1[b1]>=3600 do
Ha-=yd[b1]
b1=b1%3601+1
A1-=1
end
if l7>0 then
local Ad=(b1+A1-1)%3601+1
I1[Ad]=b0;yd[Ad]=l7
A1+=1;Ha+=l7
end
local b=I8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=l7
local Bd=c6.Value
if Bd>0 then b.fill+=math.clamp(y4.Value/Bd,0,1)*dt end
if b0>=wd then
wd=b0+15
local d0=l0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-w6).Magnitude>1 then
local ok,v=pcall(sc,d0.Value.Position)
if ok and v and v>0 then xd+=v;g1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
n0(v4[4],M2(c1))
n0(v4[5],M2(c1 and Ga))
n0(v4[6],C7(J8))
if B4 or b0>=vd then
vd=b0+5*Y5
n0(v4[1],M2(c1 and Ha))
n0(v4[2],M2(c1 and J8>0 and Ga*3600/J8 or nil))
n0(v4[3],M2(g1>0 and xd/g1 or nil))
jg(id)
end
end
end
W3="Settings"
local m7="bss_field_v3_"..tostring(l0.UserId)..".json"
local K8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function Ja(n9)
if K8 and not n9 then return false end
g0.hold=g0.hold or 0.18
if not writefile then return false end
local p0={version=3,themeName=a0.themeName,userId=l0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
autoSp=A7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=M1[1],discovered=table.clone(k1.extra),tokenPriority={},misc=table.clone(g0),panel=a0.farmPanel}
for _,t in ipairs(Y3) do p0.tokenPriority[t.id]=t.priority end
local ok,W2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(m7) then return end
local L1=M8:JSONEncode(p0)
writefile(m7,L1)
a0.savedData=M8:JSONDecode(L1)
end)
if not ok then warn(W2) end
return ok
end
local function kg()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local S0=isfile(m7) and m7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(S0) then
local L1=readfile(S0)
local Cd=M8:JSONDecode(L1)
if S0==m7 then a0.savedData=Cd end
return Cd
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=l0.UserId then return nil end
return p0
end
local function lg(p0)
if not p0 then return false end
a0.applyTheme(p0.themeName)
local function Dd(x,i2,mg)
return type(x)=="number" and math.clamp(x,1,mg) or i2
end
a0.walkSpeed=Dd(p0.walkSpeed,a0.walkSpeed,Z5.maxWalkSpeed)
a0.jumpPower=Dd(p0.jumpPower,a0.jumpPower,Z5.maxJumpPower)
m5.Text=tostring(a0.walkSpeed); n5.Text=tostring(a0.jumpPower)
a0.movementReady=false
a0.setOutsideOnly(p0.outsideOnly==true)
a0.setSpeed(p0.speedOn~=false)
a0.setJump(p0.jumpOn~=false)
a0.movementReady=true
a0.syncMovement()
local n7=type(p0.misc)=="table" and p0.misc or {}
g0.hold=n7.hold or 0.18
a0.boost=nil
ui.setPetalFilter(n7)
for k,I3 in pairs(ui.set) do I3(n7[k]==true or (k=="air" and n7.air==nil)) end
for k,l6 in pairs(ui.boxes) do l6(n7[k]) end
oe(p0.autoSp==true)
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
if Z0[p0.selectedField] then table.insert(M1,p0.selectedField) end
for c0,b in pairs(y7) do b.BackgroundColor3=c0==M1[1] and X3 or p2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then k1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,b in ipairs(s2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=Y3[b.LayoutOrder]
if t and type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
a6[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and X3 or p2
end
end
end
local r4=p0.panel~="field"
a0.farmPanel=r4 and "token" or "field"
s2.Visible=r4;t2.Visible=not r4
C2.BackgroundColor3=r4 and p7 or p2
D2.BackgroundColor3=r4 and p2 or q7
P7=true
y0.reset()
return true
end
do
local u=UDim2.fromOffset
do
local i0="BeeFieldRenderMode61"
local u2=d1(Q1,u(18,6),u(222,30),"Render + RAM  ▾")
u2.TextSize=13
local O1=workspace:GetAttribute(i0)
local function z2(l3)
a0.eco=l3
if a0.resizePlots then a0.resizePlots() end
u2.Text="Render + RAM  ·  Mức "..l3.."  •  Đã khóa"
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
local n6=B1(k0,14,6,450,25,"Chọn một mức • Chỉ khôi phục khi rời game rồi vào lại",true)
n6.ZIndex=56
local x2={}
local o1
local g4=d1(k0,u(246,176),u(216,34),"Áp dụng")
local d4=d1(k0,u(14,176),u(218,34),"Đóng")
g4.ZIndex=56;d4.ZIndex=56
local function Ka(i)
o1=i
for j,b in ipairs(x2) do b.BackgroundColor3=j==i and e0[3] or e0[4] end
g4.Text=i and ("Xác nhận mức "..i) or "Chọn mức trước"
g4.BackgroundColor3=i and e0[3] or e0[5]
end
for i,t in ipairs({"1   •   Nhẹ     |     Giảm bóng, hậu kỳ và bộ nhớ Stats","2   •   Vừa     |     Giảm hạt, ánh sáng và cập nhật UI","3   •   Mạnh     |     Tối giản hiệu ứng, vẫn nhìn thấy game"}) do
local b=d1(k0,u(14,32+46*(i-1)),u(448,40),t)
b.ZIndex=56;b.TextSize=13
x2[i]=b
b.Activated:Connect(function() Ka(i) end)
end
local function og(l3)
local La=game:GetService("Lighting")
local function Ma(v)
if v:IsA("PostEffect") then v.Enabled=false end
end
La.GlobalShadows=false
for _,v in ipairs(La:GetChildren()) do Ma(v) end
La.ChildAdded:Connect(Ma)
if l3>=2 then
local function Ed(v)
if v:IsA("ParticleEmitter") then
if l3==3 then v.Enabled=false;v:Clear()
elseif v.Rate>8 then v.Rate=8 end
elseif v:IsA("Light") then
v.Shadows=false
elseif v:IsA("PostEffect") then
Ma(v)
elseif l3==3 and (v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles")) then
v.Enabled=false
end
end
workspace.DescendantAdded:Connect(Ed)
task.spawn(function()
local n=0
local function k8(f1)
for _,v in ipairs(f1:GetChildren()) do
if v.Parent then
Ed(v)
n+=1
if n%200==0 then task.wait() end
k8(v)
end
end
end
k8(workspace)
end)
end
return true
end
u2.Activated:Connect(function()
if workspace:GetAttribute(i0) then return end
a0.themeMenu.Visible=false
Ka(nil)
k0.Visible=not k0.Visible
end)
d4.Activated:Connect(function() k0.Visible=false end)
g4.Activated:Connect(function()
if not o1 or workspace:GetAttribute(i0) then return end
local l3=o1
local ok,j2=pcall(og,l3)
if not ok or not j2 then
n6.Text="Không áp dụng được mức "..l3..". Hãy chọn mức khác."
Ka(nil)
return
end
workspace:SetAttribute(i0,l3)
z2(l3)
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
local Na=d1(Q1,u(254,6),u(224,30),"")
local k0=Instance.new("Frame",Q1)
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
X3,p2,p7,q7=p[3],p[4],p[3],p[3]
for g,Fd in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[Fd[1]],p[Fd[2]]) end
end
end
a0.theme=id
a0.themeName=w4[id][1]
Na.Text="Màu giao diện  ·  "..w4[id][1].."  ▾"
Na.TextSize=13
for i,b in ipairs(L3) do
b.Text=(i==id and "✓  " or "")..w4[i][1]
b.TextColor3=w4[i][2][8]
end
end
for i,T3 in ipairs(w4) do
local k=i-1
local b=d1(k0,u(10+k%2*232,12+math.floor(k/2)*68),u(224,60),"")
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
local Gd=a0.rim(V2,0.4)
Gd.Name="PreviewRim"
Gd.Color=T3[2][8]
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",V2)
g.Color=ColorSequence.new(T3[2][1],T3[2][3])
g.Rotation=24
b.Activated:Connect(function() a0.applyTheme(i) end)
end
a0.themeMenu=k0
Na.Activated:Connect(function()
if a0.renderMenu then a0.renderMenu.Visible=false end
k0.Visible=not k0.Visible
end)
a0.applyTheme(1)
end
B1(Q1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,qg=b3(Q1,u(435,225),u(40,20),false,function(v) g0.standalone=v end)
ui.set.standalone=qg
local Oa=u7(Q1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
g0.delay=math.clamp(tonumber(v) or g0.delay,0.12,1)
Oa.Text=string.format("%.2f",g0.delay)
end
ui.boxes.delay(g0.delay)
Oa.FocusLost:Connect(function() ui.boxes.delay(Oa.Text) end)
B1(Q1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,R6=b3(Q1,u(435,77),u(40,20),true,function(on) g0.air=on end)
ui.set.air=R6
B1(Q1,18,106,400,22,"Speed chỉ ngoài field")
local _,rg=b3(Q1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=rg
local Hd=d1(Q1,u(18,140),u(222,38),"Lưu cấu hình")
Hd.BackgroundColor3=X3
local sg=d1(Q1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local m3=B1(Q1,18,192,466,25,"",true)
B1(Q1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local function tg()
local p0=kg()
if p0 and a0.autoFarm then l8() end
m3.Text=lg(p0) and "Đã áp dụng cấu hình" or "Chưa đọc được cấu hình • Dùng mặc định"
end
local function Id()
local ok,a5=pcall(tg)
K8=not ok
if not ok then
m3.Text="Lỗi cấu hình • Đã tắt tự lưu"
warn("BeeField [Settings] "..tostring(a5))
end
end
Hd.Activated:Connect(function()
local Jd=Ja(true)
if Jd then K8=false end
m3.Text=Jd and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
sg.Activated:Connect(Id)
Id()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
while a0.scriptEnabled do
task.wait(10)
if a0.scriptEnabled and not K8 and not Ja() then m3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(g6.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
g6.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
w7.MouseButton1Click:Connect(function()
Ja()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
F1:Destroy()
end)
W8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(m5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,Z5.maxWalkSpeed); m5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
X8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(n5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,Z5.maxJumpPower); n5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
do
local N0={}
function a0.refreshLocate()
local Kd={}
local function r3(A0,Q0,x5)
if not A0 or not A0:IsA("BasePart") then return end
Kd[A0]=true
ye(A0,Q0,x5)
end
if N0.vic then
local x5=Color3.fromRGB(255,124,144)
local Ld=i5:FindFirstChild("WaitingThorn")
if Ld then r3(Ld,"Vicious Thorn",x5)
else
for _,i3 in ipairs(x4:GetChildren()) do
if i3:IsA("Model") and i3.Name:lower():find("vicious") then
r3(D7(i3),"Vicious · Lv "..(i3.Name:match("%d+") or "?"),x5)
end
end
end
end
if N0.windy then
r3(s7:FindFirstChild("Windy"),"Windy · Lv "..(ze() or "?"),Color3.fromRGB(103,202,255))
end
if N0.stickers then
local n=0
for _,A0 in ipairs(b6:GetChildren()) do
if A0.Name=="HiddenStickerPart" then
n+=1
r3(A0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for A0 in pairs(a0.markers) do if not Kd[A0] then w5(A0) end end
end
local function Pa(l1,i0)
local m3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
l1.Activated:Connect(function()
if a0.minimized then return end
local on=not N0[i0]
N0[i0]=on or nil
l1.Thumb.BackgroundColor3=on and e0[1] or e0[2]
h5:Create(l1.Thumb,m3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
h5:Create(l1,m3,{BackgroundColor3=on and e0[8] or e0[5]}):Play()
a0.refreshLocate()
end)
end
Pa(ae,"vic")
Pa(be,"windy")
Pa(ce,"stickers")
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
y0.reset()
a0.syncMovement()
end)
end
local ok,W2=pcall(W0)
Sa()
if not ok then
if L8 then L8:Destroy() end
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
