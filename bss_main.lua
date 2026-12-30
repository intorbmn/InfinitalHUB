local Y3,pg,O8="Start"
local E3
local function Wa()
if E3 then E3:Destroy() E3=nil end
end
local function h5(i0,c0)
Y3=c0
local P0=i0:FindFirstChild(c0) or i0:WaitForChild(c0,15)
if not P0 and pg then
E3=Instance.new("ScreenGui")
E3.Name="BeeFieldLoading"
E3.ResetOnSpawn=false
E3.DisplayOrder=500
local o0=Instance.new("TextLabel",E3)
o0.Size=UDim2.fromOffset(330,36)
o0.Position=UDim2.fromOffset(12,90)
o0.BackgroundColor3=Color3.fromRGB(11,15,26)
o0.TextColor3=Color3.fromRGB(230,237,243)
o0.Text="BeeField • Đang chờ "..c0
E3.Parent=pg
end
if not P0 then P0=i0:WaitForChild(c0,75) end
Wa()
if not P0 then error("Thiếu "..c0.." sau 90 giây",0) end
return P0
end
local function q7(i0,c0)
local Y0=i0:FindFirstChild(c0)
if Y0 then return Y0 end
warn("BeeField: missing "..c0)
return Instance.new("Folder")
end
local function W0()
local Xa    = game:GetService("Players")
local v2        = game:GetService("UserInputService")
local i5 = game:GetService("TweenService")
local Y2 = game:GetService("RunService")
local P8 = game:GetService("HttpService")
local z2
pcall(function() z2=game:GetService("VirtualInputManager") end)
local m0=Xa.LocalPlayer
Y3="LocalPlayer"
if not m0 then
local F3=os.clock()+60
repeat
task.wait(0.1)
m0=Xa.LocalPlayer
until m0 or os.clock()>=F3
if not m0 then error("LocalPlayer unavailable",0) end
end
pg=h5(m0,"PlayerGui")
local Q8=pg:FindFirstChild("BeeFieldError")
if Q8 and Q8:GetAttribute("BeeFieldManaged")==true then Q8:Destroy() end
local a6 = { maxWalkSpeed = 80, maxJumpPower = 200, checkInterval = 0.2 }
local e0={Color3.fromRGB(11,15,26),Color3.fromRGB(230,237,243),Color3.fromRGB(25,89,138),Color3.fromRGB(26,35,50),Color3.fromRGB(46,58,82),Color3.fromRGB(154,164,178),Color3.fromRGB(17,24,39),Color3.fromRGB(123,186,255)}
local Z3  = e0[3]
local o2 = e0[4]
local r7 = e0[3]
local s7 = e0[3]
local a0 = {
scriptEnabled = true,
walkSpeed = 65, jumpPower = 90,
minimized = false,
autoFarm = false, activeTab = "main", farmPanel = "token",
}
local a4 = {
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
local b6, t7 = {}, {}
local m1={byId={},extra={}}
function m1.texture(M1)
if type(M1)~="string" then return nil end
local n=M1:match("[?&]id=(%d+)") or M1:match("^rbxassetid://(%d+)$") or M1:match("^(%d+)$")
return n and n~="0" and "rbxassetid://"..n or nil
end
function m1.insert(M1,c0,Y1,G3)
local id=m1.texture(M1)
if not id then return end
if m1.byId[id] then return m1.byId[id] end
if G3 and #a4>=400 then return end
local t={id=id,name=c0 or ("ID "..id:sub(-7)),priority=Y1==true,emoji=""}
table.insert(a4,t)
m1.byId[id]=t
if G3 then m1.extra[id]=t.name end
b6[id]=t.priority or nil
if not G3 then t7[id]=t.name end
if m1.draw then m1.draw(t,#a4) end
return t
end
function m1.observe(x)
if not a0.scriptEnabled then return end
if not x or not x.Parent or x.Name~="C" then return end
local R8=x:FindFirstChild("FrontDecal") or x:FindFirstChild("BackDecal")
if not R8 or not R8:IsA("Decal") then return end
local id=m1.texture(R8.Texture)
if not id or m1.byId[id] then return end
local z1=x:GetAttribute("TokenType")
if type(z1)~="string" or #z1>32 or z1=="" then z1=nil end
m1.insert(id,z1,false,true)
end
for _, t in ipairs(a4) do
if t.priority then
b6[t.id] = true
end
t7[t.id] = t.emoji .. " " .. t.name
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
local N1 = {}
local S8 = h5(workspace,"Collectibles")
local Ya = h5(workspace,"Particles")
local u7 = q7(workspace,"NPCBees")
local c6 = q7(workspace,"HiddenStickers")
local j5 = q7(Ya,"WTs")
local x4 = q7(workspace,"Monsters")
local v7 = h5(m0,"CoreStats")
local y4 = h5(v7,"Pollen")
local d6 = h5(v7,"Capacity")
Y3="UI"
do
local Z2=workspace:FindFirstChild("FlowerZones")
if Z2 then
for c0,p0 in pairs(Z0) do
local p2=Z2:FindFirstChild(c0)
if p2 and p2:IsA("BasePart") then
p0.zone=p2
p0.pos=p2.Position
end
end
end
end
local function Z1(d0, f0)
if not f0 then return false end
if f0.zone and f0.zone.Parent then
local p2=f0.zone
local p=p2.CFrame:PointToObjectSpace(d0)
return math.abs(p.X)<=p2.Size.X/2 and math.abs(p.Z)<=p2.Size.Z/2 and math.abs(p.Y)<15
end
if math.abs(d0.Y-f0.pos.Y)>=15 then return false end
local Rd = math.abs(d0.X - f0.pos.X)
local Sd = math.abs(d0.Z - f0.pos.Z)
return Rd <= f0.sizeX / 2 and Sd <= f0.sizeZ / 2
end
local function k5(s0)
local d0 = s0.Position
for c0, p0 in pairs(Z0) do
if Z1(d0, p0) then return c0, p0 end
end
return nil, nil
end
local function Za(s0)
local n, _ = k5(s0)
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
local function a3(A1, d0, B1, Td, ab)
local z4 = Instance.new("Frame")
z4.Size = B1
z4.Position = d0
z4.BackgroundTransparency = 1
z4.Parent = A1
local n1 = Instance.new("Frame")
n1.Size = UDim2.new(1, 0, 1, 0)
n1.BackgroundColor3 = e0[5]
n1.BorderSizePixel = 0
n1.Parent = z4
G0(n1, 999)
local a2 = Instance.new("Frame")
a2.Size = UDim2.new(1, -4, 1, -4)
a2.BackgroundColor3 = e0[2]
a2.BorderSizePixel = 0
a2.AnchorPoint = Vector2.new(0, 0.5)
a2.Parent = n1
G0(a2, 999)
local U8 = Instance.new("UIAspectRatioConstraint", a2)
U8.AspectRatio = 1
U8.AspectType = Enum.AspectType.ScaleWithParentSize
U8.DominantAxis = Enum.DominantAxis.Height
local E0 = Td or false
local function Ud(on)
local Vd = n1.AbsoluteSize.X
local Wd  = n1.AbsoluteSize.Y - 4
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
i5:Create(a2,  m3, {Position = bb}):Play()
i5:Create(n1, m3, {BackgroundColor3 = cb}):Play()
else
a2.Position = bb
n1.BackgroundColor3 = cb
end
if ab then ab(E0) end
end
local U0 = Instance.new("TextButton")
U0.Size = UDim2.new(1, 0, 1, 0)
U0.BackgroundTransparency = 1
U0.Text = ""
U0.Parent = z4
U0.MouseButton1Click:Connect(function()
V8(not E0, true)
end)
task.defer(function()
V8(E0, false)
end)
return z4, function(Yd) V8(Yd, true) end
end
local function d1(A1, d0, B1, H0)
local b = Instance.new("TextButton", A1)
b.Position, b.Size, b.Text = d0, B1, H0
T8(b); return b
end
local function w7(A1, d0, B1, ph)
local b = Instance.new("TextBox", A1)
b.Position, b.Size = d0, B1
b.PlaceholderColor3 = e0[6]
b.PlaceholderText = ph
b.ClearTextOnFocus = false
b.Text = ""
T8(b); return b
end
local function x7(A1, d0, B1, H0)
local l = Instance.new("TextLabel", A1)
l.Position, l.Size, l.Text = d0, B1, H0
l.TextColor3 = e0[2]
l.BackgroundColor3 = e0[4]
l.Font = Enum.Font.GothamBold
l.TextSize = 14
l.TextXAlignment = Enum.TextXAlignment.Center
T8(l); return l
end
local function W8(A1, Zd)
local u=UDim2.fromOffset
local O1=Instance.new("Frame",A1)
O1.Size=u(218,76)
O1.BackgroundColor3=e0[7]
O1.BorderSizePixel=0
G0(O1,10)
local g6=e0[8]
local function o0(x,y,w,h,Q0,B1,n3)
local l=Instance.new("TextLabel",O1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.Text=Q0;l.TextColor3=n3;l.TextSize=B1;l.Font=Enum.Font.GothamMedium
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
o0(13,6,130,28,Zd,15,g6)
local r0=o0(142,10,64,21,"",11,e0[2])
r0.TextXAlignment=Enum.TextXAlignment.Center
r0.BackgroundTransparency=0
G0(r0,7)
o0(13,38,90,28,"Locate",13,e0[6])
local n1=Instance.new("TextButton",O1)
n1.Size=u(48,24);n1.Position=u(158,40)
n1.Text="";n1.AutoButtonColor=false;n1.BackgroundColor3=e0[5]
G0(n1,12)
local a2=Instance.new("Frame",n1)
a2.Name="Thumb";a2.Size=u(18,18);a2.Position=u(3,3)
a2.BackgroundColor3=e0[2];a2.BorderSizePixel=0
G0(a2,9)
return O1,r0,n1
end
local F1 = Instance.new("ScreenGui", pg)
O8=F1
F1.Name = "PlayerControlUI"; F1.ResetOnSpawn = false
do
local X8,l5={},{}
a0.markers=l5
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
for _,A4 in pairs(l5) do
A4.ind:Destroy()
end
table.clear(l5)
end
F1.Destroying:Connect(ce)
F1:SetAttribute("BeeFieldManaged",true)
for _,i2 in ipairs(F1.Parent:GetChildren()) do
if i2~=F1 and i2.Name==F1.Name and i2:GetAttribute("BeeFieldManaged")==true then i2:Destroy() end
end
end
local H3 = Instance.new("Frame", F1)
H3.Size = UDim2.fromOffset(500,35)
H3.Position = UDim2.fromScale(0.2, 0.075)
a0.gradients={}
function a0.shade(f,a,b,de)
f.BackgroundColor3=Color3.new(1,1,1)
f.BackgroundTransparency=0
local g=Instance.new("UIGradient",f)
g.Color=ColorSequence.new(e0[a],e0[b])
g.Rotation=de
a0.gradients[g]={a,b}
end
H3.BorderSizePixel=0
function a0.rim(f,ee)
local M0=Instance.new("UIStroke",f)
M0.Color=e0[8]
M0.Thickness=1
M0.Transparency=ee
return M0
end
function a0.trim(f,db)
a0.rim(f,0.55)
for _,A2 in ipairs({0,1}) do
for _,M2 in ipairs({6,17}) do
local m5=Instance.new("Frame",f)
m5.AnchorPoint=Vector2.new(A2,db)
m5.Position=UDim2.fromScale(A2,db)
m5.Size=UDim2.fromOffset(M2==6 and 2 or M2,M2==6 and M2 or 2)
m5.BackgroundColor3=e0[8]
m5.BorderSizePixel=0
m5.ZIndex=6
end
end
end
a0.shade(H3,1,3,8)
a0.trim(H3,0)
local Q0 = Instance.new("TextLabel", H3)
Q0.Size = UDim2.new(1,0,0,35); Q0.Position = UDim2.new(0,0,0,0)
Q0.BackgroundTransparency=1
Q0.Text = "   Infinital - Bee Swarm Simulator"
Q0.TextColor3 = e0[8]; Q0.Font = Enum.Font.GothamBold
Q0.TextSize = 16; Q0.TextTransparency = 0
Q0.TextXAlignment = Enum.TextXAlignment.Left
local y7 = d1(Q0, UDim2.new(1,-35,0,2), UDim2.new(0,30,0,30), "X")
y7.BackgroundColor3 = e0[1]; y7.Font = Enum.Font.GothamBold; y7.TextColor3=Color3.fromRGB(255,141,151)
local h6 = d1(Q0, UDim2.new(1,-70,0,2), UDim2.new(0,30,0,30), "-")
h6.BackgroundColor3 = e0[1]; h6.Font = Enum.Font.GothamBold; h6.TextColor3=Color3.fromRGB(255,210,104)
a0.body=Instance.new("Frame",H3)
a0.body.Name="WindowBody"
a0.body.Position=UDim2.fromOffset(0,35)
a0.body.Size=UDim2.fromOffset(500,300)
a0.body.BackgroundTransparency=1
local i6 = Instance.new("Frame", a0.body)
i6.Size = UDim2.new(1,0,0,30); i6.Position = UDim2.fromOffset(0,0)
i6.BackgroundColor3 = e0[7]; i6.BorderSizePixel = 0
local b3 = Instance.new("Frame", a0.body)
b3.Size = UDim2.new(1,0,0,270); b3.Position = UDim2.fromOffset(0,30)
b3.BackgroundColor3 = e0[1]; b3.BorderSizePixel = 0
a0.shade(b3,7,1,78)
a0.trim(b3,1)
local N2 = Instance.new("Frame", b3)
N2.Size=UDim2.fromScale(1,1);N2.BackgroundTransparency=1;N2.Visible=true
do
local u=UDim2.fromOffset
for _,v in ipairs({{12,117,"Tốc độ di chuyển"},{141,117,"Sức nhảy"}}) do
local z0=Instance.new("Frame",N2)
z0.Size=u(246,v[2]);z0.Position=u(12,v[1])
z0.BorderSizePixel=0;z0.BackgroundColor3=e0[7]
G0(z0,10);a0.rim(z0,0.76)
local Q0=x7(z0,u(12,6),u(214,23),v[3])
Q0.BackgroundTransparency=1;Q0.TextXAlignment=Enum.TextXAlignment.Left
Q0.TextColor3=e0[2];Q0.TextSize=14
end
end
local b4 = Instance.new("Frame", N2)
b4.Name = "BeeContainer"
b4.Position=UDim2.fromOffset(270,12);b4.Size=UDim2.fromOffset(218,246)
b4.BackgroundTransparency = 1
local Y8 = Instance.new("UIListLayout", b4)
Y8.Padding=UDim.new(0,9);Y8.HorizontalAlignment=Enum.HorizontalAlignment.Center
Y8.SortOrder = Enum.SortOrder.LayoutOrder
local n5  = w7(N2, UDim2.new(0,20,0,15),  UDim2.new(0,180,0,35), "WalkSpeed (max 80)")
local Z8  = d1(N2, UDim2.new(0,205,0,15), UDim2.new(0,40,0,35),  "Apply")
local o5  = w7(N2, UDim2.new(0,20,0,55),  UDim2.new(0,180,0,35), "JumpPower (max 200)")
local a9  = d1(N2, UDim2.new(0,205,0,55), UDim2.new(0,40,0,35),  "Apply")
do
local R0,o3,X0,P1={},{},{},nil
local function I3(j0)
if X0[j0]~=nil and R0.Parent and R0[j0]==X0[j0] then
R0[j0]=o3[j0]
end
if j0=="JumpPower" and P1~=nil then
if R0.Parent and R0.UseJumpPower then R0.UseJumpPower=P1 end
P1=nil
end
X0[j0],o3[j0]=nil,nil
end
function a0.releaseMovement()
I3("WalkSpeed")
I3("JumpPower")
end
local function eb(j0,O2,E0,B4)
if not O2 then I3(j0);return end
if j0=="JumpPower" then
if P1==nil then P1=R0.UseJumpPower end
if not R0.UseJumpPower then R0.UseJumpPower=true end
end
local b9=R0[j0]
if b9~=X0[j0] then o3[j0]=b9;X0[j0]=nil end
if B4 or b9<E0 then
R0[j0]=E0
X0[j0]=R0[j0]
end
end
function a0.syncMovement(B4)
if not a0.movementReady or not a0.scriptEnabled then return end
local h=m0.Character and m0.Character:FindFirstChildOfClass("Humanoid")
if not h then return end
if h~=R0 then
a0.releaseMovement()
R0=h
end
local O2=a0.speedOn
if O2 and a0.outsideOnly then
local i0=m0.Character:FindFirstChild("HumanoidRootPart")
O2=i0~=nil and k5(i0)==nil
end
eb("WalkSpeed",O2,a0.walkSpeed,B4=="WalkSpeed")
eb("JumpPower",a0.jumpOn,a0.jumpPower,B4=="JumpPower")
end
local u=UDim2.fromOffset
local function J0(y,o0,r1,U0,j0)
local l=x7(N2,u(22,y),u(53,35),o0)
l.BackgroundTransparency=1;l.TextSize=13
r1.Position=u(77,y);r1.Size=u(70,35)
U0.Position=u(151,y);U0.Size=u(48,35)
local _,J3=a3(N2,u(205,y+7),u(40,20),true,function(on)
a0[j0]=on
a0.syncMovement()
end)
return J3
end
a0.speedOn,a0.jumpOn=true,true
a0.setSpeed=J0(66,"Speed",n5,Z8,"speedOn")
a0.setJump=J0(195,"Jump",o5,a9,"jumpOn")
n5.Text=tostring(a0.walkSpeed)
o5.Text=tostring(a0.jumpPower)
end
for _,b in ipairs({n5,o5,Z8,a9}) do
b.TextSize=12;b.Font=Enum.Font.GothamMedium;b.TextColor3=e0[2]
b.BackgroundColor3=b:IsA("TextBox") and e0[1] or e0[4]
end
local _, j6,    fe     = W8(b4, "Vicious Bee")
local _, c9,  ge   = W8(b4, "Windy Bee")
local _, z7,   he = W8(b4, "Sticker")
local P2 = Instance.new("Frame", b3)
P2.Size = UDim2.new(1,0,1,0); P2.BackgroundTransparency = 1; P2.Visible = false
local K3 = Instance.new("Frame", P2)
K3.Position = UDim2.fromOffset(253,10); K3.Size = UDim2.fromOffset(115,40)
K3.BackgroundColor3 = e0[7]; K3.BorderSizePixel = 0
K3.BackgroundTransparency = 0.3; G0(K3)
local c4 = Instance.new("TextLabel", K3)
c4.Position = UDim2.fromOffset(5,0); c4.Size = UDim2.fromOffset(63,40)
c4.BackgroundTransparency = 1; c4.Text = "Auto Farm"
c4.TextColor3 = e0[2]; c4.Font = Enum.Font.GothamBold
c4.TextSize = 11; c4.TextXAlignment = Enum.TextXAlignment.Left
local q2 = Instance.new("TextLabel", K3)
q2.Position = UDim2.fromOffset(69,7); q2.Size = UDim2.fromOffset(41,26)
q2.Text = "False"; q2.TextColor3 = e0[2]
q2.Font = Enum.Font.GothamBold; q2.TextSize = 11
q2.BackgroundColor3 = e0[1]; q2.BorderSizePixel = 0
G0(q2)
local d4 = d1(P2, UDim2.new(0,253,0,60), UDim2.new(0.514,-20,0,35), "▶ Bật Auto Farm")
d4.BackgroundColor3 = e0[4]
local x0 = Instance.new("TextLabel", P2)
x0.Position = UDim2.new(0,253,0,100); x0.Size = UDim2.new(0.514,-20,0,25)
x0.BackgroundColor3 = e0[7]; x0.Text = "Mục tiêu: --"
x0.TextColor3 = e0[2]; x0.Font = Enum.Font.Gotham; x0.TextSize = 12
G0(x0)
local k6 = Instance.new("Frame", P2)
k6.Size = UDim2.new(0.486,0,1,0); k6.BackgroundTransparency = 1
local l6 = Instance.new("Frame", k6)
l6.Size = UDim2.new(1,0,0,30); l6.Position = UDim2.new(0,10,0,10)
l6.BackgroundTransparency = 1
local B2 = Instance.new("TextButton", l6)
B2.Size = UDim2.new(0.5,-5,1,0); B2.Position = UDim2.new(0,0,0,0)
B2.BackgroundColor3 = r7; B2.BorderSizePixel = 0
B2.Text = "Token"; B2.Font = Enum.Font.GothamBold
B2.TextSize = 13; B2.TextColor3 = e0[2]
G0(B2, 6)
local C2 = Instance.new("TextButton", l6)
C2.Size = UDim2.new(0.5,-5,1,0); C2.Position = UDim2.new(0.5,5,0,0)
C2.BackgroundColor3 = o2; C2.BorderSizePixel = 0
C2.Text = "Field"; C2.Font = Enum.Font.GothamBold
C2.TextSize = 13; C2.TextColor3 = e0[2]
G0(C2, 6)
local r2 = Instance.new("ScrollingFrame", k6)
r2.Size = UDim2.new(1,-20,0,210); r2.Position = UDim2.new(0,10,0,50)
r2.BackgroundColor3 = e0[1]; r2.BorderSizePixel = 0
r2.ScrollBarThickness = 6; r2.CanvasSize = UDim2.new(0,0,0,0)
G0(r2)
local p5 = Instance.new("UIGridLayout", r2)
p5.CellSize = UDim2.new(0,210,0,26)
p5.CellPadding = UDim2.new(0,4,0,4)
p5.HorizontalAlignment = Enum.HorizontalAlignment.Left
p5.SortOrder = Enum.SortOrder.LayoutOrder
local gb = Instance.new("UIPadding", r2)
gb.PaddingLeft = UDim.new(0,5); gb.PaddingTop = UDim.new(0,4)
local s2 = Instance.new("ScrollingFrame", k6)
s2.Size = UDim2.new(1,-20,0,210); s2.Position = UDim2.new(0,10,0,50)
s2.BackgroundColor3 = e0[1]; s2.BorderSizePixel = 0
s2.ScrollBarThickness = 6; s2.CanvasSize = UDim2.new(0,0,0,0)
s2.Visible = false
G0(s2)
local q5 = Instance.new("UIGridLayout", s2)
q5.CellSize = UDim2.new(0,210,0,32)
q5.CellPadding = UDim2.new(0,4,0,4)
q5.HorizontalAlignment = Enum.HorizontalAlignment.Left
q5.SortOrder = Enum.SortOrder.LayoutOrder
local hb = Instance.new("UIPadding", s2)
hb.PaddingLeft = UDim.new(0,5); hb.PaddingTop = UDim.new(0,4)
function m1.draw(t,i)
local U0 = Instance.new("TextButton", r2)
U0.BackgroundColor3 = t.priority and Z3 or o2
U0.BorderSizePixel = 0
U0.Text = t.name
U0.Font = Enum.Font.Gotham
U0.TextSize = 11
U0.TextColor3 = e0[2]
U0.TextXAlignment = Enum.TextXAlignment.Left
U0.LayoutOrder = i
G0(U0, 4)
local ib = Instance.new("UIPadding", U0)
ib.PaddingLeft = UDim.new(0,29)
ib.PaddingRight = UDim.new(0,4)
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
b6[t.id] = t.priority or nil
U0.BackgroundColor3 = t.priority and Z3 or o2
end)
end
for i,t in ipairs(a4) do m1.byId[t.id]=t;m1.draw(t,i) end
do
local c=S8.DescendantAdded:Connect(function(x)
if x.Name=="FrontDecal" or x.Name=="BackDecal" then task.defer(m1.observe,x.Parent)
elseif x.Name=="C" then task.defer(m1.observe,x) end
end)
F1.Destroying:Connect(function() c:Disconnect() end)
for _,x in ipairs(S8:GetChildren()) do m1.observe(x) end
end
p5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
r2.CanvasSize = UDim2.new(0,0,0, p5.AbsoluteContentSize.Y + 10)
end)
local ie = {
"Sunflower Field", "Dandelion Field", "Mushroom Field", "Blue Flower Field",
"Clover Field", "Spider Field", "Strawberry Field", "Bamboo Field",
"Pineapple Patch", "Cactus Field", "Pumpkin Patch", "Pine Tree Forest",
"Rose Field", "Mountain Top Field", "Stump Field", "Coconut Field",
"Pepper Patch", "Ant Field", "Hub Field",
"Mixed Brick Field", "Blue Brick Field", "Red Brick Field", "White Brick Field",
}
local A7 = {}
local function je(c0)
for _, n in ipairs(N1) do
if n == c0 then return true end
end
return false
end
for i, n in ipairs(ie) do
local fb = Instance.new("TextButton", s2)
fb.BorderSizePixel = 0
fb.Text = n
fb.Font = Enum.Font.Gotham
fb.TextSize = 12
fb.TextColor3 = e0[2]
fb.TextXAlignment = Enum.TextXAlignment.Left
fb.BackgroundColor3 = o2
fb.LayoutOrder = i
G0(fb, 4)
local ke = Instance.new("UIPadding", fb)
ke.PaddingLeft = UDim.new(0,33)
A7[n] = fb
fb.MouseButton1Click:Connect(function()
if je(n) then
table.clear(N1)
fb.BackgroundColor3 = o2
else
table.clear(N1)
table.insert(N1, n)
for c0, U0 in pairs(A7) do
U0.BackgroundColor3 = c0 == n and s7 or o2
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
local jb={}
local Z2=workspace:FindFirstChild("FlowerZones")
for c0,U0 in pairs(A7) do
local a1=Instance.new("ImageLabel")
a1.Name="FieldIcon"
a1.BackgroundTransparency=1
a1.AnchorPoint=Vector2.new(0,0.5)
a1.Position=UDim2.new(0,-29,0.5,0)
a1.Size=UDim2.fromOffset(24,24)
a1.ScaleType=Enum.ScaleType.Fit
a1.Active=false
a1.Image=le[c0] or ""
a1.Parent=U0
jb[c0]=a1
end
task.defer(function()
if not a0.scriptEnabled then return end
local function kb(L3,a1)
if not L3 then return false end
local c3=L3:FindFirstChild("FieldIcon") or L3:FindFirstChild("Icon") or L3
local M1
if c3:IsA("ImageLabel") or c3:IsA("ImageButton") then M1=c3.Image
elseif c3:IsA("Decal") then M1=c3.Texture
elseif c3:IsA("StringValue") then M1=c3.Value end
local id=M1 and m1.texture(M1)
if not id then return false end
a1.Image=id
if c3:IsA("ImageLabel") or c3:IsA("ImageButton") then
a1.ImageRectOffset=c3.ImageRectOffset
a1.ImageRectSize=c3.ImageRectSize
end
return true
end
local me=game:GetService("ReplicatedStorage")
local B7={}
for _,i0 in ipairs({me,m0.PlayerGui}) do
local Y0=i0:FindFirstChild("FieldIcons",true)
if Y0 then table.insert(B7,Y0) end
end
for c0,a1 in pairs(jb) do
if kb(Z2 and Z2:FindFirstChild(c0),a1) then continue end
for _,Y0 in ipairs(B7) do
if Y0 and kb(Y0:FindFirstChild(c0),a1) then break end
end
end
end)
end
q5:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
s2.CanvasSize = UDim2.new(0,0,0, q5.AbsoluteContentSize.Y + 10)
end)
B2.MouseButton1Click:Connect(function()
a0.farmPanel = "token"
r2.Visible = true; s2.Visible = false
B2.BackgroundColor3 = r7
C2.BackgroundColor3 = o2
end)
C2.MouseButton1Click:Connect(function()
a0.farmPanel = "field"
r2.Visible = false; s2.Visible = true
B2.BackgroundColor3 = o2
C2.BackgroundColor3 = s7
end)
local D2=Instance.new("ScrollingFrame",b3)
D2.Size=UDim2.fromScale(1,1)
D2.BackgroundTransparency=1
D2.BorderSizePixel=0
D2.Visible=false
D2.Active=true
D2.ScrollingDirection=Enum.ScrollingDirection.X
D2.CanvasSize=UDim2.fromOffset(1000,0)
D2.ScrollBarThickness=6
D2.ScrollBarImageColor3=e0[6]
local E2=Instance.new("Frame",D2)
E2.Size=UDim2.fromOffset(500,270)
E2.BackgroundTransparency=1
local g0 = {air=true,standalone=false,balloon=false,petal=false, precise=false, bubble=false, mobs=false, red=false, gap=16, radius=65, delay=0.2}
local ui = {set={}, boxes={}}
local function w1(A1,x,y,w,h,p3,g6)
local l=x7(A1,UDim2.fromOffset(x,y),UDim2.fromOffset(w,h),p3)
l.BackgroundTransparency=1; l.TextXAlignment=Enum.TextXAlignment.Left
l.Font=g6 and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize=g6 and 12 or 13
l.TextColor3=g6 and e0[8] or e0[2]
return l
end
do
local u=UDim2.fromOffset
local function J0(x,y,j0,c0)
local z0=Instance.new("Frame",E2)
z0.Position=u(x,y); z0.Size=u(230,36); z0.BorderSizePixel=0
z0.BackgroundTransparency=1;z0.BackgroundColor3=o2; G0(z0,7)
w1(z0,10,0,j0=="petal" and 88 or 165,36,c0)
if j0=="petal" then
local r5=d1(z0,u(100,6),u(68,24),"config")
r5.TextSize=12
G0(r5,5)
ui.petalConfig=r5
end
if j0 then
local _,J3=a3(z0,u(178,8),u(40,20),false,function(v) g0[j0]=v end)
ui.set[j0]=J3
end
end
J0(12,7,"petal","Nhặt Petal")
w1(E2,36,42,152,20,"↳ Đào cây Petal")
local _,ne=a3(E2,u(193,44),u(34,17),false,function(v) g0.digBloom=v end)
ui.set.digBloom=ne
J0(12,70,"precise","Precise Bee")
w1(E2,36,99,148,20,"↳ Chỉ ô cuối")
local _,oe=a3(E2,u(193,101),u(34,17),false,function(v) g0.preciseLast=v end)
ui.set.preciseLast=oe
J0(12,118,"bubble","Chạm Bubble")
J0(256,7,"mobs","Giữ khoảng cách quái")
J0(256,49,"red","Né vùng đỏ")
J0(256,91,nil,"")
J0(12,160,nil,"Auto Sprinkler")
local function lb(j0,x,y,c0,lo,hi)
w1(E2,x+10,y,155,36,c0)
local r1=w7(E2,u(x+160,y+4),u(60,28),"")
r1.BackgroundColor3=e0[4]
local function m6(E0)
local n=tonumber(E0)
if n and n==n then g0[j0]=math.clamp(n,lo,hi) end
r1.Text=tostring(g0[j0])
end
ui.boxes[j0]=m6
m6(g0[j0])
r1.FocusLost:Connect(function() m6(r1.Text) end)
end
lb("gap",256,91,"Cách quái (stud)",6,36)
lb("radius",256,133,"Tầm nhặt (stud)",12,150)
J0(256,172,"balloon","Nộp cả Balloon")
ui.live=w1(E2,16,229,264,17,"Chờ Auto Farm",true)
local C7={
{"Trắng",242,242,242},{"Đỏ",240,57,64},{"Cam",255,145,36},{"Vàng",250,221,47},{"Lục",81,204,87},
{"Ngọc",45,217,203},{"Lam",60,129,252},{"Tím",151,82,229},{"Hồng",255,105,195},{"Xám",105,105,105},{"Đen",16,16,18}
}
function ui.petalColor(c)
local pe,qe,n6=c:ToHSV()
local e4=pe*360
if n6<=0.22 then return 11 end
if qe<0.16 then return n6>=0.72 and 1 or 10 end
if e4<15 or e4>=345 then return 2 end
if e4<43 then return 3 end
if e4<72 then return 4 end
if e4<158 then return 5 end
if e4<195 then return 6 end
if e4<253 then return 7 end
if e4<292 then return 8 end
return 9
end
local l0=Instance.new("Frame",E2)
l0.Size=UDim2.fromScale(1,1)
l0.BackgroundColor3=e0[1]
l0.BorderSizePixel=0
l0.Active=true
l0.ZIndex=30
l0.Visible=false
local d9={"Tất cả","Ưu tiên","Chỉ màu đã chọn"}
local M3={}
local P1=d1(l0,u(16,12),u(320,32),"")
local d3=d1(l0,u(346,12),u(136,32),"Xong")
local o6=w1(l0,16,184,468,28,"")
local s5=w1(l0,16,219,468,32,"",true)
s5.TextWrapped=true
P1.ZIndex=31;d3.ZIndex=31;o6.ZIndex=31;s5.ZIndex=31
local t5=d1(l0,u(0,46),UDim2.new(1,0,1,-46),"")
t5.BackgroundTransparency=1
t5.AutoButtonColor=false
t5.ZIndex=32
t5.Visible=false
local q3=Instance.new("Frame",l0)
q3.Position=u(16,47)
q3.Size=u(320,110)
q3.BackgroundColor3=e0[4]
q3.BorderSizePixel=0
q3.ZIndex=33
q3.Visible=false
G0(q3,6)
local w2={}
local function p6(t2)
q3.Visible=t2
t5.Visible=t2
P1.Text="Chế độ: "..d9[g0.petalMode]..(t2 and "  ▲" or "  ▼")
for i,J0 in ipairs(w2) do
local C4=i==g0.petalMode
J0.Text=(C4 and "   ✓   " or "         ")..d9[i]
J0.BackgroundColor3=C4 and Z3 or o2
end
end
local function N3()
local V0={}
for i,b in ipairs(M3) do
local on=g0.petalColors[tostring(i)]
b.Text=(on and "✓ " or "")..C7[i][1]
b.BorderSizePixel=on and 3 or 0
if on then table.insert(V0,C7[i][1]) end
end
p6(false)
o6.Text=g0.petalMode==1 and "Nhặt mọi màu. Bấm Chế độ để đổi cách lọc."
or g0.petalMode==2 and "Nhặt màu đã chọn trước, sau đó nhặt các màu còn lại."
or "Chỉ nhặt màu đã chọn. Không chọn màu nào sẽ bỏ qua Petal."
s5.Text=#V0>0 and table.concat(V0,", ") or "Chưa chọn màu"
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
N3()
end
for i,c in ipairs(C7) do
local b=d1(l0,u(18+78*((i-1)%6),60+61*math.floor((i-1)/6)),u(72,46),c[1])
b.TextSize=12
b.BackgroundColor3=Color3.fromRGB(c[2],c[3],c[4])
b.TextColor3=(i==2 or i>=7 and i~=9) and Color3.new(1,1,1) or Color3.new(0,0,0)
b.BorderColor3=e0[6]
b.ZIndex=31
M3[i]=b
b.Activated:Connect(function()
local k=tostring(i)
g0.petalColors[k]=not g0.petalColors[k] or nil
N3()
end)
end
for i,o0 in ipairs(d9) do
local J0=d1(q3,u(4,4+(i-1)*35),u(312,32),o0)
J0.ZIndex=34
J0.TextXAlignment=Enum.TextXAlignment.Left
G0(J0,4)
w2[i]=J0
J0.Activated:Connect(function()
g0.petalMode=i
N3()
end)
end
P1.Activated:Connect(function() p6(not q3.Visible) end)
t5.Activated:Connect(function() p6(false) end)
ui.petalConfig.Activated:Connect(function() p6(false);l0.Visible=true end)
d3.Activated:Connect(function() p6(false);l0.Visible=false end)
ui.setPetalFilter({})
end
local D7 = false
local D4             = {}
local u5         = {}
local E4        = {}
local re   = 3
local se = 8
local _, te = a3(
E2,
UDim2.fromOffset(190,168),
UDim2.new(0, 36, 0, 18),
false,
function(n6)
D7 = n6
if n6 then
table.clear(u5)
table.clear(E4)
end
end
)
do
local ue = "Petal Wand"
local O3=Instance.new("Frame",P2)
O3.Position=UDim2.new(1,-125,0,10)
O3.Size=UDim2.fromOffset(115,40)
O3.BackgroundColor3=K3.BackgroundColor3
O3.BackgroundTransparency=0.3
O3.BorderSizePixel=0
G0(O3)
local F4=Instance.new("TextLabel",O3)
F4.BackgroundTransparency=1
F4.Size=UDim2.fromOffset(62,22)
F4.Position=UDim2.fromOffset(5,1)
F4.Text="Auto Dig"
F4.Font=Enum.Font.GothamBold
F4.TextSize=12
F4.TextColor3=e0[2]
local o0 = Instance.new("TextLabel", O3)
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
local q6, I3
local function r6()
local up = I3
if not up then return true end
local ok = pcall(up)
if ok then I3 = nil end
return ok
end
local function k0()
local i2 = q6
q6 = nil
if i2 and i2 ~= coroutine.running() then pcall(task.cancel, i2) end
if not r6() then warn("Auto Dig: không nhả được input") end
if o0.Parent then r0("Tắt") end
end
local s6
local function r3(p2, ve)
local u2 = p2.CFrame:PointToObjectSpace(ve)
local E7 = p2.Size * 0.5
return math.abs(u2.X) <= E7.X and math.abs(u2.Z) <= E7.Z
and u2.Y >= -E7.Y - 3 and u2.Y <= E7.Y + 12
end
local function we(i1)
local i0 = i1:FindFirstChild("HumanoidRootPart")
local Z2 = workspace:FindFirstChild("FlowerZones")
if not i0 or not Z2 then r0("Chờ vùng hoa") return false end
local d0 = i0.Position
if s6 and s6.Parent == Z2 and r3(s6, d0) then return true end
s6 = nil
for _, p2 in ipairs(Z2:GetChildren()) do
if p2:IsA("BasePart") and r3(p2, d0) then
s6 = p2
return true
end
end
r0("Ngoài ruộng")
return false
end
local function mb()
if not r6() then error("Input release failed") end
if a0.usingStation then r0("Tạm dừng");return end
local i1 = m0.Character
local K0 = i1 and i1:FindFirstChildOfClass("Humanoid")
if not K0 or K0.Health <= 0 then r0("Chờ hồi sinh") return end
if not we(i1) then return end
if v2:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
or v2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
r0("Tạm dừng")
return
end
local G4 = i1:FindFirstChild(ue)
if not G4 then r0("Chờ gậy") return end
local nb = i1:FindFirstChildOfClass("Tool")
if nb and nb ~= G4 then r0("Tool khác") return end
if G4:IsA("Tool") then
if not G4.Enabled then r0("Chờ Tool") return end
r0("Tool")
I3 = function() G4:Deactivate() end
G4:Activate()
elseif G4:IsA("Accessory") then
if iswindowactive and not iswindowactive() then r0("Tạm dừng") return end
local d0 = v2:GetMouseLocation()
local pg = m0:FindFirstChildOfClass("PlayerGui")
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
I3 = mouse1release
mouse1press()
elseif click then
click()
return
else
I3 = function() z2:SendMouseButtonEvent(d0.X,d0.Y,0,false,game,0) end
z2:SendMouseButtonEvent(d0.X,d0.Y,0,true,game,0)
end
else
r0("Sai loại gậy")
return
end
task.wait(0.05)
if not r6() then error("Input release failed") end
end
local f9,ob=false,0
function a0.digBloomOnce(b0)
if a0.digEnabled or f9 or b0<ob then return end
f9=true
ob=b0+math.max(0.15,g0.delay)
task.spawn(function()
local ok=pcall(mb)
if not ok then r6() end
f9=false
if not a0.digEnabled and a0.scriptEnabled then r0("Tắt") end
end)
end
local function xe(O2)
a0.digEnabled=O2
k0()
if not O2 or not a0.scriptEnabled then return end
r0("Chuẩn bị")
q6 = task.defer(function()
task.wait(0.4)
while q6 == coroutine.running() and a0.scriptEnabled and F1.Parent do
local H4 = os.clock()
local ok = pcall(mb)
if not ok then
r6()
r0("Lỗi input")
task.wait(1)
else
task.wait(math.max(0.03, g0.delay - (os.clock() - H4)))
end
end
if q6 == coroutine.running() then k0() end
end)
end
r0("Tắt")
a0.stopDig = k0
F1.Destroying:Connect(function()
a0.scriptEnabled = false
a0.autoFarm = false
k0()
end)
local _,ye=a3(O3, UDim2.fromOffset(69,3), UDim2.fromOffset(40,20), false, xe)
ui.dig=ye
do
local u=UDim2.fromOffset
local Q1=Instance.new("Frame",D2)
Q1.Size=u(500,262)
Q1.Position=u(500,0)
Q1.BackgroundTransparency=1
local function t6(A1,x,y,w,Q0,to)
local b=d1(A1,u(x,y),u(w,24),Q0); b.BackgroundColor3=e0[3]; b.TextColor3=e0[2]
b.TextSize=11
G0(b,5)
b.Activated:Connect(function()
i5:Create(D2,TweenInfo.new(0.2),{CanvasPosition=Vector2.new(to,0)}):Play()
end)
end
t6(E2,286,234,198,"Booster & Dispenser  ›",500)
t6(Q1,14,234,92,"‹  Misc",0)
local pb={
{"Red Field Booster","Red Booster"},{"Blue Field Booster","Blue Booster"},{"Field Booster","Field Booster"},
{"Wealth Clock","Wealth Clock"},{"Free Ant Pass Dispenser","Free Ant Pass"},
{"Free Robo Pass Dispenser","Free Robo Pass"},{"Free Royal Jelly Dispenser","Free Royal Jelly"},
{"Strawberry Dispenser","Strawberry"},{"Blueberry Dispenser","Blueberry"},
{"Treat Dispenser","Treat"},{"Coconut Dispenser","Coconut"},{"Glue Dispenser","Glue"},{"Honey Dispenser","Honey"}
}
ui.stations={}
local function g9(A1,x,y,j0)
local _,J3=a3(A1,u(x,y),u(36,18),false,function(on)
g0[j0]=on
if not on and j0=="followBoost" then a0.boost=nil end
if ui.stationCounts then ui.stationCounts() end
end)
ui.set[j0]=J3
end
local function b2(y,Q0,j0,b1,X0,qb)
local z0=Instance.new("Frame",Q1)
z0.Size=u(468,36);z0.Position=u(14,y)
z0.BackgroundColor3=e0[7]
z0.BorderSizePixel=0;G0(z0,6);a0.rim(z0,0.76)
w1(z0,10,0,122,36,Q0,true)
local s5=w1(z0,138,0,184,36,"")
s5.TextSize=11
local r5=d1(z0,u(328,6),u(76,24),"config")
G0(r5,5)
g9(z0,420,9,j0)
local l0=Instance.new("Frame",Q1)
l0.Size=u(500,260);l0.BackgroundColor3=e0[1]
l0.Active=true;l0.BorderSizePixel=0;l0.Visible=false
w1(l0,15,7,310,26,Q0.."  /  Chọn máy",true)
local d3=d1(l0,u(395,7),u(88,26),"Xong")
G0(d3,4)
r5.Activated:Connect(function()
if ui.machinePanel then ui.machinePanel.Visible=false end
ui.machinePanel=l0;l0.Visible=true
end)
d3.Activated:Connect(function() l0.Visible=false end)
for i=b1,X0 do
local s=pb[i]
local x=(i-b1)<5 and 12 or 260
local h9=40+((i-b1)%5)*35
local k="auto:"..s[1]
w1(l0,x,h9,115,26,s[2]).TextSize=12
local F7=w1(l0,x+113,h9,81,26,"Chưa rõ")
F7.TextSize=11
g9(l0,x+194,h9+4,k)
ui.stations[i]={name=s[1],short=s[2],key=k,clock=F7,booster=qb,master=j0}
end
if qb then
w1(l0,260,40,195,26,"Farm field được buff",true)
g9(l0,454,44,"followBoost")
local rb=w1(l0,260,73,220,62,"Dùng cùng Auto Farm để đổi ruộng và quay về khi hết buff.")
rb.TextWrapped=true;rb.TextSize=12
end
for j,o0 in ipairs({"Chọn tất cả","Bỏ chọn"}) do
local b=d1(l0,u(14+(j-1)*126,222),u(118,28),o0)
G0(b,4)
b.Activated:Connect(function()
for i=b1,X0 do ui.set[ui.stations[i].key](j==1) end
end)
end
l0.ZIndex=40
for _,x in ipairs(l0:GetDescendants()) do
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
local ze=b2(44,"Auto Booster","autoBooster",1,3,true)
local Ae=b2(86,"Auto Dispenser","autoDispenser",4,#pb,false)
function ui.stationCounts() ze();Ae() end
ui.stationCounts()
ui.once=d1(Q1,u(14,132),u(112,28),"Use All")
ui.once.BackgroundColor3=Z3;G0(ui.once,5)
ui.stationInfo=w1(Q1,138,130,344,32,"Mở config để chọn máy",true)
ui.stationInfo.TextWrapped=true
end
end
local G1 = Instance.new("Frame", b3)
G1.Size = UDim2.new(1,0,1,0); G1.BackgroundTransparency = 1; G1.Visible = false
a0.statsPage=Instance.new("Frame",b3)
a0.statsPage.Size=UDim2.fromScale(1,1)
a0.statsPage.BackgroundTransparency=1
do
local Be={main=N2,farm=P2,stats=a0.statsPage,misc=D2,setting=G1}
local M3,l5={},{}
local function sb(c0)
a0.activeTab=c0
for j0,Q1 in pairs(Be) do
Q1.Visible=j0==c0
M3[j0].BackgroundColor3=j0==c0 and e0[3] or e0[7]
M3[j0].TextColor3=j0==c0 and e0[2] or e0[6]
l5[j0].Visible=j0==c0
end
if c0=="stats" and a0.updateStats then a0.updateStats(true) end
end
for i,c0 in ipairs({"Main","Farm","Stats","Misc","Setting"}) do
local j0=c0:lower()
local b=d1(i6,UDim2.fromScale((i-1)/5,0),UDim2.fromScale(0.2,1),c0)
b.Font=Enum.Font.GothamBold
b.TextSize=13
M3[j0]=b
local s3=Instance.new("Frame",b)
s3.Size=UDim2.new(1,-12,0,2)
s3.Position=UDim2.new(0,6,1,-2)
s3.BorderSizePixel=0
s3.BackgroundColor3=e0[8]
l5[j0]=s3
b.MouseButton1Click:Connect(function() sb(j0) end)
end
sb("main")
end
local i9, tb, u6
Q0.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then
i9 = true; tb = i.Position; u6 = H3.Position
end
end)
Q0.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 then i9 = false end
end)
a0.connect(v2.InputChanged,function(i)
if i9 and i.UserInputType == Enum.UserInputType.MouseMovement then
local d = i.Position - tb
H3.Position = UDim2.new(u6.X.Scale, u6.X.Offset+d.X, u6.Y.Scale, u6.Y.Offset+d.Y)
end
end)
local function P3(ub, vb)
ub.Text=vb and "Có mặt" or "Vắng"
ub.BackgroundColor3=vb and e0[3] or e0[4]
end
local function j9()
for _, c in ipairs(x4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"vicious") then return true end
end
return false
end
local function Ce()
local w = u7:FindFirstChild("Windy")
return w ~= nil and w:IsA("BasePart")
end
local function G7(v6)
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
local function w5(A0)
local A4=a0.markers[A0]
if A4 then
a0.markers[A0]=nil
A4.ind:Destroy()
end
end
local function De(A0,Q0,n3)
local k9=a0.markers[A0]
if k9 then
if k9.name.Text~=Q0 then k9.name.Text=Q0 end
return
end
local u=UDim2.fromOffset
local Q2=Instance.new("Frame",F1)
Q2.Name="LocateIndicator";Q2.Size=u(144,40);Q2.AnchorPoint=Vector2.new(0.5,0.5)
Q2.Visible=false;Q2.BorderSizePixel=0;Q2.BackgroundTransparency=0.08
Q2.BackgroundColor3=e0[1]
G0(Q2,10)
local wb=Instance.new("UIStroke",Q2)
wb.Color=n3;wb.Transparency=0.58
local function M0(x,y,w,h,p3,B1,x5)
local l=Instance.new("TextLabel",Q2)
l.Position=u(x,y);l.Size=u(w,h);l.Text=p3;l.TextColor3=x5
l.TextSize=B1;l.Font=Enum.Font.GothamMedium;l.BackgroundTransparency=1
l.TextXAlignment=Enum.TextXAlignment.Left
return l
end
local t6=M0(5,8,24,24,"●",16,n3)
t6.TextXAlignment=Enum.TextXAlignment.Center
local c0=M0(33,3,108,17,Q0,12,Color3.new(1,1,1))
local U1=M0(33,20,108,16,"",11,e0[6])
local w6=Instance.new("UIScale",Q2);w6.Scale=0.82
i5:Create(w6,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
a0.markers[A0]={ind=Q2,arrow=t6,name=c0,distance=U1,updated=0}
end
a0.connect(Y2.RenderStepped,function(dt)
if not next(a0.markers) then return end
local xb=workspace.CurrentCamera
local i0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
local b0=os.clock()
for A0,m in pairs(a0.markers) do
if not A0.Parent then w5(A0);continue end
if not xb or not i0 then m.ind.Visible=false;continue end
local pt,y5=xb:WorldToScreenPoint(A0.Position)
local B1=F1.AbsoluteSize
local cx,cy=B1.X/2,B1.Y/2
local rx,ry=math.max(1,cx-81),math.max(1,cy-30)
local dx,dy=pt.X-cx,pt.Y-cy
if pt.Z<0 then dx,dy=-dx,-dy end
if not y5 then
if dx==0 and dy==0 then dy=1 end
local yb=math.max(math.abs(dx)/rx,math.abs(dy)/ry)
dx,dy=dx/yb,dy/yb
else dy-=36 end
local q0=Vector2.new(cx+math.clamp(dx,-rx,rx),cy+math.clamp(dy,-ry,ry))
m.pos=m.pos and m.pos:Lerp(q0,1-math.exp(-24*dt)) or q0
m.ind.Position=UDim2.fromOffset(m.pos.X,m.pos.Y)
m.ind.Visible=true
m.arrow.Text=y5 and "●" or "➤"
m.arrow.Rotation=y5 and 0 or math.deg(math.atan2(dy,dx))
if b0-m.updated>=0.15 then
m.updated=b0
m.distance.Text=string.format("%.0f studs",(A0.Position-i0.Position).Magnitude)
end
end
end)
local function Ee()
for _, c in ipairs(x4:GetChildren()) do
if c:IsA("Model") and string.find(string.lower(c.Name),"windy") then
return string.match(c.Name,"%d+") or "?", c
end
end
return nil, nil
end
local function zb()
if a0.refreshLocate then a0.refreshLocate() end
end
local function Fe()
if not a0.scriptEnabled then return end
P3(j6, j5:FindFirstChild("WaitingThorn") ~= nil or j9())
P3(c9, Ce())
local f1 = 0
for _, c in ipairs(c6:GetChildren()) do if c.Name == "HiddenStickerPart" then f1 += 1 end end
P3(z7, f1 > 0)
if f1 > 0 then z7.Text = tostring(f1) end
end
Fe()
local function l9()
local f1 = 0
for _, c in ipairs(c6:GetChildren()) do if c.Name == "HiddenStickerPart" then f1 += 1 end end
z7.Text = f1 > 0 and tostring(f1) or "0"
z7.BackgroundColor3=f1>0 and e0[3] or e0[4]
end
l9()
a0.connect(c6.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then l9() end end)
a0.connect(c6.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="HiddenStickerPart" then l9(); w5(c) end end)
a0.connect(j5.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then P3(j6,true) end end)
a0.connect(j5.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="WaitingThorn" then w5(c); P3(j6,j9()) end end)
a0.connect(x4.ChildAdded,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") and not j5:FindFirstChild("WaitingThorn") then P3(j6,true) end
if string.find(ln,"windy") then zb() end
end
end)
a0.connect(x4.ChildRemoved,function(c)
if not a0.scriptEnabled then return end
if c:IsA("Model") then
local ln = string.lower(c.Name)
if string.find(ln,"vicious") then
local bp = G7(c); if bp then w5(bp) end
P3(j6, j5:FindFirstChild("WaitingThorn") ~= nil or j9())
end
if string.find(ln,"windy") then zb() end
end
end)
a0.connect(u7.ChildAdded,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then P3(c9,true) end end)
a0.connect(u7.ChildRemoved,function(c) if a0.scriptEnabled and c.Name=="Windy" and c:IsA("BasePart") then w5(c); P3(c9,false) end end)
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
local id=m1.texture(f.Texture)
if id and f.Name=="FrontDecal" then a0.decals[P0]={part=f,raw=f.Texture,id=id} end
return id
end
local function Ge(on)
if on then
q2.Text = "True"; q2.BackgroundColor3 = e0[3]; q2.TextColor3=Color3.fromRGB(107,232,177)
d4.Text = "⏹ Tắt Auto Farm"; d4.BackgroundColor3 = e0[8]
d4.TextColor3=e0[1]
else
q2.Text = "False"; q2.BackgroundColor3 = e0[1]; q2.TextColor3=Color3.fromRGB(255,141,151)
d4.Text = "▶ Bật Auto Farm"; d4.BackgroundColor3 = e0[4]
d4.TextColor3=e0[2]
n0(x0,"Mục tiêu: --")
end
end
local He = 2.5
local d2 = false
local Ab = 6
local x6 = Vector3.new(0, -100000, 0)
local function n9()
if d6.Value > 0 and y4.Value >= d6.Value then
d2 = true
elseif y4.Value <= 0 then
d2 = false
end
end
a0.connect(y4:GetPropertyChangedSignal("Value"),n9)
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
local h0={{ WP.nga_3_sun_dan_mush },{},{ WP.nga_3_sun_dan_mush, WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.dau_blue_flower_field },{ WP.dau_cong_5, WP.cong_5 },{ WP.dau_cong_5, WP.cong_5, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.dau_blue_flower_field, WP.dau_cong_5, WP.cong_5 },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, Z0["Bamboo Field"].pos },{ WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.chan_doc_mountain, WP.giua_doc_mountain, WP.giua_doc_mountain_2, WP.giua_doc_mountain_3, WP.giua_doc_mountain_4, WP.truoc_cong_25, WP.sau_cong_25 },{ WP.goc_rose_field, WP.nga_3_sun_dan_mush },{ WP.chan_doc_rose, WP.truoc_shop_badge, WP.cong_15, WP.giua_cau_thang_strawberry, WP.dau_cau_thang_strawberry },{ WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.nga_3_sun_dan_mush, WP.goc_rose_field, WP.chan_doc_rose, WP.truoc_shop_badge },{ WP.cong_10, WP.giua_cau_thang_10_2, WP.giua_cau_thang_10, WP.chan_cau_thang_10, Z0["Bamboo Field"].pos, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 },{ WP.gan_spawn_chung },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, Z0["Bamboo Field"].pos, WP.chan_cau_thang_10, WP.giua_cau_thang_10, WP.giua_cau_thang_10_2, WP.cong_10 },{ WP.gan_spawn_chung, WP.dau_cong_5, WP.cong_5, WP.dau_cau_thang_strawberry, WP.giua_cau_thang_strawberry, WP.cong_15 }}
local Bb = {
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
local Cb = {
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
local function Ie(Db, Eb, y6)
local Fb  = 1
local o9 = math.huge
for i, d0 in ipairs(Db) do
local d = (d0 - Eb).Magnitude
if d < o9 then
o9 = d
Fb  = i
end
end
local Je = (Eb - y6).Magnitude
if Je < o9 then
return #Db + 1
end
return Fb
end
local function p9(S0,d0,q0,f4)
if not S0 or #S0==0 then return {} end
if f4 then
local I4={}
for i=#S0,1,-1 do I4[#I4+1]=S0[i] end
S0=I4
end
local t3={}
for i=Ie(S0,d0,q0 or d0),#S0 do
if (S0[i]-d0).Magnitude>Ab then t3[#t3+1]=S0[i] end
end
return t3
end
local function Ke(a,b,d0)
local S0=Bb[a.." -> "..b]
local I4=not S0 and Bb[b.." -> "..a]
if not S0 and not I4 then return nil end
return p9(S0 or I4,d0,Z0[b] and Z0[b].pos,I4)
end
local function Le(c0,d0)
return p9(Cb[c0],d0,Z0[c0] and Z0[c0].pos)
end
local function Me(c0,d0)
local F2=m0:FindFirstChild("SpawnPos")
return p9(Cb[c0],d0,F2 and F2.Value.Position,true)
end
local x1=0
local function H1(h,r,F0,k0,z6,q9,H7,Ne,Oe)
local G2=x1
local o1=1
local function Q3()
return G2~=x1 or not a0.scriptEnabled or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or m0.Character~=r.Parent or h.Health<=0 or (k0 and k0())
end
local function I7(q,d)
local v=q-r.Position
return v.X*v.X+v.Z*v.Z<=d*d and math.abs(v.Y)<=5.5
end
local function Gb(s1,S0)
local y1,k1=1,false
local J4
if S0 then
J4=S0.Blocked:Connect(function(i) if i>=y1 then k1=true end end)
end
local function t1()
local J7
local R3=r.Position
local K4=R3
local function Hb(b0)
local r9=a0.jumpOrigin
local p=r.Position
if r9 and a0.jumpBody==h then
if b0-a0.jumpTime<0.65 or (r9.X-p.X)^2+(r9.Z-p.Z)^2<9 then return end
end
a0.jumpOrigin,a0.jumpTime,a0.jumpBody=p,b0,h
h.Jump=true
end
for i,wp in ipairs(s1) do
y1=i
local q=wp.Position
local X0=i==#s1
local Ib=wp.Action==Enum.PathWaypointAction.Jump
local C0,j1,A5=math.huge,os.clock(),0
local A2,s9=0,0
local K7=Ib
local B5
local v0=q-r.Position
local A6=s1[i-1] and s1[i-1].Position or Oe or K4
local t9=s1[i+1] and s1[i+1].Position or Ne
local Jb=false
local g4=q-A6
local M2=math.sqrt(g4.X^2+g4.Z^2)
if t9 and M2>0.5 and not Ib and not H7 then
local C1=t9-q
local Pe=g4.X*C1.X+g4.Z*C1.Z
Jb=Pe>0.96*M2*math.sqrt(C1.X^2+C1.Z^2) and math.abs(C1.Y)<6
end
while true do
if Q3() or k1 then return false end
if I7(F0,z6) and h.FloorMaterial~=Enum.Material.Air then return true end
local b0=os.clock()
if a0.avoidDuringMove and a0.avoidDuringMove(h,r) then
J7=J7 or b0
if b0-J7>1.5 then return false end
Y2.PreSimulation:Wait()
continue
elseif J7 then
return false
end
local d0=r.Position
local T0=q-d0
local d=math.sqrt(T0.X*T0.X+T0.Z*T0.Z)
local H2=h.FloorMaterial==Enum.Material.Air
local C5=X0 and z6 or math.clamp(h.WalkSpeed*0.05,1.6,4)
if Jb and (H2 or math.abs(T0.Y)<5.5) and T0.Y<=3 then
local Kb=-(g4.X*T0.X+g4.Z*T0.Z)/M2
local Qe=math.abs(g4.X*T0.Z-g4.Z*T0.X)/M2
if Kb>=0 and Kb<24 and Qe<=4 then
h:MoveTo(t9)
if X0 then return true end
break
end
end
local L7=false
do
local dx,dz=d0.X-R3.X,d0.Z-R3.Z
local t=math.clamp(((q.X-R3.X)*dx+(q.Z-R3.Z)*dz)/math.max(0.001,dx*dx+dz*dz),0,1)
local x,z=q.X-R3.X-t*dx,q.Z-R3.Z-t*dz
L7=x*x+z*z<=C5*C5 and (math.abs(T0.Y)<=5.5 or (H2 and T0.Y<0))
end
local L4=v0.X*T0.X+v0.Z*T0.Z<=0
if X0 and H2 and (B5 or L7 or d<=C5 or (L4 and d<=C5+3)) then
B5=B5 or b0
if b0-B5>2 then return false end
h:Move(Vector3.zero,false)
R3=d0
Y2.PreSimulation:Wait()
continue
end
if X0 and (B5 or (L7 and L4)) then
if math.abs(T0.Y)<=5.5 and d<=C5+(H7 and 1.5 or 2) then return true end
B5=nil
end
if (not X0 and L7) or I7(q,C5) then
if K7 and not H2 and not X0 then
h:MoveTo(s1[i+1].Position)
Hb(b0)
end
break
end
if H2 then
A2,s9=0,0
elseif d<C0-0.45 then
C0,j1,A5=d,b0,0
elseif b0-j1>1.45 then
return false
elseif (A5==0 and b0-j1>0.32) or (A5==1 and b0-j1>0.88) then
A2,s9=(H7 or A5==0) and 0 or o1*0.6,b0+0.25
o1=-o1
A5+=1
K7=A5==1
end
if b0>=s9 then A2=0 end
local x,z=T0.X,T0.Z
if d<0.5 then
local Lb=s1[i+1] and s1[i+1].Position or F0
x,z=Lb.X-d0.X,Lb.Z-d0.Z
if x*x+z*z<0.25 then x,z=r.CFrame.LookVector.X,r.CFrame.LookVector.Z end
end
local D5=math.max(0.001,math.sqrt((x*x+z*z)*(1+A2*A2)))
local M4=Vector3.new((x-z*A2)/D5,0,(z+x*A2)/D5)
h:MoveTo((H7 or X0 or H2) and A2==0 and d>=0.5 and q or d0+M4*math.clamp(d,8,20))
if K7 and not H2 then
Hb(b0)
K7=false
end
R3=d0
Y2.PreSimulation:Wait()
end
end
if I7(F0,z6) then h:MoveTo(F0);return true end
return false
end
local ok,t3=pcall(t1)
if (not ok or not t3) and r.Parent and h.Health>0 and G2==x1 and m0.Character==r.Parent then h:Move(Vector3.zero,false) end
if J4 then J4:Disconnect() end
if not ok then warn("BeeField travel",t3) end
return ok and t3
end
if Q3() then return false end
if I7(F0,z6) and h.FloorMaterial~=Enum.Material.Air then return true end
if not q9 then
for E5=1,3 do
if Q3() then return false end
local S0
local ok,s1=pcall(function()
S0=game:GetService("PathfindingService"):CreatePath({
AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=E5==1 and 8 or 5
})
S0:ComputeAsync(r.Position,F0)
if S0.Status==Enum.PathStatus.Success then return S0:GetWaypoints() end
end)
local Mb=false
if ok and s1 and #s1>0 and not Q3() then
if (s1[#s1].Position-F0).Magnitude>z6 then table.insert(s1,{Position=F0}) end
Mb=Gb(s1,S0)
end
if S0 then S0:Destroy() end
if Mb then return true end
if Q3() then return false end
if not ok or not s1 or #s1==0 then break end
end
end
if Q3() then return false end
return Gb({{Position=F0}},nil)
end
local function u9(h,r,F0,k0)
return H1(h,r,F0,k0,4,false)
end
function a0.climbStump(h,r,k0)
local function I1(q,Y3,v9)
if k0() then return false end
n0(x0,"Stump Field • "..Y3)
return H1(h,r,q,k0,2.4,not v9,true)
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
if not I1(WP.chan_cau_thang_10,"Chân dốc",true) then
if k0() or B6(r.Position)==0 then return false end
end
p=r.Position
end
if B6(p)==1 then
if not I1(WP.giua_cau_thang_10,"Dốc 1") then return false end
p=r.Position
if p.Y<39 or p.Z<49 then return false end
end
if p.Z>=48 or (B6(p)==2 and p.X<218 and p.Z>42) then
if not I1(WP.giua_cau_thang_10_2,"Qua chiếu nghỉ") then return false end
p=r.Position
end
if B6(p)~=2 then return false end
if not I1(Vector3.new(230.4,68,-40),"Dốc 2") then return false end
return r.Position.Y>=63
end
for E5=1,2 do
if k0() then return false end
if C6() then return true end
if k0() then return false end
task.wait(0.2)
end
return false
end
function a0.route35(h,r,c0,F0,R2)
local M7=c0=="Pepper Patch"
local D6=Vector3.new(-365.53,97.8,485.64)
if not M7 and c0~="Coconut Field" then return false end
local G2=x1
local function k0()
return x1~=G2 or R2() or not a0.scriptEnabled or not r.Parent
or m0.Character~=r.Parent or h.Health<=0
end
local function I1(x,y,z,o0)
if k0() then return false end
n0(x0,c0.." • "..o0)
return H1(h,r,Vector3.new(x,y,z),k0,3,false,true)
end
local p=r.Position
if a0.middleRoot~=r or a0.middleTrip~=x1 or p.Y<76 then a0.middleRoot=nil end
if M7 and (p-Vector3.new(-359,81.5,456)).Magnitude<=6 and h.FloorMaterial~=Enum.Material.Air then
a0.middleRoot,a0.middleTrip=r,x1
end
local function Re()
local w9={
Vector3.new(-296,18.4,322),
Vector3.new(-315,33,342),
Vector3.new(-337,45.7,352),
Vector3.new(-337,50,375)
}
local function Nb(q)
local v=r.Position-q
return h.FloorMaterial~=Enum.Material.Air and math.abs(v.Y)<=3 and v.X*v.X+v.Z*v.Z<=36
end
local b1=1
if h.FloorMaterial==Enum.Material.Air then return false end
local d0=r.Position
if d0.Y>=43 and d0.Z>=343 and d0.Z<=374 and d0.X< -325 and d0.X> -396 then b1=4
elseif d0.Y>=30 and d0.Z>=336 and d0.Z<=366 and d0.X< -306 and d0.X> -357 then b1=3
elseif d0.Y>=15 and d0.Z>=294 and d0.Z<=336 and d0.X< -270 and d0.X> -319 then b1=2 end
for i=b1,#w9 do
local q=w9[i]
if k0() then return false end
n0(x0,c0.." • Bậc đá "..i.."/4")
if not Nb(q) then
if i==1 and (r.Position-q).Magnitude>32 then
local N7=Vector3.new(-272,5,318)
if not I1(N7.X,N7.Y,N7.Z,"Chân đá") and (k0() or (r.Position-N7).Magnitude>9) then return false end
n0(x0,c0.." • Bậc đá 1/4")
end
local W0,h4=os.clock(),-math.huge
local C0,Ob=math.huge,W0
while not Nb(q) do
if k0() then return false end
local b0=os.clock()
if b0-W0>5 or (i>1 and r.Position.Y<w9[i-1].Y-6) then
h:Move(Vector3.zero,false)
return false
end
local T0=q-r.Position
local U1=math.sqrt(T0.X^2+T0.Z^2)
h:MoveTo(q)
if U1<C0-0.5 then C0,Ob=U1,b0 end
local Pb=b0-Ob>=0.35
local d3=U1<22 or (i==1 and U1<=28)
if T0.Y>3 and (d3 or (Pb and U1<=34))
and h.FloorMaterial~=Enum.Material.Air and b0-h4>0.32 then
h4=b0
h.Jump=true
if Pb then
n0(x0,c0.." • Nhảy bậc "..i.."/4")
if h.ChangeState then h:ChangeState(Enum.HumanoidStateType.Jumping) end
h:MoveTo(q)
end
end
Y2.PreSimulation:Wait()
end
end
end
return true
end
if p.Y<47 and p.Z<420 then
if not Re() or k0() then return false end
p=r.Position
end
local function Se()
if not I1(-328,50,398,"Đến khe đá") or k0() then return false end
n0(x0,c0.." • Nhảy khe đá")
local Qb=Vector3.new(-339,81.5,455)
local Rb=Vector3.new(0,0,1)
local j0="BeeFieldGap_"..tostring(r)..tostring(os.clock())
local function Sb()
if not k0() then h:Move(Rb,false) end
end
local Te=pcall(function()
Y2:BindToRenderStep(j0,Enum.RenderPriority.Input.Value+1,Sb)
end)
local ok,j2=pcall(function()
local W0=os.clock()
local h4=W0-1
local F5,j1,Tb=r.Position.Y,W0,r.Position.Z
while not k0() do
local b0,d0=os.clock(),r.Position
local x2=h.FloorMaterial~=Enum.Material.Air
if x2 and d0.Z>=445 and d0.Y>=77 and d0.X< -318 and d0.X> -373 then return true end
if d0.Y>F5+1 then F5,j1=d0.Y,b0 end
if d0.Z>Tb+0.8 then Tb,j1=d0.Z,b0 end
if b0-W0>9 or b0-j1>3.2 or d0.Y<40 or d0.Z>465 then break end
local x=-326.7-math.clamp((d0.Y-50)/27,0,1)*0.9
if d0.Y>=80 or d0.Z>420 then x=-323 end
local dx=math.clamp((x-d0.X)*0.5,-0.85,0.85)
if d0.Z>=425 then
dx=math.clamp((Qb.X-d0.X)/math.max(5,Qb.Z-d0.Z),-0.85,0.85)
elseif b0-j1>0.45 then
dx=math.clamp(dx+0.35*math.sin((b0-j1)*7),-0.95,0.95)
end
Rb=Vector3.new(dx,0,1).Unit
Sb()
if x2 and d0.Z>=403 and d0.Z<432 and b0-h4>=0.23 then
h4=b0
h.Jump=true
end
Y2.PreSimulation:Wait()
end
return false
end)
if Te then Y2:UnbindFromRenderStep(j0) end
if not ok then warn("BeeField gap",j2) end
if not k0() then h:Move(Vector3.zero,false) end
return ok and j2
end
local E6=false
if p.Y<64 and p.Z<420 and not (p.X< -390 and p.Z>=390) and (os.clock()>=(a0.gapRetry or 0)) then
E6=Se()
if k0() then return false end
p=r.Position
if not E6 then a0.gapRetry=os.clock()+20 end
end
if E6 and M7 then a0.middleRoot,a0.middleTrip=r,x1 end
local Ub=p.X>=-448 and p.X<=-418 and p.Z>=411 and p.Z<424 and p.Y>=57 and p.Y<=63
if not E6 and not Ub and (p.Y<64 or p.Z<385) then
if not I1(-368,50,385,"Cổng 35") then return false end
if not I1(-399,50,406,"Qua cổng") then return false end
end
p=r.Position
if p.Y<66 or p.Z<423 then
if not Ub then
if not I1(-423,50,405,"Chân bậc phải") then return false end
end
local function Vb(x,y,z,o0)
n0(x0,c0.." • "..o0)
local q0=Vector3.new(x,y,z)
local W0,h4=os.clock(),-math.huge
while not k0() do
local b0=os.clock()
local T0=q0-r.Position
local S3=h.FloorMaterial~=Enum.Material.Air
if S3 and math.abs(T0.Y)<3 and T0.X^2+T0.Z^2<=12 then return true end
if b0-W0>4 then h:Move(Vector3.zero,false);return false end
h:MoveTo(q0)
if S3 and T0.Y>3 and b0-h4>=0.3 then
h4=b0
h.Jump=true
end
Y2.PreSimulation:Wait()
end
return false
end
if not Vb(-427,59.6,419,"Bậc phải") then return false end
if not Vb(-425,71.5,435,"Bậc đầu") then return false end
if not I1(-390,71.5,445,"Qua bậc đầu") then return false end
end
p=r.Position
if M7 then
if not a0.middleRoot and p.Y<92 then
if p.X> -318 and not I1(-315,71.5,512,"Mép Coconut") then return false end
if not I1(-383,71.5,455,"Chân bậc") then return false end
if not I1(-359,81.5,456,"Bậc giữa") then return false end
a0.middleRoot,a0.middleTrip=r,x1
end
if a0.middleRoot==r then
if (r.Position-D6).Magnitude>6 or h.FloorMaterial==Enum.Material.Air then
if not I1(D6.X,D6.Y,D6.Z,"Spirit Bear") then return false end
end
if k0() or h.FloorMaterial==Enum.Material.Air or (r.Position-D6).Magnitude>6 then return false end
a0.middleRoot=nil
end
if r.Position.Y<105 and not I1(-411,111,535,"Bậc trên") then return false end
if r.Position.Y<119 and not I1(-452,123.5,535,"Vào Pepper") then return false end
elseif p.X< -318 and not E6 then
if p.Y>90 and not I1(-385,97.5,483,"Spirit Bear") then return false end
if not I1(-381,71.5,453,"Xuống Coconut") then return false end
if not I1(-332,81.5,452,"Mép bậc") then return false end
end
if k0() then return false end
n0(x0,"→ "..c0)
return H1(h,r,F0,k0,4,false)
end
local function x9(h,r,s1,F0,o0,R2,Ue)
local G2=x1
local function k0()
return G2~=x1 or (not a0.autoFarm and not a0.usingStation) or not a0.scriptEnabled or not r.Parent
or m0.Character~=r.Parent or h.Health<=0 or (R2 and R2())
end
n0(x0,o0)
if Ue and r.Position.X<250 and (r.Position.Y<63 or (r.Position.X>=212 and r.Position.Z>=-34 and r.Position.Z<0 and r.Position.Y<68)) then
if not a0.climbStump(h,r,k0) then
if not k0() then task.wait(0.45) end
return false
end
s1={WP.cong_10}
end
if H1(h,r,F0,k0,4,false) then return true end
if k0() then return false end
n0(x0,o0.." • Đổi tuyến")
local Ve=r.Position
for i,p in ipairs(s1 or {}) do
if k0() then return false end
if (r.Position-F0).Magnitude<6 then return true end
if (r.Position-p).Magnitude<=Ab then continue end
if not H1(h,r,p,k0,4,true,false,s1[i+1] or F0,s1[i-1] or Ve) and not H1(h,r,p,k0,4,false) then break end
end
if k0() then return false end
local O7=H1(h,r,F0,k0,4,false)
if not O7 and not k0() then task.wait(0.4) end
return O7
end
function a0.field()
if a0.autoQuest then return a0.questField or N1[1] end
local b=a0.boost
if b and g0.followBoost and b.base==N1[1] and b.untilTime>os.clock() then return b.name end
return N1[1]
end
function a0.bagTrip(i0,K0,f0)
local y2=not f0
local Q3=false
local function P7()
if Q3 then return true end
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
local Wb=d6.Value
if Wb>0 and y4.Value<Wb then
Q3=true
d2=false
K0:MoveTo(p)
return true
end
return false
end
local function i4(k0)
local W0=os.clock()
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
if b0-W0>=2 then break end
task.wait(0.05)
end
return true
end
return P7,i4,function() y2=true end
end
local function Xb()
local c0=a0.field()
return c0,Z0[c0]
end
local function G5()
z2:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
task.wait(0.1)
z2:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end
local function We(J1, y9)
J1    = J1    or 3
y9 = y9 or 0.3
for i = 1, J1 do
G5()
task.wait(y9)
end
end
local function Yb(K0, s0)
local F2 = m0:FindFirstChild("SpawnPos")
if not F2 then return end
if (F2.Value.Position - x6).Magnitude > 0.1 then return end
local Xe = workspace:WaitForChild("HivePlatforms")
for _, j4 in ipairs(Xe:GetChildren()) do
if not a0.autoFarm then return end
local N4 = j4:FindFirstChild("PlayerRef")
if N4 and N4.Value == m0.Name then
local F6 = j4:FindFirstChild("Platform")
if F6 then u9(K0, s0, F6.Position, nil) end
return
end
if N4 and N4.Value ~= nil and N4.Value ~= "" then continue end
local F6 = j4:FindFirstChild("Platform")
if not F6 then continue end
if not u9(K0, s0, F6.Position, nil) then continue end
task.wait(0.5)
if not a0.autoFarm then return end
We(1, 0.3)
if (F2.Value.Position - x6).Magnitude > 0.1 then
print("✅ Claimed:", j4.Name); return
end
if N4 and N4.Value == m0.Name then
print("✅ Claimed (ref):", j4.Name); return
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
local function Zb(L0)
local k4 = L0:FindFirstChild("Owner") or L0:FindFirstChild("Player")
if k4 then
if k4:IsA("ObjectValue") then return k4.Value == m0 end
if k4:IsA("StringValue") then return k4.Value == m0.Name end
if k4:IsA("IntValue") or k4:IsA("NumberValue") then return k4.Value == m0.UserId end
end
local A9 = L0:GetAttribute("Owner") or L0:GetAttribute("UserId")
if A9 ~= nil then
return A9 == m0.Name or A9 == m0.UserId
end
return nil
end
local function Ze(g1, I0)
local O4 = workspace:FindFirstChild("Gadgets")
if not O4 then return false end
local G6 = D4[I0]
if G6 then
for i = #G6, 1, -1 do
local Q7 = G6[i]
if not Q7 or not Q7.Parent or Q7.Parent ~= O4 then
table.remove(G6, i)
else
local d0 = z9(Q7)
if d0 and Z1(d0, g1) then
return true
end
end
end
if #G6 == 0 then D4[I0] = nil end
end
for _, s in ipairs(O4:GetChildren()) do
if Zb(s) == true then
local d0 = z9(s)
if d0 and Z1(d0, g1) then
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
local function af(K0, s0, g1, I0)
if not D7 then return end
if Ze(g1, I0) then
E4[I0] = 0
u5[I0]  = nil
return
end
if (E4[I0] or 0) >= re then return end
local ac = u5[I0]
if ac and os.clock() < ac then return end
local O4 = workspace:FindFirstChild("Gadgets")
if not O4 then return end
local I2 = g1.pos
if (s0.Position - I2).Magnitude > 8 then
local O7 = u9(K0, s0, I2, function()
return not a0.autoFarm or not D7 or a0.field()~=I0 or d2 or K0.Health <= 0
end)
if not O7 then return end
end
local T3 = {}
for _, L0 in ipairs(O4:GetChildren()) do
T3[L0] = true
end
z2:SendKeyEvent(true, Enum.KeyCode.One, false, game)
task.wait(0.1)
z2:SendKeyEvent(false, Enum.KeyCode.One, false, game)
local R7 = {}
local F3 = os.clock() + 1.0
while os.clock() < F3 do
task.wait(0.1)
if not s0 or not s0.Parent or not a0.autoFarm then break end
if a0.avoidDuringMove and a0.avoidDuringMove(K0,s0) then break end
for _, L0 in ipairs(O4:GetChildren()) do
if not T3[L0] and Zb(L0) ~= false then
local d0 = z9(L0)
if d0 and Z1(d0, g1) and (d0 - s0.Position).Magnitude <= 18 then
table.insert(R7, L0)
end
end
end
if #R7 > 0 then break end
end
if #R7 > 0 then
D4[I0]      = R7
E4[I0] = 0
u5[I0]  = nil
else
E4[I0] = (E4[I0] or 0) + 1
u5[I0]  = os.clock() + se
end
end
local H5      = {}
local S7 = true
local bc = nil
for _,t in ipairs(a4) do if not m1.extra[t.id] then t7[t.id]=t.name end end
local I5 = S8
local l4={}
do
local J2=setmetatable({},{__mode="k"})
local bf={10,45,math.huge}
local function A4(t)
local a=J2[t]
if a then
local p=t.Position
if math.abs(p.X-a.p.X)>1.5 or math.abs(p.Z-a.p.Z)>1.5 or math.abs(p.Y-a.p.Y)>3 or m9(t)~=a.id then
J2[t]=nil
return nil
end
end
return a
end
function l4.allowed(t,b0)
if not t or t.Parent~=I5 or t.Name~="C" or not t:IsA("BasePart") then return false end
local a=A4(t)
if a and b0<a.untilTime then return false end
local B9=t:FindFirstChild("FrontDecal") or t:FindFirstChild("BackDecal")
if B9 and B9:IsA("Decal") then
if B9.Transparency>=0.99 then
local f4=t:FindFirstChild("BackDecal")
if not f4 or not f4:IsA("Decal") or f4.Transparency>=0.99 then return false end
end
elseif t.Transparency>=0.99 then return false end
return true
end
function l4.mark(t,m4)
if t.Parent~=I5 then return end
local a=A4(t) or {id=m9(t),p=t.Position,tries=0}
a.tries+=1
a.untilTime=m4 and math.huge or os.clock()+bf[math.min(a.tries,3)]
J2[t]=a
end
function l4.remove(t) J2[t]=nil end
end
local function cf()
table.clear(H5)
local I0 = a0.field()
if not I0 then return end
local g1 = Z0[I0]
if not g1 then return end
for _, P0 in ipairs(I5:GetChildren()) do
if P0.Name == "C" and P0:IsA("BasePart") and Z1(P0.Position, g1) then
H5[P0] = true
end
end
S7 = false
end
a0.connect(I5.ChildAdded,function(P0)
if P0.Name ~= "C" or not P0:IsA("BasePart") then return end
local I0 = a0.field()
if not I0 then return end
local g1 = Z0[I0]
if g1 and Z1(P0.Position, g1) then
H5[P0] = true
end
end)
a0.connect(I5.ChildRemoved,function(P0)
H5[P0] = nil
a0.decals[P0]=nil
l4.remove(P0)
end)
local y0={}
Y3="Misc"
local function df()
local P4,k1,Q4={}, {}, {}
local J5={}
local C9=Ya
local R0,j1,C0,cc,n4,H6,f1,dc=nil,0,math.huge,0,nil,{},0,0
local T7=0
local function D1(p) return Vector3.new(p.X,0,p.Z) end
local function u1(a,b)
local dx,dz=a.X-b.X,a.Z-b.Z
return math.sqrt(dx*dx+dz*dz)
end
local K5,o4,U3={},{},{}
local I6=setmetatable({},{__mode="k"})
local f3=setmetatable({},{__mode="k"})
local N0,g3
local function U7(p,b0,l1)
for _,b in ipairs(o4) do
if l1 and b.plant==l1 then return b end
end
local b={p=p,t=b0,plant=l1,seen=setmetatable({},{__mode="k"}),total=0}
table.insert(o4,b)
return b
end
local function ef(x,p,b0)
if f3[x] then return f3[x] end
local k2,V1=nil,math.huge
for l1,I2 in pairs(U3) do
local d=u1(p,I2)
if d<12 and d<V1 and math.abs(I2.Y-p.Y)<40 then
k2,V1=l1,d
end
end
if k2 then f3[x]=U7(U3[k2],b0,k2);return f3[x] end
for _,b in ipairs(o4) do
local d=u1(p,b.p)
if math.abs((K5[x] or b0)-b.t)<1.4 and d<V1 and d<(b.plant and 40 or 22) then
k2,V1=b,d
end
end
f3[x]=k2 or U7(p,b0,nil)
return f3[x]
end
local R4=setmetatable({},{__mode="k"})
local ec=0
local function ff(b0)
for x,L3 in pairs(R4) do
local K4=L3.origin
if not x.Parent then
R4[x]=nil
elseif not x:IsDescendantOf(L3.plant) or u1(x.Position,K4)>3.5
or x.Position.Y-K4.Y>3.5 then
P4[x]="petal"
K5[x]=b0
R4[x]=nil
f3[x]=U7(L3.center,b0,L3.plant)
end
end
end
local function gf(b0)
if b0<ec then return end
ec=b0+0.10
ff(b0)
for i=#o4,1,-1 do
if b0-o4[i].t>12 then table.remove(o4,i) end
end
local fc=workspace:FindFirstChild("Happenings")
local b2=fc and fc:FindFirstChild("PoppablePlants")
if not b2 then return end
for _,l1 in ipairs(b2:GetChildren()) do
if l1.Name=="Bloom" then
local I2=l1:FindFirstChild("Pistil") or l1:FindFirstChild("Stem")
if I2 and I2:IsA("BasePart") then
U3[l1]=I2.Position
for _,A0 in ipairs(l1:GetDescendants()) do
if A0.Name=="Petal" and A0:IsA("BasePart") and not R4[A0] and not P4[A0] then
R4[A0]={origin=A0.Position,center=I2.Position,plant=l1}
end
end
end
end
end
for l1,p in pairs(U3) do
if l1.Parent~=b2 or not (l1:FindFirstChild("Pistil") or l1:FindFirstChild("Stem")) then
U7(p,b0,l1)
U3[l1]=nil;k1[l1]=nil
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
local V7=setmetatable({},{__mode="k"})
local gc={}
local jf={"Owner","Player","UserId","OwnerUserId","PlayerUserId","OwnerId","PlayerName","OwnerName"}
local function hc(x)
local c=x.Color
if math.max(c.R,c.G,c.B)-math.min(c.R,c.G,c.B)<=0.10 then return false end
local u0=x
local S4=false
for _=1,4 do
if not u0 or u0==C9 or u0==workspace or u0.Name=="Crosshairs" then break end
for _,j0 in ipairs(jf) do
local E0=u0:GetAttribute(j0)
local T4=u0:FindFirstChild(j0)
if T4 and T4:IsA("ValueBase") then
local v=T4.Value
if v==nil or not (v==m0 or v==m0.Character or v==m0.Name or tonumber(v)==m0.UserId) then return false end
S4=true
end
if E0~=nil then
if E0~=m0.Name and tonumber(E0)~=m0.UserId then return false end
S4=true
end
end
if S4 then return true end
u0=u0.Parent
end
return true
end
local function ic(x)
if V7[x] then return end
local b0=os.clock()
local f0=k5(x) or "_"
local b2=gc[f0]
local y1=tonumber(x:GetAttribute("CrosshairIndex") or x:GetAttribute("TargetIndex"))
if y1~=1 and y1~=2 and y1~=3 then y1=nil end
if not b2 or b0-b2.time>1.5 or b2.n>=3 or (y1 and b2.used[y1]) then
b2={time=b0,n=0,used={}}
gc[f0]=b2
end
if not y1 then
y1=1
while b2.used[y1] do y1+=1 end
end
b2.used[y1]=true
b2.n+=1
V7[x]={index=y1,group=b2}
end
local function J6(x)
local k=hf(x)
if k=="effect" then J5[x]=true
elseif k then
if k=="precise" and hc(x) then ic(x) end
P4[x]=k;K5[x]=os.clock()
end
end
local function W7(x)
I6[x]=nil;f3[x]=nil;J5[x]=nil;P4[x]=nil;k1[x]=nil;H6[x]=nil;K5[x]=nil;V7[x]=nil
end
local L5={}
local B7={Bubbles=true,Crosshairs=true,Petals=true,Warnings=true,Particles=true,Happenings=true}
local function X7(i0)
local M5=L5[i0]
if not M5 then return end
M5[1]:Disconnect()
M5[2]:Disconnect()
L5[i0]=nil
end
local function jc(i0)
if not B7[i0.Name] then
if i0:IsA("BasePart") then J6(i0) end
return
end
if L5[i0] or i0.Parent~=workspace then return end
if i0.Name=="Particles" then C9=i0 end
local K6=i0.Name=="Happenings"
local function kc(x)
if not x:IsA("BasePart") then return end
if K6 then
local p=x.Parent
while p and p~=i0 do
if p.Name=="Bloom" then return end
p=p.Parent
end
end
J6(x)
end
L5[i0]={i0.DescendantAdded:Connect(kc),i0.DescendantRemoving:Connect(W7)}
for _,x in ipairs(i0:GetDescendants()) do kc(x) end
end
a0.connect(workspace.ChildAdded,jc)
a0.connect(workspace.ChildRemoved,function(i0)
if L5[i0] then
X7(i0)
for _,kf in ipairs({P4,J5,k1,U3,R4}) do
for x in pairs(kf) do
if not x:IsDescendantOf(workspace) then
W7(x);U3[x]=nil;R4[x]=nil
end
end
end
end
W7(i0)
end)
for _,x in ipairs(workspace:GetChildren()) do jc(x) end
F1.Destroying:Connect(function()
for i0 in pairs(L5) do X7(i0) end
table.clear(P4);table.clear(J5);table.clear(k1);table.clear(K5);table.clear(U3);table.clear(o4)
end)
local function lc(p,r)
table.insert(Q4,{p=D1(p),r=r})
end
local function lf(d0,b0)
if b0<T7 then return end
T7=b0+0.075
table.clear(Q4)
if g0.mobs then
for _,m in ipairs(x4:GetChildren()) do
local A0=m:IsA("BasePart") and m or G7(m)
local h=m:FindFirstChildOfClass("Humanoid")
if A0 and (not h or h.Health>0) and math.abs(A0.Position.Y-d0.Y)<20 and u1(A0.Position,d0)<170 then
lc(A0.Position,g0.gap+1.5)
end
end
end
if g0.red then
for x in pairs(J5) do
if not x.Parent then J5[x]=nil; continue end
if x.Transparency>=0.99 or math.abs(x.Position.Y-d0.Y)>=9 then continue end
local c,s=x.Color,x.Size
local u3=math.max(s.X,s.Z)
if u3<3 or c.R<=0.55 or c.G>=c.R*0.56 or c.B>=c.R*0.56 then continue end
local U4=math.abs(x.CFrame.RightVector.Y)*s.X+math.abs(x.CFrame.UpVector.Y)*s.Y+math.abs(x.CFrame.LookVector.Y)*s.Z
if U4<=3 then
lc(x.Position,u3/2+2.5)
end
end
end
end
local function L6(p)
local v=math.huge
for _,h in ipairs(Q4) do v=math.min(v,u1(p,h.p)-h.r) end
return v
end
local function p4(a,b)
if #Q4==0 then return true end
local v=D1(b-a)
local d=math.max(v:Dot(v),0.001)
for _,h in ipairs(Q4) do
local t=math.clamp(D1(h.p-a):Dot(v)/d,0,1)
if u1(a+v*t,h.p)<h.r then return false end
end
return true
end
local function r3(p,f)
if not f then return true end
return math.abs(p.Y-f.pos.Y)<16 and Z1(p,f)
end
local function go(h,p,b0)
if not n4 or u1(n4,p)>0.8 or b0-cc>0.32 then
h:MoveTo(p); cc=b0; n4=p
end
end
function y0.escape(h,i0,f)
local b0,d0=os.clock(),i0.Position
lf(d0,b0)
if L6(d0)>=0 then return false end
local p1,V1=d0,L6(d0)
for _,r in ipairs({6,12,20,30,42}) do
for i=0,15 do
local a=i*math.pi/8
local p=d0+Vector3.new(math.cos(a)*r,0,math.sin(a)*r)
if r3(p,f) then
local m=math.min(4,L6(p))-r*0.06
if m>V1 and L6(d0:Lerp(p,0.5))>=L6(d0)-0.1 then p1,V1=p,m end
end
end
if V1>1 then break end
end
R0=nil; go(h,p1,b0)
n0(x0,"Né nguy hiểm")
n0(ui.live,"Đang né  ·  "..#Q4.." vùng")
return true
end
local c1,D9
local function mc()
c1=nil
N0=nil;g3=nil;R0=nil;n4=nil;T7=0
table.clear(k1);table.clear(H6);f1=0
end
y0.reset=mc
a0.avoidDuringMove=function(h,r)
if not g0.mobs and not g0.red then return false end
local _,f0=k5(r)
return y0.escape(h,r,f0)
end
function y0.tokenTurn()
if g3 then g3=nil end
end
function y0.safe(d0,p)
return not (g0.mobs or g0.red) or p4(d0,p)
end
local q4={precise="Precise Bee",petal="Petal",bubble="Bubble"}
local function mf(x,p,d0,S3,b0)
local a=I6[x]
if not a then
a={p=p,t=b0,v=Vector3.new(0,0,0)}
I6[x]=a
end
if a.done then return end
local dt=b0-a.t
if dt>=0.015 then
local v=(p-a.p)*(1/dt)
if dt<0.35 and v.Magnitude<250 then a.v=v else a.v=Vector3.new(0,0,0) end
a.p,a.t=p,b0
end
local U4=p.Y-S3
if a.landing and a.player and b0-a.sampleTime<0.45 then
local K2=D1(d0-a.player)
local u2=D1(a.landing-a.player)
local E9=K2:Dot(K2)
if E9>0.0001 and E9<400 then
local u=math.clamp(u2:Dot(K2)/E9,0,1)
if (u2-K2*u).Magnitude<=2.2 then
a.done=true
return
end
end
end
local nf=math.clamp(U4/math.max(12,-a.v.Y),0,0.42)
local M6=D1(a.v)*nf
if M6.Magnitude>9 then M6=M6*(9/M6.Magnitude) end
return Vector3.new(p.X,d0.Y,p.Z)+M6,a.v.Y
end
local nc
local function of(f)
local N5=a0.autoFarm and a0.autoQuest and not a0.talking and a0.questPetals
if N5 and a0.questField==N5.field and f==Z0[N5.field] then
return true,N5.mode,N5.colors,N5.key
end
return g0.petal,g0.petalMode,g0.petalColors,nil
end
function y0.step(h,r,f,pf)
local N6,P1,v3,K6=of(f)
if K6~=nc then
N0=nil;g3=nil;T7=0;nc=K6
end
y0.preferred=nil
if not (g0.mobs or g0.red or N6 or g0.precise or g0.bubble) then
if R0 or N0 then mc() end
return false
end
local d0,b0=r.Position,os.clock()
local F9=D9 or b0
local A6=c1 and b0-D9<0.25 and u1(d0,c1)<20 and c1 or d0
c1,D9=d0,b0
local K2=D1(d0-A6)
local function qf(p,x)
local W0=math.clamp(((K5[x] or F9)-F9)/math.max(0.001,b0-F9),0,1)
local t=math.clamp(D1(p-A6):Dot(K2)/math.max(0.001,K2:Dot(K2)),W0,1)
return u1(A6+K2*t,p)<1.75
end
local function L4(q,V4,oc)
local G3=math.clamp((h.WalkSpeed or 16)*0.18,6,14)
for _=1,4 do
local K1=q+V4*G3
if r3(K1,f) and p4(d0,K1) and (not oc or oc(d0,K1)) then return K1 end
G3*=0.5
end
return q
end
if N6 then gf(b0) else N0=nil;g3=nil end
if (g0.mobs or g0.red) and y0.escape(h,r,f) then return true end
if not (g0.mobs or g0.red) then table.clear(Q4) end
if not g0.precise and not N6 and not g0.bubble then return false end
if f1>0 and b0-dc>5 then table.clear(H6);f1=0 end
if g3 and b0-g3>1.2 then g3=nil end
local O6,p1,z1,O5=math.huge
local l2,q0=0,nil
local P6,Q6=nil,math.huge
local Y7,Z7=nil,math.huge
local G9=false
local R6={}
for x,k in pairs(P4) do
if not x.Parent then W7(x);continue end
if k=="petal" then
if not N6 or g3 or x.Transparency>=0.99 then continue end
local p=x.Position
local S3=f and f.pos.Y or d0.Y-3
if p.Y<S3-5 or p.Y>S3+85 or not r3(Vector3.new(p.X,S3,p.Z),f) then continue end
local C4=P1~=1 and v3[tostring(ui.petalColor(x.Color))]
if P1==3 and not C4 then continue end
local b=ef(x,p,b0)
if N0 and b~=N0 then continue end
if not b.seen[x] then b.seen[x]=true;b.total+=1 end
local q=mf(x,p,d0,S3,b0)
if not q then continue end
if not r3(q,f) then q=Vector3.new(p.X,d0.Y,p.Z) end
local e1=I6[x]
if e1.axis then
local a8=D1(e1.point-d0)
if a8:Dot(e1.axis)<=0 or b0>=e1.deadline then
e1.done=true
continue
end
if e1.refine and b0>e1.started+0.015 then
e1.refine=false
local b8=D1(q-d0)
if b0-e1.started<0.18 and a8.Magnitude>3.5
and b8:Dot(e1.axis)>0.7*b8.Magnitude and p4(d0,q) then
e1.point=q
e1.axis=b8*(1/math.max(0.001,b8.Magnitude))
end
end
q=e1.point
end
if u1(d0,q)<=2.2 then
e1.done=true
continue
end
e1.landing,e1.player,e1.sampleTime=q,d0,b0
if N0==b then l2+=1 end
if (k1[x] or 0)>b0 then continue end
if not p4(d0,q) then continue end
local d=u1(d0,q)
local Y1=P1==2 and C4==true
if (Y1 and not G9) or (Y1==G9 and d<O6) then
O6,p1,z1,O5,G9=d,x,k,b,Y1
local V4=e1.axis or (D1(q-d0)*(1/d))
q0=L4(q,V4)
end
continue
end
if not g0[k] then continue end
local p=x.Position
if not r3(p,f) or math.abs(p.Y-d0.Y)>10 then continue end
if x.Transparency>=0.99 and not x:FindFirstChildOfClass("Decal") and not x:FindFirstChildOfClass("SurfaceGui") then continue end
local d=u1(d0,p)
if k=="precise" then
if not hc(x) then
table.insert(R6,p)
continue
end
ic(x)
if g0.preciseLast and V7[x].index~=3 then
table.insert(R6,p)
continue
end
if H6[x] or (x.Color.G>x.Color.R*1.4 and x.Color.G>x.Color.B*1.4) then continue end
if d>g0.radius and R0~=x and not (f1>0 and f1<3) then continue end
elseif k=="bubble" then
if d>g0.radius then continue end
else continue end
if (k1[x] or 0)>b0 then continue end
if qf(p,x) and math.abs(d0.Y-p.Y)<5 then
if k=="precise" then
H6[x]=true;f1=g0.preciseLast and 3 or f1%3+1;dc=b0
end
k1[x]=k=="bubble" and math.huge or b0+0.45
continue
end
if not p4(d0,p) then continue end
if k=="precise" then
if d<Z7 then Y7,Z7=x,d end
elseif d<Q6 then P6,Q6=x,d end
end
if N0 then
if l2>0 then N0.empty=nil else N0.empty=N0.empty or b0 end
if (N0.empty and b0-N0.empty>=0.38) or b0-N0.t>12 then
N0=nil;g3=b0;p1=nil
end
end
if Y7 then
p1,z1,O5,q0=Y7,"precise",nil,Y7.Position
if #R6>0 then
local function c8(a,b)
local M0=D1(b-a)
for _,p in ipairs(R6) do
local u=math.clamp(D1(p-a):Dot(M0)/math.max(0.001,M0:Dot(M0)),0,1)
if u>0 and u1(a+M0*u,p)<3.2 then return false end
end
return true
end
if not c8(d0,q0) then
local M0=D1(q0-d0)
local A2=Vector3.new(-M0.Z,0,M0.X)*(1/math.max(1,M0.Magnitude))
local H9,pc=nil,math.huge
for _,p in ipairs(R6) do
for _,u2 in ipairs({5,-5,8,-8,12,-12}) do
local q=Vector3.new(p.X,d0.Y,p.Z)+A2*u2
local M2=u1(d0,q)+u1(q,q0)
if M2<pc and r3(q,f) and p4(d0,q) and p4(q,q0)
and c8(d0,q) and c8(q,q0) then H9,pc=q,M2 end
end
end
if H9 then q0=H9 else R0=nil;n4=nil;return false end
else
q0=L4(q0,D1(q0-d0)*(1/math.max(0.001,Z7)),c8)
end
else
q0=L4(q0,D1(q0-d0)*(1/math.max(0.001,Z7)))
end
else
if P6 and (not p1 or Q6<O6) then
p1,z1,O5,q0,O6=P6,"bubble",nil,L4(P6.Position,D1(P6.Position-d0)*(1/math.max(0.001,Q6))),Q6
end
if p1 or N0 then
local r4,n,Y1=y0.bestToken(r,f,pf)
if Y1 and (not p1 or u1(d0,r4.Position)<=O6) then
y0.preferred={r4,n}
R0=nil;n4=nil
return false
end
end
end
if ui.live.Text~="" then ui.live.Text="" end
if not p1 then
R0=nil
if N6 and (K6 or g0.digBloom) and not N0 and not g3 and f then
local l1,qc,k2=nil,nil,math.huge
for d8,I2 in pairs(U3) do
local q=Vector3.new(I2.X,d0.Y,I2.Z)
local d=u1(d0,q)
if not d8.Parent or d>g0.radius or d>=k2 or not r3(q,f) or not p4(d0,q) then continue end
local rc=false
for _,b in ipairs(o4) do if b.plant==d8 then rc=true;break end end
if not rc and (k1[d8] or 0)<=b0 then l1,qc,k2=d8,q,d end
end
if l1 then
if y0.tree~=l1 or k2<y0.treeBest-0.6 then
y0.tree,y0.treeBest,y0.treeAt=l1,k2,b0
elseif b0-y0.treeAt>(k2<=4 and 12 or 2) then
k1[l1]=b0+5;y0.tree=nil;return false
end
n0(x0,"Đào cây Petal")
if k2>4 then go(h,qc,b0)
else a0.digBloomOnce(b0) end
return true
end
end
y0.tree=nil;n4=nil
return false
end
if O5 then N0=O5 end
if O5 then
local e1=I6[p1]
if not e1.axis then
local V4=D1(e1.landing-d0)
e1.axis=V4*(1/math.max(0.001,V4.Magnitude))
e1.point=e1.landing
e1.started=b0
e1.refine=e1.v.Magnitude<0.01
e1.deadline=b0+math.clamp(V4.Magnitude/math.max(8,h.WalkSpeed or 16)+0.65,0.85,4)
end
R0=p1
n0(x0,"Petal • "..math.floor(u1(d0,q0)).." stud")
go(h,q0,b0)
return true
end
local d=u1(d0,p1.Position)
if R0~=p1 or d<C0-0.6 then R0=p1;j1=b0;C0=d
elseif b0-j1>1.15 then k1[p1]=b0+1.2;R0=nil;n4=nil;return false end
n0(x0,q4[z1].." • "..math.floor(d).." stud")
go(h,q0,b0)
return true
end
end
df()
do
local W1={{-1,-1},{0,-1},{1,-1},{1,0},{1,1},{0,1},{-1,1},{-1,0},{0,0}}
local f0,q0,X0,y1,w0,I9=nil,nil,nil,0,0,0
local function U1(a,b)
return math.sqrt((a.X-b.X)^2+(a.Z-b.Z)^2)
end
function y0.stopPatrol()
q0=nil
end
function y0.patrol(h,r,f)
local p,b0=r.Position,os.clock()
if f0~=f then f0,q0,y1=f,nil,0 end
local o1=math.clamp(h.WalkSpeed*0.13,4,12)
if q0 then
if U1(X0,p)>1 then X0,w0=p,b0 end
if U1(p,q0)>o1 and b0-w0<0.65 and y0.safe(p,q0) then
if b0-I9>0.45 then h:MoveTo(q0);I9=b0 end
return
end
q0=nil
end
for _,w6 in ipairs({0.29,0.15}) do
for _=1,#W1 do
y1=y1%#W1+1
local u2=W1[y1]
local q=Vector3.new(f.pos.X+u2[1]*f.sizeX*w6,p.Y,f.pos.Z+u2[2]*f.sizeZ*w6)
if U1(p,q)>o1+1 and Z1(q,f) and y0.safe(p,q) then
q0,X0,w0,I9=q,p,b0,b0
h:MoveTo(q)
return
end
end
end
h:Move(Vector3.zero,false)
end
end
local function e8(s0,g1,rf)
if S7 then cf() end
local b0,d0=os.clock(),s0.Position
local C0,sc,Y1,U1=nil,nil,false,math.huge
for P0 in pairs(H5) do
if not P0.Parent then H5[P0]=nil;continue end
if P0==rf or not l4.allowed(P0,b0) then continue end
local p=P0.Position
local d=(d0.X-p.X)^2+(d0.Z-p.Z)^2
if Y1 and d>=U1 then continue end
local id=m9(P0)
local J9=id~=nil and b6[id]==true
if (Y1 and not J9) or (Y1==J9 and d>=U1) then continue end
if Z1(p,g1) and y0.safe(d0,p) then
C0,sc,Y1,U1=P0,id,J9,d
end
end
if C0 then return C0,t7[sc] or (Y1 and "⭐" or "🍯"),Y1 end
return nil,nil,false
end
y0.bestToken=e8
local function sf()
local K9={}
local function W4(v) return Vector3.new(v.X,0,v.Z) end
local function tf(p,F0,c0)
local L9=F0.Y-p.Y
local M9=W4(F0-p).Magnitude
if M9<45 or M9>1100 then return nil end
if L9<=-32 then return "Glide" end
if c0=="Hive" or L9<24 then return nil end
local tc=workspace:FindFirstChild("Toys")
if not tc then return nil end
local C0,j4,V1=nil,nil,math.huge
for _,n3 in ipairs({"Red Cannon","Blue Cannon","Yellow Cannon"}) do
local m2=tc:FindFirstChild(n3)
local B0=m2 and m2:FindFirstChild("Platform")
if not B0 or not B0:IsA("BasePart") then continue end
local K2=W4(B0.Position-p).Magnitude
local C6=B0.Position.Y-p.Y
if C6>22 or C6< -32 or K2>330 then continue end
local uf=W4(F0-B0.Position).Magnitude
local N9=K2+math.abs(C6)*2+uf*0.18
if (c0=="Mountain Top Field" or c0=="Coconut Field" or c0=="Pepper Patch") and n3=="Red Cannon" then N9-=80 end
if N9<V1 and (K2<M9 or L9>70) then
C0,j4,V1=n3,B0,N9
end
end
return C0,j4
end
local function v9(h,r,B0,k0)
local function O9() return not B0.Parent or k0() end
if not H1(h,r,B0.Position,O9,3,false) or O9() then return false end
h:Move(Vector3.zero)
task.wait(0.15)
return not O9() and W4(B0.Position-r.Position).Magnitude<6 and math.abs(B0.Position.Y-r.Position.Y)<7
end
local function vf(h,r,F0,c0,S6,k0)
local W0=os.clock()
local K4=r.Position
local H2,P5=false,false
local x2
if S6 then G5() else h:Move(W4(F0-K4).Unit,false);h.Jump=true end
while not k0() and os.clock()-W0<32 do
local Q5=os.clock()-W0
local p,v=r.Position,r.AssemblyLinearVelocity
local T0=W4(F0-p)
local T6=h.FloorMaterial==Enum.Material.Air
if T6 and (not S6 or p.Y-K4.Y>7 or v.Y>30) then H2=true end
if not H2 and Q5>(S6 and 2.4 or 0.9) then break end
if H2 and not T6 then
x2=x2 or os.clock()
if os.clock()-x2>0.12 then break end
else x2=nil end
if H2 and T6 then
local U4=p.Y-F0.Y
local uc=W4(v)
local wf=v.Y< -1
local xf=(v.Y+math.sqrt(v.Y*v.Y+2*workspace.Gravity*math.max(0,U4)))/workspace.Gravity
local yf=(T0-uc*xf).Magnitude
local zf=S6 and U4>0 and yf<27 and T0.Magnitude>12
if not P5 and wf and U4>6 and not zf and not v2:GetFocusedTextBox() then
P5=true
z2:SendKeyEvent(true,Enum.KeyCode.Space,false,game,0)
task.wait(0.055)
z2:SendKeyEvent(false,Enum.KeyCode.Space,false,game,0)
n0(x0,"Dù • "..c0)
end
if P5 or not S6 then
local M4=T0-uc*0.14
h:Move(M4.Magnitude>2 and M4.Unit or Vector3.zero,false)
end
end
task.wait(0.03)
end
if h.Parent then h:Move(Vector3.zero,false) end
return H2
end
function a0.airTravel(h,r,F0,c0,R2)
if not g0.air or os.clock()<(K9[c0] or 0) then return end
local function k0()
return not a0.scriptEnabled or not g0.air or (not a0.autoFarm and not a0.usingStation) or not r.Parent
or h.Health<=0 or m0.Character~=r.Parent or R2()
end
if k0() or v2:GetFocusedTextBox() or h.FloorMaterial==Enum.Material.Air then return end
local P1,B0=tf(r.Position,F0,c0)
if not P1 then return end
K9[c0]=os.clock()+25
local ok,vc=pcall(function()
n0(x0,B0 and ("Đến "..P1) or ("Bay về "..c0))
if B0 and not v9(h,r,B0,k0) then return false end
if k0() or v2:GetFocusedTextBox() then return false end
return vf(h,r,F0,c0,B0~=nil,k0)
end)
K9[c0]=os.clock()+15
if not ok then warn("Cannon / Glider",vc) end
if not k0() and (not ok or not vc) then x0.Text="Chuyển sang đường bộ" end
end
end
sf()
local function wc(F0)
local D0=workspace:FindFirstChild("Balloons")
local Y0=D0 and D0:FindFirstChild("HiveBalloons")
if not Y0 then return nil end
local P9,U6=0,false
for _,b in ipairs(Y0:GetChildren()) do
local i0=b:FindFirstChild("BalloonRoot") or b:FindFirstChild("BalloonBody")
if not i0 then U6=true; continue end
local T0=i0.Position-F0
if math.abs(T0.X)>14 or math.abs(T0.Z)>28 then continue end
local o0=b
for _,c0 in ipairs({"BalloonBody","GuiAttach","Gui","Bar","TextLabel"}) do
o0=o0:FindFirstChild(c0)
if not o0 then return nil end
end
local M1=o0.Text:gsub("<.->",""):match("^[^/]+") or ""
local f8=M1:match("[%d%.,]+")
if not f8 then return nil end
local S2=tonumber((f8:gsub("%D","")))
if not S2 then return nil end
P9+=S2
end
if U6 and P9==0 then return nil end
return P9
end
local function Af(X4,O2,S2,b0,w3)
if X4>0 then return false,nil end
if not O2 then return true,nil end
if S2~=0 then return false,nil end
w3=w3 or b0
return b0-w3>=3,w3
end
local function Q9()
local pg=m0:FindFirstChildOfClass("PlayerGui")
local n2=pg and pg:FindFirstChild("ScreenGui")
local L1=n2 and n2:FindFirstChild("ActivateButton")
local r1=L1 and L1:FindFirstChild("TextBox")
if not r1 or not L1.Visible then return nil end
local H0=r1.Text:lower()
if H0:find("stop making honey",1,true) then return "running" end
if H0:find("make honey",1,true) then return "start" end
end
local T2 = false
do
local xc=game:GetService("ReplicatedStorage")
local Y4,g8,J2,R9,S9
local function yc(c0)
local L0=xc:FindFirstChild(c0) or xc:FindFirstChild(c0,true)
if not L0 or not L0:IsA("ModuleScript") then return end
local ok,zc=pcall(require,L0)
if ok and type(zc)=="table" then return zc end
end
local function R5(L0,V6,j0)
if not L0 or type(L0[V6])~="function" then return end
local ok,v
if j0==nil then ok,v=pcall(L0[V6]) else ok,v=pcall(L0[V6],j0) end
if ok and type(v)=="table" then return v end
if j0==nil then ok,v=pcall(L0[V6],L0) else ok,v=pcall(L0[V6],L0,j0) end
if ok and type(v)=="table" then return v end
end
local function Ac()
local E0=workspace:FindFirstChild("OsTime")
local n=E0 and tonumber(E0.Value)
if n and n>1000000000 then return n end
return workspace:GetServerTimeNow()
end
local function Bf()
local b0=os.clock()
if not R9 or b0-R9>15 then
R9=b0
Y4=Y4 or yc("ClientStatCache")
end
if g0.followBoost and not g8 and (not S9 or b0-S9>15) then
S9=b0
g8=yc("BuffTileModule")
end
local h1=R5(Y4,"Get") or (Y4 and Y4.ToyTimes and Y4) or {}
local J1=h1.ToyTimes
if type(J1)~="table" then J1=R5(Y4,"Get","ToyTimes") end
if type(J1)=="table" and J1.ToyTimes then J1=J1.ToyTimes end
if type(J1)=="table" and not J1.CoreStats and not J1.Eggs then J2=J1 else J2=nil end
return h1
end
local function h8(e)
if not e.pad then return end
local i0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
if not i0 or (i0.Position-e.pad.Position).Magnitude>6 then return end
local n2=pg:FindFirstChild("ScreenGui")
local L1=n2 and n2:FindFirstChild("ActivateButton")
local r1=L1 and L1:FindFirstChild("TextBox")
if not r1 or not L1.Visible then return end
local H0=r1.Text:lower():gsub("<[^>]+>","")
local c0=e.name:lower()
if not H0:find(c0,1,true) or H0:find("ticket") or H0:find("cost") or H0:find("buy") then return end
if c0=="field booster" and (H0:find("blue") or H0:find("red")) then return end
local h,m,s=H0:match("(%d+):(%d%d):(%d%d)")
if not h then m,s=H0:match("(%d+):(%d%d)") end
if m and tonumber(s)<60 and (tonumber(m)>0 or tonumber(s)>0 or (tonumber(h) or 0)>0) then return (tonumber(h) or 0)*3600+tonumber(m)*60+tonumber(s) end
local Cf,Df,Ef=H0:match("(%d+)%s*h"),H0:match("(%d+)%s*m"),H0:match("(%d+)%s*s")
local x3=(tonumber(Cf) or 0)*3600+(tonumber(Df) or 0)*60+(tonumber(Ef) or 0)
if x3>0 then return x3 end
if H0:find("%d") or H0:find("wait") or H0:find("cooldown") or H0:find("require") then return end
if H0:find("use "..c0,1,true) or H0:find("use the "..c0,1,true) then return 0 end
end
local function Ff(v0,b0)
local X1=h8(v0)
if X1 and X1<=3600 then
v0.wealthUntil=b0+X1
elseif not v0.wealthUntil then
v0.wealthUntil=b0+math.max(0,3600-time())
end
local w0=J2 and J2[v0.name]
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if w0 and w0>1e12 then w0=w0/1000 end
if w0 and w0>b0-3600 and w0<=b0 and w0>(v0.wealthStamp or 0) then
v0.wealthStamp=w0
if not X1 then v0.wealthUntil=math.max(v0.wealthUntil,w0+3600) end
end
return math.clamp(math.ceil(v0.wealthUntil-b0),0,3600)
end
local function a8(v0,m2,b0)
if v0.name=="Wealth Clock" then return Ff(v0,b0) end
if not m2 or m2:FindFirstChild("CostType") or m2:FindFirstChild("CostAmount") then return end
local Bc=m2:FindFirstChild("Cooldown")
local i8=Bc and tonumber(Bc.Value)
if not i8 or i8<=0 then return end
local X1=h8(v0)
if X1 and X1>0 and X1<=i8+1 then v0.observedUntil=b0+X1 end
if v0.observedUntil and v0.observedUntil>b0 then return math.ceil(v0.observedUntil-b0) end
local w0=J2 and J2[v0.name]
if w0==nil then
local Y0=m0:FindFirstChild("ToyTimes")
local v=Y0 and Y0:FindFirstChild(v0.name)
if v then w0=v.Value elseif J2 then return 0
elseif v0.knownUntil and v0.knownUntil>b0 then return math.ceil(v0.knownUntil-b0)
elseif X1==0 then return 0 else return end
end
if type(w0)=="table" then w0=w0.LastUse or w0.Time or w0.LastUsed end
w0=tonumber(w0)
if not w0 then return end
if w0==0 then return 0 end
if w0>1e12 then w0=w0/1000 end
if w0<1000000000 or w0>b0+10 then return end
v0.knownUntil=i8+w0
return math.max(0,math.ceil(v0.knownUntil-b0))
end
local function Cc(n)
if not n then return "Chưa rõ" end
if n<=0 then return "Sẵn sàng" end
return string.format("%02d:%02d:%02d",math.floor(n/3600),math.floor(n/60)%60,n%60)
end
local function j8(t,b0)
if type(t)~="table" then return end
local K1=tonumber(t.EndTime or t.Expiration or t.ExpiresAt or t.TimerEnd)
local W0=tonumber(t.TimerStart or t.StartTime or t.Start)
local x3=tonumber(t.TimerDur or t.Duration or t.Dur)
if not K1 and W0 and x3 then K1=W0+x3 end
if K1 and K1>b0 and K1<b0+86400 then return K1 end
if W0 and x3 and W0>0 and W0<1000000000 and x3>0 and x3<=86400 then
local k8=workspace:FindFirstChild("ServerTime")
local t0=k8 and tonumber(k8.Value)
if t0 and t0>=W0 and t0<W0+x3 then return b0+W0+x3-t0 end
end
end
local function Gf(h1,b0)
local C1={}
for c0 in pairs(Z0) do
local o0=c0.." Boost"
local p0=type(h1.FieldBoosts)=="table" and h1.FieldBoosts[c0]
local l8=h1.ActiveBuffs or h1.Buffs
local K1=j8(p0,b0) or j8(type(l8)=="table" and l8[o0],b0)
if not K1 and g8 then
local U2=R5(g8,"GetBuffTile",o0)
K1=j8(U2,b0) or j8(U2 and U2.Timer,b0)
end
if K1 then C1[c0]=K1 end
end
return C1
end
local y3={}
local function N3()
if not a0.readingStats then
a0.readingStats=true
task.spawn(function()
local ok,p0=pcall(Bf)
if ok then a0.machineStats=p0 else J2=nil end
a0.readingStats=false
end)
end
local h1=a0.machineStats or {}
local b0=Ac()
local Y0=workspace:FindFirstChild("Toys")
local v5=false
for _,v0 in ipairs(ui.stations) do
local m2=Y0 and Y0:FindFirstChild(v0.name)
local B0=m2 and m2:FindFirstChild("Platform")
v0.pad=B0 and B0:IsA("BasePart") and B0 or nil
local cd=m2 and m2:FindFirstChild("Cooldown")
v0.free=m2 and (v0.name=="Wealth Clock" or (cd and (tonumber(cd.Value) or 0)>0)) and not m2:FindFirstChild("CostType") and not m2:FindFirstChild("CostAmount")
v0.left=a8(v0,m2,b0)
v0.sample=os.clock()
v5=v5 or v0.left~=nil
local r0=Cc(v0.left)
if not v0.pad and v0.name~="Wealth Clock" then r0="Thiếu máy"
elseif v0.pad and not v0.free then r0="Bỏ qua"
elseif (v0.left or 0)==0 and (v0.retry or 0)>os.clock() then r0="Thử lại sau"
elseif v0.left==nil then r0=a0.usingStation==v0 and "Đang kiểm tra" or "Cần đến máy" end
n0(v0.clock,r0)
v0.clock.TextColor3=r0=="Sẵn sàng" and Color3.fromRGB(107,232,177) or e0[6]
end
ui.stationCounts()
if g0.followBoost then
local ok,l8=pcall(Gf,h1,b0)
if ok then y3=l8 end
end
if a0.boost and (not g0.followBoost or a0.boost.untilTime<=os.clock() or a0.boost.expires<=b0 or a0.boost.base~=N1[1]) then a0.boost=nil end
if a0.oneShot then ui.stationInfo.Text="Use All • Đã dùng "..a0.oneShot.ok.."/"..a0.oneShot.total.."   "..(a0.usingStation and a0.usingStation.short or "")
elseif a0.boost then
ui.stationInfo.Text="Buff • "..a0.boost.name.."   "..Cc(math.ceil(a0.boost.expires-b0))
elseif a0.note and os.clock()<a0.noteUntil then ui.stationInfo.Text=a0.note
elseif not v5 then ui.stationInfo.Text="Chỉ đọc và dùng máy tại chỗ khi có nút E"
elseif not g0.autoBooster and not g0.autoDispenser then ui.stationInfo.Text="Mở config để chọn máy"
else ui.stationInfo.Text="Auto chỉ dùng máy miễn phí tại chỗ khi có nút E" end
end
local function q1(H0)
a0.note=H0;a0.noteUntil=os.clock()+6
ui.stationInfo.Text=H0
end
local function O2()
local n2=pg:FindFirstChild("ScreenGui")
local L1=n2 and n2:FindFirstChild("ActivateButton")
if L1 and L1.Visible then return true end
if (a0.autoQuest and a0.autoFarm) or a0.oneShot or a0.boost or a0.usingStation then return true end
if not a0.minimized and a0.activeTab=="misc" and os.clock()>=(a0.resumeUI or 0) then return true end
for _,e in ipairs(ui.stations) do if g0[e.key] and g0[e.master] then return true end end
return false
end
task.spawn(function()
while a0.scriptEnabled do
if O2() then
local ok,V2=pcall(N3)
if not ok then
for _,e in ipairs(ui.stations) do e.left=nil;e.clock.Text="Chưa rõ" end
q1("Không đọc được cooldown")
if not a0.stationError then warn(V2);a0.stationError=true end
end
end
task.wait(1)
end
end)
local T9=0
local function Dc(e)
return g0[e.key] and e.free and e.pad and e.pad.Parent and (e.left==nil or e.left==0)
and not v2:GetFocusedTextBox() and h8(e)==0
and os.clock()-(e.sample or 0)<3 and (e.retry or 0)<=os.clock()
end
local function Ec(e)
if not Dc(e) then return false end
if a0.oneShot then return a0.oneShot.pending[e]==true end
return g0[e.master] and not (e.booster and a0.boost and g0.followBoost)
end
local function U9()
local t1=a0.oneShot
if not t1 then return end
a0.oneShot=nil
ui.once.Text="Use All"
q1("Use All • Đã xác nhận "..t1.ok.."/"..t1.total.." máy")
end
ui.once.Activated:Connect(function()
if a0.oneShot then U9();return end
if a0.usingStation then q1("Đang sử dụng máy, hãy đợi hoàn tất");return end
N3()
local t1={pending={},total=0,ok=0}
local V0=0
for _,e in ipairs(ui.stations) do
if g0[e.key] then V0+=1 end
if Dc(e) then t1.pending[e]=true;t1.total+=1 end
end
if t1.total==0 then
q1(V0==0 and "Chọn máy trong config trước" or "Không có máy đã chọn nào hiện nút E sẵn sàng")
return
end
a0.oneShot=t1
ui.once.Text="Dừng Use All"
T9=0
end)
local function k2(r)
if T2 or a0.usingStation or os.clock()<T9 then return end
if d2 and a0.autoFarm then return end
if not a0.autoFarm and Q9()=="running" then return end
local C0,U1=nil,math.huge
for _,e in ipairs(ui.stations) do
if Ec(e) then
local d=(e.pad.Position-r.Position).Magnitude
if d<U1 then C0,U1=e,d end
end
end
if not C0 and a0.oneShot then U9() end
return C0
end
function a0.stationDue(r)
if os.clock()<(a0.nextMachinePoll or 0) then return false end
a0.nextMachinePoll=os.clock()+0.5
return k2(r)~=nil
end
local function e2(e)
if v2:GetFocusedTextBox() then return false end
return h8(e)==0
end
function a0.visitStation(h,r)
local e=k2(r)
if not e then return false end
local B0,G2,o3=e.pad,x1,N1[1]
local V9=false
local t1=a0.oneShot
local function m8()
return G2~=x1 or not a0.scriptEnabled or T2 or (d2 and a0.autoFarm)
or a0.oneShot~=t1 or (not t1 and not g0[e.master])
or not g0[e.key] or not B0.Parent or not r.Parent or m0.Character~=r.Parent or h.Health<=0
or o3~=N1[1] or B0.Parent:FindFirstChild("CostType")~=nil or B0.Parent:FindFirstChild("CostAmount")~=nil
end
a0.usingStation=e
local function n8()
if m8() or not Ec(e) or e.pad~=B0 or not e2(e) then return end
local T3=y3
local Fc=os.clock()
G5()
repeat
task.wait(0.2)
if m8() then return end
if e.left and e.left>0 and e.sample>Fc then
V9=true
if e.booster and g0.followBoost then
for c0,K1 in pairs(y3) do
if K1>(T3[c0] or 0)+1 then
a0.boost={name=c0,expires=K1,base=o3,untilTime=os.clock()+K1-Ac()}
q1("Buff • "..c0)
return true
end
end
else
q1("Đã dùng "..e.short)
return true
end
end
until os.clock()-Fc>5
if V9 then
q1("Đã dùng "..e.short.." • Chưa xác định được field buff")
return true
end
end
local ok,j2=pcall(n8)
a0.usingStation=nil
if t1 and t1==a0.oneShot then
t1.pending[e]=nil
if ok and j2 then t1.ok+=1 end
if not next(t1.pending) then U9() end
end
T9=os.clock()+1
if not ok then warn("BeeField station",j2) end
if (not ok or not j2) and (not t1 or t1==a0.oneShot or not next(t1.pending)) then
if not m8() or V9 or (t1 and not next(t1.pending)) then e.retry=os.clock()+45 end
if not m8() then q1("Chưa xác nhận "..e.short.." • Thử lại sau") end
end
return true
end
end
local W9 = false
local function o8()
y0.stopPatrol()
a0.autoFarm = not a0.autoFarm
x1+=1
y0.reset()
if not a0.autoFarm then
local h=m0.Character and m0.Character:FindFirstChildOfClass("Humanoid")
if h then h:Move(Vector3.zero) end
n0(ui.live,"Chờ Auto Farm")
end
if a0.autoFarm then
W9 = false
end
if not a0.autoFarm then a0.questPetals=nil;a0.questField=nil;a0.plannedQuest=nil;a0.retryQuest=nil end
Ge(a0.autoFarm)
end
local function Hf()
local u,c=UDim2.fromOffset,Color3.fromRGB
local function z0(A1,x,y,w,h)
local f=Instance.new("Frame",A1)
f.Position=u(x,y);f.Size=u(w,h);f.BorderSizePixel=0
f.BackgroundColor3=e0[7];G0(f,7)
if w>100 and h>28 then a0.rim(f,0.75) end
return f
end
local function o0(A1,x,y,w,h,B1,H0,n3)
local l=Instance.new("TextLabel",A1)
l.Position=u(x,y);l.Size=u(w,h);l.BackgroundTransparency=1
l.TextColor3=n3 or e0[2];l.Font=Enum.Font.GothamMedium;l.TextSize=B1
l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTruncate=Enum.TextTruncate.AtEnd
l.Text=H0
return l
end
local l0=z0(P2,253,231,237,32)
o0(l0,8,0,82,32,12,"Auto Quest")
local t2=d1(l0,u(139,3),u(94,26),"Danh sách ›")
t2.TextSize=12;t2.BackgroundColor3=e0[3];G0(t2,5)
local z3=z0(P2,510,-65,338,335)
a0.shade(z3,4,1,90)
a0.rim(z3,0.42)
z3.Visible=false
local Q0=o0(z3,14,4,275,32,15,"Danh sách quest")
local d3=d1(z3,u(302,6),u(28,26),"×")
d3.TextSize=18;G0(d3,5)
local function Gc(on)
z3.Visible=on
t2.Text=on and "Thu gọn ‹" or "Danh sách ›"
end
t2.Activated:Connect(function() Gc(not z3.Visible) end)
d3.Activated:Connect(function() Gc(false) end)
local q1=o0(z3,12,305,314,26,12,"Mở Quests trong game để đồng bộ",e0[6])
local s4=Instance.new("ScrollingFrame",z3)
s4.Position=u(10,40);s4.Size=u(318,263);s4.BackgroundTransparency=1
s4.BorderSizePixel=0;s4.ScrollBarThickness=4;s4.CanvasSize=u(0,0)
local h1=z0(P2,253,99,237,127)
x0.Parent=h1
x0.Position=u(4,2);x0.Size=u(229,19)
x0.TextSize=11;x0.TextTruncate=Enum.TextTruncate.AtEnd
x0.BackgroundTransparency=1
local M0=z0(h1,124,25,1,96);M0.BackgroundColor3=e0[5]
local If=e0[6]
local X9=c(255,208,83)
local Jf=z0(h1,126,22,108,103)
Jf.BackgroundColor3=e0[1]
local function p8(x,y,w,j0,Hc)
o0(h1,x,y,w,11,10,j0,Hc==X9 and X9 or (x>=126 and e0[6] or If))
return o0(h1,x,y+11,w,14,11,"—",Hc)
end
local C4=p8(7,24,114,"Field đã chọn")
local Kf=p8(7,51,114,"Field đang farm",e0[2])
local R0=p8(7,78,114,"Quest đang làm")
local S5=o0(h1,7,112,115,13,10,"P/s —  H/s —",e0[2])
S5.RichText=true
S5.BackgroundTransparency=0
S5.BackgroundColor3=e0[1]
S5.TextXAlignment=Enum.TextXAlignment.Center
G0(S5,4)
R0.Size=u(114,22);R0.TextWrapped=true;R0.TextYAlignment=Enum.TextYAlignment.Top
local W6={}
for i,k in ipairs({"Average pollen/sec","Average honey/sec","Highest pollen/sec","Highest honey/sec"}) do
W6[i]=p8(131,24+(i-1)*25,104,k,i%2==0 and X9 or e0[2])
end
local w2,V0,k1,h3={},{},{},{}
a0.questChoices=V0
local T5={"Polar Bear","Bucko Bee","Riley Bee"}
local Z2={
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
local function Y9(u0)
local t3={}
local function J6(x)
if x:IsA("TextLabel") or x:IsA("TextButton") then
local t=q8(x.Text)
if t~="" then table.insert(t3,t) end
end
end
J6(u0)
for _,x in ipairs(u0:GetDescendants()) do J6(x) end
return t3
end
local function n2() return pg:FindFirstChild("ScreenGui") end
local function X6(q)
return q.npc~=nil and table.find(T5,q.npc)~=nil and q.name:sub(1,#q.npc+1)==q.npc..":"
end
local r8,s8,Z9
local t8,Z4={},{}
local function aa() Z9=true end
local function Ic()
for _,J4 in ipairs(t8) do J4:Disconnect() end
table.clear(t8)
for _,J4 in pairs(Z4) do J4:Disconnect() end
table.clear(Z4)
end
local function Jc(v)
aa()
if not Z4[v] and (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then
Z4[v]=v:GetPropertyChangedSignal("Text"):Connect(aa)
end
end
local function X7(v)
aa()
if Z4[v] then Z4[v]:Disconnect();Z4[v]=nil end
end
F1.Destroying:Connect(Ic)
local function u8()
local i0=n2()
if s8 and r8 and i0 and r8:IsDescendantOf(i0) and not Z9 then return s8 end
local Kc=i0 and i0:FindFirstChild("Menus")
local ba=Kc and Kc:FindFirstChild("Quests",true)
local a5=ba and (ba:FindFirstChild("Content",true) or ba)
local C1={}
local Lc=a5~=r8
if Lc then
Ic()
r8=a5
s8=nil
if a5 then
t8[1]=a5.DescendantAdded:Connect(Jc)
t8[2]=a5.DescendantRemoving:Connect(X7)
end
end
if not a5 then return C1 end
local ca=a5:GetDescendants()
if Lc then for _,v in ipairs(ca) do Jc(v) end end
local A3={}
for _,v1 in ipairs(ca) do
if v1.Name~="TitleBar" and not (v1.Name=="Title" and not v1.Parent:FindFirstChild("TitleBar") and v1.Parent.Name~="TitleBar") then continue end
local z0=v1.Parent
local c0=""
for _,s in ipairs(Y9(v1)) do if #s>#c0 then c0=s end end
if #c0<3 or c0=="Quests" or C1[c0] then continue end
local q={name=c0,tasks={}}
if v1:IsA("GuiObject") then
table.insert(A3,{y=v1.AbsolutePosition.Y,q=q})
end
for _,O0 in ipairs(T5) do if c0:find(O0,1,true) then q.npc=O0 end end
if not q.npc then
local da=c0:match("^(.-)'s ") or c0:match("^(.-)’s ")
local Y0=da and workspace:FindFirstChild("NPCs")
if Y0 and Y0:FindFirstChild(da) then q.npc=da end
end
local h1=a0.machineStats
local N0=h1 and type(h1.Quests)=="table" and h1.Quests.Active
if type(N0)=="table" then
for j0,V3 in pairs(N0) do
if type(V3)=="table" and (j0==c0 or V3.Name==c0 or V3.Title==c0) then
for _,O0 in ipairs(T5) do
if V3.NPC==O0 or V3.Giver==O0 then q.npc=O0 end
end
end
end
end
local X1,Mc=0,0
local ea={}
for _,x in ipairs(z0:GetDescendants()) do
if x==v1 or x:IsDescendantOf(v1) or not (x:IsA("TextLabel") or x:IsA("TextButton")) then continue end
local t=q8(x.Text):lower():gsub(",","")
if t=="" then continue end
local J0=x.Parent
if J0~=z0 and not ea[J0] then
local v8=table.concat(Y9(J0)," "):lower():gsub(",","")
local _,n=v8:gsub("%d+%s*/%s*%d+","")
if (n==1 and not v8:find("complete!",1,true)) or (n==0 and v8:find("complete!",1,true) and not t:match("^collect ") and not t:match("^defeat ")) then
t=v8;ea[J0]=true
end
elseif ea[J0] then continue end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
local j2=t=="complete" or t:find("complete!",1,true) or t:find("completed",1,true) or (a and tonumber(a)>=tonumber(b))
if t:find("talk to",1,true) or t:find("return to",1,true) then
for _,O0 in ipairs(T5) do
if t:find(O0:lower(),1,true) then q.npc=O0;q.ready=true end
end
end
if a or j2 or t:match("^%a+%s+%d") or t:match("^defeat ") or t:match("^collect ") then
X1+=1
if j2 then Mc+=1;continue end
local M0=t
if a and not t:find("%a") and x.Parent~=z0 then M0=table.concat(Y9(x.Parent)," "):lower():gsub(",","") end
table.insert(q.tasks,M0)
end
end
q.ready=q.ready or (X1>0 and X1==Mc) or c0:lower():find("complete!",1,true)~=nil
C1[c0]=q
end
table.sort(A3,function(a,b)return a.y<b.y end)
if #A3>0 and (#A3==1 or A3[1].y<A3[#A3].y) then
local t4={}
for _,x in ipairs(ca) do
if not (x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")) then continue end
local t=q8(x.ContentText or x.Text):lower():gsub(",","")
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
for _,O0 in ipairs(T5) do
if t:find(O0:lower(),1,true) and (not R1.q.npc or R1.q.npc==O0) then
R1.q.npc=O0;R1.q.handIn=true;R1.q.ready=true
end
end
end
local Nc=t:match("^collect ") or t:match("^defeat ") or t:match("^kill ") or t:match("^feed ") or t:match("^catch ") or t:match("^gather ") or t:match("^pick up ") or t:match("^touch ") or (t:match("^make ") and t:find("%f[%a]goo%f[%A]"))
if Nc or t:match("^%d+%s*/") or t=="complete!" then
t4[R1]=t4[R1] or {}
table.insert(t4[R1],{y=y,t=t,action=Nc})
end
end
for R1,w2 in pairs(t4) do
table.sort(w2,function(a,b)return a.y<b.y end)
local Y6={}
local Oc,U6=0,0
local X1={}
for _,J0 in ipairs(w2) do
local t=J0.t
if not J0.action then continue end
if not t:find("/") and not t:find("complete!",1,true) then
local C0=24
local f6=""
for _,fa in ipairs(w2) do
local d=math.abs(fa.y-J0.y)
if not fa.action and d<C0 then C0=d;f6=" "..fa.t end
end
t=t..f6
end
local a,b=t:match("(%d+)%s*/%s*(%d+)")
if t:find("complete!",1,true) or (a and tonumber(a)>=tonumber(b)) then Oc+=1;continue end
if not a then U6+=1 end
if a and not X1[t] then X1[t]=true;table.insert(Y6,t) end
end
if R1.q.handIn then table.clear(R1.q.tasks);R1.q.ready=true
elseif #Y6==0 and Oc>0 and U6==0 and #R1.q.tasks==0 then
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
s8,Z9=C1,false
return C1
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
local h1=a0.machineStats
local J1=h1 and h1.MonsterTimes
local X0=type(J1)=="table" and tonumber(J1[sp.Name])
local cd=sp:FindFirstChild("Cooldown")
if X0 and cd and X0>1e9 then return math.max(0,math.ceil(X0+cd.Value-workspace:GetServerTimeNow())) end
end
local ga,x8,ha={},{},{}
local S1
local function ia(id)
if id:find("Mantis") then return "mantis" end
if id:find("Rhino") or id=="PineappleBeetle" then return "rhino beetle" end
if id:find("Rose") then return "scorpion" end
if id=="Spider Cave" then return "spider" end
return "ladybug"
end
local Lf={"Owner","Player","SpawnerPlayer","SpawnedBy","OwnerUserId","PlayerUserId","OwnerId","UserId","PlayerName","OwnerName"}
local function Mf(i3)
local S4=false
local function Pc(E0)
return E0~=nil and (E0==m0 or E0==m0.Character or E0==m0.Name
or tonumber(E0)==m0.UserId or (typeof(E0)=="Instance" and m0.Character and E0:IsDescendantOf(m0.Character)))
end
for _,j0 in ipairs(Lf) do
local T4=i3:FindFirstChild(j0)
if T4 and T4:IsA("ValueBase") then
if not Pc(T4.Value) then return false end
S4=true
end
local v=i3:GetAttribute(j0)
if v~=nil then
if not Pc(v) then return false end
S4=true
end
end
return S4
end
local function Nf(D0)
local b0=os.clock()
local ja={}
for c0,q in pairs(D0) do
if not V0[c0] or q.ready then continue end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) or not (t:find("defeat") or t:find("kill")) then continue end
for _,k in ipairs({"ladybug","rhino","mantis","spider","scorpion"}) do
if t:find(k,1,true) then ja[k=="rhino" and "rhino beetle" or k]=c0 end
end
end
end
local W2,B3={},{}
local function Qc(c0,f0,l2)
if not f0 or not l2 then return end
if l2==0 then
W2[c0]=W2[c0] or {};W2[c0][f0]=true
else B3[c0]=math.min(B3[c0] or math.huge,l2) end
end
local Y0=workspace:FindFirstChild("MonsterSpawners")
local y8
for id,f0 in pairs(Z2) do
local z1=ia(id)
local sp=Y0 and Y0:FindFirstChild(id)
local l2=sp and k8(sp)
if l2 and l2>0 then
ga[id]=b0+l2
x8[id]=nil
elseif ga[id] then
l2=math.max(0,math.ceil(ga[id]-b0))
end
if l2 and l2>0 then Qc(z1,f0,l2) end
if not ja[z1] then x8[id]=nil;continue end
if (l2 and l2>0) or x8[id] or (ha[id] or 0)>b0 or (k1[f0] or 0)>b0 then continue end
if S1 and S1.id==id then
if b0-S1.start>75 then ha[id]=b0+90 else y8=S1 end
elseif not y8 and Z0[f0] then
y8={id=id,field=f0,start=b0}
end
end
S1=y8
if S1 then S1.quest=ja[ia(S1.id)] end
for _,i3 in ipairs(x4:GetChildren()) do
local A0=G7(i3)
if A0 and Mf(i3) then
for _,c0 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if i3.Name:lower():find(c0,1,true) then
local f0=k5(A0)
Qc(c0,f0,0)
end
end
end
end
if S1 and W2[ia(S1.id)] then S1=nil end
return W2,B3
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
local Rc=q0-r.Position
local d=Vector3.new(Rc.X,0,Rc.Z).Magnitude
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
if sp then x8[p.id]=true else ha[p.id]=os.clock()+90 end
S1=nil
end
end
return true
end
local Of={white=1,red=2,orange=3,yellow=4,green=5,lime=5,teal=6,cyan=6,aqua=6,turquoise=6,blue=7,purple=8,violet=8,pink=9,gray=10,grey=10,black=11}
local function Sc(t)
local f0
for f in pairs(Z0) do
if t:find(f:lower(),1,true) and (not f0 or #f>#f0) then f0=f end
end
return f0
end
local function Pf(t)
if not t:find("%f[%a]petals?%f[%A]") or not (t:find("collect") or t:find("gather") or t:find("catch") or t:find("pick up") or t:find("touch")) then return end
if t:find("spirit petal") or t:find("petal wand") or t:find("petal belt") or t:find("petal planter") then return end
local f0=Sc(t)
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
local function Tc(D0,W2,B3,b0)
local Z6={}
local ka,j1={},{}
local z8,f3={},nil
local la=false
local j3,o1
local function ma(f0,t,na)
if not f0 or not Z0[f0] or (k1[f0] or 0)>b0 then return end
ka[f0]=(ka[f0] or 0)+na
j1[f0]=j1[f0] or {}
table.insert(j1[f0],t)
if not z8[f0] or na>z8[f0].weight then z8[f0]={name=f3,weight=na} end
end
for c0,q in pairs(D0) do
if not V0[c0] then continue end
f3=c0
if q.ready and q.npc and (k1[q.npc] or 0)<=b0 then o1=o1 or q end
for _,t in ipairs(q.tasks) do
if t:find("complete!",1,true) or t:find("robo bear",1,true) then continue end
if t:find("defeat") or t:find("kill") then
for _,z1 in ipairs({"ladybug","rhino beetle","mantis","spider","scorpion"}) do
if not t:find(z1,1,true) and not (z1=="rhino beetle" and t:find("rhino")) then continue end
for f0 in pairs(W2[z1] or {}) do ma(f0,t,3) end
if B3[z1] and (not j3 or B3[z1]<j3.time) then j3={name=z1,time=B3[z1]} end
end
elseif t:find("%f[%a]petals?%f[%A]") then
local f0,v3=Pf(t)
if f0 then
Z6[f0]=Z6[f0] or {}
for k in pairs(v3) do Z6[f0][k]=true end
ma(f0,t,2)
end
elseif t:find("pollen") or t:find("%f[%a]goo%f[%A]") or t:find("token") then
if t:find("donate") or t:find("use ") or t:find("planter") or t:find("craft") or t:find("feed ") then continue end
local f0=Sc(t)
if not f0 and not t:find(" from ") and not t:find(" in ") then
if t:find("red pollen") then f0="Rose Field"
elseif t:find("blue pollen") then f0="Pine Tree Forest"
elseif t:find("white pollen") then f0="Spider Field"
elseif t:find("pollen") or t:find("collect %d+ tokens") then la=c0 end
end
ma(f0,t,1)
end
end
end
local C0,V1=nil,0
for f0,n in pairs(ka) do
if n>V1 or (n==V1 and f0==a0.questField) then C0,V1=f0,n end
end
a0.questPetals=nil
if C0 and Z6[C0] then
local v3=Z6[C0]
local j0=C0
for i=1,11 do if v3[tostring(i)] then j0..=":"..i end end
a0.questPetals={field=C0,colors=v3,key=j0,mode=next(v3) and 3 or 1}
end
if C0 then table.sort(j1[C0]) elseif la then return N1[1],"general",o1,j3,la end
return C0,C0 and table.concat(j1[C0],"|"),o1,j3,C0 and z8[C0].name
end
local function Uc(D0)
for c0,q in pairs(D0) do
local f2=q.npc and h3[q.npc]
if not f2 or not X6(q) then continue end
if os.clock()>f2.expires then h3[q.npc]=nil;continue end
if (not D0[f2.old] and not f2.before[c0]) or (c0==f2.old and f2.removed and not q.ready) then
V0[f2.old]=nil;V0[c0]=true;h3[q.npc]=nil
end
end
end
local function Rf(D0)
for _,O0 in ipairs(T5) do
local Vc=O0..":"
local a7
for c0,q in pairs(D0) do
if q.npc==O0 and X6(q) then
if a7 then a7=nil;break end
a7=c0
end
end
if a7 then
local i2={}
for c0,on in pairs(V0) do
if on and not D0[c0] and c0:sub(1,#Vc)==Vc then table.insert(i2,c0) end
end
if #i2>0 then
for _,c0 in ipairs(i2) do V0[c0]=nil end
V0[a7]=true
h3[O0]=nil
end
end
end
end
local y3,o1,w0,w3={},nil,nil,0
local b7,oa,Wc
local function N3()
if a0.talking then return end
local D0=u8()
y3=D0
a0.plannedQuest=nil
a0.questPetals=nil
Uc(D0)
Rf(D0)
local f1=0
for c0 in pairs(D0) do if V0[c0] then f1+=1 end end
if not a0.minimized and a0.activeTab=="farm" and z3.Visible and os.clock()>=(a0.resumeUI or 0) then
if Wc~=D0 or not b7 then
Wc=D0
local q4={}
for c0 in pairs(D0) do table.insert(q4,c0) end
table.sort(q4,function(a,b)
if (V0[a]==true)~=(V0[b]==true) then return V0[a]==true end
return a<b
end)
local j0=tostring(f1).."|"..table.concat(q4,"\n")
if b7~=j0 then
for c0,b in pairs(w2) do if not D0[c0] then b:Destroy();w2[c0]=nil end end
for i,c0 in ipairs(q4) do
local b=w2[c0]
if not b then
b=d1(s4,u(0,0),u(310,34),"")
w2[c0]=b;b.TextSize=14;b.TextTruncate=Enum.TextTruncate.AtEnd
b.TextXAlignment=Enum.TextXAlignment.Left;G0(b,5)
b.Activated:Connect(function()
V0[c0]=not V0[c0] or nil
b7=nil
if not V0[c0] and y3[c0] and X6(y3[c0]) then h3[y3[c0].npc]=nil end
a0.questField=nil;o1=nil;w0=nil;table.clear(k1)
end)
end
b.Position=u(0,(i-1)*38)
b.BackgroundColor3=V0[c0] and e0[3] or e0[4]
b.Text=(V0[c0] and "  ✓  " or "  ○  ")..c0
end
Q0.Text="Danh sách quest  ·  "..f1.."/"..#q4
s4.CanvasSize=u(0,#q4*38)
b7=j0
end
end
end
if not a0.autoQuest or not a0.autoFarm or f1==0 then
o1=nil;a0.questField=nil;w0=nil
n0(q1,not next(D0) and "Mở Quests trong game để đồng bộ" or f1==0 and "Chọn một hoặc nhiều quest" or "Đang tắt")
return
end
if T2 or d2 or a0.talking then
if T2 or d2 then q1.Text="Đợi nộp phấn và Balloon" end
w3=os.clock();return
end
if oa and oa(D0) then return end
for c0,q in pairs(D0) do
if V0[c0] and q.ready and q.npc and (k1[q.npc] or 0)<=os.clock() then
if not o1 then x1+=1;y0.stopPatrol() end
o1=q;a0.questField=nil;w0=nil
n0(q1,"Chờ tới NPC • "..q.npc)
return
end
end
local W2,B3=Nf(D0)
if S1 then
a0.questField=S1.field;o1=nil;w0=nil
a0.plannedQuest=S1.quest
n0(q1,"Dò • "..S1.id)
return
end
local b0=os.clock()
local f0,c7,O0,j3,Xc=Tc(D0,W2,B3,b0)
if f0 and (c7~=w0 or f0~=a0.questField) then w0=c7;w3=b0 end
local i0=m0.Character and m0.Character:FindFirstChild("HumanoidRootPart")
if f0 and (not i0 or not Z0[f0] or not Z1(i0.Position,Z0[f0])) then w3=b0 end
if f0 and c7~="general" and b0-w3>90 then
k1[f0]=b0+120
f0,c7,O0,j3,Xc=Tc(D0,W2,B3,b0)
w0=c7;w3=b0
end
a0.questField=f0;o1=O0
a0.plannedQuest=f0 and Xc or nil
local Yc=N1[1] or "Chọn field dự phòng"
n0(q1,O0 and ("Trả • "..O0.npc) or (f0 and ("Quest → "..f0) or ("Dự phòng • "..Yc)))
if j3 and not O0 and not f0 then q1.Text=string.format("%s %d:%02d · %s",j3.name,math.floor(j3.time/60),j3.time%60,f0 or Yc) end
end
local v=Vector3.new
local pa={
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
local b1,u1=1,math.huge
for i=2,#W1 do
local a=W1[i-1]
local d=W1[i]-a
local t=math.clamp((p-a):Dot(d)/d:Dot(d),0,1)
local Zc=p-(a+d*t)
local V1=Zc.Magnitude+math.abs(Zc.Y)
if V1<u1 then u1=V1;b1=i end
end
return b1,u1
end
local function Tf(h,r,q0,k0)
local Uf=os.clock()+6
local ad=0
local bd=-math.huge
while not k0() and os.clock()<Uf do
local p=r.Position
if math.abs(p.X-q0.X)>6 then return false end
local x2=h.FloorMaterial~=Enum.Material.Air
if p.Y>=q0.Y-1 and math.abs(p.Z-q0.Z)<4 then return true end
h:MoveTo(q0)
if x2 and p.Y<q0.Y-1 and os.clock()>ad and p.Y>bd+1 then
bd=p.Y;ad=os.clock()+0.5;h.Jump=true
end
Y2.PreSimulation:Wait()
end
return false
end
local function dd(q,h,r,k0,C1)
local W1=pa[q.npc]
if not W1 then return true end
local b1,u2=Sf(W1,r.Position)
if not C1 and (u2>13 or b1==2 and (r.Position-W1[1]).Magnitude<14) then
n0(x0,"Đến cửa • "..q.npc)
if not H1(h,r,W1[1],k0,3,false) then return false end
b1=2
elseif C1 then
if u2>24 then return false end
if (r.Position-W1[#W1]).Magnitude<21 then b1=#W1 else b1-=1 end
end
local Vf=C1 and -1 or 1
for i=b1,C1 and 1 or #W1,Vf do
if k0() then return false end
n0(x0,(C1 and "Ra HQ • " or "Vào HQ • ")..q.npc.." "..i.."/"..#W1)
local q0=W1[i]
local ok=false
for E5=1,2 do
if k0() then return false end
if not C1 and q.npc=="Riley Bee" and (i==6 or i==10) then
ok=Tf(h,r,q0,k0)
else
ok=H1(h,r,q0,k0,2.5,true,true)
end
if ok then break end
if not k0() then task.wait(0.15) end
end
if not ok then return false end
end
return true
end
local function N0(q)
return a0.scriptEnabled and a0.autoFarm and a0.autoQuest and V0[q.name] and not d2 and not T2
end
local function Wf(h,r,B0,k0)
if (r.Position-B0.Position).Magnitude<7 then return true end
if g0.air and r.Position.Y<95 then a0.airTravel(h,r,B0.Position,"Polar Bear",k0) end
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
return H1(h,r,B0.Position,k0,3,false,true)
end
local function qa(T1,O0)
if not T1 or not T1:IsA("GuiObject") or not T1.Visible then return end
local e2,k3,p1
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
if v:IsA("TextButton") and v.Name~="ButtonOverlay" then p1=true end
table.insert(t4,t)
end
end
if #t4==0 and not e2 then return end
local g2=T1:FindFirstChild("ButtonOverlay") or T1:FindFirstChild("ButtonOverlay",true)
if g2 and (not g2:IsA("GuiButton") or not g2.Visible) then g2=nil end
return T1,k3 and not p1 and (e2 or g2),table.concat(t4,"\n"),k3,g2
end
local d7,U5=nil,0
local function A8(i0,O0)
if not i0 then return end
local B8=i0:FindFirstChild("NPC")
local d,p,M0,m,o=qa(B8,O0)
if m and p then return d,p,M0,m,o end
if d7 and d7.Parent then
local u0=d7
while u0 and u0:IsA("GuiObject") and u0.Visible do
local O1,U0,W3,ok,g2=qa(u0,O0)
if ok and U0 then return O1,U0,W3,ok,g2 end
u0=u0.Parent
end
end
if (B8 and B8:IsA("GuiObject") and not B8.Visible and not a0.talking) or not i0.GetDescendants or os.clock()<U5 then return d,p,M0,m,o end
U5=os.clock()+1.2
for _,v in ipairs(i0:GetDescendants()) do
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
local O1,U0,W3,ok,g2=qa(u0,O0)
if ok then
d7=u0
return O1,U0,W3,ok,g2
end
u0=u0.Parent
end
d7=v.Parent
d=d or v.Parent
end
return d,p,M0,m,o
end
local function Xf(T1,e2,g2,E5,O0,Q1)
if not z2 then return false,"Thiếu VIM" end
local dx,dy=0,0
pcall(function()
local ed=game:GetService("GuiService"):GetGuiInset()
dx,dy=ed.X or 0,ed.Y or 0
end)
local function sa(x,y)
for _,V5 in ipairs(pg:GetGuiObjectsAtPosition(x,y)) do
if V5==T1 or V5:IsDescendantOf(T1) then return true end
if V5.Active or V5:IsA("GuiButton") or V5:IsA("TextBox") then
return false,"Vướng "..V5.Name
end
end
return false,"Chưa khớp tọa độ"
end
local function fd(E1)
if not E1 or E1.AbsoluteSize.X<1 or E1.AbsoluteSize.Y<1 then return end
local p=E1.AbsolutePosition+E1.AbsoluteSize*0.5
local x,y=math.round(p.X),math.round(p.Y)
local ok,b5=sa(x,y)
if ok then
if E5==2 then return x,y,x,y end
return x,y,x+dx,y+dy
end
if (dx~=0 or dy~=0) and b5=="Chưa khớp tọa độ" then
local Yf,ta=sa(x+dx,y+dy)
if Yf then return x+dx,y+dy,x+dx,y+dy end
b5=ta
end
return nil,b5
end
local b1=(E5~=1 and g2) or e2
local x,y,mx,my=fd(b1)
if not x and g2 and g2~=e2 then
local ax,ay,bx,by=fd(b1==e2 and g2 or e2)
if ax then x,y,mx,my=ax,ay,bx,by else y=y or ay end
end
if not x then return false,y or "Nút chưa hiện" end
pcall(function() z2:SendMouseMoveEvent(mx,my,game) end)
task.wait(0.08)
if not a0.autoQuest or not a0.autoFarm or v2:GetFocusedTextBox() then return false,"Chờ UI" end
local ok,ta=sa(x,y)
if not ok then return false,ta end
local W2,L1,R0,k3=A8(n2(),O0)
if R0~=Q1 or W2~=T1 or not k3 or not L1 then return false,"UI đã đổi" end
z2:SendMouseButtonEvent(mx,my,0,true,game,0)
task.wait(0.07)
z2:SendMouseButtonEvent(mx,my,0,false,game,0)
return true
end
local function gd(q,h,r)
local P5,_,_,k3=A8(n2(),q.npc)
local e7=P5 and k3
local Y0=workspace:FindFirstChild("NPCs")
local O0=Y0 and Y0:FindFirstChild(q.npc)
local B0=O0 and O0:FindFirstChild("Platform")
if B0 and not B0:IsA("BasePart") then B0=nil end
if not e7 and not B0 then q1.Text="Thiếu bệ • "..q.npc;return end
local F3=os.clock()+120
local y2=e7
local c5
local function k0()
if not a0.scriptEnabled or not a0.autoQuest or not a0.autoFarm or not V0[q.name]
or not r.Parent or m0.Character~=r.Parent or h.Health<=0 then return true end
if y2 then return false end
return not N0(q) or (not e7 and not B0.Parent) or os.clock()>F3
end
local function r0(W3)
n0(q1,W3)
n0(x0,W3)
end
r0("Đến bệ • "..q.npc)
if e7 then
r0("Tiếp tục thoại • "..q.npc)
elseif P5 then
n0(q1,"Chờ đúng NPC")
return
elseif q.npc=="Polar Bear" then
if not Wf(h,r,B0,k0) then return end
elseif pa[q.npc] then
if (r.Position-B0.Position).Magnitude>=7 then
if not dd(q,h,r,k0,false) or k0() then return end
if not H1(h,r,B0.Position,k0,3,true,true) then return end
end
elseif not x9(h,r,{},B0.Position,"Trả quest • "..q.npc,k0) then return end
if k0() then return end
if not e7 then r0("Kiểm tra E • "..q.npc) end
F3=os.clock()+40
local d5=X6(q)
local T3={}
for c0 in pairs(u8()) do T3[c0]=true end
local X3,ua,hd=0,0,false
local va=false
local wa,C8,e5=nil,0,0
while not k0() do
task.wait(0.35)
if k0() then return end
if v2:GetFocusedTextBox() then r0("Đang nhập chữ");continue end
local i0=n2()
if not i0 then c5=nil;r0("Chờ ScreenGui");continue end
local L1=i0:FindFirstChild("ActivateButton")
local r1=L1 and L1:FindFirstChild("TextBox",true)
local T1,e2,Q1,k3,g2=A8(i0,q.npc)
if y2 and not T1 then
local O1=i0:FindFirstChild("NPC")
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
y2=false
if k0() then return end
end
if T1 then
y2=true
c5=nil
F3=os.clock()+40
if not k3 then
r0("Chờ đóng hội thoại khác")
continue
end
if X3==0 then
X3=1
if d5 then h3[q.npc]={old=q.name,before=T3,expires=os.clock()+120} end
end
if d5 and h3[q.npc] then h3[q.npc].expires=os.clock()+120 end
ua=os.clock()+1
if Q1~=wa then
r0("Đọc thoại • "..q.npc)
wa,C8,e5=Q1,os.clock()+0.2,0
continue
end
if not e2 then r0("Chờ nút • "..q.npc);continue end
if e5>=3 then
r0("Thử lại thoại • "..q.npc)
if os.clock()<C8+2 then continue end
e5=0
end
if os.clock()>=C8 then
local ok,jd,b5=pcall(Xf,T1,e2,g2,e5,q.npc,Q1)
if ok and jd then
e5+=1
r0("Click "..e5.." • "..q.npc)
elseif not ok then
r0("Lỗi click • "..q.npc)
warn("BeeField NPC click",jd)
e5+=1
else
r0(b5.." • "..q.npc)
end
C8=os.clock()+1.5
end
elseif not B0 or not B0.Parent or (r.Position-B0.Position).Magnitude>=8 then
return
elseif os.clock()>ua then
wa=nil
local D0=u8()
if X3>0 then
if not d5 and not D0[q.name] then return end
if d5 then
local f2=h3[q.npc]
if not D0[q.name] and f2 then f2.removed=true end
for c0,xa in pairs(D0) do
if xa.npc==q.npc and X6(xa) and ((not T3[c0] and not D0[q.name]) or
(c0==q.name and f2 and f2.removed and not xa.ready)) then
r0("Đã nhận • "..q.npc)
return
end
end
if va then
r0("Chờ quest mới • "..q.npc)
continue
end
if not D0[q.name] then
r0("Nhận tiếp • "..q.npc)
end
end
if D0[q.name] or not d5 then
r0("Chưa thấy thoại • "..q.npc)
if X3>=2 or hd or not D0[q.name] or not D0[q.name].ready then continue end
if not r1 or not L1.Visible or not r1.Text:lower():find("talk") then continue end
hd=true;X3=0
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
if X3>=2 then r0("Chờ quest mới • "..q.npc);continue end
if X3==0 then
if not D0[q.name] or not D0[q.name].ready then return end
if d5 then h3[q.npc]={old=q.name,before=T3,expires=os.clock()+120} end
end
va=X3>0 and d5
r0((va and "E nhận tiếp • " or "Nhấn E • ")..q.npc)
y2=true;c5=nil
G5();X3+=1;ua=os.clock()+2
end
end
end
local f7={}
function a0.turnQuest(h,r)
if a0.talking then return true end
local q=o1
local f5=a0.retryQuest
if f5 then
if not N0(f5) or not y3[f5.name] or not y3[f5.name].ready then
a0.retryQuest=nil
elseif not q and os.clock()<(k1[f5.npc] or 0) then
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
local ok,V2=pcall(gd,q,h,r)
while not ok and a0.scriptEnabled and a0.autoFarm and a0.autoQuest and V0[q.name]
and r.Parent and m0.Character==r.Parent and h.Health>0 do
local i0=n2()
local O1=i0 and i0:FindFirstChild("NPC")
if not O1 or not O1:IsA("GuiObject") or not O1.Visible then break end
n0(q1,"Khôi phục thoại • "..q.npc)
task.wait(1)
if not a0.autoQuest or not a0.autoFarm then break end
ok,V2=pcall(gd,q,h,r)
end
local ya=false
local Zf,g7=pcall(u8)
if Zf then
local f2=h3[q.npc]
ya=(not g7[q.name] and (next(g7)~=nil or (f2 and f2.removed))) or
(f2 and f2.removed and g7[q.name] and not g7[q.name].ready)
end
if ya and pa[q.npc] and N0(q) and m0.Character==r.Parent and h.Health>0 then
local F3=os.clock()+45
local function ag()
return not N0(q) or not r.Parent or m0.Character~=r.Parent or h.Health<=0 or os.clock()>F3
end
local cg,j2=pcall(dd,q,h,r,ag,true)
if not cg or not j2 then q1.Text="Chưa ra được HQ • "..q.npc end
end
a0.talking=false;a0.dialogQuest=nil
if ya then
f7[q.name]=nil
k1[q.npc]=nil
Uc(g7)
pcall(N3)
elseif N0(q) then
f7[q.name]=(f7[q.name] or 0)+1
if f7[q.name]>=3 then
f7[q.name]=nil
k1[q.npc]=os.clock()+30
n0(q1,"Chưa trả được • "..q.npc)
else
k1[q.npc]=os.clock()+4
a0.retryQuest=q
n0(q1,"Thử lại • "..q.npc)
end
end
if not ok then warn("BeeField quest NPC",V2) end
return true
end
oa=function(D0)
if a0.talking then return true end
local i0=n2()
for c0,q in pairs(D0) do
if not V0[c0] or not q.ready or not q.npc then continue end
local T1,_,_,k3=A8(i0,q.npc)
if not T1 or not k3 then continue end
local i1=m0.Character
local h=i1 and i1:FindFirstChildOfClass("Humanoid")
local r=i1 and i1:FindFirstChild("HumanoidRootPart")
if not h or not r or h.Health<=0 then return false end
x1+=1
y0.stopPatrol()
o1=q
a0.retryQuest=nil
a0.questField=nil
return a0.turnQuest(h,r)
end
return false
end
local _,J3=a3(l0,u(92,6),u(40,19),false,function(on)
a0.autoQuest=on
if on and not a0.autoFarm and not a0.restoringQuest then o8() end
if not on then a0.questPetals=nil;a0.questField=nil;o1=nil;w0=nil;a0.retryQuest=nil end
end)
a0.setQuest=function(on) b7=nil;J3(on) end
task.spawn(function()
local L2=a0.formatAmount
local function kd(H0)
local f8,dg=H0:lower():gsub(",",""):match("([%d%.]+)%s*([kmbt]?)%s*/%s*sec")
local E0=tonumber(f8)
if E0 then return E0*(({k=1e3,m=1e6,b=1e9,t=1e12})[dg] or 1) end
end
local C3,U5={},0
local h7,i7,u4=nil,{},{}
local function za()
for _,v in ipairs(u4) do v:Disconnect() end
table.clear(u4);i7={};table.clear(C3);h7=nil
end
F1.Destroying:Connect(za)
local function ld(v)
if v:IsA("TextLabel") or v:IsA("TextButton") then i7[v]=true end
end
local function eg(i0,b0)
if not i0 then if h7 or C3[1] or C3[2] then za() end;return end
if not i0.Enabled then return end
if i0~=h7 then
za()
h7=i0;U5=0
u4[1]=i0.DescendantAdded:Connect(ld)
u4[2]=i0.DescendantRemoving:Connect(function(v) i7[v]=nil end)
for _,v in ipairs(i0:GetDescendants()) do ld(v) end
end
if (not C3[1] or not C3[2]) and b0>=U5 then
U5=b0+1
local md=i0.AbsoluteSize.X/2
for v in pairs(i7) do
local d0=v.AbsolutePosition
if d0.Y< -60 or d0.Y>100 or math.abs(d0.X-md)>370 then continue end
if kd(v.ContentText) then
local y1=d0.X+v.AbsoluteSize.X/2<md and 2 or 1
C3[y1]=v
end
end
end
local function R5(i)
local v=C3[i]
if not v or not v:IsDescendantOf(i0) then C3[i]=nil;if not u4[1] then h7=nil end;return nil end
local u0=v
while u0 and u0~=i0 do
if u0:IsA("GuiObject") and not u0.Visible then return 0 end
u0=u0.Parent
end
return kd(v.ContentText) or 0
end
if C3[1] and C3[2] and u4[1] then
for _,c in ipairs(u4) do c:Disconnect() end
table.clear(u4)
i7={}
end
return R5(1),R5(2)
end
local at=os.clock()
local W5,X5
local nd,od,Aa,Ba=0,0,0,0
local pd
while a0.scriptEnabled do
local b0=os.clock()
local qd=a0.autoFarm and not T2 and not a0.usingStation
local E1=qd and not d2 and not a0.talking and a0.field()
local i1=E1 and m0.Character
local i0=i1 and i1:FindFirstChild("HumanoidRootPart")
local K0=i0 and i1:FindFirstChildOfClass("Humanoid")
local f0=K0 and K0.Health>0 and Z1(i0.Position,Z0[E1]) and E1
if f0 and f0==pd then
local Q5=b0-at
if W5 then nd+=W5*Q5; Aa+=Q5 end
if X5 then od+=X5*Q5; Ba+=Q5 end
end
pd=f0
at=b0
if a0.updateStats then a0.updateStats() end
W5,X5=eg(n2(),b0)
if W5 then a0.peakPollen=math.max(a0.peakPollen or 0,W5) end
if X5 then a0.peakHoney=math.max(a0.peakHoney or 0,X5) end
if not a0.minimized and a0.activeTab=="farm" then
local j7
if qd and a0.autoQuest then
if a0.talking then j7=a0.dialogQuest
elseif not d2 and a0.questField and not o1 then j7=a0.plannedQuest end
end
n0(C4,N1[1] or "Chưa chọn")
n0(Kf,f0 or "Không farm")
n0(R0,j7 and V0[j7] and j7 or "Không làm")
n0(S5,'P/s '..L2(W5)..'  <font color="#FFD053">H/s '..L2(X5)..'</font>')
n0(W6[1],L2(Aa>0 and nd/Aa))
n0(W6[2],L2(Ba>0 and od/Ba))
n0(W6[3],L2(a0.peakPollen));n0(W6[4],L2(a0.peakHoney))
end
task.wait(a0.eco==3 and 0.75 or a0.eco==2 and 0.5 or 0.25)
end
end)
task.spawn(function()
while a0.scriptEnabled do
if a0.autoQuest or next(V0) or (not a0.minimized and a0.activeTab=="farm" and os.clock()>=(a0.resumeUI or 0)) then
local ok,V2=pcall(N3)
if not ok then
a0.questField=nil;o1=nil;q1.Text="Chưa đọc được quest"
if not a0.questError then a0.questError=true;warn("BeeField quest",V2) end
end
end
task.wait(1)
end
end)
end
Hf()
task.spawn(function()
while a0.scriptEnabled do
task.wait(a0.autoFarm and (T2 and 0.15 or 0.05) or (g0.standalone and (g0.red or g0.mobs) and 0.08 or 0.3))
if not a0.scriptEnabled then break end
if not a0.autoFarm then
if a0.oneShot or g0.autoBooster or g0.autoDispenser then
local i1=m0.Character
local h=i1 and i1:FindFirstChildOfClass("Humanoid")
local r=i1 and i1:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and a0.visitStation(h,r) then continue end
end
if g0.standalone and (g0.red or g0.mobs) and not T2 then
local c=m0.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if h and r and h.Health>0 and not v2:GetFocusedTextBox() then
local _,f=k5(r)
if not y0.escape(h,r,f) then ui.live.Text="Đang canh nguy hiểm" end
end
end
continue
end
local i1 = m0.Character
if not i1 then continue end
local s0 = i1:FindFirstChild("HumanoidRootPart")
local K0 = i1:FindFirstChild("Humanoid")
if not s0 or not K0 or K0.Health <= 0 then continue end
if a0.talking then continue end
if not W9 then
W9 = true
Yb(K0, s0)
end
if d2 then
if T2 then continue end
T2 = true
local fg=Z0[a0.field()]
local G2=x1
task.spawn(function()
local ok, V2 = pcall(function()
local c2 = m0.Character
local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
local D3 = c2 and c2:FindFirstChild("Humanoid")
if not h2 or not D3 or D3.Health <= 0 then return end
local P7,i4,gg=a0.bagTrip(h2,D3,fg)
local function rd()
return G2~=x1 or not a0.autoFarm or not a0.scriptEnabled or m0.Character~=c2 or not h2.Parent or D3.Health<=0
end
if not i4(rd) then return end
local F2 = m0:FindFirstChild("SpawnPos")
if not F2 or (F2.Value.Position - x6).Magnitude < 1 then
Yb(D3, h2)
F2 = m0:FindFirstChild("SpawnPos")
if not F2 or (F2.Value.Position - x6).Magnitude < 1 then
n0(x0,"⚠️ Chưa nhận được hive")
task.wait(1.5)
return
end
end
local F0 = F2.Value.Position
local function Y5()
return rd() or P7() or (not d2 and not g0.balloon)
end
if Y5() then return end
local function hg()
local c = m0.Character
local h = c and c:FindFirstChild("HumanoidRootPart")
if not h then return {} end
if (h.Position - F0).Magnitude <= 50 then return {} end
local sd = Za(h) or (#N1 > 0 and a0.field() or nil)
return sd and Me(sd, h.Position) or {}
end
a0.airTravel(D3,h2,F0,"Hive",Y5)
if Y5() then return end
if not x9(D3,h2,hg(),F0,"🍯 Full → về hive",Y5) then return end
if Y5() or (h2.Position-F0).Magnitude>8 then return end
gg()
D3:MoveTo(h2.Position)
local ig=8
local jg  = 8
local kg = 6
local lg     = 3
local td = y4.Value
local D8 = 0
local ud  = jg
local Ca    = 0
n0(x0,"Đang nộp phấn...")
task.wait(0.25)
if Y5() then return end
if Q9()~="running" then G5() end
local k7,c1
local vd=os.clock()
while task.wait(0.25) do
if G2~=x1 or not a0.scriptEnabled or not a0.autoFarm or m0.Character~=c2
or not h2.Parent or D3.Health<=0 then return end
if (h2.Position-F0).Magnitude>ig+2 then
k7=nil
D3:MoveTo(F0)
n0(x0,"Quay lại tổ để nộp tiếp")
continue
end
local b0=os.clock()
local X4=y4.Value
local S2
if g0.balloon then S2=wc(F0) end
local j2
j2,k7=Af(X4,g0.balloon,S2,b0,k7)
if j2 then
d2=false
n0(x0,"Đã nộp xong • Quay lại ruộng")
break
end
local j1=X4<td or (S2 and c1 and S2<c1)
td,c1=X4,S2
if j1 then
D8=0; Ca=0; ud=kg
else
D8+=0.25
end
local o0="Phấn "..math.floor(X4)
if g0.balloon then
o0..="  •  Balloon "..(S2 and tostring(S2) or "chưa đọc được")
if k7 then o0..="  •  Xác nhận hết" end
end
n0(x0,o0)
if not k7 and D8>=ud and b0-vd>=8 then
local e2=Q9()
if e2=="start" or (X4>0 and e2==nil and Ca<lg) then
G5(); vd=b0; Ca+=1; D8=0
elseif e2~="running" then
n0(x0,o0.."  •  Kiểm tra nút E")
end
end
end
end)
if not ok then
warn("❌ Lỗi khi nộp phấn:", V2)
end
T2 = false
end)
continue
end
if T2 then continue end
if a0.turnQuest(K0,s0) then continue end
if a0.visitStation(K0,s0) then continue end
if not a0.field() then
n0(x0,"Chưa chọn field nào")
K0:MoveTo(s0.Position)
continue
end
if a0.field() ~= bc then
bc = a0.field();S7=true;a0.middleRoot=nil
y0.reset()
table.clear(u5)
table.clear(E4)
end
local I0, g1 = Xb()
if not Z1(s0.Position,g1) then I0=nil end
if I0 then a0.middleRoot=nil end
if I0 and a0.checkSpawn(K0,s0,I0) then continue end
if not I0 then
local X2, Da = Xb()
if not X2 then
n0(x0,"Không tìm thấy field")
continue
end
if Z1(s0.Position, Da) then continue end
local y6   = Da.pos
local R2 = function() return not a0.autoFarm or d2 or a0.field()~=X2 end
if X2~="Pepper Patch" or a0.middleRoot~=s0 or a0.middleTrip~=x1 then
a0.airTravel(K0,s0,y6,X2,R2)
end
if R2() or not s0.Parent or K0.Health<=0 then continue end
if Z1(s0.Position,Da) then y0.reset();continue end
if a0.route35(K0,s0,X2,y6,R2) or R2() then continue end
if (X2=="Pepper Patch" or X2=="Coconut Field") and (s0.Position.Y<66 or s0.Position.Z<423 or a0.middleRoot==s0) then task.wait(0.35);continue end
local S0      = nil
local Ea = Za(s0)
if Ea and Ea ~= X2 then
S0 = Ke(Ea, X2, s0.Position)
end
if not S0 then
S0 = Le(X2, s0.Position)
end
x9(K0, s0, S0, y6,
"→ Đến field: " .. X2, R2,X2=="Stump Field")
continue
end
if y0.step(K0,s0,g1) then y0.stopPatrol(); continue end
af(K0, s0, g1, I0)
if not a0.autoFarm or d2 or a0.field()~=I0 or not s0.Parent or K0.Health<=0 then y0.stopPatrol();continue end
local E1, c0, Fa = e8(s0, g1, nil)
if not E1 then
n0(x0,"[" .. I0 .. "] Đang di chuyển trong ruộng")
y0.patrol(K0,s0,g1)
continue
end
y0.stopPatrol()
local G2=x1
local wd,Ga,H4=os.clock()+0.05,0,0
local c1,C0,j1,xd,yd
local function M4(d0,q,b0)
local dx,dz=q.X-d0.X,q.Z-d0.Z
local d=math.sqrt(dx*dx+dz*dz)
local G3=math.clamp(K0.WalkSpeed*0.085,2,6)/math.max(d,0.01)
local q0=Vector3.new(q.X+dx*G3,d0.Y,q.Z+dz*G3)
if not Z1(q0,g1) or not y0.safe(d0,q0) then q0=q end
K0:MoveTo(q0)
xd,yd=q,b0
end
local function E8(t,n,Y1)
E1,c0,Fa=t,n,Y1
H4=os.clock()
Ga=H4+0.1
c1,C0,j1=s0.Position,math.huge,H4
M4(c1,t.Position,H4)
n0(x0,"["..I0.."] "..n..(Y1 and " ?" or ""))
end
E8(E1,c0,Fa)
while a0.scriptEnabled do
Y2.Heartbeat:Wait()
if not a0.scriptEnabled or not a0.autoFarm or x1~=G2 or d2
or a0.field()~=I0 or not s0.Parent or K0.Health<=0 or m0.Character~=i1 then break end
if a0.stationDue(s0) then break end
local b0=os.clock()
local d0=s0.Position
if not Z1(d0,g1) then break end
local F8=not l4.allowed(E1,b0)
local m4,G8=false,false
if not F8 then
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
m4=D1+y*y<16 or (D1<2.25 and math.abs(y)<5)
G8=not Z1(q,g1) or not y0.safe(d0,q)
local d=math.sqrt((d0.X-q.X)^2+(d0.Z-q.Z)^2)
if d<C0-0.4 then C0,j1=d,b0 end
if not m4 and not G8 and b0-yd>=0.14 and
((xd-q).Magnitude>1.5 or b0-j1>=0.14) then M4(d0,q,b0) end
end
c1=d0
local zd=b0-H4>He or b0-j1>0.38
local H8=F8 or m4 or G8 or zd
if F8 or m4 then
if m4 then l4.mark(E1,true) end
y0.tokenTurn()
end
if zd and not (F8 or m4 or G8) then l4.mark(E1,false) end
local l7
if H8 or b0>=wd then
wd=b0+0.05
if y0.step(K0,s0,g1,H8 and E1 or nil) then break end
l7=y0.preferred
end
if not H8 and l7 and l7[1]~=E1 then
E8(l7[1],l7[2],true)
elseif H8 then
local t,n,p=e8(s0,g1,E1)
if not t then
n0(x0,"["..I0.."] Đang di chuyển trong ruộng")
y0.patrol(K0,s0,g1)
break
end
E8(t,n,p)
elseif not Fa and b0>=Ga then
Ga=b0+0.1
local t,n,p=e8(s0,g1,E1)
if t and p then E8(t,n,p) end
end
end
end
end)
d4.MouseButton1Click:Connect(o8)
a0.connect(v2.InputBegan,function(i, gp)
if not a0.scriptEnabled or gp or v2:GetFocusedTextBox() then return end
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
local function p3(x,y,w,t,c,og)
local b=x7(Q1,u(x,y),u(w,17),t)
b.BackgroundTransparency=1;b.TextSize=11;b.TextColor3=c or e0[6]
b.TextXAlignment=og and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
return b
end
local v4={}
for i,x in ipairs({9,254}) do
local z0=r1(x,7,237,62)
G0(z0,6)
a0.shade(z0,4,7,70)
a0.rim(z0,0.7)
local a1=p3(x+8,29,32,i==1 and "🍯" or "🕒",e0[2])
a1.TextSize=23
for j,o0 in ipairs(i==1 and {"Honey 60 phút","Trung bình / giờ","Balloon trung bình"} or {"Honey hiện có","Honey cả phiên","Thời gian chạy"}) do
local y=12+17*(j-1)
p3(x+42,y,110,o0)
v4[#v4+1]=p3(x+150,y,79,"—",(j==3 and e0[2] or I8),true)
end
end
local K8,Ha={},{}
for i,y in ipairs({76,170}) do
local bg=r1(9,y,482,89,e0[1])
G0(bg,6)
p3(18,y+2,225,i==1 and "HONEY / SEC" or "BALO TRUNG BÌNH  %",i==1 and I8 or J8)
Ha[i]=p3(245,y+2,237,"",nil,true)
for k=0,2 do
local M0=r1(18,y+21+24*k,464,1,e0[5])
M0.BackgroundTransparency=0.45
end
for j,c0 in ipairs({"−60p","−45p","−30p","−15p","Hiện tại"}) do
p3(j==5 and 422 or 18+116*(j-1),y+70,60,c0,nil,j==5)
end
K8[i]={}
end
local Z5=1
function a0.resizePlots()
Z5=1+(a0.eco or 0)
local u3=120/Z5
for i=1,2 do
local J0=K8[i]
for j=#J0,u3+1,-1 do
J0[j].b:Destroy()
J0[j]=nil
end
for j=1,#J0 do
local v1=J0[j]
local x=math.floor((j-1)*464/u3)
v1.b.Position=u(18+x,145+(i-1)*94)
v1.w=math.floor(j*464/u3)-x
v1.h=nil
end
end
end
local function F7(t)
return string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,math.floor(t)%60)
end
local L2=a0.formatAmount
local L8={}
for i=1,120 do L8[i]={id=-1} end
local W0=os.clock()
local X0,Ad,Bd=W0,0,W0
local g5=v7:FindFirstChild("Honey")
local c1=g5 and g5.Value
local Ia,Cd,f1=0,0,0
local J1,Dd,b1,B1,Ja={},{},1,0,0
local function qg(id)
local m7=0
for _,b in ipairs(L8) do
if b.id>=0 and b.id>id-120 then m7=math.max(m7,b.gain/b.time) end
end
n0(Ha[1],"Đỉnh  "..L2(m7).."/s")
n0(Ha[2],"100%")
local u3=120/Z5
for j=1,u3 do
local F5,Ed,Ka=0,0,0
for k=1,Z5 do
local n=id-120+(j-1)*Z5+k
local b=L8[n%120+1]
if n>=0 and b.id==n then
F5=math.max(F5,b.gain/b.time)
Ed+=b.fill
Ka+=b.time
end
end
for i=1,2 do
local r=i==1 and (m7>0 and F5/m7 or 0) or (Ka>0 and Ed/Ka or 0)
local v1=K8[i][j]
if not v1 then
local x=math.floor((j-1)*464/u3)
local w=math.floor(j*464/u3)-x
local A0=r1(18+x,145+(i-1)*94,w,0,J8)
A0.AnchorPoint=Vector2.new(0,1)
v1={b=A0,w=w}
K8[i][j]=v1
end
local h=r>0 and math.max(1,math.floor(r*48+0.5)) or 0
if v1.h~=h then
v1.b.Size=u(v1.w,h)
v1.h=h
v1.b.BackgroundColor3=i==1 and (r>=0.7 and I8 or J8) or (r>=0.85 and mg or r>=0.55 and I8 or J8)
end
end
end
end
function a0.updateStats(B4)
local b0=os.clock()
local dt=b0-X0
if dt<1 and not B4 then return end
local M8=b0-W0
local id=math.max(0,math.ceil(M8/30)-1)
if dt>=1 then
X0=b0
if not g5 or not g5.Parent then g5=v7:FindFirstChild("Honey") end
local E0=g5 and g5.Value
local n7=E0 and c1 and math.max(0,E0-c1) or 0
c1=E0
Ia+=n7
while B1>0 and b0-J1[b1]>=3600 do
Ja-=Dd[b1]
b1=b1%3601+1
B1-=1
end
if n7>0 then
local Fd=(b1+B1-1)%3601+1
J1[Fd]=b0;Dd[Fd]=n7
B1+=1;Ja+=n7
end
local b=L8[id%120+1]
if b.id~=id then b.id=id;b.gain=0;b.fill=0;b.time=0 end
b.time+=dt;b.gain+=n7
local Gd=d6.Value
if Gd>0 then b.fill+=math.clamp(y4.Value/Gd,0,1)*dt end
if b0>=Bd then
Bd=b0+15
local d0=m0:FindFirstChild("SpawnPos")
if d0 and d0.Value and (d0.Value.Position-x6).Magnitude>1 then
local ok,v=pcall(wc,d0.Value.Position)
if ok and v and v>0 then Cd+=v;f1+=1 end
end
end
end
if a0.minimized or a0.activeTab~="stats" then return end
n0(v4[4],L2(c1))
n0(v4[5],L2(c1 and Ia))
n0(v4[6],F7(M8))
if B4 or b0>=Ad then
Ad=b0+5*Z5
n0(v4[1],L2(c1 and Ja))
n0(v4[2],L2(c1 and M8>0 and Ia*3600/M8 or nil))
n0(v4[3],L2(f1>0 and Cd/f1 or nil))
qg(id)
end
end
end
Y3="Settings"
local o7="bss_field_v3_"..tostring(m0.UserId)..".json"
local N8=false
function a0.sameData(a,b)
if a==b then return true end
if type(a)~="table" or type(b)~="table" then return false end
for k,v in pairs(a) do if not a0.sameData(v,b[k]) then return false end end
for k in pairs(b) do if a[k]==nil then return false end end
return true
end
local function La(q9)
if N8 and not q9 then return false end
g0.hold=g0.hold or 0.18
if not writefile then return false end
local p0={version=3,themeName=a0.themeName,userId=m0.UserId,autoQuest=a0.autoQuest==true,peakPollen=a0.peakPollen,peakHoney=a0.peakHoney,walkSpeed=a0.walkSpeed,jumpPower=a0.jumpPower,speedOn=a0.speedOn,jumpOn=a0.jumpOn,outsideOnly=a0.outsideOnly==true,
autoSp=D7,autoDig=a0.digEnabled,
questChoices=table.clone(a0.questChoices),selectedField=N1[1],discovered=table.clone(m1.extra),tokenPriority={},misc=table.clone(g0),panel=a0.farmPanel}
for _,t in ipairs(a4) do p0.tokenPriority[t.id]=t.priority end
local ok,V2=pcall(function()
if a0.sameData(p0,a0.savedData) and isfile and isfile(o7) then return end
local M1=P8:JSONEncode(p0)
writefile(o7,M1)
a0.savedData=P8:JSONDecode(M1)
end)
if not ok then warn(V2) end
return ok
end
local function rg()
if not readfile or not isfile then return nil end
local ok,p0=pcall(function()
local S0=isfile(o7) and o7 or (isfile("bss_field_v2.json") and "bss_field_v2.json" or "bss_settings.json")
if isfile(S0) then
local M1=readfile(S0)
local Hd=P8:JSONDecode(M1)
if S0==o7 then a0.savedData=Hd end
return Hd
end
end)
if not ok then error(p0,0) end
if p0~=nil and type(p0)~="table" then error("Invalid settings",0) end
if p0 and p0.userId and p0.userId~=m0.UserId then return nil end
return p0
end
local function sg(p0)
if not p0 then return false end
a0.applyTheme(p0.themeName)
local function Id(x,i2,tg)
return type(x)=="number" and math.clamp(x,1,tg) or i2
end
a0.walkSpeed=Id(p0.walkSpeed,a0.walkSpeed,a6.maxWalkSpeed)
a0.jumpPower=Id(p0.jumpPower,a0.jumpPower,a6.maxJumpPower)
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
for k,J3 in pairs(ui.set) do J3(p7[k]==true or (k=="air" and p7.air==nil)) end
for k,m6 in pairs(ui.boxes) do m6(p7[k]) end
te(p0.autoSp==true)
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
if Z0[p0.selectedField] then table.insert(N1,p0.selectedField) end
for c0,b in pairs(A7) do b.BackgroundColor3=c0==N1[1] and Z3 or o2 end
if type(p0.discovered)=="table" then
for id,c0 in pairs(p0.discovered) do
if type(c0)=="string" and #c0<=32 then m1.insert(id,c0,false,true) end
end
end
if type(p0.tokenPriority)=="table" then
for _,b in ipairs(r2:GetChildren()) do
if not b:IsA("TextButton") then continue end
local t=a4[b.LayoutOrder]
if t and type(p0.tokenPriority[t.id])=="boolean" then
t.priority=p0.tokenPriority[t.id]
b6[t.id]=t.priority or nil
b.BackgroundColor3=t.priority and Z3 or o2
end
end
end
local r4=p0.panel~="field"
a0.farmPanel=r4 and "token" or "field"
r2.Visible=r4;s2.Visible=not r4
B2.BackgroundColor3=r4 and r7 or o2
C2.BackgroundColor3=r4 and o2 or s7
S7=true
y0.reset()
return true
end
do
local u=UDim2.fromOffset
do
local j0="BeeFieldRenderMode61"
local t2=d1(G1,u(18,6),u(222,30),"Render + RAM  ▾")
t2.TextSize=13
local P1=workspace:GetAttribute(j0)
local function y2(l3)
a0.eco=l3
if a0.resizePlots then a0.resizePlots() end
t2.Text="Render + RAM  ·  Mức "..l3.."  •  Đã khóa"
t2.Active=false
t2.AutoButtonColor=false
end
if P1 then
y2(P1)
else
local l0=Instance.new("Frame",G1)
a0.renderMenu=l0
l0.Position=u(10,38);l0.Size=u(476,222)
l0.ZIndex=55;l0.BorderSizePixel=0;l0.Active=true;l0.Visible=false
G0(l0);a0.shade(l0,7,1,78);a0.rim(l0,0.42)
local o6=w1(l0,14,6,450,25,"Chọn một mức • Chỉ khôi phục khi rời game rồi vào lại",true)
o6.ZIndex=56
local w2={}
local p1
local i4=d1(l0,u(246,176),u(216,34),"Áp dụng")
local f4=d1(l0,u(14,176),u(218,34),"Đóng")
i4.ZIndex=56;f4.ZIndex=56
local function Ma(i)
p1=i
for j,b in ipairs(w2) do b.BackgroundColor3=j==i and e0[3] or e0[4] end
i4.Text=i and ("Xác nhận mức "..i) or "Chọn mức trước"
i4.BackgroundColor3=i and e0[3] or e0[5]
end
for i,t in ipairs({"1   •   Nhẹ     |     Giảm bóng, hậu kỳ và bộ nhớ Stats","2   •   Vừa     |     Giảm hạt, ánh sáng và cập nhật UI","3   •   Mạnh     |     Tối giản hiệu ứng, vẫn nhìn thấy game"}) do
local b=d1(l0,u(14,32+46*(i-1)),u(448,40),t)
b.ZIndex=56;b.TextSize=13
w2[i]=b
b.Activated:Connect(function() Ma(i) end)
end
local function ug(l3)
local Na=game:GetService("Lighting")
local function Oa(v)
if v:IsA("PostEffect") then v.Enabled=false end
end
Na.GlobalShadows=false
for _,v in ipairs(Na:GetChildren()) do Oa(v) end
Na.ChildAdded:Connect(Oa)
if l3>=2 then
local function Jd(v)
if v:IsA("ParticleEmitter") then
if l3==3 then v.Enabled=false;v:Clear()
elseif v.Rate>8 then v.Rate=8 end
elseif v:IsA("Light") then
v.Shadows=false
elseif v:IsA("PostEffect") then
Oa(v)
elseif l3==3 and (v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles")) then
v.Enabled=false
end
end
workspace.DescendantAdded:Connect(Jd)
task.spawn(function()
local n=0
local function n8(A1)
for _,v in ipairs(A1:GetChildren()) do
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
t2.Activated:Connect(function()
if workspace:GetAttribute(j0) then return end
a0.themeMenu.Visible=false
Ma(nil)
l0.Visible=not l0.Visible
end)
f4.Activated:Connect(function() l0.Visible=false end)
i4.Activated:Connect(function()
if not p1 or workspace:GetAttribute(j0) then return end
local l3=p1
local ok,j2=pcall(ug,l3)
if not ok or not j2 then
o6.Text="Không áp dụng được mức "..l3..". Hãy chọn mức khác."
Ma(nil)
return
end
workspace:SetAttribute(j0,l3)
y2(l3)
l0.Visible=false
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
local Pa=d1(G1,u(254,6),u(224,30),"")
local l0=Instance.new("Frame",G1)
l0.Position=u(10,38)
l0.Size=u(476,222)
l0.ZIndex=50
l0.BorderSizePixel=0
l0.Active=true
l0.Visible=false
G0(l0)
a0.shade(l0,7,1,78);a0.rim(l0,0.42)
local M3={}
function a0.applyTheme(id)
if type(id)=="string" then
for i,t in ipairs(w4) do if t[1]==id then id=i;break end end
end
if type(id)~="number" or not w4[id] then id=1 end
l0.Visible=false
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
Z3,o2,r7,s7=p[3],p[4],p[3],p[3]
for g,M5 in pairs(a0.gradients) do
if g.Parent then g.Color=ColorSequence.new(p[M5[1]],p[M5[2]]) end
end
end
a0.theme=id
a0.themeName=w4[id][1]
Pa.Text="Màu giao diện  ·  "..w4[id][1].."  ▾"
Pa.TextSize=13
for i,b in ipairs(M3) do
b.Text=(i==id and "✓  " or "")..w4[i][1]
b.TextColor3=w4[i][2][8]
end
end
for i,V3 in ipairs(w4) do
local k=i-1
local b=d1(l0,u(10+k%2*232,12+math.floor(k/2)*68),u(224,60),"")
M3[i]=b
b.ZIndex=51
b.TextSize=15
local U2=Instance.new("Frame",l0)
U2.Size=b.Size
U2.Position=b.Position
U2.ZIndex=51
U2.BackgroundColor3=Color3.new(1,1,1)
U2.BorderSizePixel=0
G0(U2)
local Kd=a0.rim(U2,0.4)
Kd.Name="PreviewRim"
Kd.Color=V3[2][8]
b.ZIndex=52
b.BackgroundTransparency=1
local g=Instance.new("UIGradient",U2)
g.Color=ColorSequence.new(V3[2][1],V3[2][3])
g.Rotation=24
b.Activated:Connect(function() a0.applyTheme(i) end)
end
a0.themeMenu=l0
Pa.Activated:Connect(function()
if a0.renderMenu then a0.renderMenu.Visible=false end
l0.Visible=not l0.Visible
end)
a0.applyTheme(1)
end
w1(G1,18,40,460,24,"Chu kỳ Auto Dig (giây)     0.12 – 1.00")
local _,vg=a3(G1,u(435,225),u(40,20),false,function(v) g0.standalone=v end)
ui.set.standalone=vg
local Sa=w7(G1,u(372,38),u(106,28),"0.20")
ui.boxes.delay=function(v)
g0.delay=math.clamp(tonumber(v) or g0.delay,0.12,1)
Sa.Text=string.format("%.2f",g0.delay)
end
ui.boxes.delay(g0.delay)
Sa.FocusLost:Connect(function() ui.boxes.delay(Sa.Text) end)
w1(G1,18,76,400,22,"Cannon + Dù  •  Đi ruộng và về tổ")
local _,T6=a3(G1,u(435,77),u(40,20),true,function(on) g0.air=on end)
ui.set.air=T6
w1(G1,18,106,400,22,"Speed chỉ ngoài field")
local _,wg=a3(G1,u(435,107),u(40,20),false,function(on)
a0.outsideOnly=on
a0.syncMovement()
end)
a0.setOutsideOnly=wg
local Ld=d1(G1,u(18,140),u(222,38),"Lưu cấu hình")
Ld.BackgroundColor3=Z3
local xg=d1(G1,u(254,140),u(224,38),"Áp dụng bản đã lưu")
local m3=w1(G1,18,192,466,25,"",true)
w1(G1,18,223,404,22,"Cho phép né khi tắt Auto Farm")
local Md=w1(G1,18,245,465,21,"",true)
Md.TextSize=11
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
Ld.Activated:Connect(function()
local Od=La(true)
if Od then N8=false end
m3.Text=Od and "Đã lưu cấu hình" or "Không ghi được tệp"
end)
xg.Activated:Connect(Nd)
Nd()
a0.movementReady=true
a0.syncMovement()
task.spawn(function()
local h1=game:GetService("Stats")
local o3
local function zg()
local Ta=h1:GetTotalMemoryUsageMb()
o3=o3 or Ta
if a0.minimized or a0.activeTab~="setting" then return end
local ok,Ua=pcall(function() return h1:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.LuaHeap) end)
local Ag=ok and Ua and Ua>0 and string.format("%.0f MB",Ua) or "—"
n0(Md,string.format("Roblox  %.0f MB (%+.0f)    •    Lua  %s    •    Instances  %d",Ta,Ta-o3,Ag,h1.InstanceCount))
end
while a0.scriptEnabled do
pcall(zg)
task.wait(10)
if a0.scriptEnabled and not N8 and not La() then m3.Text="Tự lưu thất bại" end
end
end)
end
a0.connect(h6.MouseButton1Click,function()
a0.minimized=not a0.minimized
a0.body.Visible=not a0.minimized
h6.Text=a0.minimized and "+" or "-"
a0.resumeUI=os.clock()+0.25
end)
y7.MouseButton1Click:Connect(function()
La()
a0.stopDig()
a0.scriptEnabled = false; a0.autoFarm = false
F1:Destroy()
end)
Z8.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(n5.Text); if not v then return end
a0.walkSpeed = math.clamp(v,1,a6.maxWalkSpeed); n5.Text = tostring(a0.walkSpeed)
a0.syncMovement("WalkSpeed")
end)
a9.MouseButton1Click:Connect(function()
if a0.minimized then return end
local v = tonumber(o5.Text); if not v then return end
a0.jumpPower = math.clamp(v,1,a6.maxJumpPower); o5.Text = tostring(a0.jumpPower)
a0.syncMovement("JumpPower")
end)
do
local N0={}
function a0.refreshLocate()
local Pd={}
local function s3(A0,Q0,x5)
if not A0 or not A0:IsA("BasePart") then return end
Pd[A0]=true
De(A0,Q0,x5)
end
if N0.vic then
local x5=Color3.fromRGB(255,124,144)
local Qd=j5:FindFirstChild("WaitingThorn")
if Qd then s3(Qd,"Vicious Thorn",x5)
else
for _,i3 in ipairs(x4:GetChildren()) do
if i3:IsA("Model") and i3.Name:lower():find("vicious") then
s3(G7(i3),"Vicious · Lv "..(i3.Name:match("%d+") or "?"),x5)
end
end
end
end
if N0.windy then
s3(u7:FindFirstChild("Windy"),"Windy · Lv "..(Ee() or "?"),Color3.fromRGB(103,202,255))
end
if N0.stickers then
local n=0
for _,A0 in ipairs(c6:GetChildren()) do
if A0.Name=="HiddenStickerPart" then
n+=1
s3(A0,"Sticker #"..n,Color3.fromRGB(255,197,88))
end
end
end
for A0 in pairs(a0.markers) do if not Pd[A0] then w5(A0) end end
end
local function Va(n1,j0)
local m3=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
n1.Activated:Connect(function()
if a0.minimized then return end
local on=not N0[j0]
N0[j0]=on or nil
n1.Thumb.BackgroundColor3=on and e0[1] or e0[2]
i5:Create(n1.Thumb,m3,{Position=UDim2.fromOffset(on and 27 or 3,3)}):Play()
i5:Create(n1,m3,{BackgroundColor3=on and e0[8] or e0[5]}):Play()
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
a0.connect(m0.CharacterAdded,function()
task.wait(0.1)
if not a0.scriptEnabled then return end
y0.reset()
a0.syncMovement()
end)
end
local ok,V2=pcall(W0)
Wa()
if not ok then
if O8 then O8:Destroy() end
local W3="BeeField ["..Y3.."] "..tostring(V2)
warn(W3)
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
b.Text=W3
b.Activated:Connect(function() l0:Destroy() end)
l0.Name="BeeFieldError"
l0:SetAttribute("BeeFieldManaged",true)
l0.ResetOnSpawn=false
end
end
