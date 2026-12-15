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

local flyEnabled = false
local flySpeed = 50
local flyConn = nil
local flyBV, flyBG = nil, nil

local function StartFly()
    if flyEnabled then return end
    local char = LocalPlayer.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end

    flyEnabled = true
    hum.PlatformStand = true

    flyBV = Instance.new("BodyVelocity")
    flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    flyBV.Velocity = Vector3.zero
    flyBV.Parent = root

    flyBG = Instance.new("BodyGyro")
    flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    flyBG.P = 1e4
    flyBG.D = 100
    flyBG.CFrame = root.CFrame
    flyBG.Parent = root

    flyConn = RunService.RenderStepped:Connect(function()
        if not flyEnabled then return end
        local cam = workspace.CurrentCamera
        if not cam then return end
        local dir = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end
        if dir.Magnitude > 0 then
            dir = dir.Unit * flySpeed
        end
        flyBV.Velocity = dir
        flyBG.CFrame = cam.CFrame
    end)
end

local function StopFly()
    flyEnabled = false
    if flyConn then flyConn:Disconnect() flyConn = nil end
    if flyBV and flyBV.Parent then flyBV:Destroy() end
    if flyBG and flyBG.Parent then flyBG:Destroy() end
    flyBV, flyBG = nil, nil
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
    end
end

AddToggle(MainPage, "Fly", false, function(state)
    if state then StartFly() else StopFly() end
end)

AddSlider(MainPage, "Fly Speed", 10, 300, 50, function(val)
    flySpeed = val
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

local function removeESP(plr)
    if espHighlights[plr] then
        espHighlights[plr]:Destroy()
        espHighlights[plr] = nil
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

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if espEnabled then createESP(plr) end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    removeESP(plr)
end)

task.spawn(function()
    while task.wait(1) do
        if espEnabled then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and not espHighlights[p] then
                    createESP(p)
                end
            end
        end
    end
end)

local npcEspEnabled = false
local npcEspHighlights = {}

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

local function removeNpcESP(model)
    if npcEspHighlights[model] then
        npcEspHighlights[model]:Destroy()
        npcEspHighlights[model] = nil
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

workspace.DescendantAdded:Connect(function(obj)
    if not npcEspEnabled then return end
    if obj:IsA("Model") then
        task.wait(0.3)
        if obj.Parent and obj:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
            createNpcESP(obj)
        end
    end
end)

workspace.DescendantRemoving:Connect(function(obj)
    if npcEspHighlights[obj] then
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
