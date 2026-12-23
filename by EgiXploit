local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local CustomUI = {}
CustomUI.__index = CustomUI

local Themes = {
    Emerald = {
        Background = Color3.fromRGB(14, 18, 16),
        Header = Color3.fromRGB(18, 24, 21),
        Element = Color3.fromRGB(22, 30, 26),
        ElementHover = Color3.fromRGB(28, 38, 33),
        Accent = Color3.fromRGB(16, 185, 129),
        AccentDark = Color3.fromRGB(10, 120, 85),
        Text = Color3.fromRGB(240, 245, 242),
        SubText = Color3.fromRGB(150, 165, 158),
        Border = Color3.fromRGB(35, 50, 42)
    },
    Dark = {
        Background = Color3.fromRGB(15, 15, 18),
        Header = Color3.fromRGB(20, 20, 24),
        Element = Color3.fromRGB(26, 26, 32),
        ElementHover = Color3.fromRGB(34, 34, 42),
        Accent = Color3.fromRGB(99, 102, 241),
        AccentDark = Color3.fromRGB(67, 56, 202),
        Text = Color3.fromRGB(245, 245, 250),
        SubText = Color3.fromRGB(160, 160, 175),
        Border = Color3.fromRGB(40, 40, 50)
    },
    Crimson = {
        Background = Color3.fromRGB(18, 13, 14),
        Header = Color3.fromRGB(25, 17, 19),
        Element = Color3.fromRGB(32, 22, 24),
        ElementHover = Color3.fromRGB(42, 28, 31),
        Accent = Color3.fromRGB(239, 68, 68),
        AccentDark = Color3.fromRGB(185, 28, 28),
        Text = Color3.fromRGB(250, 240, 242),
        SubText = Color3.fromRGB(175, 150, 155),
        Border = Color3.fromRGB(55, 35, 38)
    },
    Ocean = {
        Background = Color3.fromRGB(12, 17, 23),
        Header = Color3.fromRGB(16, 23, 31),
        Element = Color3.fromRGB(21, 30, 41),
        ElementHover = Color3.fromRGB(28, 40, 54),
        Accent = Color3.fromRGB(14, 165, 233),
        AccentDark = Color3.fromRGB(3, 105, 161),
        Text = Color3.fromRGB(240, 247, 252),
        SubText = Color3.fromRGB(148, 168, 184),
        Border = Color3.fromRGB(33, 48, 64)
    },
    Amethyst = {
        Background = Color3.fromRGB(17, 14, 22),
        Header = Color3.fromRGB(23, 19, 30),
        Element = Color3.fromRGB(30, 24, 39),
        ElementHover = Color3.fromRGB(39, 31, 51),
        Accent = Color3.fromRGB(168, 85, 247),
        AccentDark = Color3.fromRGB(126, 34, 206),
        Text = Color3.fromRGB(247, 242, 252),
        SubText = Color3.fromRGB(168, 154, 184),
        Border = Color3.fromRGB(49, 39, 64)
    },
    Sunset = {
        Background = Color3.fromRGB(20, 15, 13),
        Header = Color3.fromRGB(28, 20, 17),
        Element = Color3.fromRGB(36, 26, 22),
        ElementHover = Color3.fromRGB(46, 33, 28),
        Accent = Color3.fromRGB(249, 115, 22),
        AccentDark = Color3.fromRGB(194, 65, 12),
        Text = Color3.fromRGB(252, 245, 240),
        SubText = Color3.fromRGB(184, 162, 150),
        Border = Color3.fromRGB(61, 44, 36)
    }
}

local CurrentThemeName = "Emerald"
local CurrentTheme = Themes[CurrentThemeName]
local ThemeRegistry = {}

local Icons = {
    ["shield"] = "rbxassetid://10734951847",
    ["zap"] = "rbxassetid://10747384394",
    ["star"] = "rbxassetid://10734966248",
    ["award"] = "rbxassetid://10709769406",
    ["compass"] = "rbxassetid://10709811445",
    ["gift"] = "rbxassetid://10723396402",
    ["check"] = "rbxassetid://10709790644",
    ["shopping-cart"] = "rbxassetid://10734952479",
    ["sparkles"] = "rbxassetid://10734964852",
    ["palette"] = "rbxassetid://10734910430",
    ["alert-circle"] = "rbxassetid://10709752996",
    ["clock"] = "rbxassetid://10709805144",
    ["info"] = "rbxassetid://10723415903",
    ["settings"] = "rbxassetid://10734950309",
    ["home"] = "rbxassetid://10723407389",
    ["user"] = "rbxassetid://10747373176",
    ["users"] = "rbxassetid://10747373426",
    ["keyboard"] = "rbxassetid://10723415766",
    ["folder"] = "rbxassetid://10723387563",
    ["chevron-down"] = "rbxassetid://10709790948",
    ["chevron-up"] = "rbxassetid://10709791523",
    ["minus"] = "rbxassetid://10734896206",
    ["plus"] = "rbxassetid://10734924532",
    ["x"] = "rbxassetid://10747384394",
    ["bell"] = "rbxassetid://10709775704",
    ["eye"] = "rbxassetid://10723346959",
    ["lock"] = "rbxassetid://10723434711",
    ["unlock"] = "rbxassetid://10747366027",
    ["refresh"] = "rbxassetid://10734933222",
    ["search"] = "rbxassetid://10734943674",
    ["trash"] = "rbxassetid://10747362393",
    ["play"] = "rbxassetid://10734923549",
    ["pause"] = "rbxassetid://10734919336",
    ["sliders"] = "rbxassetid://10734963400",
    ["tag"] = "rbxassetid://10734976528",
    ["trophy"] = "rbxassetid://10747364234",
    ["flame"] = "rbxassetid://10723376114",
    ["heart"] = "rbxassetid://10723406885",
    ["map-pin"] = "rbxassetid://10734886004",
    ["rocket"] = "rbxassetid://10734934585",
    ["crown"] = "rbxassetid://10709818626",
    ["gem"] = "rbxassetid://10723396000",
    ["coins"] = "rbxassetid://10709806740"
}

local function GetIcon(name)
    if not name then
        return ""
    end
    if string.find(tostring(name), "rbxassetid://") then
        return name
    end
    return Icons[string.lower(tostring(name))] or Icons["sparkles"]
end

local function FormatSeconds(sec)
    sec = math.max(0, math.floor(tonumber(sec) or 0))
    local hours = math.floor(sec / 3600)
    local mins = math.floor((sec % 3600) / 60)
    local secs = sec % 60
    if hours > 0 then
        return string.format("%02d:%02d:%02d", hours, mins, secs)
    end
    return string.format("%02d:%02d", mins, secs)
end

local function RegisterTheme(instance, property, themeKey)
    table.insert(ThemeRegistry, {
        Instance = instance,
        Property = property,
        Key = themeKey
    })
    if CurrentTheme[themeKey] then
        instance[property] = CurrentTheme[themeKey]
    end
end

local function Create(className, properties, children)
    local inst = Instance.new(className)
    for k, v in pairs(properties or {}) do
        if k ~= "Parent" then
            inst[k] = v
        end
    end
    for _, child in ipairs(children or {}) do
        child.Parent = inst
    end
    if properties and properties.Parent then
        inst.Parent = properties.Parent
    end
    return inst
end

local function Tween(instance, duration, properties, style, dir)
    local info = TweenInfo.new(
        duration,
        style or Enum.EasingStyle.Quad,
        dir or Enum.EasingDirection.Out
    )
    local tween = TweenService:Create(instance, info, properties)
    tween:Play()
    return tween
end

local function MakeDraggable(dragHandle, targetFrame)
    local dragging = false
    local dragInput, dragStart, startPos

    dragHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = targetFrame.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    dragHandle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            targetFrame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

local GuiParent = (gethui and gethui()) or CoreGui

local ExistingGui = GuiParent:FindFirstChild("EgiXploit_Library")
if ExistingGui then
    ExistingGui:Destroy()
end

local ScreenGui = Create("ScreenGui", {
    Name = "EgiXploit_Library",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    Parent = GuiParent
})

local NotifyContainer = Create("Frame", {
    Name = "Notifications",
    Size = UDim2.new(0, 240, 1, -20),
    Position = UDim2.new(1, -250, 0, 10),
    BackgroundTransparency = 1,
    Parent = ScreenGui
}, {
    Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    })
})

function CustomUI:AddTheme(name, colorTable)
    Themes[name] = colorTable
end

function CustomUI:GetThemes()
    local list = {}
    for name, _ in pairs(Themes) do
        table.insert(list, name)
    end
    table.sort(list)
    return list
end

function CustomUI:SetTheme(themeName)
    if Themes[themeName] then
        CurrentThemeName = themeName
        CurrentTheme = Themes[themeName]
        for i = #ThemeRegistry, 1, -1 do
            local item = ThemeRegistry[i]
            if item.Instance and item.Instance.Parent then
                Tween(item.Instance, 0.25, {
                    [item.Property] = CurrentTheme[item.Key]
                })
            else
                table.remove(ThemeRegistry, i)
            end
        end
    end
end

function CustomUI:Notify(title, message, duration, iconName)
    duration = duration or 3
    local notifFrame = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundTransparency = 0.05,
        ClipsDescendants = true,
        Parent = NotifyContainer
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 8) })
    })
    RegisterTheme(notifFrame, "BackgroundColor3", "Header")

    local stroke = Create("UIStroke", {
        Thickness = 1.2,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = notifFrame
    })
    RegisterTheme(stroke, "Color", "Accent")

    local iconImg = Create("ImageLabel", {
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(0, 10, 0.5, -9),
        BackgroundTransparency = 1,
        Image = GetIcon(iconName or "bell"),
        Parent = notifFrame
    })
    RegisterTheme(iconImg, "ImageColor3", "Accent")

    local titleLabel = Create("TextLabel", {
        Size = UDim2.new(1, -42, 0, 16),
        Position = UDim2.new(0, 35, 0, 7),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = tostring(title or "Notification"),
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = notifFrame
    })
    RegisterTheme(titleLabel, "TextColor3", "Text")

    local descLabel = Create("TextLabel", {
        Size = UDim2.new(1, -42, 0, 20),
        Position = UDim2.new(0, 35, 0, 23),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        Text = tostring(message or ""),
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        Parent = notifFrame
    })
    RegisterTheme(descLabel, "TextColor3", "SubText")

    local progressBar = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 2),
        Position = UDim2.new(0, 0, 1, -2),
        BorderSizePixel = 0,
        Parent = notifFrame
    })
    RegisterTheme(progressBar, "BackgroundColor3", "Accent")

    notifFrame.Position = UDim2.new(1, 260, 0, 0)
    Tween(notifFrame, 0.3, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    Tween(progressBar, duration, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)

    task.delay(duration, function()
        if notifFrame and notifFrame.Parent then
            local out = Tween(notifFrame, 0.25, { Position = UDim2.new(1, 260, 0, 0), BackgroundTransparency = 1 })
            Tween(stroke, 0.25, { Transparency = 1 })
            Tween(titleLabel, 0.25, { TextTransparency = 1 })
            Tween(descLabel, 0.25, { TextTransparency = 1 })
            Tween(iconImg, 0.25, { ImageTransparency = 1 })
            out.Completed:Wait()
            if notifFrame then
                notifFrame:Destroy()
            end
        end
    end)
end

function CustomUI:CreateWindow(titleText, iconName)
    local isMinimized = false
    local isClosing = false
    local windowWidth = 285
    local collapsedHeight = 36
    local expandedHeight = 330
    local targetPos = UDim2.new(0, 16, 0.5, -165)
    local hiddenPos = UDim2.new(0, -320, 0.5, -165)
    local searchableItems = {}

    local MainFrame = Create("CanvasGroup", {
        Name = "MainWindow",
        Size = UDim2.new(0, windowWidth, 0, expandedHeight),
        Position = hiddenPos,
        GroupTransparency = 1,
        BorderSizePixel = 0,
        Parent = ScreenGui
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 10) })
    })
    RegisterTheme(MainFrame, "BackgroundColor3", "Background")

    local MainScale = Create("UIScale", {
        Scale = 0.92,
        Parent = MainFrame
    })

    local MainStroke = Create("UIStroke", {
        Thickness = 1.5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = MainFrame
    })
    RegisterTheme(MainStroke, "Color", "Accent")

    Tween(MainFrame, 0.35, { Position = targetPos, GroupTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    Tween(MainScale, 0.35, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    CustomUI:Notify(titleText or "EgiXploit", "UI loaded successfully", 2.8, iconName or "shield")

    local TopBar = Create("Frame", {
        Name = "TopBar",
        Size = UDim2.new(1, 0, 0, collapsedHeight),
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = MainFrame
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 10) })
    })
    RegisterTheme(TopBar, "BackgroundColor3", "Header")

    local TopBarCover = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 10),
        Position = UDim2.new(0, 0, 1, -10),
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = TopBar
    })
    RegisterTheme(TopBarCover, "BackgroundColor3", "Header")

    local TopDivider = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = TopBar
    })
    RegisterTheme(TopDivider, "BackgroundColor3", "Border")

    local WindowIcon = Create("ImageLabel", {
        Size = UDim2.new(0, 16, 0, 16),
        Position = UDim2.new(0, 10, 0.5, -8),
        BackgroundTransparency = 1,
        ZIndex = 3,
        Image = GetIcon(iconName or "shield"),
        Parent = TopBar
    })
    RegisterTheme(WindowIcon, "ImageColor3", "Accent")

    local TitleLabel = Create("TextLabel", {
        Size = UDim2.new(1, -96, 1, 0),
        Position = UDim2.new(0, 32, 0, 0),
        BackgroundTransparency = 1,
        ZIndex = 3,
        Font = Enum.Font.GothamBold,
        Text = tostring(titleText or "EgiXploit"),
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = TopBar
    })
    RegisterTheme(TitleLabel, "TextColor3", "Text")

    local MinButton = Create("TextButton", {
        Size = UDim2.new(0, 22, 0, 22),
        Position = UDim2.new(1, -54, 0.5, -11),
        ZIndex = 3,
        Font = Enum.Font.GothamBold,
        Text = "-",
        TextSize = 14,
        AutoButtonColor = false,
        Parent = TopBar
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 6) })
    })
    RegisterTheme(MinButton, "BackgroundColor3", "Element")
    RegisterTheme(MinButton, "TextColor3", "Text")

    local CloseButton = Create("TextButton", {
        Size = UDim2.new(0, 22, 0, 22),
        Position = UDim2.new(1, -28, 0.5, -11),
        ZIndex = 3,
        Font = Enum.Font.GothamBold,
        Text = "x",
        TextSize = 12,
        AutoButtonColor = false,
        Parent = TopBar
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 6) })
    })
    RegisterTheme(CloseButton, "BackgroundColor3", "Element")
    RegisterTheme(CloseButton, "TextColor3", "Text")

    local ContentScroll = Create("ScrollingFrame", {
        Name = "ContentScroll",
        Size = UDim2.new(1, -10, 1, -(collapsedHeight + 40)),
        Position = UDim2.new(0, 5, 0, collapsedHeight + 4),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ClipsDescendants = true,
        Visible = true,
        Parent = MainFrame
    })
    RegisterTheme(ContentScroll, "ScrollBarImageColor3", "Accent")

    local FooterBar = Create("Frame", {
        Name = "FooterBar",
        Size = UDim2.new(1, 0, 0, 34),
        Position = UDim2.new(0, 0, 1, -34),
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = MainFrame
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 10) })
    })
    RegisterTheme(FooterBar, "BackgroundColor3", "Header")

    local FooterCover = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 10),
        Position = UDim2.new(0, 0, 0, 0),
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = FooterBar
    })
    RegisterTheme(FooterCover, "BackgroundColor3", "Header")

    local FooterDivider = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 0, 0),
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = FooterBar
    })
    RegisterTheme(FooterDivider, "BackgroundColor3", "Border")

    local SearchBoxWrap = Create("Frame", {
        Size = UDim2.new(1, -16, 0, 22),
        Position = UDim2.new(0, 8, 0.5, -11),
        ZIndex = 3,
        Parent = FooterBar
    }, {
        Create("UICorner", { CornerRadius = UDim.new(0, 6) })
    })
    RegisterTheme(SearchBoxWrap, "BackgroundColor3", "Element")

    local SearchStroke = Create("UIStroke", {
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = SearchBoxWrap
    })
    RegisterTheme(SearchStroke, "Color", "Border")

    local SearchIcon = Create("ImageLabel", {
        Size = UDim2.new(0, 12, 0, 12),
        Position = UDim2.new(0, 7, 0.5, -6),
        BackgroundTransparency = 1,
        ZIndex = 4,
        Image = GetIcon("search"),
        Parent = SearchBoxWrap
    })
    RegisterTheme(SearchIcon, "ImageColor3", "SubText")

    local SearchInput = Create("TextBox", {
        Size = UDim2.new(1, -26, 1, 0),
        Position = UDim2.new(0, 23, 0, 0),
        BackgroundTransparency = 1,
        ZIndex = 4,
        Font = Enum.Font.Gotham,
        PlaceholderText = "Find a control...",
        Text = "",
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        Parent = SearchBoxWrap
    })
    RegisterTheme(SearchInput, "PlaceholderColor3", "SubText")
    RegisterTheme(SearchInput, "TextColor3", "Text")

    SearchInput:GetPropertyChangedSignal("Text"):Connect(function()
        local q = string.lower(SearchInput.Text)
        for _, item in ipairs(searchableItems) do
            if item.Frame and item.Frame.Parent then
                item.Frame.Visible = (q == "" or string.find(string.lower(item.Name), q, 1, true) ~= nil)
            end
        end
    end)

    MinButton.MouseButton1Click:Connect(function()
        isMinimized = not isMinimized
        if isMinimized then
            MinButton.Text = "+"
            TopBarCover.Visible = false
            TopDivider.Visible = false
            ContentScroll.Visible = false
            FooterBar.Visible = false
            Tween(MainFrame, 0.2, { Size = UDim2.new(0, windowWidth, 0, collapsedHeight) })
        else
            MinButton.Text = "-"
            TopBarCover.Visible = true
            TopDivider.Visible = true
            local openTween = Tween(MainFrame, 0.2, { Size = UDim2.new(0, windowWidth, 0, expandedHeight) })
            openTween.Completed:Connect(function()
                if not isMinimized then
                    ContentScroll.Visible = true
                    FooterBar.Visible = true
                end
            end)
        end
    end)

    CloseButton.MouseButton1Click:Connect(function()
        if isClosing then return end
        isClosing = true
        Tween(MainScale, 0.22, { Scale = 0.9 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local exitTween = Tween(MainFrame, 0.22, {
            Position = UDim2.new(MainFrame.Position.X.Scale, MainFrame.Position.X.Offset - 40, MainFrame.Position.Y.Scale, MainFrame.Position.Y.Offset),
            GroupTransparency = 1
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        exitTween.Completed:Wait()
        ScreenGui:Destroy()
    end)

    MakeDraggable(TopBar, MainFrame)

    local ContentLayout = Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 6),
        Parent = ContentScroll
    })

    ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        ContentScroll.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 8)
    end)

    local function AttachControls(parentContainer, widthOffset)
        local ContainerObj = {}
        local itemWidth = UDim2.new(1, widthOffset or 0, 0, 30)

        function ContainerObj:Section(sectionText)
            local secLabel = Create("TextLabel", {
                Size = UDim2.new(1, widthOffset or 0, 0, 16),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = " " .. string.upper(tostring(sectionText or "SECTION")),
                TextSize = 9,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = parentContainer
            })
            RegisterTheme(secLabel, "TextColor3", "Accent")
        end

        function ContainerObj:Label(labelText, labelIcon)
            local LabelObj = {}

            local LabelFrame = Create("Frame", {
                Size = UDim2.new(1, widthOffset or 0, 0, 28),
                ClipsDescendants = true,
                Parent = parentContainer
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 6) })
            })
            RegisterTheme(LabelFrame, "BackgroundColor3", "Element")

            local LStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = LabelFrame
            })
            RegisterTheme(LStroke, "Color", "Border")

            local LIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 14, 0, 14),
                Position = UDim2.new(0, 8, 0.5, -7),
                BackgroundTransparency = 1,
                Image = GetIcon(labelIcon or "info"),
                Parent = LabelFrame
            })
            RegisterTheme(LIcon, "ImageColor3", "Accent")

            local LText = Create("TextLabel", {
                Size = UDim2.new(1, -34, 1, 0),
                Position = UDim2.new(0, 28, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamMedium,
                Text = tostring(labelText or ""),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = LabelFrame
            })
            RegisterTheme(LText, "TextColor3", "Text")

            table.insert(searchableItems, { Name = tostring(labelText or ""), Frame = LabelFrame })

            function LabelObj:Set(newText)
                LText.Text = tostring(newText or "")
            end

            function LabelObj:SetIcon(newIcon)
                LIcon.Image = GetIcon(newIcon)
            end

            function LabelObj:GetText()
                return LText.Text
            end

            return LabelObj
        end

        function ContainerObj:Timer(timerLabel, initialSeconds, onFinish, autoStart, timerIcon)
            local TimerObj = {}
            local defaultDuration = math.max(0, tonumber(initialSeconds) or 0)
            local remaining = defaultDuration
            local running = (autoStart ~= false) and (remaining > 0)
            local firedFinish = false

            local TimerFrame = Create("Frame", {
                Size = UDim2.new(1, widthOffset or 0, 0, 30),
                ClipsDescendants = true,
                Parent = parentContainer
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 6) })
            })
            RegisterTheme(TimerFrame, "BackgroundColor3", "Element")

            local TStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = TimerFrame
            })
            RegisterTheme(TStroke, "Color", "Border")

            local TIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 14, 0, 14),
                Position = UDim2.new(0, 8, 0.5, -7),
                BackgroundTransparency = 1,
                Image = GetIcon(timerIcon or "clock"),
                Parent = TimerFrame
            })
            RegisterTheme(TIcon, "ImageColor3", "Accent")

            local TTitle = Create("TextLabel", {
                Size = UDim2.new(1, -96, 1, 0),
                Position = UDim2.new(0, 28, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamSemibold,
                Text = tostring(timerLabel or "Timer"),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = TimerFrame
            })
            RegisterTheme(TTitle, "TextColor3", "Text")

            local TimeBadge = Create("Frame", {
                Size = UDim2.new(0, 56, 0, 20),
                Position = UDim2.new(1, -62, 0.5, -10),
                Parent = TimerFrame
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 5) })
            })
            RegisterTheme(TimeBadge, "BackgroundColor3", "Header")

            local BadgeStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = TimeBadge
            })
            RegisterTheme(BadgeStroke, "Color", "Border")

            local TimeText = Create("TextLabel", {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = FormatSeconds(remaining),
                TextSize = 11,
                Parent = TimeBadge
            })
            RegisterTheme(TimeText, "TextColor3", "Accent")

            local function UpdateDisplay()
                TimeText.Text = FormatSeconds(remaining)
            end

            task.spawn(function()
                while TimerFrame and TimerFrame.Parent do
                    task.wait(1)
                    if not (TimerFrame and TimerFrame.Parent) then break end
                    if running and remaining > 0 then
                        remaining -= 1
                        UpdateDisplay()
                        if remaining <= 0 then
                            running = false
                            if not firedFinish then
                                firedFinish = true
                                CustomUI:Notify(tostring(timerLabel or "Timer"), "Time is up!", 2.5, timerIcon or "clock")
                                if onFinish then
                                    task.spawn(onFinish)
                                end
                            end
                        end
                    end
                end
            end)

            table.insert(searchableItems, { Name = tostring(timerLabel or "Timer"), Frame = TimerFrame })

            function TimerObj:Start(newSeconds)
                if newSeconds ~= nil then
                    remaining = math.max(0, math.floor(tonumber(newSeconds) or 0))
                    UpdateDisplay()
                end
                if remaining > 0 then
                    firedFinish = false
                    running = true
                end
            end

            function TimerObj:Pause()
                running = false
            end

            function TimerObj:Reset(newSeconds)
                running = false
                firedFinish = false
                remaining = math.max(0, math.floor(tonumber(newSeconds or defaultDuration) or 0))
                UpdateDisplay()
            end

            function TimerObj:SetTime(seconds)
                remaining = math.max(0, math.floor(tonumber(seconds) or 0))
                firedFinish = (remaining <= 0)
                UpdateDisplay()
            end

            function TimerObj:SetLabel(newLabel)
                TTitle.Text = tostring(newLabel or "")
            end

            function TimerObj:GetRemaining()
                return remaining
            end

            function TimerObj:IsRunning()
                return running
            end

            return TimerObj
        end

        function ContainerObj:Button(btnText, callback, btnIcon)
            local Btn = Create("TextButton", {
                Size = itemWidth,
                Text = "",
                AutoButtonColor = false,
                ClipsDescendants = true,
                Parent = parentContainer
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 6) })
            })
            RegisterTheme(Btn, "BackgroundColor3", "Element")

            local BStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = Btn
            })
            RegisterTheme(BStroke, "Color", "Border")

            local BIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 14, 0, 14),
                Position = UDim2.new(0, 8, 0.5, -7),
                BackgroundTransparency = 1,
                Image = GetIcon(btnIcon or "play"),
                Parent = Btn
            })
            RegisterTheme(BIcon, "ImageColor3", "Accent")

            local BText = Create("TextLabel", {
                Size = UDim2.new(1, -36, 1, 0),
                Position = UDim2.new(0, 28, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamSemibold,
                Text = tostring(btnText or "Button"),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = Btn
            })
            RegisterTheme(BText, "TextColor3", "Text")

            Btn.MouseEnter:Connect(function()
                Tween(Btn, 0.15, { BackgroundColor3 = CurrentTheme.ElementHover })
            end)

            Btn.MouseLeave:Connect(function()
                Tween(Btn, 0.15, { BackgroundColor3 = CurrentTheme.Element })
            end)

            Btn.MouseButton1Click:Connect(function()
                Tween(BStroke, 0.1, { Color = CurrentTheme.Accent })
                task.delay(0.15, function()
                    if BStroke and BStroke.Parent then
                        Tween(BStroke, 0.15, { Color = CurrentTheme.Border })
                    end
                end)
                CustomUI:Notify(tostring(btnText or "Button"), "Action executed", 2, btnIcon or "play")
                if callback then
                    task.spawn(callback)
                end
            end)

            table.insert(searchableItems, { Name = tostring(btnText or "Button"), Frame = Btn })
        end

        function ContainerObj:Toggle(togText, defaultState, callback, togIcon)
            local ToggleObj = {}
            local state = defaultState or false

            local TogFrame = Create("TextButton", {
                Size = itemWidth,
                Text = "",
                AutoButtonColor = false,
                ClipsDescendants = true,
                Parent = parentContainer
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 6) })
            })
            RegisterTheme(TogFrame, "BackgroundColor3", "Element")

            local TStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = TogFrame
            })
            RegisterTheme(TStroke, "Color", "Border")

            local TIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 14, 0, 14),
                Position = UDim2.new(0, 8, 0.5, -7),
                BackgroundTransparency = 1,
                Image = GetIcon(togIcon or "zap"),
                Parent = TogFrame
            })
            RegisterTheme(TIcon, "ImageColor3", "Accent")

            local TText = Create("TextLabel", {
                Size = UDim2.new(1, -72, 1, 0),
                Position = UDim2.new(0, 28, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamSemibold,
                Text = tostring(togText or "Toggle"),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = TogFrame
            })
            RegisterTheme(TText, "TextColor3", "Text")

            local SwitchBg = Create("Frame", {
                Size = UDim2.new(0, 32, 0, 16),
                Position = UDim2.new(1, -40, 0.5, -8),
                BackgroundColor3 = state and CurrentTheme.Accent or CurrentTheme.Header,
                Parent = TogFrame
            }, {
                Create("UICorner", { CornerRadius = UDim.new(1, 0) })
            })

            local SwitchKnob = Create("Frame", {
                Size = UDim2.new(0, 12, 0, 12),
                Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                Parent = SwitchBg
            }, {
                Create("UICorner", { CornerRadius = UDim.new(1, 0) })
            })

            local function UpdateVisual()
                if state then
                    Tween(SwitchBg, 0.2, { BackgroundColor3 = CurrentTheme.Accent })
                    Tween(SwitchKnob, 0.2, { Position = UDim2.new(1, -14, 0.5, -6) })
                else
                    Tween(SwitchBg, 0.2, { BackgroundColor3 = CurrentTheme.Header })
                    Tween(SwitchKnob, 0.2, { Position = UDim2.new(0, 2, 0.5, -6) })
                end
            end

            function ToggleObj:Set(newState)
                state = newState
                UpdateVisual()
                CustomUI:Notify(tostring(togText or "Toggle"), state and "Enabled" or "Disabled", 2, togIcon or "zap")
                if callback then
                    task.spawn(callback, state)
                end
            end

            function ToggleObj:Get()
                return state
            end

            TogFrame.MouseButton1Click:Connect(function()
                state = not state
                UpdateVisual()
                CustomUI:Notify(tostring(togText or "Toggle"), state and "Enabled" or "Disabled", 2, togIcon or "zap")
                if callback then
                    task.spawn(callback, state)
                end
            end)

            if state and callback then
                task.spawn(callback, state)
            end

            table.insert(searchableItems, { Name = tostring(togText or "Toggle"), Frame = TogFrame })

            return ToggleObj
        end

        function ContainerObj:Slider(sliderText, minVal, maxVal, defaultVal, callback, sliderIcon)
            local SliderObj = {}
            minVal = minVal or 0
            maxVal = maxVal or 100
            local currentVal = math.clamp(defaultVal or minVal, minVal, maxVal)
            local draggingSlider = false

            local SliderFrame = Create("Frame", {
                Size = UDim2.new(1, widthOffset or 0, 0, 42),
                ClipsDescendants = true,
                Parent = parentContainer
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 6) })
            })
            RegisterTheme(SliderFrame, "BackgroundColor3", "Element")

            local SStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = SliderFrame
            })
            RegisterTheme(SStroke, "Color", "Border")

            local SIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 13, 0, 13),
                Position = UDim2.new(0, 8, 0, 6),
                BackgroundTransparency = 1,
                Image = GetIcon(sliderIcon or "sliders"),
                Parent = SliderFrame
            })
            RegisterTheme(SIcon, "ImageColor3", "Accent")

            local SText = Create("TextLabel", {
                Size = UDim2.new(1, -74, 0, 18),
                Position = UDim2.new(0, 26, 0, 3),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamSemibold,
                Text = tostring(sliderText or "Slider"),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = SliderFrame
            })
            RegisterTheme(SText, "TextColor3", "Text")

            local SValBox = Create("TextBox", {
                Size = UDim2.new(0, 40, 0, 17),
                Position = UDim2.new(1, -46, 0, 4),
                Font = Enum.Font.GothamBold,
                Text = tostring(currentVal),
                TextSize = 10,
                ClearTextOnFocus = false,
                Parent = SliderFrame
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 4) })
            })
            RegisterTheme(SValBox, "BackgroundColor3", "Header")
            RegisterTheme(SValBox, "TextColor3", "Accent")

            local SValStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = SValBox
            })
            RegisterTheme(SValStroke, "Color", "Border")

            local Track = Create("TextButton", {
                Size = UDim2.new(1, -16, 0, 6),
                Position = UDim2.new(0, 8, 0, 29),
                Text = "",
                AutoButtonColor = false,
                Parent = SliderFrame
            }, {
                Create("UICorner", { CornerRadius = UDim.new(1, 0) })
            })
            RegisterTheme(Track, "BackgroundColor3", "Header")

            local initialRatio = (currentVal - minVal) / math.max(1, (maxVal - minVal))
            local Fill = Create("Frame", {
                Size = UDim2.new(initialRatio, 0, 1, 0),
                Parent = Track
            }, {
                Create("UICorner", { CornerRadius = UDim.new(1, 0) })
            })
            RegisterTheme(Fill, "BackgroundColor3", "Accent")

            local function ApplyValue(val, notifyUser)
                currentVal = math.clamp(math.floor(val + 0.5), minVal, maxVal)
                local ratio = (currentVal - minVal) / math.max(1, (maxVal - minVal))
                SValBox.Text = tostring(currentVal)
                Fill.Size = UDim2.new(ratio, 0, 1, 0)
                if notifyUser then
                    CustomUI:Notify(tostring(sliderText or "Slider"), "Value set to " .. tostring(currentVal), 2, sliderIcon or "sliders")
                end
                if callback then
                    task.spawn(callback, currentVal)
                end
            end

            SValBox.FocusLost:Connect(function()
                local typed = tonumber(SValBox.Text)
                if typed then
                    ApplyValue(typed, true)
                else
                    SValBox.Text = tostring(currentVal)
                end
            end)

            local function SetSliderFromInput(input)
                local ratio = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
                ApplyValue(minVal + (maxVal - minVal) * ratio, false)
            end

            Track.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    draggingSlider = true
                    SetSliderFromInput(input)
                end
            end)

            UserInputService.InputChanged:Connect(function(input)
                if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    SetSliderFromInput(input)
                end
            end)

            UserInputService.InputEnded:Connect(function(input)
                if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    draggingSlider = false
                    CustomUI:Notify(tostring(sliderText or "Slider"), "Value set to " .. tostring(currentVal), 2, sliderIcon or "sliders")
                end
            end)

            function SliderObj:Set(val)
                ApplyValue(val, true)
            end

            function SliderObj:Get()
                return currentVal
            end

            table.insert(searchableItems, { Name = tostring(sliderText or "Slider"), Frame = SliderFrame })

            return SliderObj
        end

        function ContainerObj:Dropdown(dropText, optionsList, callback, dropIcon)
            local DropObj = {}
            local isDropped = false
            optionsList = optionsList or {}

            local DropFrame = Create("Frame", {
                Size = itemWidth,
                ClipsDescendants = true,
                Parent = parentContainer
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 6) })
            })
            RegisterTheme(DropFrame, "BackgroundColor3", "Element")

            local DStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = DropFrame
            })
            RegisterTheme(DStroke, "Color", "Border")

            local DropBtn = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, 30),
                BackgroundTransparency = 1,
                Text = "",
                Parent = DropFrame
            })

            local DIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 14, 0, 14),
                Position = UDim2.new(0, 8, 0.5, -7),
                BackgroundTransparency = 1,
                Image = GetIcon(dropIcon or "palette"),
                Parent = DropBtn
            })
            RegisterTheme(DIcon, "ImageColor3", "Accent")

            local DText = Create("TextLabel", {
                Size = UDim2.new(1, -54, 1, 0),
                Position = UDim2.new(0, 28, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamSemibold,
                Text = tostring(dropText or "Select Option"),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = DropBtn
            })
            RegisterTheme(DText, "TextColor3", "Text")

            local DArrow = Create("ImageLabel", {
                Size = UDim2.new(0, 13, 0, 13),
                Position = UDim2.new(1, -22, 0.5, -6.5),
                BackgroundTransparency = 1,
                Image = GetIcon("chevron-down"),
                Parent = DropBtn
            })
            RegisterTheme(DArrow, "ImageColor3", "SubText")

            local OptionsHolder = Create("Frame", {
                Size = UDim2.new(1, -8, 0, 0),
                Position = UDim2.new(0, 4, 0, 32),
                BackgroundTransparency = 1,
                Visible = false,
                Parent = DropFrame
            })

            local OptionsLayout = Create("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4),
                Parent = OptionsHolder
            })

            local function BuildOptions(list)
                for _, child in ipairs(OptionsHolder:GetChildren()) do
                    if child:IsA("TextButton") then
                        child:Destroy()
                    end
                end

                for _, opt in ipairs(list) do
                    local OptBtn = Create("TextButton", {
                        Size = UDim2.new(1, 0, 0, 24),
                        Font = Enum.Font.Gotham,
                        Text = tostring(opt),
                        TextSize = 11,
                        AutoButtonColor = false,
                        Parent = OptionsHolder
                    }, {
                        Create("UICorner", { CornerRadius = UDim.new(0, 5) })
                    })
                    RegisterTheme(OptBtn, "BackgroundColor3", "Header")
                    RegisterTheme(OptBtn, "TextColor3", "Text")

                    OptBtn.MouseButton1Click:Connect(function()
                        DText.Text = tostring(dropText) .. ": " .. tostring(opt)
                        isDropped = false
                        OptionsHolder.Visible = false
                        Tween(DArrow, 0.2, { Rotation = 0 })
                        Tween(DropFrame, 0.2, { Size = itemWidth })
                        CustomUI:Notify(tostring(dropText or "Dropdown"), "Selected: " .. tostring(opt), 2, dropIcon or "palette")
                        if callback then
                            task.spawn(callback, opt)
                        end
                    end)
                end
            end

            BuildOptions(optionsList)

            DropBtn.MouseButton1Click:Connect(function()
                isDropped = not isDropped
                local totalHeight = OptionsLayout.AbsoluteContentSize.Y
                if isDropped then
                    OptionsHolder.Visible = true
                    Tween(DArrow, 0.2, { Rotation = 180 })
                    Tween(DropFrame, 0.2, { Size = UDim2.new(1, widthOffset or 0, 0, 38 + totalHeight) })
                else
                    Tween(DArrow, 0.2, { Rotation = 0 })
                    local closeDrop = Tween(DropFrame, 0.2, { Size = itemWidth })
                    closeDrop.Completed:Connect(function()
                        if not isDropped then
                            OptionsHolder.Visible = false
                        end
                    end)
                end
            end)

            function DropObj:Refresh(newList)
                optionsList = newList or {}
                BuildOptions(optionsList)
                if isDropped then
                    local totalHeight = OptionsLayout.AbsoluteContentSize.Y
                    DropFrame.Size = UDim2.new(1, widthOffset or 0, 0, 38 + totalHeight)
                end
            end

            table.insert(searchableItems, { Name = tostring(dropText or "Dropdown"), Frame = DropFrame })

            return DropObj
        end

        function ContainerObj:TextBox(boxText, defaultText, placeholderText, callback, boxIcon)
            local BoxObj = {}

            local BoxFrame = Create("Frame", {
                Size = itemWidth,
                ClipsDescendants = true,
                Parent = parentContainer
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 6) })
            })
            RegisterTheme(BoxFrame, "BackgroundColor3", "Element")

            local BStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = BoxFrame
            })
            RegisterTheme(BStroke, "Color", "Border")

            local BIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 14, 0, 14),
                Position = UDim2.new(0, 8, 0.5, -7),
                BackgroundTransparency = 1,
                Image = GetIcon(boxIcon or "user"),
                Parent = BoxFrame
            })
            RegisterTheme(BIcon, "ImageColor3", "Accent")

            local BLabel = Create("TextLabel", {
                Size = UDim2.new(1, -124, 1, 0),
                Position = UDim2.new(0, 28, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamSemibold,
                Text = tostring(boxText or "Input"),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = BoxFrame
            })
            RegisterTheme(BLabel, "TextColor3", "Text")

            local Input = Create("TextBox", {
                Size = UDim2.new(0, 88, 0, 20),
                Position = UDim2.new(1, -94, 0.5, -10),
                Font = Enum.Font.Gotham,
                Text = tostring(defaultText or ""),
                PlaceholderText = tostring(placeholderText or "Type..."),
                TextSize = 10,
                ClearTextOnFocus = false,
                Parent = BoxFrame
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 5) })
            })
            RegisterTheme(Input, "BackgroundColor3", "Header")
            RegisterTheme(Input, "PlaceholderColor3", "SubText")
            RegisterTheme(Input, "TextColor3", "Text")

            local IStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = Input
            })
            RegisterTheme(IStroke, "Color", "Border")

            Input.FocusLost:Connect(function()
                CustomUI:Notify(tostring(boxText or "Input"), "Updated: " .. Input.Text, 2, boxIcon or "user")
                if callback then
                    task.spawn(callback, Input.Text)
                end
            end)

            function BoxObj:Set(txt)
                Input.Text = tostring(txt or "")
            end

            function BoxObj:Get()
                return Input.Text
            end

            table.insert(searchableItems, { Name = tostring(boxText or "Input"), Frame = BoxFrame })

            return BoxObj
        end

        function ContainerObj:Keybind(bindText, defaultKey, callback, bindIcon)
            local currentKey = defaultKey or Enum.KeyCode.F
            local listening = false

            local BindFrame = Create("Frame", {
                Size = itemWidth,
                ClipsDescendants = true,
                Parent = parentContainer
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 6) })
            })
            RegisterTheme(BindFrame, "BackgroundColor3", "Element")

            local KStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = BindFrame
            })
            RegisterTheme(KStroke, "Color", "Border")

            local KIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 14, 0, 14),
                Position = UDim2.new(0, 8, 0.5, -7),
                BackgroundTransparency = 1,
                Image = GetIcon(bindIcon or "keyboard"),
                Parent = BindFrame
            })
            RegisterTheme(KIcon, "ImageColor3", "Accent")

            local KLabel = Create("TextLabel", {
                Size = UDim2.new(1, -86, 1, 0),
                Position = UDim2.new(0, 28, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamSemibold,
                Text = tostring(bindText or "Keybind"),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = BindFrame
            })
            RegisterTheme(KLabel, "TextColor3", "Text")

            local KeyBtn = Create("TextButton", {
                Size = UDim2.new(0, 50, 0, 20),
                Position = UDim2.new(1, -56, 0.5, -10),
                Font = Enum.Font.GothamBold,
                Text = currentKey.Name,
                TextSize = 10,
                AutoButtonColor = false,
                Parent = BindFrame
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 5) })
            })
            RegisterTheme(KeyBtn, "BackgroundColor3", "Header")
            RegisterTheme(KeyBtn, "TextColor3", "Accent")

            local KeyStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = KeyBtn
            })
            RegisterTheme(KeyStroke, "Color", "Border")

            KeyBtn.MouseButton1Click:Connect(function()
                listening = true
                KeyBtn.Text = "..."
            end)

            UserInputService.InputBegan:Connect(function(input, gp)
                if listening and input.UserInputType == Enum.UserInputType.Keyboard then
                    listening = false
                    currentKey = input.KeyCode
                    KeyBtn.Text = currentKey.Name
                    CustomUI:Notify(tostring(bindText or "Keybind"), "Set to " .. currentKey.Name, 2, bindIcon or "keyboard")
                elseif not gp and input.KeyCode == currentKey then
                    if callback then
                        task.spawn(callback, currentKey)
                    end
                end
            end)

            table.insert(searchableItems, { Name = tostring(bindText or "Keybind"), Frame = BindFrame })
        end

        function ContainerObj:CreateFolder(folderName, folderIcon)
            local isOpen = true

            local FolderFrame = Create("Frame", {
                Size = UDim2.new(1, widthOffset or 0, 0, 32),
                ClipsDescendants = true,
                Parent = parentContainer
            }, {
                Create("UICorner", { CornerRadius = UDim.new(0, 8) })
            })
            RegisterTheme(FolderFrame, "BackgroundColor3", "Header")

            local FolderStroke = Create("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = FolderFrame
            })
            RegisterTheme(FolderStroke, "Color", "Border")

            local FolderHeader = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, 32),
                BackgroundTransparency = 1,
                Text = "",
                Parent = FolderFrame
            })

            local FIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 15, 0, 15),
                Position = UDim2.new(0, 9, 0.5, -7.5),
                BackgroundTransparency = 1,
                Image = GetIcon(folderIcon or "folder"),
                Parent = FolderHeader
            })
            RegisterTheme(FIcon, "ImageColor3", "Accent")

            local FTitle = Create("TextLabel", {
                Size = UDim2.new(1, -54, 1, 0),
                Position = UDim2.new(0, 30, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = tostring(folderName or "Folder"),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = FolderHeader
            })
            RegisterTheme(FTitle, "TextColor3", "Text")

            local ArrowIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 13, 0, 13),
                Position = UDim2.new(1, -22, 0.5, -6.5),
                BackgroundTransparency = 1,
                Image = GetIcon("chevron-down"),
                Rotation = 180,
                Parent = FolderHeader
            })
            RegisterTheme(ArrowIcon, "ImageColor3", "SubText")

            local ItemsContainer = Create("Frame", {
                Size = UDim2.new(1, -10, 0, 0),
                Position = UDim2.new(0, 5, 0, 34),
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Parent = FolderFrame
            })

            local ItemsLayout = Create("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 5),
                Parent = ItemsContainer
            })

            local function UpdateFolderSize()
                local contentHeight = ItemsLayout.AbsoluteContentSize.Y
                ItemsContainer.Size = UDim2.new(1, -10, 0, contentHeight)
                if isOpen then
                    FolderFrame.Size = UDim2.new(1, widthOffset or 0, 0, 40 + contentHeight)
                else
                    FolderFrame.Size = UDim2.new(1, widthOffset or 0, 0, 32)
                end
            end

            ItemsLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateFolderSize)

            FolderHeader.MouseButton1Click:Connect(function()
                isOpen = not isOpen
                local contentHeight = ItemsLayout.AbsoluteContentSize.Y
                if isOpen then
                    ItemsContainer.Visible = true
                    Tween(ArrowIcon, 0.2, { Rotation = 180 })
                    Tween(FolderFrame, 0.2, { Size = UDim2.new(1, widthOffset or 0, 0, 40 + contentHeight) })
                else
                    Tween(ArrowIcon, 0.2, { Rotation = 0 })
                    local closeFolder = Tween(FolderFrame, 0.2, { Size = UDim2.new(1, widthOffset or 0, 0, 32) })
                    closeFolder.Completed:Connect(function()
                        if not isOpen then
                            ItemsContainer.Visible = false
                        end
                    end)
                end
            end)

            return AttachControls(ItemsContainer, 0)
        end

        return ContainerObj
    end

    return AttachControls(ContentScroll, -4)
end

return CustomUI
