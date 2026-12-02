
--[[
    NB HUB v2.0
    Modern Draggable GUI
    Roblox Studio - LocalScript
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("NBHub")
if old then old:Destroy() end

local Purple = Color3.fromRGB(155, 90, 255)
local Dark = Color3.fromRGB(19, 18, 26)
local Panel = Color3.fromRGB(29, 27, 38)
local Text = Color3.fromRGB(240, 235, 255)
local Muted = Color3.fromRGB(155, 148, 170)

local gui = Instance.new("ScreenGui")
gui.Name = "NBHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

-- Main Window
local main = create("Frame", {
    Size = UDim2.fromOffset(510, 340),
    Position = UDim2.new(0.5, -255, 0.5, -170),
    BackgroundColor3 = Dark,
    BorderSizePixel = 0
}, gui)

corner(main, 12)

create("UIStroke", {
    Color = Color3.fromRGB(100, 65, 150),
    Thickness = 1.3
}, main)

-- Header
local header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 55),
    BackgroundColor3 = Panel,
    BorderSizePixel = 0
}, main)

corner(header, 12)

local title = create("TextLabel", {
    Position = UDim2.fromOffset(18, 5),
    Size = UDim2.fromOffset(220, 42),
    BackgroundTransparency = 1,
    Text = "NB HUB",
    TextColor3 = Purple,
    Font = Enum.Font.GothamBold,
    TextSize = 25,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

create("TextLabel", {
    Position = UDim2.fromOffset(120, 17),
    Size = UDim2.fromOffset(100, 20),
    BackgroundTransparency = 1,
    Text = "v2.0",
    TextColor3 = Muted,
    Font = Enum.Font.Gotham,
    TextSize = 11
}, header)

-- Close Button
local close = create("TextButton", {
    Size = UDim2.fromOffset(32, 32),
    Position = UDim2.new(1, -43, 0, 11),
    BackgroundColor3 = Color3.fromRGB(90, 45, 110),
    Text = "×",
    TextColor3 = Text,
    TextSize = 23,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0
}, header)

corner(close, 8)

-- NB Floating Logo
local logo = create("TextButton", {
    Size = UDim2.fromOffset(55, 55),
    Position = UDim2.new(0, 25, 0.5, -27),
    BackgroundColor3 = Color3.fromRGB(40, 28, 60),
    Text = "NB",
    TextColor3 = Purple,
    TextSize = 22,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0,
    Visible = false
}, gui)

corner(logo, 16)

create("UIStroke", {
    Color = Purple,
    Thickness = 2
}, logo)

-- Sidebar
local sidebar = create("Frame", {
    Position = UDim2.fromOffset(12, 67),
    Size = UDim2.fromOffset(125, 260),
    BackgroundColor3 = Panel,
    BorderSizePixel = 0
}, main)

corner(sidebar, 10)

local content = create("Frame", {
    Position = UDim2.fromOffset(148, 67),
    Size = UDim2.new(1, -160, 1, -80),
    BackgroundColor3 = Panel,
    BorderSizePixel = 0
}, main)

corner(content, 10)

local pages = {}

local function newPage(name)
    local page = create("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Visible = false
    }, content)

    pages[name] = page
    return page
end

local function label(parent, text, y)
    return create("TextLabel", {
        Position = UDim2.fromOffset(15, y),
        Size = UDim2.new(1, -30, 0, 30),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = Text,
        TextSize = 17,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

local function button(parent, text, y, callback)
    local b = create("TextButton", {
        Position = UDim2.fromOffset(10, y),
        Size = UDim2.new(1, -20, 0, 38),
        BackgroundColor3 = Color3.fromRGB(54, 42, 72),
        Text = text,
        TextColor3 = Text,
        TextSize = 13,
        Font = Enum.Font.GothamMedium,
        BorderSizePixel = 0
    }, parent)

    corner(b, 8)
    b.MouseButton1Click:Connect(callback)
    return b
end

-- Main Page
local home = newPage("Main")
label(home, "MAIN FEATURES", 12)

-- AUTO TIMER
local autoTimer = false
local timerButton

timerButton = button(home, "Auto Timer : OFF", 55, function()
    autoTimer = not autoTimer

    timerButton.Text = "Auto Timer : " ..
        (autoTimer and "ON" or "OFF")

    timerButton.BackgroundColor3 = autoTimer
        and Purple
        or Color3.fromRGB(54, 42, 72)
end)

-- ANTI AFK (UI TOGGLE)
local antiAfk = false
local afkButton
local afkStatus

afkButton = button(home, "Anti AFK : OFF", 105, function()
    antiAfk = not antiAfk

    afkButton.Text = "Anti AFK : " ..
        (antiAfk and "ON" or "OFF")

    afkButton.BackgroundColor3 = antiAfk
        and Purple
        or Color3.fromRGB(54, 42, 72)

    afkStatus.Text = antiAfk
        and "AFK Mode: ON"
        or "AFK Mode: OFF"
end)

afkStatus = create("TextLabel", {
    Position = UDim2.fromOffset(15, 155),
    Size = UDim2.new(1, -30, 0, 30),
    BackgroundTransparency = 1,
    Text = "AFK Mode: OFF",
    TextColor3 = Muted,
    TextSize = 13,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left
}, home)

local home = newPage("Main")
label(home, "MAIN FEATURES", 12)

local autoTimer = false

local timerButton = button(home, "Auto Timer : OFF", 55, function()
    autoTimer = not autoTimer
    timerButton.Text = "Auto Timer : " ..
        (autoTimer and "ON" or "OFF")
    timerButton.BackgroundColor3 = autoTimer
        and Purple
        or Color3.fromRGB(54, 42, 72)
end)

-- Teleports Page
local teleport = newPage("Teleports")
label(teleport, "TELEPORT MENU", 12)
label(teleport, "Teleport options can be added here.", 55)

-- Misc Page
local misc = newPage("Misc")
label(misc, "MISCELLANEOUS", 12)
label(misc, "Additional features coming soon.", 55)

-- Settings Page
local settings = newPage("Settings")
label(settings, "SETTINGS", 12)
label(settings, "NB HUB v2.0", 55)

-- Navigation
local selected = nil

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
    selected = name
end

local tabs = {"Main", "Teleports", "Misc", "Settings"}

for i, tab in ipairs(tabs) do
    local b = button(sidebar, tab, 12 + (i-1)*52, function()
        showPage(tab)
    end)
end

showPage("Main")

-- Draggable Window
local dragging = false
local dragStart
local startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

header.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType ==
        Enum.UserInputType.MouseMovement then

        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- Close to NB Logo
close.MouseButton1Click:Connect(function()
    main.Visible = false
    logo.Visible = true
end)

-- Reopen Window
logo.MouseButton1Click:Connect(function()
    main.Visible = true
    logo.Visible = false
end)

print("NB HUB v2.0 Loaded")
