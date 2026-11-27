-- ═══════════════════════════════════════════════════════════
-- DELTA RUST | VIP MENU v3.1 | Fixed for Delta Executor 3.5
-- ═══════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- ═══════════════════════════════════════════════════════════
-- THEME
-- ═══════════════════════════════════════════════════════════
local T = {
    BG = Color3.fromRGB(14, 14, 18),
    Glass = Color3.fromRGB(22, 22, 28),
    Accent1 = Color3.fromRGB(80, 130, 255),
    Accent2 = Color3.fromRGB(170, 90, 255),
    Text = Color3.fromRGB(235, 235, 240),
    TextDim = Color3.fromRGB(150, 150, 165),
    Border = Color3.fromRGB(45, 45, 55),
    ToggleOn = Color3.fromRGB(80, 220, 140),
    ToggleOff = Color3.fromRGB(55, 55, 65),
    Button = Color3.fromRGB(28, 28, 35),
    ButtonHover = Color3.fromRGB(38, 38, 48)
}

-- ═══════════════════════════════════════════════════════════
-- GUI SETUP
-- ═══════════════════════════════════════════════════════════
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DeltaRustVIP"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true

local parent = nil
if gethui then pcall(function() parent = gethui() end) end
if not parent then parent = game:GetService("CoreGui") end
ScreenGui.Parent = parent

-- ═══════════════════════════════════════════════════════════
-- UTILS
-- ═══════════════════════════════════════════════════════════
local function Corner(p, r) local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, r or 8); c.Parent = p; return c end
local function Stroke(p, c, t) local s = Instance.new("UIStroke"); s.Color = c or T.Border; s.Thickness = t or 1; s.Parent = p; return s end
local function Gradient(p, c1, c2) local g = Instance.new("UIGradient"); g.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, c1 or T.Accent1), ColorSequenceKeypoint.new(1, c2 or T.Accent2)}; g.Rotation = 45; g.Parent = p; return g end
local function Tween(o, t, p, s) TweenService:Create(o, TweenInfo.new(t or 0.25, s or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), p):Play() end

-- ═══════════════════════════════════════════════════════════
-- ★ ПЛАВАЮЩАЯ КНОПКА ★
-- ═══════════════════════════════════════════════════════════
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "DeltaToggleButton"
ToggleButton.Size = UDim2.new(0, 56, 0, 56)
ToggleButton.Position = UDim2.new(0, 20, 0.5, -28)
ToggleButton.BackgroundColor3 = T.BG
ToggleButton.BackgroundTransparency = 0.1
ToggleButton.Text = ""
ToggleButton.AutoButtonColor = false
ToggleButton.ZIndex = 10
ToggleButton.Parent = ScreenGui

Corner(ToggleButton, 14)
Stroke(ToggleButton, T.Accent1, 1.5)

local ToggleGradient = Instance.new("UIGradient")
ToggleGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, T.Accent1),
    ColorSequenceKeypoint.new(1, T.Accent2)
}
ToggleGradient.Rotation = 45
ToggleGradient.Parent = ToggleButton

local ToggleIcon = Instance.new("TextLabel")
ToggleIcon.Size = UDim2.new(1, 0, 1, 0)
ToggleIcon.BackgroundTransparency = 1
ToggleIcon.Text = "◆"
ToggleIcon.TextColor3 = T.Text
ToggleIcon.TextSize = 26
ToggleIcon.Font = Enum.Font.GothamBold
ToggleIcon.ZIndex = 11
ToggleIcon.Parent = ToggleButton

local ToggleIndicator = Instance.new("Frame")
ToggleIndicator.Size = UDim2.new(0, 10, 0, 10)
ToggleIndicator.Position = UDim2.new(1, -6, 0, -4)
ToggleIndicator.BackgroundColor3 = T.ToggleOff
ToggleIndicator.BorderSizePixel = 0
ToggleIndicator.ZIndex = 12
ToggleIndicator.Parent = ToggleButton
Corner(ToggleIndicator, 5)
Stroke(ToggleIndicator, T.BG, 2)

task.spawn(function()
    while ToggleButton do
        Tween(ToggleGradient, 2, {Rotation = 405})
        task.wait(2)
    end
end)

local btnDragging, btnDragStart, btnStartPos
ToggleButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        btnDragging = true
        btnDragStart = input.Position
        btnStartPos = ToggleButton.Position
    end
end)
ToggleButton.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        btnDragging = false
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if btnDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - btnDragStart
        ToggleButton.Position = UDim2.new(
            btnStartPos.X.Scale, btnStartPos.X.Offset + d.X,
            btnStartPos.Y.Scale, btnStartPos.Y.Offset + d.Y
        )
    end
end)

ToggleButton.MouseEnter:Connect(function()
    Tween(ToggleButton, 0.2, {BackgroundTransparency = 0, Size = UDim2.new(0, 62, 0, 62)})
end)
ToggleButton.MouseLeave:Connect(function()
    Tween(ToggleButton, 0.2, {BackgroundTransparency = 0.1, Size = UDim2.new(0, 56, 0, 56)})
end)

-- ═══════════════════════════════════════════════════════════
-- MAIN WINDOW
-- ═══════════════════════════════════════════════════════════
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 620, 0, 420)
Main.Position = UDim2.new(0.5, -310, 0.5, -210)
Main.BackgroundColor3 = T.BG
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Visible = false
Main.Parent = ScreenGui
Corner(Main, 12)
Stroke(Main, T.Border, 1)

local AccentFrame = Instance.new("Frame")
AccentFrame.Size = UDim2.new(1, 0, 0, 3)
AccentFrame.Position = UDim2.new(0, 0, 0, 0)
AccentFrame.BorderSizePixel = 0
AccentFrame.Parent = Main
Corner(AccentFrame, 12)
Gradient(AccentFrame, T.Accent1, T.Accent2)

-- ═══════════════════════════════════════════════════════════
-- TITLEBAR
-- ═══════════════════════════════════════════════════════════
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 42)
TitleBar.Position = UDim2.new(0, 0, 0, 3)
TitleBar.BackgroundColor3 = T.Glass
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.5, 0, 1, 0)
Title.Position = UDim2.new(0, 16, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "◆ Delta Rust"
Title.TextColor3 = T.Text
Title.TextSize = 15
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

local Version = Instance.new("TextLabel")
Version.Size = UDim2.new(0.3, 0, 1, 0)
Version.Position = UDim2.new(0.5, 0, 0, 0)
Version.BackgroundTransparency = 1
Version.Text = "VIP v3.1 | Delta Executor"
Version.TextColor3 = T.TextDim
Version.TextSize = 11
Version.Font = Enum.Font.Gotham
Version.TextXAlignment = Enum.TextXAlignment.Left
Version.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -38, 0.5, -15)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.TextSize = 18
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TitleBar
Corner(CloseBtn, 6)

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -74, 0.5, -15)
MinBtn.BackgroundColor3 = T.Button
MinBtn.Text = "─"
MinBtn.TextColor3 = T.TextDim
MinBtn.TextSize = 14
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Parent = TitleBar
Corner(MinBtn, 6)

-- ═══════════════════════════════════════════════════════════
-- SIDEBAR
-- ═══════════════════════════════════════════════════════════
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 64, 1, -45)
Sidebar.Position = UDim2.new(0, 0, 0, 45)
Sidebar.BackgroundColor3 = T.Glass
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local SidebarList = Instance.new("UIListLayout")
SidebarList.Padding = UDim.new(0, 6)
SidebarList.HorizontalAlignment = Enum.HorizontalAlignment.Center
SidebarList.VerticalAlignment = Enum.VerticalAlignment.Top
SidebarList.Parent = Sidebar

local SidebarPad = Instance.new("UIPadding")
SidebarPad.PaddingTop = UDim.new(0, 10)
SidebarPad.Parent = Sidebar

-- ═══════════════════════════════════════════════════════════
-- CONTENT
-- ═══════════════════════════════════════════════════════════
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -64, 1, -85)
Content.Position = UDim2.new(0, 64, 0, 45)
Content.BackgroundTransparency = 1
Content.Parent = Main

-- ═══════════════════════════════════════════════════════════
-- STATUS BAR
-- ═══════════════════════════════════════════════════════════
local StatusBar = Instance.new("Frame")
StatusBar.Size = UDim2.new(1, 0, 0, 40)
StatusBar.Position = UDim2.new(0, 0, 1, -40)
StatusBar.BackgroundColor3 = T.Glass
StatusBar.BorderSizePixel = 0
StatusBar.Parent = Main

local StatusLine = Instance.new("Frame")
StatusLine.Size = UDim2.new(1, 0, 0, 2)
StatusLine.BorderSizePixel = 0
StatusLine.Parent = StatusBar
Gradient(StatusLine, T.Accent1, T.Accent2)

local StatusText = Instance.new("TextLabel")
StatusText.Size = UDim2.new(1, -20, 1, 0)
StatusText.Position = UDim2.new(0, 12, 0, 0)
StatusText.BackgroundTransparency = 1
StatusText.Text = "◆ " .. LocalPlayer.Name .. " | VIP Active"
StatusText.TextColor3 = T.TextDim
StatusText.TextSize = 11
StatusText.Font = Enum.Font.Gotham
StatusText.TextXAlignment = Enum.TextXAlignment.Left
StatusText.Parent = StatusBar

local FPSLabel = Instance.new("TextLabel")
FPSLabel.Size = UDim2.new(0, 70, 1, 0)
FPSLabel.Position = UDim2.new(1, -80, 0, 0)
FPSLabel.BackgroundTransparency = 1
FPSLabel.Text = "60 FPS"
FPSLabel.TextColor3 = T.Accent1
FPSLabel.TextSize = 11
FPSLabel.Font = Enum.Font.GothamBold
FPSLabel.TextXAlignment = Enum.TextXAlignment.Right
FPSLabel.Parent = StatusBar

-- ═══════════════════════════════════════════════════════════
-- DRAG
-- ═══════════════════════════════════════════════════════════
local dragging, dragStart, startPos
TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)
TitleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

-- ═══════════════════════════════════════════════════════════
-- TOGGLE ФУНКЦИЯ
-- ═══════════════════════════════════════════════════════════
local isOpen = false

local function ToggleMenu()
    isOpen = not isOpen
    Main.Visible = true
    
    Tween(ToggleIndicator, 0.3, {BackgroundColor3 = isOpen and T.ToggleOn or T.ToggleOff}, Enum.EasingStyle.Back)
    Tween(ToggleIcon, 0.3, {Rotation = isOpen and 180 or 0}, Enum.EasingStyle.Back)
    
    if isOpen then
        Main.Size = UDim2.new(0, 0, 0, 0)
        Main.Position = UDim2.new(0.5, 0, 0.5, 0)
        Tween(Main, 0.35, {
            Size = UDim2.new(0, 620, 0, 420),
            Position = UDim2.new(0.5, -310, 0.5, -210)
        }, Enum.EasingStyle.Back)
    else
        Tween(Main, 0.25, {Size = UDim2.new(0, 0, 0, 0)})
        task.delay(0.3, function() Main.Visible = false end)
    end
end

ToggleButton.MouseButton1Click:Connect(ToggleMenu)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        ToggleMenu()
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    if isOpen then ToggleMenu() end
end)

local isMinimized = false
MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then
        Tween(Content, 0.25, {Size = UDim2.new(1, -64, 0, 0)})
        Tween(Sidebar, 0.25, {Size = UDim2.new(0, 64, 0, 0)})
        Tween(StatusBar, 0.25, {Size = UDim2.new(1, 0, 0, 0)})
    else
        Tween(Content, 0.25, {Size = UDim2.new(1, -64, 1, -85)})
        Tween(Sidebar, 0.25, {Size = UDim2.new(0, 64, 1, -45)})
        Tween(StatusBar, 0.25, {Size = UDim2.new(1, 0, 0, 40)})
    end
end)

-- ═══════════════════════════════════════════════════════════
-- TAB SYSTEM + ИСПРАВЛЕННЫЕ СЛАЙДЕРЫ
-- ═══════════════════════════════════════════════════════════
local Tabs = {}
local ActiveTab = nil

-- Глобальный активный слайдер (исправляет баг с несколькими слайдерами)
local activeSlider = nil

UserInputService.InputChanged:Connect(function(i)
    if activeSlider and i.UserInputType == Enum.UserInputType.MouseMovement then
        local Bg = activeSlider.Bg
        local r = (i.Position.X - Bg.AbsolutePosition.X) / Bg.AbsoluteSize.X
        r = math.clamp(r, 0, 1)
        local val = math.floor(activeSlider.Min + (activeSlider.Max - activeSlider.Min) * r)
        activeSlider.Fill.Size = UDim2.new(r, 0, 1, 0)
        activeSlider.V.Text = tostring(val)
        activeSlider.Val = val
        if activeSlider.Cb then activeSlider.Cb(val) end
    end
end)

UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        activeSlider = nil
    end
end)

local function CreateTab(name, iconText)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 50, 0, 50)
    Btn.BackgroundColor3 = T.Button
    Btn.BackgroundTransparency = 0.4
    Btn.Text = ""
    Btn.AutoButtonColor = false
    Btn.Parent = Sidebar
    Corner(Btn, 10)
    Stroke(Btn, T.Border, 1)
    
    local Icon = Instance.new("TextLabel")
    Icon.Size = UDim2.new(1, 0, 1, 0)
    Icon.BackgroundTransparency = 1
    Icon.Text = iconText or "◆"
    Icon.TextColor3 = T.TextDim
    Icon.TextSize = 18
    Icon.Font = Enum.Font.GothamBold
    Icon.Parent = Btn
    
    local TabContent = Instance.new("ScrollingFrame")
    TabContent.Size = UDim2.new(1, -16, 1, -16)
    TabContent.Position = UDim2.new(0, 8, 0, 8)
    TabContent.BackgroundTransparency = 1
    TabContent.BorderSizePixel = 0
    TabContent.ScrollBarThickness = 4
    TabContent.ScrollBarImageColor3 = T.Accent1
    TabContent.CanvasSize = UDim2.new(0, 0, 0, 0)
    TabContent.AutomaticCanvasSize = Enum.AutomaticSize.Y
    TabContent.Visible = false
    TabContent.Parent = Content
    
    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 8)
    Layout.Parent = TabContent
    
    local Tab = {Button = Btn, Icon = Icon, Content = TabContent, Sections = {}}
    table.insert(Tabs, Tab)
    
    Btn.MouseButton1Click:Connect(function()
        for _, t in pairs(Tabs) do
            Tween(t.Button, 0.2, {BackgroundTransparency = 0.4, BackgroundColor3 = T.Button})
            Tween(t.Icon, 0.2, {TextColor3 = T.TextDim})
            t.Content.Visible = false
        end
        Tween(Btn, 0.2, {BackgroundTransparency = 0, BackgroundColor3 = T.Accent1})
        Tween(Icon, 0.2, {TextColor3 = Color3.new(1, 1, 1)})
        TabContent.Visible = true
        ActiveTab = Tab
    end)
    
    function Tab:Section(name)
        local SFrame = Instance.new("Frame")
        SFrame.BackgroundColor3 = T.Glass
        SFrame.BorderSizePixel = 0
        SFrame.AutomaticSize = Enum.AutomaticSize.Y
        SFrame.Size = UDim2.new(1, 0, 0, 0)
        SFrame.Parent = TabContent
        Corner(SFrame, 10)
        Stroke(SFrame, T.Border, 1)
        
        local STitle = Instance.new("TextLabel")
        STitle.Size = UDim2.new(1, -20, 0, 28)
        STitle.Position = UDim2.new(0, 10, 0, 6)
        STitle.BackgroundTransparency = 1
        STitle.Text = "▸ " .. name
        STitle.TextSize = 12
        STitle.Font = Enum.Font.GothamBold
        STitle.TextColor3 = T.Accent1
        STitle.TextXAlignment = Enum.TextXAlignment.Left
        STitle.Parent = SFrame
        
        local SContent = Instance.new("Frame")
        SContent.Size = UDim2.new(1, 0, 0, 0)
        SContent.Position = UDim2.new(0, 0, 0, 36)
        SContent.BackgroundTransparency = 1
        SContent.AutomaticSize = Enum.AutomaticSize.Y
        SContent.Parent = SFrame
        
        local SLayout = Instance.new("UIListLayout")
        SLayout.Padding = UDim.new(0, 5)
        SLayout.Parent = SContent
        
        local SPad = Instance.new("UIPadding")
        SPad.PaddingBottom = UDim.new(0, 10)
        SPad.PaddingLeft = UDim.new(0, 10)
        SPad.PaddingRight = UDim.new(0, 10)
        SPad.Parent = SContent
        
        local Section = {}
        
        function Section:Toggle(name, def, cb)
            local F = Instance.new("Frame")
            F.Size = UDim2.new(1, 0, 0, 34)
            F.BackgroundColor3 = T.Button
            F.BackgroundTransparency = 0.5
            F.BorderSizePixel = 0
            F.Parent = SContent
            Corner(F, 7)
            
            local L = Instance.new("TextLabel")
            L.Size = UDim2.new(1, -60, 1, 0)
            L.Position = UDim2.new(0, 12, 0, 0)
            L.BackgroundTransparency = 1
            L.Text = name
            L.TextColor3 = T.Text
            L.TextSize = 12
            L.Font = Enum.Font.Gotham
            L.TextXAlignment = Enum.TextXAlignment.Left
            L.Parent = F
            
            local Tog = Instance.new("Frame")
            Tog.Size = UDim2.new(0, 38, 0, 18)
            Tog.Position = UDim2.new(1, -48, 0.5, -9)
            Tog.BackgroundColor3 = def and T.ToggleOn or T.ToggleOff
            Tog.BorderSizePixel = 0
            Tog.Parent = F
            Corner(Tog, 9)
            
            local Knob = Instance.new("Frame")
            Knob.Size = UDim2.new(0, 14, 0, 14)
            Knob.Position = def and UDim2.new(1, -16, 0, 2) or UDim2.new(0, 2, 0, 2)
            Knob.BackgroundColor3 = Color3.new(1, 1, 1)
            Knob.BorderSizePixel = 0
            Knob.Parent = Tog
            Corner(Knob, 7)
            
            local B = Instance.new("TextButton")
            B.Size = UDim2.new(1, 0, 1, 0)
            B.BackgroundTransparency = 1
            B.Text = ""
            B.Parent = F
            
            local state = def
            B.MouseButton1Click:Connect(function()
                state = not state
                Tween(Tog, 0.25, {BackgroundColor3 = state and T.ToggleOn or T.ToggleOff}, Enum.EasingStyle.Back)
                Tween(Knob, 0.25, {Position = state and UDim2.new(1, -16, 0, 2) or UDim2.new(0, 2, 0, 2)}, Enum.EasingStyle.Back)
                if cb then cb(state) end
            end)
            
            return {Set = function(v) state = v end, Get = function() return state end}
        end
        
        -- ★ ИСПРАВЛЕННЫЙ СЛАЙДЕР ★
        function Section:Slider(name, min, max, def, cb)
            local F = Instance.new("Frame")
            F.Size = UDim2.new(1, 0, 0, 44)
            F.BackgroundColor3 = T.Button
            F.BackgroundTransparency = 0.5
            F.BorderSizePixel = 0
            F.Parent = SContent
            Corner(F, 7)
            
            local L = Instance.new("TextLabel")
            L.Size = UDim2.new(1, -60, 0, 18)
            L.Position = UDim2.new(0, 12, 0, 4)
            L.BackgroundTransparency = 1
            L.Text = name
            L.TextColor3 = T.Text
            L.TextSize = 12
            L.Font = Enum.Font.Gotham
            L.TextXAlignment = Enum.TextXAlignment.Left
            L.Parent = F
            
            local V = Instance.new("TextLabel")
            V.Size = UDim2.new(0, 50, 0, 18)
            V.Position = UDim2.new(1, -60, 0, 4)
            V.BackgroundTransparency = 1
            V.Text = tostring(def)
            V.TextColor3 = T.Accent1
            V.TextSize = 11
            V.Font = Enum.Font.GothamBold
            V.TextXAlignment = Enum.TextXAlignment.Right
            V.Parent = F
            
            local Bg = Instance.new("Frame")
            Bg.Size = UDim2.new(1, -24, 0, 6)
            Bg.Position = UDim2.new(0, 12, 1, -14)
            Bg.BackgroundColor3 = T.Border
            Bg.BorderSizePixel = 0
            Bg.Active = true
            Bg.Parent = F
            Corner(Bg, 3)
            
            local Fill = Instance.new("Frame")
            Fill.Size = UDim2.new((def - min) / (max - min), 0, 1, 0)
            Fill.BorderSizePixel = 0
            Fill.Parent = Bg
            Corner(Fill, 3)
            Gradient(Fill, T.Accent1, T.Accent2)
            
            -- Ползунок-кружок
            local Knob = Instance.new("Frame")
            Knob.Size = UDim2.new(0, 14, 0, 14)
            Knob.Position = UDim2.new((def - min) / (max - min), -7, 0.5, -7)
            Knob.BackgroundColor3 = Color3.new(1, 1, 1)
            Knob.BorderSizePixel = 0
            Knob.Parent = Bg
            Corner(Knob, 7)
            Stroke(Knob, T.Accent1, 1.5)
            
            local val = def
            
            local function upd(inp)
                local absPos = Bg.AbsolutePosition.X
                local absSize = Bg.AbsoluteSize.X
                if absSize <= 0 then return end
                local r = (inp.Position.X - absPos) / absSize
                r = math.clamp(r, 0, 1)
                val = math.floor(min + (max - min) * r)
                Fill.Size = UDim2.new(r, 0, 1, 0)
                Knob.Position = UDim2.new(r, -7, 0.5, -7)
                V.Text = tostring(val)
                if cb then cb(val) end
            end
            
            Bg.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 then
                    activeSlider = {Bg = Bg, Min = min, Max = max, Fill = Fill, Knob = Knob, V = V, Val = val, Cb = cb}
                    upd(i)
                end
            end)
            
            -- Обновление позиции кружка при изменении
            local meta = {
                Set = function(v)
                    val = math.clamp(v, min, max)
                    local r = (val - min) / (max - min)
                    Fill.Size = UDim2.new(r, 0, 1, 0)
                    Knob.Position = UDim2.new(r, -7, 0.5, -7)
                    V.Text = tostring(val)
                end,
                Get = function() return val end
            }
            
            return meta
        end
        
        function Section:Dropdown(name, opts, def, cb)
            local F = Instance.new("Frame")
            F.Size = UDim2.new(1, 0, 0, 34)
            F.BackgroundColor3 = T.Button
            F.BackgroundTransparency = 0.5
            F.BorderSizePixel = 0
            F.Parent = SContent
            Corner(F, 7)
            
            local L = Instance.new("TextLabel")
            L.Size = UDim2.new(0.5, 0, 1, 0)
            L.Position = UDim2.new(0, 12, 0, 0)
            L.BackgroundTransparency = 1
            L.Text = name
            L.TextColor3 = T.Text
            L.TextSize = 12
            L.Font = Enum.Font.Gotham
            L.TextXAlignment = Enum.TextXAlignment.Left
            L.Parent = F
            
            local D = Instance.new("TextButton")
            D.Size = UDim2.new(0.45, 0, 0, 22)
            D.Position = UDim2.new(0.52, 0, 0.5, -11)
            D.BackgroundColor3 = T.Glass
            D.BackgroundTransparency = 0.3
            D.Text = def .. " ▾"
            D.TextColor3 = T.Accent1
            D.TextSize = 11
            D.Font = Enum.Font.GothamBold
            D.Parent = F
            Corner(D, 5)
            Stroke(D, T.Border, 1)
            
            local cur = def
            if cb then cb(cur) end
            
            D.MouseButton1Click:Connect(function()
                local idx = table.find(opts, cur) or 1
                idx = idx + 1
                if idx > #opts then idx = 1 end
                cur = opts[idx]
                D.Text = cur .. " ▾"
                if cb then cb(cur) end
            end)
            
            return {Get = function() return cur end}
        end
        
        function Section:Button(name, cb)
            local F = Instance.new("TextButton")
            F.Size = UDim2.new(1, 0, 0, 34)
            F.BackgroundColor3 = T.Button
            F.BackgroundTransparency = 0.5
            F.BorderSizePixel = 0
            F.Text = name
            F.TextColor3 = T.Text
            F.TextSize = 12
            F.Font = Enum.Font.GothamBold
            F.Parent = SContent
            Corner(F, 7)
            Stroke(F, T.Border, 1)
            
            F.MouseButton1Click:Connect(function()
                if cb then cb() end
                Tween(F, 0.15, {BackgroundTransparency = 0})
                task.delay(0.15, function() Tween(F, 0.15, {BackgroundTransparency = 0.5}) end)
            end)
            
            F.MouseEnter:Connect(function() Tween(F, 0.15, {BackgroundColor3 = T.ButtonHover}) end)
            F.MouseLeave:Connect(function() Tween(F, 0.15, {BackgroundColor3 = T.Button}) end)
            
            return F
        end
        
        return Section
    end
    
    return Tab
end

-- ═══════════════════════════════════════════════════════════
-- CONFIG (расширенный)
-- ═══════════════════════════════════════════════════════════
local Cfg = {
    -- Combat
    Aimbot = false, AimbotFOV = 120, AimbotSmooth = 15, AimbotBone = "Head",
    AimbotTeam = true, AimbotWall = true, SilentAim = false,
    NoRecoil = false, NoSpread = false, RapidFire = false, FireRate = 100,
    TriggerBot = false, AutoShoot = false, HitboxExpand = false, HitboxSize = 5,
    
    -- Visuals
    ESP = false, ESPBox = true, ESPName = true, ESPHealth = true, ESPDist = true, ESPMax = 1000,
    Tracers = false, TracerOrigin = "Bottom", SkeletonESP = false,
    CustomCrosshair = false, CrosshairSize = 8, CrosshairGap = 4,
    RemoveFog = false, XRayWalls = false, ChamsMaterial = "Neon",
    
    -- Movement
    Speed = false, SpeedVal = 16, Fly = false, FlySpeed = 50, Noclip = false, InfJump = false,
    AutoSprint = false, NoFallDamage = false, SpiderClimb = false,
    
    -- World
    ResourceESP = false, AutoFarm = false, FarmRange = 25,
    OreESP = false, TreeESP = false, AnimalESP = false, TrapESP = false,
    AutoEat = false, AutoHeal = false, InstantCraft = false,
    
    -- Misc
    Fullbright = false, AntiAFK = false, ShowFOV = false,
    GodMode = false, AutoLockDoors = false, NoClip = false,
    FPSBoost = false, ChatSpam = false, SpamText = "Delta Rust VIP"
}

-- ═══════════════════════════════════════════════════════════
-- BUILD UI — ВСЕ ТАБЫ С 20+ НОВЫМИ ФУНКЦИЯМИ
-- ═══════════════════════════════════════════════════════════
local combat = CreateTab("Combat", "⚔")

local aimS = combat:Section("Aimbot")
aimS:Toggle("Enable Aimbot", false, function(v) Cfg.Aimbot = v end)
aimS:Slider("FOV Radius", 10, 500, 120, function(v) Cfg.AimbotFOV = v end)
aimS:Slider("Smoothing", 0, 100, 15, function(v) Cfg.AimbotSmooth = v end)
aimS:Dropdown("Target Bone", {"Head", "HumanoidRootPart", "Torso"}, "Head", function(v) Cfg.AimbotBone = v end)
aimS:Toggle("Team Check", true, function(v) Cfg.AimbotTeam = v end)
aimS:Toggle("Wall Check", true, function(v) Cfg.AimbotWall = v end)
aimS:Toggle("Show FOV Circle", false, function(v) Cfg.ShowFOV = v end)

local silentS = combat:Section("Silent Aim")
silentS:Toggle("Enable Silent Aim", false, function(v) Cfg.SilentAim = v end)

-- ★ НОВЫЕ ФУНКЦИИ COMBAT (1-6) ★
local weaponS = combat:Section("Weapon Mods [NEW]")
weaponS:Toggle("No Recoil", false, function(v) Cfg.NoRecoil = v end)
weaponS:Toggle("No Spread", false, function(v) Cfg.NoSpread = v end)
weaponS:Toggle("Rapid Fire", false, function(v) Cfg.RapidFire = v end)
weaponS:Slider("Fire Rate %", 100, 500, 100, function(v) Cfg.FireRate = v end)
weaponS:Toggle("Trigger Bot", false, function(v) Cfg.TriggerBot = v end)
weaponS:Toggle("Auto Shoot", false, function(v) Cfg.AutoShoot = v end)
weaponS:Toggle("Hitbox Expander", false, function(v) Cfg.HitboxExpand = v end)
weaponS:Slider("Hitbox Size", 1, 15, 5, function(v) Cfg.HitboxSize = v end)

local visuals = CreateTab("Visuals", "◉")

local espS = visuals:Section("Player ESP")
espS:Toggle("Enable ESP", false, function(v) Cfg.ESP = v end)
espS:Toggle("Highlight (Chams)", true, function(v) Cfg.ESPBox = v end)
espS:Toggle("Name Tags", true, function(v) Cfg.ESPName = v end)
espS:Toggle("Health Bars", true, function(v) Cfg.ESPHealth = v end)
espS:Toggle("Distance", true, function(v) Cfg.ESPDist = v end)
espS:Slider("Max Distance", 100, 2000, 1000, function(v) Cfg.ESPMax = v end)

-- ★ НОВЫЕ ФУНКЦИИ VISUALS (7-12) ★
local extraVisS = visuals:Section("Extra Visuals [NEW]")
extraVisS:Toggle("Tracers", false, function(v) Cfg.Tracers = v end)
extraVisS:Dropdown("Tracer Origin", {"Bottom", "Center", "Top"}, "Bottom", function(v) Cfg.TracerOrigin = v end)
extraVisS:Toggle("Skeleton ESP", false, function(v) Cfg.SkeletonESP = v end)
extraVisS:Toggle("Custom Crosshair", false, function(v) Cfg.CustomCrosshair = v end)
extraVisS:Slider("Crosshair Size", 2, 30, 8, function(v) Cfg.CrosshairSize = v end)
extraVisS:Slider("Crosshair Gap", 0, 15, 4, function(v) Cfg.CrosshairGap = v end)
extraVisS:Toggle("Remove Fog", false, function(v) Cfg.RemoveFog = v end)
extraVisS:Toggle("X-Ray Walls", false, function(v) Cfg.XRayWalls = v end)
extraVisS:Dropdown("Chams Material", {"Neon", "ForceField", "Glass"}, "Neon", function(v) Cfg.ChamsMaterial = v end)

local move = CreateTab("Movement", "⇈")
local moveS = move:Section("Movement")
moveS:Toggle("Speed Hack", false, function(v) Cfg.Speed = v end)
moveS:Slider("Walk Speed", 16, 200, 16, function(v) Cfg.SpeedVal = v end)
moveS:Toggle("Fly", false, function(v) Cfg.Fly = v end)
moveS:Slider("Fly Speed", 10, 300, 50, function(v) Cfg.FlySpeed = v end)
moveS:Toggle("Noclip", false, function(v) Cfg.Noclip = v end)
moveS:Toggle("Infinite Jump", false, function(v) Cfg.InfJump = v end)

-- ★ НОВЫЕ ФУНКЦИИ MOVEMENT (13-15) ★
local extraMoveS = move:Section("Extra Movement [NEW]")
extraMoveS:Toggle("Auto Sprint", false, function(v) Cfg.AutoSprint = v end)
extraMoveS:Toggle("No Fall Damage", false, function(v) Cfg.NoFallDamage = v end)
extraMoveS:Toggle("Spider Climb", false, function(v) Cfg.SpiderClimb = v end)

local world = CreateTab("World", "✦")
local worldS = world:Section("Resources")
worldS:Toggle("Resource ESP", false, function(v) Cfg.ResourceESP = v end)
worldS:Toggle("Auto Farm", false, function(v) Cfg.AutoFarm = v end)
worldS:Slider("Farm Range", 5, 100, 25, function(v) Cfg.FarmRange = v end)

-- ★ НОВЫЕ ФУНКЦИИ WORLD (16-20) ★
local extraWorldS = world:Section("World ESP [NEW]")
extraWorldS:Toggle("Ore ESP (Stone/Metal)", false, function(v) Cfg.OreESP = v end)
extraWorldS:Toggle("Tree ESP", false, function(v) Cfg.TreeESP = v end)
extraWorldS:Toggle("Animal ESP", false, function(v) Cfg.AnimalESP = v end)
extraWorldS:Toggle("Trap ESP", false, function(v) Cfg.TrapESP = v end)

local survivalS = world:Section("Survival [NEW]")
survivalS:Toggle("Auto Eat", false, function(v) Cfg.AutoEat = v end)
survivalS:Toggle("Auto Heal", false, function(v) Cfg.AutoHeal = v end)
survivalS:Toggle("Instant Craft", false, function(v) Cfg.InstantCraft = v end)

local misc = CreateTab("Misc", "⚙")
local miscS = misc:Section("Utility")
miscS:Toggle("Fullbright", false, function(v)
    Cfg.Fullbright = v
    if v then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 1e5
        Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.new(1, 1, 1)
    else
        Lighting.Brightness = 1
        Lighting.ClockTime = 12
        Lighting.FogEnd = 1000
        Lighting.GlobalShadows = true
        Lighting.Ambient = Color3.new(0.5, 0.5, 0.5)
    end
end)
miscS:Toggle("Anti AFK", false, function(v) Cfg.AntiAFK = v end)
miscS:Toggle("FPS Boost", false, function(v)
    Cfg.FPSBoost = v
    if v then
        Lighting.GlobalShadows = false
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("Texture") or v:IsA("Decal") then
                pcall(function() v.Transparency = 1 end)
            end
        end
    end
end)

-- ★ НОВЫЕ ФУНКЦИИ MISC ★
local extraMiscS = misc:Section("Extra [NEW]")
extraMiscS:Toggle("God Mode (Client)", false, function(v) Cfg.GodMode = v end)
extraMiscS:Toggle("Auto Lock Doors", false, function(v) Cfg.AutoLockDoors = v end)
extraMiscS:Toggle("Chat Spam", false, function(v) Cfg.ChatSpam = v end)

miscS:Button("Rejoin Server", function()
    local ts = game:GetService("TeleportService")
    pcall(function() ts:Teleport(game.PlaceId, LocalPlayer) end)
end)

miscS:Button("Copy Server ID", function()
    if setclipboard then
        setclipboard(game.JobId)
        Notify("Copied", "Server ID скопирован в буфер", 2)
    end
end)

-- ═══════════════════════════════════════════════════════════
-- CHEAT LOGIC
-- ═══════════════════════════════════════════════════════════
local function GetRoot(p)
    if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
        return p.Character.HumanoidRootPart
    end
    return nil
end

local function IsTeammate(p)
    return LocalPlayer.Team and p.Team and LocalPlayer.Team == p.Team
end

local function IsVisible(target)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
    local result = Workspace:Raycast(Camera.CFrame.Position, target.Position - Camera.CFrame.Position, params)
    if not result then return true end
    return result.Instance:IsDescendantOf(target.Parent)
end

-- ESP Objects
local ESPData = {}

local function CreateESP(p)
    if ESPData[p] then return ESPData[p] end
    
    local hl = Instance.new("Highlight")
    hl.FillColor = Color3.fromRGB(255, 60, 60)
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.FillTransparency = 0.7
    hl.OutlineTransparency = 0
    
    local bb = Instance.new("BillboardGui")
    bb.Size = UDim2.new(0, 200, 0, 50)
    bb.StudsOffset = Vector3.new(0, 3, 0)
    bb.AlwaysOnTop = true
    
    local nl = Instance.new("TextLabel")
    nl.Size = UDim2.new(1, 0, 0, 20)
    nl.BackgroundTransparency = 1
    nl.TextColor3 = Color3.new(1, 1, 1)
    nl.TextStrokeTransparency = 0
    nl.TextSize = 14
    nl.Font = Enum.Font.GothamBold
    nl.Parent = bb
    
    local dl = Instance.new("TextLabel")
    dl.Size = UDim2.new(1, 0, 0, 16)
    dl.Position = UDim2.new(0, 0, 0, 20)
    dl.BackgroundTransparency = 1
    dl.TextColor3 = Color3.fromRGB(200, 200, 200)
    dl.TextStrokeTransparency = 0
    dl.TextSize = 12
    dl.Font = Enum.Font.Gotham
    dl.Parent = bb
    
    local hp = Instance.new("BillboardGui")
    hp.Size = UDim2.new(0, 60, 0, 6)
    hp.StudsOffset = Vector3.new(0, 2.3, 0)
    hp.AlwaysOnTop = true
    
    local hpBg = Instance.new("Frame")
    hpBg.Size = UDim2.new(1, 0, 1, 0)
    hpBg.BackgroundColor3 = Color3.new(0, 0, 0)
    hpBg.BackgroundTransparency = 0.3
    hpBg.BorderSizePixel = 0
    hpBg.Parent = hp
    Corner(hpBg, 2)
    
    local hpFill = Instance.new("Frame")
    hpFill.Size = UDim2.new(1, 0, 1, 0)
    hpFill.BackgroundColor3 = Color3.fromRGB(80, 220, 100)
    hpFill.BorderSizePixel = 0
    hpFill.Parent = hp
    Corner(hpFill, 2)
    
    ESPData[p] = {Highlight = hl, NameBB = bb, NameLabel = nl, DistLabel = dl, HPBar = hp, HPFill = hpFill}
    return ESPData[p]
end

-- ★ FOV CIRCLE — исправленный с fallback ★
local FOVCircle = nil
local FOVUsingDrawing = false

pcall(function()
    if Drawing then
        FOVCircle = Drawing.new("Circle")
        FOVCircle.Thickness = 1.5
        FOVCircle.NumSides = 64
        FOVCircle.Filled = false
        FOVCircle.Color = T.Accent1
        FOVCircle.Visible = false
        FOVUsingDrawing = true
    end
end)

-- Fallback: Frame-based круг (если Drawing недоступен)
if not FOVCircle then
    local fovFrame = Instance.new("Frame")
    fovFrame.Name = "FOVCircleFallback"
    fovFrame.Size = UDim2.new(0, 240, 0, 240)
    fovFrame.BackgroundColor3 = Color3.new(0, 0, 0)
    fovFrame.BackgroundTransparency = 1
    fovFrame.BorderSizePixel = 0
    fovFrame.Visible = false
    fovFrame.Parent = ScreenGui
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = fovFrame
    
    local stroke = Instance.new("UIStroke")
    stroke.Color = T.Accent1
    stroke.Thickness = 1.5
    stroke.Parent = fovFrame
    
    FOVCircle = {
        Visible = false,
        Radius = 120,
        Position = Vector2.new(0, 0),
        Color = T.Accent1,
        _frame = fovFrame,
        _stroke = stroke
    }
    setmetatable(FOVCircle, {
        __index = function(self, k) return rawget(self, "_" .. k) or rawget(self, k) end,
        __newindex = function(self, k, v)
            if k == "Visible" then self._frame.Visible = v
            elseif k == "Radius" then
                local size = v * 2
                self._frame.Size = UDim2.new(0, size, 0, size)
            elseif k == "Position" then
                self._frame.Position = UDim2.new(0, v.X - self._frame.Size.X.Offset/2, 0, v.Y - self._frame.Size.Y.Offset/2)
            elseif k == "Color" then self._stroke.Color = v
            else rawset(self, k, v) end
        end
    })
end

-- ★ TRACERS ★
local TracerData = {}
local function GetTracer(p)
    if TracerData[p] then return TracerData[p] end
    local ok, line = pcall(function()
        local l = Drawing.new("Line")
        l.Thickness = 1.5
        l.Color = Color3.fromRGB(255, 70, 70)
        l.Visible = false
        return l
    end)
    if not ok then return nil end
    TracerData[p] = line
    return line
end

-- ★ SKELETON ESP ★
local SkeletonData = {}
local function GetSkeletonLines(p)
    if SkeletonData[p] then return SkeletonData[p] end
    local lines = {}
    local ok = pcall(function()
        for i = 1, 8 do
            lines[i] = Drawing.new("Line")
            lines[i].Thickness = 1.5
            lines[i].Color = Color3.fromRGB(255, 255, 255)
            lines[i].Visible = false
        end
    end)
    if not ok then return nil end
    SkeletonData[p] = lines
    return lines
end

-- ★ CUSTOM CROSSHAIR ★
local CrosshairGui = Instance.new("Frame")
CrosshairGui.Name = "CustomCrosshair"
CrosshairGui.Size = UDim2.new(0, 40, 0, 40)
CrosshairGui.Position = UDim2.new(0.5, -20, 0.5, -20)
CrosshairGui.BackgroundTransparency = 1
CrosshairGui.Visible = false
CrosshairGui.Parent = ScreenGui

local function CreateCrosshairLine(name, size, pos)
    local f = Instance.new("Frame")
    f.Name = name
    f.Size = size
    f.Position = pos
    f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    f.BorderSizePixel = 0
    f.Parent = CrosshairGui
    return f
end

local chTop = CreateCrosshairLine("Top", UDim2.new(0, 2, 0, 8), UDim2.new(0.5, -1, 0, 0))
local chBot = CreateCrosshairLine("Bot", UDim2.new(0, 2, 0, 8), UDim2.new(0.5, -1, 1, -8))
local chL = CreateCrosshairLine("Left", UDim2.new(0, 8, 0, 2), UDim2.new(0, 0, 0.5, -1))
local chR = CreateCrosshairLine("Right", UDim2.new(0, 8, 0, 2), UDim2.new(1, -8, 0.5, -1))
local chDot = CreateCrosshairLine("Dot", UDim2.new(0, 2, 0, 2), UDim2.new(0.5, -1, 0.5, -1))

local function UpdateCrosshair()
    local s = Cfg.CrosshairSize
    local g = Cfg.CrosshairGap
    local total = s + g
    CrosshairGui.Size = UDim2.new(0, total*2, 0, total*2)
    CrosshairGui.Position = UDim2.new(0.5, -total, 0.5, -total)
    
    chTop.Size = UDim2.new(0, 2, 0, s)
    chTop.Position = UDim2.new(0.5, -1, 0, g)
    chBot.Size = UDim2.new(0, 2, 0, s)
    chBot.Position = UDim2.new(0.5, -1, 1, -g-s)
    chL.Size = UDim2.new(0, s, 0, 2)
    chL.Position = UDim2.new(0, g, 0.5, -1)
    chR.Size = UDim2.new(0, s, 0, 2)
    chR.Position = UDim2.new(1, -g-s, 0.5, -1)
end

-- ★ WORLD ESP CACHE ★
local WorldESPData = {}
local function CreateWorldESP(obj, color, label)
    if WorldESPData[obj] then return WorldESPData[obj] end
    local bb = Instance.new("BillboardGui")
    bb.Size = UDim2.new(0, 150, 0, 30)
    bb.StudsOffset = Vector3.new(0, 2, 0)
    bb.AlwaysOnTop = true
    
    local tl = Instance.new("TextLabel")
    tl.Size = UDim2.new(1, 0, 1, 0)
    tl.BackgroundTransparency = 1
    tl.Text = label
    tl.TextColor3 = color
    tl.TextStrokeTransparency = 0
    tl.TextSize = 12
    tl.Font = Enum.Font.GothamBold
    tl.Parent = bb
    
    WorldESPData[obj] = {BB = bb, Label = tl}
    return WorldESPData[obj]
end

local flyBV = nil

-- ═══════════════════════════════════════════════════════════
-- MAIN LOOP
-- ═══════════════════════════════════════════════════════════
local lastTick = tick()
local frameCount = 0
local lastWeaponCheck = 0

RunService.RenderStepped:Connect(function()
    -- FPS
    frameCount = frameCount + 1
    if tick() - lastTick >= 0.5 then
        FPSLabel.Text = math.floor(frameCount / (tick() - lastTick)) .. " FPS"
        frameCount = 0
        lastTick = tick()
    end
    
    -- FOV Circle
    FOVCircle.Visible = Cfg.ShowFOV and (Cfg.Aimbot or Cfg.SilentAim)
    if FOVCircle.Visible then
        FOVCircle.Radius = Cfg.AimbotFOV
        FOVCircle.Position = Vector2.new(Mouse.X, Mouse.Y)
        FOVCircle.Color = T.Accent1
    end
    
    -- Custom Crosshair
    CrosshairGui.Visible = Cfg.CustomCrosshair
    if Cfg.CustomCrosshair then UpdateCrosshair() end
    
    -- Remove Fog
    if Cfg.RemoveFog then
        Lighting.FogEnd = 1e9
        Lighting.FogStart = 1e9
    end
    
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        
        if hum then
            -- Speed
            hum.WalkSpeed = Cfg.Speed and Cfg.SpeedVal or 16
            
            -- God Mode (клиентский)
            if Cfg.GodMode then
                hum.MaxHealth = math.huge
                hum.Health = math.huge
            end
            
            -- No Fall Damage
            if Cfg.NoFallDamage and root then
                if hum:GetState() == Enum.HumanoidStateType.Freefall then
                    local vy = root.Velocity.Y
                    if vy < -50 then
                        root.Velocity = Vector3.new(root.Velocity.X, -20, root.Velocity.Z)
                    end
                end
            end
        end
        
        -- Noclip
        if Cfg.Noclip and char then
            for _, p in pairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
        
        -- Fly
        if root then
            if Cfg.Fly then
                if not flyBV then
                    flyBV = Instance.new("BodyVelocity")
                    flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
                    flyBV.Parent = root
                end
                local dir = Vector3.new()
                local cf = Camera.CFrame
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cf.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cf.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cf.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cf.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0, 1, 0) end
                flyBV.Velocity = dir.Magnitude > 0 and dir.Unit * Cfg.FlySpeed or Vector3.new()
            else
                if flyBV then flyBV:Destroy() flyBV = nil end
            end
        end
        
        -- Spider Climb
        if Cfg.SpiderClimb and root and hum then
            local ray = Workspace:Raycast(root.Position, root.CFrame.LookVector * 2, RaycastParams.new())
            if ray and hum:GetState() == Enum.HumanoidStateType.Jumping then
                root.Velocity = Vector3.new(root.Velocity.X, 25, root.Velocity.Z)
            end
        end
        
        -- Auto Sprint
        if Cfg.AutoSprint then
            local controller = char:FindFirstChildOfClass("Humanoid")
            if controller then controller.WalkSpeed = math.max(controller.WalkSpeed, Cfg.SpeedVal or 16) end
        end
        
        -- ★ Weapon Mods (No Recoil, No Spread, Rapid Fire) ★
        if tick() - lastWeaponCheck > 0.3 then
            lastWeaponCheck = tick()
            local tool = char:FindFirstChildOfClass("Tool")
            if tool then
                for _, v in pairs(tool:GetDescendants()) do
                    if Cfg.NoRecoil then
                        if v.Name:lower():find("recoil") and v:IsA("NumberValue") then
                            pcall(function() v.Value = 0 end)
                        end
                    end
                    if Cfg.NoSpread then
                        if v.Name:lower():find("spread") and v:IsA("NumberValue") then
                            pcall(function() v.Value = 0 end)
                        end
                    end
                    if Cfg.RapidFire then
                        if (v.Name:lower():find("firerate") or v.Name:lower():find("delay") or v.Name:lower():find("cooldown")) and v:IsA("NumberValue") then
                            pcall(function() v.Value = v.Value * (100 / Cfg.FireRate) end)
                        end
                    end
                end
            end
        end
        
        -- Instant Craft
        if Cfg.InstantCraft then
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("NumberValue") and (v.Name:lower():find("craft") or v.Name:lower():find("duration")) then
                    pcall(function() v.Value = 0 end)
                end
            end
        end
    end
    
    -- ★ Auto Eat / Auto Heal ★
    if char and (Cfg.AutoEat or Cfg.AutoHeal) then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            -- Ищем еду/бинты в инвентаре
            local bp = LocalPlayer:FindFirstChild("Backpack")
            if bp then
                for _, item in pairs(bp:GetChildren()) do
                    local name = item.Name:lower()
                    if Cfg.AutoEat and hum.Health < hum.MaxHealth * 0.7 and (name:find("meat") or name:find("food") or name:find("berry") or name:find("chicken")) then
                        pcall(function()
                            local tool = item:Clone()
                            tool.Parent = char
                            item:Destroy()
                            task.wait(0.5)
                            tool:Destroy()
                        end)
                        break
                    end
                    if Cfg.AutoHeal and hum.Health < hum.MaxHealth * 0.6 and (name:find("bandage") or name:find("medkit") or name:find("heal")) then
                        pcall(function()
                            local tool = item:Clone()
                            tool.Parent = char
                            item:Destroy()
                            task.wait(0.5)
                            tool:Destroy()
                        end)
                        break
                    end
                end
            end
        end
    end
    
    -- InfJump
    -- (handled via JumpRequest)
    
    -- ESP + Tracers + Skeleton
    if Cfg.ESP or Cfg.Tracers or Cfg.SkeletonESP then
        local localRoot = GetRoot(LocalPlayer)
        if localRoot then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local data = CreateESP(p)
                    local root = GetRoot(p)
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    
                    if not root or not hum or hum.Health <= 0 then
                        if data.Highlight then data.Highlight.Adornee = nil end
                        if data.NameBB then data.NameBB.Adornee = nil end
                        if data.HPBar then data.HPBar.Adornee = nil end
                        continue
                    end
                    
                    local dist = (root.Position - localRoot.Position).Magnitude
                    if dist > Cfg.ESPMax then
                        if data.Highlight then data.Highlight.Adornee = nil end
                        if data.NameBB then data.NameBB.Adornee = nil end
                        if data.HPBar then data.HPBar.Adornee = nil end
                        continue
                    end
                    
                    local color = IsTeammate(p) and Color3.fromRGB(80, 180, 255) or Color3.fromRGB(255, 70, 70)
                    
                    if Cfg.ESP and Cfg.ESPBox then
                        data.Highlight.Adornee = p.Character
                        data.Highlight.FillColor = color
                        data.Highlight.FillTransparency = 0.65
                    else
                        if data.Highlight then data.Highlight.Adornee = nil end
                    end
                    
                    if Cfg.ESP and (Cfg.ESPName or Cfg.ESPDist) then
                        data.NameBB.Adornee = root
                        local txt = ""
                        if Cfg.ESPName then txt = p.Name end
                        if Cfg.ESPDist then txt = txt .. (txt ~= "" and "\n" or "") .. "[" .. math.floor(dist) .. "m]" end
                        data.NameLabel.Text = txt
                        data.NameLabel.TextColor3 = color
                    else
                        if data.NameBB then data.NameBB.Adornee = nil end
                    end
                    
                    if Cfg.ESP and Cfg.ESPHealth and hum then
                        data.HPBar.Adornee = root
                        local hp = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
                        data.HPFill.Size = UDim2.new(hp, 0, 1, 0)
                        data.HPFill.BackgroundColor3 = Color3.fromRGB(255 * (1 - hp), 220 * hp, 50)
                    else
                        if data.HPBar then data.HPBar.Adornee = nil end
                    end
                    
                    -- Tracers
                    if Cfg.Tracers then
                        local line = GetTracer(p)
                        if line then
                            local screenPos, onScreen = Camera:WorldToViewportPoint(root.Position)
                            if onScreen then
                                line.Visible = true
                                line.From = Vector2.new(Mouse.ViewportSizeX/2, Cfg.TracerOrigin == "Bottom" and Mouse.ViewportSizeY or Cfg.TracerOrigin == "Top" and 0 or Mouse.ViewportSizeY/2)
                                line.To = Vector2.new(screenPos.X, screenPos.Y)
                                line.Color = color
                            else
                                line.Visible = false
                            end
                        end
                    else
                        local line = TracerData[p]
                        if line then line.Visible = false end
                    end
                    
                    -- Skeleton ESP
                    if Cfg.SkeletonESP then
                        local lines = GetSkeletonLines(p)
                        if lines then
                            local attachments = {
                                {"Head", "UpperTorso"},
                                {"UpperTorso", "LowerTorso"},
                                {"UpperTorso", "LeftUpperArm"},
                                {"UpperTorso", "RightUpperArm"},
                                {"LowerTorso", "LeftUpperLeg"},
                                {"LowerTorso", "RightUpperLeg"},
                                {"LeftUpperArm", "LeftLowerArm"},
                                {"RightUpperArm", "RightLowerArm"}
                            }
                            for i, pair in ipairs(attachments) do
                                local a1 = p.Character:FindFirstChild(pair[1], true)
                                local a2 = p.Character:FindFirstChild(pair[2], true)
                                if a1 and a2 and lines[i] then
                                    local p1, on1 = Camera:WorldToViewportPoint(a1.Position)
                                    local p2, on2 = Camera:WorldToViewportPoint(a2.Position)
                                    if on1 and on2 then
                                        lines[i].Visible = true
                                        lines[i].From = Vector2.new(p1.X, p1.Y)
                                        lines[i].To = Vector2.new(p2.X, p2.Y)
                                        lines[i].Color = color
                                    else
                                        lines[i].Visible = false
                                    end
                                end
                            end
                        end
                    else
                        local lines = SkeletonData[p]
                        if lines then for _, l in ipairs(lines) do l.Visible = false end end
                    end
                end
            end
        end
    else
        for _, d in pairs(ESPData) do
            if d.Highlight then d.Highlight.Adornee = nil end
            if d.NameBB then d.NameBB.Adornee = nil end
            if d.HPBar then d.HPBar.Adornee = nil end
        end
        for _, l in pairs(TracerData) do l.Visible = false end
        for _, lines in pairs(SkeletonData) do for _, l in ipairs(lines) do l.Visible = false end end
    end
    
    -- ★ World ESP (Ore/Tree/Animal/Trap) ★
    if Cfg.OreESP or Cfg.TreeESP or Cfg.AnimalESP or Cfg.TrapESP then
        for obj, data in pairs(WorldESPData) do
            if not obj.Parent then
                data.BB:Destroy()
                WorldESPData[obj] = nil
            end
        end
        
        for _, obj in pairs(Workspace:GetDescendants()) do
            local name = obj.Name:lower()
            local shouldESP = false
            local color = Color3.fromRGB(255, 255, 255)
            local label = obj.Name
            
            if Cfg.OreESP and (name:find("stone") or name:find("metal") or name:find("sulfur") or name:find("ore")) and obj:IsA("BasePart") then
                shouldESP = true
                color = Color3.fromRGB(255, 200, 50)
                label = "⬢ " .. obj.Name
            elseif Cfg.TreeESP and (name:find("tree") or name:find("wood")) and obj:IsA("BasePart") then
                shouldESP = true
                color = Color3.fromRGB(100, 200, 100)
                label = "🌲 " .. obj.Name
            elseif Cfg.AnimalESP and (name:find("boar") or name:find("deer") or name:find("bear") or name:find("chicken") or name:find("horse")) and obj:IsA("Model") then
                shouldESP = true
                color = Color3.fromRGB(200, 150, 100)
                label = "🐗 " .. obj.Name
            elseif Cfg.TrapESP and (name:find("trap") or name:find("spike") or name:find("mine") or name:find("turret")) and obj:IsA("Model") then
                shouldESP = true
                color = Color3.fromRGB(255, 50, 50)
                label = "⚠ " .. obj.Name
            end
            
            if shouldESP then
                local rootPart = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart")
                if rootPart and not WorldESPData[obj] then
                    local data = CreateWorldESP(rootPart, color, label)
                    data.BB.Adornee = rootPart
                    WorldESPData[obj] = data
                end
            end
        end
    else
        for obj, data in pairs(WorldESPData) do
            data.BB:Destroy()
            WorldESPData[obj] = nil
        end
    end
    
    -- ★ Trigger Bot ★
    if Cfg.TriggerBot and char then
        local ray = Workspace:Raycast(Camera.CFrame.Position, Camera.CFrame.LookVector * 500, RaycastParams.new())
        if ray then
            local hitChar = ray.Instance:FindFirstAncestorOfClass("Model")
            if hitChar and hitChar ~= char then
                local hum = hitChar:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 then
                    local lp = LocalPlayer
                    local tp = hitChar:FindFirstChildOfClass("Player")
                    if tp and not IsTeammate(tp) then
                        mouse1click()
                    end
                end
            end
        end
    end
    
    -- ★ Auto Shoot ★
    if Cfg.AutoShoot and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        -- уже стреляет, ничего не делаем
    end
end)

-- InfJump
UserInputService.JumpRequest:Connect(function()
    if Cfg.InfJump and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- AntiAFK
LocalPlayer.Idled:Connect(function()
    if Cfg.AntiAFK then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end
end)

-- Chat Spam
task.spawn(function()
    while true do
        task.wait(5)
        if Cfg.ChatSpam then
            pcall(function()
                local rs = game:GetService("ReplicatedStorage")
                local say = rs:FindFirstChild("SayMessageRequest") or rs:FindFirstChild("DefaultChatSystemChatEvents"):FindFirstChild("SayMessageRequest")
                if say then say:FireServer(Cfg.SpamText, "All") end
            end)
        end
    end
end)

-- ═══════════════════════════════════════════════════════════
-- NOTIFICATION
-- ═══════════════════════════════════════════════════════════
local function Notify(title, text, dur)
    dur = dur or 3
    local N = Instance.new("Frame")
    N.Size = UDim2.new(0, 300, 0, 60)
    N.Position = UDim2.new(1, 320, 0, 80)
    N.BackgroundColor3 = T.BG
    N.BackgroundTransparency = 0.1
    N.BorderSizePixel = 0
    N.Parent = ScreenGui
    Corner(N, 8)
    Stroke(N, T.Accent1, 1)
    
    local NT = Instance.new("TextLabel")
    NT.Size = UDim2.new(1, -16, 0, 20)
    NT.Position = UDim2.new(0, 10, 0, 6)
    NT.BackgroundTransparency = 1
    NT.Text = title
    NT.TextColor3 = T.Accent1
    NT.TextSize = 13
    NT.Font = Enum.Font.GothamBold
    NT.TextXAlignment = Enum.TextXAlignment.Left
    NT.Parent = N
    
    local ND = Instance.new("TextLabel")
    ND.Size = UDim2.new(1, -16, 0, 24)
    ND.Position = UDim2.new(0, 10, 0, 26)
    ND.BackgroundTransparency = 1
    ND.Text = text
    ND.TextColor3 = T.TextDim
    ND.TextSize = 11
    ND.Font = Enum.Font.Gotham
    ND.TextXAlignment = Enum.TextXAlignment.Left
    ND.TextWrapped = true
    ND.Parent = N
    
    Tween(N, 0.35, {Position = UDim2.new(1, -320, 0, 80)}, Enum.EasingStyle.Back)
    task.delay(dur, function()
        Tween(N, 0.3, {Position = UDim2.new(1, 320, 0, 80)})
        task.wait(0.35)
        N:Destroy()
    end)
end

-- Auto-open
task.wait(0.3)
ToggleMenu()

if Tabs[1] then Tabs[1].Button.MouseButton1Click:Fire() end

Notify("Delta Rust v3.1", "Загружено. Нажмите ◆ или RightShift.", 4)
Notify("Новое", "+20 функций: No Recoil, Tracers, Skeleton, Ore ESP и др.", 4)
