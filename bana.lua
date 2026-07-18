-- ============================================================
-- BANANA CAT HUB - FILE HOÀN CHỈNH (CHECKQUEST TỪ DUMEMAY)
-- FIX: toggle button hoạt động, tab Farming hiển thị đúng
-- ============================================================

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local COLORS = {
    Background    = Color3.fromRGB(18, 18, 18),
    Background2   = Color3.fromRGB(25, 25, 25),
    Text          = Color3.fromRGB(255, 255, 255),
    TextGray      = Color3.fromRGB(200, 200, 200),
    Accent        = Color3.fromRGB(255, 215, 0),
    ButtonGrad1   = Color3.fromRGB(218, 165, 32),
    ButtonGrad2   = Color3.fromRGB(184, 134, 11),
    ButtonText    = Color3.fromRGB(0, 0, 0),
}

local function makeDraggable(topBarObject, object)
    local dragging = false
    local dragInput, dragStart, startPosition
    local uis = UserInputService

    topBarObject.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = object.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    topBarObject.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    uis.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            object.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

-- ==================== TẠO NÚT BẬT TẮT ====================
local toggleBtn  -- khai báo toàn cục

local function CreateToggleButton()
    local toggleGui = Instance.new("ScreenGui")
    toggleGui.Name = "MenuToggle"
    toggleGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    toggleGui.Parent = CoreGui
    toggleGui.ResetOnSpawn = false

    -- SỬA: bỏ local để gán vào biến toàn cục
    toggleBtn = Instance.new("ImageButton")
    toggleBtn.Name = "ToggleButton"
    toggleBtn.Parent = toggleGui
    toggleBtn.AnchorPoint = Vector2.new(0, 0.5)
    toggleBtn.Size = UDim2.new(0, 44, 0, 44)
    toggleBtn.Position = UDim2.new(0, 6, 0.5, 0)
    toggleBtn.Image = "rbxassetid://123613996022560"
    toggleBtn.ScaleType = Enum.ScaleType.Fit
    toggleBtn.BackgroundTransparency = 1
    toggleBtn.ZIndex = 999

    local btnCorner = Instance.new("UICorner")
    btnCorner.Parent = toggleBtn
    btnCorner.CornerRadius = UDim.new(1, 0)

    local stroke = Instance.new("UIStroke")
    stroke.Parent = toggleBtn
    stroke.Color = COLORS.Accent
    stroke.Thickness = 2.5
    stroke.Transparency = 0.1

    toggleBtn.MouseEnter:Connect(function()
        TweenService:Create(toggleBtn, TweenInfo.new(0.2), { Size = UDim2.new(0, 48, 0, 48) }):Play()
    end)
    toggleBtn.MouseLeave:Connect(function()
        TweenService:Create(toggleBtn, TweenInfo.new(0.2), { Size = UDim2.new(0, 44, 0, 44) }):Play()
    end)
end
CreateToggleButton()

-- ==================== TẠO MENU CHÍNH ====================
local mainGui = Instance.new("ScreenGui")
mainGui.Name = "BananaCatHub GUI"
mainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
mainGui.Parent = CoreGui
mainGui.Enabled = true
mainGui.ResetOnSpawn = false
mainGui.DisplayOrder = 999

local viewportSize = workspace.CurrentCamera.ViewportSize
local screenWidth = viewportSize.X
local screenHeight = viewportSize.Y

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Parent = mainGui
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.Size = UDim2.new(0, screenWidth * 0.85, 0, screenHeight * 0.9)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.BackgroundColor3 = COLORS.Background
mainFrame.BackgroundTransparency = 0.88
mainFrame.ClipsDescendants = true
mainFrame.ZIndex = 1

local border = Instance.new("UIStroke")
border.Parent = mainFrame
border.Color = Color3.fromRGB(255, 255, 255)
border.Thickness = 3
border.Transparency = 0.9

-- HEADER
local header = Instance.new("Frame")
header.Name = "Header"
header.Parent = mainFrame
header.Size = UDim2.new(1, 0, 0, 40)
header.BackgroundTransparency = 1
header.BorderSizePixel = 0
header.ZIndex = 2

local title = Instance.new("TextLabel")
title.Parent = header
title.Size = UDim2.new(1, 0, 1, 0)
title.BackgroundTransparency = 1
title.RichText = true
title.Text = '<font color="rgb(255,215,0)">Banana Cat Hub</font> <font color="rgb(255,255,255)">- Blox Fruit</font>'
title.TextColor3 = COLORS.Accent
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Center
title.TextYAlignment = Enum.TextYAlignment.Center
title.ZIndex = 2

local headerIcon = Instance.new("ImageLabel")
headerIcon.Parent = header
headerIcon.Size = UDim2.new(0, 24, 0, 24)
headerIcon.Position = UDim2.new(0, 10, 0.5, -12)
headerIcon.Image = "rbxassetid://123613996022560"
headerIcon.BackgroundTransparency = 1
headerIcon.ZIndex = 2

-- BODY
local body = Instance.new("Frame")
body.Parent = mainFrame
body.Size = UDim2.new(1, 0, 1, -40)
body.Position = UDim2.new(0, 0, 0, 40)
body.BackgroundTransparency = 1

-- ==================== CỘT TRÁI ====================
local leftCol = Instance.new("Frame")
leftCol.Name = "LeftCol"
leftCol.Parent = body
leftCol.Size = UDim2.new(0.25, 0, 1, 0)
leftCol.Position = UDim2.new(0.02, 0, 0, 0)
leftCol.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
leftCol.BackgroundTransparency = 0.3
leftCol.ZIndex = 1
local leftBorder = Instance.new("UIStroke")
leftBorder.Parent = leftCol
leftBorder.Color = COLORS.Accent
leftBorder.Thickness = 1
leftBorder.Transparency = 0.6

-- SEARCH BOX
local searchBox = Instance.new("TextBox")
searchBox.Parent = leftCol
searchBox.Size = UDim2.new(1, -10, 0, 28)
searchBox.Position = UDim2.new(0, 5, 0, 5)
searchBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
searchBox.BackgroundTransparency = 0.3
searchBox.Text = ""
searchBox.PlaceholderText = "Search section or Func"
searchBox.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
searchBox.TextColor3 = COLORS.Text
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 12
searchBox.TextXAlignment = Enum.TextXAlignment.Left
searchBox.BorderSizePixel = 0
searchBox.ZIndex = 2

local searchStroke = Instance.new("UIStroke")
searchStroke.Parent = searchBox
searchStroke.Color = COLORS.Accent
searchStroke.Thickness = 0.5
searchStroke.Transparency = 0.7

local searchIcon = Instance.new("ImageLabel")
searchIcon.Parent = searchBox
searchIcon.Size = UDim2.new(0, 14, 0, 14)
searchIcon.Position = UDim2.new(1, -20, 0.5, -7)
searchIcon.BackgroundTransparency = 1
searchIcon.Image = "rbxassetid://8154282545"
searchIcon.ImageColor3 = Color3.fromRGB(180, 180, 180)

-- TAB SCROLL
local tabScroll = Instance.new("ScrollingFrame")
tabScroll.Parent = leftCol
tabScroll.Size = UDim2.new(1, 0, 1, -42)
tabScroll.Position = UDim2.new(0, 0, 0, 42)
tabScroll.BackgroundTransparency = 1
tabScroll.ScrollBarThickness = 3
tabScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
tabScroll.BorderSizePixel = 0
tabScroll.ZIndex = 1

local tabLayout = Instance.new("UIListLayout")
tabLayout.Parent = tabScroll
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Padding = UDim.new(0, 3)

tabLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    tabScroll.CanvasSize = UDim2.new(0, 0, 0, tabLayout.AbsoluteContentSize.Y + 8)
end)

-- ==================== CỘT PHẢI ====================
local rightCol = Instance.new("Frame")
rightCol.Name = "RightCol"
rightCol.Parent = body
rightCol.Size = UDim2.new(0.71, 0, 1, 0)
rightCol.Position = UDim2.new(0.27, 8, 0, 0)
rightCol.BackgroundColor3 = COLORS.Background2
rightCol.BackgroundTransparency = 0.3
rightCol.ZIndex = 1

local rightBorder = Instance.new("UIStroke")
rightBorder.Parent = rightCol
rightBorder.Color = COLORS.Accent
rightBorder.Thickness = 1
rightBorder.Transparency = 0.6

-- CONTENT SCROLL
local contentScroll = Instance.new("ScrollingFrame")
contentScroll.Parent = rightCol
contentScroll.Size = UDim2.new(1, -12, 1, -12)
contentScroll.Position = UDim2.new(0, 6, 0, 6)
contentScroll.BackgroundTransparency = 1
contentScroll.ScrollBarThickness = 4
contentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
contentScroll.BorderSizePixel = 0
contentScroll.ZIndex = 1

local contentLayout = Instance.new("UIListLayout")
contentLayout.Parent = contentScroll
contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
contentLayout.Padding = UDim.new(0, 6)

contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    contentScroll.CanvasSize = UDim2.new(0, 0, 0, contentLayout.AbsoluteContentSize.Y + 10)
end)

-- ==================== TẠO TAB ====================
local TAB_NAMES = {
    "Farming",
    "Shop",
    "Status",
    "LocalPlayer",
    "Setting Farm",
    "Hold Skill",
    "Farming Other",
    "Fruit Raid",
    "Sea Event",
}

local tabContents = {}
local selectedTab = nil

for i, tabName in ipairs(TAB_NAMES) do
    local btn = Instance.new("TextButton")
    btn.Name = tabName .. "Tab"
    btn.Parent = tabScroll
    btn.Size = UDim2.new(1, -8, 0, 26)
    btn.Position = UDim2.new(0, 4, 0, (i-1)*28)
    btn.BackgroundColor3 = COLORS.Background
    btn.BackgroundTransparency = 0.3
    btn.Text = tabName
    btn.TextColor3 = COLORS.TextGray
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 11
    btn.AutoButtonColor = true
    btn.BorderSizePixel = 0
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.TextTransparency = 0
    btn.Padding = UDim.new(0, 12)
    btn.ZIndex = 2

    local goldBar = Instance.new("Frame")
    goldBar.Parent = btn
    goldBar.Size = UDim2.new(0, 3, 1, -4)
    goldBar.Position = UDim2.new(0, 0, 0.5, -0.5)
    goldBar.BackgroundColor3 = COLORS.Accent
    goldBar.BackgroundTransparency = 1
    goldBar.BorderSizePixel = 0

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Parent = btn
    btnStroke.Color = COLORS.Accent
    btnStroke.Thickness = 0
    btnStroke.Transparency = 0.5

    local content = Instance.new("ScrollingFrame")
    content.Name = tabName .. "Content"
    content.Parent = contentScroll
    content.Size = UDim2.new(1, 0, 1, 0)
    content.BackgroundTransparency = 1
    content.Visible = false
    content.ScrollBarThickness = 0
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.BorderSizePixel = 0
    content.ZIndex = 1

    local contentInnerLayout = Instance.new("UIListLayout")
    contentInnerLayout.Parent = content
    contentInnerLayout.SortOrder = Enum.SortOrder.LayoutOrder
    contentInnerLayout.Padding = UDim.new(0, 4)

    contentInnerLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        content.CanvasSize = UDim2.new(0, 0, 0, contentInnerLayout.AbsoluteContentSize.Y + 10)
    end)

    tabContents[tabName] = {
        btn = btn,
        goldBar = goldBar,
        content = content,
        stroke = btnStroke,
    }

    btn.MouseButton1Click:Connect(function()
        if selectedTab == tabName then return end
        selectedTab = tabName

        for name, data in pairs(tabContents) do
            data.content.Visible = false
            data.btn.BackgroundTransparency = 0.3
            data.goldBar.BackgroundTransparency = 1
            data.stroke.Thickness = 0
            data.stroke.Transparency = 0.5
        end

        local data = tabContents[tabName]
        data.content.Visible = true
        data.btn.BackgroundTransparency = 0.05
        data.goldBar.BackgroundTransparency = 0
        data.stroke.Thickness = 1.5
        data.stroke.Transparency = 0.1
    end)
end

-- MẶC ĐỊNH TAB FARMING
if tabContents["Farming"] then
    selectedTab = "Farming"
    local data = tabContents["Farming"]
    data.content.Visible = true
    data.btn.BackgroundTransparency = 0.05
    data.goldBar.BackgroundTransparency = 0
    data.stroke.Thickness = 1.5
    data.stroke.Transparency = 0.1
end

-- ==================== HÀM SECTION TITLE ====================
local function CreateSectionTitle(parent, title, isSub)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.Size = UDim2.new(1, -6, 0, isSub and 24 or 32)
    frame.BackgroundTransparency = 1
    frame.ZIndex = 1

    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = title
    label.TextColor3 = isSub and COLORS.Text or COLORS.Text
    label.Font = isSub and Enum.Font.GothamSemibold or Enum.Font.GothamBold
    label.TextSize = isSub and 13 or 16
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.TextYAlignment = Enum.TextYAlignment.Center
    label.ZIndex = 2

    if isSub then
        local line = Instance.new("Frame")
        line.Parent = frame
        line.Size = UDim2.new(0.8, 0, 0, 2)
        line.Position = UDim2.new(0.1, 0, 1, -2)
        line.BackgroundColor3 = COLORS.Accent
        line.BorderSizePixel = 0
        line.ZIndex = 2
    end
    return frame
end

-- ==================== HÀM CHECKBOX (Ô VUÔNG MÀU VÀNG) ====================
local function CreateCheckbox(parent, labelText, callback)
    local row = Instance.new("Frame")
    row.Parent = parent
    row.Size = UDim2.new(1, -6, 0, 30)
    row.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    row.BackgroundTransparency = 0.3
    row.ZIndex = 1

    local rowStroke = Instance.new("UIStroke")
    rowStroke.Parent = row
    rowStroke.Color = COLORS.Accent
    rowStroke.Thickness = 0.5
    rowStroke.Transparency = 0.7

    local label = Instance.new("TextLabel")
    label.Parent = row
    label.Size = UDim2.new(0.6, -10, 1, 0)
    label.Position = UDim2.new(0, 8, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.TextColor3 = Color3.fromRGB(240, 240, 240)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextYAlignment = Enum.TextYAlignment.Center
    label.ZIndex = 2

    local checkbox = Instance.new("Frame")
    checkbox.Parent = row
    checkbox.AnchorPoint = Vector2.new(1, 0.5)
    checkbox.Size = UDim2.new(0, 22, 0, 22)
    checkbox.Position = UDim2.new(1, -6, 0.5, 0)
    checkbox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    checkbox.BorderSizePixel = 0
    checkbox.ZIndex = 2

    local checkboxCorner = Instance.new("UICorner")
    checkboxCorner.Parent = checkbox
    checkboxCorner.CornerRadius = UDim.new(0, 4)

    local checkboxStroke = Instance.new("UIStroke")
    checkboxStroke.Parent = checkbox
    checkboxStroke.Color = COLORS.TextGray
    checkboxStroke.Thickness = 1.5
    checkboxStroke.Transparency = 0.5

    local tick = Instance.new("ImageLabel")
    tick.Parent = checkbox
    tick.Size = UDim2.new(1, -4, 1, -4)
    tick.Position = UDim2.new(0.5, 0, 0.5, 0)
    tick.AnchorPoint = Vector2.new(0.5, 0.5)
    tick.BackgroundTransparency = 1
    tick.Image = "rbxassetid://3926305904"
    tick.ImageColor3 = COLORS.Accent
    tick.ImageRectOffset = Vector2.new(312, 4)
    tick.ImageRectSize = Vector2.new(24, 24)
    tick.ImageTransparency = 1
    tick.ZIndex = 3

    local btn = Instance.new("TextButton")
    btn.Parent = row
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 2

    local state = false
    local function SetState(newState)
        state = newState
        tick.ImageTransparency = state and 0 or 1
        checkbox.BackgroundColor3 = state and Color3.fromRGB(50, 50, 20) or Color3.fromRGB(40, 40, 40)
        checkboxStroke.Color = state and COLORS.Accent or COLORS.TextGray
        if callback then callback(state) end
    end

    btn.MouseButton1Click:Connect(function()
        SetState(not state)
    end)

    return { SetState = SetState, GetState = function() return state end }
end

-- ==================== NỘI DUNG TAB FARMING ====================
local farmingContent = tabContents["Farming"].content

-- Level Display
local levelDisplay = Instance.new("TextLabel")
levelDisplay.Parent = farmingContent
levelDisplay.Size = UDim2.new(1, -6, 0, 25)
levelDisplay.BackgroundTransparency = 1
levelDisplay.Text = "Level hiện tại: 0 / 2800"
levelDisplay.TextColor3 = COLORS.Text
levelDisplay.Font = Enum.Font.GothamBold
levelDisplay.TextSize = 14
levelDisplay.TextXAlignment = Enum.TextXAlignment.Center
levelDisplay.TextYAlignment = Enum.TextYAlignment.Center

CreateSectionTitle(farmingContent, "LEVEL FARM", false)

-- Checkbox Farm Level
local farmCheck = CreateCheckbox(farmingContent, "Bật Farm Level (1-2800)", function(state)
    _G.FarmLevelActive = state
    print("Farm Level:", state)
    if state then
        print("✅ Bắt đầu Farm Level đến 2800!")
    else
        print("⏹️ Dừng Farm Level!")
        StopTween()
    end
end)
-- Cập nhật level
task.spawn(function()
    while true do
        task.wait(1)
        pcall(function()
            local plr = game.Players.LocalPlayer
            if plr and plr.Data and plr.Data:FindFirstChild("Level") then
                levelDisplay.Text = "Level hiện tại: " .. plr.Data.Level.Value .. " / 2800"
                if plr.Data.Level.Value >= 2800 and _G.FarmLevelActive then
                    _G.FarmLevelActive = false
                    farmCheck:SetState(false)
                    print("🎉 Đã đạt level 2800!")
                end
            end
        end)
    end
end)

CreateSectionTitle(farmingContent, "CÀI ĐẶT", false)

-- Checkbox Auto Haki
CreateCheckbox(farmingContent, "Auto Haki", function(state)
    _G.AutoHaki = state
end)

-- Checkbox Gom quái (tối đa 3 con)
CreateCheckbox(farmingContent, "Gom quái (tối đa 3)", function(state)
    _G.BringMob = state
end)

-- ============================================================
-- ANTI BAN (TỪ DUMEMAY HUB)
-- ============================================================
_G.BypassAntiCheat = true
task.spawn(function()
    while true do
        task.wait(0.05)
        if not _G.BypassAntiCheat then task.wait(1); continue end
        pcall(function()
            local plr = game.Players.LocalPlayer
            local char = plr.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum then return end
            pcall(function() sethiddenproperty(plr, "SimulationRadius", math.huge) end)
            if hum.MoveDirection.Magnitude < 0.1 then
                local jitter = Vector3.new(
                    math.random(-1,1) * 0.001,
                    0,
                    math.random(-1,1) * 0.001
                )
                pcall(function() hrp.CFrame = hrp.CFrame * CFrame.new(jitter) end)
            end
            if _G.FarmLevelActive then
                pcall(function()
                    if not char:FindFirstChild("HasBuso") then
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
                    end
                end)
            end
        end)
        task.wait(0.04 + math.random() * 0.04)
    end
end)

-- ============================================================
-- CHECK WORLD
-- ============================================================
if game.PlaceId == 2753915549 or game.PlaceId == 85211729168715 then
    World1 = true
elseif game.PlaceId == 4442272183 or game.PlaceId == 79091703265657 then
    World2 = true
elseif game.PlaceId == 7449423635 or game.PlaceId == 100117331123089 then
    World3 = true
end

-- ============================================================
-- BIẾN TOÀN CỤC FARM
-- ============================================================
_G.FarmLevelActive = false
_G.FarmToLevel = 2800
_G.BringRange = 235
_G.MobM = 3
_G.MobHeight = 20
_G.StopTween = false
shouldTween = false
_G.BringMob = false
_G.AutoHaki = false
PosMon = nil
MonFarm = nil

-- ============================================================
-- HÀM TWEEN PLAYER
-- ============================================================
local C = Instance.new("Part", workspace)
C.Size = Vector3.new(1, 1, 1)
C.Name = "FarmPart"
C.Anchored = true
C.CanCollide = false
C.CanTouch = false
C.Transparency = 1

local _currentTween = nil

function TweenPlayer(pos)
    local plr = game.Players.LocalPlayer
    local e = plr.Character
    if not e or not e:FindFirstChild("HumanoidRootPart") then return end
    local HRP = e.HumanoidRootPart
    local dist = (pos.Position - HRP.Position).Magnitude
    if dist < 5 then return end
    
    if _currentTween and _currentTween.PlaybackState == Enum.PlaybackState.Playing then
        _currentTween:Cancel()
    end
    
    shouldTween = true
    _G.StopTween = false
    local speed = 350
    local info = TweenInfo.new(math.max(0.05, dist / speed), Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
    C.CFrame = HRP.CFrame
    _currentTween = TweenService:Create(C, info, {CFrame = pos})
    _currentTween:Play()
end

function StopTween()
    if _currentTween then
        _currentTween:Cancel()
        _currentTween = nil
    end
    shouldTween = false
    _G.StopTween = true
end

task.spawn(function()
    local plr = game.Players.LocalPlayer
    while task.wait(0.05) do
        pcall(function()
            local e = plr.Character
            if not e then return end
            local hrp = e:FindFirstChild("HumanoidRootPart")
            if hrp and C and C.Parent then
                local gap = (hrp.Position - C.Position).Magnitude
                if gap <= 200 and shouldTween then
                    hrp.CFrame = C.CFrame
                end
            end
        end)
    end
end)

-- ============================================================
-- EQUIP WEAPON
-- ============================================================
function EquipWeapon(ToolSe)
    if not game.Players.LocalPlayer.Character:FindFirstChild(ToolSe) then
        if game.Players.LocalPlayer.Backpack:FindFirstChild(ToolSe) then
            local Tool = game.Players.LocalPlayer.Backpack:FindFirstChild(ToolSe)
            game.Players.LocalPlayer.Character.Humanoid:EquipTool(Tool)
        end
    end
end

function AutoHaki()
    if not game.Players.LocalPlayer.Character:FindFirstChild("HasBuso") and _G.AutoHaki then
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Buso")
    end
end

-- ============================================================
-- CHECK QUEST (TỪ DUMEMAY - CHUYỂN ĐỔI BIẾN CHO BANA)
-- ============================================================
function CheckQuest()
	local I = game:GetService("Players").LocalPlayer.Data.Level.Value
	if World1 and I > 699 then I = 650 end
	if World2 and I > 1499 then I = 1450 end
	
	if World1 then
		if I <= 9 then
			Mon="Bandit"; MonFarm="Bandit"; Qdata=1; Qname="BanditQuest1"
			PosQ=CFrame.new(1059,17,1546); PosM=CFrame.new(943,45,1562)
		elseif I<=14 then
			Mon="Monkey"; MonFarm="Monkey"; Qdata=1; Qname="JungleQuest"
			PosQ=CFrame.new(-1598,37,153); PosM=CFrame.new(-1524,50,37)
		elseif I<=29 then
			Mon="Gorilla"; MonFarm="Gorilla"; Qdata=2; Qname="JungleQuest"
			PosQ=CFrame.new(-1598,37,153); PosM=CFrame.new(-1128,40,-451)
		elseif I<=39 then
			Mon="Pirate"; MonFarm="Pirate"; Qdata=1; Qname="BuggyQuest1"
			PosQ=CFrame.new(-1140,4,3829); PosM=CFrame.new(-1262,40,3905)
		elseif I<=59 then
			Mon="Brute"; MonFarm="Brute"; Qdata=2; Qname="BuggyQuest1"
			PosQ=CFrame.new(-1140,4,3829); PosM=CFrame.new(-976,55,4304)
		elseif I<=74 then
			Mon="Desert Bandit"; MonFarm="Desert Bandit"; Qdata=1; Qname="DesertQuest"
			PosQ=CFrame.new(897,6,4389); PosM=CFrame.new(924,7,4482)
		elseif I<=89 then
			Mon="Desert Officer"; MonFarm="Desert Officer"; Qdata=2; Qname="DesertQuest"
			PosQ=CFrame.new(897,6,4389); PosM=CFrame.new(1608,9,4371)
		elseif I<=99 then
			Mon="Snow Bandit"; MonFarm="Snow Bandit"; Qdata=1; Qname="SnowQuest"
			PosQ=CFrame.new(1385,87,-1298); PosM=CFrame.new(1362,120,-1531)
		elseif I<=119 then
			Mon="Snowman"; MonFarm="Snowman"; Qdata=2; Qname="SnowQuest"
			PosQ=CFrame.new(1385,87,-1298); PosM=CFrame.new(1243,140,-1437)
		elseif I<=149 then
			Mon="Chief Petty Officer"; MonFarm="Chief Petty Officer"; Qdata=1; Qname="MarineQuest2"
			PosQ=CFrame.new(-5035,29,4326); PosM=CFrame.new(-4881,23,4274)
		elseif I<=174 then
			Mon="Sky Bandit"; MonFarm="Sky Bandit"; Qdata=1; Qname="SkyQuest"
			PosQ=CFrame.new(-4844,718,-2621); PosM=CFrame.new(-4953,296,-2899)
		elseif I<=189 then
			Mon="Dark Master"; MonFarm="Dark Master"; Qdata=2; Qname="SkyQuest"
			PosQ=CFrame.new(-4844,718,-2621); PosM=CFrame.new(-5260,391,-2229)
		else
			-- còn tiếp trong phần 4
		end
	end
end
-- ============================================================
-- CHECK QUEST (tiếp theo từ phần 3)
-- ============================================================
function CheckQuest()
	local I = game:GetService("Players").LocalPlayer.Data.Level.Value
	if World1 and I > 699 then I = 650 end
	if World2 and I > 1499 then I = 1450 end
	
	if World1 then
		-- (các điều kiện đến I<=189 đã có ở phần 3)
		if I<=209 then
			Mon="Prisoner"; MonFarm="Prisoner"; Qdata=1; Qname="PrisonerQuest"
			PosQ=CFrame.new(5306,2,477); PosM=CFrame.new(5099,0,474)
		elseif I<=249 then
			Mon="Dangerous Prisoner"; MonFarm="Dangerous Prisoner"; Qdata=2; Qname="PrisonerQuest"
			PosQ=CFrame.new(5306,2,477); PosM=CFrame.new(5655,16,866)
		elseif I<=274 then
			Mon="Toga Warrior"; MonFarm="Toga Warrior"; Qdata=1; Qname="ColosseumQuest"
			PosQ=CFrame.new(-1581,7,-2982); PosM=CFrame.new(-1820,51,-2741)
		elseif I<=299 then
			Mon="Gladiator"; MonFarm="Gladiator"; Qdata=2; Qname="ColosseumQuest"
			PosQ=CFrame.new(-1581,7,-2982); PosM=CFrame.new(-1268,30,-2996)
		elseif I<=324 then
			Mon="Military Soldier"; MonFarm="Military Soldier"; Qdata=1; Qname="MagmaQuest"
			PosQ=CFrame.new(-5319,12,8515); PosM=CFrame.new(-5335,46,8638)
		elseif I<=374 then
			Mon="Military Spy"; MonFarm="Military Spy"; Qdata=2; Qname="MagmaQuest"
			PosQ=CFrame.new(-5319,12,8515); PosM=CFrame.new(-5803,86,8829)
		elseif I<=399 then
			Mon="Fishman Warrior"; MonFarm="Fishman Warrior"; Qdata=1; Qname="FishmanQuest"
			PosQ=CFrame.new(61122,18,1567); PosM=CFrame.new(60998,50,1534)
			if _G.FarmLevelActive and (PosQ.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>10000 then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(61163.85,11.67,1819.78))
			end
		elseif I<=449 then
			Mon="Fishman Commando"; MonFarm="Fishman Commando"; Qdata=2; Qname="FishmanQuest"
			PosQ=CFrame.new(61122,18,1567); PosM=CFrame.new(61866,55,1655)
			if _G.FarmLevelActive and (PosQ.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>10000 then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(61163.85,11.67,1819.78))
			end
		elseif I<=474 then
			Mon="God's Guard"; MonFarm="God's Guard"; Qdata=1; Qname="SkyExp1Quest"
			PosQ=CFrame.new(-4720,846,-1951); PosM=CFrame.new(-4720,846,-1951)
			if _G.FarmLevelActive and (PosQ.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>10000 then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-4607.82,872.54,-1667.55))
			end
		elseif I<=524 then
			Mon="Shanda"; MonFarm="Shanda"; Qdata=2; Qname="SkyExp1Quest"
			PosQ=CFrame.new(-7861,5545,-381); PosM=CFrame.new(-7741,5580,-395)
			if _G.FarmLevelActive and (PosQ.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>10000 then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-7894.61,5547.14,-380.29))
			end
		elseif I<=549 then
			Mon="Royal Squad"; MonFarm="Royal Squad"; Qdata=1; Qname="SkyExp2Quest"
			PosQ=CFrame.new(-7903,5636,-1412); PosM=CFrame.new(-7727,5650,-1410)
		elseif I<=624 then
			Mon="Royal Soldier"; MonFarm="Royal Soldier"; Qdata=2; Qname="SkyExp2Quest"
			PosQ=CFrame.new(-7903,5636,-1412); PosM=CFrame.new(-7894,5640,-1629)
		elseif I<=649 then
			Mon="Galley Pirate"; MonFarm="Galley Pirate"; Qdata=1; Qname="FountainQuest"
			PosQ=CFrame.new(5258,39,4052); PosM=CFrame.new(5391,70,4023)
		else
			Mon="Galley Captain"; MonFarm="Galley Captain"; Qdata=2; Qname="FountainQuest"
			PosQ=CFrame.new(5258,39,4052); PosM=CFrame.new(5985,70,4790)
		end
		
	elseif World2 then
		if I<=724 then
			Mon="Raider"; MonFarm="Raider"; Qdata=1; Qname="Area1Quest"
			PosQ=CFrame.new(-427,73,1835); PosM=CFrame.new(-614,90,2240)
		elseif I<=774 then
			Mon="Mercenary"; MonFarm="Mercenary"; Qdata=2; Qname="Area1Quest"
			PosQ=CFrame.new(-427,73,1835); PosM=CFrame.new(-867,110,1621)
		elseif I<=874 then
			Mon="Swan Pirate"; MonFarm="Swan Pirate"; Qdata=1; Qname="Area2Quest"
			PosQ=CFrame.new(635,73,919); PosM=CFrame.new(635,73,919)
		elseif I<=899 then
			Mon="Marine Lieutenant"; MonFarm="Marine Lieutenant"; Qdata=1; Qname="MarineQuest3"
			PosQ=CFrame.new(-2441,73,-3219); PosM=CFrame.new(-2552,110,-3050)
		elseif I<=949 then
			Mon="Marine Captain"; MonFarm="Marine Captain"; Qdata=2; Qname="MarineQuest3"
			PosQ=CFrame.new(-2441,73,-3219); PosM=CFrame.new(-1695,110,-3299)
		elseif I<=974 then
			Mon="Zombie"; MonFarm="Zombie"; Qdata=1; Qname="ZombieQuest"
			PosQ=CFrame.new(-5495,48,-794); PosM=CFrame.new(-5715,90,-917)
		elseif I<=999 then
			Mon="Vampire"; MonFarm="Vampire"; Qdata=2; Qname="ZombieQuest"
			PosQ=CFrame.new(-5495,48,-794); PosM=CFrame.new(-6027,50,-1130)
		elseif I<=1049 then
			Mon="Snow Trooper"; MonFarm="Snow Trooper"; Qdata=1; Qname="SnowMountainQuest"
			PosQ=CFrame.new(607,401,-5371); PosM=CFrame.new(445,440,-5175)
		elseif I<=1099 then
			Mon="Winter Warrior"; MonFarm="Winter Warrior"; Qdata=2; Qname="SnowMountainQuest"
			PosQ=CFrame.new(607,401,-5371); PosM=CFrame.new(1224,460,-5332)
		elseif I<=1124 then
			Mon="Lab Subordinate"; MonFarm="Lab Subordinate"; Qdata=1; Qname="IceSideQuest"
			PosQ=CFrame.new(-6061,16,-4904); PosM=CFrame.new(-5941,50,-4322)
		elseif I<=1174 then
			Mon="Horned Warrior"; MonFarm="Horned Warrior"; Qdata=2; Qname="IceSideQuest"
			PosQ=CFrame.new(-6061,16,-4904); PosM=CFrame.new(-6306,50,-5752)
		elseif I<=1199 then
			Mon="Magma Ninja"; MonFarm="Magma Ninja"; Qdata=1; Qname="FireSideQuest"
			PosQ=CFrame.new(-5430,16,-5298); PosM=CFrame.new(-5233,60,-6227)
		elseif I<=1249 then
			Mon="Lava Pirate"; MonFarm="Lava Pirate"; Qdata=2; Qname="FireSideQuest"
			PosQ=CFrame.new(-5430,16,-5298); PosM=CFrame.new(-4955,60,-4836)
		elseif I<=1274 then
			Mon="Ship Deckhand"; MonFarm="Ship Deckhand"; Qdata=1; Qname="ShipQuest1"
			PosQ=CFrame.new(1037,125,32911); PosM=CFrame.new(1212,150,33059)
			if _G.FarmLevelActive and (PosQ.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>500 then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21,126.97,32852.83))
			end
		elseif I<=1299 then
			Mon="Ship Engineer"; MonFarm="Ship Engineer"; Qdata=2; Qname="ShipQuest1"
			PosQ=CFrame.new(1037,125,32911); PosM=CFrame.new(919,43,32779)
			if _G.FarmLevelActive and (PosQ.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>500 then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21,126.97,32852.83))
			end
		elseif I<=1324 then
			Mon="Ship Steward"; MonFarm="Ship Steward"; Qdata=1; Qname="ShipQuest2"
			PosQ=CFrame.new(968,125,33244); PosM=CFrame.new(919,129,33436)
			if _G.FarmLevelActive and (PosQ.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>500 then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21,126.97,32852.83))
			end
		elseif I<=1349 then
			Mon="Ship Officer"; MonFarm="Ship Officer"; Qdata=2; Qname="ShipQuest2"
			PosQ=CFrame.new(968,125,33244); PosM=CFrame.new(1036,181,33315)
			if _G.FarmLevelActive and (PosQ.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>500 then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21,126.97,32852.83))
			end
		elseif I<=1374 then
			Mon="Arctic Warrior"; MonFarm="Arctic Warrior"; Qdata=1; Qname="FrostQuest"
			PosQ=CFrame.new(5667,26,-6486); PosM=CFrame.new(5966,62,-6179)
		elseif I<=1424 then
			Mon="Snow Lurker"; MonFarm="Snow Lurker"; Qdata=2; Qname="FrostQuest"
			PosQ=CFrame.new(5667,26,-6486); PosM=CFrame.new(5407,69,-6880)
		elseif I<=1449 then
			Mon="Sea Soldier"; MonFarm="Sea Soldier"; Qdata=1; Qname="ForgottenQuest"
			PosQ=CFrame.new(-3054,235,-10142); PosM=CFrame.new(-3028,64,-9775)
		else
			Mon="Water Fighter"; MonFarm="Water Fighter"; Qdata=2; Qname="ForgottenQuest"
			PosQ=CFrame.new(-3054,235,-10142); PosM=CFrame.new(-3352,285,-10534)
		end
		
	elseif World3 then
		if I<=1524 then
			Mon="Pirate Millionaire"; MonFarm="Pirate Millionaire"; Qdata=1; Qname="PiratePortQuest"
			PosQ=CFrame.new(-290,42,5581); PosM=CFrame.new(-245,47,5584)
		elseif I<=1574 then
			Mon="Pistol Billionaire"; MonFarm="Pistol Billionaire"; Qdata=2; Qname="PiratePortQuest"
			PosQ=CFrame.new(-290,42,5581); PosM=CFrame.new(-187,86,6013)
		elseif I<=1599 then
			Mon="Dragon Crew Warrior"; MonFarm="Dragon Crew Warrior"; Qdata=1; Qname="AmazonQuest"
			PosQ=CFrame.new(5832,51,-1101); PosM=CFrame.new(6141,51,-1340)
		elseif I<=1624 then
			Mon="Dragon Crew Archer"; MonFarm="Dragon Crew Archer"; Qdata=2; Qname="AmazonQuest"
			PosQ=CFrame.new(5833,51,-1103); PosM=CFrame.new(6616,441,446)
		elseif I<=1649 then
			Mon="Female Islander"; MonFarm="Female Islander"; Qdata=1; Qname="AmazonQuest2"
			PosQ=CFrame.new(5446,601,749); PosM=CFrame.new(4685,735,815)
		elseif I<=1699 then
			Mon="Giant Islander"; MonFarm="Giant Islander"; Qdata=2; Qname="AmazonQuest2"
			PosQ=CFrame.new(5446,601,749); PosM=CFrame.new(4729,590,-36)
		elseif I<=1724 then
			Mon="Marine Commodore"; MonFarm="Marine Commodore"; Qdata=1; Qname="MarineTreeIsland"
			PosQ=CFrame.new(2180,27,-6741); PosM=CFrame.new(2286,73,-7159)
		elseif I<=1774 then
			Mon="Marine Rear Admiral"; MonFarm="Marine Rear Admiral"; Qdata=2; Qname="MarineTreeIsland"
			PosQ=CFrame.new(2179,28,-6740); PosM=CFrame.new(3656,160,-7001)
		elseif I<=1799 then
			Mon="Fishman Raider"; MonFarm="Fishman Raider"; Qdata=1; Qname="DeepForestIsland3"
			PosQ=CFrame.new(-10581,330,-8761); PosM=CFrame.new(-10407,331,-8368)
		elseif I<=1824 then
			Mon="Fishman Captain"; MonFarm="Fishman Captain"; Qdata=2; Qname="DeepForestIsland3"
			PosQ=CFrame.new(-10581,330,-8761); PosM=CFrame.new(-10994,352,-9002)
		elseif I<=1849 then
			Mon="Forest Pirate"; MonFarm="Forest Pirate"; Qdata=1; Qname="DeepForestIsland"
			PosQ=CFrame.new(-13234,331,-7625); PosM=CFrame.new(-13274,332,-7769)
		elseif I<=1899 then
			Mon="Mythological Pirate"; MonFarm="Mythological Pirate"; Qdata=2; Qname="DeepForestIsland"
			PosQ=CFrame.new(-13234,331,-7625); PosM=CFrame.new(-13680,501,-6991)
		elseif I<=1924 then
			Mon="Jungle Pirate"; MonFarm="Jungle Pirate"; Qdata=1; Qname="DeepForestIsland2"
			PosQ=CFrame.new(-12680,389,-9902); PosM=CFrame.new(-12256,331,-10485)
		elseif I<=1974 then
			Mon="Musketeer Pirate"; MonFarm="Musketeer Pirate"; Qdata=2; Qname="DeepForestIsland2"
			PosQ=CFrame.new(-12682,391,-9901); PosM=CFrame.new(-13098,450,-9831)
		elseif I<=1999 then
			Mon="Reborn Skeleton"; MonFarm="Reborn Skeleton"; Qdata=1; Qname="HauntedQuest1"
			PosQ=CFrame.new(-9481,142,5565); PosM=CFrame.new(-8680,190,5852)
		elseif I<=2024 then
			Mon="Living Zombie"; MonFarm="Living Zombie"; Qdata=2; Qname="HauntedQuest1"
			PosQ=CFrame.new(-9481,142,5565); PosM=CFrame.new(-10144,140,5932)
		elseif I<=2049 then
			Mon="Demonic Soul"; MonFarm="Demonic Soul"; Qdata=1; Qname="HauntedQuest2"
			PosQ=CFrame.new(-9515,172,607); PosM=CFrame.new(-9275,210,6166)
		elseif I<=2074 then
			Mon="Posessed Mummy"; MonFarm="Posessed Mummy"; Qdata=2; Qname="HauntedQuest2"
			PosQ=CFrame.new(-9515,172,607); PosM=CFrame.new(-9442,60,6304)
		elseif I<=2099 then
			Mon="Peanut Scout"; MonFarm="Peanut Scout"; Qdata=1; Qname="NutsIslandQuest"
			PosQ=CFrame.new(-2104,38,-10194); PosM=CFrame.new(-1870,100,-10225)
		elseif I<=2124 then
			Mon="Peanut President"; MonFarm="Peanut President"; Qdata=2; Qname="NutsIslandQuest"
			PosQ=CFrame.new(-2104,38,-10194); PosM=CFrame.new(-2005,100,-10585)
		elseif I<=2149 then
			Mon="Ice Cream Chef"; MonFarm="Ice Cream Chef"; Qdata=1; Qname="IceCreamIslandQuest"
			PosQ=CFrame.new(-818,66,-10964); PosM=CFrame.new(-501,100,-10883)
		elseif I<=2199 then
			Mon="Ice Cream Commander"; MonFarm="Ice Cream Commander"; Qdata=2; Qname="IceCreamIslandQuest"
			PosQ=CFrame.new(-818,66,-10964); PosM=CFrame.new(-690,100,-11350)
		elseif I<=2224 then
			Mon="Cookie Crafter"; MonFarm="Cookie Crafter"; Qdata=1; Qname="CakeQuest1"
			PosQ=CFrame.new(-2023,38,-12028); PosM=CFrame.new(-2332,90,-12049)
		elseif I<=2249 then
			Mon="Cake Guard"; MonFarm="Cake Guard"; Qdata=2; Qname="CakeQuest1"
			PosQ=CFrame.new(-2023,38,-12028); PosM=CFrame.new(-1514,90,-12422)
		elseif I<=2274 then
			Mon="Baking Staff"; MonFarm="Baking Staff"; Qdata=1; Qname="CakeQuest2"
			PosQ=CFrame.new(-1931,38,-12840); PosM=CFrame.new(-1930,90,-12963)
		elseif I<=2299 then
			Mon="Head Baker"; MonFarm="Head Baker"; Qdata=2; Qname="CakeQuest2"
			PosQ=CFrame.new(-1931,38,-12840); PosM=CFrame.new(-2123,110,-12777)
		elseif I<=2324 then
			Mon="Cocoa Warrior"; MonFarm="Cocoa Warrior"; Qdata=1; Qname="ChocQuest1"
			PosQ=CFrame.new(235,25,-12199); PosM=CFrame.new(110,80,-12245)
		elseif I<=2349 then
			Mon="Chocolate Bar Battler"; MonFarm="Chocolate Bar Battler"; Qdata=2; Qname="ChocQuest1"
			PosQ=CFrame.new(235,25,-12199); PosM=CFrame.new(579,80,-12413)
		elseif I<=2374 then
			Mon="Sweet Thief"; MonFarm="Sweet Thief"; Qdata=1; Qname="ChocQuest2"
			PosQ=CFrame.new(150,25,-12777); PosM=CFrame.new(-68,80,-12692)
		elseif I<=2399 then
			Mon="Candy Rebel"; MonFarm="Candy Rebel"; Qdata=2; Qname="ChocQuest2"
			PosQ=CFrame.new(150,25,-12777); PosM=CFrame.new(17,80,-12962)
		elseif I<=2424 then
			Mon="Candy Pirate"; MonFarm="Candy Pirate"; Qdata=1; Qname="CandyQuest1"
			PosQ=CFrame.new(-1148,14,-14446); PosM=CFrame.new(-1371,70,-14405)
		elseif I<=2449 then
			Mon="Snow Demon"; MonFarm="Snow Demon"; Qdata=2; Qname="CandyQuest1"
			PosQ=CFrame.new(-1148,14,-14446); PosM=CFrame.new(-836,70,-14326)
		elseif I<=2474 then
			Mon="Isle Outlaw"; MonFarm="Isle Outlaw"; Qdata=1; Qname="TikiQuest1"
			PosQ=CFrame.new(-16547,56,-172); PosM=CFrame.new(-16431,90,-223)
		elseif I<=2499 then
			Mon="Island Boy"; MonFarm="Island Boy"; Qdata=2; Qname="TikiQuest1"
			PosQ=CFrame.new(-16547,56,-172); PosM=CFrame.new(-16668,70,-243)
		elseif I<=2524 then
			Mon="Sun-kissed Warrior"; MonFarm="Sun-kissed Warrior"; Qdata=1; Qname="TikiQuest2"
			PosQ=CFrame.new(-16540,56,1051); PosM=CFrame.new(-16345,80,1004)
		elseif I<=2549 then
			Mon="Isle Champion"; MonFarm="Isle Champion"; Qdata=2; Qname="TikiQuest2"
			PosQ=CFrame.new(-16540,56,1051); PosM=CFrame.new(-16634,85,1106)
		elseif I<=2574 then
			Mon="Serpent Hunter"; MonFarm="Serpent Hunter"; Qdata=1; Qname="TikiQuest3"
			PosQ=CFrame.new(-16665,105,1580)
			PosM=CFrame.new(-16542.4824,146.675156,1529.61401,-0.999948919,1.0729811e-8,0.0101067368,1.0128324e-8,1,-5.9564663e-8,-0.0101067368,-5.9459257e-8,-0.999948919)
		elseif I<=2599 then
			Mon="Skull Slayer"; MonFarm="Skull Slayer"; Qdata=2; Qname="TikiQuest3"
			PosQ=CFrame.new(-16665,105,1580)
			PosM=CFrame.new(-16849.9336,147.005066,1640.88354,0.470148534,0.491874039,-0.732816696,1.72165e-8,0.83030504,0.55730921,0.882587314,-0.262018114,0.390366673)
		elseif I<=2624 then
			Mon="Reef Bandit"; MonFarm="Reef Bandit"; Qdata=1; Qname="SubmergedQuest1"
			PosQ=CFrame.new(10882.264,-2086.322,10034.226)
			PosM=CFrame.new(10736.6191,-2087.8439,9338.4882)
		elseif I<=2649 then
			Mon="Coral Pirate"; MonFarm="Coral Pirate"; Qdata=2; Qname="SubmergedQuest1"
			PosQ=CFrame.new(10882.264,-2086.322,10034.226)
			PosM=CFrame.new(10965.1025,-2158.8842,9177.2597)
		elseif I<=2674 then
			Mon="Sea Chanter"; MonFarm="Sea Chanter"; Qdata=1; Qname="SubmergedQuest2"
			PosQ=CFrame.new(10882.264,-2086.322,10034.226)
			PosM=CFrame.new(10621.0342,-2087.8440,10102.0332)
		elseif I<=2699 then
			Mon="Ocean Prophet"; MonFarm="Ocean Prophet"; Qdata=2; Qname="SubmergedQuest2"
			PosQ=CFrame.new(10882.264,-2086.322,10034.226)
			PosM=CFrame.new(11056.1445,-2001.6717,10117.4493)
		elseif I<=2724 then
			Mon="High Disciple"; MonFarm="High Disciple"; Qdata=1; Qname="SubmergedQuest3"
			PosQ=CFrame.new(9636.52441,-1992.19507,9609.52832)
			PosM=CFrame.new(9828.087890625,-1940.908935546875,9693.0634765625)
		else
			Mon="Grand Devotee"; MonFarm="Grand Devotee"; Qdata=2; Qname="SubmergedQuest3"
			PosQ=CFrame.new(9636.52441,-1992.19507,9609.52832)
			PosM=CFrame.new(9557.5849609375,-1928.0404052734375,9859.1826171875)
		end
	end
end

-- ============================================================
-- HÀM ATTACK (KHÔNG BỊ ĐẨY QUÁI)
-- ============================================================
function AttackMob(mob)
    if not mob or not mob.Parent then return end
    local hum = mob:FindFirstChild("Humanoid")
    local hrp = mob:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp or hum.Health <= 0 then return end
    
    pcall(function()
        hum.WalkSpeed = 0
        hrp.CanCollide = false
        hrp.Size = Vector3.new(1, 1, 1)
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end)
    
    local head = mob:FindFirstChild("Head") or hrp
    if head then
        pcall(function()
            game:GetService("ReplicatedStorage").Modules.Net["RE/RegisterAttack"]:FireServer()
            game:GetService("ReplicatedStorage").Modules.Net["RE/RegisterHit"]:FireServer(head, {})
        end)
    end
end

-- ============================================================
-- GOM QUÁI (TỐI ĐA 3 CON)
-- ============================================================
local function BringEnemies(targetPos)
    if not _G.BringMob then return end
    local plr = game.Players.LocalPlayer
    local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    local count = 0
    local maxMobs = 3
    local bringRange = _G.BringRange or 235
    
    for _, mob in pairs(workspace.Enemies:GetChildren()) do
        if count >= maxMobs then break end
        local hum = mob:FindFirstChild("Humanoid")
        local root = mob:FindFirstChild("HumanoidRootPart")
        if not hum or not root or hum.Health <= 0 then continue end
        
        local dist = (root.Position - hrp.Position).Magnitude
        if dist > bringRange then continue end
        if dist < 8 then continue end
        
        count = count + 1
        pcall(function()
            hum.WalkSpeed = 0
            root.CanCollide = false
            root.Size = Vector3.new(1, 1, 1)
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            root.CFrame = CFrame.new(hrp.Position.X, root.Position.Y, hrp.Position.Z)
        end)
    end
end

-- ============================================================
-- FARM LOOP CHÍNH
-- ============================================================
task.spawn(function()
    while true do
        task.wait(0.3)
        if not _G.FarmLevelActive then 
            task.wait(0.5)
            continue 
        end
        
        pcall(function()
            local plr = game.Players.LocalPlayer
            local char = plr.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            local lv = plr.Data.Level.Value
            
            if lv >= 2800 then
                _G.FarmLevelActive = false
                farmCheck:SetState(false)
                print("🎉 Đã đạt level 2800!")
                return
            end
            
            CheckQuest()
            
            -- Kiểm tra quest
            local questVisible = false
            pcall(function() questVisible = plr.PlayerGui.Main.Quest.Visible end)
            
            if not questVisible then
                TweenPlayer(PosQ)
                task.wait(0.5)
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StartQuest", Qname, Qdata)
                end)
                return               
            end
                        -- Tìm quái gần nhất
            local target = nil
            local minDist = math.huge
            
            for _, mob in pairs(workspace.Enemies:GetChildren()) do
                if mob.Name == MonFarm and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 and mob:FindFirstChild("HumanoidRootPart") then
                    local dist = (mob.HumanoidRootPart.Position - hrp.Position).Magnitude
                    if dist < minDist then
                        minDist = dist
                        target = mob
                    end
                end
            end
            
            if target then
                -- Di chuyển đến quái
                if minDist > 8 then
                    TweenPlayer(target.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0))
                end
                
                -- Auto Haki
                if _G.AutoHaki then
                    AutoHaki()
                end
                
                -- Equip weapon
                EquipWeapon("Melee")
                
                -- Attack quái (không bị đẩy)
                AttackMob(target)
                
                -- Gom quái (tối đa 3 con)
                if _G.BringMob then
                    BringEnemies(hrp.Position)
                end
            else
                -- Không có quái, teleport đến điểm spawn
                TweenPlayer(PosM)
            end
        end)
    end
end)

-- ==================== SỰ KIỆN BẬT TẮT MENU ====================
if toggleBtn then
    toggleBtn.MouseButton1Click:Connect(function()
        mainGui.Enabled = not mainGui.Enabled
        if mainGui.Enabled then
            TweenService:Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
                Size = UDim2.new(0, workspace.CurrentCamera.ViewportSize.X * 0.85, 0, workspace.CurrentCamera.ViewportSize.Y * 0.8)
            }):Play()
        end
    end)
end

makeDraggable(header, mainFrame)

mainGui.Enabled = true
mainGui.DisplayOrder = 999

print("========================================")
print("✅ Banana Cat Hub loaded successfully!")
print("🟡 Click the gold icon to toggle menu!")
print("🟢 Check 'Bật Farm Level' để bắt đầu farm!")
print("========================================")
            
   