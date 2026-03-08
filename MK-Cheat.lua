-- [[ NODEX MASTER HUB V21 ]]
-- ALL-IN-ONE: TOS + RAYFIELD + BLADE BALL + PRISON LIFE + UNIVERSAL

local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- [[ MASTER CONFIG ]]
local Vars = {
    Aimbot = false,
    GlobalESP = false,
    TeamESP = false,
    Tracers = false,
    Fly = false,
    FlySpeed = 50,
    Noclip = false,
    Spinbot = false,
    SpinSpeed = 50,
    Flinging = false,
    BB_Visuals = false,
    ESP_Color = Color3.fromRGB(255, 0, 0)
}

-- [[ TOS LOGIC ]]
local function checkToSConfirmed()
    return pcall(function() return readfile("nodex_confirm_tos.txt") end)
end

local function createToSFile()
    return pcall(function() writefile("nodex_confirm_tos.txt", "confirmed") end)
end

-- [[ THE MAIN HUB ]]
local function executeMain()
    local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local Window = Rayfield:CreateWindow({
        Name = "MK HUB",
        LoadingTitle = "MK Hub | by Madioky ",
        LoadingSubtitle = "Authentication Accepted",
        ConfigurationSaving = { Enabled = true, FolderName = "NodeX_Elite" }
    })

    -- ==========================================
    -- TAB: UNIVERSAL (MOVEMENT & COMBAT)
    -- ==========================================
    local UniTab = Window:CreateTab("Universal", 4483362458)
    
    UniTab:CreateSection("Targeting")
    UniTab:CreateToggle({
        Name = "Aimbot (Camera Lock)",
        CurrentValue = false,
        Flag = "Aim",
        Callback = function(Value) Vars.Aimbot = Value end,
    })

    UniTab:CreateSection("Visuals")
    UniTab:CreateToggle({
        Name = "Global ESP",
        CurrentValue = false,
        Flag = "GESP",
        Callback = function(Value) Vars.GlobalESP = Value end,
    })
    UniTab:CreateToggle({
        Name = "Team-Based ESP",
        CurrentValue = false,
        Flag = "TESP",
        Callback = function(Value) Vars.TeamESP = Value end,
    })
    UniTab:CreateToggle({
        Name = "Tracers",
        CurrentValue = false,
        Flag = "Tracers",
        Callback = function(Value) Vars.Tracers = Value end,
    })
    UniTab:CreateColorPicker({
        Name = "ESP/Tracer Color",
        Color = Color3.fromRGB(255, 0, 0),
        Flag = "ESPCol",
        Callback = function(Value) Vars.ESP_Color = Value end
    })

    UniTab:CreateSection("Movement")
    UniTab:CreateToggle({
        Name = "Infinite Yield Fly",
        CurrentValue = false,
        Flag = "Fly",
        Callback = function(Value) Vars.Fly = Value end,
    })
    UniTab:CreateSlider({
        Name = "Fly Speed",
        Range = {10, 500},
        Increment = 5,
        CurrentValue = 50,
        Flag = "FSpeed",
        Callback = function(Value) Vars.FlySpeed = Value end,
    })
    UniTab:CreateToggle({
        Name = "Noclip",
        CurrentValue = false,
        Flag = "Noclip",
        Callback = function(Value) Vars.Noclip = Value end,
    })

    -- ==========================================
    -- TAB: PRISON LIFE (UPGRADED)
    -- ==========================================
    local PLTab = Window:CreateTab("Prison Life", 4483362458)
    
    PLTab:CreateSection("Items & Gear")
    PLTab:CreateButton({
        Name = "Get All Guns (Instantly)",
        Callback = function()
            local guns = {"M4A1", "Remington 870", "AK-47"}
            for _, gun in pairs(guns) do
                local item = workspace:FindFirstChild("Prison_ITEMS") and workspace.Prison_ITEMS.giver:FindFirstChild(gun)
                if item then workspace.Remote.ItemHandler:InvokeServer(item.ITEMPICKUP) end
            end
            Rayfield:Notify({Title = "Prison Life", Content = "Guns obtained!", Duration = 3})
        end,
    })

    PLTab:CreateSection("Teleports")
    local function PLTP(cf)
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = cf
        end
    end
    PLTab:CreateButton({Name = "TP: Criminal Base", Callback = function() PLTP(CFrame.new(-943, 94, 2063)) end})
    PLTab:CreateButton({Name = "TP: Prison Yard", Callback = function() PLTP(CFrame.new(779, 98, 2453)) end})
    PLTab:CreateButton({Name = "TP: Police Armory", Callback = function() PLTP(CFrame.new(389, 14, 94)) end})
    
    PLTab:CreateSection("Vehicles")
    PLTab:CreateButton({
        Name = "Spawn Car (Must be at Yard Pad)",
        Callback = function()
            local pad = workspace:FindFirstChild("Prison_ITEMS") and workspace.Prison_ITEMS.buttons:FindFirstChild("Car Spawner")
            if pad then
                PLTP(pad.CFrame)
                task.wait(0.2)
                workspace.Remote.ItemHandler:InvokeServer(pad.ITEMPICKUP)
            end
        end,
    })

    PLTab:CreateSection("Chaos")
    PLTab:CreateToggle({
        Name = "Fling All (Toggle)",
        CurrentValue = false,
        Flag = "FlingToggle",
        Callback = function(Value)
            Vars.Flinging = Value
            if Value then
                spawn(function()
                    while Vars.Flinging do
                        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            local bav = Instance.new("BodyAngularVelocity", hrp)
                            bav.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                            bav.AngularVelocity = Vector3.new(0, 99999, 0)
                            for _, p in pairs(Players:GetPlayers()) do
                                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and Vars.Flinging then
                                    hrp.CFrame = p.Character.HumanoidRootPart.CFrame
                                    task.wait(0.1)
                                end
                            end
                            bav:Destroy()
                        end
                        task.wait(0.1)
                    end
                end)
            end
        end,
    })

    -- ==========================================
    -- TAB: BLADE BALL
    -- ==========================================
    local BBTab = Window:CreateTab("Blade Ball", 4483362458)
    BBTab:CreateSection("Visual Assistance")
    BBTab:CreateToggle({
        Name = "Highlight Incoming Ball",
        CurrentValue = false,
        Flag = "BBVisual",
        Callback = function(Value) Vars.BB_Visuals = Value end,
    })
    BBTab:CreateButton({
        Name = "Force UI Prediction (Indicator)",
        Callback = function()
            Rayfield:Notify({Title = "Blade Ball", Content = "Prediction UI Overlay Active", Duration = 3})
        end,
    })

    -- ==========================================
    -- THE MASTER ENGINE (RENDER LOOP)
    -- ==========================================
    local FlyBV, FlyBG

    RunService.RenderStepped:Connect(function()
        -- 1. AIMBOT
        if Vars.Aimbot then
            local target = nil
            local dist = math.huge
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                    local pos, onScreen = Camera:WorldToViewportPoint(p.Character.Head.Position)
                    if onScreen then
                        local mag = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                        if mag < dist then target = p; dist = mag end
                    end
                end
            end
            if target then Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position) end
        end

        -- 2. ESP & TRACERS
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local char = p.Character
                local highlight = char:FindFirstChild("NodeX_ESP") or Instance.new("Highlight", char)
                highlight.Name = "NodeX_ESP"
                
                if Vars.GlobalESP then
                    highlight.Enabled = true; highlight.FillColor = Vars.ESP_Color
                elseif Vars.TeamESP then
                    highlight.Enabled = true; highlight.FillColor = p.TeamColor.Color
                else
                    highlight.Enabled = false
                end

                local tracer = char:FindFirstChild("NodeX_Tracer")
                if Vars.Tracers then
                    if not tracer then
                        tracer = Instance.new("Beam", char); tracer.Name = "NodeX_Tracer"; tracer.Width0, tracer.Width1 = 0.05, 0.05
                        tracer.Attachment0 = Instance.new("Attachment", LocalPlayer.Character.HumanoidRootPart)
                        tracer.Attachment1 = Instance.new("Attachment", char.HumanoidRootPart)
                    end
                    tracer.Color = ColorSequence.new(Vars.ESP_Color)
                elseif tracer then tracer:Destroy() end
            end
        end

        -- 3. FLY
        if Vars.Fly and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            LocalPlayer.Character.Humanoid.PlatformStand = true
            if not FlyBV then
                FlyBV = Instance.new("BodyVelocity", hrp); FlyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
                FlyBG = Instance.new("BodyGyro", hrp); FlyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            end
            local move = Vector3.new(0,0,0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += Camera.CFrame.RightVector end
            FlyBV.Velocity = move * Vars.FlySpeed
            FlyBG.CFrame = Camera.CFrame
        elseif FlyBV then
            FlyBV:Destroy(); FlyBG:Destroy(); FlyBV, FlyBG = nil, nil
            if LocalPlayer.Character then LocalPlayer.Character.Humanoid.PlatformStand = false end
        end

        -- 4. BLADE BALL HIGHLIGHT
        if Vars.BB_Visuals then
            local ball = workspace:FindFirstChild("Balls") and workspace.Balls:FindFirstChildOfClass("Part")
            if ball then
                local bhigh = ball:FindFirstChild("BB_High") or Instance.new("Highlight", ball)
                bhigh.Name = "BB_High"; bhigh.FillColor = Color3.new(1,1,0)
            end
        end
    end)

    RunService.Stepped:Connect(function()
        if Vars.Noclip and LocalPlayer.Character then
            for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
    end)
end

-- [[ STARTUP: YOUR TOS UI CODE ]]
if checkToSConfirmed() then
    executeMain()
else
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "NodeX_ToS"; screenGui.ResetOnSpawn = false
    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    
    local overlay = Instance.new("Frame", screenGui)
    overlay.Size = UDim2.new(1, 0, 1, 0); overlay.BackgroundColor3 = Color3.new(0, 0, 0); overlay.BackgroundTransparency = 0.5
    
    local popup = Instance.new("Frame", screenGui)
    popup.Size = UDim2.new(0, 380, 0, 240); popup.Position = UDim2.new(0.5, -190, 0.5, -120); popup.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    Instance.new("UICorner", popup).CornerRadius = UDim.new(0, 8)
    
    local titleBar = Instance.new("Frame", popup)
    titleBar.Size = UDim2.new(1, 0, 0, 40); titleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 8)
    
    local title = Instance.new("TextLabel", titleBar)
    title.Size = UDim2.new(1, -45, 1, 0); title.Position = UDim2.new(0, 15, 0, 0); title.BackgroundTransparency = 1
    title.Text = "NodeX - Terms of Service"; title.TextColor3 = Color3.new(1, 1, 1); title.Font = Enum.Font.GothamBold; title.TextSize = 16; title.TextXAlignment = "Left"
    
    local continueBtn = Instance.new("TextButton", popup)
    continueBtn.Size = UDim2.new(0, 140, 0, 40); continueBtn.Position = UDim2.new(0.5, -70, 0.7, 0)
    continueBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255); continueBtn.Text = "Continue"; continueBtn.TextColor3 = Color3.new(1, 1, 1); continueBtn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", continueBtn)

    continueBtn.MouseButton1Click:Connect(function()
        if createToSFile() then
            screenGui:Destroy()
            executeMain()
        end
    end)
end
