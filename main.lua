-- KRAIZER HUB V9 (ULTRA FIX)
local old = game:GetService("CoreGui"):FindFirstChild("KraizerHub")
if old then old:Destroy() end

local screen = Instance.new("ScreenGui")
screen.Name = "KraizerHub"
screen.Parent = game:GetService("CoreGui")

-- ГОЛОВНЕ ВІКНО (Твій стиль)
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 450, 0, 250)
main.Position = UDim2.new(0.5, -225, 0.5, -125)
main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Visible = false -- Спочатку сховане
main.Parent = screen

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = main

-- ЗАГОЛОВОК
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "KraizerHub"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 30
title.Font = Enum.Font.GothamBold
title.Parent = main

-- КНОПКА ВІДКРИТТЯ "К"
local open = Instance.new("TextButton")
open.Name = "Open"
open.Size = UDim2.new(0, 60, 0, 60)
open.Position = UDim2.new(0, 20, 0.5, -30)
open.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
open.Text = "K"
open.TextColor3 = Color3.new(1, 1, 1)
open.TextSize = 35
open.Parent = screen
Instance.new("UICorner", open).CornerRadius = UDim.new(1, 0)

open.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

-- ФУНКЦІЯ ДЛЯ КНОПОК
local function makeBtn(text, pos, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 180, 0, 45)
    b.Position = pos
    b.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 20
    b.Font = Enum.Font.Gotham
    b.Parent = main
    Instance.new("UICorner", b)

    local active = false
    b.MouseButton1Click:Connect(function()
        active = not active
        b.BackgroundColor3 = active and Color3.fromRGB(130, 0, 200) or Color3.fromRGB(60, 60, 60)
        callback(active)
    end)
end

-- 1. SPEED
makeBtn("Speed", UDim2.new(0.05, 0, 0.3, 0), function(state)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = state and 100 or 16
end)

-- 2. ESP
makeBtn("ESP", UDim2.new(0.55, 0, 0.3, 0), function(state)
    _G.ESP = state
    while _G.ESP do
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Model") and v:FindFirstChild("Humanoid") and v.Name ~= game.Players.LocalPlayer.Name then
                local hl = v:FindFirstChild("Elite") or Instance.new("Highlight", v)
                hl.Name = "Elite"
                hl.FillColor = Color3.fromRGB(130, 0, 200)
            end
        end
        task.wait(1)
    end
    for _, v in pairs(workspace:GetDescendants()) do if v.Name == "Elite" then v:Destroy() end end
end)

-- 3. INF JUMP
makeBtn("Inf Jump", UDim2.new(0.05, 0, 0.6, 0), function(state)
    _G.Jump = state
    game:GetService("UserInputService").JumpRequest:Connect(function()
        if _G.Jump then game.Players.LocalPlayer.Character.Humanoid:ChangeState("Jumping") end
    end)
end)

-- 4. FLY
makeBtn("Fly", UDim2.new(0.55, 0, 0.6, 0), function(state)
    local lp = game.Players.LocalPlayer
    local bv = lp.Character.HumanoidRootPart:FindFirstChild("FlyBV") or Instance.new("BodyVelocity")
    bv.Name = "FlyBV"
    bv.MaxForce = Vector3.new(1,1,1)*10^6
    bv.Parent = state and lp.Character.HumanoidRootPart or nil
    task.spawn(function()
        while state do
            bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * 100
            task.wait()
        end
    end)
end)
