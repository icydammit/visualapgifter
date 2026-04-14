-- PREMIUM ICY HUB (FINAL + MINIMIZE)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

pcall(function()
    game:GetService("CoreGui"):FindFirstChild("chillihub"):Destroy()
end)

local player = Players.LocalPlayer

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "chillihub"
ScreenGui.DisplayOrder = 999999
ScreenGui.Parent = game:GetService("CoreGui")

-- NOTIF
local function showNotification(text)
    local notif = Instance.new("TextLabel")
    notif.Size = UDim2.fromScale(0.3, 0.06)
    notif.Position = UDim2.fromScale(0.35, 1.1)
    notif.BackgroundColor3 = Color3.fromRGB(20,20,30)
    notif.TextColor3 = Color3.fromRGB(0,255,200)
    notif.Text = text
    notif.Font = Enum.Font.GothamBold
    notif.TextScaled = true
    notif.Parent = ScreenGui

    Instance.new("UICorner", notif).CornerRadius = UDim.new(0,10)

    TweenService:Create(notif, TweenInfo.new(0.3), {
        Position = UDim2.fromScale(0.35, 0.9)
    }):Play()

    task.delay(2, function()
        TweenService:Create(notif, TweenInfo.new(0.3), {
            Position = UDim2.fromScale(0.35, 1.1)
        }):Play()
        task.wait(0.3)
        notif:Destroy()
    end)
end

-- MAIN UI
local Main = Instance.new("Frame")
Main.Size = UDim2.fromScale(0.92,0.82)
Main.Position = UDim2.fromScale(0.5,0.5)
Main.AnchorPoint = Vector2.new(0.5,0.5)
Main.BackgroundColor3 = Color3.fromRGB(10,10,20)
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0,20)

-- TITLE
local Title = Instance.new("TextLabel")
Title.Size = UDim2.fromScale(1,0.1)
Title.BackgroundTransparency = 1
Title.Text = "Premium Icy Hub"
Title.TextColor3 = Color3.fromRGB(0,255,255)
Title.Font = Enum.Font.GothamBlack
Title.TextScaled = true
Title.Parent = Main

-- 🔥 MINIMIZE BUTTON
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.fromScale(0.05,0.08)
MinimizeBtn.Position = UDim2.fromScale(0.94,0.02)
MinimizeBtn.Text = "-"
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextScaled = true
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255,100,100)
MinimizeBtn.TextColor3 = Color3.new(1,1,1)
MinimizeBtn.Parent = Main
Instance.new("UICorner", MinimizeBtn).CornerRadius = UDim.new(1,0)

-- 🔥 RESTORE BUTTON (BUBBLE)
-- 🔥 RESTORE BUTTON (ICY HUB STYLE)
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.fromScale(0.14,0.08) -- lebih panjang kayak capsule
OpenBtn.Position = UDim2.fromScale(0.82,0.85)
OpenBtn.Text = "ICY HUB ❄️"
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextScaled = true
OpenBtn.BackgroundColor3 = Color3.fromRGB(0,255,200)
OpenBtn.TextColor3 = Color3.new(0,0,0)
OpenBtn.Visible = false
OpenBtn.Parent = ScreenGui

Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1,0)

-- glow dikit biar premium
local stroke = Instance.new("UIStroke", OpenBtn)
stroke.Color = Color3.fromRGB(0,255,255)
stroke.Thickness = 2

-- MINIMIZE FUNCTION
MinimizeBtn.MouseButton1Click:Connect(function()
    TweenService:Create(Main, TweenInfo.new(0.3), {
        Size = UDim2.fromScale(0,0),
        BackgroundTransparency = 1
    }):Play()

    task.wait(0.25)
    Main.Visible = false
    OpenBtn.Visible = true
end)

-- RESTORE FUNCTION
OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = true

    Main.Size = UDim2.fromScale(0,0)
    Main.BackgroundTransparency = 1

    TweenService:Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
        Size = UDim2.fromScale(0.92,0.82),
        BackgroundTransparency = 0
    }):Play()

    OpenBtn.Visible = false
end)

-- TAB BAR
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.fromScale(0.94,0.08)
TabBar.Position = UDim2.fromScale(0.03,0.1)
TabBar.BackgroundTransparency = 1
TabBar.Parent = Main

-- CONTENT WRAPPER
local ContentWrapper = Instance.new("Frame")
ContentWrapper.Size = UDim2.fromScale(0.94,0.75)
ContentWrapper.Position = UDim2.fromScale(0.03,0.2)
ContentWrapper.BackgroundTransparency = 1
ContentWrapper.Parent = Main

-- CONTENT GRID
local Content = Instance.new("Frame")
Content.Size = UDim2.fromScale(1,1)
Content.BackgroundTransparency = 1
Content.Parent = ContentWrapper

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.fromScale(0.48, 0.22)
grid.CellPadding = UDim2.fromScale(0.04, 0.04)
grid.Parent = Content

local function clear()
    for _,v in pairs(Content:GetChildren()) do
        if not v:IsA("UIGridLayout") then
            v:Destroy()
        end
    end
end

-- TAB COLORS
local tabColors = {
    Trade = Color3.fromRGB(0,170,255),
    Player = Color3.fromRGB(0,255,150),
    Misc = Color3.fromRGB(255,170,0),
    Settings = Color3.fromRGB(255,100,100)
}

-- CREATE TAB
local function createTab(name, posX)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.fromScale(0.22,1)
    btn.Position = UDim2.fromScale(posX,0)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(25,25,40)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamBold
    btn.TextScaled = true
    btn.Parent = TabBar

    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)

    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = tabColors[name]
    stroke.Thickness = 2

    return btn
end

local tabTrade = createTab("Trade",0)
local tabPlayer = createTab("Player",0.25)
local tabMisc = createTab("Misc",0.5)
local tabSettings = createTab("Settings",0.75)

-- TOGGLE
local function createToggle(text, desc, color)
    local holder = Instance.new("Frame")
    holder.BackgroundColor3 = color
    holder.Parent = Content
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0,14)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(0.65,1)
    label.BackgroundTransparency = 1
    label.Text = text.."\n"..desc
    label.TextColor3 = Color3.new(1,1,1)
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Parent = holder

    local switch = Instance.new("Frame")
    switch.Size = UDim2.fromScale(0.28,0.5)
    switch.Position = UDim2.fromScale(0.68,0.25)
    switch.BackgroundColor3 = Color3.fromRGB(40,40,40)
    switch.Parent = holder
    Instance.new("UICorner", switch).CornerRadius = UDim.new(1,0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromScale(0.5,1)
    knob.BackgroundColor3 = Color3.new(1,1,1)
    knob.Parent = switch
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

    local state = false

    switch.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            state = not state

            if state then
                TweenService:Create(knob, TweenInfo.new(0.2), {
                    Position = UDim2.fromScale(0.5,0)
                }):Play()
                TweenService:Create(switch, TweenInfo.new(0.2), {
                    BackgroundColor3 = Color3.fromRGB(0,255,150)
                }):Play()
                showNotification(text.." Enabled 🔥")
            else
                TweenService:Create(knob, TweenInfo.new(0.2), {
                    Position = UDim2.fromScale(0,0)
                }):Play()
                TweenService:Create(switch, TweenInfo.new(0.2), {
                    BackgroundColor3 = Color3.fromRGB(40,40,40)
                }):Play()
                showNotification(text.." Disabled ❌")
            end
        end
    end)
end

-- CONTENT
local function loadTrade()
    clear()
    createToggle("⚡ Force Accept","Auto-confirm trade",Color3.fromRGB(0,170,255))
    createToggle("❄ Freeze","Lock controls",Color3.fromRGB(0,200,255))
    createToggle("🚀 Speed","Lag opponent",Color3.fromRGB(255,100,100))
    createToggle("💀 Crash","Disconnect",Color3.fromRGB(200,0,200))
    createToggle("🔁 Auto Trade","Retry instantly",Color3.fromRGB(0,180,120))
    createToggle("👁 Spy","See inventory",Color3.fromRGB(100,100,255))
    createToggle("⭐ Take All","Yoink everything",Color3.fromRGB(200,150,0))
end

local function loadPlayer()
    clear()
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1,0.2)
    label.Text = "Username: "..player.Name
    label.TextScaled = true
    label.TextColor3 = Color3.new(1,1,1)
    label.BackgroundTransparency = 1
    label.Parent = Content
end

local function loadMisc()
    clear()
    createToggle("Auto Execute","Run on join",Color3.fromRGB(100,200,255))
    createToggle("Fast Mode","Boost performance",Color3.fromRGB(255,180,100))
end

local function loadSettings()
    clear()
    createToggle("Blur UI","Visual effect",Color3.fromRGB(150,150,255))
    createToggle("UI Sound","Click sound",Color3.fromRGB(255,150,150))
end

-- EVENTS
tabTrade.MouseButton1Click:Connect(loadTrade)
tabPlayer.MouseButton1Click:Connect(loadPlayer)
tabMisc.MouseButton1Click:Connect(loadMisc)
tabSettings.MouseButton1Click:Connect(loadSettings)

loadTrade()
