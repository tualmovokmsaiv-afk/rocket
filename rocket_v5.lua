print("[ROCKET FX] Ultimate v5.0 starting...")

--============================================================
-- СЕРВИСЫ
--============================================================
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local GuiParent = LocalPlayer:FindFirstChildOfClass("PlayerGui") or workspace

--============================================================
-- ПОЛНЫЙ КОНФИГ
--============================================================
local Config = {
    -- Графика
    gfxEnabled = true,
    brightness = 0.28,
    contrast = 0.40,
    saturation = 0.75,
    tint = Color3.fromRGB(255, 245, 230),
    bloomIntensity = 1.4,
    bloomSize = 32,
    bloomThreshold = 0.60,
    sunRaysIntensity = 0.35,
    atmoDensity = 0.28,
    atmoHaze = 2.0,
    atmoGlare = 0.35,
    dofEnabled = false,
    dofFar = 600,
    dofFocus = 0.25,
    blurEnabled = false,
    blurSize = 0,

    -- Экран
    vignetteEnabled = true,
    vignetteStrength = 0.35,
    cinemaEnabled = false,
    crosshairEnabled = true,
    crosshairSize = 8,
    crosshairColor = Color3.fromRGB(0, 255, 140),

    -- Спецэффекты
    myLineEnabled = true,
    myLineLength = 25,
    myLineWidth = 0.25,
    myLineColor = Color3.fromRGB(0, 255, 140),
    myLineColor2 = Color3.fromRGB(0, 180, 255),

    trailsEnabled = true,
    trailsLength = 15,
    trailsWidth = 0.30,
    trailsColor = Color3.fromRGB(120, 180, 255),

    ballLineEnabled = true,
    ballLineLife = 5,
    ballLineWidth = 0.60,
    ballLineLength = 30,
    ballLineColor = Color3.fromRGB(255, 255, 255),

    jumpEnabled = true,
    jumpColor = Color3.fromRGB(0, 255, 140),
    jumpSize = 3,
    jumpDuration = 0.5,

    auraEnabled = true,
    auraColor = Color3.fromRGB(0, 255, 140),
    auraSize = 3.5,

    ballESPEnabled = true,
    ballESPColor = Color3.fromRGB(255, 220, 0),
    ballESPSize = 24,

    -- Оптимизация
    fxFPS = 25, -- сколько раз в секунду обновлять эффекты
    maxSegments = 30,
}

--============================================================
-- 1. ЭКРАН ЗАГРУЗКИ
--============================================================
local loadGui = Instance.new("ScreenGui")
loadGui.Name = "RocketLoadGUI"
loadGui.ResetOnSpawn = false
loadGui.IgnoreGuiInset = true
loadGui.DisplayOrder = 999
loadGui.Parent = GuiParent

local loadBg = Instance.new("Frame")
loadBg.Name = "Background"
loadBg.Size = UDim2.new(1, 0, 1, 0)
loadBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
loadBg.BorderSizePixel = 0
loadBg.Parent = loadGui

local loadCenter = Instance.new("Frame")
loadCenter.Size = UDim2.new(0, 320, 0, 130)
loadCenter.Position = UDim2.new(0.5, -160, 0.5, -65)
loadCenter.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
loadCenter.BorderSizePixel = 0
loadCenter.Parent = loadBg
Instance.new("UICorner", loadCenter).CornerRadius = UDim.new(0, 16)
local loadStroke = Instance.new("UIStroke", loadCenter)
loadStroke.Color = Color3.fromRGB(0, 255, 140)
loadStroke.Thickness = 2
loadStroke.Transparency = 0.2

local loadTitle = Instance.new("TextLabel")
loadTitle.Size = UDim2.new(1, -20, 0, 32)
loadTitle.Position = UDim2.new(0, 10, 0, 10)
loadTitle.BackgroundTransparency = 1
loadTitle.Text = "ROCKET FX ULTIMATE"
loadTitle.TextColor3 = Color3.fromRGB(0, 255, 140)
loadTitle.Font = Enum.Font.GothamBlack
loadTitle.TextSize = 22
loadTitle.TextXAlignment = Enum.TextXAlignment.Center

local loadSub = Instance.new("TextLabel")
loadSub.Size = UDim2.new(1, -20, 0, 18)
loadSub.Position = UDim2.new(0, 10, 0, 42)
loadSub.BackgroundTransparency = 1
loadSub.Text = "v5.0  •  Загрузка модулей..."
loadSub.TextColor3 = Color3.fromRGB(160, 160, 170)
loadSub.Font = Enum.Font.Gotham
loadSub.TextSize = 12

local loadBarBG = Instance.new("Frame")
loadBarBG.Size = UDim2.new(1, -40, 0, 8)
loadBarBG.Position = UDim2.new(0, 20, 0, 72)
loadBarBG.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
loadBarBG.BorderSizePixel = 0
loadBarBG.Parent = loadCenter
Instance.new("UICorner", loadBarBG).CornerRadius = UDim.new(1, 0)

local loadBar = Instance.new("Frame")
loadBar.Size = UDim2.new(0, 0, 1, 0)
loadBar.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
loadBar.BorderSizePixel = 0
loadBar.Parent = loadBarBG
Instance.new("UICorner", loadBar).CornerRadius = UDim.new(1, 0)

local loadPct = Instance.new("TextLabel")
loadPct.Size = UDim2.new(1, -40, 0, 18)
loadPct.Position = UDim2.new(0, 20, 0, 88)
loadPct.BackgroundTransparency = 1
loadPct.Text = "0%"
loadPct.TextColor3 = Color3.fromRGB(220, 220, 220)
loadPct.Font = Enum.Font.GothamBold
loadPct.TextSize = 12
loadPct.TextXAlignment = Enum.TextXAlignment.Right
loadPct.Parent = loadCenter

local skipBtn = Instance.new("TextButton")
skipBtn.Size = UDim2.new(0, 70, 0, 24)
skipBtn.Position = UDim2.new(1, -90, 0, 96)
skipBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
skipBtn.Text = "SKIP"
skipBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
skipBtn.Font = Enum.Font.GothamBold
skipBtn.TextSize = 11
skipBtn.AutoButtonColor = false
skipBtn.Parent = loadCenter
Instance.new("UICorner", skipBtn).CornerRadius = UDim.new(0, 6)

local loadDone = false
local function closeLoading()
    if loadDone then return end
    loadDone = true
    pcall(function()
        TweenService:Create(loadBg, TweenInfo.new(0.4), { BackgroundTransparency = 1 }):Play()
        for _, d in ipairs(loadCenter:GetDescendants()) do
            if d:IsA("TextLabel") then
                TweenService:Create(d, TweenInfo.new(0.4), { TextTransparency = 1 }):Play()
            elseif d:IsA("Frame") then
                TweenService:Create(d, TweenInfo.new(0.4), { BackgroundTransparency = 1 }):Play()
            elseif d:IsA("UIStroke") then
                TweenService:Create(d, TweenInfo.new(0.4), { Transparency = 1 }):Play()
            end
        end
    end)
    task.delay(0.5, function()
        pcall(function() loadGui:Destroy() end)
    end)
end

skipBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        closeLoading()
    end
end)

local loadProgress = 0
local loadConn
loadConn = RunService.RenderStepped:Connect(function(dt)
    if loadDone then
        if loadConn then loadConn:Disconnect() end
        return
    end
    loadProgress = math.min(100, loadProgress + dt * 75)
    loadBar.Size = UDim2.new(loadProgress / 100, 0, 1, 0)
    loadPct.Text = math.floor(loadProgress) .. "%"
    if loadProgress >= 100 then
        if loadConn then loadConn:Disconnect() end
        task.delay(0.15, closeLoading)
    end
end)
task.delay(3, closeLoading)

--============================================================
-- 2. ГРАФИКА (Lighting)
--============================================================
local function ensureEffect(class, name)
    local e = Lighting:FindFirstChild(name)
    if not e then
        e = Instance.new(class)
        e.Name = name
        e.Parent = Lighting
    end
    return e
end

local ColorCorrection = ensureEffect("ColorCorrectionEffect", "RV_ColorCorrection")
local BloomEffect = ensureEffect("BloomEffect", "RV_Bloom")
local SunRaysEffect = ensureEffect("SunRaysEffect", "RV_SunRays")
local AtmosphereEffect = Lighting:FindFirstChild("RV_Atmosphere") or Instance.new("Atmosphere", Lighting)
AtmosphereEffect.Name = "RV_Atmosphere"
local DepthOfField = ensureEffect("DepthOfFieldEffect", "RV_DOF")
local BlurEffect = ensureEffect("BlurEffect", "RV_Blur")

local function applyGraphics()
    pcall(function()
        if Config.gfxEnabled then
            ColorCorrection.Enabled = true
            ColorCorrection.Brightness = Config.brightness
            ColorCorrection.Contrast = Config.contrast
            ColorCorrection.Saturation = Config.saturation
            ColorCorrection.TintColor = Config.tint

            BloomEffect.Enabled = true
            BloomEffect.Intensity = Config.bloomIntensity
            BloomEffect.Size = Config.bloomSize
            BloomEffect.Threshold = Config.bloomThreshold

            SunRaysEffect.Enabled = Config.sunRaysIntensity > 0
            SunRaysEffect.Intensity = Config.sunRaysIntensity

            AtmosphereEffect.Density = Config.atmoDensity
            AtmosphereEffect.Haze = Config.atmoHaze
            AtmosphereEffect.Glare = Config.atmoGlare

            DepthOfField.Enabled = Config.dofEnabled
            DepthOfField.FarIntensity = Config.dofFar
            DepthOfField.FocusDistance = Config.dofFocus
            DepthOfField.InFocusRadius = 0.18

            BlurEffect.Enabled = Config.blurEnabled and Config.blurSize > 0
            BlurEffect.Size = Config.blurSize
        else
            ColorCorrection.Enabled = false
            BloomEffect.Enabled = false
            SunRaysEffect.Enabled = false
            AtmosphereEffect.Density = 0
            DepthOfField.Enabled = false
            BlurEffect.Enabled = false
        end
    end)
end
applyGraphics()

local function applyPreset(name)
    if name == "Juicy" then
        Config.brightness = 0.28; Config.contrast = 0.45; Config.saturation = 0.95
        Config.bloomIntensity = 1.6; Config.bloomSize = 36; Config.sunRaysIntensity = 0.35
        Config.tint = Color3.fromRGB(255, 245, 225)
    elseif name == "Bright" then
        Config.brightness = 0.35; Config.contrast = 0.50; Config.saturation = 0.80
        Config.bloomIntensity = 1.5; Config.bloomSize = 34; Config.sunRaysIntensity = 0.40
        Config.tint = Color3.fromRGB(255, 250, 235)
    elseif name == "Cinema" then
        Config.brightness = 0.15; Config.contrast = 0.55; Config.saturation = 0.55
        Config.bloomIntensity = 1.0; Config.bloomSize = 28; Config.sunRaysIntensity = 0.25
        Config.tint = Color3.fromRGB(240, 230, 210); Config.vignetteEnabled = true
    elseif name == "Neon" then
        Config.brightness = 0.22; Config.contrast = 0.60; Config.saturation = 1.00
        Config.bloomIntensity = 2.2; Config.bloomSize = 40; Config.sunRaysIntensity = 0.40
        Config.tint = Color3.fromRGB(200, 220, 255)
    elseif name == "Night" then
        Config.brightness = 0.10; Config.contrast = 0.40; Config.saturation = 0.55
        Config.bloomIntensity = 1.8; Config.bloomSize = 30; Config.sunRaysIntensity = 0.20
        Config.tint = Color3.fromRGB(180, 200, 255)
    end
    applyGraphics()
end

--============================================================
-- 3. МЕНЮ (UI)
--============================================================
local menuGui = Instance.new("ScreenGui")
menuGui.Name = "RocketFXMenu"
menuGui.ResetOnSpawn = false
menuGui.IgnoreGuiInset = true
menuGui.DisplayOrder = 100
menuGui.Parent = GuiParent

local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "ToggleBtn"
toggleBtn.Size = UDim2.new(0, 56, 0, 56)
toggleBtn.Position = UDim2.new(0, 20, 0.5, -28)
toggleBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
toggleBtn.Text = "M"
toggleBtn.TextColor3 = Color3.new(1, 1, 1)
toggleBtn.TextScaled = true
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.Active = true
toggleBtn.Draggable = true
toggleBtn.Parent = menuGui
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)
local toggleStroke = Instance.new("UIStroke", toggleBtn)
toggleStroke.Color = Color3.fromRGB(0, 255, 140)
toggleStroke.Thickness = 2

local menu = Instance.new("Frame")
menu.Name = "Menu"
menu.Size = UDim2.new(0, 360, 0, 460)
menu.Position = UDim2.new(0.5, -180, 0.5, -230)
menu.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
menu.Visible = false
menu.Active = true
menu.Parent = menuGui
Instance.new("UICorner", menu).CornerRadius = UDim.new(0, 14)
local menuStroke = Instance.new("UIStroke", menu)
menuStroke.Color = Color3.fromRGB(0, 255, 140)
menuStroke.Thickness = 1
menuStroke.Transparency = 0.6

local topBar = Instance.new("Frame", menu)
topBar.Size = UDim2.new(1, 0, 0, 40)
topBar.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
topBar.Active = true
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 14)

local titleLabel = Instance.new("TextLabel", topBar)
titleLabel.Size = UDim2.new(1, -70, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "ROCKET FX ULTIMATE"
titleLabel.TextColor3 = Color3.fromRGB(0, 255, 140)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 15

local closeBtn = Instance.new("TextButton", topBar)
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -34, 0, 6)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.AutoButtonColor = false
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)

local function tap(btn, fn)
    btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            fn()
        end
    end)
end

tap(toggleBtn, function()
    menu.Visible = not menu.Visible
end)
tap(closeBtn, function()
    menu.Visible = false
end)

-- Перетаскивание меню
local drag, dragStart, startPos
topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        drag = true
        dragStart = input.Position
        startPos = menu.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if drag and (input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        menu.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        drag = false
    end
end)

--============================================================
-- ВКЛАДКИ
--============================================================
local tabsFrame = Instance.new("Frame", menu)
tabsFrame.Size = UDim2.new(1, -12, 0, 32)
tabsFrame.Position = UDim2.new(0, 6, 0, 44)
tabsFrame.BackgroundTransparency = 1
Instance.new("UIListLayout", tabsFrame).FillDirection = Enum.FillDirection.Horizontal

local contentFrame = Instance.new("Frame", menu)
contentFrame.Size = UDim2.new(1, -12, 1, -82)
contentFrame.Position = UDim2.new(0, 6, 0, 78)
contentFrame.BackgroundTransparency = 1

local pages = {}
local activeTab = "gfx"

local function switchTab(name)
    activeTab = name
    for tabName, page in pairs(pages) do
        page.Visible = (tabName == name)
    end
end

local function makeTab(text, name)
    local b = Instance.new("TextButton", tabsFrame)
    b.Size = UDim2.new(0, 100, 1, 0)
    b.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(200, 200, 200)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.AutoButtonColor = false
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    tap(b, function()
        switchTab(name)
        for _, child in ipairs(tabsFrame:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 = (child.Text == text) and Color3.fromRGB(0, 180, 100) or Color3.fromRGB(24, 24, 30)
            end
        end
    end)
end

local function makePage(name)
    local p = Instance.new("ScrollingFrame", contentFrame)
    p.Size = UDim2.new(1, 0, 1, 0)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 4
    p.CanvasSize = UDim2.new(0, 0, 0, 0)
    p.AutomaticCanvasSize = Enum.AutomaticSize.Y
    p.Visible = false
    Instance.new("UIListLayout", p).Padding = UDim.new(0, 5)
    pages[name] = p
    return p
end

local gfxPage = makePage("gfx")
local fxPage = makePage("fx")
local colorPage = makePage("color")

makeTab("Графика", "gfx")
makeTab("Эффекты", "fx")
makeTab("Цвета", "color")

--============================================================
-- ХЕЛПЕРЫ ЭЛЕМЕНТОВ
--============================================================
local function makeSection(parent, text)
    local f = Instance.new("Frame", parent)
    f.Size = UDim2.new(1, -6, 0, 26)
    f.BackgroundTransparency = 1
    local l = Instance.new("TextLabel", f)
    l.Size = UDim2.new(1, 0, 1, 0)
    l.BackgroundTransparency = 1
    l.Text = "▸ " .. text
    l.TextColor3 = Color3.fromRGB(0, 255, 140)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Font = Enum.Font.GothamBold
    l.TextSize = 13
end

local function makeToggle(parent, text, default, callback)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(1, -6, 0, 32)
    b.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    b.Text = ""
    b.AutoButtonColor = false
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    local l = Instance.new("TextLabel", b)
    l.Size = UDim2.new(1, -48, 1, 0)
    l.Position = UDim2.new(0, 10, 0, 0)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.fromRGB(230, 230, 230)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Font = Enum.Font.Gotham
    l.TextSize = 12
    local dot = Instance.new("Frame", b)
    dot.Size = UDim2.new(0, 14, 0, 14)
    dot.Position = UDim2.new(1, -22, 0.5, -7)
    dot.BackgroundColor3 = default and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(60, 60, 60)
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    local state = default
    tap(b, function()
        state = not state
        dot.BackgroundColor3 = state and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(60, 60, 60)
        callback(state)
    end)
end

local function makeSlider(parent, text, min, max, default, callback, divisor)
    divisor = divisor or 1
    local f = Instance.new("Frame", parent)
    f.Size = UDim2.new(1, -6, 0, 44)
    f.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 6)
    local l = Instance.new("TextLabel", f)
    l.Size = UDim2.new(1, -14, 0, 16)
    l.Position = UDim2.new(0, 8, 0, 4)
    l.BackgroundTransparency = 1
    l.Text = text .. ": " .. default
    l.TextColor3 = Color3.fromRGB(230, 230, 230)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Font = Enum.Font.Gotham
    l.TextSize = 11
    local tr = Instance.new("Frame", f)
    tr.Size = UDim2.new(1, -16, 0, 4)
    tr.Position = UDim2.new(0, 8, 0, 30)
    tr.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)
    local fl = Instance.new("Frame", tr)
    fl.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fl.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
    Instance.new("UICorner", fl).CornerRadius = UDim.new(1, 0)
    local dragging = false
    local function update(input)
        if tr.AbsoluteSize.X == 0 then return end
        local r = math.clamp((input.Position.X - tr.AbsolutePosition.X) / tr.AbsoluteSize.X, 0, 1)
        local v = math.floor(min + (max - min) * r)
        fl.Size = UDim2.new(r, 0, 1, 0)
        l.Text = text .. ": " .. (v / divisor)
        callback(v / divisor)
    end
    tr.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            update(input)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputTy
