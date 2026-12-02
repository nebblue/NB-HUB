
-- NB HUB | AUTO TIMER
-- Roblox Studio - LocalScript
-- Contoh GUI dan komunikasi ke server game sendiri

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local autoTimer = false

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "NBHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(280, 190)
frame.Position = UDim2.new(0.5, -140, 0.5, -95)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "NB HUB"
title.TextColor3 = Color3.fromRGB(180, 120, 255)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = frame

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(1, -30, 0, 45)
toggle.Position = UDim2.fromOffset(15, 65)
toggle.BackgroundColor3 = Color3.fromRGB(90, 50, 150)
toggle.TextColor3 = Color3.new(1, 1, 1)
toggle.TextSize = 16
toggle.Font = Enum.Font.GothamBold
toggle.Parent = frame

Instance.new("UICorner", toggle).CornerRadius =
    UDim.new(0, 8)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 35)
status.Position = UDim2.fromOffset(0, 125)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(200, 200, 200)
status.Text = "Auto Timer: OFF"
status.TextSize = 13
status.Parent = frame

toggle.Text = "ENABLE AUTO TIMER"

toggle.MouseButton1Click:Connect(function()
    autoTimer = not autoTimer

    if autoTimer then
        toggle.Text = "DISABLE AUTO TIMER"
        status.Text = "Auto Timer: ON"
    else
        toggle.Text = "ENABLE AUTO TIMER"
        status.Text = "Auto Timer: OFF"
    end
end)
