-- XPT PREMIUM WITH LOADING SEQUENCE
-- Optimized for Mobile & PC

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

-- SMART PARENTING
local function GetGuiParent()
    local success, coreGui = pcall(function() return game:GetService("CoreGui") end)
    return (success and coreGui) and coreGui or LocalPlayer:WaitForChild("PlayerGui")
end

local TargetParent = GetGuiParent()
if TargetParent:FindFirstChild("XPT_PremiumSystem") then TargetParent.XPT_PremiumSystem:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XPT_PremiumSystem"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = TargetParent

-- HELPERS
local function CreateElement(class, props, parent)
    local el = Instance.new(class)
    for k, v in pairs(props) do el[k] = v end
    if class == "Frame" or class == "TextButton" or class == "TextBox" then
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 10)
        c.Parent = el
    end
    el.Parent = parent
    return el
end

local function Tween(obj, info, goal)
    TweenService:Create(obj, info, goal):Play()
end

local function MakeDraggable(obj)
    local dragging, dragInput, dragStart, startPos
    obj.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = obj.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    obj.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

--------------------------------------------------------------------
-- 1. LOADING SCREEN (The New Part)
--------------------------------------------------------------------
local LoadingFrame = CreateElement("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1, -- Start transparent for fade-in effect
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    ZIndex = 10
}, ScreenGui)

-- We force visibility for the loader first
LoadingFrame.BackgroundTransparency = 0

local LoadText = CreateElement("TextLabel", {
    Size = UDim2.new(1, 0, 0, 50),
    Position = UDim2.new(0, 0, 0.4, 0),
    BackgroundTransparency = 1,
    Text = "LOADING XPT...",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 24,
    Font = Enum.Font.GothamBold
}, LoadingFrame)

-- Progress Bar Track
local BarTrack = CreateElement("Frame", {
    Size = UDim2.new(0.6, 0, 0, 6),
    Position = UDim2.new(0.2, 0, 0.55, 0),
    BackgroundColor3 = SECONDARY_BG,
    BorderSizePixel = 0
}, LoadingFrame)

-- Moving Progress Bar
local BarFill = CreateElement("Frame", {
    Size = UDim2.new(0, 0, 1, 0), -- Starts at 0 width
    BackgroundColor3 = ACCENT_COLOR,
    BorderSizePixel = 0
}, BarTrack)

--------------------------------------------------------------------
-- 2. KEY SYSTEM (Hidden initially)
--------------------------------------------------------------------
local KeyFrame = CreateElement("Frame", {
    Size = UDim2.new(0.8, 0, 0.4, 0),
    Position = UDim2.new(0.1, 0, 0.3, 0),
    BackgroundColor3 = BG_COLOR,
    Visible = false,
    GroupTransparency = 1 -- For smooth fade
}, ScreenGui)

local KeyStroke = Instance.new("UIStroke", KeyFrame)
KeyStroke.Color = ACCENT_COLOR
KeyStroke.Thickness = 2

CreateElement("TextLabel", {
    Size = UDim2.new(1, 0, 0.3, 0),
    BackgroundTransparency = 1,
    Text = "ENTER KEY",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 20,
    Font = Enum.Font.GothamBold
}, KeyFrame)

local KeyInput = CreateElement("TextBox", {
    Size = UDim2.new(0.8, 0, 0.2, 0),
    Position = UDim2.new(0.1, 0, 0.35, 0),
    BackgroundColor3 = SECONDARY_BG,
    PlaceholderText = "Type key here...",
    Text = "",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 18
}, KeyFrame)

local VerifyBtn = CreateElement("TextButton", {
    Size = UDim2.new(0.8, 0, 0.2, 0),
    Position = UDim2.new(0.1, 0, 0.65, 0),
    BackgroundColor3 = ACCENT_COLOR,
    Text = "VERIFY",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold,
    TextSize = 18
}, KeyFrame)

local DiscordBtn = CreateElement("TextButton", {
    Size = UDim2.new(0.8, 0, 0.1, 0),
    Position = UDim2.new(0.1, 0, 0.85, 0),
    BackgroundTransparency = 1,
    Text = "Missing a key? Get one on Discord",
    TextColor3 = Color3.fromRGB(150, 150, 150),
    TextSize = 14,
    Font = Enum.Font.Gotham
}, KeyFrame)

MakeDraggable(KeyFrame)

--------------------------------------------------------------------
-- 3. DASHBOARD (Hidden initially)
--------------------------------------------------------------------
local DashboardFrame = CreateElement("Frame", {
    Size = UDim2.new(0.85, 0, 0.5, 0),
    Position = UDim2.new(0.075, 0, 0.25, 0),
    BackgroundColor3 = BG_COLOR,
    Visible = false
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
    BackgroundTransparency = 1
}, DashboardFrame)

local Grid = Instance.new("UIGridLayout", ButtonGrid)
Grid.CellSize = UDim2.new(0.48, 0, 0.25, 0)
Grid.CellPadding = UDim2.new(0.04, 0, 0.05, 0)

local function AddFeature(name)
    local b = CreateElement("TextButton", {
        BackgroundColor3 = SECONDARY_BG,
        Text = name,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.Gotham,
        TextSize = 14
    }, ButtonGrid)
    b.MouseEnter:Connect(function() Tween(b, TweenInfo.new(0.2), {BackgroundColor3 = ACCENT_COLOR}) end)
    b.MouseLeave:Connect(function() Tween(b, TweenInfo.new(0.2), {BackgroundColor3 = SECONDARY_BG}) end)
end

AddFeature("Auto Farm")
AddFeature("Speed Hack")
AddFeature("Fly")
AddFeature("ESP")

MakeDraggable(DashboardFrame)

--------------------------------------------------------------------
-- LOGIC & SEQUENCE
--------------------------------------------------------------------

-- 1. RUN THE LOADING SEQUENCE
task.spawn(function()
    -- Fill the bar
    Tween(BarFill, TweenInfo.new(2.5, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 1, 0)})
    task.wait(2.5)
    
    -- Fade out loading screen
    local fadeOut = Tween(LoadText, TweenInfo.new(0.5), {TextTransparency = 1})
    local fadeOutBar = Tween(BarTrack, TweenInfo.new(0.5), {BackgroundTransparency = 1})
    local fadeOutFill = Tween(BarFill, TweenInfo.new(0.5), {BackgroundTransparency = 1})
    
    task.wait(0.5)
    Tween(LoadingFrame, TweenInfo.new(0.5), {BackgroundTransparency = 1})
    
    task.wait(0.5)
    LoadingFrame:Destroy()
    
    -- Show Key System
    KeyFrame.Visible = true
    KeyFrame.Size = UDim2.new(0,0,0,0) -- Start small for its own pop-in
    Tween(KeyFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back), {Size = UDim2.new(0.8, 0, 0.4, 0)})
end)

-- 2. KEY VERIFICATION
VerifyBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == ACCESS_KEY then
        -- Fade out key system, Fade in Dashboard
        Tween(KeyFrame, TweenInfo.new(0.3), {BackgroundTransparency = 1})
        -- Note: For text elements manually so everything fades smoothly
        for _, v in pairs(KeyFrame:GetDescendants()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox") then
                Tween(v, TweenInfo.new(0.3), {TextTransparency = 1, BackgroundTransparency = 1})
            elseif v:IsA("Frame") then
                Tween(v, TweenInfo.new(0.3), {BackgroundTransparency = 1})
            end
        end
        task.wait(0.3)
        KeyFrame.Visible = false
        DashboardFrame.Visible = true
        DashboardFrame.Size = UDim2.new(0,0,0,0)
        Tween(DashboardFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back), {Size = UDim2.new(0.85, 0, 0.5, 0)})
    else
        -- Error Shake
        local orig = KeyFrame.Position
        for i = 1, 5 do
            KeyFrame.Position = orig + UDim2.new(0, math.random(-10, 10), 0, 0)
            task.wait(0.05)
        end
        KeyFrame.Position = orig
    end
end)

-- 3. DISCORD CLICK
DiscordBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(DISCORD_URL)
        DiscordBtn.Text = "Copied!"
        task.wait(1.5)
        DiscordBtn.Text = "Missing a key? Get one on Discord"
    end
end)

print("XPT Premium System Loaded!")
