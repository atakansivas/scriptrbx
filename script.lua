local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local Config = {
    Aimbot = {
        Enabled = false,
        FOV = 150,
        FOVVisible = true,
        AimPart = "Head",
        Smoothness = 1,
        Key = Enum.KeyCode.Q,
        SilentAim = false
    },
    ESP = {
        Enabled = false,
        Name = true,
        Skeleton = true,
        Tracker = true,
        Box = true,
        Distance = true
    },
    Menu = {
        ToggleKey = Enum.KeyCode.RightShift,
        Open = false
    }
}

local Library = {}
Library.__index = Library

function Library:Create(title)
    local self = setmetatable({}, Library)
    self.Title = title or "yougetfuckebymyd58"
    
    self.Window = Instance.new("ScreenGui")
    self.Window.Name = "yougetfuckebymyd58"
    self.Window.Parent = game:GetService("CoreGui")
    
    self.MainFrame = Instance.new("Frame")
    self.MainFrame.Name = "MainFrame"
    self.MainFrame.Size = UDim2.new(0, 500, 0, 400)
    self.MainFrame.Position = UDim2.new(0.5, -250, 0.5, -200)
    self.MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    self.MainFrame.BorderSizePixel = 0
    self.MainFrame.Parent = self.Window
    self.MainFrame.Visible = false
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 10)
    UICorner.Parent = self.MainFrame
    
    local TitleBar = Instance.new("Frame")
    TitleBar.Name = "TitleBar"
    TitleBar.Size = UDim2.new(1, 0, 0, 40)
    TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    TitleBar.Parent = self.MainFrame
    
    local TitleCorner = Instance.new("UICorner")
    TitleCorner.CornerRadius = UDim.new(0, 10)
    TitleCorner.Parent = TitleBar
    
    local TitleText = Instance.new("TextLabel")
    TitleText.Name = "TitleText"
    TitleText.Size = UDim2.new(1, -20, 1, 0)
    TitleText.Position = UDim2.new(0, 10, 0, 0)
    TitleText.Text = self.Title
    TitleText.TextColor3 = Color3.new(1, 1, 1)
    TitleText.TextSize = 16
    TitleText.Font = Enum.Font.GothamBold
    TitleText.BackgroundTransparency = 1
    TitleText.Parent = TitleBar
    
    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Name = "CloseBtn"
    CloseBtn.Size = UDim2.new(0, 30, 0, 30)
    CloseBtn.Position = UDim2.new(1, -40, 0, 5)
    CloseBtn.Text = "X"
    CloseBtn.TextColor3 = Color3.new(1, 0, 0)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    CloseBtn.Parent = TitleBar
    
    local CloseCorner = Instance.new("UICorner")
    CloseCorner.CornerRadius = UDim.new(0, 5)
    CloseCorner.Parent = CloseBtn
    
    local TabFrame = Instance.new("Frame")
    TabFrame.Name = "TabFrame"
    TabFrame.Size = UDim2.new(0, 120, 1, -50)
    TabFrame.Position = UDim2.new(0, 10, 0, 50)
    TabFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    TabFrame.Parent = self.MainFrame
    
    local TabCorner = Instance.new("UICorner")
    TabCorner.CornerRadius = UDim.new(0, 8)
    TabCorner.Parent = TabFrame
    
    local ContentFrame = Instance.new("Frame")
    ContentFrame.Name = "ContentFrame"
    ContentFrame.Size = UDim2.new(1, -140, 1, -50)
    ContentFrame.Position = UDim2.new(0, 130, 0, 50)
    ContentFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    ContentFrame.Parent = self.MainFrame
    
    local ContentCorner = Instance.new("UICorner")
    ContentCorner.CornerRadius = UDim.new(0, 8)
    ContentCorner.Parent = ContentFrame
    
    local dragging = false
    local dragInput, dragStart, startPos
    
    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = self.MainFrame.Position
        end
    end)
    
    TitleBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    TitleBar.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            self.MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    
    CloseBtn.MouseButton1Click:Connect(function()
        self.MainFrame.Visible = false
        Config.Menu.Open = false
    end)
    
    self.Tabs = {}
    self.CurrentTab = nil
    
    return self
end

function Library:AddTab(name)
    local Tab = {}
    Tab.Name = name
    Tab.Buttons = {}
    Tab.Content = Instance.new("ScrollingFrame")
    Tab.Content.Name = name
    Tab.Content.Size = UDim2.new(1, -20, 1, -20)
    Tab.Content.Position = UDim2.new(0, 10, 0, 10)
    Tab.Content.BackgroundTransparency = 1
    Tab.Content.ScrollBarThickness = 5
    Tab.Content.Parent = self.MainFrame:FindFirstChild("ContentFrame")
    Tab.Content.Visible = false
    
    local TabBtn = Instance.new("TextButton")
    TabBtn.Name = name
    TabBtn.Size = UDim2.new(1, -20, 0, 35)
    TabBtn.Position = UDim2.new(0, 10, 0, 10 + (#self.Tabs * 45))
    TabBtn.Text = name
    TabBtn.TextColor3 = Color3.new(1, 1, 1)
    TabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    TabBtn.Font = Enum.Font.Gotham
    TabBtn.TextSize = 14
    TabBtn.Parent = self.MainFrame:FindFirstChild("TabFrame")
    
    local TabBtnCorner = Instance.new("UICorner")
    TabBtnCorner.CornerRadius = UDim.new(0, 6)
    TabBtnCorner.Parent = TabBtn
    
    TabBtn.MouseButton1Click:Connect(function()
        for _, t in pairs(self.Tabs) do
            t.Content.Visible = false
            t.Button.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
        end
        Tab.Content.Visible = true
        TabBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 100)
        self.CurrentTab = Tab
    end)
    
    Tab.Button = TabBtn
    table.insert(self.Tabs, Tab)
    
    if #self.Tabs == 1 then
        Tab.Content.Visible = true
        TabBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 100)
        self.CurrentTab = Tab
    end
    
    function Tab:AddToggle(name, config, key)
        local YPos = #self.Buttons * 50 + 10
        
        local ToggleFrame = Instance.new("Frame")
        ToggleFrame.Name = name
        ToggleFrame.Size = UDim2.new(1, 0, 0, 45)
        ToggleFrame.Position = UDim2.new(0, 0, 0, YPos)
        ToggleFrame.BackgroundTransparency = 1
        ToggleFrame.Parent = self.Content
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.6, 0, 1, 0)
        Label.Position = UDim2.new(0, 0, 0, 0)
        Label.Text = name
        Label.TextColor3 = Color3.new(1, 1, 1)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 14
        Label.Parent = ToggleFrame
        
        local ToggleBtn = Instance.new("TextButton")
        ToggleBtn.Size = UDim2.new(0, 80, 0, 30)
        ToggleBtn.Position = UDim2.new(1, -80, 0.5, -15)
        ToggleBtn.Text = config and "ON" or "OFF"
        ToggleBtn.TextColor3 = Color3.new(1, 1, 1)
        ToggleBtn.BackgroundColor3 = config and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(200, 0, 0)
        ToggleBtn.Parent = ToggleFrame
        
        local ToggleCorner = Instance.new("UICorner")
        ToggleCorner.CornerRadius = UDim.new(0, 5)
        ToggleCorner.Parent = ToggleBtn
        
        ToggleBtn.MouseButton1Click:Connect(function()
            Config[key][name] = not Config[key][name]
            ToggleBtn.Text = Config[key][name] and "ON" or "OFF"
            ToggleBtn.BackgroundColor3 = Config[key][name] and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(200, 0, 0)
        end)
        
        table.insert(self.Buttons, ToggleFrame)
        self.Content.CanvasSize = UDim2.new(0, 0, 0, YPos + 50)
    end
    
    function Tab:AddSlider(name, config, min, max, key)
        local YPos = #self.Buttons * 60 + 10
        
        local SliderFrame = Instance.new("Frame")
        SliderFrame.Name = name
        SliderFrame.Size = UDim2.new(1, 0, 0, 55)
        SliderFrame.Position = UDim2.new(0, 0, 0, YPos)
        SliderFrame.BackgroundTransparency = 1
        SliderFrame.Parent = self.Content
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.6, 0, 0, 25)
        Label.Position = UDim2.new(0, 0, 0, 0)
        Label.Text = name .. ": " .. config
        Label.TextColor3 = Color3.new(1, 1, 1)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 14
        Label.Parent = SliderFrame
        
        local SliderBG = Instance.new("Frame")
        SliderBG.Size = UDim2.new(1, 0, 0, 20)
        SliderBG.Position = UDim2.new(0, 0, 0, 30)
        SliderBG.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
        SliderBG.Parent = SliderFrame
        
        local SliderBGCorner = Instance.new("UICorner")
        SliderBGCorner.CornerRadius = UDim.new(0, 10)
        SliderBGCorner.Parent = SliderBG
        
        local SliderFill = Instance.new("Frame")
        SliderFill.Size = UDim2.new((config - min) / (max - min), 0, 1, 0)
        SliderFill.BackgroundColor3 = Color3.fromRGB(100, 100, 200)
        SliderFill.Parent = SliderBG
        
        local SliderFillCorner = Instance.new("UICorner")
        SliderFillCorner.CornerRadius = UDim.new(0, 10)
        SliderFillCorner.Parent = SliderFill
        
        local SliderBtn = Instance.new("TextButton")
        SliderBtn.Size = UDim2.new(1, 0, 1, 0)
        SliderBtn.BackgroundTransparency = 1
        SliderBtn.Text = ""
        SliderBtn.Parent = SliderBG
        
        local draggingSlider = false
        
        local function update(input)
            local pos = UDim2.new(math.clamp((input.Position.X - SliderBG.AbsolutePosition.X) / SliderBG.AbsoluteSize.X, 0, 1), 0, 1, 0)
            local value = math.floor(min + (max - min) * pos.X.Scale)
            SliderFill.Size = pos
            Label.Text = name .. ": " .. value
            Config[key][name] = value
        end
        
        SliderBtn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                draggingSlider = true
                update(input)
            end
        end)
        
        SliderBtn.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                draggingSlider = false
            end
        end)
        
        UserInputService.InputChanged:Connect(function(input)
            if draggingSlider and input.UserInputType == Enum.UserInputType.MouseMovement then
                update(input)
            end
        end)
        
        table.insert(self.Buttons, SliderFrame)
        self.Content.CanvasSize = UDim2.new(0, 0, 0, YPos + 60)
    end
    
    function Tab:AddDropdown(name, options, config, key)
        local YPos = #self.Buttons * 60 + 10
        
        local DropdownFrame = Instance.new("Frame")
        DropdownFrame.Name = name
        DropdownFrame.Size = UDim2.new(1, 0, 0, 55)
        DropdownFrame.Position = UDim2.new(0, 0, 0, YPos)
        DropdownFrame.BackgroundTransparency = 1
        DropdownFrame.Parent = self.Content
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.6, 0, 0, 25)
        Label.Position = UDim2.new(0, 0, 0, 0)
        Label.Text = name
        Label.TextColor3 = Color3.new(1, 1, 1)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 14
        Label.Parent = DropdownFrame
        
        local DropdownBtn = Instance.new("TextButton")
        DropdownBtn.Size = UDim2.new(1, 0, 0, 30)
        DropdownBtn.Position = UDim2.new(0, 0, 0, 25)
        DropdownBtn.Text = config
        DropdownBtn.TextColor3 = Color3.new(1, 1, 1)
        DropdownBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
        DropdownBtn.Parent = DropdownFrame
        
        local DropdownCorner = Instance.new("UICorner")
        DropdownCorner.CornerRadius = UDim.new(0, 5)
        DropdownCorner.Parent = DropdownBtn
        
        local DropdownList = Instance.new("Frame")
        DropdownList.Size = UDim2.new(1, 0, 0, #options * 30)
        DropdownList.Position = UDim2.new(0, 0, 0, 55)
        DropdownList.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
        DropdownList.Visible = false
        DropdownList.Parent = DropdownFrame
        
        local ListCorner = Instance.new("UICorner")
        ListCorner.CornerRadius = UDim.new(0, 5)
        ListCorner.Parent = DropdownList
        
        for i, option in pairs(options) do
            local OptionBtn = Instance.new("TextButton")
            OptionBtn.Size = UDim2.new(1, -10, 0, 25)
            OptionBtn.Position = UDim2.new(0, 5, 0, 5 + (i-1) * 28)
            OptionBtn.Text = option
            OptionBtn.TextColor3 = Color3.new(1, 1, 1)
            OptionBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
            OptionBtn.Parent = DropdownList
            
            local OptionCorner = Instance.new("UICorner")
            OptionCorner.CornerRadius = UDim.new(0, 4)
            OptionCorner.Parent = OptionBtn
            
            OptionBtn.MouseButton1Click:Connect(function()
                DropdownBtn.Text = option
                Config[key][name] = option
                DropdownList.Visible = false
            end)
        end
        
        DropdownBtn.MouseButton1Click:Connect(function()
            DropdownList.Visible = not DropdownList.Visible
        end)
        
        table.insert(self.Buttons, DropdownFrame)
        self.Content.CanvasSize = UDim2.new(0, 0, 0, YPos + 60)
    end
    
    function Tab:AddKeybind(name, config, key)
        local YPos = #self.Buttons * 60 + 10
        
        local KeybindFrame = Instance.new("Frame")
        KeybindFrame.Name = name
        KeybindFrame.Size = UDim2.new(1, 0, 0, 55)
        KeybindFrame.Position = UDim2.new(0, 0, 0, YPos)
        KeybindFrame.BackgroundTransparency = 1
        KeybindFrame.Parent = self.Content
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.6, 0, 0, 25)
        Label.Position = UDim2.new(0, 0, 0, 0)
        Label.Text = name
        Label.TextColor3 = Color3.new(1, 1, 1)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 14
        Label.Parent = KeybindFrame
        
        local KeybindBtn = Instance.new("TextButton")
        KeybindBtn.Size = UDim2.new(1, 0, 0, 30)
        KeybindBtn.Position = UDim2.new(0, 0, 0, 25)
        KeybindBtn.Text = config.Name
        KeybindBtn.TextColor3 = Color3.new(1, 1, 1)
        KeybindBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
        KeybindBtn.Parent = KeybindFrame
        
        local KeybindCorner = Instance.new("UICorner")
        KeybindCorner.CornerRadius = UDim.new(0, 5)
        KeybindCorner.Parent = KeybindBtn
        
        local listening = false
        
        KeybindBtn.MouseButton1Click:Connect(function()
            listening = true
            KeybindBtn.Text = "..."
            KeybindBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 200)
        end)
        
        UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if not gameProcessed and listening then
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    Config[key][name] = input.KeyCode
                    KeybindBtn.Text = input.KeyCode.Name
                    KeybindBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
                    listening = false
                end
            end
        end)
        
        table.insert(self.Buttons, KeybindFrame)
        self.Content.CanvasSize = UDim2.new(0, 0, 0, YPos + 60)
    end
    
    return Tab
end

local UI = Library:Create("yougetfuckebymyd58")
local AimbotTab = UI:AddTab("Aimbot")
local ESPTab = UI:AddTab("ESP")
local SettingsTab = UI:AddTab("Settings")

AimbotTab:AddToggle("Enabled", Config.Aimbot.Enabled, "Aimbot")
AimbotTab:AddToggle("SilentAim", Config.Aimbot.SilentAim, "Aimbot")
AimbotTab:AddSlider("FOV", Config.Aimbot.FOV, 50, 300, "Aimbot")
AimbotTab:AddToggle("FOVVisible", Config.Aimbot.FOVVisible, "Aimbot")
AimbotTab:AddDropdown("AimPart", {"Head", "Body", "Random"}, Config.Aimbot.AimPart, "Aimbot")
AimbotTab:AddSlider("Smoothness", Config.Aimbot.Smoothness, 1, 10, "Aimbot")
AimbotTab:AddKeybind("Key", Config.Aimbot.Key, "Aimbot")

ESPTab:AddToggle("Enabled", Config.ESP.Enabled, "ESP")
ESPTab:AddToggle("Name", Config.ESP.Name, "ESP")
ESPTab:AddToggle("Skeleton", Config.ESP.Skeleton, "ESP")
ESPTab:AddToggle("Tracker", Config.ESP.Tracker, "ESP")
ESPTab:AddToggle("Box", Config.ESP.Box, "ESP")
ESPTab:AddToggle("Distance", Config.ESP.Distance, "ESP")

SettingsTab:AddKeybind("ToggleKey", Config.Menu.ToggleKey, "Menu")

local FOVCircle = Drawing.new("Circle")
FOVCircle.Visible = false
FOVCircle.Thickness = 2
FOVCircle.NumSides = 64
FOVCircle.Color = Color3.new(1, 0, 0)

local ESPObjects = {}

local function GetNearestPlayer()
    local nearest = nil
    local maxDist = Config.Aimbot.FOV
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local pos, onScreen = Camera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
            if onScreen then
                local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
                if dist < maxDist then
                    maxDist = dist
                    nearest = player
                end
            end
        end
    end
    
    return nearest
end

local function GetAimPart(character)
    local parts = {Head = "Head", Body = "HumanoidRootPart"}
    local part = Config.Aimbot.AimPart
    
    if part == "Random" then
        local keys = {}
        for k in pairs(parts) do
            table.insert(keys, k)
        end
        part = keys[math.random(1, #keys)]
    end
    
    return character:FindFirstChild(parts[part])
end

local function DrawESP(player)
    if ESPObjects[player] then return end
    ESPObjects[player] = {}
    
    local obj = ESPObjects[player]
    
    obj.Box = Drawing.new("Square")
    obj.Box.Visible = false
    obj.Box.Thickness = 2
    obj.Box.Color = Color3.new(1, 0, 0)
    
    obj.Name = Drawing.new("Text")
    obj.Name.Visible = false
    obj.Name.Size = 14
    obj.Name.Center = true
    obj.Name.Color = Color3.new(1, 1, 1)
    obj.Name.Outline = true
    
    obj.Distance = Drawing.new("Text")
    obj.Distance.Visible = false
    obj.Distance.Size = 12
    obj.Distance.Center = true
    obj.Distance.Color = Color3.new(0, 1, 0)
    obj.Distance.Outline = true
    
    obj.Skeleton = {}
    local joints = {
        {"Head", "UpperTorso"},
        {"UpperTorso", "LeftUpperArm"},
        {"UpperTorso", "RightUpperArm"},
        {"UpperTorso", "LowerTorso"},
        {"LeftUpperArm", "LeftLowerArm"},
        {"LeftLowerArm", "LeftHand"},
        {"RightUpperArm", "RightLowerArm"},
        {"RightLowerArm", "RightHand"},
        {"LowerTorso", "LeftUpperLeg"},
        {"LowerTorso", "RightUpperLeg"},
        {"LeftUpperLeg", "LeftLowerLeg"},
        {"LeftLowerLeg", "LeftFoot"},
        {"RightUpperLeg", "RightLowerLeg"},
        {"RightLowerLeg", "RightFoot"}
    }
    
    for _, joint in pairs(joints) do
        local line = Drawing.new("Line")
        line.Visible = false
        line.Thickness = 2
        line.Color = Color3.new(0, 1, 1)
        table.insert(obj.Skeleton, {line = line, part1 = joint[1], part2 = joint[2]})
    end
    
    obj.Tracer = Drawing.new("Line")
    obj.Tracer.Visible = false
    obj.Tracer.Thickness = 1
    obj.Tracer.Color = Color3.new(1, 1, 0)
end

local function UpdateESP(player)
    local obj = ESPObjects[player]
    if not obj then return end
    
    local character = player.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") or not character:FindFirstChild("Head") then
        for _, v in pairs(obj) do
            if v.Visible then v.Visible = false end
        end
        for _, v in pairs(obj.Skeleton) do
            if v.line.Visible then v.line.Visible = false end
        end
        return
    end
    
    local hrp = character.HumanoidRootPart
    local head = character.Head
    local hrpPos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
    local headPos = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 1, 0))
    local bottomPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
    
    if not onScreen then
        obj.Box.Visible = false
        obj.Name.Visible = false
        obj.Distance.Visible = false
        obj.Tracer.Visible = false
        for _, v in pairs(obj.Skeleton) do
            v.line.Visible = false
        end
        return
    end
    
    if Config.ESP.Box and Config.ESP.Enabled then
        local height = headPos.Y - bottomPos.Y
        local width = height / 2
        obj.Box.Size = Vector2.new(width, height)
        obj.Box.Position = Vector2.new(hrpPos.X - width/2, bottomPos.Y)
        obj.Box.Visible = true
    else
        obj.Box.Visible = false
    end
    
    if Config.ESP.Name and Config.ESP.Enabled then
        obj.Name.Text = player.Name
        obj.Name.Position = Vector2.new(hrpPos.X, headPos.Y - 20)
        obj.Name.Visible = true
    else
        obj.Name.Visible = false
    end
    
    if Config.ESP.Distance and Config.ESP.Enabled then
        local dist = (hrp.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
        obj.Distance.Text = tostring(math.floor(dist)) .. " studs"
        obj.Distance.Position = Vector2.new(hrpPos.X, bottomPos.Y + 15)
        obj.Distance.Visible = true
    else
        obj.Distance.Visible = false
    end
    
    if Config.ESP.Skeleton and Config.ESP.Enabled then
        for _, v in pairs(obj.Skeleton) do
            local p1 = character:FindFirstChild(v.part1)
            local p2 = character:FindFirstChild(v.part2)
            if p1 and p2 then
                local pos1 = Camera:WorldToViewportPoint(p1.Position)
                local pos2 = Camera:WorldToViewportPoint(p2.Position)
                v.line.From = Vector2.new(pos1.X, pos1.Y)
                v.line.To = Vector2.new(pos2.X, pos2.Y)
                v.line.Visible = true
            else
                v.line.Visible = false
            end
        end
    else
        for _, v in pairs(obj.Skeleton) do
            v.line.Visible = false
        end
    end
    
    if Config.ESP.Tracker and Config.ESP.Enabled then
        obj.Tracer.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
        obj.Tracer.To = Vector2.new(hrpPos.X, hrpPos.Y)
        obj.Tracer.Visible = true
    else
        obj.Tracer.Visible = false
    end
end

local function RemoveESP(player)
    if ESPObjects[player] then
        local obj = ESPObjects[player]
        obj.Box:Remove()
        obj.Name:Remove()
        obj.Distance:Remove()
        obj.Tracer:Remove()
        for _, v in pairs(obj.Skeleton) do
            v.line:Remove()
        end
        ESPObjects[player] = nil
    end
end

for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        DrawESP(player)
    end
end

Players.PlayerAdded:Connect(function(player)
    DrawESP(player)
end)

Players.PlayerRemoving:Connect(function(player)
    RemoveESP(player)
end)

RunService.RenderStepped:Connect(function()
    FOVCircle.Visible = Config.Aimbot.FOVVisible and Config.Aimbot.Enabled
    FOVCircle.Position = Vector2.new(Mouse.X, Mouse.Y)
    FOVCircle.Radius = Config.Aimbot.FOV
    
    if Config.Aimbot.Enabled then
        local holding = UserInputService:IsKeyDown(Config.Aimbot.Key)
        if holding then
            local nearest = GetNearestPlayer()
            if nearest and nearest.Character then
                local part = GetAimPart(nearest.Character)
                if part then
                    local pos = Camera:WorldToViewportPoint(part.Position)
                    if not Config.Aimbot.SilentAim then
                        local targetPos = Vector2.new(pos.X, pos.Y)
                        local mousePos = Vector2.new(Mouse.X, Mouse.Y)
                        local delta = (targetPos - mousePos) / Config.Aimbot.Smoothness
                        mousemoverel(delta.X, delta.Y)
                    end
                end
            end
        end
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            UpdateESP(player)
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Config.Menu.ToggleKey then
        Config.Menu.Open = not Config.Menu.Open
        UI.MainFrame.Visible = Config.Menu.Open
        
        if Config.Menu.Open then
            UI.MainFrame.Size = UDim2.new(0, 0, 0, 0)
            for i = 1, 20 do
                UI.MainFrame.Size = UDim2.new(0, i * 25, 0, i * 20)
                RunService.Heartbeat:Wait()
            end
            UI.MainFrame.Size = UDim2.new(0, 500, 0, 400)
        end
    end
end)

print("yougetfuckebymyd58 geladen!")
    end
    
    obj.Tracer = Drawing.new("Line")
    obj.Tracer.Visible = false
    obj.Tracer.Thickness = 1
    obj.Tracer.Color = Color3.new(1, 1, 0)
end

local function UpdateESP(player)
    local obj = ESPObjects[player]
    if not obj then return end
    
    local character = player.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") or not character:FindFirstChild("Head") then
        for _, v in pairs(obj) do
