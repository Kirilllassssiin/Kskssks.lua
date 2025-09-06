local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")
local PathfindingService = game:GetService("PathfindingService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

-- Prevent multiple instances
if game.GameId == 847722000 then
    if getgenv().RakeGui then
        return
    end
    pcall(function() getgenv().RakeGui = true end)
end

-- ClonedService for compatibility with exploit environments
local function ClonedService(name)
    local Service = game.GetService
    local Reference = (cloneref) or function(reference) return reference end
    return Reference(Service(game, name))
end

-- Notification for Synapse X users
if syn then
    ClonedService("StarterGui"):SetCore("SendNotification", {
        Title = "Info",
        Text = "You are a Synapse X user! This script will 100% work",
        Duration = 5
    })
else
    ClonedService("StarterGui"):SetCore("SendNotification", {
        Title = "Info",
        Text = "You are not a Synapse X user. This script may not work fully",
        Duration = 5
    })
end

-- Local player and character
local Me = {
    LocalPlayer = ClonedService("Players").LocalPlayer,
    Character = ClonedService("Players").LocalPlayer.Character,
}

local AllowRunService = true

-- Utility functions
local function getHum()
    if ClonedService("Players").LocalPlayer and ClonedService("Players").LocalPlayer.Character and ClonedService("Players").LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        return ClonedService("Players").LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    end
    return false
end

local function GET_HRP()
    if not ClonedService("Players").LocalPlayer.Character then
        return nil
    end
    if ClonedService("Players").LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        return ClonedService("Players").LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    end
    return nil
end

local function SET_HRP_CFRAME(cframer)
    if GET_HRP() then
        GET_HRP().CFrame = cframer
    end
end

local function openhousedoor()
    for i = 1, 1 do
        local lastpos = ClonedService("Players").LocalPlayer.Character:WaitForChild("HumanoidRootPart").CFrame
        SET_HRP_CFRAME(ClonedService("Workspace").Map.SafeHouse.Door.Door.CFrame + Vector3.new(0, -7, 0))
        wait()
        GET_HRP().Anchored = true
        wait(0.4)
        local ohString1 = "Door"
        Workspace.Map.SafeHouse.Door.RemoteEvent:FireServer(ohString1)
        wait(0.4)
        SET_HRP_CFRAME(lastpos)
        wait()
        GET_HRP().Anchored = false
        wait(0.4)
    end
end

local function MOUSETP()
    local mouse = ClonedService("Players").LocalPlayer:GetMouse()
    local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0)
    local part = ClonedService("Players").LocalPlayer.Character:WaitForChild("HumanoidRootPart")
    local goal = {CFrame = CFrame.new(mouse.Hit.Position)}
    local tween = TweenService:Create(part, tweenInfo, goal)
    tween:Play()
end

local function opencrate()
    local ohString1 = "Open"
    local ohBoolean2 = true
    ClonedService("ReplicatedStorage").SupplyClientEvent:FireServer(ohString1, ohBoolean2)
end

local function aigoto(pos)
    local path = ClonedService("PathfindingService"):CreatePath()
    path:ComputeAsync(ClonedService("Players").LocalPlayer.Character:WaitForChild("HumanoidRootPart").Position, pos)
    local waypoints = path:GetWaypoints()
    for i, v in pairs(waypoints) do
        getHum():MoveTo(v.Position)
    end
end

local function restorepower()
    local lastpos = ClonedService("Players").LocalPlayer.Character:WaitForChild("HumanoidRootPart").CFrame
    wait()
    for i = 1, 1000 do
        SET_HRP_CFRAME(CFrame.new(-280.808014, 20.3924561, -212.159821, -0.10549771, -1.16743761e-08, -0.994419575, 9.45945828e-08, 1, -2.17754046e-08, 0.994419575, -9.63639621e-08, -0.10549771))
    end
    GET_HRP().Anchored = true
    wait()
    local ohString1 = "StationStart"
    Workspace.Map.PowerStation.StationFolder.RemoteEvent:FireServer(ohString1)
    wait(20)
    GET_HRP().Anchored = false
end

local function airdropchams(mode)
    if tostring(mode) == "Enable" then
        if ClonedService("Workspace").Debris.SupplyCrates:FindFirstChild("Box") then
            if not ClonedService("Workspace").Debris.SupplyCrates.Box:FindFirstChild("SleepyDropChams") then
                local chams = Instance.new("Highlight")
                chams.FillColor = Color3.new(0.317647, 1, 0)
                chams.OutlineColor = Color3.new(0, 1, 0.250980)
                chams.Parent = ClonedService("Workspace").Debris.SupplyCrates.Box
                chams.Adornee = ClonedService("Workspace").Debris.SupplyCrates.Box
                chams.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                chams.OutlineTransparency = 0
                chams.FillTransparency = 1
                chams.Name = "SleepyDropChams"
            end
        end
    elseif tostring(mode) == "Disable" then
        for i, v in pairs(ClonedService("Workspace").Debris.SupplyCrates:GetDescendants()) do
            if v.Name == "SleepyDropChams" then
                v:Remove()
            end
        end
    end
end

local function rakechams()
    if ClonedService("Workspace"):FindFirstChild("Rake") then
        if not ClonedService("Workspace").Rake:FindFirstChild("SleepyRakeChams") then
            local chams = Instance.new("Highlight")
            chams.FillColor = Color3.new(170, 0, 0)
            chams.OutlineColor = Color3.new(255, 255, 255)
            chams.Parent = ClonedService("Workspace").Rake
            chams.Adornee = ClonedService("Workspace").Rake
            chams.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            chams.OutlineTransparency = 0.9
            chams.FillTransparency = 0.5
            chams.Name = "SleepyRakeChams"
        end
    end
end

local function disablerakechams()
    if ClonedService("Workspace"):FindFirstChild("Rake") then
        for i, v in pairs(ClonedService("Workspace").Rake:GetDescendants()) do
            if v.Name == "SleepyRakeChams" then
                v:Destroy()
            end
        end
    end
end

-- NightVision1 (Fullbright) function
local function doFullbright()
    Lighting.Ambient = Color3.new(1, 1, 1)
    Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
    Lighting.ColorShift_Top = Color3.new(1, 1, 1)
    Lighting.Brightness = 2
    Lighting.FogEnd = 100000
    Lighting.GlobalShadows = false
end

-- GUI Setup
local success, ScreenGui = pcall(function()
    local gui = Instance.new("ScreenGui")
    gui.Parent = game.CoreGui or game.Players.LocalPlayer.PlayerGui
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    gui.Name = "RakeExploitGUI"
    return gui
end)
if not success then
    warn("Ошибка создания ScreenGui: " .. tostring(ScreenGui))
    return
end
print("ScreenGui инициализирован")

local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 60, 0, 60)
ToggleButton.Position = UDim2.new(0, 10, 0, 10)
ToggleButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ToggleButton.Text = "☰"
ToggleButton.TextColor3 = Color3.new(1, 1, 1)
ToggleButton.TextScaled = true
ToggleButton.Parent = ScreenGui
ToggleButton.BackgroundTransparency = 0.3
local ToggleCorner = Instance.new("UICorner", ToggleButton)
ToggleCorner.CornerRadius = UDim.new(0, 10)
print("ToggleButton инициализирован")

local MenuFrame = Instance.new("Frame")
MenuFrame.Size = UDim2.new(0, 300, 0, 400)
MenuFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
MenuFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MenuFrame.BackgroundTransparency = 0.1
MenuFrame.Visible = false
MenuFrame.Parent = ScreenGui
local MenuCorner = Instance.new("UICorner", MenuFrame)
MenuCorner.CornerRadius = UDim.new(0, 10)
local MenuStroke = Instance.new("UIStroke", MenuFrame)
MenuStroke.Thickness = 2
MenuStroke.Color = Color3.fromRGB(100, 100, 100)
print("MenuFrame инициализирован")

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(0.95, 0, 0.95, 0)
ScrollFrame.Position = UDim2.new(0.025, 0, 0.025, 0)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.ScrollBarThickness = 5
ScrollFrame.Parent = MenuFrame
local UIListLayout = Instance.new("UIListLayout", ScrollFrame)
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- Update canvas size
local function UpdateCanvasSize()
    local totalHeight = 0
    for _, child in ipairs(ScrollFrame:GetChildren()) do
        if child:IsA("Frame") or child:IsA("TextButton") then
            totalHeight = totalHeight + child.Size.Y.Offset + UIListLayout.Padding.Offset
        end
    end
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, totalHeight)
end

-- Create GUI elements
local function CreateToggle(name, default, callback, layoutOrder)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 40)
    Frame.BackgroundTransparency = 1
    Frame.LayoutOrder = layoutOrder
    Frame.Parent = ScrollFrame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.new(1, 1, 1)
    Label.TextScaled = true
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame

    local Toggle = Instance.new("TextButton")
    Toggle.Size = UDim2.new(0.2, 0, 0.6, 0)
    Toggle.Position = UDim2.new(0.8, 0, 0.2, 0)
    Toggle.BackgroundColor3 = default and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    Toggle.Text = default and "ВКЛ" or "ВЫКЛ"
    Toggle.TextColor3 = Color3.new(1, 1, 1)
    Toggle.TextScaled = true
    Toggle.Parent = Frame
    local ToggleCorner = Instance.new("UICorner", Toggle)
    ToggleCorner.CornerRadius = UDim.new(0, 5)

    Toggle.MouseButton1Click:Connect(function()
        default = not default
        Toggle.BackgroundColor3 = default and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
        Toggle.Text = default and "ВКЛ" or "ВЫКЛ"
        callback(default)
    end)

    UpdateCanvasSize()
end

local function CreateSlider(name, min, max, default, increment, callback, layoutOrder)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 60)
    Frame.BackgroundTransparency = 1
    Frame.LayoutOrder = layoutOrder
    Frame.Parent = ScrollFrame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, 0, 0.4, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name .. ": " .. default
    Label.TextColor3 = Color3.new(1, 1, 1)
    Label.TextScaled = true
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame

    local SliderBar = Instance.new("Frame")
    SliderBar.Size = UDim2.new(0.9, 0, 0.2, 0)
    SliderBar.Position = UDim2.new(0.05, 0, 0.6, 0)
    SliderBar.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    SliderBar.Parent = Frame
    local SliderCorner = Instance.new("UICorner", SliderBar)
    SliderCorner.CornerRadius = UDim.new(0, 5)

    local SliderFill = Instance.new("Frame")
    SliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    SliderFill.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    SliderFill.Parent = SliderBar
    local FillCorner = Instance.new("UICorner", SliderFill)
    FillCorner.CornerRadius = UDim.new(0, 5)

    local SliderButton = Instance.new("TextButton")
    SliderButton.Size = UDim2.new(0, 20, 0, 20)
    SliderButton.Position = UDim2.new((default - min) / (max - min), -10, 0, -5)
    SliderButton.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    SliderButton.Text = ""
    SliderButton.Parent = SliderBar
    local ButtonCorner = Instance.new("UICorner", SliderButton)
    ButtonCorner.CornerRadius = UDim.new(0, 10)

    local dragging = false
    SliderButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)

    SliderButton.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local mousePos = input.Position.X
            local barPos = SliderBar.AbsolutePosition.X
            local barWidth = SliderBar.AbsoluteSize.X
            local relative = math.clamp((mousePos - barPos) / barWidth, 0, 1)
            local continuous_value = min + (max - min) * relative
            local step = math.floor((continuous_value - min) / increment + 0.5)
            local value = min + step * increment
            value = math.max(min, math.min(max, value))
            local fill_relative = (value - min) / (max - min)
            SliderFill.Size = UDim2.new(fill_relative, 0, 1, 0)
            SliderButton.Position = UDim2.new(fill_relative, -10, 0, -5)
            Label.Text = name .. ": " .. value
            callback(value)
        end
    end)

    UpdateCanvasSize()
end

local function CreateButton(name, callback, layoutOrder)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, 0, 0, 40)
    Button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Button.Text = name
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextScaled = true
    Button.LayoutOrder = layoutOrder
    Button.Parent = ScrollFrame
    local ButtonCorner = Instance.new("UICorner", Button)
    ButtonCorner.CornerRadius = UDim.new(0, 5)

    Button.MouseButton1Click:Connect(function()
        callback()
    end)

    UpdateCanvasSize()
end

-- Menu toggle
ToggleButton.MouseButton1Click:Connect(function()
    MenuFrame.Visible = not MenuFrame.Visible
end)
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Q then
        MenuFrame.Visible = not MenuFrame.Visible
    end
end)

-- GUI Elements
-- Player Tab
CreateToggle("Inf Stamina", false, function(state)
    _G.InfStamina = state
    if _G.InfStamina then
        for i, v in pairs(getgc(true)) do
            if type(v) == "table" then
                if rawget(v, "STAMINA_REGEN") then
                    v.STAMINA_REGEN = 100
                    v.JUMP_STAMINA = 0
                    v.JUMP_COOLDOWN = 0
                    v.STAMINA_TAKE = 0
                    v.stamina = 100
                end
            end
        end
    end
end, 1)

CreateToggle("Inf Night Vision", false, function(state)
    _G.InfNightVision = state
    if _G.InfNightVision then
        for i, v in pairs(getgc(true)) do
            if type(v) == "table" then
                if rawget(v, "NVG_TAKE") then
                    v.NVG_TAKE = 0
                    v.NVG_REGEN = 100
                end
            end
        end
    end
end, 2)

CreateToggle("No Fall Damage", false, function(state)
    _G.NoFallDMG = state
end, 3)

CreateSlider("Field Of View", 0, 120, 70, 1, function(state)
    _G.FieldOfView = state
end, 4)

CreateToggle("Toggle FOV", false, function(state)
    _G.enableFOV = state
end, 5)

CreateSlider("WalkSpeed", 0, 30, 16, 1, function(state)
    _G.WalkSpeedd = state
end, 6)

CreateToggle("Toggle WalkSpeed", false, function(state)
    _G.enableSpeed = state
end, 7)

CreateToggle("NightVision1 (Fullbright)", false, function(state)
    _G.Fullbright = state
    if state then
        doFullbright()
        Lighting.LightingChanged:Connect(doFullbright)
    else
        Lighting.Ambient = Color3.new(0, 0, 0)
        Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
        Lighting.ColorShift_Top = Color3.new(0, 0, 0)
        Lighting.Brightness = 1
        Lighting.FogEnd = 75
        Lighting.GlobalShadows = true
    end
end, 8)

CreateToggle("No Fog", false, function(state)
    _G.NoFog = state
    if not state then
        ClonedService("ReplicatedStorage").CurrentLightingProperties.FogEnd.Value = 75
    end
end, 9)

CreateButton("Third Person", function()
    ClonedService("Players").LocalPlayer.Character.RagdollTime.RagdollSwitch.Value = true
    ClonedService("Players").LocalPlayer.Character.RagdollTime.RagdollSwitch.Value = false
end, 10)

CreateToggle("Rake Chams", false, function(state)
    _G.RakeChams = state
    if state then
        rakechams()
    else
        disablerakechams()
    end
end, 11)

CreateToggle("Player ESP", false, function(state)
    _G.PlayerESP = state
    if not state then
        for i, v in pairs(ClonedService("Players"):GetPlayers()) do
            pcall(function()
                if v.Character and v.Character:FindFirstChild("PlayerChams") then
                    v.Character.PlayerChams:Remove()
                end
                if v.Character then
                    v.Character:SetAttribute("PlayerESP", false)
                end
            end)
        end
    end
end, 12)

CreateToggle("Show Distance Travelled", false, function(state)
    _G.PlayerESPShowDistance = state
end, 13)

CreateToggle("Flare Gun ESP", false, function(state)
    _G.FlareGunESP = state
    if not state then
        if ClonedService("Workspace"):FindFirstChild("FlareGunPickUp") then
            ClonedService("Workspace"):FindFirstChild("FlareGunPickUp"):SetAttribute("FlareGunESP", false)
            if ClonedService("Workspace").FlareGunPickUp:FindFirstChild("FlareGunChams") then
                ClonedService("Workspace").FlareGunPickUp.FlareGunChams:Remove()
            end
        end
    end
end, 14)

CreateToggle("SupplyDrop ESP", false, function(state)
    _G.SupplyDropESP = state
    if not state then
        for i, v in pairs(ClonedService("Workspace").Debris.SupplyCrates:GetChildren()) do
            v:SetAttribute("SupplyDropESP", false)
        end
    end
end, 15)

CreateToggle("Location ESP", false, function(state)
    _G.LocationESP = state
    if not state then
        for i, v in pairs(Locations) do
            v.hasESP = false
        end
    end
end, 16)

CreateToggle("Scrap ESP", false, function(state)
    _G.ScrapESP = state
    if not state then
        for i, v in pairs(ClonedService("Workspace").Filter.ScrapSpawns:GetDescendants()) do
            pcall(function()
                if v.Name == "ScrapChams" then
                    v:Remove()
                end
                if v:GetAttribute("ScrapESP") then
                    v:SetAttribute("ScrapESP", false)
                end
            end)
        end
    end
end, 17)

-- Exploits Tab
CreateToggle("Rake Killaura", false, function(state)
    _G.RakeKillAura = state
    StarterGui:SetCore("SendNotification", {
        Title = "Rake Killaura",
        Text = "Rake Killaura : " .. tostring(_G.RakeKillAura),
        Duration = 1
    })
    if state then
        repeat
            wait()
            pcall(function()
                if ClonedService("Workspace"):FindFirstChild("Rake") then
                    if (ClonedService("Workspace").Rake.HumanoidRootPart.Position - ClonedService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 200 then
                        ClonedService("Players").LocalPlayer.Character.StunStick.Event:FireServer("S")
                        wait()
                        ClonedService("Players").LocalPlayer.Character.StunStick.Event:FireServer("H", Workspace.Rake.HumanoidRootPart)
                    end
                end
            end)
        until not _G.RakeKillAura
    end
end, 18)

CreateButton("Bring Scraps", function()
    for i, v in pairs(ClonedService("Workspace").Filter.ScrapSpawns:GetDescendants()) do
        if v.Name:lower() == "scrap" then
            v:PivotTo(ClonedService("Players").LocalPlayer.Character:GetPivot())
        end
    end
end, 19)

CreateButton("Remove Invis Walls", function()
    for i, v in pairs(ClonedService("Workspace").Filter.InvisibleWalls:GetChildren()) do
        if v.Name:lower() == "invisiblewall" or v.Name:lower() == "invis" then
            v:Remove()
        end
    end
end, 20)

CreateToggle("Insta Open SupplyDrop", false, function(state)
    _G.InstaOpenSupplyDrop = state
end, 21)

CreateButton("Open House Door", openhousedoor, 22)
CreateButton("Mouse Teleport", MOUSETP, 23)
CreateButton("Open Crate", opencrate, 24)
CreateButton("Restore Power", restorepower, 25)

-- Locations for Location ESP
local Locations = {
    ["Power_Station"] = {
        ["Position"] = Vector3.new(-281.6848449707031, 21.50823974609375, -212.7472686767578),
        ["hasESP"] = false,
    },
    ["Safe_House"] = {
        ["Position"] = Vector3.new(-363.491, 16.8744, 70.3037),
        ["hasESP"] = false,
    },
    ["Base_Camp"] = {
        ["Position"] = Vector3.new(-70.7132568359375, 17.61418914794922, 209.00674438476562),
        ["hasESP"] = false,
    },
    ["Shop"] = {
        ["Position"] = Vector3.new(-25.1567, 17.2076, -258.362),
        ["hasESP"] = false
    }
}

-- RunService Connections
RunService.Heartbeat:Connect(function()
    if AllowRunService then
        if _G.NoFog then
            ClonedService("ReplicatedStorage").CurrentLightingProperties.FogEnd.Value = 9e9
        end
        if _G.RakeKillAura then
            pcall(function()
                if ClonedService("Workspace"):FindFirstChild("Rake") then
                    ClonedService("Players").LocalPlayer.Character.StunStick.HitPart.Position = ClonedService("Workspace").Rake.HumanoidRootPart.Position
                end
            end)
        end
        if _G.InstaOpenSupplyDrop then
            pcall(function()
                for i, v in pairs(ClonedService("Workspace").Debris.SupplyCrates.Box.GUIPart.ProximityPrompt:GetAttributes()) do
                    ClonedService("Workspace").Debris.SupplyCrates.Box.GUIPart.ProximityPrompt:SetAttribute(tostring(i), false)
                end
                ClonedService("Workspace").Debris.SupplyCrates.Box.UnlockValue.Value = 100
            end)
        end
        if _G.FlareGunESP then
            if ClonedService("Workspace"):FindFirstChild("FlareGunPickUp") then
                if not ClonedService("Workspace").FlareGunPickUp:GetAttribute("FlareGunESP") then
                    ClonedService("Workspace").FlareGunPickUp:SetAttribute("FlareGunESP", true)
                    local esp = Drawing.new("Text")
                    esp.Text = "Flare Gun"
                    esp.Color = Color3.fromRGB(0, 225, 255)
                    esp.Outline = false
                    esp.Center = true
                    esp.Font = 2
                    esp.Size = 12
                    esp.Visible = true
                    RunService.Heartbeat:Connect(function()
                        if AllowRunService and _G.FlareGunESP then
                            if ClonedService("Workspace"):FindFirstChild("FlareGunPickUp") then
                                local cam = workspace.CurrentCamera
                                local pos, onScreen = cam:WorldToViewportPoint(ClonedService("Workspace").FlareGunPickUp.FlareGun.Position)
                                if onScreen then
                                    esp.Visible = true
                                    esp.Position = Vector2.new(pos.X, pos.Y)
                                else
                                    esp.Visible = false
                                end
                            else
                                esp.Visible = false
                            end
                        else
                            esp.Visible = false
                        end
                    end)
                    if not ClonedService("Workspace").FlareGunPickUp:FindFirstChild("FlareGunChams") then
                        local FlareGunChams = Instance.new("Highlight")
                        FlareGunChams.Parent = ClonedService("Workspace").FlareGunPickUp
                        FlareGunChams.Enabled = true
                        FlareGunChams.Adornee = ClonedService("Workspace").FlareGunPickUp
                        FlareGunChams.FillColor = Color3.fromRGB(255, 0, 0)
                        FlareGunChams.FillTransparency = 0.3
                        FlareGunChams.OutlineTransparency = 0.8
                        FlareGunChams.OutlineColor = Color3.fromRGB(170, 170, 170)
                        FlareGunChams.Name = "FlareGunChams"
                    end
                end
            end
        end
        if _G.RakeChams then
            for i, v in pairs(ClonedService("Workspace"):GetChildren()) do
                if v.Name == "Rake" then
                    if not v:FindFirstChild("RakeChams") then
                        local RakeChams = Instance.new("Highlight")
                        RakeChams.Parent = v
                        RakeChams.Adornee = v
                        RakeChams.FillColor = Color3.fromRGB(170, 0, 0)
                        RakeChams.OutlineColor = Color3.fromRGB(255, 255, 255)
                        RakeChams.FillTransparency = 0.3
                        RakeChams.OutlineTransparency = 0.9
                        RakeChams.Name = "RakeChams"
                    end
                    if not v:GetAttribute("hasESP") then
                        v:SetAttribute("hasESP", true)
                        local ESP = Drawing.new("Text")
                        ESP.Center = true
                        ESP.Outline = false
                        ESP.Text = v.Name
                        ESP.Font = 2
                        ESP.Size = 12
                        ESP.Color = Color3.fromRGB(255, 0, 0)
                        ESP.Visible = true
                        RunService.Heartbeat:Connect(function()
                            if AllowRunService and _G.RakeChams then
                                if ClonedService("Workspace"):FindFirstChild(v.Name) then
                                    local cam = workspace.CurrentCamera
                                    local pos, onScreen = cam:WorldToViewportPoint(v.Head.Position)
                                    if onScreen then
                                        ESP.Text = tostring(v) .. ", Health: " .. tostring(v.Monster.Health)
                                        ESP.Visible = true
                                        ESP.Position = Vector2.new(pos.X, pos.Y)
                                    else
                                        ESP.Visible = false
                                    end
                                else
                                    ESP.Visible = false
                                end
                            else
                                ESP.Visible = false
                            end
                        end)
                    end
                end
            end
        end
        if _G.PlayerESP then
            for i, v in pairs(ClonedService("Players"):GetPlayers()) do
                if v.Name ~= ClonedService("Players").LocalPlayer.Name then
                    if v.Character and v.Character:FindFirstChild("Head") then
                        if not v.Character:GetAttribute("PlayerESP") then
                            local ESP = Drawing.new("Text")
                            ESP.Center = true
                            ESP.Outline = false
                            ESP.Color = Color3.fromRGB(0, 255, 34)
                            ESP.Size = 12
                            ESP.Font = 2
                            ESP.Text = v.Name .. " [Distance Travelled: " .. tostring(v.DistanceTravelled.Value) .. "]"
                            ESP.Visible = false
                            v.Character:SetAttribute("PlayerESP", true)
                            RunService.Heartbeat:Connect(function()
                                if AllowRunService and _G.PlayerESP then
                                    if ClonedService("Players"):FindFirstChild(tostring(v.Name)) then
                                        local cam = workspace.CurrentCamera
                                        local pos, onScreen = cam:WorldToViewportPoint(v.Character.Head.Position)
                                        if onScreen then
                                            ESP.Visible = true
                                            ESP.Position = Vector2.new(pos.X, pos.Y)
                                            if _G.PlayerESPShowDistance then
                                                ESP.Text = v.Name .. " [Distance Travelled: " .. tostring(v.DistanceTravelled.Value) .. "]"
                                            else
                                                ESP.Text = v.Name
                                            end
                                        else
                                            ESP.Visible = false
                                        end
                                    else
                                        ESP.Visible = false
                                    end
                                else
                                    ESP.Visible = false
                                end
                            end)
                        end
                        if not v.Character:FindFirstChild("PlayerChams") then
                            local PlayerChams = Instance.new("Highlight")
                            PlayerChams.Parent = v.Character
                            PlayerChams.Enabled = true
                            PlayerChams.Adornee = v.Character
                            PlayerChams.FillColor = Color3.fromRGB(0, 11, 170)
                            PlayerChams.FillTransparency = 0.3
                            PlayerChams.OutlineTransparency = 0.8
                            PlayerChams.OutlineColor = Color3.fromRGB(170, 170, 170)
                            PlayerChams.Name = "PlayerChams"
                        end
                    end
                end
            end
        end
        if _G.SupplyDropESP then
            for i, v in pairs(ClonedService("Workspace").Debris.SupplyCrates:GetChildren()) do
                if v.Name == "Box" then
                    if not v:GetAttribute("SupplyDropESP") then
                        v:SetAttribute("SupplyDropESP", true)
                        local ESP = Drawing.new("Text")
                        ESP.Color = Color3.fromRGB(251, 255, 0)
                        ESP.Outline = false
                        ESP.Size = 12
                        ESP.Font = 2
                        ESP.Text = "Supply Drop"
                        ESP.Visible = true
                        ESP.Center = true
                        RunService.Heartbeat:Connect(function()
                            if AllowRunService and _G.SupplyDropESP then
                                if ClonedService("Workspace").Debris.SupplyCrates:FindFirstChild(v.Name) then
                                    local cam = workspace.CurrentCamera
                                    local pos, onScreen = cam:WorldToViewportPoint(v.HitBox.Position)
                                    if onScreen then
                                        ESP.Visible = true
                                        ESP.Position = Vector2.new(pos.X, pos.Y)
                                    else
                                        ESP.Visible = false
                                    end
                                else
                                    ESP.Visible = false
                                end
                            else
                                ESP.Visible = false
                            end
                        end)
                    end
                end
            end
        end
        if _G.LocationESP then
            for i, v in pairs(Locations) do
                if not v.hasESP then
                    v.hasESP = true
                    local ESP = Drawing.new("Text")
                    ESP.Size = 12
                    ESP.Color = Color3.fromRGB(255, 136, 0)
                    ESP.Font = 2
                    ESP.Text = tostring(i)
                    ESP.Visible = true
                    ESP.Center = true
                    ESP.Outline = false
                    RunService.Heartbeat:Connect(function()
                        if AllowRunService and _G.LocationESP then
                            local cam = workspace.CurrentCamera
                            local pos, onScreen = cam:WorldToViewportPoint(v.Position)
                            if onScreen then
                                ESP.Visible = true
                                ESP.Text = "[LOCATION] " .. tostring(i)
                                ESP.Position = Vector2.new(pos.X, pos.Y)
                            else
                                ESP.Visible = false
                            end
                        else
                            ESP.Visible = false
                        end
                    end)
                end
            end
        end
        if _G.ScrapESP then
            for i, v in pairs(ClonedService("Workspace").Filter.ScrapSpawns:GetDescendants()) do
                if v.Name == "Scrap" then
                    if not v:GetAttribute("ScrapESP") then
                        v:SetAttribute("ScrapESP", true)
                        local ScrapESP = Drawing.new("Text")
                        ScrapESP.Center = true
                        ScrapESP.Outline = false
                        ScrapESP.Color = Color3.fromRGB(77, 35, 1)
                        ScrapESP.Size = 12
                        ScrapESP.Font = 2
                        ScrapESP.Text = "Scrap, Points " .. tostring(v.Parent.PointsVal.Value) .. ", Level " .. tostring(v.Parent.LevelVal.Value)
                        ScrapESP.Visible = false
                        RunService.Heartbeat:Connect(function()
                            if AllowRunService and v.Parent and _G.ScrapESP then
                                local cam = workspace.CurrentCamera
                                local vec3, onScreen = cam:WorldToViewportPoint(v.Position)
                                if onScreen then
                                    ScrapESP.Visible = true
                                    ScrapESP.Position = Vector2.new(vec3.X, vec3.Y)
                                else
                                    ScrapESP.Visible = false
                                end
                            else
                                ScrapESP.Visible = false
                            end
                        end)
                    end
                    if not v:FindFirstChild("ScrapChams") then
                        local ScrapChams = Instance.new("Highlight")
                        ScrapChams.Parent = v
                        ScrapChams.Adornee = v
                        ScrapChams.FillColor = Color3.fromRGB(77, 35, 1)
                        ScrapChams.FillTransparency = 0
                        ScrapChams.OutlineTransparency = 0
                        ScrapChams.OutlineColor = Color3.fromRGB(170, 170, 170)
                        ScrapChams.Name = "ScrapChams"
                    end
                end
            end
        end
        if ClonedService("ReplicatedStorage").InitiateBloodHour.Value then
            StarterGui:SetCore("SendNotification", {
                Title = "ALERT",
                Text = "HOLY JESUS BLOOD HOUR IS COMING NOW",
                Duration = 5
            })
            ClonedService("ReplicatedStorage").InitiateBloodHour.Value = false
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if AllowRunService then
        if _G.enableFOV then
            local num = _G.FieldOfView
            local hh = ClonedService("TweenService"):Create(workspace.CurrentCamera, TweenInfo.new(0, Enum.EasingStyle.Linear), {FieldOfView = tonumber(num)})
            hh:Play()
        end
        if _G.enableSpeed and getHum() then
            getHum().WalkSpeed = tonumber(_G.WalkSpeedd)
        end
    end
end)

-- No fall damage hook
local mt = getrawmetatable(game)
local namecall = mt.__namecall
setreadonly(mt, false)
mt.__namecall = function(self, ...)
    if _G.NoFallDMG then
        local args = {...}
        local method = getnamecallmethod()
        if tostring(self) == "FD_Event" then
            args[1] = 0
            args[2] = 0
            return self.FireServer(self, unpack(args))
        end
    end
    return namecall(self, ...)
end
setreadonly(mt, true)
