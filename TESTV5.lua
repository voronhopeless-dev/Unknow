local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local old = game:GetService("CoreGui"):FindFirstChild("MyMenu")
if old then old:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MyMenu"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = game:GetService("CoreGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 275, 0, 250)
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

local tabsFrame = Instance.new("Frame")
tabsFrame.Size = UDim2.new(1, -62, 0, 26)
tabsFrame.Position = UDim2.new(0, 6, 0, 2)
tabsFrame.BackgroundTransparency = 1
tabsFrame.Parent = topBar

local tabsLayout = Instance.new("UIListLayout")
tabsLayout.FillDirection = Enum.FillDirection.Horizontal
tabsLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabsLayout.Padding = UDim.new(0, 4)
tabsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
tabsLayout.Parent = tabsFrame

local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, -12, 1, -36)
contentFrame.Position = UDim2.new(0, 6, 0, 32)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.Position = UDim2.new(1, -26, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)

local collapseBtn = Instance.new("TextButton")
collapseBtn.Size = UDim2.new(0, 22, 0, 22)
collapseBtn.Position = UDim2.new(1, -52, 0, 4)
collapseBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
collapseBtn.Text = "-"
collapseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
collapseBtn.Font = Enum.Font.GothamBold
collapseBtn.TextSize = 14
collapseBtn.Parent = topBar
Instance.new("UICorner", collapseBtn).CornerRadius = UDim.new(0, 4)

local pages = {}
local currentPage = nil
local tabButtons = {}

local function ShowPage(name)
    for n, page in pairs(pages) do
        page.Visible = (n == name)
    end
    for n, btn in pairs(tabButtons) do
        if n == name then
            btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
            btn.TextColor3 = Color3.fromRGB(150, 150, 150)
        end
    end
    currentPage = name
end

local function AddTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 70, 0, 22)
    btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(150, 150, 150)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.Parent = tabsFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    tabButtons[name] = btn

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = contentFrame

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 4)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    pages[name] = page

    btn.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)

    return page
end

local function AddToggle(page, text, defaultState, callback)
    local state = defaultState or false
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 28)
    container.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    container.Parent = page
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

local function AddSlider(page, text, min, max, default, callback)
    local value = default or min
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 42)
    container.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    container.Parent = page
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -40, 0, 16)
    label.Position = UDim2.new(0, 6, 0, 2)
    label.BackgroundTransparency = 1
    label.Text = text .. ": " .. value
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -16, 0, 6)
    bar.Position = UDim2.new(0, 8, 0, 26)
    bar.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    bar.Parent = container
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    fill.BorderSizePixel = 0
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.Position = UDim2.new((value - min) / (max - min), -6, 0.5, -6)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.Parent = bar
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function update(input)
        local relX = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * relX)
        fill.Size = UDim2.new(relX, 0, 1, 0)
        knob.Position = UDim2.new(relX, -6, 0.5, -6)
        label.Text = text .. ": " .. val
        value = val
        if callback then callback(val) end
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input)
        end
    end)
    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local MainPage = AddTab("Main")
local VisualPage = AddTab("Visual")
local HelpPage = AddTab("Help")

local noclipEnabled = false
local noclipConn = nil

local function StartNoclip()
    if noclipConn then return end
    noclipConn = RunService.Stepped:Connect(function()
        if not noclipEnabled then return end
        local char = LocalPlayer.Character
        if not char then return end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end)
end

local function StopNoclip()
    if noclipConn then
        noclipConn:Disconnect()
        noclipConn = nil
    end
    local char = LocalPlayer.Character
    if char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end

AddToggle(MainPage, "Noclip", false, function(state)
    noclipEnabled = state
    if state then StartNoclip() else StopNoclip() end
end)

AddSlider(MainPage, "Speed", 16, 200, 16, function(val)
    local char = LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = val
        end
    end
end)

local jumpPowerEnabled = false
local jumpPowerValue = 50

AddToggle(MainPage, "JumpPower", false, function(state)
    jumpPowerEnabled = state
    local char = LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.UseJumpPower = true
            humanoid.JumpPower = state and jumpPowerValue or 50
        end
    end
end)

AddSlider(MainPage, "JumpPower Value", 50, 300, 50, function(val)
    jumpPowerValue = val
    if jumpPowerEnabled then
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.UseJumpPower = true
                humanoid.JumpPower = val
            end
        end
    end
end)

local infiniteJumpEnabled = false
local infiniteJumpConn = nil

local function StartInfiniteJump()
    if infiniteJumpConn then return end
    infiniteJumpConn = UserInputService.JumpRequest:Connect(function()
        if not infiniteJumpEnabled then return end
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.Jump = true
            end
        end
    end)
end

local function StopInfiniteJump()
    if infiniteJumpConn then
        infiniteJumpConn:Disconnect()
        infiniteJumpConn = nil
    end
end

AddToggle(MainPage, "Infinite Jump", false, function(state)
    infiniteJumpEnabled = state
    if state then StartInfiniteJump() else StopInfiniteJump() end
end)

local hitboxEnabled = false
local hitboxSize = 1
local hitboxConn = nil
local hitboxOriginalSizes = {}

local function ApplyHitbox()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                if not hitboxOriginalSizes[head] then
                    hitboxOriginalSizes[head] = head.Size
                end
                local s = hitboxSize
                head.Size = hitboxOriginalSizes[head] * s
            end
        end
    end
end

local function ResetHitbox()
    for part, size in pairs(hitboxOriginalSizes) do
        if part and part.Parent then
            part.Size = size
        end
    end
    hitboxOriginalSizes = {}
end

AddToggle(MainPage, "Hitbox Head", false, function(state)
    hitboxEnabled = state
    if state then
        if hitboxConn then hitboxConn:Disconnect() end
        hitboxConn = RunService.Heartbeat:Connect(function()
            if hitboxEnabled then ApplyHitbox() end
        end)
    else
        if hitboxConn then
            hitboxConn:Disconnect()
            hitboxConn = nil
        end
        ResetHitbox()
    end
end)

AddSlider(MainPage, "Hitbox Size", 1, 10, 1, function(val)
    hitboxSize = val
    if hitboxEnabled then
        ResetHitbox()
        ApplyHitbox()
    end
end)

local spinEnabled = false
local spinSpeed = 10
local spinConn = nil

local function StartSpin()
    if spinConn then return end
    spinConn = RunService.RenderStepped:Connect(function()
        if not spinEnabled then return end
        local char = LocalPlayer.Character
        if char then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(spinSpeed), 0)
            end
        end
    end)
end

local function StopSpin()
    if spinConn then
        spinConn:Disconnect()
        spinConn = nil
    end
end

AddToggle(MainPage, "Spin", false, function(state)
    spinEnabled = state
    if state then StartSpin() else StopSpin() end
end)

AddSlider(MainPage, "Spin Speed", 1, 100, 10, function(val)
    spinSpeed = val
end)

local origLighting = {
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    GlobalShadows = Lighting.GlobalShadows,
    FogEnd = Lighting.FogEnd,
    FogStart = Lighting.FogStart,
    FogColor = Lighting.FogColor
}

AddToggle(VisualPage, "Fullbright", false, function(state)
    if state then
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        Lighting.Brightness = 2
        Lighting.ClockTime = 12
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
        Lighting.FogStart = 0
    else
        Lighting.Ambient = origLighting.Ambient
        Lighting.OutdoorAmbient = origLighting.OutdoorAmbient
        Lighting.Brightness = origLighting.Brightness
        Lighting.ClockTime = origLighting.ClockTime
        Lighting.GlobalShadows = origLighting.GlobalShadows
        Lighting.FogEnd = origLighting.FogEnd
        Lighting.FogStart = origLighting.FogStart
    end
end)

AddToggle(VisualPage, "No Fog", false, function(state)
    if state then
        Lighting.FogEnd = 1000000
        Lighting.FogStart = 0
        Lighting.FogColor = Color3.fromRGB(255, 255, 255)
    else
        Lighting.FogEnd = origLighting.FogEnd
        Lighting.FogStart = origLighting.FogStart
        Lighting.FogColor = origLighting.FogColor
    end
end)

AddToggle(VisualPage, "No Shadows", false, function(state)
    if state then
        Lighting.GlobalShadows = false
        Lighting.ShadowSoftness = 0
    else
        Lighting.GlobalShadows = origLighting.GlobalShadows
    end
end)

local espEnabled = false
local espHighlights = {}
local espHealthBars = {}

local function createESP(plr)
    if plr == LocalPlayer or not plr.Character then return end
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

local function createHealthESP(plr)
    if plr == LocalPlayer or not plr.Character then return end
    local head = plr.Character:FindFirstChild("Head")
    if not head then return end
    if espHealthBars[plr] then espHealthBars[plr]:Destroy() end

    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 100, 0, 20)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = head

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 12
    label.Font = Enum.Font.GothamBold
    label.TextStrokeTransparency = 0.5
    label.Text = plr.Name
    label.Parent = billboard

    espHealthBars[plr] = billboard
end

local function removeESP(plr)
    if espHighlights[plr] then
        espHighlights[plr]:Destroy()
        espHighlights[plr] = nil
    end
    if espHealthBars[plr] then
        espHealthBars[plr]:Destroy()
        espHealthBars[plr] = nil
    end
end

local function refreshESP()
    if not espEnabled then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            createESP(p)
        end
    end
end

AddToggle(VisualPage, "ESP Players", false, function(state)
    espEnabled = state
    if state then
        refreshESP()
    else
        for _, hl in pairs(espHighlights) do
            if hl then hl:Destroy() end
        end
        espHighlights = {}
    end
end)

local boxEspEnabled = false
local boxEspFrames = {}

local function createBoxESP(plr)
    if plr == LocalPlayer or not plr.Character then return end
    if boxEspFrames[plr] then boxEspFrames[plr]:Destroy() end

    local cam = workspace.CurrentCamera
    local frame = Instance.new("Frame")
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.Visible = true
    frame.Parent = screenGui

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 0, 0)
    stroke.Thickness = 1.5
    stroke.Parent = frame

    boxEspFrames[plr] = frame
end

local function removeBoxESP(plr)
    if boxEspFrames[plr] then
        boxEspFrames[plr]:Destroy()
        boxEspFrames[plr] = nil
    end
end

RunService.RenderStepped:Connect(function()
    if not boxEspEnabled then return end
    local cam = workspace.CurrentCamera
    if not cam then return end

    for plr, frame in pairs(boxEspFrames) do
        local char = plr.Character
        if char then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local head = char:FindFirstChild("Head")
            if hrp and head then
                local hrpPos, hrpOnScreen = cam:WorldToViewportPoint(hrp.Position)
                local headPos, headOnScreen = cam:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))

                if hrpOnScreen and headOnScreen then
                    local height = math.abs(headPos.Y - hrpPos.Y) * 2.5
                    local width = height * 0.6
                    frame.Size = UDim2.new(0, width, 0, height)
                    frame.Position = UDim2.new(0, hrpPos.X - width / 2, 0, headPos.Y - height * 0.1)
                    frame.Visible = true
                else
                    frame.Visible = false
                end
            else
                frame.Visible = false
            end
        else
            frame.Visible = false
        end
    end
end)

AddToggle(VisualPage, "Box ESP Player", false, function(state)
    boxEspEnabled = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                createBoxESP(p)
            end
        end
    else
        for _, f in pairs(boxEspFrames) do
            if f then f:Destroy() end
        end
        boxEspFrames = {}
    end
end)

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if espEnabled then createESP(plr) end
        if healthEspEnabled then createHealthESP(plr) end
        if boxEspEnabled then createBoxESP(plr) end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    removeESP(plr)
    removeBoxESP(plr)
end)

local healthEspEnabled = false

AddToggle(VisualPage, "ESP Health Player", false, function(state)
    healthEspEnabled = state
    if state then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                createHealthESP(p)
            end
        end
    else
        for _, b in pairs(espHealthBars) do
            if b then b:Destroy() end
        end
        espHealthBars = {}
    end
end)

local npcEspEnabled = false
local npcEspHighlights = {}
local npcHealthBars = {}

local function createNpcESP(model)
    if not model:IsA("Model") then return end
    if npcEspHighlights[model] then return end
    if Players:GetPlayerFromCharacter(model) then return end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local hl = Instance.new("Highlight")
    hl.Adornee = model
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillColor = Color3.fromRGB(255, 140, 0)
    hl.FillTransparency = 0.5
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.OutlineTransparency = 0
    hl.Parent = model
    npcEspHighlights[model] = hl
end

local function createNpcHealthESP(model)
    if not model:IsA("Model") then return end
    if npcHealthBars[model] then return end
    if Players:GetPlayerFromCharacter(model) then return end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local head = model:FindFirstChild("Head") or model.PrimaryPart
    if not head then return end

    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 100, 0, 20)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = head

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 180, 80)
    label.TextSize = 12
    label.Font = Enum.Font.GothamBold
    label.TextStrokeTransparency = 0.5
    label.Text = "[NPC] " .. model.Name
    label.Parent = billboard

    npcHealthBars[model] = billboard
end

local function removeNpcESP(model)
    if npcEspHighlights[model] then
        npcEspHighlights[model]:Destroy()
        npcEspHighlights[model] = nil
    end
    if npcHealthBars[model] then
        npcHealthBars[model]:Destroy()
        npcHealthBars[model] = nil
    end
end

local function scanNpcs()
    if not npcEspEnabled then return end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
            if not Players:GetPlayerFromCharacter(obj) then
                createNpcESP(obj)
            end
        end
    end
end

AddToggle(VisualPage, "NPC ESP", false, function(state)
    npcEspEnabled = state
    if state then
        scanNpcs()
    else
        for _, hl in pairs(npcEspHighlights) do
            if hl then hl:Destroy() end
        end
        npcEspHighlights = {}
    end
end)

local npcHealthEspEnabled = false

AddToggle(VisualPage, "ESP Health NPC", false, function(state)
    npcHealthEspEnabled = state
    if state then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
                createNpcHealthESP(obj)
            end
        end
    else
        for _, b in pairs(npcHealthBars) do
            if b then b:Destroy() end
        end
        npcHealthBars = {}
    end
end)

workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("Model") then
        task.wait(0.3)
        if obj.Parent and obj:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
            if npcEspEnabled then createNpcESP(obj) end
            if npcHealthEspEnabled then createNpcHealthESP(obj) end
        end
    end
end)

workspace.DescendantRemoving:Connect(function(obj)
    if npcEspHighlights[obj] or npcHealthBars[obj] then
        removeNpcESP(obj)
    end
end)

local stretchConn = nil
local stretchResolution = 0.80

AddToggle(VisualPage, "Screen Stretch", false, function(state)
    if state then
        if stretchConn then stretchConn:Disconnect() end
        stretchConn = RunService.RenderStepped:Connect(function()
            local cam = workspace.CurrentCamera
            if cam then
                cam.CFrame = cam.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, stretchResolution, 0, 0, 0, 1)
            end
        end)
    else
        if stretchConn then
            stretchConn:Disconnect()
            stretchConn = nil
        end
    end
end)

local antiFlingConn = nil
AddToggle(HelpPage, "Anti-Fling", false, function(state)
    if state then
        antiFlingConn = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local hrp = char.HumanoidRootPart
                if hrp.AssemblyAngularVelocity.Magnitude > 50 or hrp.AssemblyLinearVelocity.Magnitude > 100 then
                    hrp.AssemblyAngularVelocity = Vector3.zero
                    hrp.AssemblyLinearVelocity = Vector3.zero
                end
            end
        end)
    else
        if antiFlingConn then
            antiFlingConn:Disconnect()
            antiFlingConn = nil
        end
    end
end)

local antiBangEnabled = false
local antiBangAnimConn = nil
local antiBangWeldConn = nil

local function StartAntiBang()
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
    if not animator then return end

    antiBangAnimConn = animator.AnimationPlayed:Connect(function(track)
        if not antiBangEnabled then return end
        local name = track.Animation.Name:lower()
        local badWords = {"bang", "sex", "rape", "fuck", "kiss", "ride", "suck"}
        for _, word in ipairs(badWords) do
            if name:find(word) then
                track:Stop()
                break
            end
        end
    end)

    antiBangWeldConn = RunService.Heartbeat:Connect(function()
        if not antiBangEnabled then return end
        local c = LocalPlayer.Character
        if not c then return end
        for _, v in ipairs(c:GetDescendants()) do
            if (v:IsA("WeldConstraint") or v:IsA("Weld")) then
                if v.Part0 and v.Part1 then
                    local p0 = v.Part0.Parent
                    local p1 = v.Part1.Parent
                    if p0 ~= c and p1 ~= c then
                        v:Destroy()
                    end
                end
            end
        end
    end)
end

local function StopAntiBang()
    if antiBangAnimConn then antiBangAnimConn:Disconnect() antiBangAnimConn = nil end
    if antiBangWeldConn then antiBangWeldConn:Disconnect() antiBangWeldConn = nil end
end

AddToggle(HelpPage, "Anti-Bang", false, function(state)
    antiBangEnabled = state
    if state then StartAntiBang() else StopAntiBang() end
end)

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if antiBangEnabled then
        StopAntiBang()
        StartAntiBang()
    end
end)

local antiAfkEnabled = false
local antiAfkConn = nil

local function StartAntiAFK()
    if antiAfkConn then antiAfkConn:Disconnect() end
    antiAfkConn = LocalPlayer.Idled:Connect(function()
        if not antiAfkEnabled then return end
        local vu = game:GetService("VirtualUser")
        vu:CaptureController()
        vu:ClickButton2(Vector2.new())
    end)
end

AddToggle(HelpPage, "Anti-AFK", false, function(state)
    antiAfkEnabled = state
    if state then
        StartAntiAFK()
    else
        if antiAfkConn then
            antiAfkConn:Disconnect()
            antiAfkConn = nil
        end
    end
end)

local antiVoidEnabled = false
local antiVoidConn = nil
local lastSafePos = Vector3.new(0, 50, 0)

AddToggle(HelpPage, "Anti-Void", false, function(state)
    antiVoidEnabled = state
    if state then
        if antiVoidConn then antiVoidConn:Disconnect() end
        antiVoidConn = RunService.Heartbeat:Connect(function()
            if not antiVoidEnabled then return end
            local char = LocalPlayer.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if not hrp or not humanoid then return end

            if humanoid.FloorMaterial ~= Enum.Material.Air then
                lastSafePos = hrp.Position
            end

            if hrp.Position.Y < -100 then
                hrp.CFrame = CFrame.new(lastSafePos + Vector3.new(0, 5, 0))
            end
        end)
    else
        if antiVoidConn then
            antiVoidConn:Disconnect()
            antiVoidConn = nil
        end
    end
end)

local antiBlindEnabled = false
local antiBlindConn = nil

local function StartAntiBlind()
    if antiBlindConn then antiBlindConn:Disconnect() end
    antiBlindConn = RunService.Heartbeat:Connect(function()
        if not antiBlindEnabled then return end
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ImageLabel") or obj:IsA("Frame") or obj:IsA("TextLabel") then
                if obj.Visible and obj.BackgroundTransparency < 1 then
                    if obj.Name:lower():find("blind") or obj.Name:lower():find("flash") then
                        obj.Visible = false
                    end
                end
            end
        end
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ColorCorrectionEffect") then
                obj.Brightness = 0
                obj.Contrast = 0
                obj.Saturation = 0
            end
        end
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
                if obj.Brightness > 5 then
                    obj.Brightness = 1
                end
            end
        end
    end)
end

local function StopAntiBlind()
    if antiBlindConn then
        antiBlindConn:Disconnect()
        antiBlindConn = nil
    end
end

AddToggle(HelpPage, "Anti-Blind", false, function(state)
    antiBlindEnabled = state
    if state then StartAntiBlind() else StopAntiBlind() end
end)

ShowPage("Main")

local floatBtn = Instance.new("TextButton")
floatBtn.Size = UDim2.new(0, 40, 0, 40)
floatBtn.Position = UDim2.new(0, 15, 0, 15)
floatBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
floatBtn.BorderSizePixel = 0
floatBtn.Text = "×"
floatBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
floatBtn.Font = Enum.Font.GothamBold
floatBtn.TextSize = 20
floatBtn.Active = true
floatBtn.Parent = screenGui
Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(0, 8)

local isMenuOpen = true
local isCollapsed = false
local FULL_SIZE = UDim2.new(0, 275, 0, 250)
local STRIP_SIZE = UDim2.new(0, 275, 0, 30)

local function SetMenuOpen(open)
    isMenuOpen = open
    mainFrame.Visible = open
    if open then
        mainFrame.Size = FULL_SIZE
        contentFrame.Visible = true
        collapseBtn.Text = "-"
        isCollapsed = false
    end
end

local function SetCollapsed(collapsed)
    isCollapsed = collapsed
    if collapsed then
        mainFrame.Size = STRIP_SIZE
        contentFrame.Visible = false
        collapseBtn.Text = "+"
    else
        mainFrame.Size = FULL_SIZE
        contentFrame.Visible = true
        collapseBtn.Text = "-"
    end
end

floatBtn.MouseButton1Click:Connect(function()
    SetMenuOpen(not isMenuOpen)
end)

closeBtn.MouseButton1Click:Connect(function()
    isMenuOpen = false
    mainFrame.Visible = false
end)

collapseBtn.MouseButton1Click:Connect(function()
    SetCollapsed(not isCollapsed)
end)

local dragging = false
local dragInput, dragStart, startPos

topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

topBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local fDrag = false
local fDragStart, fStartPos

floatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        fDrag = true
        fDragStart = input.Position
        fStartPos = floatBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                fDrag = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if fDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - fDragStart
        floatBtn.Position = UDim2.new(fStartPos.X.Scale, fStartPos.X.Offset + delta.X, fStartPos.Y.Scale, fStartPos.Y.Offset + delta.Y)
    end
end)
