local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer

local GUI = Instance.new("ScreenGui")
GUI.Name = "UniversalMenu"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(520, 360)
Main.Position = UDim2.new(0.5, -260, 0.5, -180)
Main.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = GUI
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 5)
local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(35, 35, 35)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 140, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local Line = Instance.new("Frame")
Line.Size = UDim2.new(0, 1, 1, 0)
Line.Position = UDim2.new(0, 140, 0, 0)
Line.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Line.BorderSizePixel = 0
Line.Parent = Main

local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(155, 45)
Content.Size = UDim2.new(1, -170, 1, -60)
Content.BackgroundTransparency = 1
Content.Parent = Main

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 6)
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Parent = Content

local function Button(name, position)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1, -20, 0, 48)
    B.Position = position
    B.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    B.Text = name
    B.TextColor3 = Color3.fromRGB(240, 240, 240)
    B.TextSize = 17
    B.Font = Enum.Font.GothamMedium
    B.BorderSizePixel = 0
    B.Parent = Sidebar
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 7)
    return B
end

local MainTab = Button("Main", UDim2.fromOffset(10, 55))
local VisualTab = Button("Visual", UDim2.fromOffset(10, 110))
local TeleportTab = Button("Teleport", UDim2.fromOffset(10, 165))
local TrollTab = Button("Troll", UDim2.fromOffset(10, 220))

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35, 35)
Close.Position = UDim2.new(1, -43, 0, 5)
Close.BackgroundTransparency = 1
Close.Text = "×"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.TextSize = 28
Close.Font = Enum.Font.Gotham
Close.Parent = Main

local oldBrightness = Lighting.Brightness
local oldAmbient = Lighting.Ambient
local oldOutdoor = Lighting.OutdoorAmbient
local oldClock = Lighting.ClockTime

local function SetFullbright(state)
    if state then
        Lighting.Brightness = 3
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        Lighting.ClockTime = 14
    else
        Lighting.Brightness = oldBrightness
        Lighting.Ambient = oldAmbient
        Lighting.OutdoorAmbient = oldOutdoor
        Lighting.ClockTime = oldClock
    end
end

local hitboxEnabled = false
local hitboxSize = 1
local hitboxPart = nil

local function UpdateHitbox()
    local char = Player.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end
    if hitboxPart then
        hitboxPart:Destroy()
        hitboxPart = nil
    end
    if hitboxEnabled then
        hitboxPart = Instance.new("Part")
        hitboxPart.Name = "HeadHitbox"
        hitboxPart.Size = Vector3.new(1, 1, 1) * hitboxSize
        hitboxPart.Transparency = 1
        hitboxPart.CanCollide = false
        hitboxPart.Massless = true
        hitboxPart.Parent = char
        local weld = Instance.new("WeldConstraint")
        weld.Part0 = hitboxPart
        weld.Part1 = head
        weld.Parent = hitboxPart
        hitboxPart.CFrame = head.CFrame
    end
end

local function CreateToggle(name, callback)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, 0, 0, 60)
    Row.BackgroundColor3 = Color3.fromRGB(13, 13, 13)
    Row.BorderSizePixel = 0
    Row.Parent = Content
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 10)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -90, 1, 0)
    Label.Position = UDim2.fromOffset(15, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.fromRGB(245, 245, 245)
    Label.TextSize = 17
    Label.Font = Enum.Font.GothamMedium
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Row
    local Toggle = Instance.new("TextButton")
    Toggle.Size = UDim2.fromOffset(52, 26)
    Toggle.Position = UDim2.new(1, -65, 0.5, -13)
    Toggle.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Toggle.Text = ""
    Toggle.AutoButtonColor = false
    Toggle.Parent = Row
    Instance.new("UICorner", Toggle).CornerRadius = UDim.new(1, 0)
    local Circle = Instance.new("Frame")
    Circle.Size = UDim2.fromOffset(20, 20)
    Circle.Position = UDim2.fromOffset(3, 3)
    Circle.BackgroundColor3 = Color3.fromRGB(180, 180, 180)
    Circle.BorderSizePixel = 0
    Circle.Parent = Toggle
    Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)
    local enabled = false
    local function Update()
        Toggle.BackgroundColor3 = enabled and Color3.fromRGB(230, 230, 230) or Color3.fromRGB(35, 35, 35)
        Circle.Position = enabled and UDim2.new(1, -23, 0, 3) or UDim2.fromOffset(3, 3)
        Circle.BackgroundColor3 = enabled and Color3.fromRGB(15, 15, 15) or Color3.fromRGB(180, 180, 180)
    end
    Toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        Update()
        callback(enabled)
    end)
end

local function CreateHitboxSlider()
    local SliderRow = Instance.new("Frame")
    SliderRow.Size = UDim2.new(1, 0, 0, 40)
    SliderRow.BackgroundColor3 = Color3.fromRGB(13, 13, 13)
    SliderRow.BorderSizePixel = 0
    SliderRow.Parent = Content
    Instance.new("UICorner", SliderRow).CornerRadius = UDim.new(0, 10)
    local Track = Instance.new("Frame")
    Track.Size = UDim2.new(1, -30, 0, 6)
    Track.Position = UDim2.new(0, 15, 0.5, -3)
    Track.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Track.BorderSizePixel = 0
    Track.Parent = SliderRow
    Instance.new("UICorner", Track).CornerRadius = UDim.new(1, 0)
    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((hitboxSize - 1) / 9, 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    Fill.BorderSizePixel = 0
    Fill.Parent = Track
    Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)
    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.fromOffset(14, 14)
    Knob.Position = UDim2.new(Fill.Size.X.Scale, -7, 0.5, -7)
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.BorderSizePixel = 0
    Knob.Parent = Track
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)
    local dragging = false
    local function UpdateSlider(x)
        local rel = math.clamp((x - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
        hitboxSize = math.floor(1 + rel * 9 + 0.5)
        Fill.Size = UDim2.new((hitboxSize - 1) / 9, 0, 1, 0)
        Knob.Position = UDim2.new((hitboxSize - 1) / 9, -7, 0.5, -7)
        UpdateHitbox()
    end
    Track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            UpdateSlider(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            UpdateSlider(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local function SelectTab(tab)
    Content:ClearAllChildren()
    MainTab.BackgroundColor3 = tab == "Main" and Color3.fromRGB(35, 35, 35) or Color3.fromRGB(18, 18, 18)
    VisualTab.BackgroundColor3 = tab == "Visual" and Color3.fromRGB(35, 35, 35) or Color3.fromRGB(18, 18, 18)
    TeleportTab.BackgroundColor3 = tab == "Teleport" and Color3.fromRGB(35, 35, 35) or Color3.fromRGB(18, 18, 18)
    TrollTab.BackgroundColor3 = tab == "Troll" and Color3.fromRGB(35, 35, 35) or Color3.fromRGB(18, 18, 18)

    if tab == "Main" then
        CreateToggle("Hitbox", function(state)
            hitboxEnabled = state
            UpdateHitbox()
        end)
        CreateHitboxSlider()
    elseif tab == "Visual" then
        CreateToggle("Fullbright", SetFullbright)
        CreateToggle("ESP", function(state)
            _G.ESPEnabled = state
            local function addESP(p)
                if p == Player or not p.Character then return end
                if p.Character:FindFirstChild("ESP_Highlight") then return end
                local h = Instance.new("Highlight")
                h.Name = "ESP_Highlight"
                h.Adornee = p.Character
                h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                h.FillColor = Color3.fromRGB(255, 0, 0)
                h.FillTransparency = 0.5
                h.OutlineColor = Color3.fromRGB(255, 255, 255)
                h.Parent = p.Character
            end
            local function removeESP(p)
                if p.Character then
                    local h = p.Character:FindFirstChild("ESP_Highlight")
                    if h then h:Destroy() end
                end
            end
            if state then
                for _, p in pairs(Players:GetPlayers()) do addESP(p) end
                _G.ESP_PlayerAdded = Players.PlayerAdded:Connect(function(p)
                    p.CharacterAdded:Connect(function()
                        if _G.ESPEnabled then task.wait(0.5) addESP(p) end
                    end)
                end)
                _G.ESP_CharAdded = Player.CharacterAdded:Connect(function()
                    if _G.ESPEnabled then
                        task.wait(0.5)
                        for _, p in pairs(Players:GetPlayers()) do addESP(p) end
                    end
                end)
            else
                if _G.ESP_PlayerAdded then _G.ESP_PlayerAdded:Disconnect() _G.ESP_PlayerAdded = nil end
                if _G.ESP_CharAdded then _G.ESP_CharAdded:Disconnect() _G.ESP_CharAdded = nil end
                for _, p in pairs(Players:GetPlayers()) do removeESP(p) end
            end
        end)
    elseif tab == "Teleport" then
        local tpBtn = Instance.new("TextButton")
        tpBtn.Size = UDim2.new(1, 0, 0, 50)
        tpBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        tpBtn.Text = "Give TP Tool"
        tpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        tpBtn.Font = Enum.Font.GothamMedium
        tpBtn.TextSize = 16
        tpBtn.Parent = Content
        Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 8)
        tpBtn.MouseButton1Click:Connect(function()
            local backpack = Player:FindFirstChild("Backpack")
            if not backpack then return end
            if backpack:FindFirstChild("TP_Tool") then backpack.TP_Tool:Destroy() end
            local tool = Instance.new("Tool")
            tool.Name = "TP_Tool"
            tool.RequiresHandle = false
            tool.CanBeDropped = false
            tool.Activated:Connect(function()
                local char = Player.Character
                if not char or not char:FindFirstChild("HumanoidRootPart") then return end
                local hrp = char.HumanoidRootPart
                local cam = workspace.CurrentCamera
                local ray = cam:ScreenPointToRay(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
                local rp = RaycastParams.new()
                rp.FilterDescendantsInstances = {char}
                rp.FilterType = Enum.RaycastFilterType.Exclude
                local res = workspace:Raycast(ray.Origin, ray.Direction * 1000, rp)
                if res then
                    hrp.CFrame = CFrame.new(res.Position + Vector3.new(0, 3, 0))
                else
                    hrp.CFrame = hrp.CFrame + ray.Direction * 500
                end
            end)
            tool.Parent = backpack
        end)
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= Player then
                local b = Instance.new("TextButton")
                b.Size = UDim2.new(1, 0, 0, 34)
                b.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                b.Text = p.Name
                b.TextColor3 = Color3.fromRGB(230, 230, 230)
                b.Font = Enum.Font.Gotham
                b.TextSize = 14
                b.Parent = Content
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
                b.MouseButton1Click:Connect(function()
                    local char = Player.Character
                    local target = p.Character
                    if char and char:FindFirstChild("HumanoidRootPart") and target and target:FindFirstChild("HumanoidRootPart") then
                        char.HumanoidRootPart.CFrame = target.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                    end
                end)
            end
        end
    elseif tab == "Troll" then
        CreateToggle("Anti-Fling", function(state)
            if state then
                _G.AntiFlingConn = RunService.Heartbeat:Connect(function()
                    local char = Player.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        local hrp = char.HumanoidRootPart
                        if hrp.AssemblyAngularVelocity.Magnitude > 50 or hrp.AssemblyLinearVelocity.Magnitude > 100 then
                            hrp.AssemblyAngularVelocity = Vector3.zero
                            hrp.AssemblyLinearVelocity = Vector3.zero
                        end
                    end
                end)
            else
                if _G.AntiFlingConn then _G.AntiFlingConn:Disconnect() _G.AntiFlingConn = nil end
            end
        end)
    end
end

MainTab.MouseButton1Click:Connect(function() SelectTab("Main") end)
VisualTab.MouseButton1Click:Connect(function() SelectTab("Visual") end)
TeleportTab.MouseButton1Click:Connect(function() SelectTab("Teleport") end)
TrollTab.MouseButton1Click:Connect(function() SelectTab("Troll") end)

local dragging = false
local dragStart
local startPos

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

Close.MouseButton1Click:Connect(function()
    if hitboxPart then hitboxPart:Destroy() hitboxPart = nil end
    SetFullbright(false)
    if _G.AntiFlingConn then _G.AntiFlingConn:Disconnect() _G.AntiFlingConn = nil end
    GUI:Destroy()
end)

SelectTab("Main")
