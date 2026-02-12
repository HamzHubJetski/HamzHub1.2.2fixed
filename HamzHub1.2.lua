local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

getgenv().Config = {
    FruitESP = false, MobESP = false, PlayerESP = false,
    Fly = false, FlyHSpeed = 50, FlyVSpeed = 0,
    Speed = 16, InfJump = false, NoClip = false
}

-- LOADING SCREEN (sama, bagus)
local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Name = "HamzLoading"
LoadingGui.Parent = game:GetService("CoreGui")
LoadingGui.ResetOnSpawn = false
LoadingGui.DisplayOrder = 999

local LoadingFrame = Instance.new("Frame")
LoadingFrame.Parent = LoadingGui
LoadingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
LoadingFrame.BorderSizePixel = 0
LoadingFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
LoadingFrame.Size = UDim2.new(0, 350, 0, 180)
LoadingFrame.ClipsDescendants = true

local LoadingCorner = Instance.new("UICorner")
LoadingCorner.CornerRadius = UDim.new(0, 16)
LoadingCorner.Parent = LoadingFrame

local Title = Instance.new("TextLabel")
Title.Parent = LoadingFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0.5, 0, 0.25, 0)
Title.Size = UDim2.new(1, -20, 0.4, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "🟡 HamzHub Is loading..."
Title.TextColor3 = Color3.fromRGB(255, 200, 0)
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Center

local ProgressFrame = Instance.new("Frame")
ProgressFrame.Parent = LoadingFrame
ProgressFrame.AnchorPoint = Vector2.new(0.5, 0.5)
ProgressFrame.BackgroundColor3 = Color3.fromRGB(50,50,50)
ProgressFrame.BorderSizePixel = 0
ProgressFrame.Position = UDim2.new(0.5, 0, 0.7, 0)
ProgressFrame.Size = UDim2.new(0.85, 0, 0, 25)

local ProgressBar = Instance.new("Frame")
ProgressBar.Parent = ProgressFrame
ProgressBar.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
ProgressBar.BorderSizePixel = 0
ProgressBar.Size = UDim2.new(0, 0, 1, 0)

local LoadTween = TweenService:Create(ProgressBar, TweenInfo.new(3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 1, 0)})
LoadTween:Play()

task.spawn(function()
    LoadTween.Completed:Wait()
    if LoadingGui then LoadingGui:Destroy() end
end)

task.wait(0.5)

-- Kavo UI
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("🟡 HamzHub v2.3 | Blox Fruits Fixed", "DarkTheme")

Library:Notify("🟡 HamzHub Loaded! Tap Mini Button or RightShift", 5)

-- MINI BUTTON (sama, sudah OK)
local MiniGui = Instance.new("ScreenGui")
MiniGui.Name = "HamzMini"
MiniGui.Parent = game.CoreGui
MiniGui.ResetOnSpawn = false
MiniGui.DisplayOrder = 1000

local MiniFrame = Instance.new("Frame")
MiniFrame.Parent = MiniGui
MiniFrame.BackgroundTransparency = 1
MiniFrame.Position = UDim2.new(0, 20, 0, 80)
MiniFrame.Size = UDim2.new(0, 160, 0, 70)

local MiniButton = Instance.new("TextButton")
MiniButton.Parent = MiniFrame
MiniButton.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
MiniButton.BorderSizePixel = 0
MiniButton.Size = UDim2.new(1, 0, 1, 0)
MiniButton.Font = Enum.Font.GothamBold
MiniButton.Text = "🟡 HamzHub"
MiniButton.TextColor3 = Color3.fromRGB(30, 30, 30)
MiniButton.TextScaled = true

local MiniCorner = Instance.new("UICorner")
MiniCorner.CornerRadius = UDim.new(0, 16)
MiniCorner.Parent = MiniButton

-- Drag function (OK)
local dragging, dragStart, startPos
MiniButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MiniFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MiniFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Lebih aman cari Kavo UI
local KavoGui
task.spawn(function()
    task.wait(1.5)
    for _, v in ipairs(game.CoreGui:GetChildren()) do
        if v:IsA("ScreenGui") and v:FindFirstChildWhichIsA("Frame") and v.Name:lower():find("kavo") then
            KavoGui = v
            KavoGui.Enabled = false
            break
        end
    end
end)

local function ToggleMain()
    if KavoGui then
        KavoGui.Enabled = not KavoGui.Enabled
    end
end

MiniButton.MouseButton1Click:Connect(ToggleMain)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then ToggleMain() end
end)

-- ESP System (Highlight)
local ESPObjects = {}

local function CreateESP(Model, Color)
    if not Model or ESPObjects[Model] then return end
    pcall(function()
        local Highlight = Instance.new("Highlight")
        Highlight.Name = "HamzESP"
        Highlight.FillColor = Color
        Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        Highlight.FillTransparency = 0.4
        Highlight.OutlineTransparency = 0
        Highlight.Parent = Model
        ESPObjects[Model] = Highlight
    end)
end

local function UpdateESP()
    pcall(function()
        -- Fruit ESP (cara lebih akurat 2025+)
        if getgenv().Config.FruitESP then
            for _, obj in ipairs(workspace:GetChildren()) do
                if obj:IsA("Model") and obj:FindFirstChild("Handle") then
                    local handle = obj.Handle
                    if handle:FindFirstChildOfClass("ParticleEmitter") or handle:FindFirstChildOfClass("BillboardGui") then
                        if not ESPObjects[obj] then
                            CreateESP(obj, Color3.fromRGB(255, 0, 0))
                        end
                    end
                end
            end
        end
        
        -- Mob ESP
        if getgenv().Config.MobESP then
            for _, obj in ipairs(workspace:GetChildren()) do
                if obj:FindFirstChildOfClass("Humanoid") 
                    and obj \~= LocalPlayer.Character 
                    and not Players:GetPlayerFromCharacter(obj) 
                    and not ESPObjects[obj] then
                    CreateESP(obj, Color3.fromRGB(0, 255, 0))
                end
            end
        end
        
        -- Player ESP
        if getgenv().Config.PlayerESP then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr \~= LocalPlayer and plr.Character and not ESPObjects[plr.Character] then
                    CreateESP(plr.Character, Color3.fromRGB(0, 0, 255))
                end
            end
        end
        
        -- Cleanup lebih baik
        for model, esp in pairs(ESPObjects) do
            if not model.Parent then
                pcall(function() esp:Destroy() end)
                ESPObjects[model] = nil
            elseif 
                (not getgenv().Config.FruitESP and model:FindFirstChild("Handle") and model.Handle:FindFirstChildOfClass("ParticleEmitter")) or
                (not getgenv().Config.MobESP and model:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(model)) or
                (not getgenv().Config.PlayerESP and Players:GetPlayerFromCharacter(model)) then
                pcall(function() esp:Destroy() end)
                ESPObjects[model] = nil
            end
        end
    end)
end

task.spawn(function()
    while true do
        UpdateESP()
        task.wait(1) -- lebih ringan
    end
end)

-- TABS (sama)
local ESPTab = Window:NewTab("🍎 ESP")
ESPTab:NewToggle("🍎 Fruit ESP", "", function(v) getgenv().Config.FruitESP = v end)
ESPTab:NewToggle("👹 Mob ESP", "", function(v) getgenv().Config.MobESP = v end)
ESPTab:NewToggle("👤 Player ESP", "", function(v) getgenv().Config.PlayerESP = v end)

-- Player Tab (sama, tapi fly dibersihkan lebih baik)
local PlayerTab = Window:NewTab("🏃 Player")
PlayerTab:NewToggle("✈️ Fly", "", function(v)
    getgenv().Config.Fly = v
    if not v then
        pcall(function()
            local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if root then
                if root:FindFirstChild("FlyBG") then root.FlyBG:Destroy() end
                if root:FindFirstChild("FlyBV") then root.FlyBV:Destroy() end
                LocalPlayer.Character.Humanoid.PlatformStand = false
            end
        end)
    end
end)

PlayerTab:NewSlider("Fly Horizontal Speed", "", 200, 16, function(v) getgenv().Config.FlyHSpeed = v end)
PlayerTab:NewSlider("Fly Vertical Speed", "", 200, -100, function(v) getgenv().Config.FlyVSpeed = v end)

PlayerTab:NewSlider("Walk Speed", "", 500, 16, function(v)
    getgenv().Config.Speed = v
end)

task.spawn(function()
    while true do
        pcall(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.WalkSpeed = getgenv().Config.Speed
            end
        end)
        task.wait(0.3)
    end
end)

PlayerTab:NewToggle("🦘 Infinite Jump", "", function(v) getgenv().Config.InfJump = v end)

UserInputService.JumpRequest:Connect(function()
    if getgenv().Config.InfJump and LocalPlayer.Character then
        pcall(function()
            LocalPlayer.Character.Humanoid:ChangeState("Jumping")
        end)
    end
end)

PlayerTab:NewToggle("👻 NoClip", "", function(v) getgenv().Config.NoClip = v end)

task.spawn(function()
    while true do
        if getgenv().Config.NoClip and LocalPlayer.Character then
            pcall(function()
                for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end)
        end
        task.wait(0.2)
    end
end)

-- Fly loop (dibersihkan)
task.spawn(function()
    while true do
        if getgenv().Config.Fly then
            pcall(function()
                local char = LocalPlayer.Character
                if not char then return end
                local hum = char:FindFirstChildOfClass("Humanoid")
                local root = char:FindFirstChild("HumanoidRootPart")
                if not hum or not root then return end
                
                hum.PlatformStand = true
                
                local bg = root:FindFirstChild("FlyBG") or Instance.new("BodyGyro", root)
                bg.Name = "FlyBG"
                bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
                bg.P = 9e4
                
                local bv = root:FindFirstChild("FlyBV") or Instance.new("BodyVelocity", root)
                bv.Name = "FlyBV"
                bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
                
                bg.CFrame = workspace.CurrentCamera.CFrame
                bv.Velocity = hum.MoveDirection * getgenv().Config.FlyHSpeed + Vector3.new(0, getgenv().Config.FlyVSpeed, 0)
            end)
        end
        task.wait()
    end
end)

-- Teleport (koordinat Mirage & Haunted Castle sering berubah, cek manual)
local TeleTab = Window:NewTab("🚀 Teleport")
local places = {
    ["Marine HQ"] = CFrame.new(44, 96, 44),
    ["Swan Boat"] = CFrame.new(-384, 133, -99),
    ["Green Zone"] = CFrame.new(2882, 443, -925),
    ["Haunted Castle"] = CFrame.new(-9504, 142, 5560), -- cek ulang
    ["Mirage Island"] = CFrame.new(-5565, 314, -2800), -- cek ulang
}

for name, cf in pairs(places) do
    TeleTab:NewButton(name, "", function()
        pcall(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = cf
            end
        end)
    end)
end

-- Anti AFK (OK)
local vu = game:GetService("VirtualUser")
LocalPlayer.Idled:Connect(function()
    vu:CaptureController()
    vu:ClickButton2(Vector2.new())
end)

print("🟡 HamzHub v2.3 FIXED - Ready for Delta Executor!")
