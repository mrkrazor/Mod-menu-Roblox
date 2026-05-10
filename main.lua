-- =========================================================
-- KRAIZER HUB V7 (FIXED LOGIC)
-- =========================================================

-- Видаляємо стару версію, якщо вона була запущена
local old = game:GetService("CoreGui"):FindFirstChild("KraizerHub")
if old then old:Destroy() end

local KraizerHub = Instance.new("ScreenGui")
KraizerHub.Name = "KraizerHub"
KraizerHub.Parent = game:GetService("CoreGui") -- Щоб не зникало при смерті

-- ГОЛОВНЕ ВІКНО
local Frame = Instance.new("Frame")
Frame.Name = "Frame"
Frame.Position = UDim2.new(0.3, 0, 0.3, 0)
Frame.Size = UDim2.new(0, 525, 0, 286)
Frame.BackgroundColor3 = Color3.fromRGB(29, 29, 29)
Frame.BorderSizePixel = 0
Frame.Visible = false -- Спочатку невидиме
Frame.Active = true
Frame.Draggable = true -- Тепер меню можна рухати!
Frame.Parent = KraizerHub

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = Frame

local TextLabel = Instance.new("TextLabel")
TextLabel.Size = UDim2.new(1, 0, 0, 50)
TextLabel.BackgroundTransparency = 1
TextLabel.Text = "KraizerHub"
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.TextSize = 37
TextLabel.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json")
TextLabel.Parent = Frame

-- КНОПКА ВІДКРИТТЯ (К)
local OpenButton = Instance.new("TextButton")
OpenButton.Name = "OpenButton"
OpenButton.Position = UDim2.new(0.02, 0, 0.4, 0)
OpenButton.Size = UDim2.new(0, 60, 0, 60)
OpenButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
OpenButton.Text = "K"
OpenButton.TextColor3 = Color3.new(1, 1, 1)
OpenButton.TextSize = 40
OpenButton.Parent = KraizerHub
Instance.new("UICorner", OpenButton).CornerRadius = UDim.new(1, 0)

-- ФУНКЦІЯ ПЕРЕМИКАННЯ МЕНЮ
OpenButton.MouseButton1Click:Connect(function()
    Frame.Visible = not Frame.Visible
end)

-- СТВОРЕННЯ КНОПОК ФУНКЦІЙ
local function createBtn(name, pos, text)
    local b = Instance.new("TextButton")
    b.Name = name
    b.Position = pos
    b.Size = UDim2.new(0, 150, 0, 53)
    b.BackgroundColor3 = Color3.fromRGB(109, 109, 109)
    b.BackgroundTransparency = 0.35
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 25
    b.FontFace = Font.new("rbxasset://fonts/families/DenkOne.json")
    b.Parent = Frame
    Instance.new("UICorner").Parent = b
    return b
end

local SpeedButton = createBtn("SpeedButton", UDim2.new(0.356, 0, 0.216, 0), "Speed")
local ESPButton = createBtn("ESPButton", UDim2.new(0.036, 0, 0.716, 0), "ESP")

-- ЛОГІКА ESP
local espActive = false
ESPButton.MouseButton1Click:Connect(function()
    espActive = not espActive
    ESPButton.BackgroundColor3 = espActive and Color3.fromRGB(180, 0, 255) or Color3.fromRGB(109, 109, 109)
    
    task.spawn(function()
        while espActive do
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
                    if obj.Name ~= game.Players.LocalPlayer.Name then
                        local hl = obj:FindFirstChild("KraizerElite") or Instance.new("Highlight")
                        hl.Name = "KraizerElite"
                        hl.FillColor = Color3.fromRGB(180, 0, 255)
                        hl.FillTransparency = 0.5
                        hl.DepthMode = Enum.HighlightDepthMode.Always
                        hl.Parent = obj
                    end
                end
            end
            task.wait(1.5)
        end
        for _, v in pairs(workspace:GetDescendants()) do
            if v.Name == "KraizerElite" then v:Destroy() end
        end
    end)
end)

-- ЛОГІКА SPEED
local speedActive = false
SpeedButton.MouseButton1Click:Connect(function()
    speedActive = not speedActive
    SpeedButton.BackgroundColor3 = speedActive and Color3.fromRGB(180, 0, 255) or Color3.fromRGB(109, 109, 109)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = speedActive and 100 or 16
end)

