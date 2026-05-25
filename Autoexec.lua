-- ============================================
-- ROBLOX HACK MENU - AUTOEXEC SCRIPT
-- Executor'a koyup çalıştır, otomatik açılır
-- ============================================

wait(1) -- Oyun yükleninceye kadar bekle

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

print("⏳ Menu yükleniyor...")

-- ============================================
-- MENU AYARLARI
-- ============================================

local MenuConfig = {
    MainColor = Color3.fromRGB(25, 25, 35),
    AccentColor = Color3.fromRGB(0, 150, 255),
    WarningColor = Color3.fromRGB(255, 100, 0),
    SuccessColor = Color3.fromRGB(0, 255, 100),
    DangerColor = Color3.fromRGB(255, 50, 50),
    TextColor = Color3.fromRGB(255, 255, 255),
    Transparency = 0.1,
}

-- ============================================
-- DURUM YÖNETİCİ
-- ============================================

local Features = {
    Flying = false,
    Noclip = false,
    Speed = false,
}

-- ============================================
-- ANA MENU OBJELERİ
-- ============================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HackMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

-- Ana Çerçeve
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.Position = UDim2.new(0, 20, 0, 100)
MainFrame.Size = UDim2.new(0, 280, 0, 450)
MainFrame.BackgroundColor3 = MenuConfig.MainColor
MainFrame.BackgroundTransparency = MenuConfig.Transparency
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = MenuConfig.AccentColor

-- CornerRadius (Köşe yumuşatma)
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

-- Başlık
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "Title"
TitleLabel.Parent = MainFrame
TitleLabel.Position = UDim2.new(0, 0, 0, 0)
TitleLabel.Size = UDim2.new(1, 0, 0, 45)
TitleLabel.BackgroundColor3 = MenuConfig.AccentColor
TitleLabel.BackgroundTransparency = 0
TitleLabel.Text = "⚡ ROBLOX HACK MENU"
TitleLabel.TextColor3 = MenuConfig.TextColor
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.BorderSizePixel = 0

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleLabel

-- İçerik Konteyneri
local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "Content"
ContentFrame.Parent = MainFrame
ContentFrame.Position = UDim2.new(0, 12, 0, 55)
ContentFrame.Size = UDim2.new(1, -24, 1, -75)
ContentFrame.BackgroundTransparency = 1
ContentFrame.BorderSizePixel = 0

-- ============================================
-- FONKSİYONLAR
-- ============================================

-- Buton Oluşturma Fonksiyonu
local function CreateButton(name, position, callback)
    local Button = Instance.new("TextButton")
    Button.Name = name
    Button.Parent = ContentFrame
    Button.Position = position
    Button.Size = UDim2.new(1, 0, 0, 50)
    Button.BackgroundColor3 = MenuConfig.WarningColor
    Button.BackgroundTransparency = 0.2
    Button.Text = name
    Button.TextColor3 = MenuConfig.TextColor
    Button.TextSize = 14
    Button.Font = Enum.Font.Gotham
    Button.BorderSizePixel = 0
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 6)
    ButtonCorner.Parent = Button
    
    Button.MouseButton1Click:Connect(callback)
    
    Button.MouseEnter:Connect(function()
        Button.BackgroundTransparency = 0
        Button.TextSize = 15
    end)
    
    Button.MouseLeave:Connect(function()
        Button.BackgroundTransparency = 0.2
        Button.TextSize = 14
    end)
    
    return Button
end

-- Durum Güncelleyici
local function UpdateButtonText(button, featureName, state)
    if state then
        button.Text = "✓ " .. featureName .. " [AÇIK]"
        button.BackgroundColor3 = MenuConfig.SuccessColor
    else
        button.Text = "✗ " .. featureName .. " [KAPALI]"
        button.BackgroundColor3 = MenuConfig.DangerColor
    end
end

-- ============================================
-- ÖZELLIKLER - UÇMA
-- ============================================

local FlyButton = CreateButton("UÇMA [KAPALI]", UDim2.new(0, 0, 0, 0), function()
    Features.Flying = not Features.Flying
    
    if Features.Flying then
        UpdateButtonText(FlyButton, "UÇMA", true)
        
        -- Eski uçma objesini kaldır
        if Character:FindFirstChild("HumanoidRootPart") then
            local oldFly = Character.HumanoidRootPart:FindFirstChild("FlyVelocity")
            if oldFly then oldFly:Destroy() end
        end
        
        -- Yeni uçma vektörü oluştur
        local bv = Instance.new("BodyVelocity")
        bv.Name = "FlyVelocity"
        bv.Velocity = Vector3.new(0, 50, 0)
        bv.MaxForce = Vector3.new(0, math.huge, 0)
        bv.Parent = Character:WaitForChild("HumanoidRootPart")
    else
        UpdateButtonText(FlyButton, "UÇMA", false)
        
        -- Uçma vektörünü kaldır
        if Character:FindFirstChild("HumanoidRootPart") then
            local flyVelocity = Character.HumanoidRootPart:FindFirstChild("FlyVelocity")
            if flyVelocity then
                flyVelocity:Destroy()
            end
        end
    end
end)
UpdateButtonText(FlyButton, "UÇMA", Features.Flying)

-- ============================================
-- ÖZELLIKLER - NOCLIP
-- ============================================

local NoclipButton = CreateButton("NOCLIP [KAPALI]", UDim2.new(0, 0, 0, 60), function()
    Features.Noclip = not Features.Noclip
    UpdateButtonText(NoclipButton, "NOCLIP", Features.Noclip)
    
    if Features.Noclip then
        for _, part in pairs(Character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    else
        for _, part in pairs(Character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end)
UpdateButtonText(NoclipButton, "NOCLIP", Features.Noclip)

-- ============================================
-- ÖZELLIKLER - HIZ
-- ============================================

local SpeedButton = CreateButton("HIZ [KAPALI]", UDim2.new(0, 0, 0, 120), function()
    Features.Speed = not Features.Speed
    UpdateButtonText(SpeedButton, "HIZ", Features.Speed)
end)
UpdateButtonText(SpeedButton, "HIZ", Features.Speed)

-- ============================================
-- AYARLAR BUTONU
-- ============================================

local SettingsButton = CreateButton("⚙️ AYARLAR", UDim2.new(0, 0, 0, 180), function()
    print("Ayarlar açılıyor...")
end)

-- ============================================
-- KAPATMA BUTONU
-- ============================================

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "Close"
CloseButton.Parent = MainFrame
CloseButton.Position = UDim2.new(1, -40, 0, 7)
CloseButton.Size = UDim2.new(0, 32, 0, 32)
CloseButton.BackgroundColor3 = MenuConfig.DangerColor
CloseButton.Text = "✕"
CloseButton.TextColor3 = MenuConfig.TextColor
CloseButton.TextSize = 20
CloseButton.Font = Enum.Font.GothamBold
CloseButton.BorderSizePixel = 0

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- ============================================
-- LOOP - ÖZELLİKLERİ KONTROL ET
-- ============================================

RunService.Stepped:Connect(function()
    if not Character or not Character:FindFirstChild("HumanoidRootPart") then
        return
    end
    
    -- NOCLIP: Duvarlardan Geç
    if Features.Noclip then
        for _, part in pairs(Character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
    
    -- HIZ: Karakteri Hızlandır
    if Features.Speed then
        local humanoid = Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 50
        end
    else
        local humanoid = Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 16
        end
    end
end)

-- Karakter değiştiğinde güncelle
LocalPlayer.CharacterAdded:Connect(function(newCharacter)
    Character = newCharacter
    Humanoid = Character:WaitForChild("Humanoid")
    Features.Flying = false
    Features.Noclip = false
    Features.Speed = false
    UpdateButtonText(FlyButton, "UÇMA", false)
    UpdateButtonText(NoclipButton, "NOCLIP", false)
    UpdateButtonText(SpeedButton, "HIZ", false)
end)

print("✅ Roblox Hack Menu Yüklendi!")
print("💡 Tüm özellikler hazır!")
