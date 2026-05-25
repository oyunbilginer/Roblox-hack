-- ============================================
-- ROBLOX HACK MENU - ANA MENU SİSTEMİ
-- ============================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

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
MainFrame.Size = UDim2.new(0, 250, 0, 400)
MainFrame.BackgroundColor3 = MenuConfig.MainColor
MainFrame.BackgroundTransparency = MenuConfig.Transparency
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = MenuConfig.AccentColor

-- Başlık
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "Title"
TitleLabel.Parent = MainFrame
TitleLabel.Position = UDim2.new(0, 0, 0, 0)
TitleLabel.Size = UDim2.new(1, 0, 0, 40)
TitleLabel.BackgroundColor3 = MenuConfig.AccentColor
TitleLabel.BackgroundTransparency = 0
TitleLabel.Text = "⚡ ROBLOX HACK MENU"
TitleLabel.TextColor3 = MenuConfig.TextColor
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.BorderSizePixel = 0

-- İçerik Konteyneri
local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "Content"
ContentFrame.Parent = MainFrame
ContentFrame.Position = UDim2.new(0, 10, 0, 50)
ContentFrame.Size = UDim2.new(1, -20, 1, -60)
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
    Button.Size = UDim2.new(1, 0, 0, 45)
    Button.BackgroundColor3 = MenuConfig.WarningColor
    Button.BackgroundTransparency = 0.2
    Button.Text = name
    Button.TextColor3 = MenuConfig.TextColor
    Button.TextSize = 14
    Button.Font = Enum.Font.Gotham
    Button.BorderSizePixel = 1
    Button.BorderColor3 = MenuConfig.AccentColor
    
    Button.MouseButton1Click:Connect(callback)
    
    Button.MouseEnter:Connect(function()
        Button.BackgroundTransparency = 0
    end)
    
    Button.MouseLeave:Connect(function()
        Button.BackgroundTransparency = 0.2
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
        
        -- Uçma Vektörü Oluştur
        local bv = Instance.new("BodyVelocity")
        bv.Name = "FlyVelocity"
        bv.Velocity = Vector3.new(0, 50, 0)
        bv.MaxForce = Vector3.new(0, math.huge, 0)
        bv.Parent = Character:WaitForChild("HumanoidRootPart")
    else
        UpdateButtonText(FlyButton, "UÇMA", false)
        
        -- Uçma Vektörünü Kaldır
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

local NoclipButton = CreateButton("NOCLIP [KAPALI]", UDim2.new(0, 0, 0, 50), function()
    Features.Noclip = not Features.Noclip
    UpdateButtonText(NoclipButton, "NOCLIP", Features.Noclip)
end)
UpdateButtonText(NoclipButton, "NOCLIP", Features.Noclip)

-- ============================================
-- ÖZELLIKLER - HIZ
-- ============================================

local SpeedButton = CreateButton("HIZ [KAPALI]", UDim2.new(0, 0, 0, 100), function()
    Features.Speed = not Features.Speed
    UpdateButtonText(SpeedButton, "HIZ", Features.Speed)
end)
UpdateButtonText(SpeedButton, "HIZ", Features.Speed)

-- ============================================
-- KAPATMA BUTONU
-- ============================================

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "Close"
CloseButton.Parent = MainFrame
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.BackgroundColor3 = MenuConfig.DangerColor
CloseButton.Text = "✕"
CloseButton.TextColor3 = MenuConfig.TextColor
CloseButton.TextSize = 18
CloseButton.Font = Enum.Font.GothamBold
CloseButton.BorderSizePixel = 0

CloseButton.MouseButton1Click:Connect(function()
    MainFrame:Destroy()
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
    else
        for _, part in pairs(Character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
    
    -- HIZ: Karakteri Hızlandır
    if Features.Speed then
        local humanoid = Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 50 -- Normal hız: 16
        end
    else
        local humanoid = Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 16
        end
    end
end)

print("✅ Roblox Hack Menu Yüklendi! / Menu Loaded!")
