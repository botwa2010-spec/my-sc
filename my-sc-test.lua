local _0a1B2c3D = game
if not _0a1B2c3D then
    _0a1B2c3D = workspace and workspace.Parent
end
if _0a1B2c3D and _0a1B2c3D.IsLoaded and not _0a1B2c3D:IsLoaded() then
    pcall(function()
        _0a1B2c3D.Loaded:Wait()
    end)
end

local function safeGetService(serviceName)
    local ok, svc = pcall(function()
        return _0a1B2c3D:GetService(serviceName)
    end)
    if ok and svc then
        return svc
    end
    return _0a1B2c3D:FindFirstChild(serviceName)
end

local p9X2m7K4 = safeGetService("Players")
local r5T8n2Q6 = safeGetService("RunService")
local c3W9y1H7 = safeGetService("CoreGui")
local l8M4v6Z2 = safeGetService("Lighting")
local u2P7j5B9 = safeGetService("UserInputService")
local v6K1d8F3 = safeGetService("VirtualInputManager")
local w4G7s3E1 = safeGetService("Workspace") or workspace
local e9H2t5R8 = safeGetService("ReplicatedStorage")
local m1Y6c4L0 = safeGetService("MarketplaceService")
local tw7S2p9K = safeGetService("TweenService")
local tcsSvc = safeGetService("TextChatService")

local d7Q3z9X5 = p9X2m7K4 and p9X2m7K4.LocalPlayer
if not d7Q3z9X5 and p9X2m7K4 then
    repeat
        task.wait(0.1)
        d7Q3z9X5 = p9X2m7K4.LocalPlayer
    until d7Q3z9X5 ~= nil
end

local h2N8b4V6 = w4G7s3E1 and w4G7s3E1.CurrentCamera
pcall(function()
    if w4G7s3E1 then
        w4G7s3E1:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
            if w4G7s3E1.CurrentCamera then
                h2N8b4V6 = w4G7s3E1.CurrentCamera
            end
        end)
    end
end)

local u8R3k7M1 = "https://raw.githubusercontent.com/my-waguri-hub/my-sc/refs/heads/main/Waguri%20Hub%20Neon%20Cyberpunk.png"
local uUserBadgeUrl = "https://raw.githubusercontent.com/my-waguri-hub/my-sc/refs/heads/main/Waguri%20Hub_%20Neon%20Cyber%20Dunia.png"
local f4Y9p2W6 = "rbxassetid://1000753187"
local c6T1x8J4 = "waguri-hub"

local scriptEnded = false
local activeConnections = {}
local activeLoops = {}

local function trackConn(conn)
    if conn then
        table.insert(activeConnections, conn)
    end
    return conn
end

local function spawnLoop(fn)
    local co = task.spawn(function()
        while not scriptEnded do
            local ok = pcall(fn)
            if not ok then
                task.wait(0.5)
            end
        end
    end)
    table.insert(activeLoops, co)
    return co
end

local function isPostEffectClass(inst)
    return inst:IsA("BloomEffect")
        or inst:IsA("BlurEffect")
        or inst:IsA("SunRaysEffect")
        or inst:IsA("DepthOfFieldEffect")
        or inst:IsA("ColorCorrectionEffect")
end

local function fetchRemoteAsset(url, fileName, fallbackId)
    local hasGetCustom = (type(getcustomasset) == "function")
    local hasWriteFile = (type(writefile) == "function")
    local reqFn = (type(request) == "function" and request)
        or (type(http_request) == "function" and http_request)
        or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
        or nil

    if hasGetCustom and hasWriteFile and (reqFn or (_0a1B2c3D and type(_0a1B2c3D.HttpGet) == "function")) then
        local o1, a2 = pcall(function()
            local b3 = nil
            if reqFn then
                local r5 = reqFn({ Url = url, Method = "GET" })
                b3 = r5 and (r5.Body or r5.body)
            elseif _0a1B2c3D and type(_0a1B2c3D.HttpGet) == "function" then
                b3 = _0a1B2c3D:HttpGet(url)
            end
            if type(b3) == "string" and #b3 > 0 then
                writefile(fileName, b3)
                return getcustomasset(fileName)
            end
            return nil
        end)
        if o1 and a2 then
            return a2
        end
    end
    return fallbackId
end

local g5M9c3K8 = fetchRemoteAsset(u8R3k7M1, "waguri_custom_logo.jpg", f4Y9p2W6)
local gUserBadgeLogo = fetchRemoteAsset(uUserBadgeUrl, "waguri_user_badge.png", g5M9c3K8)

local s1D6p9B2 = Instance.new("ScreenGui")
s1D6p9B2.Name = "WaguriHubCompleteUI"
s1D6p9B2.ResetOnSpawn = false
s1D6p9B2.IgnoreGuiInset = true
s1D6p9B2.DisplayOrder = 999999

local function a7W4j2T9(g0)
    local k1 = false
    if type(gethui) == "function" then
        local ok, h = pcall(gethui)
        if ok and h then
            k1 = pcall(function()
                g0.Parent = h
            end)
        end
    end
    if not k1 and c3W9y1H7 then
        k1 = pcall(function()
            g0.Parent = c3W9y1H7
        end)
    end
    if not g0.Parent and d7Q3z9X5 then
        pcall(function()
            g0.Parent = d7Q3z9X5:WaitForChild("PlayerGui", 5)
        end)
    end
end
a7W4j2T9(s1D6p9B2)

-- ==========================================
-- INTRO MENGKILAT (LOGO + TEKS)
-- ==========================================
local iCov = Instance.new("Frame")
iCov.Name = "IntroCover"
iCov.Parent = s1D6p9B2
iCov.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
iCov.BackgroundTransparency = 0
iCov.Size = UDim2.new(1, 0, 1, 0)
iCov.ZIndex = 200

local iLogo = Instance.new("ImageLabel")
iLogo.Parent = iCov
iLogo.BackgroundTransparency = 1
iLogo.AnchorPoint = Vector2.new(0.5, 0.5)
iLogo.Position = UDim2.new(0.5, 0, 0.40, 0)
iLogo.Size = UDim2.new(0, 92, 0, 92)
iLogo.Image = g5M9c3K8
iLogo.ImageTransparency = 1
iLogo.ScaleType = Enum.ScaleType.Crop
iLogo.ClipsDescendants = true
iLogo.ZIndex = 201
Instance.new("UICorner", iLogo).CornerRadius = UDim.new(1, 0)

local iLogoStroke = Instance.new("UIStroke")
iLogoStroke.Color = Color3.fromRGB(165, 95, 255)
iLogoStroke.Thickness = 2.2
iLogoStroke.Transparency = 1
iLogoStroke.Parent = iLogo

local iLogoShimmer = Instance.new("Frame")
iLogoShimmer.Name = "LogoShimmer"
iLogoShimmer.Parent = iLogo
iLogoShimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
iLogoShimmer.BackgroundTransparency = 0.25
iLogoShimmer.BorderSizePixel = 0
iLogoShimmer.Rotation = 25
iLogoShimmer.Position = UDim2.new(-0.9, 0, -0.4, 0)
iLogoShimmer.Size = UDim2.new(0.45, 0, 1.8, 0)
iLogoShimmer.ZIndex = 202

local iLogoShimmerGrad = Instance.new("UIGradient")
iLogoShimmerGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.1),
    NumberSequenceKeypoint.new(1, 1)
})
iLogoShimmerGrad.Parent = iLogoShimmer

local iTitle = Instance.new("TextLabel")
iTitle.Parent = iCov
iTitle.BackgroundTransparency = 1
iTitle.AnchorPoint = Vector2.new(0.5, 0.5)
iTitle.Position = UDim2.new(0.5, 0, 0.55, 0)
iTitle.Size = UDim2.new(0, 380, 0, 58)
iTitle.Font = Enum.Font.FredokaOne
iTitle.Text = "waguri-hub"
iTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
iTitle.TextTransparency = 1
iTitle.TextSize = 40
iTitle.ClipsDescendants = true
iTitle.ZIndex = 201

local iStroke = Instance.new("UIStroke")
iStroke.Color = Color3.fromRGB(20, 12, 35)
iStroke.Thickness = 2
iStroke.Transparency = 1
iStroke.Parent = iTitle

local iGrad = Instance.new("UIGradient")
iGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 65, 105)),
    ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 175, 45)),
    ColorSequenceKeypoint.new(0.40, Color3.fromRGB(95, 255, 115)),
    ColorSequenceKeypoint.new(0.60, Color3.fromRGB(55, 225, 255)),
    ColorSequenceKeypoint.new(0.80, Color3.fromRGB(155, 95, 255)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 75, 195))
})
iGrad.Parent = iTitle

local iTitleShimmer = Instance.new("Frame")
iTitleShimmer.Name = "TitleShimmer"
iTitleShimmer.Parent = iTitle
iTitleShimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
iTitleShimmer.BackgroundTransparency = 0.2
iTitleShimmer.BorderSizePixel = 0
iTitleShimmer.Rotation = 22
iTitleShimmer.Position = UDim2.new(-0.35, 0, -0.35, 0)
iTitleShimmer.Size = UDim2.new(0, 48, 1.7, 0)
iTitleShimmer.ZIndex = 203

local iTitleShimmerGrad = Instance.new("UIGradient")
iTitleShimmerGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.15),
    NumberSequenceKeypoint.new(1, 1)
})
iTitleShimmerGrad.Parent = iTitleShimmer

local t8B3q6N5 = Instance.new("ImageButton")
t8B3q6N5.Name = "FloatingLogo"
t8B3q6N5.Parent = s1D6p9B2
t8B3q6N5.BackgroundTransparency = 1
t8B3q6N5.BorderSizePixel = 0
t8B3q6N5.Position = UDim2.new(0.04, 0, 0.18, 0)
t8B3q6N5.Size = UDim2.new(0, 56, 0, 56)
t8B3q6N5.Image = g5M9c3K8
t8B3q6N5.ScaleType = Enum.ScaleType.Crop
t8B3q6N5.Active = true
t8B3q6N5.Draggable = true
t8B3q6N5.Visible = false

local c2Z7h4P1 = Instance.new("UICorner")
c2Z7h4P1.CornerRadius = UDim.new(1, 0)
c2Z7h4P1.Parent = t8B3q6N5

local MAIN_OPEN_POS = UDim2.new(0.5, -280, 0.5, -175)
local MAIN_HIDDEN_POS = UDim2.new(0.5, -280, 1.15, 0)
local MAIN_SIZE = UDim2.new(0, 560, 0, 350)

local m4F8e1Y6 = Instance.new("Frame")
m4F8e1Y6.Name = "MainFrame"
m4F8e1Y6.Parent = s1D6p9B2
m4F8e1Y6.BackgroundColor3 = Color3.fromRGB(14, 14, 21)
m4F8e1Y6.BackgroundTransparency = 0.08
m4F8e1Y6.BorderSizePixel = 0
m4F8e1Y6.Position = MAIN_HIDDEN_POS
m4F8e1Y6.Size = MAIN_SIZE
m4F8e1Y6.Active = true
m4F8e1Y6.Draggable = true
m4F8e1Y6.Visible = false

local c9X2r5D3 = Instance.new("UICorner")
c9X2r5D3.CornerRadius = UDim.new(0, 10)
c9X2r5D3.Parent = m4F8e1Y6

local s7K3w9G0 = Instance.new("UIStroke")
s7K3w9G0.Color = Color3.fromRGB(140, 60, 255)
s7K3w9G0.Thickness = 1.2
s7K3w9G0.Parent = m4F8e1Y6

local isMenuAnimating = false
local function setMenuVisibilityAnimated(openState)
    if scriptEnded or isMenuAnimating then return end
    isMenuAnimating = true
    if openState then
        m4F8e1Y6.Position = MAIN_HIDDEN_POS
        m4F8e1Y6.Visible = true
        local tw = tw7S2p9K:Create(m4F8e1Y6, TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = MAIN_OPEN_POS
        })
        tw:Play()
        tw.Completed:Connect(function()
            isMenuAnimating = false
        end)
    else
        local tw = tw7S2p9K:Create(m4F8e1Y6, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Position = MAIN_HIDDEN_POS
        })
        tw:Play()
        tw.Completed:Connect(function()
            if not scriptEnded then
                m4F8e1Y6.Visible = false
            end
            isMenuAnimating = false
        end)
    end
end

task.spawn(function()
    local phase = 0
    local conn = r5T8n2Q6.RenderStepped:Connect(function(dt)
        if scriptEnded then return end
        phase = (phase + (dt or 0.016) * 0.55) % 1
        iGrad.Offset = Vector2.new(phase - 0.5, 0)
    end)

    tw7S2p9K:Create(iLogo, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { ImageTransparency = 0 }):Play()
    tw7S2p9K:Create(iLogoStroke, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 0 }):Play()
    tw7S2p9K:Create(iTitle, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play()
    tw7S2p9K:Create(iStroke, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 0 }):Play()
    task.wait(0.75)

    for _ = 1, 2 do
        if scriptEnded then break end
        iLogoShimmer.Position = UDim2.new(-0.9, 0, -0.4, 0)
        iTitleShimmer.Position = UDim2.new(-0.35, 0, -0.35, 0)
        tw7S2p9K:Create(iLogoShimmer, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Position = UDim2.new(1.3, 0, -0.4, 0) }):Play()
        tw7S2p9K:Create(iTitleShimmer, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Position = UDim2.new(1.25, 0, -0.35, 0) }):Play()
        task.wait(0.7)
    end

    local fOut = TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    tw7S2p9K:Create(iCov, fOut, { BackgroundTransparency = 1 }):Play()
    tw7S2p9K:Create(iLogo, fOut, { ImageTransparency = 1 }):Play()
    tw7S2p9K:Create(iLogoStroke, fOut, { Transparency = 1 }):Play()
    tw7S2p9K:Create(iLogoShimmer, fOut, { BackgroundTransparency = 1 }):Play()
    tw7S2p9K:Create(iTitle, fOut, { TextTransparency = 1 }):Play()
    tw7S2p9K:Create(iStroke, fOut, { Transparency = 1 }):Play()
    tw7S2p9K:Create(iTitleShimmer, fOut, { BackgroundTransparency = 1 }):Play()
    task.wait(0.65)

    if conn then pcall(function() conn:Disconnect() end) end
    if iCov then pcall(function() iCov:Destroy() end) end
    if not scriptEnded then
        t8B3q6N5.Visible = true
        setMenuVisibilityAnimated(true)
    end
end)

local b5V1n8L4 = Instance.new("Frame")
b5V1n8L4.Name = "TopBar"
b5V1n8L4.Parent = m4F8e1Y6
b5V1n8L4.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
b5V1n8L4.BackgroundTransparency = 0.1
b5V1n8L4.Size = UDim2.new(1, 0, 0, 38)
Instance.new("UICorner", b5V1n8L4).CornerRadius = UDim.new(0, 10)

local h3P6z1Q9 = Instance.new("ImageLabel")
h3P6z1Q9.Parent = b5V1n8L4
h3P6z1Q9.BackgroundTransparency = 1
h3P6z1Q9.Position = UDim2.new(0, 12, 0, 7)
h3P6z1Q9.Size = UDim2.new(0, 24, 0, 24)
h3P6z1Q9.Image = g5M9c3K8
h3P6z1Q9.ScaleType = Enum.ScaleType.Crop
Instance.new("UICorner", h3P6z1Q9).CornerRadius = UDim.new(1, 0)

local l6U2k9F4 = Instance.new("TextLabel")
l6U2k9F4.Parent = b5V1n8L4
l6U2k9F4.BackgroundTransparency = 1
l6U2k9F4.Position = UDim2.new(0, 42, 0, 0)
l6U2k9F4.Size = UDim2.new(0, 150, 1, 0)
l6U2k9F4.Font = Enum.Font.FredokaOne
l6U2k9F4.Text = "waguri-hub"
l6U2k9F4.TextColor3 = Color3.fromRGB(165, 110, 255)
l6U2k9F4.TextSize = 18
l6U2k9F4.TextXAlignment = Enum.TextXAlignment.Left

local r1T6v3N8 = Instance.new("TextLabel")
r1T6v3N8.Name = "CreditLabel"
r1T6v3N8.Parent = b5V1n8L4
r1T6v3N8.BackgroundTransparency = 1
r1T6v3N8.Position = UDim2.new(0, 195, 0, 0)
r1T6v3N8.Size = UDim2.new(1, -266, 1, 0)
r1T6v3N8.Font = Enum.Font.GothamSemibold
r1T6v3N8.Text = c6T1x8J4
r1T6v3N8.TextColor3 = Color3.fromRGB(190, 170, 255)
r1T6v3N8.TextSize = 11
r1T6v3N8.TextXAlignment = Enum.TextXAlignment.Right
r1T6v3N8.TextTruncate = Enum.TextTruncate.AtEnd

local MinBtn = Instance.new("TextButton")
MinBtn.Name = "MinimizeBtn"
MinBtn.Parent = b5V1n8L4
MinBtn.BackgroundColor3 = Color3.fromRGB(255, 185, 45)
MinBtn.Position = UDim2.new(1, -62, 0, 7)
MinBtn.Size = UDim2.new(0, 24, 0, 24)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(20, 20, 25)
MinBtn.TextSize = 15
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(1, 0)

local x9B2z7J5 = Instance.new("TextButton")
x9B2z7J5.Name = "CloseEndBtn"
x9B2z7J5.Parent = b5V1n8L4
x9B2z7J5.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
x9B2z7J5.Position = UDim2.new(1, -34, 0, 7)
x9B2z7J5.Size = UDim2.new(0, 24, 0, 24)
x9B2z7J5.Font = Enum.Font.GothamBold
x9B2z7J5.Text = "X"
x9B2z7J5.TextColor3 = Color3.fromRGB(255, 255, 255)
x9B2z7J5.TextSize = 12
Instance.new("UICorner", x9B2z7J5).CornerRadius = UDim.new(1, 0)

local function endEntireScript()
    if scriptEnded then return end
    scriptEnded = true
    for _, conn in ipairs(activeConnections) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(activeConnections)
    for _, co in ipairs(activeLoops) do
        pcall(function() task.cancel(co) end)
    end
    table.clear(activeLoops)
    pcall(function()
        if d7Q3z9X5 then
            d7Q3z9X5:SetAttribute("WaguriHubActive", nil)
        end
    end)
    pcall(function()
        if s1D6p9B2 then s1D6p9B2:Destroy() end
    end)
    if p9X2m7K4 then
        for _, plr in ipairs(p9X2m7K4:GetPlayers()) do
            if plr.Character then
                pcall(function()
                    for _, tag in ipairs({ "CustomESP_Survivor", "CustomESP_Killer", "WaguriNearestTarget", "WaguriScriptUserBadge" }) do
                        local obj = plr.Character:FindFirstChild(tag)
                        if obj then obj:Destroy() end
                    end
                end)
            end
        end
    end
end

MinBtn.MouseButton1Click:Connect(function()
    setMenuVisibilityAnimated(false)
end)

x9B2z7J5.MouseButton1Click:Connect(function()
    endEntireScript()
end)

t8B3q6N5.MouseButton1Click:Connect(function()
    if scriptEnded then return end
    if m4F8e1Y6.Visible then
        setMenuVisibilityAnimated(false)
    else
        setMenuVisibilityAnimated(true)
    end
end)

local w7L3s6D9 = Instance.new("Frame")
w7L3s6D9.Parent = m4F8e1Y6
w7L3s6D9.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
w7L3s6D9.BackgroundTransparency = 0.2
w7L3s6D9.Position = UDim2.new(0, 0, 0, 38)
w7L3s6D9.Size = UDim2.new(0, 155, 1, -38)

local n3F7y1V4 = Instance.new("ScrollingFrame")
n3F7y1V4.Parent = w7L3s6D9
n3F7y1V4.BackgroundTransparency = 1
n3F7y1V4.Position = UDim2.new(0, 6, 0, 8)
n3F7y1V4.Size = UDim2.new(1, -12, 1, -80)
n3F7y1V4.CanvasSize = UDim2.new(0, 0, 0, 290)
n3F7y1V4.ScrollBarThickness = 2

local y6H2r8M5 = Instance.new("UIListLayout")
y6H2r8M5.Parent = n3F7y1V4
y6H2r8M5.SortOrder = Enum.SortOrder.LayoutOrder
y6H2r8M5.Padding = UDim.new(0, 5)

local z4K8t1P2 = Instance.new("Frame")
z4K8t1P2.Parent = w7L3s6D9
z4K8t1P2.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
z4K8t1P2.Position = UDim2.new(0, 6, 1, -66)
z4K8t1P2.Size = UDim2.new(1, -12, 0, 58)
Instance.new("UICorner", z4K8t1P2).CornerRadius = UDim.new(0, 6)

local i2M6q9B3 = Instance.new("ImageLabel")
i2M6q9B3.Parent = z4K8t1P2
i2M6q9B3.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
i2M6q9B3.Position = UDim2.new(0, 5, 0, 5)
i2M6q9B3.Size = UDim2.new(0, 48, 0, 48)
task.spawn(function()
    pcall(function()
        if p9X2m7K4 and d7Q3z9X5 then
            i2M6q9B3.Image = p9X2m7K4:GetUserThumbnailAsync(d7Q3z9X5.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
        end
    end)
end)
Instance.new("UICorner", i2M6q9B3).CornerRadius = UDim.new(1, 0)

local u5S9e2T6 = Instance.new("TextLabel")
u5S9e2T6.Parent = z4K8t1P2
u5S9e2T6.BackgroundTransparency = 1
u5S9e2T6.Position = UDim2.new(0, 58, 0, 4)
u5S9e2T6.Size = UDim2.new(1, -62, 0, 18)
u5S9e2T6.Font = Enum.Font.GothamBold
u5S9e2T6.Text = (d7Q3z9X5 and d7Q3z9X5.Name) or "Player"
u5S9e2T6.TextColor3 = Color3.fromRGB(240, 240, 255)
u5S9e2T6.TextSize = 11
u5S9e2T6.TextXAlignment = Enum.TextXAlignment.Left
u5S9e2T6.TextTruncate = Enum.TextTruncate.AtEnd

local j8V4g1Y9 = Instance.new("TextLabel")
j8V4g1Y9.Parent = z4K8t1P2
j8V4g1Y9.BackgroundTransparency = 1
j8V4g1Y9.Position = UDim2.new(0, 58, 0, 22)
j8V4g1Y9.Size = UDim2.new(1, -62, 0, 30)
j8V4g1Y9.Font = Enum.Font.Gotham
j8V4g1Y9.Text = "Ping: 0ms\nFPS: 60"
j8V4g1Y9.TextColor3 = Color3.fromRGB(0, 255, 200)
j8V4g1Y9.TextSize = 10
j8V4g1Y9.TextXAlignment = Enum.TextXAlignment.Left

local e1B5c8H2 = false
local f7Q2m6W4 = Instance.new("Frame")
f7Q2m6W4.Name = "FloatingFpsPing"
f7Q2m6W4.Parent = s1D6p9B2
f7Q2m6W4.BackgroundColor3 = Color3.fromRGB(14, 14, 22)
f7Q2m6W4.BackgroundTransparency = 0.2
f7Q2m6W4.Position = UDim2.new(0.5, -65, 0.03, 0)
f7Q2m6W4.Size = UDim2.new(0, 130, 0, 32)
f7Q2m6W4.Active = true
f7Q2m6W4.Draggable = true
f7Q2m6W4.ZIndex = 10
f7Q2m6W4.Visible = false
Instance.new("UICorner", f7Q2m6W4).CornerRadius = UDim.new(0, 8)
local s9J3r7D5 = Instance.new("UIStroke")
s9J3r7D5.Color = Color3.fromRGB(0, 255, 200)
s9J3r7D5.Thickness = 1.2
s9J3r7D5.Parent = f7Q2m6W4

local t4W8k2G6 = Instance.new("TextLabel")
t4W8k2G6.Name = "StatsText"
t4W8k2G6.Parent = f7Q2m6W4
t4W8k2G6.BackgroundTransparency = 1
t4W8k2G6.Size = UDim2.new(1, 0, 1, 0)
t4W8k2G6.Font = Enum.Font.GothamBold
t4W8k2G6.Text = "FPS: 60 | Ping: 0ms"
t4W8k2G6.TextColor3 = Color3.fromRGB(0, 255, 200)
t4W8k2G6.TextSize = 11
t4W8k2G6.ZIndex = 11

local d2X7n5V1 = true
local k9M4p1S8 = Instance.new("Frame")
k9M4p1S8.Name = "FloatingNextMatch"
k9M4p1S8.Parent = s1D6p9B2
k9M4p1S8.BackgroundColor3 = Color3.fromRGB(14, 14, 22)
k9M4p1S8.BackgroundTransparency = 0.16
k9M4p1S8.Position = UDim2.new(0.7, 0, 0.04, 0)
k9M4p1S8.Size = UDim2.new(0, 235, 0, 108)
k9M4p1S8.Active = true
k9M4p1S8.Draggable = true
k9M4p1S8.ZIndex = 12
k9M4p1S8.Visible = true
Instance.new("UICorner", k9M4p1S8).CornerRadius = UDim.new(0, 8)
local s3H8v4J0 = Instance.new("UIStroke")
s3H8v4J0.Color = Color3.fromRGB(175, 75, 255)
s3H8v4J0.Thickness = 1.2
s3H8v4J0.Parent = k9M4p1S8

local h5G1t9N7 = Instance.new("TextLabel")
h5G1t9N7.Parent = k9M4p1S8
h5G1t9N7.BackgroundTransparency = 1
h5G1t9N7.Position = UDim2.new(0, 10, 0, 4)
h5G1t9N7.Size = UDim2.new(1, -20, 0, 16)
h5G1t9N7.Font = Enum.Font.GothamBold
h5G1t9N7.Text = "NEXT MATCH DETECTOR"
h5G1t9N7.TextColor3 = Color3.fromRGB(0, 255, 200)
h5G1t9N7.TextSize = 10
h5G1t9N7.TextXAlignment = Enum.TextXAlignment.Left
h5G1t9N7.ZIndex = 13

local b2R6y3C5 = Instance.new("TextLabel")
b2R6y3C5.Name = "BodyText"
b2R6y3C5.Parent = k9M4p1S8
b2R6y3C5.BackgroundTransparency = 1
b2R6y3C5.Position = UDim2.new(0, 10, 0, 20)
b2R6y3C5.Size = UDim2.new(1, -20, 1, -24)
b2R6y3C5.Font = Enum.Font.GothamSemibold
b2R6y3C5.Text = "Next Killer: Memindai Lobi...\nTipe Killer: -\nUSN Killer: -\nNext Map: Memindai Lobi..."
b2R6y3C5.TextColor3 = Color3.fromRGB(235, 235, 245)
b2R6y3C5.TextSize = 10
b2R6y3C5.TextXAlignment = Enum.TextXAlignment.Left
b2R6y3C5.TextYAlignment = Enum.TextYAlignment.Top
b2R6y3C5.TextWrapped = true
b2R6y3C5.ZIndex = 13

local function p3Z8q2K6(n0, cH)
    local pG = Instance.new("ScrollingFrame")
    pG.Name = n0 .. "Page"
    pG.Parent = m4F8e1Y6
    pG.BackgroundTransparency = 1
    pG.Position = UDim2.new(0, 165, 0, 44)
    pG.Size = UDim2.new(1, -173, 1, -50)
    pG.CanvasSize = UDim2.new(0, 0, 0, cH or 620)
    pG.ScrollBarThickness = 3
    pG.Visible = false
    local lA = Instance.new("UIListLayout")
    lA.Parent = pG
    lA.SortOrder = Enum.SortOrder.LayoutOrder
    lA.Padding = UDim.new(0, 7)
    return pG
end

local pInfo = p3Z8q2K6("Info", 480)
local pMain = p3Z8q2K6("Main", 720)
local pSurv = p3Z8q2K6("Survivor", 480)
local pVis = p3Z8q2K6("Visual", 920)
local pCross = p3Z8q2K6("Crosshair", 680)
local pKill = p3Z8q2K6("Killer", 360)
local pTp = p3Z8q2K6("Teleport", 240)
pInfo.Visible = true

local function n1W5d8X3(tX, tP)
    local bT = Instance.new("TextButton")
    bT.Parent = n3F7y1V4
    bT.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
    bT.Size = UDim2.new(1, 0, 0, 30)
    bT.Font = Enum.Font.GothamSemibold
    bT.Text = tX
    bT.TextColor3 = Color3.fromRGB(210, 210, 230)
    bT.TextSize = 11
    Instance.new("UICorner", bT).CornerRadius = UDim.new(0, 6)
    bT.MouseButton1Click:Connect(function()
        pInfo.Visible = false
        pMain.Visible = false
        pSurv.Visible = false
        pVis.Visible = false
        pCross.Visible = false
        pKill.Visible = false
        pTp.Visible = false
        tP.Visible = true
    end)
    return bT
end

n1W5d8X3("Info Server", pInfo)
n1W5d8X3("Main", pMain)
n1W5d8X3("Survivor", pSurv)
n1W5d8X3("Visual & ESP", pVis)
n1W5d8X3("Crosshair", pCross)
n1W5d8X3("Killer", pKill)
n1W5d8X3("Teleport", pTp)

local function t6R2j9M4(pG, tT, cB, initialOn)
    local cN = Instance.new("Frame")
    cN.Name = tT
    cN.Parent = pG
    cN.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    cN.BackgroundTransparency = 0.1
    cN.Size = UDim2.new(1, -8, 0, 36)
    Instance.new("UICorner", cN).CornerRadius = UDim.new(0, 6)

    local lB = Instance.new("TextLabel")
    lB.Parent = cN
    lB.BackgroundTransparency = 1
    lB.Position = UDim2.new(0, 10, 0, 0)
    lB.Size = UDim2.new(1, -66, 1, 0)
    lB.Font = Enum.Font.GothamSemibold
    lB.Text = tT
    lB.TextColor3 = Color3.fromRGB(230, 230, 240)
    lB.TextSize = 11
    lB.TextXAlignment = Enum.TextXAlignment.Left
    lB.TextTruncate = Enum.TextTruncate.AtEnd

    local bN = Instance.new("TextButton")
    bN.Parent = cN
    bN.BackgroundColor3 = Color3.fromRGB(34, 34, 46)
    bN.Position = UDim2.new(1, -54, 0.5, -11)
    bN.Size = UDim2.new(0, 44, 0, 22)
    bN.Font = Enum.Font.GothamBold
    bN.Text = "OFF"
    bN.TextColor3 = Color3.fromRGB(255, 100, 100)
    bN.TextSize = 11
    Instance.new("UICorner", bN).CornerRadius = UDim.new(0, 4)

    local sT = false
    local function sS(nS, sK)
        sT = nS
        if sT then
            bN.Text = "ON"
            bN.TextColor3 = Color3.fromRGB(100, 255, 100)
            bN.BackgroundColor3 = Color3.fromRGB(25, 65, 35)
        else
            bN.Text = "OFF"
            bN.TextColor3 = Color3.fromRGB(255, 100, 100)
            bN.BackgroundColor3 = Color3.fromRGB(34, 34, 46)
        end
        if not sK and type(cB) == "function" then
            pcall(cB, sT)
        end
    end

    if initialOn then
        sS(true, true)
    end

    bN.MouseButton1Click:Connect(function()
        sS(not sT, false)
    end)
    return cN, sS
end

local function toggleWithKeybindRow(pG, tT, defaultKeyCode, onToggle, onKeyChanged)
    local cN = Instance.new("Frame")
    cN.Name = tT
    cN.Parent = pG
    cN.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    cN.BackgroundTransparency = 0.1
    cN.Size = UDim2.new(1, -8, 0, 36)
    Instance.new("UICorner", cN).CornerRadius = UDim.new(0, 6)

    local lB = Instance.new("TextLabel")
    lB.Parent = cN
    lB.BackgroundTransparency = 1
    lB.Position = UDim2.new(0, 10, 0, 0)
    lB.Size = UDim2.new(1, -116, 1, 0)
    lB.Font = Enum.Font.GothamSemibold
    lB.Text = tT
    lB.TextColor3 = Color3.fromRGB(230, 230, 240)
    lB.TextSize = 11
    lB.TextXAlignment = Enum.TextXAlignment.Left
    lB.TextTruncate = Enum.TextTruncate.AtEnd

    local keyBtn = Instance.new("TextButton")
    keyBtn.Name = "KeybindEllipsisBtn"
    keyBtn.Parent = cN
    keyBtn.BackgroundColor3 = Color3.fromRGB(45, 35, 78)
    keyBtn.Position = UDim2.new(1, -104, 0.5, -11)
    keyBtn.Size = UDim2.new(0, 44, 0, 22)
    keyBtn.Font = Enum.Font.GothamBold
    keyBtn.Text = defaultKeyCode and (defaultKeyCode.Name .. " ...") or "..."
    keyBtn.TextColor3 = Color3.fromRGB(0, 255, 200)
    keyBtn.TextSize = 10
    Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 4)

    local bN = Instance.new("TextButton")
    bN.Parent = cN
    bN.BackgroundColor3 = Color3.fromRGB(34, 34, 46)
    bN.Position = UDim2.new(1, -54, 0.5, -11)
    bN.Size = UDim2.new(0, 44, 0, 22)
    bN.Font = Enum.Font.GothamBold
    bN.Text = "OFF"
    bN.TextColor3 = Color3.fromRGB(255, 100, 100)
    bN.TextSize = 11
    Instance.new("UICorner", bN).CornerRadius = UDim.new(0, 4)

    local sT = false
    local currentKey = defaultKeyCode
    local listeningKey = false

    local function setToggleState(nS, skipCb)
        sT = nS
        if sT then
            bN.Text = "ON"
            bN.TextColor3 = Color3.fromRGB(100, 255, 100)
            bN.BackgroundColor3 = Color3.fromRGB(25, 65, 35)
        else
            bN.Text = "OFF"
            bN.TextColor3 = Color3.fromRGB(255, 100, 100)
            bN.BackgroundColor3 = Color3.fromRGB(34, 34, 46)
        end
        if not skipCb and type(onToggle) == "function" then
            pcall(onToggle, sT)
        end
    end

    keyBtn.MouseButton1Click:Connect(function()
        listeningKey = true
        keyBtn.Text = "..."
        keyBtn.BackgroundColor3 = Color3.fromRGB(115, 45, 185)
        keyBtn.TextColor3 = Color3.fromRGB(255, 240, 100)
    end)

    if u2P7j5B9 then
        trackConn(u2P7j5B9.InputBegan:Connect(function(inputObj, gameProcessed)
            if scriptEnded then return end
            if inputObj.UserInputType == Enum.UserInputType.Keyboard then
                if listeningKey then
                    listeningKey = false
                    currentKey = inputObj.KeyCode
                    keyBtn.Text = currentKey.Name .. " ..."
                    keyBtn.BackgroundColor3 = Color3.fromRGB(45, 35, 78)
                    keyBtn.TextColor3 = Color3.fromRGB(0, 255, 200)
                    if type(onKeyChanged) == "function" then
                        pcall(onKeyChanged, currentKey)
                    end
                    return
                end
                if not gameProcessed and currentKey and inputObj.KeyCode == currentKey then
                    setToggleState(not sT, false)
                end
            end
        end))
    end

    bN.MouseButton1Click:Connect(function()
        setToggleState(not sT, false)
    end)

    return cN, setToggleState
end

local function actBtn(pG, tT, bTxt, cB)
    local cN = Instance.new("Frame")
    cN.Name = tT
    cN.Parent = pG
    cN.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    cN.BackgroundTransparency = 0.1
    cN.Size = UDim2.new(1, -8, 0, 36)
    Instance.new("UICorner", cN).CornerRadius = UDim.new(0, 6)

    local lB = Instance.new("TextLabel")
    lB.Parent = cN
    lB.BackgroundTransparency = 1
    lB.Position = UDim2.new(0, 10, 0, 0)
    lB.Size = UDim2.new(1, -104, 1, 0)
    lB.Font = Enum.Font.GothamSemibold
    lB.Text = tT
    lB.TextColor3 = Color3.fromRGB(230, 230, 240)
    lB.TextSize = 11
    lB.TextXAlignment = Enum.TextXAlignment.Left
    lB.TextTruncate = Enum.TextTruncate.AtEnd

    local bN = Instance.new("TextButton")
    bN.Parent = cN
    bN.BackgroundColor3 = Color3.fromRGB(65, 35, 130)
    bN.Position = UDim2.new(1, -92, 0.5, -11)
    bN.Size = UDim2.new(0, 82, 0, 22)
    bN.Font = Enum.Font.GothamBold
    bN.Text = bTxt
    bN.TextColor3 = Color3.fromRGB(0, 255, 200)
    bN.TextSize = 11
    Instance.new("UICorner", bN).CornerRadius = UDim.new(0, 4)

    bN.MouseButton1Click:Connect(function()
        if type(cB) == "function" then
            pcall(cB)
        end
    end)
    return cN
end

local function s4Y7p3F1(pG, tT, mN, mX, dV, sX, oC)
    local cN = Instance.new("Frame")
    cN.Name = tT
    cN.Parent = pG
    cN.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    cN.BackgroundTransparency = 0.1
    cN.Size = UDim2.new(1, -8, 0, 48)
    Instance.new("UICorner", cN).CornerRadius = UDim.new(0, 6)

    local lB = Instance.new("TextLabel")
    lB.Parent = cN
    lB.BackgroundTransparency = 1
    lB.Position = UDim2.new(0, 10, 0, 5)
    lB.Size = UDim2.new(1, -20, 0, 18)
    lB.Font = Enum.Font.GothamSemibold
    lB.Text = string.format("%s: %d %s", tT, dV, sX)
    lB.TextColor3 = Color3.fromRGB(230, 230, 240)
    lB.TextSize = 11
    lB.TextXAlignment = Enum.TextXAlignment.Left

    local sB = Instance.new("Frame")
    sB.Parent = cN
    sB.BackgroundColor3 = Color3.fromRGB(38, 38, 50)
    sB.Position = UDim2.new(0, 10, 0, 30)
    sB.Size = UDim2.new(1, -20, 0, 6)
    Instance.new("UICorner", sB).CornerRadius = UDim.new(1, 0)

    local iA = math.clamp((dV - mN) / math.max(1, (mX - mN)), 0, 1)
    local sF = Instance.new("Frame")
    sF.Parent = sB
    sF.BackgroundColor3 = Color3.fromRGB(0, 255, 200)
    sF.Size = UDim2.new(iA, 0, 1, 0)
    Instance.new("UICorner", sF).CornerRadius = UDim.new(1, 0)

    local function sV(vL, sK)
        local cL = math.clamp(math.floor(vL + 0.5), mN, mX)
        local rX = math.clamp((cL - mN) / math.max(1, (mX - mN)), 0, 1)
        sF.Size = UDim2.new(rX, 0, 1, 0)
        lB.Text = string.format("%s: %d %s", tT, cL, sX)
        if not sK and type(oC) == "function" then
            pcall(oC, cL)
        end
    end

    local dG = false
    local function uI(iP)
        local rX = math.clamp((iP.Position.X - sB.AbsolutePosition.X) / math.max(1, sB.AbsoluteSize.X), 0, 1)
        sF.Size = UDim2.new(rX, 0, 1, 0)
        local vL = math.floor(mN + rX * (mX - mN) + 0.5)
        lB.Text = string.format("%s: %d %s", tT, vL, sX)
        if type(oC) == "function" then
            pcall(oC, vL)
        end
    end

    trackConn(sB.InputBegan:Connect(function(iP)
        if iP.UserInputType == Enum.UserInputType.MouseButton1 or iP.UserInputType == Enum.UserInputType.Touch then
            dG = true
            uI(iP)
        end
    end))
    if u2P7j5B9 then
        trackConn(u2P7j5B9.InputChanged:Connect(function(iP)
            if dG and (iP.UserInputType == Enum.UserInputType.MouseMovement or iP.UserInputType == Enum.UserInputType.Touch) then
                uI(iP)
            end
        end))
        trackConn(u2P7j5B9.InputEnded:Connect(function(iP)
            if iP.UserInputType == Enum.UserInputType.MouseButton1 or iP.UserInputType == Enum.UserInputType.Touch then
                dG = false
            end
        end))
    end
    return cN, sV
end

local k2H6v9L4 = {
    { name = "Cyan", color = Color3.fromRGB(50, 255, 255) },
    { name = "Merah", color = Color3.fromRGB(255, 55, 55) },
    { name = "Kuning", color = Color3.fromRGB(255, 230, 40) },
    { name = "Orange", color = Color3.fromRGB(255, 130, 0) },
    { name = "Ungu", color = Color3.fromRGB(175, 75, 255) },
    { name = "Hijau", color = Color3.fromRGB(70, 255, 120) },
    { name = "Pink", color = Color3.fromRGB(255, 95, 190) },
    { name = "Putih", color = Color3.fromRGB(245, 245, 255) }
}

local function c5W1b7Q8(pG, tT, iC, oS)
    local cN = Instance.new("Frame")
    cN.Name = tT
    cN.Parent = pG
    cN.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    cN.BackgroundTransparency = 0.1
    cN.Size = UDim2.new(1, -8, 0, 56)
    Instance.new("UICorner", cN).CornerRadius = UDim.new(0, 6)

    local lB = Instance.new("TextLabel")
    lB.Parent = cN
    lB.BackgroundTransparency = 1
    lB.Position = UDim2.new(0, 10, 0, 4)
    lB.Size = UDim2.new(1, -20, 0, 16)
    lB.Font = Enum.Font.GothamSemibold
    lB.Text = tT
    lB.TextColor3 = iC
    lB.TextSize = 11
    lB.TextXAlignment = Enum.TextXAlignment.Left

    local sR = Instance.new("Frame")
    sR.Parent = cN
    sR.BackgroundTransparency = 1
    sR.Position = UDim2.new(0, 10, 0, 24)
    sR.Size = UDim2.new(1, -20, 0, 24)

    local lL = Instance.new("UIListLayout")
    lL.Parent = sR
    lL.FillDirection = Enum.FillDirection.Horizontal
    lL.SortOrder = Enum.SortOrder.LayoutOrder
    lL.Padding = UDim.new(0, 6)

    local bList = {}
    local function aC(cC)
        lB.TextColor3 = cC
        for _, it in ipairs(bList) do
            it.stroke.Thickness = (it.preset.color == cC) and 2 or 0
        end
    end

    for _, pr in ipairs(k2H6v9L4) do
        local sB = Instance.new("TextButton")
        sB.Parent = sR
        sB.BackgroundColor3 = pr.color
        sB.Size = UDim2.new(0, 24, 0, 24)
        sB.Font = Enum.Font.GothamBold
        sB.Text = ""
        sB.AutoButtonColor = true
        Instance.new("UICorner", sB).CornerRadius = UDim.new(1, 0)
        local sT = Instance.new("UIStroke")
        sT.Color = Color3.fromRGB(255, 255, 255)
        sT.Thickness = (pr.color == iC) and 2 or 0
        sT.Parent = sB
        table.insert(bList, { btn = sB, stroke = sT, preset = pr })
        sB.MouseButton1Click:Connect(function()
            aC(pr.color)
            if type(oS) == "function" then
                pcall(oS, pr.color, pr.name)
            end
        end)
    end
    return cN, aC
end

local function i8N4r2Z6(pG, tT, vT)
    local cD = Instance.new("Frame")
    cD.Parent = pG
    cD.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    cD.BackgroundTransparency = 0.1
    cD.Size = UDim2.new(1, -8, 0, 38)
    Instance.new("UICorner", cD).CornerRadius = UDim.new(0, 6)

    local tL = Instance.new("TextLabel")
    tL.Parent = cD
    tL.BackgroundTransparency = 1
    tL.Position = UDim2.new(0, 10, 0, 0)
    tL.Size = UDim2.new(0, 150, 1, 0)
    tL.Font = Enum.Font.GothamSemibold
    tL.Text = tT
    tL.TextColor3 = Color3.fromRGB(220, 220, 240)
    tL.TextSize = 11
    tL.TextXAlignment = Enum.TextXAlignment.Left

    local vL = Instance.new("TextLabel")
    vL.Name = "ValueLabel"
    vL.Parent = cD
    vL.BackgroundTransparency = 1
    vL.Position = UDim2.new(0, 160, 0, 0)
    vL.Size = UDim2.new(1, -170, 1, 0)
    vL.Font = Enum.Font.GothamBold
    vL.Text = vT
    vL.TextColor3 = Color3.fromRGB(0, 255, 200)
    vL.TextSize = 11
    vL.TextXAlignment = Enum.TextXAlignment.Right
    vL.TextTruncate = Enum.TextTruncate.AtEnd
    return cD
end

local mMap = i8N4r2Z6(pInfo, "Nama Map", "Memuat...")
local mSPing = i8N4r2Z6(pInfo, "Ping Server", "0 ms")
local mPPing = i8N4r2Z6(pInfo, "Ping Pemain", "0 ms")
local mFPS = i8N4r2Z6(pInfo, "FPS Game", "60 FPS")
local mPlrs = i8N4r2Z6(pInfo, "Jumlah Pemain", "0 / 0")
local mJob = i8N4r2Z6(pInfo, "Code Server (JobId)", "Memuat...")
local mReg = i8N4r2Z6(pInfo, "Server Negara", "SG / ID (Asia)")
local mCrd = i8N4r2Z6(pInfo, "Credit", c6T1x8J4)

local gName = nil
task.spawn(function()
    pcall(function()
        if m1Y6c4L0 and _0a1B2c3D then
            local iN = m1Y6c4L0:GetProductInfoAsync(_0a1B2c3D.PlaceId)
            if iN and iN.Name and iN.Name ~= "" then
                gName = iN.Name
            end
        end
    end)
end)

local lFPS = 60
local fAcc = 0
local rFrm = 0
local statsUiAccum = 0
if r5T8n2Q6 then
    trackConn(r5T8n2Q6.RenderStepped:Connect(function(dT)
        if scriptEnded then return end
        local dtSafe = dT or 0.016
        rFrm = rFrm + 1
        fAcc = fAcc + dtSafe
        if fAcc >= 0.5 then
            lFPS = math.floor((rFrm / fAcc) + 0.5)
            fAcc = 0
            rFrm = 0
        end
        statsUiAccum = statsUiAccum + dtSafe
        if statsUiAccum >= 0.35 then
            statsUiAccum = 0
            local pP = 0
            pcall(function()
                if d7Q3z9X5 and d7Q3z9X5.GetNetworkPing then
                    pP = math.floor(d7Q3z9X5:GetNetworkPing() * 1000 + 0.5)
                end
            end)
            if m4F8e1Y6.Visible then
                j8V4g1Y9.Text = string.format("Ping: %dms\nFPS: %d", pP, lFPS)
            end
            if e1B5c8H2 and f7Q2m6W4.Visible then
                t4W8k2G6.Text = string.format("FPS: %d | Ping: %dms", lFPS, pP)
            end
        end
    end))
end

spawnLoop(function()
    if m4F8e1Y6.Visible and pInfo.Visible and p9X2m7K4 and d7Q3z9X5 and _0a1B2c3D then
        pcall(function()
            mMap.ValueLabel.Text = gName or ("Place #" .. tostring(_0a1B2c3D.PlaceId))
            local pP = d7Q3z9X5.GetNetworkPing and math.floor(d7Q3z9X5:GetNetworkPing() * 1000 + 0.5) or 0
            mPPing.ValueLabel.Text = pP .. " ms"
            mSPing.ValueLabel.Text = math.clamp(pP + math.random(2, 6), 10, 120) .. " ms"
            mFPS.ValueLabel.Text = lFPS .. " FPS"
            mPlrs.ValueLabel.Text = #p9X2m7K4:GetPlayers() .. " / " .. p9X2m7K4.MaxPlayers .. " Orang"
            local jI = _0a1B2c3D.JobId
            mJob.ValueLabel.Text = (jI and #jI > 8) and (jI:sub(1, 8) .. "...") or "Private"
        end)
    end
    task.wait(1.2)
end)

-- ==========================================
-- DETEKSI SESAMA PENGGUNA SCRIPT (LOGO KECIL DI ATAS KEPALA)
-- ==========================================
local scriptUserDetectEn = false
local knownScriptUsers = {}

local function markSelfUsingScript(enabled)
    pcall(function()
        if d7Q3z9X5 then
            if enabled then
                d7Q3z9X5:SetAttribute("WaguriHubActive", true)
                d7Q3z9X5:SetAttribute("WaguriHubTag", "waguri-hub")
                knownScriptUsers[d7Q3z9X5.UserId] = true
            else
                d7Q3z9X5:SetAttribute("WaguriHubActive", false)
            end
        end
    end)
end

local function isFellowScriptUser(plr)
    if not plr or plr == d7Q3z9X5 then return false end
    if knownScriptUsers[plr.UserId] then
        return true
    end
    local ok, flag = pcall(function()
        return plr:GetAttribute("WaguriHubActive") == true or plr:GetAttribute("WaguriHubTag") == "waguri-hub"
    end)
    if ok and flag then
        knownScriptUsers[plr.UserId] = true
        return true
    end
    return false
end

local function updateFellowHeadBadge(plr, showBadge)
    if not plr or not plr.Character then return end
    local head = plr.Character:FindFirstChild("Head") or plr.Character:FindFirstChild("HumanoidRootPart")
    if not head then return end
    local existing = plr.Character:FindFirstChild("WaguriScriptUserBadge")
    if showBadge and scriptUserDetectEn and isFellowScriptUser(plr) then
        if not existing then
            local bb = Instance.new("BillboardGui")
            bb.Name = "WaguriScriptUserBadge"
            bb.Adornee = head
            bb.Size = UDim2.new(0, 26, 0, 26)
            bb.StudsOffset = Vector3.new(0, 1.85, 0)
            bb.AlwaysOnTop = true
            bb.MaxDistance = 120
            bb.Parent = plr.Character

            local img = Instance.new("ImageLabel")
            img.Name = "BadgeIcon"
            img.Parent = bb
            img.BackgroundTransparency = 1
            img.Size = UDim2.new(1, 0, 1, 0)
            img.Image = gUserBadgeLogo
            img.ScaleType = Enum.ScaleType.Crop
            Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)

            local stroke = Instance.new("UIStroke")
            stroke.Color = Color3.fromRGB(0, 255, 200)
            stroke.Thickness = 1.2
            stroke.Parent = img
        else
            local icon = existing:FindFirstChild("BadgeIcon")
            if icon and icon:IsA("ImageLabel") then
                icon.Image = gUserBadgeLogo
            end
        end
    elseif existing then
        pcall(function() existing:Destroy() end)
    end
end

local function syncAllFellowBadges()
    if not p9X2m7K4 then return end
    for _, plr in ipairs(p9X2m7K4:GetPlayers()) do
        if plr ~= d7Q3z9X5 then
            updateFellowHeadBadge(plr, scriptUserDetectEn and isFellowScriptUser(plr))
        end
    end
end

if tcsSvc and tcsSvc.MessageReceived then
    trackConn(tcsSvc.MessageReceived:Connect(function(msg)
        if scriptEnded then return end
        local txt = tostring(msg.Text or "")
        if txt == "[WAGURI_HUB_PING_V1]" and msg.TextSource and p9X2m7K4 then
            local sender = p9X2m7K4:GetPlayerByUserId(msg.TextSource.UserId)
            if sender and sender ~= d7Q3z9X5 then
                knownScriptUsers[sender.UserId] = true
                if scriptUserDetectEn then
                    updateFellowHeadBadge(sender, true)
                end
            end
        end
    end))
end

spawnLoop(function()
    if scriptUserDetectEn then
        markSelfUsingScript(true)
        pcall(function()
            if tcsSvc and tcsSvc.ChatInputConfiguration and tcsSvc.ChatInputConfiguration.TargetTextChannel then
                tcsSvc.ChatInputConfiguration.TargetTextChannel:SendAsync("[WAGURI_HUB_PING_V1]")
            end
        end)
        syncAllFellowBadges()
    elseif p9X2m7K4 then
        for _, plr in ipairs(p9X2m7K4:GetPlayers()) do
            updateFellowHeadBadge(plr, false)
        end
    end
    task.wait(2.5)
end)

local fEn = false
local fSpd = 65
local spEn = false
local mSpd = 42
local sCap = false
local skEn = false

local function cFly(cH)
    if not cH then return end
    local rP = cH:FindFirstChild("HumanoidRootPart")
    local hM = cH:FindFirstChildOfClass("Humanoid")
    if rP then
        local gY = rP:FindFirstChild("WaguriFlyGyro")
        local vL = rP:FindFirstChild("WaguriFlyVel")
        if gY then pcall(function() gY:Destroy() end) end
        if vL then pcall(function() vL:Destroy() end) end
    end
    if hM then
        pcall(function() hM.PlatformStand = false end)
    end
end

local kSkip = { "intro", "cutscene", "cam", "camera", "mapintro", "roundstart", "matchstart", "spawn", "entrance", "showcase", "reveal", "hook", "hang", "putonhook", "hookingsurvivor", "hit", "attack", "slash", "swing", "strike", "lunge", "basicattack", "pallet", "breakpallet", "smashpallet", "kickpallet", "destroypallet", "stomp", "kickgen", "breakgen", "smashgen", "damagegen", "regressgen", "kickgenerator", "breakgenerator", "smashgenerator", "damagegenerator", "regress", "genbreak", "gensmash", "genkick" }
local kExcl = { "repair", "fix", "heal", "vault", "window", "locker", "chest", "totem", "gate", "exit", "walk", "run", "sprint", "idle" }

local function mKw(sT, lS)
    if not sT or sT == "" then return false end
    local lW = sT:lower()
    for _, kW in ipairs(lS) do
        if lW:find(kW, 1, true) then return true end
    end
    return false
end

local function iTgt(tR)
    local tN = tR.Name or ""
    local aN = tR.Animation and tR.Animation.Name or ""
    if mKw(tN, kExcl) or mKw(aN, kExcl) then return false end
    if mKw(tN, kSkip) or mKw(aN, kSkip) then return true end
    local cB = (tN .. " " .. aN):lower()
    if (cB:find("break", 1, true) or cB:find("kick", 1, true) or cB:find("smash", 1, true) or cB:find("destroy", 1, true) or cB:find("damage", 1, true))
        and (cB:find("gen", 1, true) or cB:find("pallet", 1, true) or cB:find("hook", 1, true)) then
        return true
    end
    return false
end

local function sAnim(aN)
    if not aN then return false end
    local sK = false
    for _, tR in ipairs(aN:GetPlayingAnimationTracks()) do
        if iTgt(tR) then
            sK = true
            pcall(function()
                if tR.Length > 0 then tR.TimePosition = tR.Length end
                tR:AdjustSpeed(50)
                tR:Stop(0)
            end)
        end
    end
    return sK
end

local function rLock(cH, hM)
    pcall(function()
        local cM = w4G7s3E1 and w4G7s3E1.CurrentCamera
        if cM and cM.CameraType ~= Enum.CameraType.Custom then
            cM.CameraType = Enum.CameraType.Custom
            if hM then cM.CameraSubject = hM end
        end
    end)
    if hM then
        pcall(function()
            hM.AutoRotate = true
            if hM.PlatformStand then hM.PlatformStand = false end
            if hM.Sit then hM.Sit = false end
            local dW = spEn and (sCap and math.min(mSpd, 30) or mSpd) or 16
            if hM.WalkSpeed < dW then hM.WalkSpeed = dW end
            local sT = hM:GetState()
            if sT == Enum.HumanoidStateType.PlatformStand or sT == Enum.HumanoidStateType.Seated or sT == Enum.HumanoidStateType.None then
                hM:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end
    if cH then
        pcall(function()
            local rT = cH:FindFirstChild("HumanoidRootPart")
            if rT and rT.Anchored then rT.Anchored = false end
            for _, vN in ipairs({ "Cutscene", "InCutscene", "Intro", "Locked", "Freeze", "CantMove", "Stunned", "ActionLock", "Busy", "Hooking", "Breaking", "Kicking" }) do
                if cH:GetAttribute(vN) == true then cH:SetAttribute(vN, false) end
                local bV = cH:FindFirstChild(vN, true)
                if bV and bV:IsA("BoolValue") and bV.Value == true then bV.Value = false end
            end
        end)
    end
end

local function aSkip(cH, hM)
    if not skEn or not cH then return end
    local sK = false
    pcall(function()
        if hM then
            local aN = hM:FindFirstChildOfClass("Animator")
            if aN and sAnim(aN) then sK = true end
            for _, tR in ipairs(hM:GetPlayingAnimationTracks()) do
                if iTgt(tR) then
                    sK = true
                    if tR.Length > 0 then tR.TimePosition = tR.Length end
                    tR:AdjustSpeed(50)
                    tR:Stop(0)
                end
            end
        end
    end)
    local cSc = false
    pcall(function() cSc = (w4G7s3E1 and w4G7s3E1.CurrentCamera and w4G7s3E1.CurrentCamera.CameraType == Enum.CameraType.Scriptable) end)
    if sK or cSc or (hM and (hM.WalkSpeed <= 2 or hM.PlatformStand or not hM.AutoRotate)) then
        rLock(cH, hM)
    end
end

if d7Q3z9X5 then
    trackConn(d7Q3z9X5.CharacterAdded:Connect(function(nC)
        if skEn and not scriptEnded then
            task.spawn(function()
                local hM = nC:WaitForChild("Humanoid", 5)
                for _ = 1, 15 do
                    if scriptEnded or not skEn then break end
                    aSkip(nC, hM)
                    task.wait(0.15)
                end
            end)
        end
    end))
end

t6R2j9M4(pMain, "Fly Mode (Analog + WASD) [ P ]", function(sT)
    fEn = sT
    if not sT and d7Q3z9X5 then cFly(d7Q3z9X5.Character) end
end)
s4Y7p3F1(pMain, "Kecepatan Fly", 15, 150, 65, "stud/s", function(vL) fSpd = vL end)
t6R2j9M4(pMain, "Speed Boost", function(sT)
    spEn = sT
    if not sT and d7Q3z9X5 and d7Q3z9X5.Character then
        local hM = d7Q3z9X5.Character:FindFirstChildOfClass("Humanoid")
        if hM then hM.WalkSpeed = 16 end
    end
end)
s4Y7p3F1(pMain, "Kecepatan Jalan (Speed)", 16, 100, 42, "WS", function(vL) mSpd = vL end)
t6R2j9M4(pMain, "Safe Cap (Rem Kecepatan)", function(sT) sCap = sT end)
t6R2j9M4(pMain, "Skip Animasi (Match / Hook / Hit / Palet / Gen Kill)", function(sT)
    skEn = sT
    if sT and d7Q3z9X5 then
        local cH = d7Q3z9X5.Character
        aSkip(cH, cH and cH:FindFirstChildOfClass("Humanoid"))
    end
end)
t6R2j9M4(pMain, "Deteksi Next Match (Killer & Map)", function(sT)
    d2X7n5V1 = sT
    k9M4p1S8.Visible = sT
end, true)
t6R2j9M4(pMain, "Deteksi Sesama Pengguna Script (Logo Kepala)", function(sT)
    scriptUserDetectEn = sT
    markSelfUsingScript(sT)
    syncAllFellowBadges()
end)

if u2P7j5B9 then
    trackConn(u2P7j5B9.InputBegan:Connect(function(iP, gP)
        if scriptEnded then return end
        if not gP and iP.UserInputType == Enum.UserInputType.Keyboard and iP.KeyCode == Enum.KeyCode.P then
            fEn = not fEn
            if not fEn and d7Q3z9X5 then cFly(d7Q3z9X5.Character) end
        end
    end))
end

local function gVec(hM, cM)
    local mD = hM and hM.MoveDirection or Vector3.zero
    if mD.Magnitude > 0.05 then
        local fF = Vector3.new(cM.CFrame.LookVector.X, 0, cM.CFrame.LookVector.Z)
        local rF = Vector3.new(cM.CFrame.RightVector.X, 0, cM.CFrame.RightVector.Z)
        if fF.Magnitude > 0.001 then fF = fF.Unit end
        if rF.Magnitude > 0.001 then rF = rF.Unit end
        local fA = mD:Dot(fF)
        local rA = mD:Dot(rF)
        local vA = 0
        if u2P7j5B9 and u2P7j5B9:IsKeyDown(Enum.KeyCode.Space) then vA = vA + 1 end
        if u2P7j5B9 and (u2P7j5B9:IsKeyDown(Enum.KeyCode.LeftControl) or u2P7j5B9:IsKeyDown(Enum.KeyCode.C)) then vA = vA - 1 end
        local cB = (cM.CFrame.LookVector * fA) + (cM.CFrame.RightVector * rA) + (Vector3.yAxis * vA)
        if cB.Magnitude > 1 then cB = cB.Unit end
        return cB
    end
    local kV = Vector3.zero
    if u2P7j5B9 and u2P7j5B9:IsKeyDown(Enum.KeyCode.W) then kV = kV + cM.CFrame.LookVector end
    if u2P7j5B9 and u2P7j5B9:IsKeyDown(Enum.KeyCode.S) then kV = kV - cM.CFrame.LookVector end
    if u2P7j5B9 and u2P7j5B9:IsKeyDown(Enum.KeyCode.D) then kV = kV + cM.CFrame.RightVector end
    if u2P7j5B9 and u2P7j5B9:IsKeyDown(Enum.KeyCode.A) then kV = kV - cM.CFrame.RightVector end
    if u2P7j5B9 and u2P7j5B9:IsKeyDown(Enum.KeyCode.Space) then kV = kV + Vector3.yAxis end
    if u2P7j5B9 and (u2P7j5B9:IsKeyDown(Enum.KeyCode.LeftControl) or u2P7j5B9:IsKeyDown(Enum.KeyCode.C)) then kV = kV - Vector3.yAxis end
    if kV.Magnitude > 0 then return kV.Unit end
    return Vector3.zero
end

local kSpdEn = false
local kWalkSpd = 24
local kHitEn = false
local kHitSz = 10
local kNearEn = false
local kNearHl = nil
local kAutoLockSurvi = false
local kAutoLockKey = Enum.KeyCode.Q
local gEn = false
local sWS = 16
local sJP = 50
local sJH = 7.2
local aSK = false
local aGR = false
local aPR = false
local pRad = 15

local function iKill(pL, cH)
    if pL.Team and pL.Team.Name:lower():find("killer") then return true end
    if cH then
        for _, iT in ipairs(cH:GetChildren()) do
            if iT:IsA("Tool") and (iT.Name:lower():find("knife") or iT.Name:lower():find("bat") or iT.Name:lower():find("weapon")) then
                return true
            end
        end
    end
    return false
end

local function clearNearHl()
    if kNearHl then
        pcall(function() kNearHl:Destroy() end)
        kNearHl = nil
    end
end

local function findNearestSurvivorTarget(originPos)
    local bestTargetPart = nil
    local bestChar = nil
    local bestDist = math.huge
    if not p9X2m7K4 then return nil, nil, math.huge end
    for _, plr in ipairs(p9X2m7K4:GetPlayers()) do
        if plr ~= d7Q3z9X5 and plr.Character and not iKill(plr, plr.Character) then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            local targetPart = plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChild("Head")
            if targetPart and (not hum or hum.Health > 0) then
                local dist = (originPos - targetPart.Position).Magnitude
                if dist < bestDist then
                    bestDist = dist
                    bestTargetPart = targetPart
                    bestChar = plr.Character
                end
            end
        end
    end
    return bestTargetPart, bestChar, bestDist
end

local fList = { "Downed", "IsDowned", "Knocked", "Injured", "IsInjured", "OneHit", "Hurt", "Wounded", "Bleeding", "IsBleeding", "Blood", "Hooked", "IsHooked", "OnHook", "Carried", "IsCarried", "Grabbed", "Stunned", "Ragdoll" }

local function hJmp(hD)
    pcall(function()
        local pG = d7Q3z9X5 and d7Q3z9X5:FindFirstChild("PlayerGui")
        if not pG then return end
        local tG = pG:FindFirstChild("TouchGui")
        if tG then
            local jB = tG:FindFirstChild("JumpButton", true)
            if jB and jB:IsA("GuiObject") then jB.Visible = not hD end
        end
    end)
end

local function sInj(cH, rT, hM)
    if cH then
        for _, aN in ipairs(fList) do
            pcall(function()
                if cH:GetAttribute(aN) == true then cH:SetAttribute(aN, false) end
            end)
            local vO = cH:FindFirstChild(aN, true)
            if vO and vO:IsA("BoolValue") and vO.Value == true then
                pcall(function() vO.Value = false end)
            end
        end
    end
    if hM then
        pcall(function()
            if hM.MaxHealth <= 0 then hM.MaxHealth = 100 end
            if hM.Health < hM.MaxHealth then hM.Health = hM.MaxHealth end
            if hM.PlatformStand then hM.PlatformStand = false end
            if hM.Sit then hM.Sit = false end
            hM.JumpPower = 0
            hM.JumpHeight = 0
            hM:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
        end)
    end
    hJmp(true)
end

local movementFrameAccum = 0
if r5T8n2Q6 then
    trackConn(r5T8n2Q6.RenderStepped:Connect(function(dt)
        if scriptEnded then return end
        local cH = d7Q3z9X5 and d7Q3z9X5.Character
        local rP = cH and cH:FindFirstChild("HumanoidRootPart")
        local hM = cH and cH:FindFirstChildOfClass("Humanoid")

        if skEn then aSkip(cH, hM) end

        if spEn and hM then
            local tW = sCap and math.min(mSpd, 30) or mSpd
            if math.abs(hM.WalkSpeed - tW) > 0.25 then hM.WalkSpeed = tW end
        elseif kSpdEn and hM then
            if math.abs(hM.WalkSpeed - kWalkSpd) > 0.25 then hM.WalkSpeed = kWalkSpd end
        end

        if kAutoLockSurvi and h2N8b4V6 then
            local refPos = (rP and rP.Position) or h2N8b4V6.CFrame.Position
            local targetPart = findNearestSurvivorTarget(refPos)
            if targetPart then
                pcall(function()
                    local camPos = h2N8b4V6.CFrame.Position
                    local aimPos = targetPart.Position + Vector3.new(0, 1.1, 0)
                    local desiredCf = CFrame.lookAt(camPos, aimPos)
                    h2N8b4V6.CFrame = h2N8b4V6.CFrame:Lerp(desiredCf, math.clamp((dt or 0.016) * 14, 0.05, 0.65))
                end)
            end
        end

        if fEn and rP and hM and h2N8b4V6 then
            local gY = rP:FindFirstChild("WaguriFlyGyro")
            local vL = rP:FindFirstChild("WaguriFlyVel")
            if not gY then
                gY = Instance.new("BodyGyro")
                gY.Name = "WaguriFlyGyro"
                gY.P = 9000
                gY.maxTorque = Vector3.new(9e5, 9e5, 9e5)
                gY.Parent = rP
            end
            if not vL then
                vL = Instance.new("BodyVelocity")
                vL.Name = "WaguriFlyVel"
                vL.maxForce = Vector3.new(9e5, 9e5, 9e5)
                vL.Parent = rP
            end
            gY.CFrame = CFrame.lookAt(rP.Position, rP.Position + h2N8b4V6.CFrame.LookVector)
            local mV = gVec(hM, h2N8b4V6)
            local aFS = sCap and math.min(fSpd, 42) or fSpd
            vL.Velocity = mV * aFS
        else
            cFly(cH)
        end

        movementFrameAccum = movementFrameAccum + (dt or 0.016)
        if movementFrameAccum >= 0.12 then
            movementFrameAccum = 0
            if gEn and cH then
                sInj(cH, rP, hM)
            end

            if rP and (kHitEn or kNearEn) and p9X2m7K4 then
                local _, bestChar = findNearestSurvivorTarget(rP.Position)
                if kHitEn then
                    for _, plr in ipairs(p9X2m7K4:GetPlayers()) do
                        if plr ~= d7Q3z9X5 and plr.Character and not iKill(plr, plr.Character) then
                            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                            if hrp then
                                pcall(function()
                                    hrp.Size = Vector3.new(kHitSz, kHitSz, kHitSz)
                                    hrp.Transparency = 0.75
                                    hrp.BrickColor = BrickColor.new("Really red")
                                    hrp.Material = Enum.Material.Neon
                                    hrp.CanCollide = false
                                end)
                            end
                        end
                    end
                end
                if kNearEn then
                    if bestChar then
                        if not kNearHl or kNearHl.Parent ~= bestChar then
                            clearNearHl()
                            local hl = Instance.new("Highlight")
                            hl.Name = "WaguriNearestTarget"
                            hl.Adornee = bestChar
                            hl.FillColor = Color3.fromRGB(255, 40, 120)
                            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                            hl.FillTransparency = 0.25
                            hl.OutlineTransparency = 0
                            hl.Parent = bestChar
                            kNearHl = hl
                        end
                    else
                        clearNearHl()
                    end
                else
                    clearNearHl()
                end
            elseif not kNearEn then
                clearNearHl()
            end
        end
    end))
end

-- ==========================================
-- DETEKSI NEXT MAP & KILLER (LOBI + VIOLENCE DISTRICT)
-- ==========================================
local VIOLENCE_DISTRICT_MAPS = {
    ["the bay harbor"] = "The Bay Harbor",
    ["ashwood farm"] = "Ashwood Farm",
    ["bloodbath! club"] = "BLOODBATH! Club",
    ["bloodbath club"] = "BLOODBATH! Club",
    ["firelink shrine"] = "Firelink Shrine",
    ["mercy hospital rooftop"] = "Mercy Hospital Rooftop",
    ["mount massive asylum"] = "Mount Massive Asylum",
    ["site 68"] = "Site 68",
    ["valdelobos village"] = "Valdelobos Village",
    ["woodview cabin"] = "Woodview Cabin"
}

local function matchViolenceDistrictMap(rawStr)
    if not rawStr or rawStr == "" then return nil end
    local clean = tostring(rawStr):gsub("^%s*(.-)%s*$", "%1"):lower()
    if VIOLENCE_DISTRICT_MAPS[clean] then
        return VIOLENCE_DISTRICT_MAPS[clean]
    end
    for key, properName in pairs(VIOLENCE_DISTRICT_MAPS) do
        if clean:find(key, 1, true) then
            return properName
        end
    end
    return nil
end

local function rPlr(rV)
    if rV == nil then return nil, nil end
    local sT = tostring(rV)
    if sT == "" or sT == "0" or sT == "None" or sT == "Nil" then return nil, nil end
    local nI = tonumber(sT)
    if nI and nI > 10000 and p9X2m7K4 then
        local pL = p9X2m7K4:GetPlayerByUserId(math.floor(nI))
        if pL then return pL.Name, pL.DisplayName end
        for _, p in ipairs(p9X2m7K4:GetPlayers()) do
            if p.UserId == math.floor(nI) then return p.Name, p.DisplayName end
        end
        return "ID:" .. tostring(math.floor(nI)), nil
    end
    if p9X2m7K4 then
        for _, p in ipairs(p9X2m7K4:GetPlayers()) do
            if p.Name:lower() == sT:lower() or p.DisplayName:lower() == sT:lower() then
                return p.Name, p.DisplayName
            end
        end
    end
    return sT, nil
end

local function vMap(nS)
    if not nS or nS == "" then return false end
    local lW = nS:lower()
    if lW == "workspace" or lW == "lobby" or lW == "lobi" or lW == "none" or lW == "nil" or lW == "unknown" or lW == "map" or lW == "maps" then
        return false
    end
    return true
end

local function sNext()
    local nU, nD, kT, nM = nil, nil, nil, nil
    local cList = {}
    if e9H2t5R8 then table.insert(cList, e9H2t5R8) end
    if w4G7s3E1 then table.insert(cList, w4G7s3E1) end
    if p9X2m7K4 then
        for _, p in ipairs(p9X2m7K4:GetPlayers()) do table.insert(cList, p) end
    end

    local function iC(rO)
        for _, oB in ipairs(rO:GetDescendants()) do
            local n = oB.Name:lower()
            if oB:IsA("StringValue") or oB:IsA("IntValue") or oB:IsA("NumberValue") or oB:IsA("ObjectValue") then
                local vR = nil
                if oB:IsA("ObjectValue") and oB.Value then vR = oB.Value.Name
                elseif not oB:IsA("ObjectValue") then vR = oB.Value end
                local sV = vR ~= nil and tostring(vR) or ""
                if sV ~= "" and sV ~= "None" and sV ~= "Nil" then
                    if (n:find("nextkiller") or n:find("upcomingkiller") or n:find("chosenkiller") or n:find("selectedkiller") or n:find("killeruser") or n:find("killerid") or n:find("killername") or n == "killer") and not nU then
                        local u, d = rPlr(vR)
                        if u then nU = u; nD = d end
                    elseif (n:find("killertype") or n:find("killerclass") or n:find("killerrole") or n:find("murderertype") or n:find("killerchar") or n:find("killer")) and not kT and not tonumber(sV) then
                        kT = sV
                    elseif (n:find("nextmap") or n:find("upcomingmap") or n:find("selectedmap") or n:find("chosenmap") or n:find("votemap") or n:find("currentmap") or n == "map" or n == "selected_map") and not nM then
                        local vdMap = matchViolenceDistrictMap(sV)
                        if vdMap then
                            nM = vdMap
                        elseif vMap(sV) then
                            nM = sV
                        end
                    end
                end
            end
            for aN, aV in pairs(oB:GetAttributes()) do
                local aL = tostring(aN):lower()
                local sV = tostring(aV)
                if sV ~= "" and sV ~= "nil" and sV ~= "None" then
                    if (aL:find("nextkiller") or aL:find("upcomingkiller") or aL:find("killeruser") or aL:find("killerid") or aL:find("killername") or aL == "killer") and not nU then
                        local u, d = rPlr(aV)
                        if u then nU = u; nD = d end
                    elseif (aL:find("killertype") or aL:find("killerclass") or aL:find("killerchar") or aL == "killer") and not kT and not tonumber(sV) then
                        kT = sV
                    elseif (aL:find("nextmap") or aL:find("upcomingmap") or aL:find("selectedmap") or aL:find("currentmap") or aL == "map") and not nM then
                        local vdMap = matchViolenceDistrictMap(sV)
                        if vdMap then
                            nM = vdMap
                        elseif vMap(sV) then
                            nM = sV
                        end
                    end
                end
            end
        end
    end

    for _, c in ipairs(cList) do pcall(function() iC(c) end) end

    pcall(function()
        local pG = d7Q3z9X5 and d7Q3z9X5:FindFirstChild("PlayerGui")
        if pG then
            for _, gI in ipairs(pG:GetDescendants()) do
                if not gI:IsDescendantOf(s1D6p9B2) and (gI:IsA("TextLabel") or gI:IsA("TextButton") or gI:IsA("TextBox")) then
                    local tX = tostring(gI.Text or "")
                    local matchedMap = matchViolenceDistrictMap(tX)
                    if matchedMap and not nM then
                        nM = matchedMap
                    end
                    local lW = tX:lower()
                    if not nM and (lW:find("next map") or lW:find("map:")) then
                        local cL = tX:gsub("^[Nn]ext%s*[Mm]ap%s*:?%s*", ""):gsub("^[Mm]ap%s*:?%s*", "")
                        local vdSub = matchViolenceDistrictMap(cL)
                        if vdSub then
                            nM = vdSub
                        elseif vMap(cL) then
                            nM = cL
                        end
                    end
                    if not nU and (lW:find("next killer") or lW:find("killer:")) then
                        local cL = tX:gsub("^[Nn]ext%s*[Kk]iller%s*:?%s*", ""):gsub("^[Kk]iller%s*:?%s*", "")
                        local u, d = rPlr(cL)
                        if u then nU = u; nD = d end
                    end
                end
            end
        end
    end)

    return { usn = nU or "Belum Terdeteksi", display = nD, killerType = kT or "Belum Terdeteksi", map = nM or "Belum Terdeteksi" }
end

spawnLoop(function()
    if d2X7n5V1 and k9M4p1S8.Visible then
        pcall(function()
            local iN = sNext()
            local uF = iN.display and (iN.usn .. " (" .. iN.display .. ")") or iN.usn
            b2R6y3C5.Text = string.format("Next Killer: %s\nTipe Killer: %s\nUSN Killer: %s\nNext Map: %s", iN.usn, iN.killerType, uF, iN.map)
        end)
    end
    task.wait(1.5)
end)

local fCam = false
t6R2j9M4(pMain, "Free Camera / Shift Lock [ L ]", function(sT) fCam = sT end)
if u2P7j5B9 then
    trackConn(u2P7j5B9.InputBegan:Connect(function(iP, gP)
        if scriptEnded then return end
        if not gP and iP.UserInputType == Enum.UserInputType.Keyboard and iP.KeyCode == Enum.KeyCode.L then
            fCam = not fCam
        end
    end))
end
if r5T8n2Q6 and u2P7j5B9 then
    trackConn(r5T8n2Q6.RenderStepped:Connect(function()
        if scriptEnded then return end
        if fCam then
            u2P7j5B9.MouseBehavior = Enum.MouseBehavior.LockCenter
        elseif u2P7j5B9.MouseBehavior == Enum.MouseBehavior.LockCenter then
            u2P7j5B9.MouseBehavior = Enum.MouseBehavior.Default
        end
    end))
end

t6R2j9M4(pSurv, "God Mode (Client Attempt)", function(sT)
    gEn = sT
    local cH = d7Q3z9X5 and d7Q3z9X5.Character
    local hM = cH and cH:FindFirstChildOfClass("Humanoid")
    local rT = cH and cH:FindFirstChild("HumanoidRootPart")
    if sT then
        if hM then
            sWS = (hM.WalkSpeed >= 12) and hM.WalkSpeed or 16
            if hM.JumpPower > 0 then sJP = hM.JumpPower end
            if hM.JumpHeight > 0 then sJH = hM.JumpHeight end
        end
        sInj(cH, rT, hM)
    else
        hJmp(false)
        if hM then
            pcall(function()
                hM.PlatformStand = false
                hM.Sit = false
                hM:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                hM.JumpPower = sJP or 50
                hM.JumpHeight = sJH or 7.2
                if not spEn then hM.WalkSpeed = sWS or 16 end
            end)
        end
    end
end)

t6R2j9M4(pSurv, "Auto Skill Check (Presisi Area Putih)", function(sT) aSK = sT end)
t6R2j9M4(pSurv, "Auto Generator (Otomatis Jalan Full)", function(sT) aGR = sT end)
t6R2j9M4(pSurv, "Auto Parry Deger", function(sT) aPR = sT end)
s4Y7p3F1(pSurv, "Parry Radius", 1, 50, 15, "studs", function(vL) pRad = vL end)

local pSC = {}
local scAccum = 0
if r5T8n2Q6 and v6K1d8F3 then
    trackConn(r5T8n2Q6.RenderStepped:Connect(function(dt)
        if scriptEnded or not aSK then return end
        scAccum = scAccum + (dt or 0.016)
        if scAccum < 0.08 then return end
        scAccum = 0
        pcall(function()
            local pG = d7Q3z9X5 and d7Q3z9X5:FindFirstChild("PlayerGui")
            if not pG then return end
            for _, gI in ipairs(pG:GetDescendants()) do
                if gI:IsA("GuiObject") and gI.Visible and not gI:IsDescendantOf(s1D6p9B2) then
                    local n = gI.Name:lower()
                    if n:find("skill") or n:find("check") or n:find("needle") or n:find("pointer") or n:find("rotator") or n:find("arrow") then
                        local nD = gI
                        local pO = nD.Parent
                        if pO and not pSC[pO] then
                            local sZ = nil
                            for _, cH in ipairs(pO:GetChildren()) do
                                local cN = cH.Name:lower()
                                if cN:find("zone") or cN:find("white") or cN:find("success") or cN:find("target") or cN:find("area") then
                                    sZ = cH
                                    break
                                end
                            end
                            if sZ and sZ:IsA("GuiObject") then
                                local dF = math.abs((nD.Rotation % 360) - (sZ.Rotation % 360))
                                if dF <= 8 or dF >= 352 then
                                    pSC[pO] = true
                                    v6K1d8F3:SendKeyEvent(true, Enum.KeyCode.Space, false, _0a1B2c3D)
                                    task.wait(0.02)
                                    v6K1d8F3:SendKeyEvent(false, Enum.KeyCode.Space, false, _0a1B2c3D)
                                    task.delay(1.5, function() pSC[pO] = nil end)
                                end
                            end
                        end
                    end
                end
            end
        end)
    end))
end

-- ==========================================
-- FULLBRIGHT & BOOST FPS DENGAN RESTORE AMAN (TANPA ERROR ATMOSPHERE)
-- ==========================================
local fbEn = false
local keEn = false
local seEn = false
local geEn = false
local fpEn = false

local defaultLightingState = {
    Brightness = l8M4v6Z2 and l8M4v6Z2.Brightness or 1,
    ClockTime = l8M4v6Z2 and l8M4v6Z2.ClockTime or 14,
    FogEnd = l8M4v6Z2 and l8M4v6Z2.FogEnd or 100000,
    GlobalShadows = l8M4v6Z2 and l8M4v6Z2.GlobalShadows or false,
    OutdoorAmbient = l8M4v6Z2 and l8M4v6Z2.OutdoorAmbient or Color3.fromRGB(128, 128, 128),
    Effects = {},
    Atmospheres = {}
}

if l8M4v6Z2 then
    for _, fx in ipairs(l8M4v6Z2:GetChildren()) do
        if isPostEffectClass(fx) then
            defaultLightingState.Effects[fx] = fx.Enabled
        elseif fx:IsA("Atmosphere") then
            defaultLightingState.Atmospheres[fx] = {
                Density = fx.Density,
                Glare = fx.Glare,
                Haze = fx.Haze
            }
        end
    end
end

local function applyBoostLightingOffEffects()
    for fx, wasEnabled in pairs(defaultLightingState.Effects) do
        if fx and fx.Parent then
            pcall(function() fx.Enabled = wasEnabled end)
        end
    end
    for atmo, props in pairs(defaultLightingState.Atmospheres) do
        if atmo and atmo.Parent then
            pcall(function()
                atmo.Density = props.Density
                atmo.Glare = props.Glare
                atmo.Haze = props.Haze
            end)
        end
    end
end

local function restoreDefaultLighting()
    pcall(function()
        if l8M4v6Z2 then
            l8M4v6Z2.Brightness = defaultLightingState.Brightness
            l8M4v6Z2.ClockTime = defaultLightingState.ClockTime
            l8M4v6Z2.FogEnd = defaultLightingState.FogEnd
            l8M4v6Z2.GlobalShadows = defaultLightingState.GlobalShadows
            l8M4v6Z2.OutdoorAmbient = defaultLightingState.OutdoorAmbient
        end
    end)
    applyBoostLightingOffEffects()
end

local savedPartProps = setmetatable({}, { __mode = "k" })
local savedTerrainProps = nil

local function snapshotTerrainDefault()
    if savedTerrainProps or not w4G7s3E1 then return end
    local tR = w4G7s3E1:FindFirstChildOfClass("Terrain")
    if tR then
        pcall(function()
            savedTerrainProps = {
                terrain = tR,
                WaterWaveSize = tR.WaterWaveSize,
                WaterWaveSpeed = tR.WaterWaveSpeed,
                WaterReflectance = tR.WaterReflectance,
                WaterTransparency = tR.WaterTransparency,
                Decoration = tR.Decoration
            }
        end)
    end
end

local function oPart(oB)
    if savedPartProps[oB] then return end
    pcall(function()
        if oB:IsA("BasePart") then
            savedPartProps[oB] = {
                kind = "part",
                CastShadow = oB.CastShadow,
                Material = oB.Material,
                TextureID = oB:IsA("MeshPart") and oB.TextureID or nil
            }
            oB.CastShadow = false
            oB.Material = Enum.Material.SmoothPlastic
            if oB:IsA("MeshPart") then oB.TextureID = "" end
        elseif oB:IsA("Decal") or oB:IsA("Texture") then
            savedPartProps[oB] = {
                kind = "decal",
                Transparency = oB.Transparency
            }
            oB.Transparency = 1
        elseif oB:IsA("ParticleEmitter") or oB:IsA("Trail") or oB:IsA("Beam") or oB:IsA("Smoke") or oB:IsA("Fire") or oB:IsA("Sparkles") then
            savedPartProps[oB] = {
                kind = "fx",
                Enabled = oB.Enabled
            }
            oB.Enabled = false
        end
    end)
end

local function restoreBoostedObjects()
    for oB, snap in pairs(savedPartProps) do
        if oB and oB.Parent then
            pcall(function()
                if snap.kind == "part" then
                    oB.CastShadow = snap.CastShadow
                    oB.Material = snap.Material
                    if snap.TextureID and oB:IsA("MeshPart") then
                        oB.TextureID = snap.TextureID
                    end
                elseif snap.kind == "decal" then
                    oB.Transparency = snap.Transparency
                elseif snap.kind == "fx" then
                    oB.Enabled = snap.Enabled
                end
            end)
        end
    end
    if savedTerrainProps and savedTerrainProps.terrain and savedTerrainProps.terrain.Parent then
        pcall(function()
            local tR = savedTerrainProps.terrain
            tR.WaterWaveSize = savedTerrainProps.WaterWaveSize
            tR.WaterWaveSpeed = savedTerrainProps.WaterWaveSpeed
            tR.WaterReflectance = savedTerrainProps.WaterReflectance
            tR.WaterTransparency = savedTerrainProps.WaterTransparency
            tR.Decoration = savedTerrainProps.Decoration
        end)
    end
end

local function aBoost(eN)
    snapshotTerrainDefault()
    pcall(function()
        if type(setfpscap) == "function" then
            pcall(setfpscap, eN and 144 or 60)
        end
        pcall(function()
            if type(settings) == "function" then
                local sObj = settings()
                if sObj and sObj.Rendering then
                    sObj.Rendering.QualityLevel = eN and Enum.QualityLevel.Level01 or Enum.QualityLevel.Automatic
                end
            end
        end)
        if eN then
            if l8M4v6Z2 then
                l8M4v6Z2.GlobalShadows = false
                l8M4v6Z2.FogEnd = 100000
                for _, fX in ipairs(l8M4v6Z2:GetChildren()) do
                    if isPostEffectClass(fX) then
                        pcall(function() fX.Enabled = false end)
                    elseif fX:IsA("Atmosphere") then
                        pcall(function()
                            fX.Density = 0
                            fX.Glare = 0
                            fX.Haze = 0
                        end)
                    end
                end
            end
            local tR = w4G7s3E1 and w4G7s3E1:FindFirstChildOfClass("Terrain")
            if tR then
                tR.WaterWaveSize = 0
                tR.WaterWaveSpeed = 0
                tR.WaterReflectance = 0
                tR.WaterTransparency = 1
                tR.Decoration = false
            end
        else
            restoreBoostedObjects()
            if not fbEn then
                restoreDefaultLighting()
            else
                applyBoostLightingOffEffects()
            end
        end
    end)
    if eN and w4G7s3E1 then
        task.spawn(function()
            local cT = 0
            for _, oB in ipairs(w4G7s3E1:GetDescendants()) do
                if scriptEnded or not fpEn then break end
                oPart(oB)
                cT = cT + 1
                if cT % 400 == 0 then task.wait() end
            end
        end)
    end
end

if w4G7s3E1 then
    trackConn(w4G7s3E1.DescendantAdded:Connect(function(oB)
        if not scriptEnded and fpEn then oPart(oB) end
    end))
end

local sCols = {
    SURVIVOR = Color3.fromRGB(50, 255, 255),
    ONE_HIT = Color3.fromRGB(255, 220, 40),
    DOWNED = Color3.fromRGB(255, 55, 55),
    HOOKED = Color3.fromRGB(255, 130, 0)
}

t6R2j9M4(pVis, "Floating FPS & Ping (Real-Time)", function(sT) e1B5c8H2 = sT; f7Q2m6W4.Visible = sT end)
t6R2j9M4(pVis, "Fullbright (Anti-Gelap)", function(sT)
    fbEn = sT
    if sT then
        pcall(function()
            if l8M4v6Z2 then
                l8M4v6Z2.Brightness = 2
                l8M4v6Z2.ClockTime = 14
                l8M4v6Z2.FogEnd = 100000
                l8M4v6Z2.GlobalShadows = false
                l8M4v6Z2.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
            end
        end)
    else
        restoreDefaultLighting()
    end
end)
t6R2j9M4(pVis, "ESP Killer", function(sT) keEn = sT end)
t6R2j9M4(pVis, "ESP Survivor (1 Hit / Hook / Downed)", function(sT) seEn = sT end)
c5W1b7Q8(pVis, "Warna Badan Survivor (Normal)", sCols.SURVIVOR, function(cL) sCols.SURVIVOR = cL end)
c5W1b7Q8(pVis, "Warna Badan Survivor (1 Hit)", sCols.ONE_HIT, function(cL) sCols.ONE_HIT = cL end)
c5W1b7Q8(pVis, "Warna Badan Survivor (Hook)", sCols.HOOKED, function(cL) sCols.HOOKED = cL end)
c5W1b7Q8(pVis, "Warna Badan Survivor (Downed)", sCols.DOWNED, function(cL) sCols.DOWNED = cL end)
t6R2j9M4(pVis, "ESP Generator Progress (%)", function(sT) geEn = sT end)
t6R2j9M4(pVis, "Boost FPS (Ringan & Anti-Drop)", function(sT) fpEn = sT; aBoost(sT) end)

local function iBool(oB, nM)
    if not oB then return false end
    for _, n in ipairs(nM) do
        local aT = oB:GetAttribute(n)
        if typeof(aT) == "boolean" and aT == true then return true end
        local cH = oB:FindFirstChild(n, true)
        if cH and cH:IsA("BoolValue") and cH.Value == true then return true end
    end
    return false
end

local function iHook(cH, rP)
    if iBool(cH, { "Hooked", "IsHooked", "OnHook" }) then return true end
    if rP then
        for _, jT in ipairs(rP:GetJoints()) do
            local p0, p1 = jT.Part0, jT.Part1
            local oT = (p0 == rP) and p1 or p0
            if oT and oT.Name:lower():find("hook") then return true end
        end
    end
    return false
end

local function gStat(pL, cH, hM)
    local rP = cH:FindFirstChild("HumanoidRootPart")
    if iHook(cH, rP) then return "HOOKED", sCols.HOOKED end
    local iD = iBool(cH, { "Downed", "IsDowned", "Knocked" }) or iBool(pL, { "Downed", "IsDowned" })
    if not iD and hM and hM.Health > 0 and hM.Health <= 15 then iD = true end
    if iD then return "DOWNED", sCols.DOWNED end
    local iO = iBool(cH, { "Injured", "IsInjured", "OneHit", "Hurt", "Wounded" }) or iBool(pL, { "Injured", "IsInjured", "OneHit" })
    if not iO and hM and hM.MaxHealth > 0 and hM.Health > 0 and hM.Health < (hM.MaxHealth - 0.5) then iO = true end
    if iO then return "1 HIT", sCols.ONE_HIT end
    return "SURVIVOR", sCols.SURVIVOR
end

local function uESP(pL, eT, eN, tX, cL)
    if not pL.Character then return end
    local cH = pL.Character
    local rP = cH:FindFirstChild("HumanoidRootPart")
    if not rP then return end
    local eE = cH:FindFirstChild("CustomESP_" .. eT)
    local eC = cH:FindFirstChild("CustomChams_" .. eT)
    if eN then
        if not eE then
            local bB = Instance.new("BillboardGui")
            bB.Name = "CustomESP_" .. eT
            bB.Adornee = rP
            bB.Size = UDim2.new(0, 140, 0, 55)
            bB.StudsOffset = Vector3.new(0, 3.5, 0)
            bB.AlwaysOnTop = true
            bB.Parent = cH
            local tL = Instance.new("TextLabel")
            tL.Name = "EspText"
            tL.Parent = bB
            tL.BackgroundTransparency = 1
            tL.Size = UDim2.new(1, 0, 1, 0)
            tL.Font = Enum.Font.GothamBold
            tL.Text = tX
            tL.TextColor3 = cL
            tL.TextSize = 13
            tL.TextStrokeTransparency = 0.2
        else
            eE.EspText.Text = tX
            eE.EspText.TextColor3 = cL
        end
        if not eC then
            local hL = Instance.new("Highlight")
            hL.Name = "CustomChams_" .. eT
            hL.Adornee = cH
            hL.FillColor = cL
            hL.OutlineColor = Color3.fromRGB(255, 255, 255)
            hL.FillTransparency = 0.35
            hL.OutlineTransparency = 0
            hL.Parent = cH
        else
            eC.FillColor = cL
        end
    else
        if eE then pcall(function() eE:Destroy() end) end
        if eC then pcall(function() eC:Destroy() end) end
    end
end

local cachedGenerators = {}
local lastGenScan = 0

local function refreshGeneratorCache()
    local list = {}
    if w4G7s3E1 then
        for _, oB in ipairs(w4G7s3E1:GetDescendants()) do
            if oB.Name == "Generator" and (oB:IsA("Model") or oB:IsA("BasePart")) then
                local pT = oB:IsA("Model") and (oB.PrimaryPart or oB:FindFirstChildWhichIsA("BasePart")) or oB
                if pT then
                    table.insert(list, { model = oB, part = pT })
                end
            end
        end
    end
    cachedGenerators = list
    lastGenScan = os.clock()
end

spawnLoop(function()
    if (keEn or seEn or geEn or aGR or scriptUserDetectEn) and p9X2m7K4 and d7Q3z9X5 then
        pcall(function()
            local cH = d7Q3z9X5.Character
            local rP = cH and cH:FindFirstChild("HumanoidRootPart")

            if keEn or seEn or scriptUserDetectEn then
                for _, pL in ipairs(p9X2m7K4:GetPlayers()) do
                    if pL ~= d7Q3z9X5 and pL.Character then
                        if scriptUserDetectEn then
                            updateFellowHeadBadge(pL, isFellowScriptUser(pL))
                        end
                        local pC = pL.Character
                        local pH = pC:FindFirstChildOfClass("Humanoid")
                        if iKill(pL, pC) then
                            uESP(pL, "Survivor", false, "", Color3.new())
                            uESP(pL, "Killer", keEn, "[KILLER]\n" .. pL.Name, Color3.fromRGB(255, 50, 50))
                        else
                            uESP(pL, "Killer", false, "", Color3.new())
                            local sN, sC = gStat(pL, pC, pH)
                            uESP(pL, "Survivor", seEn, "[" .. sN .. "]\n" .. pL.Name, sC)
                        end
                    end
                end
            end

            if geEn or aGR then
                if (os.clock() - lastGenScan) > 5 or #cachedGenerators == 0 then
                    refreshGeneratorCache()
                end
                for _, item in ipairs(cachedGenerators) do
                    local oB = item.model
                    local pT = item.part
                    if oB and oB.Parent and pT and pT.Parent then
                        if aGR and rP and (rP.Position - pT.Position).Magnitude <= 10 then
                            local pR = oB:FindFirstChildWhichIsA("ProximityPrompt", true)
                            if pR then
                                pR.Enabled = true
                                if type(fireproximityprompt) == "function" then pcall(fireproximityprompt, pR) end
                            end
                        end
                        local eE = pT:FindFirstChild("GenProgressESP")
                        local rP2 = oB:GetAttribute("Progress") or oB:GetAttribute("RepairProgress") or 0
                        if rP2 <= 1 and rP2 > 0 then rP2 = rP2 * 100 end
                        local cP = math.clamp(math.floor(rP2 + 0.5), 0, 100)
                        if geEn then
                            if not eE then
                                local bB = Instance.new("BillboardGui")
                                bB.Name = "GenProgressESP"
                                bB.Adornee = pT
                                bB.Size = UDim2.new(0, 100, 0, 40)
                                bB.StudsOffset = Vector3.new(0, 3, 0)
                                bB.AlwaysOnTop = true
                                bB.Parent = pT
                                local tL = Instance.new("TextLabel")
                                tL.Name = "GenText"
                                tL.Parent = bB
                                tL.BackgroundTransparency = 1
                                tL.Size = UDim2.new(1, 0, 1, 0)
                                tL.Font = Enum.Font.GothamBold
                                tL.TextColor3 = Color3.fromRGB(255, 200, 0)
                                tL.TextSize = 12
                                tL.TextStrokeTransparency = 0.2
                            else
                                eE.GenText.Text = string.format("Generator\n[%d%%]", cP)
                            end
                        elseif eE then
                            pcall(function() eE:Destroy() end)
                        end
                    end
                end
            end
        end)
    end
    task.wait(0.5)
end)

-- ==========================================
-- CROSSHAIR
-- ==========================================
local chEn = false
local chCol = Color3.fromRGB(0, 255, 200)
local chSz = 12
local chTh = 2
local chGp = 5
local chOp = 100
local chDt = true
local chOl = true
local chSt = "Veil"
local chOY = 0

local chCnt = Instance.new("Frame")
chCnt.Name = "WaguriCrosshair"
chCnt.Parent = s1D6p9B2
chCnt.BackgroundTransparency = 1
chCnt.AnchorPoint = Vector2.new(0.5, 0.5)
chCnt.Position = UDim2.new(0.5, 0, 0.5, 0)
chCnt.Size = UDim2.new(0, 160, 0, 160)
chCnt.ZIndex = 5
chCnt.Visible = false

local function mCP(nM)
    local f = Instance.new("Frame")
    f.Name = nM
    f.Parent = chCnt
    f.BorderSizePixel = 0
    f.AnchorPoint = Vector2.new(0.5, 0.5)
    f.ZIndex = 6
    local s = Instance.new("UIStroke")
    s.Name = "Outline"
    s.Color = Color3.fromRGB(0, 0, 0)
    s.Thickness = 1
    s.Parent = f
    return f, s
end

local cTp, cTpS = mCP("Top")
local cBt, cBtS = mCP("Bottom")
local cLf, cLfS = mCP("Left")
local cRg, cRgS = mCP("Right")
local cDt, cDtS = mCP("Dot")
Instance.new("UICorner", cDt).CornerRadius = UDim.new(1, 0)

local cRn = Instance.new("Frame")
cRn.Name = "Ring"
cRn.Parent = chCnt
cRn.BackgroundTransparency = 1
cRn.AnchorPoint = Vector2.new(0.5, 0.5)
cRn.Position = UDim2.new(0.5, 0, 0.5, 0)
cRn.ZIndex = 6
Instance.new("UICorner", cRn).CornerRadius = UDim.new(1, 0)
local cRnS = Instance.new("UIStroke")
cRnS.Color = chCol
cRnS.Thickness = 1.8
cRnS.Parent = cRn

local vT1, vT1S = mCP("VeilTick1")
local vT2, vT2S = mCP("VeilTick2")

local function rCH()
    chCnt.Visible = chEn
    chCnt.Position = UDim2.new(0.5, 0, 0.5, chOY)
    local tr = 1 - math.clamp(chOp / 100, 0, 1)
    local oT = chOl and tr or 1
    local aL = { { f = cTp, s = cTpS }, { f = cBt, s = cBtS }, { f = cLf, s = cLfS }, { f = cRg, s = cRgS }, { f = cDt, s = cDtS }, { f = vT1, s = vT1S }, { f = vT2, s = vT2S } }
    for _, it in ipairs(aL) do
        it.f.BackgroundColor3 = chCol
        it.f.BackgroundTransparency = tr
        it.s.Transparency = oT
    end
    cRnS.Color = chCol
    cRnS.Transparency = tr
    cRnS.Thickness = math.max(1.2, chTh * 0.8)
    local hG, ln, th = chGp, chSz, chTh
    local ds = hG + (ln / 2)
    cTp.Rotation = 0; cBt.Rotation = 0; cLf.Rotation = 0; cRg.Rotation = 0
    cRn.Visible = false; vT1.Visible = false; vT2.Visible = false
    local dS = math.max(3, th + 2)
    cDt.Size = UDim2.new(0, dS, 0, dS)
    cDt.Position = UDim2.new(0.5, 0, 0.5, 0)
    cDt.Visible = chDt

    if chSt == "Dot" then
        cTp.Visible = false; cBt.Visible = false; cLf.Visible = false; cRg.Visible = false
        cDt.Visible = true; cDt.Size = UDim2.new(0, math.max(4, th + 3), 0, math.max(4, th + 3))
    elseif chSt == "Circle" then
        cTp.Visible = false; cBt.Visible = false; cLf.Visible = false; cRg.Visible = false
        cRn.Visible = true; local d = (hG + ln) * 2; cRn.Size = UDim2.new(0, d, 0, d)
    elseif chSt == "X" then
        cTp.Visible = true; cBt.Visible = true; cLf.Visible = true; cRg.Visible = true
        local dg = math.floor(ds * 0.72)
        cTp.Size = UDim2.new(0, th, 0, ln); cTp.Position = UDim2.new(0.5, -dg, 0.5, -dg); cTp.Rotation = -45
        cBt.Size = UDim2.new(0, th, 0, ln); cBt.Position = UDim2.new(0.5, dg, 0.5, dg); cBt.Rotation = -45
        cLf.Size = UDim2.new(0, th, 0, ln); cLf.Position = UDim2.new(0.5, -dg, 0.5, dg); cLf.Rotation = 45
        cRg.Size = UDim2.new(0, th, 0, ln); cRg.Position = UDim2.new(0.5, dg, 0.5, -dg); cRg.Rotation = 45
    elseif chSt == "Veil" then
        cTp.Visible = false; cBt.Visible = true; cLf.Visible = true; cRg.Visible = true; cRn.Visible = true
        local rD = (hG + 4) * 2; cRn.Size = UDim2.new(0, rD, 0, rD)
        cLf.Size = UDim2.new(0, ln + 4, 0, th); cLf.Position = UDim2.new(0.5, -(ds + 2), 0.5, 0)
        cRg.Size = UDim2.new(0, ln + 4, 0, th); cRg.Position = UDim2.new(0.5, (ds + 2), 0.5, 0)
        cBt.Size = UDim2.new(0, th, 0, ln + 12); cBt.Position = UDim2.new(0.5, 0, 0.5, ds + 6)
        vT1.Visible = true; vT1.Size = UDim2.new(0, math.max(8, ln), 0, math.max(1, th - 0.5)); vT1.Position = UDim2.new(0.5, 0, 0.5, hG + math.floor(ln * 0.65) + 4)
        vT2.Visible = true; vT2.Size = UDim2.new(0, math.max(5, math.floor(ln * 0.6)), 0, math.max(1, th - 0.5)); vT2.Position = UDim2.new(0.5, 0, 0.5, hG + ln + 11)
    else
        cTp.Visible = true; cBt.Visible = true; cLf.Visible = true; cRg.Visible = true
        cTp.Size = UDim2.new(0, th, 0, ln); cTp.Position = UDim2.new(0.5, 0, 0.5, -ds)
        cBt.Size = UDim2.new(0, th, 0, ln); cBt.Position = UDim2.new(0.5, 0, 0.5, ds)
        cLf.Size = UDim2.new(0, ln, 0, th); cLf.Position = UDim2.new(0.5, -ds, 0.5, 0)
        cRg.Size = UDim2.new(0, ln, 0, th); cRg.Position = UDim2.new(0.5, ds, 0.5, 0)
    end
end

local _, sChU = t6R2j9M4(pCross, "Aktifkan Custom Crosshair", function(sT) chEn = sT; rCH() end)
_, sCCU = c5W1b7Q8(pCross, "Warna Crosshair", chCol, function(cL) chCol = cL; rCH() end)
_, sSzS = s4Y7p3F1(pCross, "Ukuran Garis (Size)", 2, 30, chSz, "px", function(vL) chSz = vL; rCH() end)
_, sThS = s4Y7p3F1(pCross, "Ketebalan Garis (Thickness)", 1, 8, chTh, "px", function(vL) chTh = vL; rCH() end)
_, sGpS = s4Y7p3F1(pCross, "Celah Tengah (Gap)", 0, 25, chGp, "px", function(vL) chGp = vL; rCH() end)
_, sOYS = s4Y7p3F1(pCross, "Posisi Vertikal (Offset Y)", -40, 40, chOY, "px", function(vL) chOY = vL; rCH() end)
s4Y7p3F1(pCross, "Transparansi Crosshair", 10, 100, chOp, "%", function(vL) chOp = vL; rCH() end)
_, sDtU = t6R2j9M4(pCross, "Titik Tengah (Center Dot)", function(sT) chDt = sT; rCH() end)
sDtU(true, true)
_, sOlU = t6R2j9M4(pCross, "Garis Tepi Hitam (Outline)", function(sT) chOl = sT; rCH() end)
sOlU(true, true)

-- ==========================================
-- FITUR KILLER (+ AUTO LOCK SURVI & KEYBIND)
-- ==========================================
t6R2j9M4(pKill, "Killer Hitbox Expander", function(sT)
    kHitEn = sT
    if not sT and p9X2m7K4 then
        for _, plr in ipairs(p9X2m7K4:GetPlayers()) do
            if plr ~= d7Q3z9X5 and plr.Character then
                local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    pcall(function()
                        hrp.Size = Vector3.new(2, 2, 1)
                        hrp.Transparency = 1
                        hrp.CanCollide = false
                    end)
                end
            end
        end
    end
end)

s4Y7p3F1(pKill, "Ukuran Hitbox Survivor", 4, 25, 10, "studs", function(vL) kHitSz = vL end)

t6R2j9M4(pKill, "Killer Speed Boost", function(sT)
    kSpdEn = sT
    if not sT and d7Q3z9X5 and d7Q3z9X5.Character then
        local hM = d7Q3z9X5.Character:FindFirstChildOfClass("Humanoid")
        if hM then pcall(function() hM.WalkSpeed = 16 end) end
    end
end)

s4Y7p3F1(pKill, "Kecepatan Killer", 16, 60, 24, "WS", function(vL) kWalkSpd = vL end)

t6R2j9M4(pKill, "Highlight Target Survivor Terdekat", function(sT)
    kNearEn = sT
    if not sT then clearNearHl() end
end)

toggleWithKeybindRow(pKill, "Auto Lock Survi (Kamera)", kAutoLockKey, function(sT)
    kAutoLockSurvi = sT
    if not sT and h2N8b4V6 then
        pcall(function()
            if h2N8b4V6.CameraType == Enum.CameraType.Scriptable then
                h2N8b4V6.CameraType = Enum.CameraType.Custom
            end
        end)
    end
end, function(newKeyCode)
    kAutoLockKey = newKeyCode
end)

-- ==========================================
-- FITUR TELEPORT
-- ==========================================
local function tpToCF(cf)
    local cH = d7Q3z9X5 and d7Q3z9X5.Character
    local rT = cH and cH:FindFirstChild("HumanoidRootPart")
    if rT and cf then
        pcall(function()
            rT.CFrame = cf + Vector3.new(0, 3.5, 0)
        end)
    end
end

actBtn(pTp, "Teleport ke Generator Belum Selesai", "TP GEN", function()
    local cH = d7Q3z9X5 and d7Q3z9X5.Character
    local rT = cH and cH:FindFirstChild("HumanoidRootPart")
    if not rT then return end
    refreshGeneratorCache()
    local bestPart, bestDist = nil, math.huge
    for _, item in ipairs(cachedGenerators) do
        local oB = item.model
        local pT = item.part
        if oB and oB.Parent and pT and pT.Parent then
            local prog = oB:GetAttribute("Progress") or oB:GetAttribute("RepairProgress") or 0
            if prog <= 1 and prog > 0 then prog = prog * 100 end
            if prog < 100 then
                local dist = (rT.Position - pT.Position).Magnitude
                if dist < bestDist and dist > 6 then
                    bestDist = dist
                    bestPart = pT
                end
            end
        end
    end
    if bestPart then tpToCF(bestPart.CFrame) end
end)

actBtn(pTp, "Teleport ke Exit Gate Terdekat", "TP EXIT", function()
    local cH = d7Q3z9X5 and d7Q3z9X5.Character
    local rT = cH and cH:FindFirstChild("HumanoidRootPart")
    if not rT or not w4G7s3E1 then return end
    local bestPart, bestDist = nil, math.huge
    for _, oB in ipairs(w4G7s3E1:GetDescendants()) do
        local low = oB.Name:lower()
        if (low:find("exit") or low:find("gate")) and (oB:IsA("Model") or oB:IsA("BasePart")) then
            local pT = oB:IsA("Model") and (oB.PrimaryPart or oB:FindFirstChildWhichIsA("BasePart")) or oB
            if pT then
                local dist = (rT.Position - pT.Position).Magnitude
                if dist < bestDist then
                    bestDist = dist
                    bestPart = pT
                end
            end
        end
    end
    if bestPart then tpToCF(bestPart.CFrame) end
end)

actBtn(pTp, "Teleport ke Survivor Terdekat", "TP SURV", function()
    local cH = d7Q3z9X5 and d7Q3z9X5.Character
    local rT = cH and cH:FindFirstChild("HumanoidRootPart")
    if not rT or not p9X2m7K4 then return end
    local bestRoot, bestDist = nil, math.huge
    for _, plr in ipairs(p9X2m7K4:GetPlayers()) do
        if plr ~= d7Q3z9X5 and plr.Character and not iKill(plr, plr.Character) then
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local dist = (rT.Position - hrp.Position).Magnitude
                if dist < bestDist then
                    bestDist = dist
                    bestRoot = hrp
                end
            end
        end
    end
    if bestRoot then tpToCF(bestRoot.CFrame) end
end)

actBtn(pTp, "Teleport ke Killer", "TP KILLER", function()
    if not p9X2m7K4 then return end
    for _, plr in ipairs(p9X2m7K4:GetPlayers()) do
        if plr ~= d7Q3z9X5 and plr.Character and iKill(plr, plr.Character) then
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                tpToCF(hrp.CFrame)
                break
            end
        end
    end
end)

print("waguri-hub v4.8 loaded!")
