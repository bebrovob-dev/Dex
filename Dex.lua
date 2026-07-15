-- Dexst3rmorgan Aimbot v2.0 FULL
-- ТОЛЬКО ДЛЯ ОБУЧЕНИЯ В ИЗОЛИРОВАННОЙ СРЕДЕ!

local Dexst3rmorgan = {
    -- Aimbot
    Aimbot = {
        Enabled = true,
        Locked = false,
        Target = nil,
        CircleRadius = 60,
        Smoothness = 0.25,
        FOV = 120,
        TeamCheck = true,
        VisibleCheck = false,
        SilentAim = false,
        AimPart = "Head", -- "Head", "HumanoidRootPart"
        Keybind = "RMB" -- "RMB", "LMB", "X"
    },
    
    -- ESP
    ESP = {
        Enabled = true,
        Box = true,
        Skeleton = true,
        HealthBar = true,
        Name = true,
        Distance = true,
        Chams = false
    },
    
    -- Fling
    Fling = {
        Enabled = false,
        Power = 500,
        Mode = "Explosion", -- "Explosion", "Push", "Spin"
        Keybind = "F"
    },
    
    -- UI
    UI = {
        ShowMenu = true,
        Color = Color3.fromRGB(255, 50, 50)
    }
}

-- ==================== GUI ====================
local function CreateUI()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Parent = LocalPlayer.PlayerGui
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Parent = ScreenGui
    MainFrame.Size = UDim2.new(0, 250, 0, 400)
    MainFrame.Position = UDim2.new(0, 10, 0, 10)
    MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    MainFrame.BackgroundTransparency = 0.15
    MainFrame.Active = true
    MainFrame.Draggable = true
    
    local Title = Instance.new("TextLabel")
    Title.Parent = MainFrame
    Title.Size = UDim2.new(1, 0, 0, 35)
    Title.Text = "☠ Dexst3rmorgan ☠"
    Title.TextColor3 = Color3.fromRGB(255, 50, 50)
    Title.TextScaled = true
    Title.BackgroundTransparency = 1
    Title.Font = Enum.Font.GothamBold
    
    local function CreateCheckbox(parent, text, yPos, getter, setter)
        local Checkbox = Instance.new("TextButton")
        Checkbox.Parent = parent
        Checkbox.Size = UDim2.new(0.9, 0, 0, 25)
        Checkbox.Position = UDim2.new(0.05, 0, 0, yPos)
        Checkbox.Text = text .. " [" .. (getter() and "✓" or "✗") .. "]"
        Checkbox.TextColor3 = Color3.fromRGB(255, 255, 255)
        Checkbox.TextSize = 14
        Checkbox.BackgroundColor3 = getter() and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(200, 40, 40)
        Checkbox.BackgroundTransparency = 0.3
        Checkbox.Font = Enum.Font.Gotham
        Checkbox.MouseButton1Click:Connect(function()
            setter(not getter())
            Checkbox.Text = text .. " [" .. (getter() and "✓" or "✗") .. "]"
            Checkbox.BackgroundColor3 = getter() and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(200, 40, 40)
        end)
        return Checkbox
    end
    
    local function CreateSlider(parent, text, yPos, min, max, getter, setter)
        local SliderFrame = Instance.new("Frame")
        SliderFrame.Parent = parent
        SliderFrame.Size = UDim2.new(0.9, 0, 0, 30)
        SliderFrame.Position = UDim2.new(0.05, 0, 0, yPos)
        SliderFrame.BackgroundTransparency = 1
        
        local Label = Instance.new("TextLabel")
        Label.Parent = SliderFrame
        Label.Size = UDim2.new(0.6, 0, 1, 0)
        Label.Text = text .. ": " .. tostring(getter())
        Label.TextColor3 = Color3.fromRGB(255, 255, 255)
        Label.TextSize = 13
        Label.BackgroundTransparency = 1
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Font = Enum.Font.Gotham
        
        local Slider = Instance.new("TextButton")
        Slider.Parent = SliderFrame
        Slider.Size = UDim2.new(0.3, 0, 1, 0)
        Slider.Position = UDim2.new(0.7, 0, 0, 0)
        Slider.Text = "+"
        Slider.TextSize = 18
        Slider.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        Slider.TextColor3 = Color3.fromRGB(255, 255, 255)
        Slider.Font = Enum.Font.GothamBold
        
        local Minus = Instance.new("TextButton")
        Minus.Parent = SliderFrame
        Minus.Size = UDim2.new(0.1, 0, 1, 0)
        Minus.Position = UDim2.new(0.6, 0, 0, 0)
        Minus.Text = "-"
        Minus.TextSize = 18
        Minus.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        Minus.TextColor3 = Color3.fromRGB(255, 255, 255)
        Minus.Font = Enum.Font.GothamBold
        
        Slider.MouseButton1Click:Connect(function()
            local newVal = math.min(getter() + 10, max)
            setter(newVal)
            Label.Text = text .. ": " .. tostring(newVal)
        end)
        
        Minus.MouseButton1Click:Connect(function()
            local newVal = math.max(getter() - 10, min)
            setter(newVal)
            Label.Text = text .. ": " .. tostring(newVal)
        end)
    end
    
    -- Aimbot Section
    local AimbotLabel = Instance.new("TextLabel")
    AimbotLabel.Parent = MainFrame
    AimbotLabel.Size = UDim2.new(1, 0, 0, 25)
    AimbotLabel.Position = UDim2.new(0, 0, 0, 35)
    AimbotLabel.Text = "=== AIMBOT ==="
    AimbotLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
    AimbotLabel.TextSize = 14
    AimbotLabel.BackgroundTransparency = 1
    AimbotLabel.Font = Enum.Font.GothamBold
    
    local yOffset = 60
    CreateCheckbox(MainFrame, "Enable Aimbot", yOffset, 
        function() return Dexst3rmorgan.Aimbot.Enabled end,
        function(v) Dexst3rmorgan.Aimbot.Enabled = v end)
    yOffset = yOffset + 30
    
    CreateCheckbox(MainFrame, "Silent Aim", yOffset,
        function() return Dexst3rmorgan.Aimbot.SilentAim end,
        function(v) Dexst3rmorgan.Aimbot.SilentAim = v end)
    yOffset = yOffset + 30
    
    CreateCheckbox(MainFrame, "Team Check", yOffset,
        function() return Dexst3rmorgan.Aimbot.TeamCheck end,
        function(v) Dexst3rmorgan.Aimbot.TeamCheck = v end)
    yOffset = yOffset + 30
    
    CreateSlider(MainFrame, "FOV", yOffset, 30, 300,
        function() return Dexst3rmorgan.Aimbot.FOV end,
        function(v) Dexst3rmorgan.Aimbot.FOV = v end)
    yOffset = yOffset + 35
    
    CreateSlider(MainFrame, "Circle Radius", yOffset, 20, 150,
        function() return Dexst3rmorgan.Aimbot.CircleRadius end,
        function(v) Dexst3rmorgan.Aimbot.CircleRadius = v end)
    yOffset = yOffset + 35
    
    CreateSlider(MainFrame, "Smoothness", yOffset, 1, 100,
        function() return math.floor(Dexst3rmorgan.Aimbot.Smoothness * 100) end,
        function(v) Dexst3rmorgan.Aimbot.Smoothness = v / 100 end)
    yOffset = yOffset + 35
    
    -- ESP Section
    local ESPLabel = Instance.new("TextLabel")
    ESPLabel.Parent = MainFrame
    ESPLabel.Size = UDim2.new(1, 0, 0, 25)
    ESPLabel.Position = UDim2.new(0, 0, 0, yOffset)
    ESPLabel.Text = "=== ESP ==="
    ESPLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    ESPLabel.TextSize = 14
    ESPLabel.BackgroundTransparency = 1
    ESPLabel.Font = Enum.Font.GothamBold
    yOffset = yOffset + 25
    
    CreateCheckbox(MainFrame, "Enable ESP", yOffset,
        function() return Dexst3rmorgan.ESP.Enabled end,
        function(v) Dexst3rmorgan.ESP.Enabled = v end)
    yOffset = yOffset + 30
    
    CreateCheckbox(MainFrame, "Box ESP", yOffset,
        function() return Dexst3rmorgan.ESP.Box end,
        function(v) Dexst3rmorgan.ESP.Box = v end)
    yOffset = yOffset + 30
    
    CreateCheckbox(MainFrame, "Skeleton", yOffset,
        function() return Dexst3rmorgan.ESP.Skeleton end,
        function(v) Dexst3rmorgan.ESP.Skeleton = v end)
    yOffset = yOffset + 30
    
    CreateCheckbox(MainFrame, "Health Bar", yOffset,
        function() return Dexst3rmorgan.ESP.HealthBar end,
        function(v) Dexst3rmorgan.ESP.HealthBar = v end)
    yOffset = yOffset + 30
    
    CreateCheckbox(MainFrame, "Names", yOffset,
        function() return Dexst3rmorgan.ESP.Name end,
        function(v) Dexst3rmorgan.ESP.Name = v end)
    yOffset = yOffset + 30
    
    -- Fling Section
    local FlingLabel = Instance.new("TextLabel")
    FlingLabel.Parent = MainFrame
    FlingLabel.Size = UDim2.new(1, 0, 0, 25)
    FlingLabel.Position = UDim2.new(0, 0, 0, yOffset)
    FlingLabel.Text = "=== FLING ==="
    FlingLabel.TextColor3 = Color3.fromRGB(255, 100, 255)
    FlingLabel.TextSize = 14
    FlingLabel.BackgroundTransparency = 1
    FlingLabel.Font = Enum.Font.GothamBold
    yOffset = yOffset + 25
    
    CreateCheckbox(MainFrame, "Enable Fling", yOffset,
        function() return Dexst3rmorgan.Fling.Enabled end,
        function(v) Dexst3rmorgan.Fling.Enabled = v end)
    yOffset = yOffset + 30
    
    CreateSlider(MainFrame, "Fling Power", yOffset, 100, 2000,
        function() return Dexst3rmorgan.Fling.Power end,
        function(v) Dexst3rmorgan.Fling.Power = v end)
    
    return ScreenGui
end

-- ==================== AIMBOT CORE ====================
function Dexst3rmorgan:GetClosestPlayer()
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local Camera = workspace.CurrentCamera
    local ClosestDistance = self.Aimbot.FOV
    local ClosestPlayer = nil
    local Center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    for _, Player in pairs(game:GetService("Players"):GetPlayers()) do
        if Player ~= LocalPlayer and Player.Character then
            local RootPart = Player.Character:FindFirstChild("HumanoidRootPart")
            local Head = Player.Character:FindFirstChild("Head")
            local TargetPart = (self.Aimbot.AimPart == "Head" and Head) or RootPart
            
            if TargetPart then
                local ScreenPoint, OnScreen = Camera:WorldToViewportPoint(TargetPart.Position)
                
                if OnScreen then
                    local Distance = (Vector2.new(ScreenPoint.X, ScreenPoint.Y) - Center).Magnitude
                    
                    if Distance <= self.Aimbot.FOV and Distance < ClosestDistance then
                        if self.Aimbot.TeamCheck and Player.Team == LocalPlayer.Team then
                            continue
                        end
                        
                        if self.Aimbot.VisibleCheck then
                            local RaycastParams = RaycastParams.new()
                            RaycastParams.FilterType = Enum.RaycastFilterType.Blacklist
                            RaycastParams.FilterDescendantsInstances = {LocalPlayer.Character}
                            local Ray = workspace:Raycast(Camera.CFrame.Position, (TargetPart.Position - Camera.CFrame.Position).Unit * 500, RaycastParams)
                            if Ray and Ray.Instance:IsDescendantOf(Player.Character) then
                                ClosestDistance = Distance
                                ClosestPlayer = Player
                            end
                        else
                            ClosestDistance = Distance
                            ClosestPlayer = Player
                        end
                    end
                end
            end
        end
    end
    
    return ClosestPlayer
end

-- ==================== FLING ====================
function Dexst3rmorgan:DoFling(Target)
    if not Target or not Target.Character then return end
    
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local RootPart = Target.Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = Target.Character:FindFirstChild("Humanoid")
    
    if RootPart and Humanoid then
        local Velocity = Vector3.new(
            math.random(-self.Fling.Power, self.Fling.Power),
            self.Fling.Power * 0.5,
            math.random(-self.Fling.Power, self.Fling.Power)
        )
        
        if self.Fling.Mode == "Explosion" then
            RootPart.Velocity = Velocity
            RootPart:ApplyImpulse(Velocity * 2)
        elseif self.Fling.Mode == "Push" then
            local Direction = (RootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Unit
            RootPart.Velocity = Direction * self.Fling.Power
        elseif self.Fling.Mode == "Spin" then
            RootPart.RotVelocity = Vector3.new(0, self.Fling.Power / 2, 0)
            RootPart.Velocity = Vector3.new(0, self.Fling.Power * 0.3, 0)
        end
        
        Humanoid.PlatformStand = true
        task.delay(1, function()
            Humanoid.PlatformStand = false
        end)
    end
end

-- ==================== ESP ====================
function Dexst3rmorgan:DrawESP()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local DrawingObjects = {}
    
    game:GetService("RunService").RenderStepped:Connect(function()
        if not self.ESP.Enabled then
            for _, obj in pairs(DrawingObjects) do
                if obj and obj.Visible then obj.Visible = false end
            end
            return
        end
        
        for _, Player in pairs(Players:GetPlayers()) do
            if Player ~= LocalPlayer and Player.Character then
                local Char = Player.Character
                local Root = Char:FindFirstChild("HumanoidRootPart")
                local Head = Char:FindFirstChild("Head")
                local Humanoid = Char:FindFirstChild("Humanoid")
                local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart")
                
                if Root and Humanoid and HumanoidRootPart then
                    local Camera = workspace.CurrentCamera
                    local ScreenPos, OnScreen = Camera:WorldToViewportPoint(Root.Position)
                    
                    if OnScreen then
                        local IsEnemy = not (Player.Team == LocalPlayer.Team)
                        local Color = IsEnemy and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(0, 255, 0)
                        
                        -- Box ESP
                        if self.ESP.Box then
                            local Size = 3
                            local Box = DrawingObjects[Player.Name .. "_Box"]
                            if not Box then
                                Box = Drawing.new("Square")
                                Box.Thickness = 2
                                DrawingObjects[Player.Name .. "_Box"] = Box
                            end
                            Box.Position = Vector2.new(ScreenPos.X - 25, ScreenPos.Y - 60)
                            Box.Size = Vector2.new(50, 80)
                            Box.Color = Color
                            Box.Visible = true
                        end
                        
                        -- Health Bar
                        if self.ESP.HealthBar then
                            local Health = DrawingObjects[Player.Name .. "_Health"]
                            if not Health then
                                Health = Drawing.new("Line")
                                Health.Thickness = 4
                                DrawingObjects[Player.Name .. "_Health"] = Health
                            end
                            Health.From = Vector2.new(ScreenPos.X + 30, ScreenPos.Y - 50)
                            Health.To = Vector2.new(ScreenPos.X + 30, ScreenPos.Y - 50 + (Humanoid.Health / Humanoid.MaxHealth) * 50)
                            Health.Color = Color3.fromRGB(0, 255 * (Humanoid.Health / Humanoid.MaxHealth), 0)
                            Health.Visible = true
                        end
                        
                        -- Name
                        if self.ESP.Name then
                            local Name = DrawingObjects[Player.Name .. "_Name"]
                            if not Name then
                                Name = Drawing.new("Text")
                                Name.Size = 14
                                Name.Center = true
                                DrawingObjects[Player.Name .. "_Name"] = Name
                            end
                            Name.Position = Vector2.new(ScreenPos.X, ScreenPos.Y - 70)
                            Name.Text = Player.Name
                            Name.Color = Color
                            Name.Visible = true
                        end
                        
                        -- Distance
                        if self.ESP.Distance then
                            local Dist = DrawingObjects[Player.Name .. "_Dist"]
                            if not Dist then
                                Dist = Drawing.new("Text")
                                Dist.Size = 12
                                Dist.Center = true
                                DrawingObjects[Player.Name .. "_Dist"] = Dist
                            end
                            local Distance = (LocalPlayer.Character.HumanoidRootPart.Position - Root.Position).Magnitude / 5
                            Dist.Position = Vector2.new(ScreenPos.X, ScreenPos.Y + 90)
                            Dist.Text = math.floor(Distance) .. "m"
                            Dist.Color = Color3.fromRGB(255, 255, 255)
                            Dist.Visible = true
                        end
                        
                        -- Skeleton
                        if self.ESP.Skeleton then
                            local Bones = {"Head", "HumanoidRootPart"}
                            for i, partName in ipairs(Bones) do
                                local Part = Char:FindFirstChild(partName)
                                if Part then
                                    local ScreenPos2, _ = Camera:WorldToViewportPoint(Part.Position)
                                    local BoneLine = DrawingObjects[Player.Name .. "_Bone_" .. partName]
                                    if not BoneLine then
                                        BoneLine = Drawing.new("Line")
                                        BoneLine.Thickness = 1
                                        DrawingObjects[Player.Name .. "_Bone_" .. partName] = BoneLine
                                    end
                                    BoneLine.From = Vector2.new(ScreenPos.X, ScreenPos.Y)
                                    BoneLine.To = Vector2.new(ScreenPos2.X, ScreenPos2.Y)
                                    BoneLine.Color = Color3.fromRGB(0, 255, 255)
                                    BoneLine.Visible = true
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
end

-- ==================== MAIN LOOP ====================
function Dexst3rmorgan:Start()
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local Camera = workspace.CurrentCamera
    local Mouse = LocalPlayer:GetMouse()
    local DrawObjects = {}
    local Center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    -- Создаем круг
    local Circle = Drawing.new("Circle")
    Circle.Radius = self.Aimbot.CircleRadius
    Circle.Thickness = 2
    Circle.Filled = false
    Circle.Visible = true
    
    local Dot = Drawing.new("Circle")
    Dot.Radius = 3
    Dot.Thickness = 0
    Dot.Filled = true
    Dot.Color = Color3.fromRGB(255, 0, 0)
    Dot.Visible = true
    
    local Cross1 = Drawing.new("Line")
    Cross1.From = Vector2.new(Center.X - 20, Center.Y)
    Cross1.To = Vector2.new(Center.X + 20, Center.Y)
    Cross1.Thickness = 1
    Cross1.Color = Color3.fromRGB(0, 255, 0)
    Cross1.Visible = true
    
    local Cross2 = Drawing.new("Line")
    Cross2.From = Vector2.new(Center.X, Center.Y - 20)
    Cross2.To = Vector2.new(Center.X, Center.Y + 20)
    Cross2.Thickness = 1
    Cross2.Color = Color3.fromRGB(0, 255, 0)
    Cross2.Visible = true
    
    DrawObjects = {Circle, Dot, Cross1, Cross2}
    
    -- Запускаем ESP
    self:DrawESP()
    
    -- Основной цикл
    game:GetService("RunService").RenderStepped:Connect(function()
        local CurrentCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        
        -- Обновляем позиции прицела
        for _, obj in pairs(DrawObjects) do
            if obj and obj:IsA("Circle") then
                obj.Position = CurrentCenter
                obj.Radius = self.Aimbot.CircleRadius
                obj.Color = self.Aimbot.Locked and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(0, 255, 0)
                obj.Visible = self.Aimbot.Enabled
            elseif obj and obj:IsA("Line") then
                local diff = Vector2.new(20, 0)
                if obj.From.X == obj.To.X then -- вертикальная линия
                    obj.From = Vector2.new(CurrentCenter.X, CurrentCenter.Y - 20)
                    obj.To = Vector2.new(CurrentCenter.X, CurrentCenter.Y + 20)
                else -- горизонтальная линия
                    obj.From = Vector2.new(CurrentCenter.X - 20, CurrentCenter.Y)
                    obj.To = Vector2.new(CurrentCenter.X + 20, CurrentCenter.Y)
                end
                obj.Visible = self.Aimbot.Enabled
            elseif obj and obj:IsA("Circle") and obj.Radius == 3 then
                obj.Position = CurrentCenter
                obj.Visible = self.Aimbot.Enabled
            end
        end
        
        if not self.Aimbot.Enabled then return end
        
        local Target = self:GetClosestPlayer()
        
        if Target then
            local TargetPart = Target.Character:FindFirstChild(self.Aimbot.AimPart == "Head" and "Head" or "HumanoidRootPart")
            if TargetPart then
                local ScreenPoint, OnScreen = Camera:WorldToViewportPoint(TargetPart.Position)
                local Distance = (Vector2.new(ScreenPoint.X, ScreenPoint.Y) - CurrentCenter).Magnitude
                
                -- Lock on target in circle
                if Distance <= self.Aimbot.CircleRadius then
                    self.Aimbot.Locked = true
                    self.Aimbot.Target = Target
                    
                    -- Silent Aim / Normal Aim
                    if not self.Aimbot.SilentAim then
                        local Offset = (Vector2.new(ScreenPoint.X, ScreenPoint.Y) - CurrentCenter) * self.Aimbot.Smoothness
                        local NewPos = CurrentCenter + Offset
                        
                        -- Эмуляция движения мыши
                        if Mouse and Mouse.Move then
                            local DeltaX = (NewPos.X - Mouse.X) * 0.05
                            local DeltaY = (NewPos.Y - Mouse.Y) * 0.05
                            -- mousemoverel(DeltaX, DeltaY) -- Разблокируй для экзекьютора
                        end
                    end
                    
                    -- Fling
                    if self.Fling.Enabled then
                        self:DoFling(Target)
                    end
                else
                    self.Aimbot.Locked = false
                    self.Aimbot.Target = nil
                end
            end
        else
            self.Aimbot.Locked = false
            self.Aimbot.Target = nil
        end
    end)
end

-- ==================== RUN ====================
CreateUI()
Dexst3rmorgan:Start()

print("☠ Dexst3rmorgan Aimbot v2.0 Loaded!")
print("Нажми F для флинга (если включен)")
