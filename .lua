local UserInputService = game:GetService("UserInputService")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MyMenu"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = game:GetService("CoreGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 275, 0, 270)
mainFrame.Position = UDim2.new(0, 50, 0, 100)
mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 8)

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 30)
topBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 8)

local tabScroller = Instance.new("ScrollingFrame")
tabScroller.Size = UDim2.new(1, -30, 1, 0)
tabScroller.BackgroundTransparency = 1
tabScroller.BorderSizePixel = 0
tabScroller.ScrollBarThickness = 0
tabScroller.ScrollingDirection = Enum.ScrollingDirection.X
tabScroller.Parent = topBar

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Padding = UDim.new(0, 3)
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
tabLayout.Parent = tabScroller

local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, -12, 1, -36)
contentFrame.Position = UDim2.new(0, 6, 0, 32)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 22, 0, 22)
toggleBtn.Position = UDim2.new(1, -26, 0, 4)
toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
toggleBtn.Text = "-"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 12
toggleBtn.Parent = topBar
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 4)

local isOpen = true
toggleBtn.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    if isOpen then
        game:GetService("TweenService"):Create(mainFrame, TweenInfo.new(0.25), {Size = UDim2.new(0, 275, 0, 270)}):Play()
        contentFrame.Visible = true
        toggleBtn.Text = "-"
    else
        game:GetService("TweenService"):Create(mainFrame, TweenInfo.new(0.25), {Size = UDim2.new(0, 275, 0, 30)}):Play()
        contentFrame.Visible = false
        toggleBtn.Text = "+"
    end
end)

local tabs = {}
local activeTab = nil

local function AddTab(name)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(0, 65, 0, 22)
    tabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    tabBtn.Text = name
    tabBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
    tabBtn.Font = Enum.Font.GothamBold
    tabBtn.TextSize = 10
    tabBtn.Parent = tabScroller
    Instance.new("UICorner", tabBtn).CornerRadius = UDim.new(0, 4)
    
    local tabContent = Instance.new("ScrollingFrame")
    tabContent.Size = UDim2.new(1, 0, 1, 0)
    tabContent.BackgroundTransparency = 1
    tabContent.BorderSizePixel = 0
    tabContent.ScrollBarThickness = 2
    tabContent.CanvasSize = UDim2.new(0, 0, 0, 0)
    tabContent.AutomaticCanvasSize = Enum.AutomaticSize.Y
    tabContent.Visible = false
    tabContent.Parent = contentFrame
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 4)
    layout.Parent = tabContent
    
    local tabData = {Button = tabBtn, Content = tabContent, Order = 0}
    table.insert(tabs, tabData)
    
    tabBtn.MouseButton1Click:Connect(function()
        for _, t in pairs(tabs) do
            t.Content.Visible = false
            t.Button.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            t.Button.TextColor3 = Color3.fromRGB(150, 150, 150)
        end
        tabContent.Visible = true
        tabBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        tabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        activeTab = tabData
    end)
    if not activeTab then
        activeTab = tabData
        tabBtn.MouseButton1Click:Fire()
    end
    return tabData
end

local function AddToggle(tab, text, defaultState, callback)
    tab.Order = tab.Order + 1
    local state = defaultState or false
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 28)
    container.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    container.LayoutOrder = tab.Order
    container.Parent = tab.Content
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 4)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -45, 1, 0)
    label.Position = UDim2.new(0, 6, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 26, 0, 14)
    toggleBtn.Position = UDim2.new(1, -32, 0.5, -7)
    toggleBtn.BackgroundColor3 = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(40, 40, 40)
    toggleBtn.Text = ""
    toggleBtn.Parent = container
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)
    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, 10, 0, 10)
    circle.Position = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)
    circle.BackgroundColor3 = state and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
    circle.Parent = toggleBtn
    Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        game:GetService("TweenService"):Create(toggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(40, 40, 40)}):Play()
        game:GetService("TweenService"):Create(circle, TweenInfo.new(0.2), {
            Position = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5),
            BackgroundColor3 = state and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
        }):Play()
        if callback then callback(state) end
    end)
end

local function AddButton(tab, text, callback)
    tab.Order = tab.Order + 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 28)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(0, 0, 0)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.LayoutOrder = tab.Order
    btn.Parent = tab.Content
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    btn.MouseButton1Click:Connect(callback)
end

local player = game.Players.LocalPlayer
local lighting = game:GetService("Lighting")
local runService = game:GetService("RunService")

local VisualTab = AddTab("Visual")

AddToggle(VisualTab, "Fullbright", false, function(state)
    if state then
        lighting.Ambient = Color3.fromRGB(255, 255, 255)
        lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        lighting.Brightness = 2
    else
        lighting.Ambient = Color3.fromRGB(0, 0, 0)
        lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
        lighting.Brightness = 1
    end
end)

local espEnabled = false
local espHighlights = {}
local function createESP(plr)
    if plr == player or not plr.Character then return end
    if espHighlights[plr] then espHighlights[plr]:Destroy() end
    local hl = Instance.new("Highlight")
    hl.Adornee = plr.Character
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillColor = Color3.fromRGB(255, 0, 0)
    hl.FillTransparency = 0.5
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.OutlineTransparency = 0
    hl.Parent = plr.Character
    espHighlights[plr] = hl
end

AddToggle(VisualTab, "ESP (Players)", false, function(state)
    espEnabled = state
    if state then
        for _, p in pairs(game.Players:GetPlayers()) do createESP(p) end
    else
        for _, hl in pairs(espHighlights) do if hl then hl:Destroy() end end
        espHighlights = {}
    end
end)

local TeleportTab = AddTab("Teleport")

AddButton(TeleportTab, "Give TP Tool", function()
    local backpack = player:FindFirstChild("Backpack")
    if not backpack then return end
    if backpack:FindFirstChild("TP_Tool") then backpack.TP_Tool:Destroy() end
    local tool = Instance.new("Tool")
    tool.Name = "TP_Tool"
    tool.RequiresHandle = false
    tool.CanBeDropped = false
    tool.Activated:Connect(function()
        local char = player.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local hrp = char.HumanoidRootPart
        local cam = workspace.CurrentCamera
        local ray = cam:ScreenPointToRay(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
        local rp = RaycastParams.new()
        rp.FilterDescendantsInstances = {char}
        rp.FilterType = Enum.RaycastFilterType.Exclude
        local res = workspace:Raycast(ray.Origin, ray.Direction * 1000, rp)
        if res then hrp.CFrame = CFrame.new(res.Position + Vector3.new(0, 3, 0))
        else hrp.CFrame = hrp.CFrame + (ray.Direction * 500) end
    end)
    tool.Parent = backpack
end)

local playerList = Instance.new("Frame")
playerList.Size = UDim2.new(1, 0, 0, 130)
playerList.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
playerList.Parent = TeleportTab.Content
Instance.new("UICorner", playerList).CornerRadius = UDim.new(0, 4)
local pScroll = Instance.new("ScrollingFrame")
pScroll.Size = UDim2.new(1, -6, 1, -6)
pScroll.Position = UDim2.new(0, 3, 0, 3)
pScroll.BackgroundTransparency = 1
pScroll.BorderSizePixel = 0
pScroll.ScrollBarThickness = 2
pScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
pScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
pScroll.Parent = playerList
Instance.new("UIListLayout", pScroll).Parent = pScroll

local function updatePlayers()
    for _, v in pairs(pScroll:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= player then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 22)
            btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            btn.Text = p.Name
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.Font = Enum.Font.GothamSemibold
            btn.TextSize = 11
            btn.Parent = pScroll
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 3)
            btn.MouseButton1Click:Connect(function()
                local char = player.Character
                local tc = p.Character
                if char and char:FindFirstChild("HumanoidRootPart") and tc and tc:FindFirstChild("HumanoidRootPart") then
                    char.HumanoidRootPart.CFrame = tc.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                end
            end)
        end
    end
end
updatePlayers()
game.Players.PlayerAdded:Connect(updatePlayers)
game.Players.PlayerRemoving:Connect(updatePlayers)

local TrollTab = AddTab("Troll")

AddButton(TrollTab, "Freeze Self", function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.Anchored = true
    end
end)

AddButton(TrollTab, "Unfreeze Self", function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.Anchored = false
    end
end)

local antiFlingConn = nil
AddToggle(TrollTab, "Anti-Fling", false, function(state)
    if state then
        antiFlingConn = runService.Heartbeat:Connect(function()
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local hrp = char.HumanoidRootPart
                if hrp.AssemblyAngularVelocity.Magnitude > 50 or hrp.AssemblyLinearVelocity.Magnitude > 100 then
                    hrp.AssemblyAngularVelocity = Vector3.zero
                    hrp.AssemblyLinearVelocity = Vector3.zero
                end
            end
        end)
    else
        if antiFlingConn then antiFlingConn:Disconnect() antiFlingConn = nil end
    end
end)

local dragging = false
local dragInput, dragStart, startPos

topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

topBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
