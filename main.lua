local KraizerHub = Instance.new("ScreenGui")
KraizerHub.Name = "KraizerHub"
KraizerHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
KraizerHub.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Name = "Frame"
Frame.Position = UDim2.new(0.190038, 0, 0.220486, 0)
Frame.Size = UDim2.new(0, 525, 0, 286)
Frame.BackgroundColor3 = Color3.new(0.113725, 0.113725, 0.113725)
Frame.BorderSizePixel = 0
Frame.BorderColor3 = Color3.new(0, 0, 0)
Frame.Visible = false
Frame.Parent = KraizerHub

local TextLabel = Instance.new("TextLabel")
TextLabel.Name = "TextLabel"
TextLabel.Position = UDim2.new(0.308571, 0, 0, 0)
TextLabel.Size = UDim2.new(0, 200, 0, 50)
TextLabel.BackgroundColor3 = Color3.new(1, 1, 1)
TextLabel.BackgroundTransparency = 1
TextLabel.BorderSizePixel = 0
TextLabel.BorderColor3 = Color3.new(0, 0, 0)
TextLabel.Transparency = 1
TextLabel.Text = "KraizerHub"
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.TextSize = 37
TextLabel.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel.Parent = Frame

local UICorner = Instance.new("UICorner")
UICorner.Name = "UICorner"
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = Frame

local NoclipButton = Instance.new("TextButton")
NoclipButton.Name = "NoclipButton"
NoclipButton.Position = UDim2.new(0.0361905, 0, 0.216783, 0)
NoclipButton.Size = UDim2.new(0, 150, 0, 53)
NoclipButton.BackgroundColor3 = Color3.new(0.427451, 0.427451, 0.427451)
NoclipButton.BackgroundTransparency = 0.3499999940395355
NoclipButton.BorderSizePixel = 0
NoclipButton.BorderColor3 = Color3.new(0, 0, 0)
NoclipButton.Transparency = 0.3499999940395355
NoclipButton.Text = "Noclip"
NoclipButton.TextColor3 = Color3.new(1, 1, 1)
NoclipButton.TextSize = 33
NoclipButton.FontFace = Font.new("rbxasset://fonts/families/DenkOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
NoclipButton.Parent = Frame

local UICorner2 = Instance.new("UICorner")
UICorner2.Name = "UICorner"

UICorner2.Parent = NoclipButton

local SpeedButton = Instance.new("TextButton")
SpeedButton.Name = "SpeedButton"
SpeedButton.Position = UDim2.new(0.35619, 0, 0.216783, 0)
SpeedButton.Size = UDim2.new(0, 150, 0, 53)
SpeedButton.BackgroundColor3 = Color3.new(0.427451, 0.427451, 0.427451)
SpeedButton.BackgroundTransparency = 0.3499999940395355
SpeedButton.BorderSizePixel = 0
SpeedButton.BorderColor3 = Color3.new(0, 0, 0)
SpeedButton.Transparency = 0.3499999940395355
SpeedButton.Text = "Speed"
SpeedButton.TextColor3 = Color3.new(1, 1, 1)
SpeedButton.TextSize = 33
SpeedButton.FontFace = Font.new("rbxasset://fonts/families/DenkOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
SpeedButton.Parent = Frame

local UICorner3 = Instance.new("UICorner")
UICorner3.Name = "UICorner"

UICorner3.Parent = SpeedButton

local JumpButton = Instance.new("TextButton")
JumpButton.Name = "JumpButton"
JumpButton.Position = UDim2.new(0.681905, 0, 0.216783, 0)
JumpButton.Size = UDim2.new(0, 150, 0, 53)
JumpButton.BackgroundColor3 = Color3.new(0.427451, 0.427451, 0.427451)
JumpButton.BackgroundTransparency = 0.3499999940395355
JumpButton.BorderSizePixel = 0
JumpButton.BorderColor3 = Color3.new(0, 0, 0)
JumpButton.Transparency = 0.3499999940395355
JumpButton.Text = "Inf Jump"
JumpButton.TextColor3 = Color3.new(1, 1, 1)
JumpButton.TextSize = 33
JumpButton.FontFace = Font.new("rbxasset://fonts/families/DenkOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
JumpButton.Parent = Frame

local UICorner4 = Instance.new("UICorner")
UICorner4.Name = "UICorner"

UICorner4.Parent = JumpButton

local FlyButton = Instance.new("TextButton")
FlyButton.Name = "FlyButton"
FlyButton.Position = UDim2.new(0.0361905, 0, 0.468531, 0)
FlyButton.Size = UDim2.new(0, 150, 0, 53)
FlyButton.BackgroundColor3 = Color3.new(0.427451, 0.427451, 0.427451)
FlyButton.BackgroundTransparency = 0.3499999940395355
FlyButton.BorderSizePixel = 0
FlyButton.BorderColor3 = Color3.new(0, 0, 0)
FlyButton.Transparency = 0.3499999940395355
FlyButton.Text = "Fly"
FlyButton.TextColor3 = Color3.new(1, 1, 1)
FlyButton.TextSize = 33
FlyButton.FontFace = Font.new("rbxasset://fonts/families/DenkOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
FlyButton.Parent = Frame

local UICorner5 = Instance.new("UICorner")
UICorner5.Name = "UICorner"

UICorner5.Parent = FlyButton

local GodButton = Instance.new("TextButton")
GodButton.Name = "GodButton"
GodButton.Position = UDim2.new(0.35619, 0, 0.468531, 0)
GodButton.Size = UDim2.new(0, 150, 0, 53)
GodButton.BackgroundColor3 = Color3.new(0.427451, 0.427451, 0.427451)
GodButton.BackgroundTransparency = 0.3499999940395355
GodButton.BorderSizePixel = 0
GodButton.BorderColor3 = Color3.new(0, 0, 0)
GodButton.Transparency = 0.3499999940395355
GodButton.Text = "God "
GodButton.TextColor3 = Color3.new(1, 1, 1)
GodButton.TextSize = 33
GodButton.FontFace = Font.new("rbxasset://fonts/families/DenkOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
GodButton.Parent = Frame

local UICorner6 = Instance.new("UICorner")
UICorner6.Name = "UICorner"

UICorner6.Parent = GodButton

local GhostMode = Instance.new("TextButton")
GhostMode.Name = "GhostMode"
GhostMode.Position = UDim2.new(0.681905, 0, 0.468531, 0)
GhostMode.Size = UDim2.new(0, 150, 0, 53)
GhostMode.BackgroundColor3 = Color3.new(0.427451, 0.427451, 0.427451)
GhostMode.BackgroundTransparency = 0.3499999940395355
GhostMode.BorderSizePixel = 0
GhostMode.BorderColor3 = Color3.new(0, 0, 0)
GhostMode.Transparency = 0.3499999940395355
GhostMode.Text = "Ghost"
GhostMode.TextColor3 = Color3.new(1, 1, 1)
GhostMode.TextSize = 33
GhostMode.FontFace = Font.new("rbxasset://fonts/families/DenkOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
GhostMode.Parent = Frame

local UICorner7 = Instance.new("UICorner")
UICorner7.Name = "UICorner"

UICorner7.Parent = GhostMode

local ESPButton = Instance.new("TextButton")
ESPButton.Name = "ESPButton"
ESPButton.Position = UDim2.new(0.0361905, 0, 0.716783, 0)
ESPButton.Size = UDim2.new(0, 150, 0, 53)
ESPButton.BackgroundColor3 = Color3.new(0.427451, 0.427451, 0.427451)
ESPButton.BackgroundTransparency = 0.3499999940395355
ESPButton.BorderSizePixel = 0
ESPButton.BorderColor3 = Color3.new(0, 0, 0)
ESPButton.Transparency = 0.3499999940395355
ESPButton.Text = "ESP"
ESPButton.TextColor3 = Color3.new(1, 1, 1)
ESPButton.TextSize = 33
ESPButton.FontFace = Font.new("rbxasset://fonts/families/DenkOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
ESPButton.Parent = Frame

local UICorner8 = Instance.new("UICorner")
UICorner8.Name = "UICorner"

UICorner8.Parent = ESPButton

local OpenButton = Instance.new("TextButton")
OpenButton.Name = "OpenButton"
OpenButton.Position = UDim2.new(0, 103, 0, 63)
OpenButton.Size = UDim2.new(0, 77, 0, 77)
OpenButton.BackgroundColor3 = Color3.new(0.45098, 0.45098, 0.45098)
OpenButton.BorderSizePixel = 0
OpenButton.BorderColor3 = Color3.new(0, 0, 0)
OpenButton.Text = "K"
OpenButton.TextColor3 = Color3.new(0, 0, 0)
OpenButton.TextSize = 100
OpenButton.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
OpenButton.Parent = KraizerHub

local UICorner9 = Instance.new("UICorner")
UICorner9.Name = "UICorner"

UICorner9.Parent = OpenButton

