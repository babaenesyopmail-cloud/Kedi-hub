-- 1. Setup & ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999

-- MOBİL UYUMLU KÜÇÜK AÇMA BUTONU (Minimal)
local OpenButton = Instance.new("TextButton")
OpenButton.Parent = ScreenGui
OpenButton.Size = UDim2.new(0, 50, 0, 50)
OpenButton.Position = UDim2.new(0, 12, 0.5, -25)
OpenButton.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
OpenButton.Text = "🐱"
OpenButton.TextColor3 = Color3.new(1, 1, 1)
OpenButton.TextSize = 20
OpenButton.Visible = true
Instance.new("UICorner", OpenButton).CornerRadius = UDim.new(0, 25)
local OpenStroke = Instance.new("UIStroke", OpenButton)
OpenStroke.Color = Color3.fromRGB(180, 180, 200)
OpenStroke.Thickness = 1

-- 2. YÜKLEME EKRANI (Kedi temalı)
local SplashScreen = Instance.new("ImageLabel", ScreenGui)
SplashScreen.Size = UDim2.new(0, 280, 0, 330)
SplashScreen.Position = UDim2.new(0.5, -140, 0.5, -165)
SplashScreen.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
SplashScreen.Image = "rbxassetid://6031094979" -- Kedi görseli
SplashScreen.Visible = false
Instance.new("UICorner", SplashScreen).CornerRadius = UDim.new(0, 14)
local SplashGlow = Instance.new("UIStroke", SplashScreen)
SplashGlow.Thickness = 1.5
SplashGlow.Color = Color3.fromRGB(200, 180, 220)

local SplashTitle = Instance.new("TextLabel", SplashScreen)
SplashTitle.Size = UDim2.new(1, 0, 0, 40)
SplashTitle.Position = UDim2.new(0, 0, 0.25, 0)
SplashTitle.BackgroundTransparency = 1
SplashTitle.Text = "🐱 Kedi Hub"
SplashTitle.TextColor3 = Color3.fromRGB(230, 220, 250)
SplashTitle.Font = Enum.Font.GothamMedium
SplashTitle.TextSize = 22

local SplashSub = Instance.new("TextLabel", SplashScreen)
SplashSub.Size = UDim2.new(1, 0, 0, 20)
SplashSub.Position = UDim2.new(0, 0, 0.38, 0)
SplashSub.BackgroundTransparency = 1
SplashSub.Text = "Yükleniyor..."
SplashSub.TextColor3 = Color3.fromRGB(180, 170, 200)
SplashSub.Font = Enum.Font.Gotham
SplashSub.TextSize = 11

local BarBackground = Instance.new("Frame", SplashScreen)
BarBackground.Size = UDim2.new(0, 200, 0, 4)
BarBackground.Position = UDim2.new(0.5, -100, 0.48, 0)
BarBackground.BackgroundColor3 = Color3.fromRGB(50, 45, 60)
Instance.new("UICorner", BarBackground).CornerRadius = UDim.new(0, 2)

local BarFill = Instance.new("Frame", BarBackground)
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Color3.fromRGB(200, 180, 220)
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(0, 2)

-- 3. ANA MENÜ ÇERÇEVESİ (Kedi arka plan)
local MainFrame = Instance.new("ImageLabel")
MainFrame.Parent = ScreenGui
MainFrame.Name = "MainFrame"
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
MainFrame.Size = UDim2.new(0, 280, 0, 330)
MainFrame.Position = UDim2.new(0.5, -140, 0.5, -165)
MainFrame.Image = "rbxassetid://6031094979" -- Aynı kedi
MainFrame.ScaleType = Enum.ScaleType.Crop
MainFrame.Active = true
MainFrame.Visible = false
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)
local Glow = Instance.new("UIStroke", MainFrame)
Glow.Thickness = 1.5
Glow.Color = Color3.fromRGB(200, 180, 220)

-- Sürükleme sistemi
local UserInputService = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos
local function update(input)
local delta = input.Position - dragStart
MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
MainFrame.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = MainFrame.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then dragging = false end
end)
end
end)
MainFrame.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)
UserInputService.InputChanged:Connect(function(input)
if input == dragInput and dragging then update(input) end
end)

-- Renk döngüsü
task.spawn(function()
while task.wait(0.05) do
for i = 0, 1, 0.01 do
local color = Color3.fromHSV(0.75 + i*0.05, 0.4, 0.9)
Glow.Color = color
SplashGlow.Color = color
task.wait(0.02)
end
end
end)

OpenButton.Activated:Connect(function()
OpenButton.Visible = false
SplashScreen.Visible = true
BarFill.Size = UDim2.new(0, 0, 1, 0)
for i = 1, 100 do
BarFill.Size = UDim2.new(i/100, 0, 1, 0)
if i == 30 then SplashSub.Text = "Modüller yükleniyor..."
elseif i == 70 then SplashSub.Text = "Arayüz hazırlanıyor..."
elseif i == 90 then SplashSub.Text = "Tamamlanıyor..." end
task.wait(0.008)
end
SplashScreen.Visible = false
MainFrame.Visible = true
end)

-- 4. Üst Bar
local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundTransparency = 1

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🐱 Kedi Hub"
Title.TextColor3 = Color3.fromRGB(230, 220, 250)
Title.Font = Enum.Font.GothamMedium
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseButton = Instance.new("TextButton", TopBar)
CloseButton.Size = UDim2.new(0, 26, 0, 26)
CloseButton.Position = UDim2.new(1, -34, 0, 7)
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 70, 70)
CloseButton.Text = "✕"
CloseButton.TextColor3 = Color3.new(1, 1, 1)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 13
CloseButton.Activated:Connect(function()
MainFrame.Visible = false
OpenButton.Visible = true
end)
Instance.new("UICorner", CloseButton).CornerRadius = UDim.new(0, 6)

-- 5. SEKMELER
local TabBar = Instance.new("Frame", MainFrame)
TabBar.Size = UDim2.new(1, 0, 0, 32)
TabBar.Position = UDim2.new(0, 0, 0, 40)
TabBar.BackgroundTransparency = 1

local Tab1Btn = Instance.new("TextButton", TabBar)
Tab1Btn.Size = UDim2.new(0.44, 0, 1, 0)
Tab1Btn.Position = UDim2.new(0.04, 0, 0, 0)
Tab1Btn.BackgroundColor3 = Color3.fromRGB(60, 50, 80)
Tab1Btn.Text = "Ana Menü"
Tab1Btn.TextColor3 = Color3.new(1, 1, 1)
Tab1Btn.Font = Enum.Font.GothamMedium
Tab1Btn.TextSize = 11
Instance.new("UICorner", Tab1Btn).CornerRadius = UDim.new(0, 6)

local Tab2Btn = Instance.new("TextButton", TabBar)
Tab2Btn.Size = UDim2.new(0.44, 0, 1, 0)
Tab2Btn.Position = UDim2.new(0.52, 0, 0, 0)
Tab2Btn.BackgroundColor3 = Color3.fromRGB(30, 25, 45)
Tab2Btn.Text = "Performans"
Tab2Btn.TextColor3 = Color3.fromRGB(180, 170, 190)
Tab2Btn.Font = Enum.Font.GothamMedium
Tab2Btn.TextSize = 11
Instance.new("UICorner", Tab2Btn).CornerRadius = UDim.new(0, 6)

-- 6. SAYFALAR
local Page1 = Instance.new("ScrollingFrame", MainFrame)
Page1.Size = UDim2.new(1, 0, 1, -82)
Page1.Position = UDim2.new(0, 0, 0, 82)
Page1.BackgroundTransparency = 1
Page1.ScrollBarThickness = 2
Page1.CanvasSize = UDim2.new(0, 0, 0, 500) -- artırıldı

local Page2 = Instance.new("ScrollingFrame", MainFrame)
Page2.Size = UDim2.new(1, 0, 1, -82)
Page2.Position = UDim2.new(0, 0, 0, 82)
Page2.BackgroundTransparency = 1
Page2.Visible = false
Page2.ScrollBarThickness = 2
Page2.CanvasSize = UDim2.new(0, 0, 0, 120)

local List1 = Instance.new("UIListLayout", Page1)
List1.SortOrder = Enum.SortOrder.LayoutOrder
List1.Padding = UDim.new(0, 6)
List1.HorizontalAlignment = Enum.HorizontalAlignment.Center

local List2 = Instance.new("UIListLayout", Page2)
List2.SortOrder = Enum.SortOrder.LayoutOrder
List2.Padding = UDim.new(0, 6)
List2.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- Buton oluşturma
local function createMenuButton(text, color, order, parent)
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 248, 0, 38)
btn.BackgroundColor3 = color
btn.BackgroundTransparency = 0.25
btn.Text = text
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamMedium
btn.TextSize = 11
btn.LayoutOrder = order
btn.Parent = parent
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
local stroke = Instance.new("UIStroke", btn)
stroke.Color = Color3.fromRGB(180, 160, 200)
stroke.Thickness = 0.8
stroke.Transparency = 0.5
return btn
end

-- Sekme geçişleri
Tab1Btn.Activated:Connect(function()
Page1.Visible = true; Page2.Visible = false
Tab1Btn.BackgroundColor3 = Color3.fromRGB(60, 50, 80)
Tab1Btn.TextColor3 = Color3.new(1, 1, 1)
Tab2Btn.BackgroundColor3 = Color3.fromRGB(30, 25, 45)
Tab2Btn.TextColor3 = Color3.fromRGB(180, 170, 190)
end)
Tab2Btn.Activated:Connect(function()
Page1.Visible = false; Page2.Visible = true
Tab1Btn.BackgroundColor3 = Color3.fromRGB(30, 25, 45)
Tab1Btn.TextColor3 = Color3.fromRGB(180, 170, 190)
Tab2Btn.BackgroundColor3 = Color3.fromRGB(60, 50, 80)
Tab2Btn.TextColor3 = Color3.new(1, 1, 1)
end)

-- ==================== SAYFA 1 (HİLELER) ====================
local HomelanderButton = createMenuButton("Homelander Scripti", Color3.fromRGB(140, 40, 80), 1, Page1)
HomelanderButton.Activated:Connect(function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/giobolqv1/homelander-by-GioBolqv1-/refs/heads/main/homelander.lua"))()
HomelanderButton.Text = "✅ Homelander Aktif"
HomelanderButton.BackgroundColor3 = Color3.fromRGB(70, 150, 70)
end)

local InvincibleFlyButton = createMenuButton("🚀 İnvincible Uçma", Color3.fromRGB(40, 100, 160), 2, Page1)
InvincibleFlyButton.Activated:Connect(function()
loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-invincible-fly-V2-218724"))()
InvincibleFlyButton.Text = "✅ Uçuş Aktif"
InvincibleFlyButton.BackgroundColor3 = Color3.fromRGB(70, 150, 70)
end)

local InfiniteJumpEnabled = false
local JumpButton = createMenuButton("Sonsuz Zıplama: KAPALI", Color3.fromRGB(50, 130, 110), 3, Page1)
JumpButton.Activated:Connect(function()
InfiniteJumpEnabled = not InfiniteJumpEnabled
JumpButton.Text = InfiniteJumpEnabled and "Sonsuz Zıplama: AÇIK" or "Sonsuz Zıplama: KAPALI"
JumpButton.BackgroundColor3 = InfiniteJumpEnabled and Color3.fromRGB(180, 60, 60) or Color3.fromRGB(50, 130, 110)
end)
game:GetService("UserInputService").JumpRequest:Connect(function()
if InfiniteJumpEnabled then
local char = game:GetService("Players").LocalPlayer.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum then hum:ChangeState("Jumping") end
end
end)

local SpeedButton = createMenuButton("Hızı 2x Yap", Color3.fromRGB(40, 90, 180), 4, Page1)
SpeedButton.Activated:Connect(function()
local char = game.Players.LocalPlayer.Character
if char and char:FindFirstChild("Humanoid") then char.Humanoid.WalkSpeed = 32 end
end)

local Flying = false
local FlySpeed = 60
local BodyVelocity, BodyGyro
local FlyButton = createMenuButton("Uçuş (Baktığın Yere)", Color3.fromRGB(160, 100, 40), 5, Page1)
FlyButton.Activated:Connect(function()
Flying = not Flying
local p = game.Players.LocalPlayer
local char = p.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if Flying then
FlyButton.Text = "⏹ Uçuşu Durdur"
FlyButton.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
if root and hum then
hum.PlatformStand = true
hum:ChangeState(Enum.HumanoidStateType.Physics)
BodyVelocity = Instance.new("BodyVelocity", root)
BodyVelocity.MaxForce = Vector3.new(1/0, 1/0, 1/0)
BodyGyro = Instance.new("BodyGyro", root)
BodyGyro.MaxTorque = Vector3.new(1/0, 1/0, 1/0)
BodyGyro.D = 100
end
task.spawn(function()
while Flying and root and BodyVelocity and BodyGyro and hum do
local cam = workspace.CurrentCamera.CFrame
local moveDirection = hum.MoveDirection
BodyGyro.CFrame = cam
if moveDirection.Magnitude > 0 then
local camLook = cam.LookVector
local camRight = cam.RightVector
local localMove = cam:VectorToObjectSpace(moveDirection)
local finalDirection = (camLook * -localMove.Z) + (camRight * localMove.X)
if finalDirection.Magnitude > 0 then
BodyVelocity.Velocity = finalDirection.Unit * FlySpeed
end
else
BodyVelocity.Velocity = Vector3.new(0, 0.1, 0)
end
task.wait()
end
end)
else
FlyButton.Text = "Uçuş (Baktığın Yere)"
FlyButton.BackgroundColor3 = Color3.fromRGB(160, 100, 40)
if hum then
hum.PlatformStand = false
hum:ChangeState(Enum.HumanoidStateType.GettingUp)
end
if BodyVelocity then BodyVelocity:Destroy() end
if BodyGyro then BodyGyro:Destroy() end
end
end)

local NoclipEnabled = false
local NoclipButton = createMenuButton("Duvarlardan Geçme: KAPALI", Color3.fromRGB(120, 40, 160), 6, Page1)
NoclipButton.Activated:Connect(function()
NoclipEnabled = not NoclipEnabled
NoclipButton.Text = NoclipEnabled and "Duvarlardan Geçme: AÇIK" or "Duvarlardan Geçme: KAPALI"
NoclipButton.BackgroundColor3 = NoclipEnabled and Color3.fromRGB(180, 60, 60) or Color3.fromRGB(120, 40, 160)
end)
game:GetService("RunService").Stepped:Connect(function()
if NoclipEnabled then
local char = game.Players.LocalPlayer.Character
if char then
for _, child in pairs(char:GetChildren()) do
if child:IsA("BasePart") then child.CanCollide = false end
end
end
end
end)

local OverdriveButton = createMenuButton("⚡ Overdrive MM2", Color3.fromRGB(160, 40, 180), 7, Page1)
OverdriveButton.Activated:Connect(function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/gagroblo/murdermystery2/refs/heads/main/overdrive"))()
OverdriveButton.Text = "✅ Overdrive Aktif"
OverdriveButton.BackgroundColor3 = Color3.fromRGB(70, 150, 70)
end)

local BrainrotButton = createMenuButton("🧠 Steal a Brainrot", Color3.fromRGB(200, 110, 30), 8, Page1)
BrainrotButton.Activated:Connect(function()
loadstring(game:HttpGet("https://orrxl4-protector.com/api/raw?id=o49525j9"))()
BrainrotButton.Text = "✅ Brainrot Aktif"
BrainrotButton.BackgroundColor3 = Color3.fromRGB(70, 150, 70)
end)

-- ===== YENİ EKLENEN BUTONLAR =====
local MuscleButton = createMenuButton("💪 Muscle Legends FELIPEHUB", Color3.fromRGB(200, 120, 50), 9, Page1)
MuscleButton.Activated:Connect(function()
loadstring(game:HttpGet("https://rawscripts.net/raw/Muscle-Legends-FELIPEHUB-no-key-credits-Tokattk-41194"))()
MuscleButton.Text = "✅ Muscle Legends Aktif"
MuscleButton.BackgroundColor3 = Color3.fromRGB(70, 150, 70)
end)

local AimbotButton = createMenuButton("🎯 Aimbot + ESP", Color3.fromRGB(30, 150, 200), 10, Page1)
AimbotButton.Activated:Connect(function()
loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Universal-Keyless-Advanced-Aimbot-And-Esp-Gui-90617"))()
AimbotButton.Text = "✅ Aimbot+ESP Aktif"
AimbotButton.BackgroundColor3 = Color3.fromRGB(70, 150, 70)
end)
-- =================================

-- ==================== SAYFA 2 (PERFORMANS) ====================
local LagReduceButton = createMenuButton("Grafikleri Düşür / Lag Kapat", Color3.fromRGB(30, 120, 120), 1, Page2)
LagReduceButton.Activated:Connect(function()
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
if workspace:FindFirstChildOfClass("Terrain") then
local terrain = workspace:FindFirstChildOfClass("Terrain")
terrain.WaterWaveSize = 0
terrain.WaterWaveSpeed = 0
terrain.WaterReflectance = 0
terrain.WaterDetailSize = 0
end
local lighting = game:GetService("Lighting")
lighting.GlobalShadows = false
pcall(function() lighting.Blur:Destroy() end)
pcall(function() lighting.Atmosphere:Destroy() end)
for _, v in pairs(workspace:GetDescendants()) do
if v:IsA("Texture") or v:IsA("Decal") then
v:Destroy()
elseif v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Sparkles") then
v.Enabled = false
elseif v:IsA("PostEffect") then
v.Enabled = false
elseif v:IsA("BasePart") then
v.Material = Enum.Material.SmoothPlastic
v.Reflectance = 0
end
end
LagReduceButton.Text = "✅ Grafikler Sıfırlandı"
LagReduceButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
end)

