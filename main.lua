-- KRAIZER HUB (YOUR ORIGINAL DESIGN + LOGIC)
local old = game:GetService("CoreGui"):FindFirstChild("KraizerHub")
if old then old:Destroy() end

local KraizerHub = Instance.new("ScreenGui")
KraizerHub.Name = "KraizerHub"
KraizerHub.Parent = game:GetService("CoreGui")
KraizerHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ТВОЯ КНОПКА "К" (ТЕПЕР МОЖНА РУХАТИ)
local OpenButton = Instance.new("TextButton")
OpenButton.Name = "OpenButton"
OpenButton.Parent = KraizerHub
OpenButton.BackgroundColor3 = Color3.new(0.113725, 0.113725, 0.113725)
OpenButton.Position = UDim2.new(0, 50, 0.5, 0)
OpenButton.Size = UDim2.new(0, 60, 0, 60)
OpenButton.Text = "K"
OpenButton.TextColor3 = Color3.new(1, 1, 1)
OpenButton.TextSize = 40
Instance.new("UICorner", OpenButton).CornerRadius = UDim.new(1, 0)

-- СКРИПТ ДЛЯ ПЕРЕМІЩЕННЯ КНОПКИ "К"
local dragging, dragInput, dragStart, startPos
OpenButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = OpenButton.Position
    end
end)
OpenButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        OpenButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
OpenButton.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- ТВОЄ ГОЛОВНЕ ВІКНО (ЗІ СКРІНШОТА)
local Frame = Instance.new("Frame")
Frame.Name = "Frame"
Frame.Parent = KraizerHub
Frame.BackgroundColor3 = Color3.new(0.113725, 0.113725, 0.113725)
Frame.Position = UDim2.new(0.19, 0, 0.22, 0)
Frame.Size = UDim2.new(0, 525, 0, 286)
Frame.Visible = false
Frame.Active = true
Frame.Draggable = true -- МОЖНА РУХАТИ МЕНЮ
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)

-- ВІДКРИТТЯ
OpenButton.MouseButton1Click:Connect(function()
    Frame.Visible = not Frame.Visible
end)

-- ТВОЯ НАПИС "KraizerHub"
local TextLabel = Instance.new("TextLabel")
TextLabel.Parent = Frame
TextLabel.BackgroundTransparency = 1
TextLabel.Size = UDim2.new(1, 0, 0, 50)
TextLabel.Text = "KraizerHub"
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.TextSize = 37
TextLabel.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json")

-- ТВОЯ КНОПКА SPEED
local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Name = "SpeedButton"
SpeedBtn.Parent = Frame
SpeedBtn.BackgroundColor3 = Color3.new(0.427451, 0.427451, 0.427451)
SpeedBtn.Position = UDim2.new(0.356, 0, 0.216, 0)
SpeedBtn.Size = UDim2.new(0, 150, 0, 53)
SpeedBtn.Text = "Speed"
SpeedBtn.TextColor3 = Color3.new(1, 1, 1)
SpeedBtn.TextSize = 33
Instance.new("UICorner", SpeedBtn)

local s_act = false
SpeedBtn.MouseButton1Click:Connect(function()
    s_act = not s_act
    SpeedBtn.BackgroundColor3 = s_act and Color3.fromRGB(180, 0, 255) or Color3.new(0.427451, 0.427451, 0.427451)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s_act and 100 or 16
end)

-- ТВОЯ КНОПКА ESP
local ESPBtn = Instance.new("TextButton")
ESPBtn.Name = "ESPButton"
ESPBtn.Parent = Frame
ESPBtn.BackgroundColor3 = Color3.new(0.427451, 0.427451, 0.427451)
ESPBtn.Position = UDim2.new(0.036, 0, 0.716, 0)
ESPBtn.Size = UDim2.new(0, 150, 0, 53)
ESPBtn.Text = "ESP"
ESPBtn.TextColor3 = Color3.new(1, 1, 1)
ESPBtn.TextSize = 33
Instance.new("UICorner", ESPBtn)

local e_act = false
ESPBtn.MouseButton1Click:Connect(function()
    e_act = not e_act
    ESPBtn.BackgroundColor3 = e_act and Color3.fromRGB(180, 0, 255) or Color3.new(0.427451, 0.427451, 0.427451)
    task.spawn(function()
        while e_act do
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and v:FindFirstChild("Humanoid") and v.Name ~= game.Players.LocalPlayer.Name then
                    local h = v:FindFirstChild("Elite") or Instance.new("Highlight", v)
                    h.Name = "Elite"
                    h.FillColor = Color3.fromRGB(180, 0, 255)
                end
            end
            task.wait(1)
        end
        for _, v in pairs(workspace:GetDescendants()) do if v.Name == "Elite" then v:Destroy() end end
    end)
end)
