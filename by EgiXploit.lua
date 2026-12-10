local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
if PlayerGui:FindFirstChild("EgiXploitUI") then
    PlayerGui.EgiXploitUI:Destroy()
end

local CustomUI = {}

local Themes = {
    Emerald = {
        BG         = Color3.fromRGB(10, 15, 13),
        HEADER     = Color3.fromRGB(14, 21, 18),
        SURFACE    = Color3.fromRGB(18, 27, 23),
        SURFACE2   = Color3.fromRGB(25, 38, 32),
        BORDER     = Color3.fromRGB(38, 62, 51),
        ACCENT     = Color3.fromRGB(16, 185, 129),
        TEXT       = Color3.fromRGB(236, 245, 241),
        TEXT_DIM   = Color3.fromRGB(130, 160, 147),
    },
    CyberCyan = {
        BG         = Color3.fromRGB(10, 14, 18),
        HEADER     = Color3.fromRGB(14, 20, 26),
        SURFACE    = Color3.fromRGB(18, 26, 34),
        SURFACE2   = Color3.fromRGB(25, 36, 48),
        BORDER     = Color3.fromRGB(38, 58, 78),
        ACCENT     = Color3.fromRGB(56, 189, 248),
        TEXT       = Color3.fromRGB(236, 244, 250),
        TEXT_DIM   = Color3.fromRGB(130, 154, 176),
    },
    RoyalViolet = {
        BG         = Color3.fromRGB(14, 11, 19),
        HEADER     = Color3.fromRGB(20, 15, 27),
        SURFACE    = Color3.fromRGB(26, 20, 35),
        SURFACE2   = Color3.fromRGB(36, 28, 48),
        BORDER     = Color3.fromRGB(58, 46, 78),
        ACCENT     = Color3.fromRGB(168, 85, 247),
        TEXT       = Color3.fromRGB(244, 238, 250),
        TEXT_DIM   = Color3.fromRGB(156, 138, 176),
    },
    AmberGold = {
        BG         = Color3.fromRGB(16, 13, 10),
        HEADER     = Color3.fromRGB(23, 19, 14),
        SURFACE    = Color3.fromRGB(30, 24, 18),
        SURFACE2   = Color3.fromRGB(42, 34, 25),
        BORDER     = Color3.fromRGB(68, 55, 40),
        ACCENT     = Color3.fromRGB(245, 158, 11),
        TEXT       = Color3.fromRGB(250, 244, 235),
        TEXT_DIM   = Color3.fromRGB(172, 152, 128),
    },
    CrimsonRed = {
        BG         = Color3.fromRGB(17, 10, 11),
        HEADER     = Color3.fromRGB(24, 14, 16),
        SURFACE    = Color3.fromRGB(32, 19, 21),
        SURFACE2   = Color3.fromRGB(45, 26, 29),
        BORDER     = Color3.fromRGB(74, 40, 45),
        ACCENT     = Color3.fromRGB(239, 68, 68),
        TEXT       = Color3.fromRGB(250, 238, 239),
        TEXT_DIM   = Color3.fromRGB(175, 132, 137),
    },
    OceanBlue = {
        BG         = Color3.fromRGB(9, 13, 22),
        HEADER     = Color3.fromRGB(13, 19, 31),
        SURFACE    = Color3.fromRGB(17, 25, 41),
        SURFACE2   = Color3.fromRGB(24, 35, 57),
        BORDER     = Color3.fromRGB(37, 55, 88),
        ACCENT     = Color3.fromRGB(59, 130, 246),
        TEXT       = Color3.fromRGB(236, 242, 252),
        TEXT_DIM   = Color3.fromRGB(132, 152, 185),
    },
    NeonLime = {
        BG         = Color3.fromRGB(12, 16, 10),
        HEADER     = Color3.fromRGB(17, 23, 14),
        SURFACE    = Color3.fromRGB(22, 30, 18),
        SURFACE2   = Color3.fromRGB(31, 42, 25),
        BORDER     = Color3.fromRGB(50, 68, 40),
        ACCENT     = Color3.fromRGB(132, 204, 22),
        TEXT       = Color3.fromRGB(242, 248, 235),
        TEXT_DIM   = Color3.fromRGB(148, 168, 130),
    },
    MidnightMono = {
        BG         = Color3.fromRGB(12, 12, 14),
        HEADER     = Color3.fromRGB(18, 18, 20),
        SURFACE    = Color3.fromRGB(24, 24, 27),
        SURFACE2   = Color3.fromRGB(34, 34, 38),
        BORDER     = Color3.fromRGB(52, 52, 58),
        ACCENT     = Color3.fromRGB(228, 228, 231),
        TEXT       = Color3.fromRGB(244, 244, 245),
        TEXT_DIM   = Color3.fromRGB(150, 150, 160),
    },
    SunsetOrange = {
        BG         = Color3.fromRGB(18, 12, 10),
        HEADER     = Color3.fromRGB(25, 17, 14),
        SURFACE    = Color3.fromRGB(33, 22, 18),
        SURFACE2   = Color3.fromRGB(46, 31, 25),
        BORDER     = Color3.fromRGB(74, 49, 40),
        ACCENT     = Color3.fromRGB(249, 115, 22),
        TEXT       = Color3.fromRGB(252, 242, 236),
        TEXT_DIM   = Color3.fromRGB(176, 144, 130),
    },
    ArcticIce = {
        BG         = Color3.fromRGB(10, 16, 18),
        HEADER     = Color3.fromRGB(14, 22, 25),
        SURFACE    = Color3.fromRGB(18, 29, 33),
        SURFACE2   = Color3.fromRGB(25, 41, 46),
        BORDER     = Color3.fromRGB(39, 64, 72),
        ACCENT     = Color3.fromRGB(45, 212, 191),
        TEXT       = Color3.fromRGB(236, 248, 248),
        TEXT_DIM   = Color3.fromRGB(130, 165, 168),
    },
    SakuraPink = {
        BG         = Color3.fromRGB(18, 11, 15),
        HEADER     = Color3.fromRGB(25, 15, 21),
        SURFACE    = Color3.fromRGB(33, 20, 28),
        SURFACE2   = Color3.fromRGB(46, 28, 39),
        BORDER     = Color3.fromRGB(74, 44, 62),
        ACCENT     = Color3.fromRGB(244, 114, 182),
        TEXT       = Color3.fromRGB(252, 238, 246),
        TEXT_DIM   = Color3.fromRGB(178, 135, 160),
    },
    ToxicMatrix = {
        BG         = Color3.fromRGB(8, 14, 9),
        HEADER     = Color3.fromRGB(11, 20, 13),
        SURFACE    = Color3.fromRGB(15, 27, 17),
        SURFACE2   = Color3.fromRGB(21, 38, 24),
        BORDER     = Color3.fromRGB(32, 62, 37),
        ACCENT     = Color3.fromRGB(34, 197, 94),
        TEXT       = Color3.fromRGB(235, 250, 238),
        TEXT_DIM   = Color3.fromRGB(122, 166, 130),
    }
}

local Icons = {
    shield          = "rbxassetid://10734951847",
    zap             = "rbxassetid://10747384394",
    users           = "rbxassetid://10747373426",
    user            = "rbxassetid://10747373176",
    keyboard        = "rbxassetid://10723415766",
    play            = "rbxassetid://10734923549",
    settings        = "rbxassetid://10734950309",
    palette         = "rbxassetid://10734910430",
    search          = "rbxassetid://10734943674",
    chevron         = "rbxassetid://10709790948",
    bell            = "rbxassetid://10709775704",
    default         = "rbxassetid://10709798174",
    star            = "rbxassetid://10734966248",
    award           = "rbxassetid://10709769406",
    gift            = "rbxassetid://10723396402",
    check           = "rbxassetid://10709790644",
    ["map-pin"]     = "rbxassetid://10734886004",
    compass         = "rbxassetid://10709811445",
    ["shopping-bag"]  = "rbxassetid://10734956084",
    ["shopping-cart"] = "rbxassetid://10734956210",
    tag             = "rbxassetid://10734975214",
    trophy          = "rbxassetid://10747364514",
    ["alert-circle"] = "rbxassetid://10709752996",
    home            = "rbxassetid://10723407389",
    sparkles        = "rbxassetid://10734965572",
    coins           = "rbxassetid://10709806740",
    flame           = "rbxassetid://10723376505",
    crown           = "rbxassetid://10709818626",
    eye             = "rbxassetid://10723346959",
    lock            = "rbxassetid://10723434711"
}

local Theme = Themes.Emerald
local ThemeUpdaters = {}

local function bindTheme(fn)
    table.insert(ThemeUpdaters, fn)
    fn(Theme)
end

function CustomUI:AddTheme(name, colorTable)
    Themes[name] = colorTable
end

function CustomUI:SetTheme(themeName)
    if not Themes[themeName] then return end
    Theme = Themes[themeName]
    for _, fn in ipairs(ThemeUpdaters) do
        fn(Theme)
    end
end

function CustomUI:GetThemes()
    local list = {}
    for k in pairs(Themes) do
        table.insert(list, k)
    end
    table.sort(list)
    return list
end

local function tween(obj, props, t, style, dir)
    local tw = TweenService:Create(
        obj,
        TweenInfo.new(t or 0.2, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out),
        props
    )
    tw:Play()
    return tw
end

local function corner(inst, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 8)
    c.Parent = inst
    return c
end

local function stroke(inst, th)
    local s = Instance.new("UIStroke")
    s.Thickness = th or 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = inst
    bindTheme(function(T) s.Color = T.BORDER end)
    return s
end

local function makeIcon(parent, iconKey, size, pos, useAccent)
    local img = Instance.new("ImageLabel")
    img.Size = UDim2.new(0, size or 15, 0, size or 15)
    img.Position = pos or UDim2.new(0, 10, 0.5, -(size or 15) / 2)
    img.BackgroundTransparency = 1
    img.Image = Icons[iconKey] or iconKey or Icons.default
    img.ScaleType = Enum.ScaleType.Fit
    img.Parent = parent
    bindTheme(function(T)
        img.ImageColor3 = useAccent and T.ACCENT or T.TEXT_DIM
    end)
    return img
end

local NotifHolder = nil

function CustomUI:Notify(title, message, duration, iconKey)
    if not NotifHolder or not NotifHolder.Parent then return end
    local dur = duration or 2.8

    local wrapper = Instance.new("Frame")
    wrapper.Size = UDim2.new(1, 0, 0, 0)
    wrapper.BackgroundTransparency = 1
    wrapper.ClipsDescendants = false
    wrapper.Parent = NotifHolder

    local card = Instance.new("CanvasGroup")
    card.Size = UDim2.new(1, 0, 0, 52)
    card.Position = UDim2.new(1, 30, 0, 0)
    card.GroupTransparency = 1
    card.BackgroundColor3 = Theme.HEADER
    card.BorderSizePixel = 0
    card.Parent = wrapper
    corner(card, 9)

    local cardStroke = Instance.new("UIStroke")
    cardStroke.Thickness = 1.2
    cardStroke.Color = Theme.BORDER
    cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    cardStroke.Parent = card

    local accentBar = Instance.new("Frame")
    accentBar.Size = UDim2.new(0, 3, 1, -14)
    accentBar.Position = UDim2.new(0, 6, 0, 7)
    accentBar.BackgroundColor3 = Theme.ACCENT
    accentBar.BorderSizePixel = 0
    accentBar.Parent = card
    corner(accentBar, 2)

    local iconBadge = Instance.new("Frame")
    iconBadge.Size = UDim2.new(0, 26, 0, 26)
    iconBadge.Position = UDim2.new(0, 15, 0.5, -14)
    iconBadge.BackgroundColor3 = Theme.SURFACE2
    iconBadge.BorderSizePixel = 0
    iconBadge.Parent = card
    corner(iconBadge, 6)

    local ic = Instance.new("ImageLabel")
    ic.Size = UDim2.new(0, 14, 0, 14)
    ic.Position = UDim2.new(0.5, -7, 0.5, -7)
    ic.BackgroundTransparency = 1
    ic.Image = Icons[iconKey] or iconKey or Icons.bell
    ic.ImageColor3 = Theme.ACCENT
    ic.ScaleType = Enum.ScaleType.Fit
    ic.Parent = iconBadge

    local tLbl = Instance.new("TextLabel")
    tLbl.Size = UDim2.new(1, -54, 0, 16)
    tLbl.Position = UDim2.new(0, 47, 0, 8)
    tLbl.BackgroundTransparency = 1
    tLbl.Text = title or "Notification"
    tLbl.TextColor3 = Theme.TEXT
    tLbl.Font = Enum.Font.GothamBold
    tLbl.TextSize = 11
    tLbl.TextXAlignment = Enum.TextXAlignment.Left
    tLbl.TextTruncate = Enum.TextTruncate.AtEnd
    tLbl.Parent = card

    local mLbl = Instance.new("TextLabel")
    mLbl.Size = UDim2.new(1, -54, 0, 15)
    mLbl.Position = UDim2.new(0, 47, 0, 25)
    mLbl.BackgroundTransparency = 1
    mLbl.Text = message or ""
    mLbl.TextColor3 = Theme.TEXT_DIM
    mLbl.Font = Enum.Font.Gotham
    mLbl.TextSize = 10
    mLbl.TextXAlignment = Enum.TextXAlignment.Left
    mLbl.TextTruncate = Enum.TextTruncate.AtEnd
    mLbl.Parent = card

    local progBg = Instance.new("Frame")
    progBg.Size = UDim2.new(1, 0, 0, 2)
    progBg.Position = UDim2.new(0, 0, 1, -2)
    progBg.BackgroundColor3 = Theme.SURFACE2
    progBg.BorderSizePixel = 0
    progBg.Parent = card

    local progFill = Instance.new("Frame")
    progFill.Size = UDim2.new(1, 0, 1, 0)
    progFill.BackgroundColor3 = Theme.ACCENT
    progFill.BorderSizePixel = 0
    progFill.Parent = progBg

    tween(wrapper, { Size = UDim2.new(1, 0, 0, 52) }, 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    tween(card, { Position = UDim2.new(0, 0, 0, 0), GroupTransparency = 0 }, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    tween(progFill, { Size = UDim2.new(0, 0, 1, 0) }, dur, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)

    task.delay(dur, function()
        if not wrapper or not wrapper.Parent then return end
        tween(card, { Position = UDim2.new(1, 30, 0, 0), GroupTransparency = 1 }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local shrink = tween(wrapper, { Size = UDim2.new(1, 0, 0, 0) }, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        shrink.Completed:Wait()
        if wrapper then wrapper:Destroy() end
    end)
end

function CustomUI:CreateWindow(titleText, iconName)
    local gui = Instance.new("ScreenGui")
    gui.Name = "EgiXploitUI"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = PlayerGui

    NotifHolder = Instance.new("Frame")
    NotifHolder.Name = "Notifications"
    NotifHolder.Size = UDim2.new(0, 235, 1, -24)
    NotifHolder.Position = UDim2.new(1, -249, 0, 12)
    NotifHolder.BackgroundTransparency = 1
    NotifHolder.Parent = gui

    local nLayout = Instance.new("UIListLayout")
    nLayout.Padding = UDim.new(0, 7)
    nLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    nLayout.SortOrder = Enum.SortOrder.LayoutOrder
    nLayout.Parent = NotifHolder

    local FULL_SIZE = UDim2.new(0, 310, 0, 360)
    local MINI_SIZE = UDim2.new(0, 310, 0, 38)
    local TARGET_POS = UDim2.new(0, 18, 0.5, -180)
    local HIDDEN_POS = UDim2.new(0, -340, 0.5, -180)
    local RADIUS = 12

    local main = Instance.new("CanvasGroup")
    main.Name = "Main"
    main.Size = FULL_SIZE
    main.Position = HIDDEN_POS
    main.GroupTransparency = 1
    main.BorderSizePixel = 0
    main.Parent = gui
    corner(main, RADIUS)
    stroke(main, 1.3)
    bindTheme(function(T) main.BackgroundColor3 = T.BG end)

    local uiScale = Instance.new("UIScale")
    uiScale.Scale = 0.92
    uiScale.Parent = main

    tween(main, { Position = TARGET_POS, GroupTransparency = 0 }, 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    tween(uiScale, { Scale = 1 }, 0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    CustomUI:Notify(titleText or "EgiXploit", "UI loaded successfully", 3, iconName or "shield")

    local header = Instance.new("Frame")
    header.Size = UDim2.new(1, 0, 0, 38)
    header.BorderSizePixel = 0
    header.Parent = main
    corner(header, RADIUS)
    bindTheme(function(T) header.BackgroundColor3 = T.HEADER end)

    local headerBottomPatch = Instance.new("Frame")
    headerBottomPatch.Size = UDim2.new(1, 0, 0, RADIUS)
    headerBottomPatch.Position = UDim2.new(0, 0, 1, -RADIUS)
    headerBottomPatch.BorderSizePixel = 0
    headerBottomPatch.ZIndex = 1
    headerBottomPatch.Parent = header
    bindTheme(function(T) headerBottomPatch.BackgroundColor3 = T.HEADER end)

    local headerDivider = Instance.new("Frame")
    headerDivider.Size = UDim2.new(1, 0, 0, 1)
    headerDivider.Position = UDim2.new(0, 0, 1, -1)
    headerDivider.BorderSizePixel = 0
    headerDivider.ZIndex = 2
    headerDivider.Parent = header
    bindTheme(function(T) headerDivider.BackgroundColor3 = T.BORDER end)

    local hIcon = makeIcon(header, iconName or "shield", 16, UDim2.new(0, 12, 0.5, -8), true)
    hIcon.ZIndex = 2

    local hTitle = Instance.new("TextLabel")
    hTitle.Size = UDim2.new(1, -95, 1, 0)
    hTitle.Position = UDim2.new(0, 34, 0, 0)
    hTitle.BackgroundTransparency = 1
    hTitle.Text = titleText or "EgiXploit"
    hTitle.Font = Enum.Font.GothamBold
    hTitle.TextSize = 13
    hTitle.TextXAlignment = Enum.TextXAlignment.Left
    hTitle.ZIndex = 2
    hTitle.Parent = header
    bindTheme(function(T) hTitle.TextColor3 = T.TEXT end)

    local minBtn = Instance.new("TextButton")
    minBtn.Size = UDim2.new(0, 26, 0, 26)
    minBtn.Position = UDim2.new(1, -58, 0, 6)
    minBtn.BackgroundTransparency = 1
    minBtn.Text = "-"
    minBtn.Font = Enum.Font.GothamBold
    minBtn.TextSize = 16
    minBtn.ZIndex = 2
    minBtn.Parent = header
    bindTheme(function(T) minBtn.TextColor3 = T.TEXT_DIM end)

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 26, 0, 26)
    closeBtn.Position = UDim2.new(1, -30, 0, 6)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Text = "x"
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 14
    closeBtn.ZIndex = 2
    closeBtn.Parent = header
    bindTheme(function(T) closeBtn.TextColor3 = T.TEXT_DIM end)

    local body = Instance.new("Frame")
    body.Size = UDim2.new(1, 0, 1, -38)
    body.Position = UDim2.new(0, 0, 0, 38)
    body.BackgroundTransparency = 1
    body.Parent = main

    local minimized = false
    minBtn.MouseButton1Click:Connect(function()
        minimized = not minimized
        if minimized then
            body.Visible = false
            headerBottomPatch.Visible = false
            headerDivider.Visible = false
            minBtn.Text = "+"
            tween(main, { Size = MINI_SIZE }, 0.2)
        else
            tween(main, { Size = FULL_SIZE }, 0.2)
            task.delay(0.12, function()
                if not minimized then
                    headerBottomPatch.Visible = true
                    headerDivider.Visible = true
                    body.Visible = true
                end
            end)
            minBtn.Text = "-"
        end
    end)

    local closing = false
    closeBtn.MouseButton1Click:Connect(function()
        if closing then return end
        closing = true
        tween(uiScale, { Scale = 0.9 }, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local exitTween = tween(
            main,
            {
                Position = UDim2.new(main.Position.X.Scale, main.Position.X.Offset - 40, main.Position.Y.Scale, main.Position.Y.Offset),
                GroupTransparency = 1
            },
            0.22,
            Enum.EasingStyle.Quad,
            Enum.EasingDirection.In
        )
        exitTween.Completed:Wait()
        gui:Destroy()
    end)

    local dragging, dragStart, startPos
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -12, 1, -46)
    scroll.Position = UDim2.new(0, 6, 0, 4)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 2
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    scroll.Parent = body
    bindTheme(function(T) scroll.ScrollBarImageColor3 = T.ACCENT end)

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = scroll

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 4)
    pad.PaddingBottom = UDim.new(0, 8)
    pad.PaddingLeft = UDim.new(0, 4)
    pad.PaddingRight = UDim.new(0, 6)
    pad.Parent = scroll

    local footer = Instance.new("Frame")
    footer.Size = UDim2.new(1, 0, 0, 38)
    footer.Position = UDim2.new(0, 0, 1, -38)
    footer.BorderSizePixel = 0
    footer.Parent = body
    corner(footer, RADIUS)
    bindTheme(function(T) footer.BackgroundColor3 = T.HEADER end)

    local footerTopPatch = Instance.new("Frame")
    footerTopPatch.Size = UDim2.new(1, 0, 0, RADIUS)
    footerTopPatch.Position = UDim2.new(0, 0, 0, 0)
    footerTopPatch.BorderSizePixel = 0
    footerTopPatch.ZIndex = 1
    footerTopPatch.Parent = footer
    bindTheme(function(T) footerTopPatch.BackgroundColor3 = T.HEADER end)

    local fDiv = Instance.new("Frame")
    fDiv.Size = UDim2.new(1, 0, 0, 1)
    fDiv.BorderSizePixel = 0
    fDiv.ZIndex = 2
    fDiv.Parent = footer
    bindTheme(function(T) fDiv.BackgroundColor3 = T.BORDER end)

    local searchWrap = Instance.new("Frame")
    searchWrap.Size = UDim2.new(1, -20, 0, 24)
    searchWrap.Position = UDim2.new(0, 10, 0, 7)
    searchWrap.ZIndex = 2
    searchWrap.Parent = footer
    corner(searchWrap, 7)
    stroke(searchWrap, 1)
    bindTheme(function(T) searchWrap.BackgroundColor3 = T.SURFACE end)

    local sIcon = makeIcon(searchWrap, "search", 13, UDim2.new(0, 7, 0.5, -6.5), false)
    sIcon.ZIndex = 3

    local searchBox = Instance.new("TextBox")
    searchBox.Size = UDim2.new(1, -28, 1, 0)
    searchBox.Position = UDim2.new(0, 24, 0, 0)
    searchBox.BackgroundTransparency = 1
    searchBox.PlaceholderText = "Find a control..."
    searchBox.Text = ""
    searchBox.Font = Enum.Font.Gotham
    searchBox.TextSize = 11
    searchBox.TextXAlignment = Enum.TextXAlignment.Left
    searchBox.ClearTextOnFocus = false
    searchBox.ZIndex = 3
    searchBox.Parent = searchWrap
    bindTheme(function(T)
        searchBox.PlaceholderColor3 = T.TEXT_DIM
        searchBox.TextColor3 = T.TEXT
    end)

    local searchableItems = {}
    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        local q = searchBox.Text:lower()
        for _, item in ipairs(searchableItems) do
            item.frame.Visible = (q == "" or item.name:lower():find(q, 1, true) ~= nil)
        end
    end)

    local function attachControls(containerParent)
        local Ctrl = {}

        local function createCard(height)
            local card = Instance.new("Frame")
            card.Size = UDim2.new(1, 0, 0, height or 32)
            card.Parent = containerParent
            corner(card, 8)
            stroke(card, 1)
            bindTheme(function(T) card.BackgroundColor3 = T.SURFACE end)
            return card
        end

        local function addLabelWithIcon(parent, text, iconKey, rightMargin)
            makeIcon(parent, iconKey, 14, UDim2.new(0, 10, 0, 9), true)

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, -(32 + (rightMargin or 10)), 0, 32)
            lbl.Position = UDim2.new(0, 30, 0, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = text
            lbl.Font = Enum.Font.GothamMedium
            lbl.TextSize = 12
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = parent
            bindTheme(function(T) lbl.TextColor3 = T.TEXT end)
            return lbl
        end

        function Ctrl:Section(text)
            local sec = Instance.new("TextLabel")
            sec.Size = UDim2.new(1, 0, 0, 18)
            sec.BackgroundTransparency = 1
            sec.Text = " " .. text:upper()
            sec.Font = Enum.Font.GothamBold
            sec.TextSize = 10
            sec.TextXAlignment = Enum.TextXAlignment.Left
            sec.Parent = containerParent
            bindTheme(function(T) sec.TextColor3 = T.ACCENT end)
        end

        function Ctrl:Label(text)
            local card = createCard(28)
            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, -20, 1, 0)
            lbl.Position = UDim2.new(0, 10, 0, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = text
            lbl.Font = Enum.Font.Gotham
            lbl.TextSize = 11
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = card
            bindTheme(function(T) lbl.TextColor3 = T.TEXT_DIM end)
            table.insert(searchableItems, { name = text, frame = card })
            return {
                Set = function(_, newText)
                    lbl.Text = newText
                end
            }
        end

        function Ctrl:Toggle(name, default, callback, iconKey)
            local state = default or false
            local card = createCard(32)
            addLabelWithIcon(card, name, iconKey or "zap", 46)

            local hit = Instance.new("TextButton")
            hit.Size = UDim2.new(1, 0, 1, 0)
            hit.BackgroundTransparency = 1
            hit.Text = ""
            hit.Parent = card

            local pill = Instance.new("Frame")
            pill.Size = UDim2.new(0, 32, 0, 16)
            pill.Position = UDim2.new(1, -40, 0.5, -8)
            pill.Parent = card
            corner(pill, 8)
            bindTheme(function(T) pill.BackgroundColor3 = state and T.ACCENT or T.SURFACE2 end)

            local knob = Instance.new("Frame")
            knob.Size = UDim2.new(0, 12, 0, 12)
            knob.Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
            knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            knob.Parent = pill
            corner(knob, 6)

            local function setState(val, fireCb)
                state = val
                tween(pill, { BackgroundColor3 = state and Theme.ACCENT or Theme.SURFACE2 }, 0.15)
                tween(knob, { Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6) }, 0.15)
                if fireCb then
                    CustomUI:Notify(name, state and "Enabled" or "Disabled", 2, iconKey or "zap")
                    if callback then callback(state) end
                end
            end

            hit.MouseButton1Click:Connect(function()
                setState(not state, true)
            end)

            table.insert(searchableItems, { name = name, frame = card })
            return {
                Set = function(_, val)
                    setState(val, true)
                end,
                Get = function()
                    return state
                end
            }
        end

        function Ctrl:Slider(name, min, max, default, callback, iconKey)
            local val = math.clamp(default or min, min, max)
            local card = createCard(46)
            addLabelWithIcon(card, name, iconKey or "default", 54)

            local valBox = Instance.new("TextBox")
            valBox.Size = UDim2.new(0, 42, 0, 19)
            valBox.Position = UDim2.new(1, -50, 0, 6)
            valBox.Text = tostring(val)
            valBox.Font = Enum.Font.GothamBold
            valBox.TextSize = 11
            valBox.ClearTextOnFocus = false
            valBox.Parent = card
            corner(valBox, 5)
            stroke(valBox, 1)
            bindTheme(function(T)
                valBox.BackgroundColor3 = T.SURFACE2
                valBox.TextColor3 = T.ACCENT
            end)

            local track = Instance.new("TextButton")
            track.Size = UDim2.new(1, -20, 0, 5)
            track.Position = UDim2.new(0, 10, 0, 33)
            track.Text = ""
            track.AutoButtonColor = false
            track.Parent = card
            corner(track, 3)
            bindTheme(function(T) track.BackgroundColor3 = T.SURFACE2 end)

            local fill = Instance.new("Frame")
            fill.Size = UDim2.new((val - min) / (max - min), 0, 1, 0)
            fill.Parent = track
            corner(fill, 3)
            bindTheme(function(T) fill.BackgroundColor3 = T.ACCENT end)

            local function setValue(newVal, notifyUser)
                val = math.clamp(math.floor(newVal + 0.5), min, max)
                local pct = (val - min) / (max - min)
                fill.Size = UDim2.new(pct, 0, 1, 0)
                valBox.Text = tostring(val)
                if notifyUser then
                    CustomUI:Notify(name, "Value set to " .. tostring(val), 2, iconKey or "default")
                end
                if callback then callback(val) end
            end

            valBox.FocusLost:Connect(function()
                local typed = tonumber(valBox.Text)
                if typed then
                    setValue(typed, true)
                else
                    valBox.Text = tostring(val)
                end
            end)

            local sliding = false
            local function updateFromInput(input)
                local pct = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
                setValue(min + (max - min) * pct, false)
            end

            track.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    sliding = true
                    updateFromInput(input)
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    updateFromInput(input)
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if sliding and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    sliding = false
                    CustomUI:Notify(name, "Value set to " .. tostring(val), 2, iconKey or "default")
                end
            end)

            table.insert(searchableItems, { name = name, frame = card })
            return {
                Set = function(_, newVal)
                    setValue(newVal, true)
                end,
                Get = function()
                    return val
                end
            }
        end

        function Ctrl:Dropdown(name, options, callback, iconKey)
            local open = false
            local selected = options[1] or "None"
            local card = createCard(32)
            card.ClipsDescendants = true
            addLabelWithIcon(card, name, iconKey or "users", 102)

            local selLbl = Instance.new("TextLabel")
            selLbl.Size = UDim2.new(0, 75, 0, 32)
            selLbl.Position = UDim2.new(1, -100, 0, 0)
            selLbl.BackgroundTransparency = 1
            selLbl.Text = selected
            selLbl.Font = Enum.Font.Gotham
            selLbl.TextSize = 11
            selLbl.TextXAlignment = Enum.TextXAlignment.Right
            selLbl.Parent = card
            bindTheme(function(T) selLbl.TextColor3 = T.TEXT_DIM end)

            local arrow = makeIcon(card, "chevron", 13, UDim2.new(1, -21, 0, 9.5), false)
            arrow.Rotation = 90

            local hit = Instance.new("TextButton")
            hit.Size = UDim2.new(1, 0, 0, 32)
            hit.BackgroundTransparency = 1
            hit.Text = ""
            hit.Parent = card

            local list = Instance.new("Frame")
            list.Size = UDim2.new(1, -12, 0, #options * 24)
            list.Position = UDim2.new(0, 6, 0, 34)
            list.BackgroundTransparency = 1
            list.Parent = card

            local lLayout = Instance.new("UIListLayout")
            lLayout.Padding = UDim.new(0, 2)
            lLayout.Parent = list

            local function buildOptions(optList)
                for _, child in ipairs(list:GetChildren()) do
                    if child:IsA("TextButton") then
                        child:Destroy()
                    end
                end
                list.Size = UDim2.new(1, -12, 0, #optList * 24)
                for _, opt in ipairs(optList) do
                    local ob = Instance.new("TextButton")
                    ob.Size = UDim2.new(1, 0, 0, 22)
                    ob.Text = "  " .. opt
                    ob.Font = Enum.Font.Gotham
                    ob.TextSize = 11
                    ob.TextXAlignment = Enum.TextXAlignment.Left
                    ob.Parent = list
                    corner(ob, 5)
                    bindTheme(function(T)
                        ob.BackgroundColor3 = T.SURFACE2
                        ob.TextColor3 = T.TEXT
                    end)

                    ob.MouseButton1Click:Connect(function()
                        selected = opt
                        selLbl.Text = opt
                        open = false
                        tween(arrow, { Rotation = 90 }, 0.15)
                        tween(card, { Size = UDim2.new(1, 0, 0, 32) }, 0.15)
                        if callback then callback(opt) end
                        CustomUI:Notify(name, "Selected: " .. opt, 2, iconKey or "users")
                    end)
                end
            end

            buildOptions(options)

            hit.MouseButton1Click:Connect(function()
                open = not open
                tween(arrow, { Rotation = open and 180 or 90 }, 0.15)
                local count = 0
                for _, c in ipairs(list:GetChildren()) do
                    if c:IsA("TextButton") then count += 1 end
                end
                local targetH = open and (38 + count * 24) or 32
                tween(card, { Size = UDim2.new(1, 0, 0, targetH) }, 0.15)
            end)

            table.insert(searchableItems, { name = name, frame = card })
            return {
                Refresh = function(_, newOptions)
                    buildOptions(newOptions)
                    selected = newOptions[1] or "None"
                    selLbl.Text = selected
                end,
                Get = function()
                    return selected
                end
            }
        end

        function Ctrl:TextBox(name, defaultText, placeholder, callback, iconKey)
            local card = createCard(32)
            addLabelWithIcon(card, name, iconKey or "user", 110)

            local box = Instance.new("TextBox")
            box.Size = UDim2.new(0, 96, 0, 20)
            box.Position = UDim2.new(1, -104, 0.5, -10)
            box.Text = defaultText or ""
            box.PlaceholderText = placeholder or "Type..."
            box.Font = Enum.Font.Gotham
            box.TextSize = 11
            box.Parent = card
            corner(box, 5)
            stroke(box, 1)
            bindTheme(function(T)
                box.BackgroundColor3 = T.SURFACE2
                box.PlaceholderColor3 = T.TEXT_DIM
                box.TextColor3 = T.TEXT
            end)

            box.FocusLost:Connect(function()
                CustomUI:Notify(name, "Updated: " .. box.Text, 2, iconKey or "user")
                if callback then callback(box.Text) end
            end)

            table.insert(searchableItems, { name = name, frame = card })
            return {
                Set = function(_, txt)
                    box.Text = txt
                end,
                Get = function()
                    return box.Text
                end
            }
        end

        function Ctrl:Keybind(name, defaultKey, callback, iconKey)
            local currentKey = defaultKey or Enum.KeyCode.F
            local listening = false
            local card = createCard(32)
            addLabelWithIcon(card, name, iconKey or "keyboard", 65)

            local bindBtn = Instance.new("TextButton")
            bindBtn.Size = UDim2.new(0, 48, 0, 20)
            bindBtn.Position = UDim2.new(1, -56, 0.5, -10)
            bindBtn.Text = currentKey.Name
            bindBtn.Font = Enum.Font.GothamBold
            bindBtn.TextSize = 11
            bindBtn.Parent = card
            corner(bindBtn, 5)
            stroke(bindBtn, 1)
            bindTheme(function(T)
                bindBtn.BackgroundColor3 = T.SURFACE2
                bindBtn.TextColor3 = T.ACCENT
            end)

            bindBtn.MouseButton1Click:Connect(function()
                listening = true
                bindBtn.Text = "..."
            end)

            UserInputService.InputBegan:Connect(function(input, gp)
                if listening and input.UserInputType == Enum.UserInputType.Keyboard then
                    listening = false
                    currentKey = input.KeyCode
                    bindBtn.Text = currentKey.Name
                    CustomUI:Notify(name, "Keybind set to " .. currentKey.Name, 2, iconKey or "keyboard")
                    if callback then callback(currentKey) end
                elseif not gp and input.KeyCode == currentKey then
                    CustomUI:Notify(name, "Triggered (" .. currentKey.Name .. ")", 1.8, iconKey or "keyboard")
                    if callback then callback(currentKey) end
                end
            end)

            table.insert(searchableItems, { name = name, frame = card })
        end

        function Ctrl:Button(name, callback, iconKey)
            local card = createCard(32)
            addLabelWithIcon(card, name, iconKey or "play", 20)

            local hit = Instance.new("TextButton")
            hit.Size = UDim2.new(1, 0, 1, 0)
            hit.BackgroundTransparency = 1
            hit.Text = ""
            hit.Parent = card

            hit.MouseButton1Click:Connect(function()
                card.BackgroundColor3 = Theme.SURFACE2
                tween(card, { BackgroundColor3 = Theme.SURFACE }, 0.2)
                CustomUI:Notify(name, "Action executed", 2, iconKey or "play")
                if callback then callback() end
            end)

            table.insert(searchableItems, { name = name, frame = card })
        end

        function Ctrl:CreateFolder(name, iconKey)
            local opened = false
            local folderWrap = Instance.new("Frame")
            folderWrap.Size = UDim2.new(1, 0, 0, 32)
            folderWrap.AutomaticSize = Enum.AutomaticSize.Y
            folderWrap.Parent = containerParent
            corner(folderWrap, 8)
            stroke(folderWrap, 1)
            bindTheme(function(T) folderWrap.BackgroundColor3 = T.SURFACE end)

            local fLayout = Instance.new("UIListLayout")
            fLayout.Padding = UDim.new(0, 4)
            fLayout.SortOrder = Enum.SortOrder.LayoutOrder
            fLayout.Parent = folderWrap

            local topBtn = Instance.new("TextButton")
            topBtn.Size = UDim2.new(1, 0, 0, 32)
            topBtn.BackgroundTransparency = 1
            topBtn.Text = ""
            topBtn.LayoutOrder = 1
            topBtn.Parent = folderWrap
            addLabelWithIcon(topBtn, name, iconKey or "settings", 26)

            local chevron = makeIcon(topBtn, "chevron", 13, UDim2.new(1, -21, 0, 9.5), false)

            local inner = Instance.new("Frame")
            inner.Size = UDim2.new(1, 0, 0, 0)
            inner.AutomaticSize = Enum.AutomaticSize.Y
            inner.BackgroundTransparency = 1
            inner.Visible = false
            inner.LayoutOrder = 2
            inner.Parent = folderWrap

            local inLayout = Instance.new("UIListLayout")
            inLayout.Padding = UDim.new(0, 5)
            inLayout.Parent = inner

            local inPad = Instance.new("UIPadding")
            inPad.PaddingLeft = UDim.new(0, 6)
            inPad.PaddingRight = UDim.new(0, 6)
            inPad.PaddingBottom = UDim.new(0, 6)
            inPad.Parent = inner

            topBtn.MouseButton1Click:Connect(function()
                opened = not opened
                inner.Visible = opened
                tween(chevron, { Rotation = opened and 90 or 0 }, 0.15)
            end)

            return attachControls(inner)
        end

        return Ctrl
    end

    return attachControls(scroll)
end

return CustomUI
