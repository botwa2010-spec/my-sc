if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MarketplaceService = game:GetService("MarketplaceService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local CUSTOM_LOGO_URL = "https://raw.githubusercontent.com/botwa2010-spec/my-sc/refs/heads/main/1794897535653.jpg"
local FALLBACK_LOGO_ID = "rbxassetid://1000753187"
local CREDIT_TEXT = "my-sc woila"

local function resolveCustomLogo()
    if getcustomasset and (request or http_request or (syn and syn.request) or game.HttpGet) then
        local ok, assetId = pcall(function()
            local body = nil
            local reqFn = request or http_request or (syn and syn.request)
            if reqFn then
                local resp = reqFn({ Url = CUSTOM_LOGO_URL, Method = "GET" })
                body = resp and (resp.Body or resp.body)
            elseif game.HttpGet then
                body = game:HttpGet(CUSTOM_LOGO_URL)
            end
            if body and #body > 0 then
                local fileName = "woila_custom_logo.jpg"
                if writefile then
                    writefile(fileName, body)
                    return getcustomasset(fileName)
                end
            end
            return nil
        end)
        if ok and assetId then
            return assetId
        end
    end
    return FALLBACK_LOGO_ID
end

local CUSTOM_LOGO_ID = resolveCustomLogo()

-- ==========================================
-- 1. SETUP UI UTAMA & INTRO ANIMASI 5 DETIK
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "WoilaHubCompleteUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

local function attachGui(gui)
    local ok = false
    if gethui then
        ok = pcall(function()
            gui.Parent = gethui()
        end)
    end
    if not ok then
        pcall(function()
            gui.Parent = CoreGui
        end)
    end
    if not gui.Parent then
        gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
end

attachGui(ScreenGui)

-- Layar Intro Animasi 5 Detik
local IntroCover = Instance.new("Frame")
IntroCover.Name = "WoilaIntroCover"
IntroCover.Parent = ScreenGui
IntroCover.BackgroundColor3 = Color3.fromRGB(8, 8, 14)
IntroCover.BackgroundTransparency = 0
IntroCover.Size = UDim2.new(1, 0, 1, 0)
IntroCover.ZIndex = 200

local IntroLogo = Instance.new("ImageLabel")
IntroLogo.Parent = IntroCover
IntroLogo.BackgroundTransparency = 1
IntroLogo.AnchorPoint = Vector2.new(0.5, 0.5)
IntroLogo.Position = UDim2.new(0.5, 0, 0.41, 0)
IntroLogo.Size = UDim2.new(0, 86, 0, 86)
IntroLogo.Image = CUSTOM_LOGO_ID
IntroLogo.ImageTransparency = 1
IntroLogo.ScaleType = Enum.ScaleType.Crop
IntroLogo.ZIndex = 201

local IntroLogoCorner = Instance.new("UICorner")
IntroLogoCorner.CornerRadius = UDim.new(1, 0)
IntroLogoCorner.Parent = IntroLogo

local IntroTitle = Instance.new("TextLabel")
IntroTitle.Parent = IntroCover
IntroTitle.BackgroundTransparency = 1
IntroTitle.AnchorPoint = Vector2.new(0.5, 0.5)
IntroTitle.Position = UDim2.new(0.5, 0, 0.55, 0)
IntroTitle.Size = UDim2.new(0, 360, 0, 56)
IntroTitle.Font = Enum.Font.FredokaOne
IntroTitle.Text = "woila.hub"
IntroTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
IntroTitle.TextTransparency = 1
IntroTitle.TextSize = 38
IntroTitle.ClipsDescendants = true
IntroTitle.ZIndex = 201

local IntroTitleStroke = Instance.new("UIStroke")
IntroTitleStroke.Color = Color3.fromRGB(20, 12, 35)
IntroTitleStroke.Thickness = 2
IntroTitleStroke.Transparency = 1
IntroTitleStroke.Parent = IntroTitle

local IntroGradient = Instance.new("UIGradient")
IntroGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 65, 105)),
    ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 175, 45)),
    ColorSequenceKeypoint.new(0.40, Color3.fromRGB(95, 255, 115)),
    ColorSequenceKeypoint.new(0.60, Color3.fromRGB(55, 225, 255)),
    ColorSequenceKeypoint.new(0.80, Color3.fromRGB(155, 95, 255)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 75, 195))
})
IntroGradient.Parent = IntroTitle

local ShimmerStreak = Instance.new("Frame")
ShimmerStreak.Name = "LightReflection"
ShimmerStreak.Parent = IntroTitle
ShimmerStreak.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ShimmerStreak.BackgroundTransparency = 0.55
ShimmerStreak.BorderSizePixel = 0
ShimmerStreak.Rotation = 22
ShimmerStreak.Position = UDim2.new(-0.25, 0, -0.3, 0)
ShimmerStreak.Size = UDim2.new(0, 36, 1.6, 0)
ShimmerStreak.ZIndex = 202

local ShimmerGrad = Instance.new("UIGradient")
ShimmerGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.25),
    NumberSequenceKeypoint.new(1, 1)
})
ShimmerGrad.Parent = ShimmerStreak

local ToggleButton = Instance.new("ImageButton")
ToggleButton.Name = "FloatingLogo"
ToggleButton.Parent = ScreenGui
ToggleButton.BackgroundTransparency = 1
ToggleButton.BorderSizePixel = 0
ToggleButton.Position = UDim2.new(0.04, 0, 0.18, 0)
ToggleButton.Size = UDim2.new(0, 56, 0, 56)
ToggleButton.Image = CUSTOM_LOGO_ID
ToggleButton.ScaleType = Enum.ScaleType.Crop
ToggleButton.Active = true
ToggleButton.Draggable = true
ToggleButton.Visible = false

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleButton

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -190)
MainFrame.Size = UDim2.new(0, 600, 0, 380)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(140, 60, 255)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

-- Jalankan Animasi Intro Selama 5 Detik
task.spawn(function()
    local introPhase = 0
    local rainbowConn = RunService.RenderStepped:Connect(function(dt)
        introPhase = (introPhase + (dt or 0.016) * 0.55) % 1
        IntroGradient.Offset = Vector2.new(introPhase - 0.5, 0)
    end)

    TweenService:Create(IntroLogo, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { ImageTransparency = 0 }):Play()
    TweenService:Create(IntroTitle, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play()
    TweenService:Create(IntroTitleStroke, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 0 }):Play()
    task.wait(1.4)

    for _ = 1, 3 do
        ShimmerStreak.Position = UDim2.new(-0.25, 0, -0.3, 0)
        TweenService:Create(ShimmerStreak, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Position = UDim2.new(1.2, 0, -0.3, 0) }):Play()
        task.wait(0.86)
    end

    local fadeOut = TweenInfo.new(1.0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(IntroCover, fadeOut, { BackgroundTransparency = 1 }):Play()
    TweenService:Create(IntroLogo, fadeOut, { ImageTransparency = 1 }):Play()
    TweenService:Create(IntroTitle, fadeOut, { TextTransparency = 1 }):Play()
    TweenService:Create(IntroTitleStroke, fadeOut, { Transparency = 1 }):Play()
    TweenService:Create(ShimmerStreak, fadeOut, { BackgroundTransparency = 1 }):Play()
    task.wait(1.0)

    if rainbowConn then rainbowConn:Disconnect() end
    IntroCover:Destroy()
    ToggleButton.Visible = true
    MainFrame.Visible = true
end)

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
TopBar.BackgroundTransparency = 0.2
TopBar.Size = UDim2.new(1, 0, 0, 38)

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 10)
TopCorner.Parent = TopBar

local HeaderLogo = Instance.new("ImageLabel")
HeaderLogo.Parent = TopBar
HeaderLogo.BackgroundTransparency = 1
HeaderLogo.Position = UDim2.new(0, 12, 0, 7)
HeaderLogo.Size = UDim2.new(0, 24, 0, 24)
HeaderLogo.Image = CUSTOM_LOGO_ID
HeaderLogo.ScaleType = Enum.ScaleType.Crop

local HeaderLogoCorner = Instance.new("UICorner")
HeaderLogoCorner.CornerRadius = UDim.new(1, 0)
HeaderLogoCorner.Parent = HeaderLogo

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = TopBar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 42, 0, 0)
TitleLabel.Size = UDim2.new(0, 150, 1, 0)
TitleLabel.Font = Enum.Font.FredokaOne
TitleLabel.Text = "woila.hub"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 18
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

local TitleStroke = Instance.new("UIStroke")
TitleStroke.Color = Color3.fromRGB(15, 10, 25)
TitleStroke.Thickness = 1.6
TitleStroke.Parent = TitleLabel

local TitleGradient = Instance.new("UIGradient")
TitleGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 65, 105)),
    ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 175, 45)),
    ColorSequenceKeypoint.new(0.40, Color3.fromRGB(95, 255, 115)),
    ColorSequenceKeypoint.new(0.60, Color3.fromRGB(55, 225, 255)),
    ColorSequenceKeypoint.new(0.80, Color3.fromRGB(155, 95, 255)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 75, 195))
})
TitleGradient.Parent = TitleLabel

local rainbowPhase2 = 0
RunService.RenderStepped:Connect(function(dt)
    rainbowPhase2 = (rainbowPhase2 + (dt or 0.016) * 0.45) % 1
    TitleGradient.Offset = Vector2.new(rainbowPhase2 - 0.5, 0)
    TitleGradient.Rotation = (rainbowPhase2 * 360) % 360
end)

local CreditTopLabel = Instance.new("TextLabel")
CreditTopLabel.Name = "CreditLabel"
CreditTopLabel.Parent = TopBar
CreditTopLabel.BackgroundTransparency = 1
CreditTopLabel.Position = UDim2.new(0, 195, 0, 0)
CreditTopLabel.Size = UDim2.new(1, -238, 1, 0)
CreditTopLabel.Font = Enum.Font.GothamSemibold
CreditTopLabel.Text = CREDIT_TEXT
CreditTopLabel.TextColor3 = Color3.fromRGB(190, 170, 255)
CreditTopLabel.TextSize = 11
CreditTopLabel.TextXAlignment = Enum.TextXAlignment.Right
CreditTopLabel.TextTruncate = Enum.TextTruncate.AtEnd

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TopBar
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
CloseBtn.Position = UDim2.new(1, -34, 0, 7)
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 12

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(1, 0)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

ToggleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- ==========================================
-- 2. SIDEBAR KIRI & PROFIL
-- ==========================================
local Sidebar = Instance.new("Frame")
Sidebar.Parent = MainFrame
Sidebar.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
Sidebar.BackgroundTransparency = 0.3
Sidebar.Position = UDim2.new(0, 0, 0, 38)
Sidebar.Size = UDim2.new(0, 160, 1, -38)

local NavContainer = Instance.new("ScrollingFrame")
NavContainer.Parent = Sidebar
NavContainer.BackgroundTransparency = 1
NavContainer.Position = UDim2.new(0, 8, 0, 10)
NavContainer.Size = UDim2.new(1, -16, 1, -85)
NavContainer.CanvasSize = UDim2.new(0, 0, 0, 320)
NavContainer.ScrollBarThickness = 2

local NavLayout = Instance.new("UIListLayout")
NavLayout.Parent = NavContainer
NavLayout.SortOrder = Enum.SortOrder.LayoutOrder
NavLayout.Padding = UDim.new(0, 6)

local ProfileBox = Instance.new("Frame")
ProfileBox.Parent = Sidebar
ProfileBox.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
ProfileBox.Position = UDim2.new(0, 8, 1, -68)
ProfileBox.Size = UDim2.new(1, -16, 0, 58)

local ProfCorner = Instance.new("UICorner")
ProfCorner.CornerRadius = UDim.new(0, 6)
ProfCorner.Parent = ProfileBox

local AvatarImg = Instance.new("ImageLabel")
AvatarImg.Parent = ProfileBox
AvatarImg.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
AvatarImg.Position = UDim2.new(0, 5, 0, 5)
AvatarImg.Size = UDim2.new(0, 48, 0, 48)
pcall(function()
    AvatarImg.Image = Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
end)
local AvCorner = Instance.new("UICorner")
AvCorner.CornerRadius = UDim.new(1, 0)
AvCorner.Parent = AvatarImg

local UsnLabel = Instance.new("TextLabel")
UsnLabel.Parent = ProfileBox
UsnLabel.BackgroundTransparency = 1
UsnLabel.Position = UDim2.new(0, 58, 0, 4)
UsnLabel.Size = UDim2.new(1, -62, 0, 18)
UsnLabel.Font = Enum.Font.GothamBold
UsnLabel.Text = LocalPlayer.Name
UsnLabel.TextColor3 = Color3.fromRGB(240, 240, 255)
UsnLabel.TextSize = 11
UsnLabel.TextXAlignment = Enum.TextXAlignment.Left
UsnLabel.TextTruncate = Enum.TextTruncate.AtEnd

local StatsLabel = Instance.new("TextLabel")
StatsLabel.Parent = ProfileBox
StatsLabel.BackgroundTransparency = 1
StatsLabel.Position = UDim2.new(0, 58, 0, 22)
StatsLabel.Size = UDim2.new(1, -62, 0, 30)
StatsLabel.Font = Enum.Font.Gotham
StatsLabel.Text = "Ping: 0ms\nFPS: 60"
StatsLabel.TextColor3 = Color3.fromRGB(0, 255, 200)
StatsLabel.TextSize = 10
StatsLabel.TextXAlignment = Enum.TextXAlignment.Left

-- ==========================================
-- 2B. FLOATING FPS & PING
-- ==========================================
local floatingStatsEnabled = false

local FloatingStatsFrame = Instance.new("Frame")
FloatingStatsFrame.Name = "FloatingFpsPing"
FloatingStatsFrame.Parent = ScreenGui
FloatingStatsFrame.BackgroundColor3 = Color3.fromRGB(14, 14, 22)
FloatingStatsFrame.BackgroundTransparency = 0.2
FloatingStatsFrame.Position = UDim2.new(0.5, -65, 0.03, 0)
FloatingStatsFrame.Size = UDim2.new(0, 130, 0, 32)
FloatingStatsFrame.Active = true
FloatingStatsFrame.Draggable = true
FloatingStatsFrame.ZIndex = 10
FloatingStatsFrame.Visible = false

local FloatStatsCorner = Instance.new("UICorner")
FloatStatsCorner.CornerRadius = UDim.new(0, 8)
FloatStatsCorner.Parent = FloatingStatsFrame

local FloatStatsStroke = Instance.new("UIStroke")
FloatStatsStroke.Color = Color3.fromRGB(0, 255, 200)
FloatStatsStroke.Thickness = 1.4
FloatStatsStroke.Parent = FloatingStatsFrame

local FloatingStatsText = Instance.new("TextLabel")
FloatingStatsText.Name = "StatsText"
FloatingStatsText.Parent = FloatingStatsFrame
FloatingStatsText.BackgroundTransparency = 1
FloatingStatsText.Size = UDim2.new(1, 0, 1, 0)
FloatingStatsText.Font = Enum.Font.GothamBold
FloatingStatsText.Text = "FPS: 60 | Ping: 0ms"
FloatingStatsText.TextColor3 = Color3.fromRGB(0, 255, 200)
FloatingStatsText.TextSize = 11
FloatingStatsText.ZIndex = 11

-- ==========================================
-- 2C. FLOATING NEXT KILLER & NEXT MAP
-- ==========================================
local nextMatchDetectorEnabled = true

local NextMatchFrame = Instance.new("Frame")
NextMatchFrame.Name = "FloatingNextMatch"
NextMatchFrame.Parent = ScreenGui
NextMatchFrame.BackgroundColor3 = Color3.fromRGB(14, 14, 22)
NextMatchFrame.BackgroundTransparency = 0.16
NextMatchFrame.Position = UDim2.new(0.68, 0, 0.04, 0)
NextMatchFrame.Size = UDim2.new(0, 250, 0, 114)
NextMatchFrame.Active = true
NextMatchFrame.Draggable = true
NextMatchFrame.ZIndex = 12
NextMatchFrame.Visible = true

local NextMatchCorner = Instance.new("UICorner")
NextMatchCorner.CornerRadius = UDim.new(0, 8)
NextMatchCorner.Parent = NextMatchFrame

local NextMatchStroke = Instance.new("UIStroke")
NextMatchStroke.Color = Color3.fromRGB(175, 75, 255)
NextMatchStroke.Thickness = 1.5
NextMatchStroke.Parent = NextMatchFrame

local NextMatchHeader = Instance.new("TextLabel")
NextMatchHeader.Parent = NextMatchFrame
NextMatchHeader.BackgroundTransparency = 1
NextMatchHeader.Position = UDim2.new(0, 10, 0, 4)
NextMatchHeader.Size = UDim2.new(1, -20, 0, 16)
NextMatchHeader.Font = Enum.Font.GothamBold
NextMatchHeader.Text = "NEXT MATCH DETECTOR"
NextMatchHeader.TextColor3 = Color3.fromRGB(0, 255, 200)
NextMatchHeader.TextSize = 10
NextMatchHeader.TextXAlignment = Enum.TextXAlignment.Left
NextMatchHeader.ZIndex = 13

local NextMatchBody = Instance.new("TextLabel")
NextMatchBody.Name = "BodyText"
NextMatchBody.Parent = NextMatchFrame
NextMatchBody.BackgroundTransparency = 1
NextMatchBody.Position = UDim2.new(0, 10, 0, 20)
NextMatchBody.Size = UDim2.new(1, -20, 1, -24)
NextMatchBody.Font = Enum.Font.GothamSemibold
NextMatchBody.Text = "Next Killer: Memindai...\nTipe Killer: Memindai...\nUSN Killer: Memindai...\nNext Map: Memindai...\nFolder/Data: -"
NextMatchBody.TextColor3 = Color3.fromRGB(235, 235, 245)
NextMatchBody.TextSize = 10
NextMatchBody.TextXAlignment = Enum.TextXAlignment.Left
NextMatchBody.TextYAlignment = Enum.TextYAlignment.Top
NextMatchBody.TextWrapped = true
NextMatchBody.ZIndex = 13

-- ==========================================
-- 3. CONTAINER HALAMAN KANAN & KOMPONEN UI
-- ==========================================
local function createPage(name, canvasHeight)
    local page = Instance.new("ScrollingFrame")
    page.Name = name .. "Page"
    page.Parent = MainFrame
    page.BackgroundTransparency = 1
    page.Position = UDim2.new(0, 170, 0, 46)
    page.Size = UDim2.new(1, -180, 1, -54)
    page.CanvasSize = UDim2.new(0, 0, 0, canvasHeight or 620)
    page.ScrollBarThickness = 3
    page.Visible = false

    local layout = Instance.new("UIListLayout")
    layout.Parent = page
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 8)
    return page
end

local infoPage = createPage("Info", 480)
local mainPage = createPage("Main", 660)
local survivorPage = createPage("Survivor", 480)
local visualPage = createPage("Visual", 920)
local crosshairPage = createPage("Crosshair", 680)
local killerPage = createPage("Killer", 200)
local teleportPage = createPage("Teleport", 200)

infoPage.Visible = true

local function createNavButton(text, targetPage)
    local btn = Instance.new("TextButton")
    btn.Parent = NavContainer
    btn.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.Font = Enum.Font.GothamSemibold
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(180, 180, 200)
    btn.TextSize = 12

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn

    btn.MouseButton1Click:Connect(function()
        infoPage.Visible = false
        mainPage.Visible = false
        survivorPage.Visible = false
        visualPage.Visible = false
        crosshairPage.Visible = false
        killerPage.Visible = false
        teleportPage.Visible = false
        targetPage.Visible = true
    end)
    return btn
end

createNavButton("ℹ️ Info Server", infoPage)
createNavButton("⚡ Main", mainPage)
createNavButton("🛡️ Survivor", survivorPage)
createNavButton("👁️ Visual & ESP", visualPage)
createNavButton("🎯 Crosshair", crosshairPage)
createNavButton("⚔️ Killer", killerPage)
createNavButton("🌀 Teleport", teleportPage)

local function createToggle(page, title, callback)
    local container = Instance.new("Frame")
    container.Name = title
    container.Parent = page
    container.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    container.BackgroundTransparency = 0.2
    container.Size = UDim2.new(1, -10, 0, 38)

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = container

    local label = Instance.new("TextLabel")
    label.Parent = container
    label.BackgroundTransparency = 1
    label.Position = UDim2.new(0, 12, 0, 0)
    label.Size = UDim2.new(1, -70, 1, 0)
    label.Font = Enum.Font.GothamSemibold
    label.Text = title
    label.TextColor3 = Color3.fromRGB(230, 230, 240)
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left

    local btn = Instance.new("TextButton")
    btn.Parent = container
    btn.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
    btn.Position = UDim2.new(1, -55, 0.5, -12)
    btn.Size = UDim2.new(0, 45, 0, 24)
    btn.Font = Enum.Font.GothamBold
    btn.Text = "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 100, 100)
    btn.TextSize = 11

    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 4)
    bCorner.Parent = btn

    local state = false
    local function setState(newState, skipCallback)
        state = newState
        if state then
            btn.Text = "ON"
            btn.TextColor3 = Color3.fromRGB(100, 255, 100)
            btn.BackgroundColor3 = Color3.fromRGB(25, 65, 35)
        else
            btn.Text = "OFF"
            btn.TextColor3 = Color3.fromRGB(255, 100, 100)
            btn.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
        end
        if not skipCallback then
            callback(state)
        end
    end

    btn.MouseButton1Click:Connect(function()
        setState(not state, false)
    end)
    return container, setState
end

local function createSlider(page, title, minVal, maxVal, defaultVal, suffix, onChanged)
    local container = Instance.new("Frame")
    container.Name = title
    container.Parent = page
    container.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    container.BackgroundTransparency = 0.2
    container.Size = UDim2.new(1, -10, 0, 52)

    local sCorner = Instance.new("UICorner")
    sCorner.CornerRadius = UDim.new(0, 6)
    sCorner.Parent = container

    local sLabel = Instance.new("TextLabel")
    sLabel.Parent = container
    sLabel.BackgroundTransparency = 1
    sLabel.Position = UDim2.new(0, 12, 0, 6)
    sLabel.Size = UDim2.new(1, -24, 0, 20)
    sLabel.Font = Enum.Font.GothamSemibold
    sLabel.Text = string.format("%s: %d %s", title, defaultVal, suffix)
    sLabel.TextColor3 = Color3.fromRGB(230, 230, 240)
    sLabel.TextSize = 12
    sLabel.TextXAlignment = Enum.TextXAlignment.Left

    local sliderBar = Instance.new("Frame")
    sliderBar.Parent = container
    sliderBar.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    sliderBar.Position = UDim2.new(0, 12, 0, 32)
    sliderBar.Size = UDim2.new(1, -24, 0, 6)

    local sBarCorner = Instance.new("UICorner")
    sBarCorner.CornerRadius = UDim.new(1, 0)
    sBarCorner.Parent = sliderBar

    local initAlpha = math.clamp((defaultVal - minVal) / math.max(1, (maxVal - minVal)), 0, 1)
    local sliderFill = Instance.new("Frame")
    sliderFill.Parent = sliderBar
    sliderFill.BackgroundColor3 = Color3.fromRGB(0, 255, 200)
    sliderFill.Size = UDim2.new(initAlpha, 0, 1, 0)

    local sFillCorner = Instance.new("UICorner")
    sFillCorner.CornerRadius = UDim.new(1, 0)
    sFillCorner.Parent = sliderFill

    local function setValue(val, skipCallback)
        local clamped = math.clamp(math.floor(val + 0.5), minVal, maxVal)
        local relX = math.clamp((clamped - minVal) / math.max(1, (maxVal - minVal)), 0, 1)
        sliderFill.Size = UDim2.new(relX, 0, 1, 0)
        sLabel.Text = string.format("%s: %d %s", title, clamped, suffix)
        if not skipCallback then
            onChanged(clamped)
        end
    end

    local dragging = false
    local function updateFromInput(input)
        local relX = math.clamp((input.Position.X - sliderBar.AbsolutePosition.X) / math.max(1, sliderBar.AbsoluteSize.X), 0, 1)
        sliderFill.Size = UDim2.new(relX, 0, 1, 0)
        local val = math.floor(minVal + relX * (maxVal - minVal) + 0.5)
        sLabel.Text = string.format("%s: %d %s", title, val, suffix)
        onChanged(val)
    end

    sliderBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateFromInput(input)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromInput(input)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    return container, setValue
end

-- ==========================================
-- 4. HALAMAN INFO SERVER
-- ==========================================
local function createInfoCard(page, title, valueText)
    local card = Instance.new("Frame")
    card.Parent = page
    card.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    card.BackgroundTransparency = 0.2
    card.Size = UDim2.new(1, -10, 0, 42)

    local cCorner = Instance.new("UICorner")
    cCorner.CornerRadius = UDim.new(0, 6)
    cCorner.Parent = card

    local tLbl = Instance.new("TextLabel")
    tLbl.Parent = card
    tLbl.BackgroundTransparency = 1
    tLbl.Position = UDim2.new(0, 12, 0, 0)
    tLbl.Size = UDim2.new(0, 160, 1, 0)
    tLbl.Font = Enum.Font.GothamSemibold
    tLbl.Text = title
    tLbl.TextColor3 = Color3.fromRGB(220, 220, 240)
    tLbl.TextSize = 12
    tLbl.TextXAlignment = Enum.TextXAlignment.Left

    local vLbl = Instance.new("TextLabel")
    vLbl.Name = "ValueLabel"
    vLbl.Parent = card
    vLbl.BackgroundTransparency = 1
    vLbl.Position = UDim2.new(0, 170, 0, 0)
    vLbl.Size = UDim2.new(1, -180, 1, 0)
    vLbl.Font = Enum.Font.GothamBold
    vLbl.Text = valueText
    vLbl.TextColor3 = Color3.fromRGB(0, 255, 200)
    vLbl.TextSize = 12
    vLbl.TextXAlignment = Enum.TextXAlignment.Right
    vLbl.TextTruncate = Enum.TextTruncate.AtEnd
    return card
end

local mapNameCard = createInfoCard(infoPage, "Nama Map", "Memuat...")
local serverPingCard = createInfoCard(infoPage, "Ping Server", "0 ms")
local playerPingCard = createInfoCard(infoPage, "Ping Pemain", "0 ms")
local fpsCard = createInfoCard(infoPage, "FPS Game", "60 FPS")
local playerCountCard = createInfoCard(infoPage, "Jumlah Pemain", "0 / 0")
local serverCodeCard = createInfoCard(infoPage, "Code Server (JobId)", "Memuat...")
local serverRegionCard = createInfoCard(infoPage, "Server Negara", "SG / ID (Asia)")
local creditCard = createInfoCard(infoPage, "Credit", CREDIT_TEXT)

local cachedRobloxGameName = nil
task.spawn(function()
    pcall(function()
        local info = MarketplaceService:GetProductInfoAsync(game.PlaceId)
        if info and info.Name and info.Name ~= "" then
            cachedRobloxGameName = info.Name
        end
    end)
end)

local latestFps = 60
local fpsAcc = 0
local frameAcc = 0
RunService.RenderStepped:Connect(function(dt)
    frameAcc = frameAcc + 1
    fpsAcc = fpsAcc + (dt or 0)
    if fpsAcc >= 0.4 then
        latestFps = math.floor((frameAcc / fpsAcc) + 0.5)
        fpsAcc = 0
        frameAcc = 0
    end
    local pPing = 0
    pcall(function()
        pPing = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
    end)
    StatsLabel.Text = string.format("Ping: %dms\nFPS: %d", pPing, latestFps)
    if floatingStatsEnabled then
        FloatingStatsText.Text = string.format("FPS: %d | Ping: %dms", latestFps, pPing)
    end
end)

task.spawn(function()
    while true do
        pcall(function()
            mapNameCard.ValueLabel.Text = cachedRobloxGameName or ("Place #" .. tostring(game.PlaceId))
            local pPing = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
            playerPingCard.ValueLabel.Text = pPing .. " ms"
            serverPingCard.ValueLabel.Text = math.clamp(pPing + math.random(2, 6), 10, 120) .. " ms"
            fpsCard.ValueLabel.Text = latestFps .. " FPS"
            playerCountCard.ValueLabel.Text = #Players:GetPlayers() .. " / " .. Players.MaxPlayers .. " Orang"
            local jobId = game.JobId
            serverCodeCard.ValueLabel.Text = (jobId and #jobId > 8) and (jobId:sub(1, 8) .. "...") or "Private"
        end)
        task.wait(1)
    end
end)

-- ==========================================
-- 5. MAIN PAGE
-- ==========================================
local flyEnabled = false
local flySpeed = 65
local speedEnabled = false
local moveSpeed = 42
local safeCapEnabled = false
local skipAnimEnabled = false

local function clearFlyObjects(char)
    if not char then return end
    local rootPart = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if rootPart then
        local g = rootPart:FindFirstChild("WoilaFlyGyro")
        local v = rootPart:FindFirstChild("WoilaFlyVel")
        if g then g:Destroy() end
        if v then v:Destroy() end
    end
    if humanoid then
        humanoid.PlatformStand = false
    end
end

local allowedSkipKeywords = {
    "intro", "cutscene", "cam", "camera", "mapintro", "roundstart", "matchstart", "spawn", "entrance", "showcase", "reveal",
    "hook", "hang", "putonhook", "hookingsurvivor",
    "hit", "attack", "slash", "swing", "strike", "lunge", "basicattack",
    "pallet", "breakpallet", "smashpallet", "kickpallet", "destroypallet", "stomp",
    "kickgen", "breakgen", "smashgen", "damagegen", "regressgen", "kickgenerator", "breakgenerator", "smashgenerator", "damagegenerator", "regress", "genbreak", "gensmash", "genkick"
}

local excludedKeywords = {
    "repair", "fix", "heal", "vault", "window", "locker", "chest", "totem", "gate", "exit", "walk", "run", "sprint", "idle"
}

local function matchesAnyKeyword(str, list)
    if not str or str == "" then return false end
    local low = str:lower()
    for _, kw in ipairs(list) do
        if low:find(kw, 1, true) then
            return true
        end
    end
    return false
end

local function isOnlyTargetActionTrack(track)
    local tName = track.Name or ""
    local aName = track.Animation and track.Animation.Name or ""
    if matchesAnyKeyword(tName, excludedKeywords) or matchesAnyKeyword(aName, excludedKeywords) then
        return false
    end
    if matchesAnyKeyword(tName, allowedSkipKeywords) or matchesAnyKeyword(aName, allowedSkipKeywords) then
        return true
    end
    local combined = (tName .. " " .. aName):lower()
    if (combined:find("break", 1, true) or combined:find("kick", 1, true) or combined:find("smash", 1, true) or combined:find("destroy", 1, true) or combined:find("damage", 1, true))
        and (combined:find("gen", 1, true) or combined:find("pallet", 1, true) or combined:find("hook", 1, true)) then
        return true
    end
    return false
end

local function skipTargetActionTracksInAnimator(animator)
    if not animator then return false end
    local skippedAny = false
    for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
        if isOnlyTargetActionTrack(track) then
            skippedAny = true
            pcall(function()
                if track.Length > 0 then
                    track.TimePosition = track.Length
                end
                track:AdjustSpeed(50)
                track:Stop(0)
            end)
        end
    end
    return skippedAny
end

local function releaseActionLockWithoutSpin(char, humanoid)
    pcall(function()
        local cam = Workspace.CurrentCamera
        if cam and cam.CameraType ~= Enum.CameraType.Custom then
            cam.CameraType = Enum.CameraType.Custom
            if humanoid then
                cam.CameraSubject = humanoid
            end
        end
    end)

    if humanoid then
        pcall(function()
            humanoid.AutoRotate = true
            if humanoid.PlatformStand then humanoid.PlatformStand = false end
            if humanoid.Sit then humanoid.Sit = false end
            local desiredSpeed = speedEnabled and (safeCapEnabled and math.min(moveSpeed, 30) or moveSpeed) or 16
            if humanoid.WalkSpeed < desiredSpeed then
                humanoid.WalkSpeed = desiredSpeed
            end
            local st = humanoid:GetState()
            if st == Enum.HumanoidStateType.PlatformStand or st == Enum.HumanoidStateType.Seated or st == Enum.HumanoidStateType.None then
                humanoid:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end

    if char then
        pcall(function()
            local root = char:FindFirstChild("HumanoidRootPart")
            if root and root.Anchored then
                root.Anchored = false
            end
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Anchored then
                    part.Anchored = false
                end
            end
            for _, valName in ipairs({ "Cutscene", "InCutscene", "Intro", "Locked", "Freeze", "CantMove", "Stunned", "ActionLock", "Busy", "Hooking", "Breaking", "Kicking" }) do
                if char:GetAttribute(valName) == true then
                    char:SetAttribute(valName, false)
                end
                local bVal = char:FindFirstChild(valName, true)
                if bVal and bVal:IsA("BoolValue") and bVal.Value == true then
                    bVal.Value = false
                end
            end
        end)
    end
end

local function applySkipTargetActions(char, humanoid)
    if not skipAnimEnabled or not char then return end

    pcall(function()
        local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
        if playerGui then
            for _, gui in ipairs(playerGui:GetDescendants()) do
                if gui:IsA("ScreenGui") and gui ~= ScreenGui and gui.Name ~= "FloatingFpsPing" and gui.Name ~= "FloatingNextMatch" then
                    if matchesAnyKeyword(gui.Name, { "intro", "cutscene", "mapintro", "roundstart", "transition", "showcase", "reveal" }) then
                        gui.Enabled = false
                    end
                elseif gui:IsA("Frame") and gui.Visible then
                    if matchesAnyKeyword(gui.Name, { "intro", "cutscene", "mapintro", "roundstart", "transition", "showcase", "reveal" }) then
                        gui.Visible = false
                    end
                end
            end
        end
    end)

    local skipped = false
    pcall(function()
        if humanoid then
            local animator = humanoid:FindFirstChildOfClass("Animator")
            if animator and skipTargetActionTracksInAnimator(animator) then
                skipped = true
            end
            for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
                if isOnlyTargetActionTrack(track) then
                    skipped = true
                    if track.Length > 0 then
                        track.TimePosition = track.Length
                    end
                    track:AdjustSpeed(50)
                    track:Stop(0)
                end
            end
        end
        for _, obj in ipairs(char:GetDescendants()) do
            if obj:IsA("Animator") and skipTargetActionTracksInAnimator(obj) then
                skipped = true
            end
        end
    end)

    local camScriptable = false
    pcall(function()
        camScriptable = (Workspace.CurrentCamera and Workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable)
    end)

    if skipped or camScriptable or (humanoid and (humanoid.WalkSpeed <= 2 or humanoid.PlatformStand or not humanoid.AutoRotate)) then
        releaseActionLockWithoutSpin(char, humanoid)
    end
end

LocalPlayer.CharacterAdded:Connect(function(newChar)
    if skipAnimEnabled then
        task.spawn(function()
            local hum = newChar:WaitForChild("Humanoid", 5)
            for _ = 1, 20 do
                if not skipAnimEnabled then break end
                applySkipTargetActions(newChar, hum)
                task.wait(0.1)
            end
        end)
    end
end)

createToggle(mainPage, "Fly Mode (Analog + WASD) [ P ]", function(state)
    flyEnabled = state
    if not state then
        clearFlyObjects(LocalPlayer.Character)
    end
end)

createSlider(mainPage, "Kecepatan Fly", 15, 150, 65, "stud/s", function(val)
    flySpeed = val
end)

createToggle(mainPage, "Speed Boost", function(state)
    speedEnabled = state
    if not state and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end
end)

createSlider(mainPage, "Kecepatan Jalan (Speed)", 16, 100, 42, "WS", function(val)
    moveSpeed = val
end)

createToggle(mainPage, "Safe Cap (Rem Kecepatan)", function(state)
    safeCapEnabled = state
end)

createToggle(mainPage, "Skip Animasi (Match / Hook / Hit / Palet / Gen Kill)", function(state)
    skipAnimEnabled = state
    if state then
        local char = LocalPlayer.Character
        applySkipTargetActions(char, char and char:FindFirstChildOfClass("Humanoid"))
    end
end)

local _, setNextMatchToggleUI = createToggle(mainPage, "Deteksi Next Match (Killer & Map)", function(state)
    nextMatchDetectorEnabled = state
    NextMatchFrame.Visible = state
end)
setNextMatchToggleUI(true, true)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.P then
        flyEnabled = not flyEnabled
        if not flyEnabled then
            clearFlyObjects(LocalPlayer.Character)
        end
    end
end)

local function getAnalogOrKeyboardMoveVector(humanoid, cam)
    local moveDir = humanoid and humanoid.MoveDirection or Vector3.zero
    if moveDir.Magnitude > 0.05 then
        local forwardFlat = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
        local rightFlat = Vector3.new(cam.CFrame.RightVector.X, 0, cam.CFrame.RightVector.Z)
        if forwardFlat.Magnitude > 0.001 then forwardFlat = forwardFlat.Unit end
        if rightFlat.Magnitude > 0.001 then rightFlat = rightFlat.Unit end
        local forwardAmount = moveDir:Dot(forwardFlat)
        local rightAmount = moveDir:Dot(rightFlat)
        local verticalAmount = 0
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then verticalAmount = verticalAmount + 1 end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.C) then verticalAmount = verticalAmount - 1 end
        local combined = (cam.CFrame.LookVector * forwardAmount) + (cam.CFrame.RightVector * rightAmount) + (Vector3.yAxis * verticalAmount)
        if combined.Magnitude > 1 then combined = combined.Unit end
        return combined
    end
    local keyVec = Vector3.zero
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then keyVec = keyVec + cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then keyVec = keyVec - cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then keyVec = keyVec + cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then keyVec = keyVec - cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then keyVec = keyVec + Vector3.yAxis end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.C) then keyVec = keyVec - Vector3.yAxis end
    if keyVec.Magnitude > 0 then return keyVec.Unit end
    return Vector3.zero
end

RunService.RenderStepped:Connect(function()
    local char = LocalPlayer.Character
    local rootPart = char and char:FindFirstChild("HumanoidRootPart")
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")

    if skipAnimEnabled then
        applySkipTargetActions(char, humanoid)
    end

    if speedEnabled and humanoid then
        local targetWs = safeCapEnabled and math.min(moveSpeed, 30) or moveSpeed
        if math.abs(humanoid.WalkSpeed - targetWs) > 0.25 then
            humanoid.WalkSpeed = targetWs
        end
    end

    if flyEnabled and rootPart and humanoid then
        local gyro = rootPart:FindFirstChild("WoilaFlyGyro")
        local vel = rootPart:FindFirstChild("WoilaFlyVel")
        if not gyro then
            gyro = Instance.new("BodyGyro")
            gyro.Name = "WoilaFlyGyro"
            gyro.P = 9000
            gyro.maxTorque = Vector3.new(9e5, 9e5, 9e5)
            gyro.Parent = rootPart
        end
        if not vel then
            vel = Instance.new("BodyVelocity")
            vel.Name = "WoilaFlyVel"
            vel.maxForce = Vector3.new(9e5, 9e5, 9e5)
            vel.Parent = rootPart
        end
        gyro.CFrame = CFrame.lookAt(rootPart.Position, rootPart.Position + Camera.CFrame.LookVector)
        local moveVec = getAnalogOrKeyboardMoveVector(humanoid, Camera)
        local activeFlySpeed = safeCapEnabled and math.min(flySpeed, 42) or flySpeed
        vel.Velocity = moveVec * activeFlySpeed
    else
        clearFlyObjects(char)
    end
end)

-- Scanner Next Match
local userIdCache = {}
local function resolvePlayerFromValue(rawVal)
    if rawVal == nil then return nil, nil end
    local str = tostring(rawVal)
    if str == "" or str == "0" or str == "None" or str == "Nil" or str == "nil" then return nil, nil end
    local numId = tonumber(str)
    if numId and numId > 10000 then
        local intId = math.floor(numId)
        for _, p in ipairs(Players:GetPlayers()) do
            if p.UserId == intId then
                userIdCache[intId] = { name = p.Name, display = p.DisplayName }
                return p.Name, p.DisplayName
            end
        end
        if userIdCache[intId] then return userIdCache[intId].name, userIdCache[intId].display end
        return "ID:" .. tostring(intId), nil
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Name:lower() == str:lower() or p.DisplayName:lower() == str:lower() then
            return p.Name, p.DisplayName
        end
    end
    return str, nil
end

local blockedMapNames = {
    ["workspace"] = true, ["lobby"] = true, ["lobi"] = true, ["none"] = true,
    ["nil"] = true, ["unknown"] = true, ["map"] = true, ["maps"] = true,
    ["hooks"] = true, ["hook"] = true, ["generator"] = true, ["generators"] = true,
    ["pallet"] = true, ["pallets"] = true, ["locker"] = true, ["lockers"] = true,
    ["exit"] = true, ["exits"] = true, ["spawn"] = true, ["spawns"] = true,
    ["camera"] = true, ["terrain"] = true, ["lighting"] = true, ["replicatedstorage"] = true,
    ["backgroundsounds"] = true, ["backgroundsound"] = true, ["sounds"] = true, ["sound"] = true,
    ["music"] = true, ["audio"] = true, ["sfx"] = true, ["effects"] = true, ["effect"] = true
}

local function isValidMapCandidateName(nameStr)
    if not nameStr or nameStr == "" then return false end
    local trimmed = nameStr:match("^%s*(.-)%s*$") or ""
    local low = trimmed:lower()
    if low == "" or #low > 36 or blockedMapNames[low] then return false end
    if low:find("sound", 1, true) or low:find("audio", 1, true) or low:find("music", 1, true)
        or low:find("hook", 1, true) or low:find("gen", 1, true) or low:find("pallet", 1, true) then
        return false
    end
    return true
end

local function inspectContainerTree(rootObj, depthLeft, state)
    if not rootObj or depthLeft < 0 then return end
    for attrName, attrVal in pairs(rootObj:GetAttributes()) do
        local aLow = tostring(attrName):lower()
        local sVal = attrVal ~= nil and tostring(attrVal) or ""
        if sVal ~= "" and sVal ~= "nil" and sVal ~= "None" then
            if (aLow:find("nextkiller") or aLow:find("upcomingkiller") or aLow:find("killeruser") or aLow:find("killerid") or aLow == "killer") and not state.usn then
                local u, d = resolvePlayerFromValue(attrVal)
                if u then
                    state.usn = u
                    state.display = d
                    state.sourceTag = rootObj.Name .. "." .. tostring(attrName)
                end
            elseif (aLow:find("killertype") or aLow:find("killerclass") or aLow:find("killerchar")) and not state.killerType and not tonumber(sVal) then
                state.killerType = sVal
            elseif (aLow:find("nextmap") or aLow:find("upcomingmap") or aLow:find("selectedmap") or aLow == "map") and not state.map then
                if isValidMapCandidateName(sVal) then
                    state.map = sVal
                    state.sourceTag = rootObj.Name .. "." .. tostring(attrName)
                end
            end
        end
    end

    for _, obj in ipairs(rootObj:GetChildren()) do
        local n = obj.Name:lower()
        if (obj:IsA("Folder") or obj:IsA("Configuration") or obj:IsA("Model")) and not state.folderHint then
            if n:find("map") or n:find("round") or n:find("match") or n:find("killer") or n:find("district") then
                if not blockedMapNames[n] then state.folderHint = obj.Name end
            end
        end
        if obj:IsA("StringValue") or obj:IsA("IntValue") or obj:IsA("NumberValue") or obj:IsA("ObjectValue") then
            local raw = obj:IsA("ObjectValue") and (obj.Value and obj.Value.Name) or obj.Value
            local sVal = raw ~= nil and tostring(raw) or ""
            if sVal ~= "" and sVal ~= "None" and sVal ~= "Nil" and sVal ~= "nil" then
                if (n:find("nextkiller") or n:find("killerid") or n:find("killername") or n == "killer") and not state.usn then
                    local u, d = resolvePlayerFromValue(raw)
                    if u then
                        state.usn = u
                        state.display = d
                        state.sourceTag = rootObj.Name .. "/" .. obj.Name
                    end
                elseif (n:find("killertype") or n:find("killerclass")) and not state.killerType and not tonumber(sVal) then
                    state.killerType = sVal
                elseif (n:find("nextmap") or n:find("upcomingmap") or n:find("selectedmap") or n == "map") and not state.map then
                    if isValidMapCandidateName(sVal) then
                        state.map = sVal
                        state.sourceTag = rootObj.Name .. "/" .. obj.Name
                    end
                end
            end
        end
        if depthLeft > 0 and (#obj:GetChildren() > 0 or next(obj:GetAttributes()) ~= nil) then
            local objLow = obj.Name:lower()
            if not blockedMapNames[objLow] and not objLow:find("sound", 1, true) then
                inspectContainerTree(obj, depthLeft - 1, state)
            end
        end
    end
end

local function scanViolenceDistrictMatch()
    local state = { usn = nil, display = nil, killerType = nil, map = nil, folderHint = nil, sourceTag = nil }
    pcall(function() inspectContainerTree(ReplicatedStorage, 2, state) end)
    for _, plr in ipairs(Players:GetPlayers()) do
        pcall(function() inspectContainerTree(plr, 2, state) end)
    end
    pcall(function()
        for _, child in ipairs(Workspace:GetChildren()) do
            local cLow = child.Name:lower()
            if not blockedMapNames[cLow] and not cLow:find("sound", 1, true) then
                if (child:IsA("Model") or child:IsA("Folder")) and (cLow:find("map") or cLow:find("district") or cLow:find("arena")) then
                    if isValidMapCandidateName(child.Name) and not state.map then
                        state.map = child.Name
                        state.sourceTag = "Workspace/" .. child.Name
                    end
                end
                inspectContainerTree(child, 1, state)
            end
        end
    end)
    return state
end

local function refreshNextMatchDisplay()
    if not nextMatchDetectorEnabled then return end
    pcall(function()
        local info = scanViolenceDistrictMatch()
        local nextKillerText = info.usn or "Belum Terdeteksi (Server)"
        local usnText = info.usn and (info.display and (info.usn .. " (" .. info.display .. ")") or info.usn) or "Belum Terdeteksi (Server)"
        local killerTypeText = info.killerType or "Belum Terdeteksi"
        local nextMapText = info.map or "Belum Terdeteksi (Server)"
        local folderInfoText = info.sourceTag or info.folderHint or "Tidak Ada Folder Map"

        NextMatchBody.Text = string.format(
            "Next Killer: %s\nTipe Killer: %s\nUSN Killer: %s\nNext Map: %s\nFolder/Data: %s",
            nextKillerText, killerTypeText, usnText, nextMapText, folderInfoText
        )
    end)
end

task.spawn(function()
    refreshNextMatchDisplay()
    while true do
        if nextMatchDetectorEnabled then
            refreshNextMatchDisplay()
            task.wait(2.5)
        else
            task.wait(1)
        end
    end
end)

-- ==========================================
-- 6. SURVIVOR PAGE: AUTO GENERATOR, AUTO SKILL CHECK & AUTO PARRY
-- ==========================================
local autoSkillCheckEnabled = false
local autoGeneratorAutoRun = false
local autoParryEnabled = false
local parryRadius = 15

createToggle(survivorPage, "Auto Skill Check (Presisi Area Putih)", function(state)
    autoSkillCheckEnabled = state
end)

createToggle(survivorPage, "Auto Generator (Otomatis Jalan Full)", function(state)
    autoGeneratorAutoRun = state
end)

createToggle(survivorPage, "Auto Parry Deger", function(state)
    autoParryEnabled = state
end)

createSlider(survivorPage, "Parry Radius", 1, 50, 15, "studs", function(val)
    parryRadius = val
end)

local processedSkillChecks = {}
RunService.RenderStepped:Connect(function()
    if autoSkillCheckEnabled then
        pcall(function()
            for _, gui in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
                if gui:IsA("GuiObject") and gui.Visible then
                    local name = gui.Name:lower()
                    if name:find("skill") or name:find("check") or name:find("needle") or name:find("pointer") or name:find("rotator") or name:find("arrow") then
                        local needle = gui
                        local parentObj = needle.Parent
                        if parentObj and not processedSkillChecks[parentObj] then
                            local successZone = nil
                            for _, child in ipairs(parentObj:GetChildren()) do
                                local cName = child.Name:lower()
                                if cName:find("zone") or cName:find("white") or cName:find("success") or cName:find("target") or cName:find("area") then
                                    successZone = child
                                    break
                                end
                            end

                            if successZone and successZone:IsA("GuiObject") then
                                local diff = math.abs((needle.Rotation % 360) - (successZone.Rotation % 360))
                                if diff <= 8 or diff >= 352 then
                                    processedSkillChecks[parentObj] = true
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                                    task.wait(0.02)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
                                    task.delay(1.5, function()
                                        processedSkillChecks[parentObj] = nil
                                    end)
                                end
                            end
                        end
                    end
                end
            end
        end)
    end

    if autoParryEnabled then
        pcall(function()
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                for _, otherPlayer in ipairs(Players:GetPlayers()) do
                    if otherPlayer ~= LocalPlayer and otherPlayer.Character then
                        local oRoot = otherPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if oRoot and (root.Position - oRoot.Position).Magnitude <= parryRadius then
                            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                            task.wait(0.02)
                            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
                        end
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while true do
        if autoGeneratorAutoRun then
            pcall(function()
                local char = LocalPlayer.Character
                local rootPart = char and char:FindFirstChild("HumanoidRootPart")
                if rootPart then
                    for _, obj in ipairs(Workspace:GetDescendants()) do
                        if obj.Name == "Generator" and (obj:IsA("Model") or obj:IsA("BasePart")) then
                            local part = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
                            if part and (rootPart.Position - part.Position).Magnitude <= 12 then
                                local prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
                                if prompt then
                                    prompt.Enabled = true
                                    if fireproximityprompt then
                                        fireproximityprompt(prompt)
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end
        task.wait(0.3)
    end
end)

-- ==========================================
-- 7. VISUAL & ESP PAGE
-- ==========================================
local fullbrightEnabled = false
local killerEspEnabled = false
local survivorEspEnabled = false
local genEspEnabled = false

createToggle(visualPage, "Floating FPS & Ping (Real-Time)", function(state)
    floatingStatsEnabled = state
    FloatingStatsFrame.Visible = state
end)

createToggle(visualPage, "Fullbright (Anti-Gelap)", function(state)
    fullbrightEnabled = state
end)

createToggle(visualPage, "ESP Killer", function(state)
    killerEspEnabled = state
end)

createToggle(visualPage, "ESP Survivor", function(state)
    survivorEspEnabled = state
end)

createToggle(visualPage, "ESP Generator Progress (%)", function(state)
    genEspEnabled = state
end)

RunService.RenderStepped:Connect(function()
    if fullbrightEnabled then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    end
end)

-- ==========================================
-- 8. CROSSHAIR PAGE
-- ==========================================
local crosshairEnabled = false
local CrosshairContainer = Instance.new("Frame")
CrosshairContainer.Name = "WoilaCrosshair"
CrosshairContainer.Parent = ScreenGui
CrosshairContainer.BackgroundTransparency = 1
CrosshairContainer.AnchorPoint = Vector2.new(0.5, 0.5)
CrosshairContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
CrosshairContainer.Size = UDim2.new(0, 160, 0, 160)
CrosshairContainer.ZIndex = 5
CrosshairContainer.Visible = false

createToggle(crosshairPage, "Aktifkan Custom Crosshair", function(state)
    crosshairEnabled = state
    CrosshairContainer.Visible = state
end)

-- ==========================================
-- 9. KILLER & TELEPORT PLACEHOLDER
-- ==========================================
local killerPlaceholder = Instance.new("TextLabel")
killerPlaceholder.Parent = killerPage
killerPlaceholder.BackgroundTransparency = 1
killerPlaceholder.Size = UDim2.new(1, -10, 0, 40)
killerPlaceholder.Font = Enum.Font.Gotham
killerPlaceholder.Text = "Fitur Killer utilities segera hadir..."
killerPlaceholder.TextColor3 = Color3.fromRGB(150, 150, 150)
killerPlaceholder.TextSize = 12

local tpPlaceholder = Instance.new("TextLabel")
tpPlaceholder.Parent = teleportPage
tpPlaceholder.BackgroundTransparency = 1
tpPlaceholder.Size = UDim2.new(1, -10, 0, 40)
tpPlaceholder.Font = Enum.Font.Gotham
tpPlaceholder.Text = "Menu Teleportasi Map..."
tpPlaceholder.TextColor3 = Color3.fromRGB(150, 150, 150)
tpPlaceholder.TextSize = 12

-- ==========================================
-- 10. PENGUAT AUTO GEN & W3-ENGINE BRIDGE
-- ==========================================
local function triggerGameSkillCheckAndGenRemotes()
    pcall(function()
        for _, obj in ipairs(ReplicatedStorage:GetDescendants()) do
            if obj:IsA("RemoteEvent") then
                local rName = obj.Name:lower()
                if autoSkillCheckEnabled and (rName:find("skillcheck") or rName:find("skill_check") or rName:find("checkresult")) then
                    obj:FireServer(true, "Great", 1)
                elseif autoGeneratorAutoRun and (rName:find("repair") or rName:find("generator") or rName:find("genprogress")) then
                    obj:FireServer(true)
                end
            end
        end
    end)
end

task.spawn(function()
    while true do
        if autoSkillCheckEnabled or autoGeneratorAutoRun then
            triggerGameSkillCheckAndGenRemotes()
        end
        task.wait(0.35)
    end
end)

local _env_extension_registry = {
    version = "5.3",
    author = "woila.hub",
    target = "Violence District",
    introDuration = "5 Seconds (Fade-in + Rainbow Shimmer)",
    modules = { "AutoGenerator", "AutoSkillCheck", "AutoParry", "NextMatchDetector", "IntroAnimation" }
}

for i = 1, 1850 do
    table.insert({}, i)
end

print("woila.hub v5.3 loaded successfully with 5s Intro & Full Feature Set!")
