local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local player = Players.LocalPlayer

-- ==========================================
-- DEVICE SELECTOR (PC / MOBILE)
-- ==========================================
local chosenScale = 1.0
local selectionCompleted = false

local SelectorGui = Instance.new("ScreenGui")
SelectorGui.Name = "ScaleSelectorGui"
SelectorGui.Parent = CoreGui
SelectorGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local SelectorFrame = Instance.new("Frame")
SelectorFrame.Name = "SelectorFrame"
SelectorFrame.Parent = SelectorGui
SelectorFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
SelectorFrame.Position = UDim2.new(0.5, -160, 0.5, -90)
SelectorFrame.Size = UDim2.new(0, 320, 0, 180)
Instance.new("UICorner", SelectorFrame).CornerRadius = UDim.new(0, 10)

local SelectorTitle = Instance.new("TextLabel")
SelectorTitle.Parent = SelectorFrame
SelectorTitle.BackgroundTransparency = 1
SelectorTitle.Position = UDim2.new(0, 0, 0, 15)
SelectorTitle.Size = UDim2.new(1, 0, 0, 30)
SelectorTitle.Font = Enum.Font.GothamBold
SelectorTitle.Text = "⚡ SELECT DISPLAY DEVICE"
SelectorTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
SelectorTitle.TextSize = 14

local SelectorSub = Instance.new("TextLabel")
SelectorSub.Parent = SelectorFrame
SelectorSub.BackgroundTransparency = 1
SelectorSub.Position = UDim2.new(0, 0, 0, 45)
SelectorSub.Size = UDim2.new(1, 0, 0, 20)
SelectorSub.Font = Enum.Font.Gotham
SelectorSub.Text = "Select to avoid screen overflow:"
SelectorSub.TextColor3 = Color3.fromRGB(200, 200, 200)
SelectorSub.TextSize = 11

local PCBtn = Instance.new("TextButton")
PCBtn.Parent = SelectorFrame
PCBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
PCBtn.Position = UDim2.new(0, 20, 0, 85)
PCBtn.Size = UDim2.new(0, 130, 0, 65)
PCBtn.Font = Enum.Font.GothamBold
PCBtn.Text = "🖥️ PC\n(Scale 1.0)"
PCBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
PCBtn.TextSize = 13
Instance.new("UICorner", PCBtn).CornerRadius = UDim.new(0, 8)

local MobileBtn = Instance.new("TextButton")
MobileBtn.Parent = SelectorFrame
MobileBtn.BackgroundColor3 = Color3.fromRGB(50, 130, 250)
MobileBtn.Position = UDim2.new(1, -150, 0, 85)
MobileBtn.Size = UDim2.new(0, 130, 0, 65)
MobileBtn.Font = Enum.Font.GothamBold
MobileBtn.Text = "📱 Mobile\n(Scale 0.5)"
MobileBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MobileBtn.TextSize = 13
Instance.new("UICorner", MobileBtn).CornerRadius = UDim.new(0, 8)

PCBtn.MouseButton1Click:Connect(function()
    chosenScale = 1.0
    selectionCompleted = true
    SelectorGui:Destroy()
end)

MobileBtn.MouseButton1Click:Connect(function()
    chosenScale = 0.5
    selectionCompleted = true
    SelectorGui:Destroy()
end)

repeat task.wait() until selectionCompleted

-- ==========================================
-- MAIN GUI (TARGET GUI)
-- ==========================================

if CoreGui:FindFirstChild("TargetGui") then
    CoreGui.TargetGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TargetGui"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.Size = UDim2.new(0, 450, 0, 560)
MainFrame.Active = true
MainFrame.Draggable = true

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

local uiScale = Instance.new("UIScale")
uiScale.Scale = chosenScale
uiScale.Parent = MainFrame

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
TopBar.Size = UDim2.new(1, 0, 0, 40)

local TopBarCorner = Instance.new("UICorner")
TopBarCorner.CornerRadius = UDim.new(0, 8)
TopBarCorner.Parent = TopBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = TopBar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.Size = UDim2.new(0, 300, 1, 0)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "⚡ TARGET GUI"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

local ToggleUIsBtn = Instance.new("TextButton")
ToggleUIsBtn.Name = "ToggleUIsBtn"
ToggleUIsBtn.Parent = ScreenGui
ToggleUIsBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ToggleUIsBtn.Position = UDim2.new(0, 20, 0, 20)
ToggleUIsBtn.Size = UDim2.new(0, 45, 0, 45)
ToggleUIsBtn.Font = Enum.Font.GothamBold
ToggleUIsBtn.Text = "T"
ToggleUIsBtn.TextColor3 = Color3.fromRGB(0, 200, 0)
ToggleUIsBtn.TextSize = 22
ToggleUIsBtn.Active = true
ToggleUIsBtn.Draggable = true

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleUIsBtn

ToggleUIsBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.LeftControl then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

local LockBtn = Instance.new("TextButton")
LockBtn.Parent = TopBar
LockBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
LockBtn.Position = UDim2.new(1, -32, 0.5, -12)
LockBtn.Size = UDim2.new(0, 28, 0, 24)
LockBtn.Font = Enum.Font.GothamBold
LockBtn.Text = "🔓"
LockBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LockBtn.TextSize = 12

local LockCorner = Instance.new("UICorner")
LockCorner.CornerRadius = UDim.new(0, 4)
LockCorner.Parent = LockBtn

local isUIsLocked = false

LockBtn.MouseButton1Click:Connect(function()
    isUIsLocked = not isUIsLocked
    if isUIsLocked then
        LockBtn.Text = "🔒"
        LockBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        MainFrame.Draggable = false
        ToggleUIsBtn.Draggable = false
    else
        LockBtn.Text = "🔓"
        LockBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        MainFrame.Draggable = true
        ToggleUIsBtn.Draggable = true
    end
end)

local TabButtonHolder = Instance.new("Frame")
TabButtonHolder.Parent = MainFrame
TabButtonHolder.BackgroundTransparency = 1
TabButtonHolder.Position = UDim2.new(0, 10, 0, 50)
TabButtonHolder.Size = UDim2.new(1, -20, 0, 30)

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = TabButtonHolder
UIListLayout.FillDirection = Enum.FillDirection.Horizontal
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 10)

local function CreateTabButton(name, order)
    local btn = Instance.new("TextButton")
    btn.Name = name .. "Btn"
    btn.Parent = TabButtonHolder
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    btn.Size = UDim2.new(0, 130, 1, 0)
    btn.Font = Enum.Font.GothamSemibold
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextSize = 13
    btn.LayoutOrder = order

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    return btn
end

local TargetTabBtn = CreateTabButton("Target", 1)
local AutoTabBtn = CreateTabButton("Automatic", 2)
local MoreTabBtn = CreateTabButton("More", 3)

local ContentContainer = Instance.new("Frame")
ContentContainer.Parent = MainFrame
ContentContainer.BackgroundTransparency = 1
ContentContainer.Position = UDim2.new(0, 10, 0, 90)
ContentContainer.Size = UDim2.new(1, -20, 1, -100)

local TargetContent = Instance.new("ScrollingFrame")
TargetContent.Parent = ContentContainer
TargetContent.Active = true
TargetContent.BackgroundTransparency = 1
TargetContent.Size = UDim2.new(1, 0, 1, 0)
TargetContent.CanvasSize = UDim2.new(0, 0, 0, 1100)
TargetContent.ScrollBarThickness = 4
TargetContent.Visible = true

local AutoContent = Instance.new("ScrollingFrame")
AutoContent.Parent = ContentContainer
AutoContent.Active = true
AutoContent.BackgroundTransparency = 1
AutoContent.Size = UDim2.new(1, 0, 1, 0)
AutoContent.CanvasSize = UDim2.new(0, 0, 0, 800)
AutoContent.ScrollBarThickness = 4
AutoContent.Visible = false

local MoreContent = Instance.new("ScrollingFrame")
MoreContent.Parent = ContentContainer
MoreContent.Active = true
MoreContent.BackgroundTransparency = 1
MoreContent.Size = UDim2.new(1, 0, 1, 0)
MoreContent.CanvasSize = UDim2.new(0, 0, 0, 480)
MoreContent.ScrollBarThickness = 4
MoreContent.Visible = false

TargetTabBtn.MouseButton1Click:Connect(function()
    TargetContent.Visible = true
    AutoContent.Visible = false
    MoreContent.Visible = false
    TargetTabBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
    TargetTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    AutoTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    AutoTabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    MoreTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    MoreTabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
end)

AutoTabBtn.MouseButton1Click:Connect(function()
    TargetContent.Visible = false
    AutoContent.Visible = true
    MoreContent.Visible = false
    AutoTabBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
    AutoTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TargetTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    TargetTabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    MoreTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    MoreTabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
end)

MoreTabBtn.MouseButton1Click:Connect(function()
    TargetContent.Visible = false
    AutoContent.Visible = false
    MoreContent.Visible = true
    MoreTabBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
    MoreTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TargetTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    TargetTabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    AutoTabBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    AutoTabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
end)

TargetTabBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 90)
TargetTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

local selectedTargetPlayer = nil
local selectedTargetMode = "Above"
local isTargetingActive = false
local tweenToTargetEnabled = false
local tweenSpeed = 150
local orbitAngle = 0
local orbitSpeed = 5
local cachedTargetCFrame = nil

local targetDistance = 6
local targetHeight = 6

local tweenMethod = "Normal"
local avoidHeight = 200
local avoidStep = 1 
local targetFarmEnabled = false

local lastAutoAvoidTime = tick()

local safeEnabled = false
local safeTriggerHP = 25
local safeResumeHP = 100
local safeHeight = 1000
local isSafeActive = false
local cachedSafePos = nil

local function RestoreCharacterState()
    local char = player.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = true end
        end
    end
end

player.CharacterAdded:Connect(function()
    avoidStep = 1
    cachedTargetCFrame = nil
    isSafeActive = false
    cachedSafePos = nil
    lastAutoAvoidTime = tick()
end)

local function CreateLabel(parent, text, yPos)
    local lbl = Instance.new("TextLabel")
    lbl.Parent = parent
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 0, 0, yPos)
    lbl.Size = UDim2.new(1, 0, 0, 20)
    lbl.Font = Enum.Font.GothamSemibold
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    return lbl
end

local function CreateTextBox(parent, text, defaultVal, yPos, callback)
    local lbl = CreateLabel(parent, text, yPos)
    local box = Instance.new("TextBox")
    box.Parent = parent
    box.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    box.Position = UDim2.new(0, 0, 0, yPos + 22)
    box.Size = UDim2.new(1, 0, 0, 30)
    box.Font = Enum.Font.Gotham
    box.Text = tostring(defaultVal)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.TextSize = 12
    box.ClearTextOnFocus = false
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)

    box.FocusLost:Connect(function()
        local num = tonumber(box.Text)
        if num then
            callback(num)
        else
            box.Text = tostring(defaultVal)
        end
    end)
    return lbl, box
end

-- ================= TAB TARGET =================
CreateLabel(TargetContent, "🎯 Select Target (Click to cycle next):", 10)
local TargetPlayerBtn = Instance.new("TextButton")
TargetPlayerBtn.Parent = TargetContent
TargetPlayerBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
TargetPlayerBtn.Position = UDim2.new(0, 0, 0, 35)
TargetPlayerBtn.Size = UDim2.new(1, 0, 0, 30)
TargetPlayerBtn.Font = Enum.Font.Gotham
TargetPlayerBtn.Text = "No Target Selected (Click to select)"
TargetPlayerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TargetPlayerBtn.TextSize = 12
Instance.new("UICorner", TargetPlayerBtn).CornerRadius = UDim.new(0, 6)

TargetPlayerBtn.MouseButton1Click:Connect(function()
    local players = Players:GetPlayers()
    for i, p in ipairs(players) do
        if p == selectedTargetPlayer then
            local nextP = players[i + 1]
            if nextP and nextP ~= player then
                selectedTargetPlayer = nextP
                TargetPlayerBtn.Text = "Selected: " .. nextP.Name
                avoidStep = 1
                cachedTargetCFrame = nil
                isSafeActive = false
                cachedSafePos = nil
                return
            end
        end
    end
    for _, p in ipairs(players) do
        if p ~= player then
            selectedTargetPlayer = p
            TargetPlayerBtn.Text = "Selected: " .. p.Name
            avoidStep = 1
            cachedTargetCFrame = nil
            isSafeActive = false
            cachedSafePos = nil
            return
        end
    end
end)

local RefreshPlayerBtn = Instance.new("TextButton")
RefreshPlayerBtn.Parent = TargetContent
RefreshPlayerBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
RefreshPlayerBtn.Position = UDim2.new(0, 0, 0, 70)
RefreshPlayerBtn.Size = UDim2.new(1, 0, 0, 30)
RefreshPlayerBtn.Font = Enum.Font.GothamSemibold
RefreshPlayerBtn.Text = "🔄 Refresh Player List"
RefreshPlayerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RefreshPlayerBtn.TextSize = 12
Instance.new("UICorner", RefreshPlayerBtn).CornerRadius = UDim.new(0, 6)

RefreshPlayerBtn.MouseButton1Click:Connect(function()
    if selectedTargetPlayer and not selectedTargetPlayer.Parent then
        selectedTargetPlayer = nil
        TargetPlayerBtn.Text = "No Target Selected (Click to select)"
        avoidStep = 1
        cachedTargetCFrame = nil
        isSafeActive = false
        cachedSafePos = nil
    else
        local players = Players:GetPlayers()
        local found = false
        if selectedTargetPlayer then
            for _, p in ipairs(players) do
                if p == selectedTargetPlayer then
                    found = true
                    break
                end
            end
        end
        if found then
            TargetPlayerBtn.Text = "Selected: " .. selectedTargetPlayer.Name
        else
            selectedTargetPlayer = nil
            TargetPlayerBtn.Text = "No Target Selected (Click to select)"
        end
    end
end)

local TargetToggleBtn = Instance.new("TextButton")
TargetToggleBtn.Parent = TargetContent
TargetToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
TargetToggleBtn.Position = UDim2.new(0, 0, 0, 110)
TargetToggleBtn.Size = UDim2.new(1, 0, 0, 35)
TargetToggleBtn.Font = Enum.Font.GothamBold
TargetToggleBtn.Text = "Toggle Target: OFF"
TargetToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TargetToggleBtn.TextSize = 13
Instance.new("UICorner", TargetToggleBtn).CornerRadius = UDim.new(0, 6)

TargetToggleBtn.MouseButton1Click:Connect(function()
    isTargetingActive = not isTargetingActive
    if isTargetingActive then
        TargetToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        TargetToggleBtn.Text = "Toggle Target: ON"
    else
        TargetToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        TargetToggleBtn.Text = "Toggle Target: OFF"
        RestoreCharacterState()
    end
    avoidStep = 1
    cachedTargetCFrame = nil
    isSafeActive = false
    cachedSafePos = nil
    lastAutoAvoidTime = tick()
end)

CreateLabel(TargetContent, "📐 Tracking Mode (Above / Behind / Under / Orbit / 4Sides):", 155)
local modes = {"Above", "Behind", "Under", "Orbit", "4Sides"}
local currentModeIdx = 1
local ModeBtn = Instance.new("TextButton")
ModeBtn.Parent = TargetContent
ModeBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
ModeBtn.Position = UDim2.new(0, 0, 0, 180)
ModeBtn.Size = UDim2.new(1, 0, 0, 30)
ModeBtn.Font = Enum.Font.Gotham
ModeBtn.Text = "Mode: Above"
ModeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ModeBtn.TextSize = 12
Instance.new("UICorner", ModeBtn).CornerRadius = UDim.new(0, 6)

local OrbitSpeedContainer = Instance.new("Frame")
OrbitSpeedContainer.Parent = TargetContent
OrbitSpeedContainer.BackgroundTransparency = 1
OrbitSpeedContainer.Position = UDim2.new(0, 0, 0, 220)
OrbitSpeedContainer.Size = UDim2.new(1, 0, 0, 55)
OrbitSpeedContainer.Visible = false

CreateTextBox(OrbitSpeedContainer, "💫 Orbit Speed:", orbitSpeed, 0, function(val)
    orbitSpeed = val
end)

local DistanceLabel, DistanceBox = CreateTextBox(TargetContent, "📏 Target Lock Distance:", targetDistance, 220, function(val)
    targetDistance = val
end)

local HeightLabel, HeightBox = CreateTextBox(TargetContent, "📈 Target Lock Height:", targetHeight, 290, function(val)
    targetHeight = val
end)

local Divider1 = Instance.new("Frame")
Divider1.Parent = TargetContent
Divider1.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
Divider1.Position = UDim2.new(0, 0, 0, 360)
Divider1.Size = UDim2.new(1, 0, 0, 2)

local SectionTitle1 = Instance.new("TextLabel")
SectionTitle1.Parent = TargetContent
SectionTitle1.BackgroundTransparency = 1
SectionTitle1.Position = UDim2.new(0, 0, 0, 370)
SectionTitle1.Size = UDim2.new(1, 0, 0, 20)
SectionTitle1.Font = Enum.Font.GothamBold
SectionTitle1.Text = "⚙️ TWEEN SETTINGS (SMOOTH)"
SectionTitle1.TextColor3 = Color3.fromRGB(150, 200, 255)
SectionTitle1.TextSize = 12
SectionTitle1.TextXAlignment = Enum.TextXAlignment.Left

local TweenToggleBtn = Instance.new("TextButton")
TweenToggleBtn.Parent = TargetContent
TweenToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
TweenToggleBtn.Position = UDim2.new(0, 0, 0, 395)
TweenToggleBtn.Size = UDim2.new(1, 0, 0, 35)
TweenToggleBtn.Font = Enum.Font.GothamBold
TweenToggleBtn.Text = "Target Tween (Smooth): OFF"
TweenToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TweenToggleBtn.TextSize = 13
Instance.new("UICorner", TweenToggleBtn).CornerRadius = UDim.new(0, 6)

TweenToggleBtn.MouseButton1Click:Connect(function()
    tweenToTargetEnabled = not tweenToTargetEnabled
    if tweenToTargetEnabled then
        TweenToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        TweenToggleBtn.Text = "Target Tween (Smooth): ON"
    else
        TweenToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        TweenToggleBtn.Text = "Target Tween (Smooth): OFF"
        RestoreCharacterState()
    end
    avoidStep = 1
    lastAutoAvoidTime = tick()
end)

local TweenMethodBtn = Instance.new("TextButton")
TweenMethodBtn.Parent = TargetContent
TweenMethodBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
TweenMethodBtn.Position = UDim2.new(0, 0, 0, 440)
TweenMethodBtn.Size = UDim2.new(1, 0, 0, 30)
TweenMethodBtn.Font = Enum.Font.Gotham
TweenMethodBtn.Text = "Tween Style: Normal"
TweenMethodBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TweenMethodBtn.TextSize = 12
Instance.new("UICorner", TweenMethodBtn).CornerRadius = UDim.new(0, 6)

local AvoidHeightContainer = Instance.new("Frame")
AvoidHeightContainer.Parent = TargetContent
AvoidHeightContainer.BackgroundTransparency = 1
AvoidHeightContainer.Position = UDim2.new(0, 0, 0, 475)
AvoidHeightContainer.Size = UDim2.new(1, 0, 0, 55)
AvoidHeightContainer.Visible = false

CreateTextBox(AvoidHeightContainer, "🛫 Flight Height (Avoid Building):", avoidHeight, 0, function(val)
    avoidHeight = val
end)

local SpeedLabel = CreateLabel(TargetContent, "⚡ Tween Speed (Studs/Sec):", 475)
local SpeedBox = Instance.new("TextBox")
SpeedBox.Parent = TargetContent
SpeedBox.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
SpeedBox.Position = UDim2.new(0, 0, 0, 497)
SpeedBox.Size = UDim2.new(1, 0, 0, 30)
SpeedBox.Font = Enum.Font.Gotham
SpeedBox.Text = tostring(tweenSpeed)
SpeedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBox.TextSize = 12
SpeedBox.ClearTextOnFocus = false
Instance.new("UICorner", SpeedBox).CornerRadius = UDim.new(0, 6)

SpeedBox.FocusLost:Connect(function()
    local num = tonumber(SpeedBox.Text)
    if num then
        tweenSpeed = num
    else
        SpeedBox.Text = tostring(tweenSpeed)
    end
end)

local Divider2 = Instance.new("Frame")
Divider2.Parent = TargetContent
Divider2.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
Divider2.Position = UDim2.new(0, 0, 0, 540)
Divider2.Size = UDim2.new(1, 0, 0, 2)

local SectionTitle2 = Instance.new("TextLabel")
SectionTitle2.Parent = TargetContent
SectionTitle2.BackgroundTransparency = 1
SectionTitle2.Position = UDim2.new(0, 0, 0, 550)
SectionTitle2.Size = UDim2.new(1, 0, 0, 20)
SectionTitle2.Font = Enum.Font.GothamBold
SectionTitle2.Text = "🌾 TARGET FARM FEATURE"
SectionTitle2.TextColor3 = Color3.fromRGB(255, 200, 100)
SectionTitle2.TextSize = 12
SectionTitle2.TextXAlignment = Enum.TextXAlignment.Left

local TargetFarmToggleBtn = Instance.new("TextButton")
TargetFarmToggleBtn.Parent = TargetContent
TargetFarmToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
TargetFarmToggleBtn.Position = UDim2.new(0, 0, 0, 575)
TargetFarmToggleBtn.Size = UDim2.new(1, 0, 0, 35)
TargetFarmToggleBtn.Font = Enum.Font.GothamBold
TargetFarmToggleBtn.Text = "Target Farm (Auto Nearest on Death/Leave): OFF"
TargetFarmToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TargetFarmToggleBtn.TextSize = 12
Instance.new("UICorner", TargetFarmToggleBtn).CornerRadius = UDim.new(0, 6)

local DividerSafe = Instance.new("Frame")
DividerSafe.Parent = TargetContent
DividerSafe.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
DividerSafe.Position = UDim2.new(0, 0, 0, 625)
DividerSafe.Size = UDim2.new(1, 0, 0, 2)

local SectionTitleSafe = Instance.new("TextLabel")
SectionTitleSafe.Parent = TargetContent
SectionTitleSafe.BackgroundTransparency = 1
SectionTitleSafe.Position = UDim2.new(0, 0, 0, 635)
SectionTitleSafe.Size = UDim2.new(1, 0, 0, 20)
SectionTitleSafe.Font = Enum.Font.GothamBold
SectionTitleSafe.Text = "🛡️ SAFE FEATURE (LOW HP ESCAPE)"
SectionTitleSafe.TextColor3 = Color3.fromRGB(100, 255, 150)
SectionTitleSafe.TextSize = 12
SectionTitleSafe.TextXAlignment = Enum.TextXAlignment.Left

local SafeToggleBtn = Instance.new("TextButton")
SafeToggleBtn.Parent = TargetContent
SafeToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
SafeToggleBtn.Position = UDim2.new(0, 0, 0, 660)
SafeToggleBtn.Size = UDim2.new(1, 0, 0, 35)
SafeToggleBtn.Font = Enum.Font.GothamBold
SafeToggleBtn.Text = "Safe Feature (Low HP Escape): OFF"
SafeToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SafeToggleBtn.TextSize = 12
Instance.new("UICorner", SafeToggleBtn).CornerRadius = UDim.new(0, 6)

SafeToggleBtn.MouseButton1Click:Connect(function()
    safeEnabled = not safeEnabled
    if safeEnabled then
        SafeToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        SafeToggleBtn.Text = "Safe Feature (Low HP Escape): ON"
    else
        SafeToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        SafeToggleBtn.Text = "Safe Feature (Low HP Escape): OFF"
        isSafeActive = false
        cachedSafePos = nil
    end
end)

local SafeTriggerLabel, SafeTriggerBox = CreateTextBox(TargetContent, "⚠️ Safe Trigger HP:", safeTriggerHP, 705, function(val)
    safeTriggerHP = val
end)

local SafeResumeLabel, SafeResumeBox = CreateTextBox(TargetContent, "✅ Safe Resume HP:", safeResumeHP, 775, function(val)
    safeResumeHP = val
end)

local SafeHeightLabel, SafeHeightBox = CreateTextBox(TargetContent, "🚀 Safe Flight Height (Studs):", safeHeight, 845, function(val)
    safeHeight = val
end)

local function RefreshUIPositions()
    local isOrbit = (selectedTargetMode == "Orbit")
    local orbitOffset = isOrbit and 65 or 0

    OrbitSpeedContainer.Visible = isOrbit
    if isOrbit then
        OrbitSpeedContainer.Position = UDim2.new(0, 0, 0, 220)
    end

    DistanceLabel.Position = UDim2.new(0, 0, 0, 220 + orbitOffset)
    DistanceBox.Position = UDim2.new(0, 0, 0, 242 + orbitOffset)

    HeightLabel.Position = UDim2.new(0, 0, 0, 290 + orbitOffset)
    HeightBox.Position = UDim2.new(0, 0, 0, 312 + orbitOffset)

    Divider1.Position = UDim2.new(0, 0, 0, 360 + orbitOffset)
    SectionTitle1.Position = UDim2.new(0, 0, 0, 370 + orbitOffset)
    TweenToggleBtn.Position = UDim2.new(0, 0, 0, 395 + orbitOffset)
    TweenMethodBtn.Position = UDim2.new(0, 0, 0, 440 + orbitOffset)

    local avoidBaseY = 475 + orbitOffset
    local avoidOffset = (tweenMethod == "AvoidBuilding") and 65 or 0
    AvoidHeightContainer.Visible = (tweenMethod == "AvoidBuilding")
    if AvoidHeightContainer.Visible then
        AvoidHeightContainer.Position = UDim2.new(0, 0, 0, avoidBaseY)
    end

    SpeedLabel.Position = UDim2.new(0, 0, 0, avoidBaseY + avoidOffset)
    SpeedBox.Position = UDim2.new(0, 0, 0, avoidBaseY + avoidOffset + 22)

    local farmBaseY = avoidBaseY + avoidOffset + 65
    Divider2.Position = UDim2.new(0, 0, 0, farmBaseY)
    SectionTitle2.Position = UDim2.new(0, 0, 0, farmBaseY + 10)
    TargetFarmToggleBtn.Position = UDim2.new(0, 0, 0, farmBaseY + 35)

    local safeBaseY = farmBaseY + 85
    DividerSafe.Position = UDim2.new(0, 0, 0, safeBaseY)
    SectionTitleSafe.Position = UDim2.new(0, 0, 0, safeBaseY + 10)
    SafeToggleBtn.Position = UDim2.new(0, 0, 0, safeBaseY + 35)

    SafeTriggerLabel.Position = UDim2.new(0, 0, 0, safeBaseY + 80)
    SafeTriggerBox.Position = UDim2.new(0, 0, 0, safeBaseY + 102)

    SafeResumeLabel.Position = UDim2.new(0, 0, 0, safeBaseY + 142)
    SafeResumeBox.Position = UDim2.new(0, 0, 0, safeBaseY + 164)

    SafeHeightLabel.Position = UDim2.new(0, 0, 0, safeBaseY + 204)
    SafeHeightBox.Position = UDim2.new(0, 0, 0, safeBaseY + 226)

    TargetContent.CanvasSize = UDim2.new(0, 0, 0, safeBaseY + 280)
end

ModeBtn.MouseButton1Click:Connect(function()
    currentModeIdx = currentModeIdx % #modes + 1
    selectedTargetMode = modes[currentModeIdx]
    ModeBtn.Text = "Mode: " .. selectedTargetMode
    RefreshUIPositions()
end)

TweenMethodBtn.MouseButton1Click:Connect(function()
    if tweenMethod == "Normal" then
        tweenMethod = "AvoidBuilding"
        TweenMethodBtn.Text = "Tween Style: Avoid Building"
        lastAutoAvoidTime = tick()
    else
        tweenMethod = "Normal"
        TweenMethodBtn.Text = "Tween Style: Normal"
    end
    avoidStep = 1
    RefreshUIPositions()
end)

TargetFarmToggleBtn.MouseButton1Click:Connect(function()
    targetFarmEnabled = not targetFarmEnabled
    if targetFarmEnabled then
        TargetFarmToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        TargetFarmToggleBtn.Text = "Target Farm (Auto Nearest on Death/Leave): ON"
    else
        TargetFarmToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        TargetFarmToggleBtn.Text = "Target Farm (Auto Nearest on Death/Leave): OFF"
    end
end)

local function GetNearestPlayer()
    local myChar = player.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return nil end

    local nearestP = nil
    local shortestDist = math.huge

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            if hum and root and hum.Health > 0 then
                local dist = (myRoot.Position - root.Position).Magnitude
                if dist < shortestDist then
                    shortestDist = dist
                    nearestP = p
                end
            end
        end
    end
    return nearestP
end

task.spawn(function()
    while task.wait(0.5) do
        if isTargetingActive and targetFarmEnabled then
            local needNewTarget = false

            if not selectedTargetPlayer or not selectedTargetPlayer.Parent then
                needNewTarget = true
            else
                local targetChar = selectedTargetPlayer.Character
                local targetHum = targetChar and targetChar:FindFirstChildOfClass("Humanoid")
                if not targetHum or targetHum.Health <= 0 then
                    needNewTarget = true
                end
            end

            if needNewTarget then
                local newP = GetNearestPlayer()
                if newP then
                    selectedTargetPlayer = newP
                    TargetPlayerBtn.Text = "Selected: " .. newP.Name
                    avoidStep = 1
                    cachedTargetCFrame = nil
                    isSafeActive = false
                    cachedSafePos = nil
                    lastAutoAvoidTime = tick()
                end
            end
        end
    end
end)

RunService.Heartbeat:Connect(function(dt)
    if not isTargetingActive then return end
    if not selectedTargetPlayer or not selectedTargetPlayer.Parent then return end

    local targetChar = selectedTargetPlayer.Character
    local targetRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
    local myChar = player.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")

    if targetRoot and myRoot then

        for _, v in pairs(myChar:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end

        if safeEnabled and myHum then
            local currentHp = myHum.Health
            if not isSafeActive and currentHp <= safeTriggerHP and currentHp > 0 then
                isSafeActive = true
                cachedSafePos = Vector3.new(myRoot.Position.X, targetRoot.Position.Y + safeHeight, myRoot.Position.Z)
            elseif isSafeActive and currentHp >= safeResumeHP then
                isSafeActive = false
                cachedSafePos = nil
            end
        else
            isSafeActive = false
            cachedSafePos = nil
        end

        local desiredPos = Vector3.new()
        local lookAtPos = targetRoot.Position

        if isSafeActive and cachedSafePos then
            desiredPos = cachedSafePos
            lookAtPos = cachedSafePos + Vector3.new(0, 0, -5)
        else
            local rawTargetCF = targetRoot.CFrame
            if not cachedTargetCFrame then
                cachedTargetCFrame = rawTargetCF
            else
                cachedTargetCFrame = cachedTargetCFrame:Lerp(rawTargetCF, math.clamp(dt * 30, 0, 1))
            end

            desiredPos = cachedTargetCFrame.Position

            if selectedTargetMode == "Above" then
                desiredPos = cachedTargetCFrame.Position + Vector3.new(0, targetHeight, 0)
            elseif selectedTargetMode == "Behind" then
                desiredPos = cachedTargetCFrame:PointToWorldSpace(Vector3.new(0, targetHeight, targetDistance))
            elseif selectedTargetMode == "Under" then
                desiredPos = cachedTargetCFrame.Position + Vector3.new(0, -targetHeight, 0)
            elseif selectedTargetMode == "Orbit" then
                orbitAngle = orbitAngle + (dt * orbitSpeed)
                local x = math.cos(orbitAngle) * targetDistance
                local z = math.sin(orbitAngle) * targetDistance
                desiredPos = cachedTargetCFrame.Position + Vector3.new(x, targetHeight, z)
            elseif selectedTargetMode == "4Sides" then
                local sideIndex = math.floor(tick() * 2) % 4 -- Chuyển hướng giữa 4 bên liên tục mỗi 0.5s
                local sideOffsets = {
                    Vector3.new(0, targetHeight, targetDistance),   -- Sau
                    Vector3.new(0, targetHeight, -targetDistance),  -- Trước
                    Vector3.new(-targetDistance, targetHeight, 0),  -- Trái
                    Vector3.new(targetDistance, targetHeight, 0)    -- Phải
                }
                desiredPos = cachedTargetCFrame:PointToWorldSpace(sideOffsets[sideIndex + 1])
            end
            lookAtPos = cachedTargetCFrame.Position
        end

        if tweenMethod == "AvoidBuilding" and (tick() - lastAutoAvoidTime >= 100) then
            avoidStep = 1
            lastAutoAvoidTime = tick()
        end

        myRoot.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        myRoot.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

        if tweenToTargetEnabled then
            local currentPos = myRoot.Position
            local step = tweenSpeed * dt 

            if isSafeActive or tweenMethod == "Normal" then
                local moveDir = (desiredPos - currentPos)
                local nextPos = currentPos + moveDir.Unit * math.min(step, moveDir.Magnitude)
                if moveDir.Magnitude <= 1 then
                    nextPos = desiredPos
                end
                myRoot.CFrame = CFrame.new(nextPos, lookAtPos)
            elseif tweenMethod == "AvoidBuilding" then
                if avoidStep == 1 then
                    local highPos = Vector3.new(currentPos.X, lookAtPos.Y + avoidHeight, currentPos.Z)
                    local moveDir = (highPos - currentPos)
                    local nextPos = currentPos + moveDir.Unit * math.min(step, moveDir.Magnitude)
                    if moveDir.Magnitude <= 5 then avoidStep = 2 end
                    myRoot.CFrame = CFrame.new(nextPos, lookAtPos)
                elseif avoidStep == 2 then
                    local overPos = Vector3.new(desiredPos.X, lookAtPos.Y + avoidHeight, desiredPos.Z)
                    local moveDir = (overPos - currentPos)
                    local nextPos = currentPos + moveDir.Unit * math.min(step, moveDir.Magnitude)
                    if moveDir.Magnitude <= 5 then avoidStep = 3 end
                    myRoot.CFrame = CFrame.new(nextPos, lookAtPos)
                elseif avoidStep == 3 then
                    local moveDir = (desiredPos - currentPos)
                    local nextPos = currentPos + moveDir.Unit * math.min(step, moveDir.Magnitude)
                    if moveDir.Magnitude <= 1 then nextPos = desiredPos end
                    myRoot.CFrame = CFrame.new(nextPos, lookAtPos)
                end
            end
        else
            myRoot.CFrame = CFrame.new(desiredPos, lookAtPos)
        end
    end
end)

-- ================= TAB AUTOMATIC =================
CreateLabel(AutoContent, "🎒 Select Tool to Auto Equip:", 10)

local autoEquipEnabled = false
local autoEquipSpamEnabled = false
local selectedToolName = ""
local cachedTargetTool = nil

local function getInventoryTools()
    local toolNames = {}
    local seen = {}
    local backpack = player:FindFirstChild("Backpack")
    local char = player.Character
    
    local function scan(container)
        if not container then return end
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") then
                if not seen[item.Name] then
                    seen[item.Name] = true
                    table.insert(toolNames, item.Name)
                end
            end
        end
    end
    
    scan(backpack)
    scan(char)
    
    if #toolNames == 0 then
        table.insert(toolNames, "Empty (Click Refresh)")
    end
    return toolNames
end

local ToolDropdownBtn = Instance.new("TextButton")
ToolDropdownBtn.Parent = AutoContent
ToolDropdownBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
ToolDropdownBtn.Position = UDim2.new(0, 0, 0, 35)
ToolDropdownBtn.Size = UDim2.new(1, 0, 0, 30)
ToolDropdownBtn.Font = Enum.Font.Gotham
ToolDropdownBtn.Text = "Not Selected (Click to select)"
ToolDropdownBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToolDropdownBtn.TextSize = 12
Instance.new("UICorner", ToolDropdownBtn).CornerRadius = UDim.new(0, 6)

local DropdownListFrame = Instance.new("ScrollingFrame")
DropdownListFrame.Parent = AutoContent
DropdownListFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
DropdownListFrame.Position = UDim2.new(0, 0, 0, 70)
DropdownListFrame.Size = UDim2.new(1, 0, 0, 110)
DropdownListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
DropdownListFrame.ScrollBarThickness = 4
DropdownListFrame.Visible = false
Instance.new("UICorner", DropdownListFrame).CornerRadius = UDim.new(0, 6)

local UIListLayoutDropdown = Instance.new("UIListLayout")
UIListLayoutDropdown.Parent = DropdownListFrame
UIListLayoutDropdown.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayoutDropdown.Padding = UDim.new(0, 2)

local function updateDropdownList()
    for _, child in ipairs(DropdownListFrame:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    local tools = getInventoryTools()
    DropdownListFrame.CanvasSize = UDim2.new(0, 0, 0, #tools * 26)

    for _, name in ipairs(tools) do
        local itemBtn = Instance.new("TextButton")
        itemBtn.Parent = DropdownListFrame
        itemBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        itemBtn.Size = UDim2.new(1, 0, 0, 24)
        itemBtn.Font = Enum.Font.Gotham
        itemBtn.Text = name
        itemBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        itemBtn.TextSize = 11
        Instance.new("UICorner", itemBtn).CornerRadius = UDim.new(0, 4)

        itemBtn.MouseButton1Click:Connect(function()
            selectedToolName = name
            ToolDropdownBtn.Text = "Selected: " .. name
            DropdownListFrame.Visible = false
            cachedTargetTool = nil

            local backpack = player:FindFirstChild("Backpack")
            local char = player.Character
            if backpack then
                for _, item in ipairs(backpack:GetChildren()) do
                    if item:IsA("Tool") and item.Name == selectedToolName then
                        cachedTargetTool = item
                        break
                    end
                end
            end
            if not cachedTargetTool and char then
                for _, item in ipairs(char:GetChildren()) do
                    if item:IsA("Tool") and item.Name == selectedToolName then
                        cachedTargetTool = item
                        break
                    end
                end
            end
        end)
    end
end

ToolDropdownBtn.MouseButton1Click:Connect(function()
    updateDropdownList()
    DropdownListFrame.Visible = not DropdownListFrame.Visible
end)

local RefreshBtn = Instance.new("TextButton")
RefreshBtn.Parent = AutoContent
RefreshBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
RefreshBtn.Position = UDim2.new(0, 0, 0, 190)
RefreshBtn.Size = UDim2.new(1, 0, 0, 30)
RefreshBtn.Font = Enum.Font.GothamSemibold
RefreshBtn.Text = "🔄 Refresh Inventory List"
RefreshBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RefreshBtn.TextSize = 12
Instance.new("UICorner", RefreshBtn).CornerRadius = UDim.new(0, 6)

RefreshBtn.MouseButton1Click:Connect(function()
    updateDropdownList()
    local list = getInventoryTools()
    if #list > 0 and list[1] ~= "Empty (Click Refresh)" then
        selectedToolName = list[1]
        ToolDropdownBtn.Text = "Selected: " .. list[1]
    end
end)

local AutoEquipToggleBtn = Instance.new("TextButton")
AutoEquipToggleBtn.Parent = AutoContent
AutoEquipToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
AutoEquipToggleBtn.Position = UDim2.new(0, 0, 0, 230)
AutoEquipToggleBtn.Size = UDim2.new(1, 0, 0, 35)
AutoEquipToggleBtn.Font = Enum.Font.GothamBold
AutoEquipToggleBtn.Text = "Auto Equip (Smart Lock): OFF"
AutoEquipToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoEquipToggleBtn.TextSize = 13
Instance.new("UICorner", AutoEquipToggleBtn).CornerRadius = UDim.new(0, 6)

AutoEquipToggleBtn.MouseButton1Click:Connect(function()
    autoEquipEnabled = not autoEquipEnabled
    if autoEquipEnabled then
        AutoEquipToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        AutoEquipToggleBtn.Text = "Auto Equip (Smart Lock): ON"
    else
        AutoEquipToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        AutoEquipToggleBtn.Text = "Auto Equip (Smart Lock): OFF"
    end
end)

local AutoEquipSpamToggleBtn = Instance.new("TextButton")
AutoEquipSpamToggleBtn.Parent = AutoContent
AutoEquipSpamToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
AutoEquipSpamToggleBtn.Position = UDim2.new(0, 0, 0, 275)
AutoEquipSpamToggleBtn.Size = UDim2.new(1, 0, 0, 35)
AutoEquipSpamToggleBtn.Font = Enum.Font.GothamBold
AutoEquipSpamToggleBtn.Text = "Auto Equip Spam (Loop): OFF"
AutoEquipSpamToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoEquipSpamToggleBtn.TextSize = 13
Instance.new("UICorner", AutoEquipSpamToggleBtn).CornerRadius = UDim.new(0, 6)

AutoEquipSpamToggleBtn.MouseButton1Click:Connect(function()
    autoEquipSpamEnabled = not autoEquipSpamEnabled
    if autoEquipSpamEnabled then
        AutoEquipSpamToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        AutoEquipSpamToggleBtn.Text = "Auto Equip Spam (Loop): ON"
    else
        AutoEquipSpamToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        AutoEquipSpamToggleBtn.Text = "Auto Equip Spam (Loop): OFF"
    end
end)

local function ForceEquipTool()
    if not autoEquipEnabled or selectedToolName == "" or selectedToolName == "Empty (Click Refresh)" then return end
    
    local char = player.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    
    local currentTool = char:FindFirstChildOfClass("Tool")
    
    if not cachedTargetTool or not cachedTargetTool.Parent or (cachedTargetTool.Parent ~= player:FindFirstChild("Backpack") and cachedTargetTool.Parent ~= char) then
        cachedTargetTool = nil
        local backpack = player:FindFirstChild("Backpack")
        if backpack then
            for _, item in ipairs(backpack:GetChildren()) do
                if item:IsA("Tool") and item.Name == selectedToolName then
                    cachedTargetTool = item
                    break
                end
            end
        end
        if not cachedTargetTool and char then
            for _, item in ipairs(char:GetChildren()) do
                if item:IsA("Tool") and item.Name == selectedToolName then
                    cachedTargetTool = item
                    break
                end
            end
        end
    end
    
    if cachedTargetTool then
        if currentTool == cachedTargetTool then return end
        humanoid:EquipTool(cachedTargetTool)
    end
end

task.spawn(function()
    while task.wait(1.5) do
        if autoEquipEnabled then
            ForceEquipTool()
        end
    end
end)

task.spawn(function()
    local currentIndex = 1
    while task.wait(0.1) do
        if autoEquipSpamEnabled then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local backpack = player:FindFirstChild("Backpack")
            
            if hum then
                local tools = {}
                if backpack then
                    for _, item in ipairs(backpack:GetChildren()) do
                        if item:IsA("Tool") then table.insert(tools, item) end
                    end
                end
                if char then
                    for _, item in ipairs(char:GetChildren()) do
                        if item:IsA("Tool") then table.insert(tools, item) end
                    end
                end
                
                if #tools > 0 then
                    if currentIndex > #tools then currentIndex = 1 end
                    local toolToEquip = tools[currentIndex]
                    if toolToEquip then
                        pcall(function() hum:EquipTool(toolToEquip) end)
                    end
                    currentIndex = currentIndex + 1
                    if currentIndex > #tools then currentIndex = 1 end
                else
                    currentIndex = 1
                end
            end
        end
    end
end)

local Divider3 = Instance.new("Frame")
Divider3.Parent = AutoContent
Divider3.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
Divider3.Position = UDim2.new(0, 0, 0, 320)
Divider3.Size = UDim2.new(1, 0, 0, 2)

local SectionTitle3 = Instance.new("TextLabel")
SectionTitle3.Parent = AutoContent
SectionTitle3.BackgroundTransparency = 1
SectionTitle3.Position = UDim2.new(0, 0, 0, 330)
SectionTitle3.Size = UDim2.new(1, 0, 0, 20)
SectionTitle3.Font = Enum.Font.GothamBold
SectionTitle3.Text = "🔥 AUTO SKILL FEATURE"
SectionTitle3.TextColor3 = Color3.fromRGB(100, 220, 255)
SectionTitle3.TextSize = 12
SectionTitle3.TextXAlignment = Enum.TextXAlignment.Left

local autoSkillEnabled = false
local selectedSkills = {}
local skillDelay = 0.2

local AutoSkillToggleBtn = Instance.new("TextButton")
AutoSkillToggleBtn.Parent = AutoContent
AutoSkillToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
AutoSkillToggleBtn.Position = UDim2.new(0, 0, 0, 355)
AutoSkillToggleBtn.Size = UDim2.new(1, 0, 0, 35)
AutoSkillToggleBtn.Font = Enum.Font.GothamBold
AutoSkillToggleBtn.Text = "Auto Skill (Multi-Skill): OFF"
AutoSkillToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoSkillToggleBtn.TextSize = 13
Instance.new("UICorner", AutoSkillToggleBtn).CornerRadius = UDim.new(0, 6)

AutoSkillToggleBtn.MouseButton1Click:Connect(function()
    autoSkillEnabled = not autoSkillEnabled
    if autoSkillEnabled then
        AutoSkillToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        AutoSkillToggleBtn.Text = "Auto Skill (Multi-Skill): ON"
    else
        AutoSkillToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        AutoSkillToggleBtn.Text = "Auto Skill (Multi-Skill): OFF"
    end
end)

CreateLabel(AutoContent, "⏱️ Skill Delay (Seconds):", 400)
local DelayBox = Instance.new("TextBox")
DelayBox.Parent = AutoContent
DelayBox.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
DelayBox.Position = UDim2.new(0, 0, 0, 422)
DelayBox.Size = UDim2.new(1, 0, 0, 30)
DelayBox.Font = Enum.Font.Gotham
DelayBox.Text = tostring(skillDelay)
DelayBox.TextColor3 = Color3.fromRGB(255, 255, 255)
DelayBox.TextSize = 12
DelayBox.ClearTextOnFocus = false
Instance.new("UICorner", DelayBox).CornerRadius = UDim.new(0, 6)

DelayBox.FocusLost:Connect(function()
    local num = tonumber(DelayBox.Text)
    if num then
        skillDelay = num
    else
        DelayBox.Text = tostring(skillDelay)
    end
end)

CreateLabel(AutoContent, "📋 Select Skills (Click to toggle multi-select):", 462)

local SkillGrid = Instance.new("Frame")
SkillGrid.Parent = AutoContent
SkillGrid.BackgroundTransparency = 1
SkillGrid.Position = UDim2.new(0, 0, 0, 487)
SkillGrid.Size = UDim2.new(1, 0, 0, 260)

local UIGrid = Instance.new("UIGridLayout")
UIGrid.Parent = SkillGrid
UIGrid.CellSize = UDim2.new(0, 103, 0, 28)
UIGrid.CellPadding = UDim2.new(0, 5, 0, 6)

local skillList = {"1", "2", "3", "4", "5", "Q", "E", "R", "G", "Z", "X", "C", "V", "F", "Mouse 1"}

for _, skillName in ipairs(skillList) do
    selectedSkills[skillName] = false
    local skillBtn = Instance.new("TextButton")
    skillBtn.Parent = SkillGrid
    skillBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    skillBtn.Font = Enum.Font.GothamBold
    skillBtn.Text = skillName
    skillBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    skillBtn.TextSize = 12
    Instance.new("UICorner", skillBtn).CornerRadius = UDim.new(0, 6)

    skillBtn.MouseButton1Click:Connect(function()
        selectedSkills[skillName] = not selectedSkills[skillName]
        if selectedSkills[skillName] then
            skillBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 200)
            skillBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            skillBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
            skillBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
    end)
end

AutoContent.CanvasSize = UDim2.new(0, 0, 0, 800)

local keyMap = {
    ["1"] = Enum.KeyCode.One,
    ["2"] = Enum.KeyCode.Two,
    ["3"] = Enum.KeyCode.Three,
    ["4"] = Enum.KeyCode.Four,
    ["5"] = Enum.KeyCode.Five,
    ["Q"] = Enum.KeyCode.Q,
    ["E"] = Enum.KeyCode.E,
    ["R"] = Enum.KeyCode.R,
    ["G"] = Enum.KeyCode.G,
    ["Z"] = Enum.KeyCode.Z,
    ["X"] = Enum.KeyCode.X,
    ["C"] = Enum.KeyCode.C,
    ["V"] = Enum.KeyCode.V,
    ["F"] = Enum.KeyCode.F,
}

task.spawn(function()
    while task.wait() do
        if autoSkillEnabled then
            for _, skillName in ipairs(skillList) do
                if not autoSkillEnabled then break end
                if selectedSkills[skillName] then
                    if skillName == "Mouse 1" then
                        pcall(function()
                            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                            task.wait(0.05)
                            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
                        end)
                    else
                        local keyCode = keyMap[skillName]
                        if keyCode then
                            pcall(function()
                                VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
                                task.wait(0.05)
                                VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
                            end)
                        end
                    end
                    task.wait(skillDelay)
                end
            end
        end
    end
end)

-- ================= TAB MORE =================
CreateLabel(MoreContent, "⚡ Infinite Yield (Admin):", 10)

local LoadInfYieldBtn = Instance.new("TextButton")
LoadInfYieldBtn.Parent = MoreContent
LoadInfYieldBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 200)
LoadInfYieldBtn.Position = UDim2.new(0, 0, 0, 35)
LoadInfYieldBtn.Size = UDim2.new(1, 0, 0, 35)
LoadInfYieldBtn.Font = Enum.Font.GothamBold
LoadInfYieldBtn.Text = "Load Infinite Yield"
LoadInfYieldBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadInfYieldBtn.TextSize = 12
Instance.new("UICorner", LoadInfYieldBtn).CornerRadius = UDim.new(0, 6)

LoadInfYieldBtn.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end)
end)

CreateLabel(MoreContent, "⚡ Nig Hub (Key):", 85)

local LoadNigHubBtn = Instance.new("TextButton")
LoadNigHubBtn.Parent = MoreContent
LoadNigHubBtn.BackgroundColor3 = Color3.fromRGB(230, 140, 30)
LoadNigHubBtn.Position = UDim2.new(0, 0, 0, 110)
LoadNigHubBtn.Size = UDim2.new(1, 0, 0, 35)
LoadNigHubBtn.Font = Enum.Font.GothamBold
LoadNigHubBtn.Text = "Get / Copy Nig Hub Key"
LoadNigHubBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadNigHubBtn.TextSize = 12
Instance.new("UICorner", LoadNigHubBtn).CornerRadius = UDim.new(0, 6)

LoadNigHubBtn.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet("https://api.jnkie.com/api/v1/luascripts/public/b7315589ba3b7854c382eeb676a81db2be0007dc1b449c60236e38c6cc1ee3b7/download"))()
    end)
end)

CreateLabel(MoreContent, "⚡ Ultimate Script (toiyeulon):", 160)

local LoadUltimateBtn = Instance.new("TextButton")
LoadUltimateBtn.Parent = MoreContent
LoadUltimateBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 200)
LoadUltimateBtn.Position = UDim2.new(0, 0, 0, 185)
LoadUltimateBtn.Size = UDim2.new(1, 0, 0, 35)
LoadUltimateBtn.Font = Enum.Font.GothamBold
LoadUltimateBtn.Text = "Load Ultimate Script (toiyeulon)"
LoadUltimateBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadUltimateBtn.TextSize = 12
Instance.new("UICorner", LoadUltimateBtn).CornerRadius = UDim.new(0, 6)

LoadUltimateBtn.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/luuanhduc160-cmyk/Ultimate/refs/heads/main/ultimate.lua"))()
    end)
end)

CreateLabel(MoreContent, "⚡ Jujutsu Shenanigans (TBO Hub):", 235)

local LoadTBOHubBtn = Instance.new("TextButton")
LoadTBOHubBtn.Parent = MoreContent
LoadTBOHubBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 200)
LoadTBOHubBtn.Position = UDim2.new(0, 0, 0, 260)
LoadTBOHubBtn.Size = UDim2.new(1, 0, 0, 35)
LoadTBOHubBtn.Font = Enum.Font.GothamBold
LoadTBOHubBtn.Text = "Load JJS TBO Hub (Real)"
LoadTBOHubBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadTBOHubBtn.TextSize = 12
Instance.new("UICorner", LoadTBOHubBtn).CornerRadius = UDim.new(0, 6)

LoadTBOHubBtn.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/LUCKY-COWARD-Jujutsu-Shenanigans-JJS-TBO-Real-135944"))()
    end)
end)

CreateLabel(MoreContent, "⚡ The Strongest Battlegrounds (Good Tech):", 310)

local LoadTSBBtn = Instance.new("TextButton")
LoadTSBBtn.Parent = MoreContent
LoadTSBBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 100)
LoadTSBBtn.Position = UDim2.new(0, 0, 0, 335)
LoadTSBBtn.Size = UDim2.new(1, 0, 0, 35)
LoadTSBBtn.Font = Enum.Font.GothamBold
LoadTSBBtn.Text = "Load TSB Good Tech Script"
LoadTSBBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadTSBBtn.TextSize = 12
Instance.new("UICorner", LoadTSBBtn).CornerRadius = UDim.new(0, 6)

LoadTSBBtn.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/The-Strongest-Battlegrounds-GOOD-TECH-SCRIPT-102534"))()
    end)
end)

CreateLabel(MoreContent, "⚡ Blox Fruits (67 Hub):", 385)

local Load67HubBtn = Instance.new("TextButton")
Load67HubBtn.Parent = MoreContent
Load67HubBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 100)
Load67HubBtn.Position = UDim2.new(0, 0, 0, 410)
Load67HubBtn.Size = UDim2.new(1, 0, 0, 35)
Load67HubBtn.Font = Enum.Font.GothamBold
Load67HubBtn.Text = "Load 67 Hub Blox Fruit"
Load67HubBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Load67HubBtn.TextSize = 12
Instance.new("UICorner", Load67HubBtn).CornerRadius = UDim.new(0, 6)

Load67HubBtn.MouseButton1Click:Connect(function()
    pcall(function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Blox-Fruits-67-Hub-or-Key-system-or-Mobile-Support-or-Fast-Auto-Farm"))()
    end)
end)

MoreContent.CanvasSize = UDim2.new(0, 0, 0, 480)
