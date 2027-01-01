-- XPT PREMIUM MOBILE VERSION
-- Optimized for Touch Screens and Mobile Executors

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- CONFIGURATION
local ACCESS_KEY = "XPT-FREE-KEY" 
local DISCORD_URL = "https://discord.gg/yourlink"
local ACCENT_COLOR = Color3.fromRGB(0, 170, 255)
local BG_COLOR = Color3.fromRGB(15, 15, 15)
local SECONDARY_BG = Color3.fromRGB(30, 30, 30)

-- SMART PARENTING (Fixes mobile visibility issues)
local function GetGuiParent()
    local success, coreGui = pcall(function() return game:GetService("CoreGui") end)
    if success and coreGui then
        return coreGui
    else
        return LocalPlayer:WaitForChild("PlayerGui")
    end
end

local TargetParent = GetGuiParent()

-- CLEANUP
if TargetParent:FindFirstChild("XPT_MobileSystem") then
    TargetParent.XPT_MobileSystem:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XPT_MobileSystem"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = TargetParent

-- HELPER: CREATE ELEMENT
local function CreateElement(class, properties, parent)
    local element = Instance.new(class)
    for prop, val in pairs(properties) do
        element[prop] = val
    end
    if class == "Frame" or class == "TextButton" or class == "TextBox" then
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 10)
        corner.Parent = element
    end
    element.Parent = parent
    return element
end

-- HELPER: TOUCH DRAGGING (Crucial for Mobile)
local function MakeDraggable(obj)
    local dragging, dragInput, dragStart, startPos

    local function update(input)
        local delta = input.Position - dragStart
        obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end

    obj.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = obj.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    obj.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            update(input)
        end
    end)
end

--------------------------------------------------------------------
-- 1. KEY SYSTEM (Mobile Sizing: Using Scale instead of heavy Pixels)
--------------------------------------------------------------------
local KeyFrame = CreateElement("Frame", {
    Size = UDim2.new(0.8, 0, 0.4, 0), -- Relative to screen width
    Position = UDim2.new(0.1, 0, 0.3, 0),
    BackgroundColor3 = BG_COLOR,
    BorderSizePixel = 0,
}, ScreenGui)

local KeyStroke = Instance.new("UIStroke", KeyFrame)
KeyStroke.Color = ACCENT_COLOR
KeyStroke.Thickness = 2

CreateElement("TextLabel", {
    Size = UDim2.new(1, 0, 0.3, 0),
    BackgroundTransparency = 1,
    Text = "KEY SYSTEM",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 22,
    Font = Enum.Font.GothamBold
}, KeyFrame)

local KeyInput = CreateElement("TextBox", {
    Size = UDim2.new(0.8, 0, 0.2, 0),
    Position = UDim2.new(0.1, 0, 0.4, 0),
    BackgroundColor3 = SECONDARY_BG,
    PlaceholderText = "Enter Key...",
    Text = "",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 18,
}, KeyFrame)

local VerifyBtn = CreateElement("TextButton", {
    Size = UDim2.new(0.8, 0, 0.2, 0),
    Position = UDim2.new(0.1, 0, 0.65, 0),
    BackgroundColor3 = ACCENT_COLOR,
    Text = "VERIFY",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold,
    TextSize = 18,
}, KeyFrame)

local DiscordBtn = CreateElement("TextButton", {
    Size = UDim2.new(0.8, 0, 0.1, 0),
    Position = UDim2.new(0.1, 0, 0.85, 0),
    BackgroundTransparency = 1,
    Text = "Get Key on Discord",
    TextColor3 = Color3.fromRGB(150, 150, 150),
    TextSize = 14,
    Font = Enum.Font.Gotham,
}, KeyFrame)

MakeDraggable(KeyFrame)

--------------------------------------------------------------------
-- 2. THE DASHBOARD
--------------------------------------------------------------------
local DashboardFrame = CreateElement("Frame", {
    Size = UDim2.new(0.85, 0, 0.5, 0),
    Position = UDim2.new(0.075, 0, 0.25, 0),
    BackgroundColor3 = BG_COLOR,
    Visible = false,
}, ScreenGui)

local DashStroke = Instance.new("UIStroke", DashboardFrame)
DashStroke.Color = ACCENT_COLOR
DashStroke.Thickness = 2

CreateElement("TextLabel", {
    Size = UDim2.new(1, 0, 0.2, 0),
    BackgroundTransparency = 1,
    Text = "XPT DASHBOARD",
    TextColor3 = ACCENT_COLOR,
    TextSize = 24,
    Font = Enum.Font.GothamBold
}, DashboardFrame)

local ButtonGrid = CreateElement("Frame", {
    Size = UDim2.new(0.9, 0, 0.65, 0),
    Position = UDim2.new(0.05, 0, 0.25, 0),
    BackgroundTransparency = 1,
}, DashboardFrame)

local Grid = Instance.new("UIGridLayout", ButtonGrid)
Grid.CellSize = UDim2.new(0.48, 0, 0.25, 0) -- Large enough for fingers
Grid.CellPadding = UDim2.new(0.04, 0, 0.05, 0)

-- Feature Loader
local function AddFeature(name)
    local btn = CreateElement("TextButton", {
        BackgroundColor3 = SECONDARY_BG,
        Text = name,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.Gotham,
        TextSize = 14
    }, ButtonGrid)
    
    btn.MouseButton1Click:Connect(function()
        print("Activated: " .. name)
    end)
end

AddFeature("Auto Farm")
AddFeature("Speed Hack")
AddFeature("Fly")
AddFeature("ESP")

MakeDraggable(DashboardFrame)

--------------------------------------------------------------------
-- LOGIC
--------------------------------------------------------------------

VerifyBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == ACCESS_KEY then
        KeyFrame.Visible = false
        DashboardFrame.Visible = true
    else
        -- Vibration feedback for mobile if supported, or just shake
        local orig = KeyFrame.Position
        for i=1, 5 do
            KeyFrame.Position = orig + UDim2.new(0, math.random(-10,10), 0, 0)
            task.wait(0.05)
        end
        KeyFrame.Position = orig
    end
end)

DiscordBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(DISCORD_URL)
        DiscordBtn.Text = "Copied to Clipboard!"
        task.wait(1.5)
        DiscordBtn.Text = "Get Key on Discord"
    end
end)

print("XPT Mobile Loaded Successfully!")
