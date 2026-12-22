local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

local CustomUI = {}
CustomUI.__index = CustomUI

local Themes = {
    Emerald = { Background = Color3.fromRGB(14, 18, 16), Header = Color3.fromRGB(18, 24, 21), Element = Color3.fromRGB(22, 30, 26), ElementHover = Color3.fromRGB(28, 38, 33), Accent = Color3.fromRGB(16, 185, 129), AccentDark = Color3.fromRGB(10, 120, 85), Text = Color3.fromRGB(240, 245, 242), SubText = Color3.fromRGB(150, 165, 158), Border = Color3.fromRGB(35, 50, 42) },
    Dark = { Background = Color3.fromRGB(15, 15, 18), Header = Color3.fromRGB(20, 20, 24), Element = Color3.fromRGB(26, 26, 32), ElementHover = Color3.fromRGB(34, 34, 42), Accent = Color3.fromRGB(99, 102, 241), AccentDark = Color3.fromRGB(67, 56, 202), Text = Color3.fromRGB(245, 245, 250), SubText = Color3.fromRGB(160, 160, 175), Border = Color3.fromRGB(40, 40, 50) },
    Crimson = { Background = Color3.fromRGB(18, 13, 14), Header = Color3.fromRGB(25, 17, 19), Element = Color3.fromRGB(32, 22, 24), ElementHover = Color3.fromRGB(42, 28, 31), Accent = Color3.fromRGB(239, 68, 68), AccentDark = Color3.fromRGB(185, 28, 28), Text = Color3.fromRGB(250, 240, 242), SubText = Color3.fromRGB(175, 150, 155), Border = Color3.fromRGB(55, 35, 38) },
    Ocean = { Background = Color3.fromRGB(12, 17, 23), Header = Color3.fromRGB(16, 23, 31), Element = Color3.fromRGB(21, 30, 41), ElementHover = Color3.fromRGB(28, 40, 54), Accent = Color3.fromRGB(14, 165, 233), AccentDark = Color3.fromRGB(3, 105, 161), Text = Color3.fromRGB(240, 247, 252), SubText = Color3.fromRGB(148, 168, 184), Border = Color3.fromRGB(33, 48, 64) },
    Amethyst = { Background = Color3.fromRGB(17, 14, 22), Header = Color3.fromRGB(23, 19, 30), Element = Color3.fromRGB(30, 24, 39), ElementHover = Color3.fromRGB(39, 31, 51), Accent = Color3.fromRGB(168, 85, 247), AccentDark = Color3.fromRGB(126, 34, 206), Text = Color3.fromRGB(247, 242, 252), SubText = Color3.fromRGB(168, 154, 184), Border = Color3.fromRGB(49, 39, 64) },
    Sunset = { Background = Color3.fromRGB(20, 15, 13), Header = Color3.fromRGB(28, 20, 17), Element = Color3.fromRGB(36, 26, 22), ElementHover = Color3.fromRGB(46, 33, 28), Accent = Color3.fromRGB(249, 115, 22), AccentDark = Color3.fromRGB(194, 65, 12), Text = Color3.fromRGB(252, 245, 240), SubText = Color3.fromRGB(184, 162, 150), Border = Color3.fromRGB(61, 44, 36) }
}

local CurrentThemeName = "Emerald"
local CurrentTheme = Themes[CurrentThemeName]
local ThemeRegistry = {}
local FallbackThumb = "rbxassetid://10723415903"

local Icons = {
    shield = "rbxassetid://10734951847", zap = "rbxassetid://10747384394", star = "rbxassetid://10734966248",
    award = "rbxassetid://10709769406", compass = "rbxassetid://10709811445", gift = "rbxassetid://10723396402",
    check = "rbxassetid://10709790644", sparkles = "rbxassetid://10734964852", palette = "rbxassetid://10734910430",
    clock = "rbxassetid://10709805144", info = "rbxassetid://10723415903", settings = "rbxassetid://10734950309",
    user = "rbxassetid://10747373176", users = "rbxassetid://10747373426", keyboard = "rbxassetid://10723415766",
    folder = "rbxassetid://10723387563", ["chevron-down"] = "rbxassetid://10709790948", search = "rbxassetid://10734943674",
    play = "rbxassetid://10734923549", bell = "rbxassetid://10709775704", sliders = "rbxassetid://10734963400"
}

local function GetIcon(name)
    if not name then return "" end
    if string.find(tostring(name), "rbxassetid://") then return tostring(name) end
    return Icons[string.lower(tostring(name))] or Icons.sparkles
end

local function FormatSeconds(sec)
    sec = math.max(0, math.floor(tonumber(sec) or 0))
    local h = math.floor(sec / 3600)
    local m = math.floor((sec % 3600) / 60)
    local s = sec % 60
    return h > 0 and string.format("%02d:%02d:%02d", h, m, s) or string.format("%02d:%02d", m, s)
end

local function RegisterTheme(inst, prop, key)
    table.insert(ThemeRegistry, { Instance = inst, Property = prop, Key = key })
    if CurrentTheme[key] then inst[prop] = CurrentTheme[key] end
end

local function Create(className, props, children)
    local inst = Instance.new(className)
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then inst[k] = v end
    end
    for _, c in ipairs(children or {}) do c.Parent = inst end
    if props and props.Parent then inst.Parent = props.Parent end
    return inst
end

local function Tween(inst, duration, props, style, dir)
    local tw = TweenService:Create(inst, TweenInfo.new(duration, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function EnsureScale(frame, initialScale)
    local sc = frame:FindFirstChildOfClass("UIScale")
    if not sc then
        sc = Instance.new("UIScale")
        sc.Scale = initialScale or 1
        sc.Parent = frame
    end
    return sc
end

local function OpenAnimated(frame, targetPos, offsetX, duration)
    duration = duration or 0.24
    local sc = EnsureScale(frame, 0.9)
    frame.Position = UDim2.new(targetPos.X.Scale, targetPos.X.Offset + (offsetX or -24), targetPos.Y.Scale, targetPos.Y.Offset)
    if frame:IsA("CanvasGroup") then
        frame.GroupTransparency = 1
    end
    frame.Visible = true
    Tween(frame, duration, { Position = targetPos }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    Tween(sc, duration, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    if frame:IsA("CanvasGroup") then
        Tween(frame, duration * 0.85, { GroupTransparency = 0 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    end
end

local function CloseAnimated(frame, offsetX, duration, onComplete)
    duration = duration or 0.2
    local sc = EnsureScale(frame, 1)
    local curPos = frame.Position
    local twPos = Tween(frame, duration, {
        Position = UDim2.new(curPos.X.Scale, curPos.X.Offset + (offsetX or -24), curPos.Y.Scale, curPos.Y.Offset)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    Tween(sc, duration, { Scale = 0.9 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    if frame:IsA("CanvasGroup") then
        Tween(frame, duration, { GroupTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    end
    task.spawn(function()
        twPos.Completed:Wait()
        if not frame or not frame.Parent then return end
        if onComplete then
            onComplete(frame, sc, curPos)
        else
            frame.Visible = false
            sc.Scale = 1
            if frame:IsA("CanvasGroup") then
                frame.GroupTransparency = 0
            end
            frame.Position = curPos
        end
    end)
end

local function MakeDraggable(handle, target)
    local dragging, dragInput, dragStart, startPos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = target.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local d = input.Position - dragStart
            target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

local function MakeResizable4Way(target, minSize, maxSize, onResize)
    local minW, minH = minSize.X, minSize.Y
    local maxW, maxH = maxSize.X, maxSize.Y
    local activeEdge, dragStart, startPos, startSize

    local function BindEdge(edgeName, props)
        local handle = Create("TextButton", {
            Name = "Pull_" .. edgeName,
            Text = "",
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            ZIndex = 15,
            Parent = target
        })
        for k, v in pairs(props) do handle[k] = v end

        handle.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                activeEdge = edgeName
                dragStart = input.Position
                startPos = target.Position
                startSize = target.AbsoluteSize
            end
        end)
    end

    BindEdge("Top", { Size = UDim2.new(1, -16, 0, 6), Position = UDim2.new(0, 8, 0, -3) })
    BindEdge("Bottom", { Size = UDim2.new(1, -16, 0, 6), Position = UDim2.new(0, 8, 1, -3) })
    BindEdge("Left", { Size = UDim2.new(0, 6, 1, -16), Position = UDim2.new(0, -3, 0, 8) })
    BindEdge("Right", { Size = UDim2.new(0, 6, 1, -16), Position = UDim2.new(1, -3, 0, 8) })

    UserInputService.InputChanged:Connect(function(input)
        if not activeEdge then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end

        local delta = input.Position - dragStart
        local newW, newH = startSize.X, startSize.Y
        local newX, newY = startPos.X.Offset, startPos.Y.Offset

        if activeEdge == "Right" then
            newW = math.clamp(startSize.X + delta.X, minW, maxW)
        elseif activeEdge == "Left" then
            newW = math.clamp(startSize.X - delta.X, minW, maxW)
            newX = startPos.X.Offset + (startSize.X - newW)
        elseif activeEdge == "Bottom" then
            newH = math.clamp(startSize.Y + delta.Y, minH, maxH)
        elseif activeEdge == "Top" then
            newH = math.clamp(startSize.Y - delta.Y, minH, maxH)
            newY = startPos.Y.Offset + (startSize.Y - newH)
        end

        target.Size = UDim2.new(0, newW, 0, newH)
        target.Position = UDim2.new(startPos.X.Scale, newX, startPos.Y.Scale, newY)
        if onResize then onResize(newW, newH) end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            activeEdge = nil
        end
    end)
end

local function GetPingMs()
    local ok, val = pcall(function()
        return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    return ok and math.floor(tonumber(val) or 0) or 0
end

local GuiParent = (gethui and gethui()) or CoreGui
local old = GuiParent:FindFirstChild("EgiXploit_Library")
if old then old:Destroy() end

local ScreenGui = Create("ScreenGui", { Name = "EgiXploit_Library", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = GuiParent })

local NotifyContainer = Create("Frame", {
    Size = UDim2.new(0, 240, 1, -20),
    Position = UDim2.new(1, -250, 0, 10),
    BackgroundTransparency = 1,
    Parent = ScreenGui
}, {
    Create("UIListLayout", { VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 6) })
})

function CustomUI:AddTheme(name, tbl) Themes[name] = tbl end
function CustomUI:GetThemes()
    local list = {}
    for k in pairs(Themes) do table.insert(list, k) end
    table.sort(list)
    return list
end
function CustomUI:SetTheme(name)
    if not Themes[name] then return end
    CurrentThemeName = name
    CurrentTheme = Themes[name]
    for i = #ThemeRegistry, 1, -1 do
        local r = ThemeRegistry[i]
        if r.Instance and r.Instance.Parent then
            Tween(r.Instance, 0.2, { [r.Property] = CurrentTheme[r.Key] })
        else
            table.remove(ThemeRegistry, i)
        end
    end
end

function CustomUI:Notify(title, msg, dur, iconName)
    dur = dur or 2.5
    local f = Create("CanvasGroup", { Size = UDim2.new(1, 0, 0, 50), GroupTransparency = 1, Parent = NotifyContainer }, { Create("UICorner", { CornerRadius = UDim.new(0, 8) }) })
    RegisterTheme(f, "BackgroundColor3", "Header")
    local s = Create("UIStroke", { Thickness = 1.2, Parent = f }); RegisterTheme(s, "Color", "Accent")
    local ic = Create("ImageLabel", { Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 9, 0.5, -8), BackgroundTransparency = 1, Image = GetIcon(iconName or "bell"), Parent = f }); RegisterTheme(ic, "ImageColor3", "Accent")
    local t = Create("TextLabel", { Size = UDim2.new(1, -38, 0, 18), Position = UDim2.new(0, 32, 0, 5), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring(title), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, Parent = f }); RegisterTheme(t, "TextColor3", "Text")
    local d = Create("TextLabel", { Size = UDim2.new(1, -38, 0, 18), Position = UDim2.new(0, 32, 0, 24), BackgroundTransparency = 1, Font = Enum.Font.Gotham, Text = tostring(msg), TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = f }); RegisterTheme(d, "TextColor3", "SubText")
    local sc = EnsureScale(f, 0.92)
    Tween(f, 0.22, { GroupTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    Tween(sc, 0.22, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    task.delay(dur, function()
        if not f or not f.Parent then return end
        local tw = Tween(f, 0.2, { GroupTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        Tween(sc, 0.2, { Scale = 0.92 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tw.Completed:Wait()
        if f and f.Parent then f:Destroy() end
    end)
end

function CustomUI:CreateWindow(titleText, iconName)
    local isMinimized = false
    local isClosing = false
    local expandedSize = Vector2.new(340, 385)
    local collapsedHeight = 36
    local searchableItems = {}
    local supportedGames = {}
    local favorites = {}
    local tabs = {}
    local activeTabPage, activeTabBtn

    local mainTargetPos = UDim2.new(0, 16, 0.5, -192)
    local MainFrame = Create("CanvasGroup", {
        Name = "MainWindow",
        Size = UDim2.new(0, expandedSize.X, 0, expandedSize.Y),
        Position = mainTargetPos,
        BorderSizePixel = 0,
        Visible = false,
        Parent = ScreenGui
    }, { Create("UICorner", { CornerRadius = UDim.new(0, 10) }) })
    RegisterTheme(MainFrame, "BackgroundColor3", "Background")
    local stroke = Create("UIStroke", { Thickness = 1.5, Parent = MainFrame }); RegisterTheme(stroke, "Color", "Accent")

    local TopBar = Create("Frame", { Size = UDim2.new(1, 0, 0, collapsedHeight), BorderSizePixel = 0, ZIndex = 3, Parent = MainFrame }, { Create("UICorner", { CornerRadius = UDim.new(0, 10) }) })
    RegisterTheme(TopBar, "BackgroundColor3", "Header")
    MakeDraggable(TopBar, MainFrame)

    local icon = Create("ImageLabel", { Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 10, 0.5, -8), BackgroundTransparency = 1, ZIndex = 4, Image = GetIcon(iconName or "shield"), Parent = TopBar }); RegisterTheme(icon, "ImageColor3", "Accent")
    local title = Create("TextLabel", { Size = UDim2.new(1, -135, 1, 0), Position = UDim2.new(0, 32, 0, 0), BackgroundTransparency = 1, ZIndex = 4, Font = Enum.Font.GothamBold, Text = tostring(titleText or "EgiXploit"), TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, Parent = TopBar }); RegisterTheme(title, "TextColor3", "Text")

    local PickerBtn = Create("TextButton", { Size = UDim2.new(0, 56, 0, 22), Position = UDim2.new(1, -116, 0.5, -11), ZIndex = 4, Font = Enum.Font.GothamBold, Text = "Games", TextSize = 10, AutoButtonColor = false, Parent = TopBar }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
    RegisterTheme(PickerBtn, "BackgroundColor3", "Element"); RegisterTheme(PickerBtn, "TextColor3", "Accent")

    local MinBtn = Create("TextButton", { Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(1, -54, 0.5, -11), ZIndex = 4, Font = Enum.Font.GothamBold, Text = "-", TextSize = 13, AutoButtonColor = false, Parent = TopBar }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
    RegisterTheme(MinBtn, "BackgroundColor3", "Element"); RegisterTheme(MinBtn, "TextColor3", "Text")

    local CloseBtn = Create("TextButton", { Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(1, -28, 0.5, -11), ZIndex = 4, Font = Enum.Font.GothamBold, Text = "x", TextSize = 12, AutoButtonColor = false, Parent = TopBar }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
    RegisterTheme(CloseBtn, "BackgroundColor3", "Element"); RegisterTheme(CloseBtn, "TextColor3", "Text")

    local ProfileBar = Create("Frame", { Size = UDim2.new(1, -12, 0, 44), Position = UDim2.new(0, 6, 0, 42), ZIndex = 2, Parent = MainFrame }, { Create("UICorner", { CornerRadius = UDim.new(0, 8) }) })
    RegisterTheme(ProfileBar, "BackgroundColor3", "Element")
    Create("UIStroke", { Thickness = 1, Parent = ProfileBar }); RegisterTheme(ProfileBar:FindFirstChildOfClass("UIStroke"), "Color", "Border")

    local Avatar = Create("ImageLabel", { Size = UDim2.new(0, 32, 0, 32), Position = UDim2.new(0, 6, 0.5, -16), BackgroundTransparency = 1, Image = FallbackThumb, Parent = ProfileBar }, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
    if LocalPlayer then
        task.spawn(function()
            local ok, content = pcall(function()
                return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
            end)
            if ok and content and Avatar and Avatar.Parent then Avatar.Image = content end
        end)
    end

    local PlayerNameLbl = Create("TextLabel", { Size = UDim2.new(1, -46, 0, 18), Position = UDim2.new(0, 44, 0, 4), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = LocalPlayer and (LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")") or "Guest", TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ProfileBar }); RegisterTheme(PlayerNameLbl, "TextColor3", "Text")
    local StatsLbl = Create("TextLabel", { Size = UDim2.new(1, -46, 0, 16), Position = UDim2.new(0, 44, 0, 22), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = "FPS: 0 | Ping: 0ms | Players: 0", TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, Parent = ProfileBar }); RegisterTheme(StatsLbl, "TextColor3", "Accent")

    local frames, elapsed = 0, 0
    local statsConn = RunService.RenderStepped:Connect(function(dt)
        frames += 1
        elapsed += dt
        if elapsed >= 0.5 then
            local fps = math.floor(frames / elapsed)
            local ping = GetPingMs()
            local count = #Players:GetPlayers()
            if StatsLbl and StatsLbl.Parent then
                StatsLbl.Text = string.format("FPS: %d | Ping: %dms | Players: %d", fps, ping, count)
            end
            frames, elapsed = 0, 0
        end
    end)

    local TabBar = Create("ScrollingFrame", { Size = UDim2.new(1, -12, 0, 28), Position = UDim2.new(0, 6, 0, 92), BackgroundTransparency = 1, ScrollBarThickness = 0, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.X, Parent = MainFrame })
    Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), Parent = TabBar })

    local PageHolder = Create("Frame", { Size = UDim2.new(1, -12, 1, -162), Position = UDim2.new(0, 6, 0, 124), BackgroundTransparency = 1, Parent = MainFrame })

    local FooterBar = Create("Frame", { Size = UDim2.new(1, 0, 0, 34), Position = UDim2.new(0, 0, 1, -34), ZIndex = 3, Parent = MainFrame }, { Create("UICorner", { CornerRadius = UDim.new(0, 10) }) })
    RegisterTheme(FooterBar, "BackgroundColor3", "Header")
    local SearchInput = Create("TextBox", { Size = UDim2.new(1, -16, 0, 22), Position = UDim2.new(0, 8, 0.5, -11), Font = Enum.Font.Gotham, PlaceholderText = "Find a control...", Text = "", TextSize = 10, ClearTextOnFocus = false, Parent = FooterBar }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
    RegisterTheme(SearchInput, "BackgroundColor3", "Element"); RegisterTheme(SearchInput, "TextColor3", "Text")

    SearchInput:GetPropertyChangedSignal("Text"):Connect(function()
        local q = string.lower(SearchInput.Text)
        for _, item in ipairs(searchableItems) do
            if item.Frame and item.Frame.Parent then
                item.Frame.Visible = (q == "" or string.find(string.lower(item.Name), q, 1, true) ~= nil)
            end
        end
    end)

    MakeResizable4Way(MainFrame, Vector2.new(270, 240), Vector2.new(720, 680), function(w, h)
        if not isMinimized then expandedSize = Vector2.new(w, h) end
    end)

    MinBtn.MouseButton1Click:Connect(function()
        isMinimized = not isMinimized
        MinBtn.Text = isMinimized and "+" or "-"
        ProfileBar.Visible = not isMinimized
        TabBar.Visible = not isMinimized
        PageHolder.Visible = not isMinimized
        FooterBar.Visible = not isMinimized
        Tween(MainFrame, 0.2, { Size = UDim2.new(0, MainFrame.AbsoluteSize.X, 0, isMinimized and collapsedHeight or expandedSize.Y) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    end)

    local pickerTargetPos = UDim2.new(0.5, -220, 0.5, -150)
    local PickerFrame = Create("CanvasGroup", { Size = UDim2.new(0, 440, 0, 300), Position = pickerTargetPos, Visible = false, ZIndex = 20, Parent = ScreenGui }, { Create("UICorner", { CornerRadius = UDim.new(0, 10) }) })
    RegisterTheme(PickerFrame, "BackgroundColor3", "Background")
    Create("UIStroke", { Thickness = 1.5, Parent = PickerFrame }); RegisterTheme(PickerFrame:FindFirstChildOfClass("UIStroke"), "Color", "Accent")
    local pTop = Create("Frame", { Size = UDim2.new(1, 0, 0, 34), ZIndex = 21, Parent = PickerFrame }, { Create("UICorner", { CornerRadius = UDim.new(0, 10) }) })
    RegisterTheme(pTop, "BackgroundColor3", "Header")
    MakeDraggable(pTop, PickerFrame)
    MakeResizable4Way(PickerFrame, Vector2.new(300, 210), Vector2.new(760, 620))
    local pTitle = Create("TextLabel", { Size = UDim2.new(1, -60, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, ZIndex = 22, Font = Enum.Font.GothamBold, Text = "Support Scripts", TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, Parent = pTop }); RegisterTheme(pTitle, "TextColor3", "Text")
    local pClose = Create("TextButton", { Size = UDim2.new(0, 24, 0, 22), Position = UDim2.new(1, -32, 0.5, -11), ZIndex = 22, Font = Enum.Font.GothamBold, Text = "x", TextSize = 12, Parent = pTop }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
    RegisterTheme(pClose, "BackgroundColor3", "Element"); RegisterTheme(pClose, "TextColor3", "Text")
    pClose.MouseButton1Click:Connect(function() CloseAnimated(PickerFrame, 0, 0.18) end)

    local pSearch = Create("TextBox", { Size = UDim2.new(1, -120, 0, 24), Position = UDim2.new(0, 10, 0, 42), ZIndex = 22, Font = Enum.Font.Gotham, PlaceholderText = "Search game...", Text = "", TextSize = 11, Parent = PickerFrame }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
    RegisterTheme(pSearch, "BackgroundColor3", "Element"); RegisterTheme(pSearch, "TextColor3", "Text")
    local filterMode = "All"
    local pFilter = Create("TextButton", { Size = UDim2.new(0, 92, 0, 24), Position = UDim2.new(1, -102, 0, 42), ZIndex = 22, Font = Enum.Font.GothamBold, Text = "All", TextSize = 10, Parent = PickerFrame }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
    RegisterTheme(pFilter, "BackgroundColor3", "Element"); RegisterTheme(pFilter, "TextColor3", "Accent")

    local GridScroll = Create("ScrollingFrame", { Size = UDim2.new(1, -20, 1, -76), Position = UDim2.new(0, 10, 0, 72), BackgroundTransparency = 1, ScrollBarThickness = 3, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 21, Parent = PickerFrame })
    Create("UIGridLayout", { CellSize = UDim2.new(0, 132, 0, 122), CellPadding = UDim2.new(0, 8, 0, 8), Parent = GridScroll })

    local detailTargetPos = UDim2.new(0.5, -155, 0.5, -107)
    local DetailFrame = Create("CanvasGroup", { Size = UDim2.new(0, 310, 0, 215), Position = detailTargetPos, Visible = false, ZIndex = 30, Parent = ScreenGui }, { Create("UICorner", { CornerRadius = UDim.new(0, 10) }) })
    RegisterTheme(DetailFrame, "BackgroundColor3", "Header")
    local dImg = Create("ImageLabel", { Size = UDim2.new(1, -16, 0, 95), Position = UDim2.new(0, 8, 0, 8), ScaleType = Enum.ScaleType.Crop, Image = FallbackThumb, ZIndex = 31, Parent = DetailFrame }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
    local dTitle = Create("TextLabel", { Size = UDim2.new(1, -16, 0, 20), Position = UDim2.new(0, 8, 0, 108), BackgroundTransparency = 1, ZIndex = 31, Font = Enum.Font.GothamBold, Text = "", TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, Parent = DetailFrame }); RegisterTheme(dTitle, "TextColor3", "Text")
    local dDesc = Create("TextLabel", { Size = UDim2.new(1, -16, 0, 34), Position = UDim2.new(0, 8, 0, 128), BackgroundTransparency = 1, ZIndex = 31, Font = Enum.Font.Gotham, Text = "", TextSize = 10, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Parent = DetailFrame }); RegisterTheme(dDesc, "TextColor3", "SubText")
    local dRun = Create("TextButton", { Size = UDim2.new(0, 140, 0, 30), Position = UDim2.new(0, 8, 1, -38), ZIndex = 31, Font = Enum.Font.GothamBold, Text = "Execute", TextSize = 11, Parent = DetailFrame }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
    RegisterTheme(dRun, "BackgroundColor3", "Accent"); RegisterTheme(dRun, "TextColor3", "Text")
    local dCancel = Create("TextButton", { Size = UDim2.new(0, 140, 0, 30), Position = UDim2.new(1, -148, 1, -38), ZIndex = 31, Font = Enum.Font.GothamBold, Text = "Cancel", TextSize = 11, Parent = DetailFrame }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
    RegisterTheme(dCancel, "BackgroundColor3", "Element"); RegisterTheme(dCancel, "TextColor3", "Text")
    dCancel.MouseButton1Click:Connect(function() CloseAnimated(DetailFrame, 0, 0.16) end)

    local function DestroyWindow()
        if isClosing then return end
        isClosing = true
        if statsConn then statsConn:Disconnect() end
        if DetailFrame.Visible then CloseAnimated(DetailFrame, 0, 0.14) end
        if PickerFrame.Visible then CloseAnimated(PickerFrame, 0, 0.16) end
        CloseAnimated(MainFrame, -36, 0.24, function()
            if ScreenGui and ScreenGui.Parent then ScreenGui:Destroy() end
        end)
    end

    CloseBtn.MouseButton1Click:Connect(DestroyWindow)

    local pendingGame
    dRun.MouseButton1Click:Connect(function()
        if not pendingGame then return end
        CloseAnimated(DetailFrame, 0, 0.14)
        CloseAnimated(PickerFrame, 0, 0.18)
        CustomUI:Notify("Executing", pendingGame.Title, 2, "play")
        if pendingGame.Callback then
            task.spawn(pendingGame.Callback)
        elseif pendingGame.Url and pendingGame.Url ~= "" then
            task.spawn(function() loadstring(game:HttpGet(pendingGame.Url))() end)
        end
    end)

    local function RebuildGrid()
        for _, c in ipairs(GridScroll:GetChildren()) do
            if c:IsA("Frame") then c:Destroy() end
        end
        local q = string.lower(pSearch.Text)
        for _, item in ipairs(supportedGames) do
            local matchQ = q == "" or string.find(string.lower(item.Title), q, 1, true) or string.find(string.lower(item.GameName or ""), q, 1, true)
            local matchF = (filterMode == "All") or (filterMode == "Verified" and item.Verified) or (filterMode == "Favorites" and favorites[item.Title])
            if matchQ and matchF then
                local isCurrent = item.PlaceId and game.PlaceId == item.PlaceId
                local card = Create("Frame", { ZIndex = 22, Parent = GridScroll }, { Create("UICorner", { CornerRadius = UDim.new(0, 7) }) })
                RegisterTheme(card, "BackgroundColor3", "Element")
                local img = Create("ImageButton", { Size = UDim2.new(1, -8, 0, 70), Position = UDim2.new(0, 4, 0, 4), ScaleType = Enum.ScaleType.Crop, Image = item.Image or FallbackThumb, ZIndex = 23, Parent = card }, { Create("UICorner", { CornerRadius = UDim.new(0, 5) }) })
                local lbl = Create("TextLabel", { Size = UDim2.new(1, -34, 0, 36), Position = UDim2.new(0, 6, 0, 78), BackgroundTransparency = 1, ZIndex = 23, Font = Enum.Font.GothamBold, Text = (isCurrent and "[ACTIVE] " or "") .. item.Title, TextSize = 10, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Parent = card }); RegisterTheme(lbl, "TextColor3", isCurrent and "Accent" or "Text")
                local fav = Create("TextButton", { Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(1, -26, 1, -28), ZIndex = 24, Font = Enum.Font.GothamBold, Text = favorites[item.Title] and "*" or "+", TextSize = 12, Parent = card }, { Create("UICorner", { CornerRadius = UDim.new(0, 5) }) })
                RegisterTheme(fav, "BackgroundColor3", "Header"); RegisterTheme(fav, "TextColor3", "Accent")
                fav.MouseButton1Click:Connect(function() favorites[item.Title] = not favorites[item.Title]; RebuildGrid() end)
                img.MouseButton1Click:Connect(function()
                    pendingGame = item
                    dImg.Image = item.Image or FallbackThumb
                    dTitle.Text = item.Title
                    dDesc.Text = item.Description or (item.GameName or "Supported Script")
                    OpenAnimated(DetailFrame, detailTargetPos, 0, 0.2)
                end)
            end
        end
    end

    pSearch:GetPropertyChangedSignal("Text"):Connect(RebuildGrid)
    pFilter.MouseButton1Click:Connect(function()
        filterMode = filterMode == "All" and "Verified" or (filterMode == "Verified" and "Favorites" or "All")
        pFilter.Text = filterMode
        RebuildGrid()
    end)
    PickerBtn.MouseButton1Click:Connect(function()
        if PickerFrame.Visible then
            CloseAnimated(PickerFrame, 0, 0.18)
        else
            RebuildGrid()
            OpenAnimated(PickerFrame, pickerTargetPos, 0, 0.22)
        end
    end)

    OpenAnimated(MainFrame, mainTargetPos, -32, 0.28)

    local WindowObj = {}
    function WindowObj:AddSupportedScript(cfg) table.insert(supportedGames, cfg); if PickerFrame.Visible then RebuildGrid() end end
    function WindowObj:OpenScriptPicker() RebuildGrid(); OpenAnimated(PickerFrame, pickerTargetPos, 0, 0.22) end
    function WindowObj:Destroy() DestroyWindow() end

    local function AttachControls(parentContainer)
        local obj = {}

        function obj:Section(txt)
            local l = Create("TextLabel", { Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = " " .. string.upper(tostring(txt or "SECTION")), TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, Parent = parentContainer })
            RegisterTheme(l, "TextColor3", "Accent")
        end

        function obj:Label(txt)
            local f = Create("Frame", { Size = UDim2.new(1, 0, 0, 28), Parent = parentContainer }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
            RegisterTheme(f, "BackgroundColor3", "Element")
            local l = Create("TextLabel", { Size = UDim2.new(1, -14, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = tostring(txt or ""), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = f }); RegisterTheme(l, "TextColor3", "Text")
            table.insert(searchableItems, { Name = tostring(txt or ""), Frame = f })
            return { Set = function(_, v) l.Text = tostring(v) end, GetText = function() return l.Text end }
        end

        function obj:Timer(timerLabel, initialSeconds, onFinish, autoStart)
            local remaining = math.max(0, math.floor(tonumber(initialSeconds) or 0))
            local running = (autoStart ~= false) and (remaining > 0)
            local fired = false
            local f = Create("Frame", { Size = UDim2.new(1, 0, 0, 30), Parent = parentContainer }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
            RegisterTheme(f, "BackgroundColor3", "Element")
            local lbl = Create("TextLabel", { Size = UDim2.new(1, -80, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamSemibold, Text = tostring(timerLabel or "Timer"), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, Parent = f }); RegisterTheme(lbl, "TextColor3", "Text")
            local val = Create("TextLabel", { Size = UDim2.new(0, 60, 0, 20), Position = UDim2.new(1, -66, 0.5, -10), Font = Enum.Font.GothamBold, Text = FormatSeconds(remaining), TextSize = 11, Parent = f }, { Create("UICorner", { CornerRadius = UDim.new(0, 5) }) })
            RegisterTheme(val, "BackgroundColor3", "Header"); RegisterTheme(val, "TextColor3", "Accent")
            task.spawn(function()
                while f and f.Parent do
                    task.wait(1)
                    if not (f and f.Parent) then break end
                    if running and remaining > 0 then
                        remaining -= 1
                        val.Text = FormatSeconds(remaining)
                        if remaining <= 0 and not fired then
                            fired = true
                            running = false
                            if onFinish then task.spawn(onFinish) end
                        end
                    end
                end
            end)
            table.insert(searchableItems, { Name = tostring(timerLabel or "Timer"), Frame = f })
            return {
                Start = function(_, s) if s ~= nil then remaining = math.max(0, math.floor(tonumber(s) or 0)) end; fired = false; running = remaining > 0; val.Text = FormatSeconds(remaining) end,
                Pause = function() running = false end,
                Reset = function(_, s) running = false; fired = false; remaining = math.max(0, math.floor(tonumber(s or initialSeconds) or 0)); val.Text = FormatSeconds(remaining) end
            }
        end

        function obj:Button(txt, cb)
            local b = Create("TextButton", { Size = UDim2.new(1, 0, 0, 30), Font = Enum.Font.GothamSemibold, Text = tostring(txt or "Button"), TextSize = 11, AutoButtonColor = false, Parent = parentContainer }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
            RegisterTheme(b, "BackgroundColor3", "Element"); RegisterTheme(b, "TextColor3", "Text")
            b.MouseButton1Click:Connect(function() if cb then task.spawn(cb) end end)
            table.insert(searchableItems, { Name = tostring(txt or "Button"), Frame = b })
        end

        function obj:Toggle(txt, default, cb)
            local state = default or false
            local f = Create("Frame", { Size = UDim2.new(1, 0, 0, 30), Parent = parentContainer }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
            RegisterTheme(f, "BackgroundColor3", "Element")

            local lbl = Create("TextLabel", {
                Size = UDim2.new(1, -64, 1, 0),
                Position = UDim2.new(0, 10, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamSemibold,
                Text = tostring(txt or "Toggle"),
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = f
            })
            RegisterTheme(lbl, "TextColor3", "Text")

            local track = Create("TextButton", {
                Size = UDim2.new(0, 40, 0, 20),
                Position = UDim2.new(1, -48, 0.5, -10),
                Text = "",
                AutoButtonColor = false,
                Parent = f
            }, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
            local trackStroke = Create("UIStroke", { Thickness = 1, Parent = track })

            local knob = Create("Frame", {
                Size = UDim2.new(0, 14, 0, 14),
                Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7),
                Parent = track
            }, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

            local function applyVisual(instant)
                local dur = instant and 0 or 0.16
                Tween(track, dur, { BackgroundColor3 = state and CurrentTheme.Accent or CurrentTheme.Header }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                Tween(trackStroke, dur, { Color = state and CurrentTheme.Accent or CurrentTheme.Border }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                Tween(knob, dur, {
                    Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7),
                    BackgroundColor3 = state and CurrentTheme.Text or CurrentTheme.SubText
                }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                Tween(lbl, dur, { TextColor3 = state and CurrentTheme.Text or CurrentTheme.SubText }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            end

            applyVisual(true)

            table.insert(ThemeRegistry, { Instance = track, Property = "BackgroundColor3", Key = state and "Accent" or "Header" })
            table.insert(ThemeRegistry, { Instance = trackStroke, Property = "Color", Key = state and "Accent" or "Border" })
            table.insert(ThemeRegistry, { Instance = knob, Property = "BackgroundColor3", Key = state and "Text" or "SubText" })

            local hit = Create("TextButton", {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 2,
                Parent = f
            })

            local function setState(v, fireCb)
                state = not not v
                applyVisual(false)
                if fireCb and cb then task.spawn(cb, state) end
            end

            hit.MouseButton1Click:Connect(function() setState(not state, true) end)
            track.MouseButton1Click:Connect(function() setState(not state, true) end)

            table.insert(searchableItems, { Name = tostring(txt or "Toggle"), Frame = f })
            return {
                Set = function(_, v) setState(v, true) end,
                Get = function() return state end
            }
        end

        function obj:Slider(sliderText, minVal, maxVal, defaultVal, cb)
            minVal = minVal or 0
            maxVal = maxVal or 100
            local cur = math.clamp(defaultVal or minVal, minVal, maxVal)
            local dragging = false
            local f = Create("Frame", { Size = UDim2.new(1, 0, 0, 42), Parent = parentContainer }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
            RegisterTheme(f, "BackgroundColor3", "Element")
            local lbl = Create("TextLabel", { Size = UDim2.new(1, -60, 0, 18), Position = UDim2.new(0, 10, 0, 3), BackgroundTransparency = 1, Font = Enum.Font.GothamSemibold, Text = tostring(sliderText or "Slider"), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, Parent = f }); RegisterTheme(lbl, "TextColor3", "Text")
            local box = Create("TextBox", { Size = UDim2.new(0, 44, 0, 17), Position = UDim2.new(1, -50, 0, 4), Font = Enum.Font.GothamBold, Text = tostring(cur), TextSize = 10, ClearTextOnFocus = false, Parent = f }, { Create("UICorner", { CornerRadius = UDim.new(0, 4) }) })
            RegisterTheme(box, "BackgroundColor3", "Header"); RegisterTheme(box, "TextColor3", "Accent")
            local track = Create("TextButton", { Size = UDim2.new(1, -20, 0, 6), Position = UDim2.new(0, 10, 0, 29), Text = "", AutoButtonColor = false, Parent = f }, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
            RegisterTheme(track, "BackgroundColor3", "Header")
            local fill = Create("Frame", { Size = UDim2.new((cur - minVal) / math.max(1, maxVal - minVal), 0, 1, 0), Parent = track }, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
            RegisterTheme(fill, "BackgroundColor3", "Accent")
            local function apply(v)
                cur = math.clamp(math.floor(v + 0.5), minVal, maxVal)
                box.Text = tostring(cur)
                fill.Size = UDim2.new((cur - minVal) / math.max(1, maxVal - minVal), 0, 1, 0)
                if cb then task.spawn(cb, cur) end
            end
            box.FocusLost:Connect(function() local n = tonumber(box.Text); if n then apply(n) else box.Text = tostring(cur) end end)
            track.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    apply(minVal + (maxVal - minVal) * math.clamp((inp.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1))
                end
            end)
            UserInputService.InputChanged:Connect(function(inp)
                if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                    apply(minVal + (maxVal - minVal) * math.clamp((inp.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1))
                end
            end)
            UserInputService.InputEnded:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragging = false end
            end)
            table.insert(searchableItems, { Name = tostring(sliderText or "Slider"), Frame = f })
            return { Set = function(_, v) apply(v) end, Get = function() return cur end }
        end

        function obj:Dropdown(dropText, optionsList, cb)
            local open = false
            optionsList = optionsList or {}
            local f = Create("Frame", { Size = UDim2.new(1, 0, 0, 30), ClipsDescendants = true, Parent = parentContainer }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
            RegisterTheme(f, "BackgroundColor3", "Element")
            local btn = Create("TextButton", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Font = Enum.Font.GothamSemibold, Text = tostring(dropText or "Select"), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, Parent = f }, { Create("UIPadding", { PaddingLeft = UDim.new(0, 10) }) })
            RegisterTheme(btn, "TextColor3", "Text")
            local holder = Create("Frame", { Size = UDim2.new(1, -8, 0, 0), Position = UDim2.new(0, 4, 0, 32), BackgroundTransparency = 1, Visible = false, Parent = f })
            local layout = Create("UIListLayout", { Padding = UDim.new(0, 4), Parent = holder })
            local function build(list)
                for _, c in ipairs(holder:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
                for _, opt in ipairs(list) do
                    local ob = Create("TextButton", { Size = UDim2.new(1, 0, 0, 24), Font = Enum.Font.Gotham, Text = tostring(opt), TextSize = 11, Parent = holder }, { Create("UICorner", { CornerRadius = UDim.new(0, 5) }) })
                    RegisterTheme(ob, "BackgroundColor3", "Header"); RegisterTheme(ob, "TextColor3", "Text")
                    ob.MouseButton1Click:Connect(function()
                        btn.Text = tostring(dropText) .. ": " .. tostring(opt)
                        open = false; holder.Visible = false
                        Tween(f, 0.16, { Size = UDim2.new(1, 0, 0, 30) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                        if cb then task.spawn(cb, opt) end
                    end)
                end
            end
            build(optionsList)
            btn.MouseButton1Click:Connect(function()
                open = not open
                holder.Visible = open
                Tween(f, 0.18, { Size = open and UDim2.new(1, 0, 0, 38 + layout.AbsoluteContentSize.Y) or UDim2.new(1, 0, 0, 30) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            end)
            table.insert(searchableItems, { Name = tostring(dropText or "Dropdown"), Frame = f })
            return { Refresh = function(_, list) optionsList = list or {}; build(optionsList) end }
        end

        function obj:TextBox(boxText, defaultText, placeholderText, cb)
            local f = Create("Frame", { Size = UDim2.new(1, 0, 0, 30), Parent = parentContainer }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
            RegisterTheme(f, "BackgroundColor3", "Element")
            local lbl = Create("TextLabel", { Size = UDim2.new(1, -110, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamSemibold, Text = tostring(boxText or "Input"), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, Parent = f }); RegisterTheme(lbl, "TextColor3", "Text")
            local inp = Create("TextBox", { Size = UDim2.new(0, 92, 0, 20), Position = UDim2.new(1, -98, 0.5, -10), Font = Enum.Font.Gotham, Text = tostring(defaultText or ""), PlaceholderText = tostring(placeholderText or "Type..."), TextSize = 10, ClearTextOnFocus = false, Parent = f }, { Create("UICorner", { CornerRadius = UDim.new(0, 5) }) })
            RegisterTheme(inp, "BackgroundColor3", "Header"); RegisterTheme(inp, "TextColor3", "Text")
            inp.FocusLost:Connect(function() if cb then task.spawn(cb, inp.Text) end end)
            table.insert(searchableItems, { Name = tostring(boxText or "Input"), Frame = f })
            return { Set = function(_, v) inp.Text = tostring(v or "") end, Get = function() return inp.Text end }
        end

        function obj:Keybind(bindText, defaultKey, cb)
            local curKey = defaultKey or Enum.KeyCode.F
            local listening = false
            local f = Create("Frame", { Size = UDim2.new(1, 0, 0, 30), Parent = parentContainer }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
            RegisterTheme(f, "BackgroundColor3", "Element")
            local lbl = Create("TextLabel", { Size = UDim2.new(1, -70, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamSemibold, Text = tostring(bindText or "Keybind"), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, Parent = f }); RegisterTheme(lbl, "TextColor3", "Text")
            local kb = Create("TextButton", { Size = UDim2.new(0, 54, 0, 20), Position = UDim2.new(1, -60, 0.5, -10), Font = Enum.Font.GothamBold, Text = curKey.Name, TextSize = 10, Parent = f }, { Create("UICorner", { CornerRadius = UDim.new(0, 5) }) })
            RegisterTheme(kb, "BackgroundColor3", "Header"); RegisterTheme(kb, "TextColor3", "Accent")
            kb.MouseButton1Click:Connect(function() listening = true; kb.Text = "..." end)
            UserInputService.InputBegan:Connect(function(input, gp)
                if listening and input.UserInputType == Enum.UserInputType.Keyboard then
                    listening = false; curKey = input.KeyCode; kb.Text = curKey.Name
                elseif not gp and input.KeyCode == curKey and cb then
                    task.spawn(cb, curKey)
                end
            end)
            table.insert(searchableItems, { Name = tostring(bindText or "Keybind"), Frame = f })
        end

        function obj:CreateFolder(name)
            local f = Create("Frame", { Size = UDim2.new(1, 0, 0, 32), AutomaticSize = Enum.AutomaticSize.Y, Parent = parentContainer }, { Create("UICorner", { CornerRadius = UDim.new(0, 8) }) })
            RegisterTheme(f, "BackgroundColor3", "Header")
            local inner = Create("Frame", { Size = UDim2.new(1, -10, 0, 0), Position = UDim2.new(0, 5, 0, 28), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, Parent = f })
            Create("UIListLayout", { Padding = UDim.new(0, 5), Parent = inner })
            local lbl = Create("TextLabel", { Size = UDim2.new(1, -10, 0, 24), Position = UDim2.new(0, 5, 0, 2), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = tostring(name), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, Parent = f }); RegisterTheme(lbl, "TextColor3", "Text")
            return AttachControls(inner)
        end

        return obj
    end

    function WindowObj:CreateTab(tabName)
        local btn = Create("TextButton", { Size = UDim2.new(0, 86, 1, 0), Font = Enum.Font.GothamBold, Text = tostring(tabName), TextSize = 10, AutoButtonColor = false, Parent = TabBar }, { Create("UICorner", { CornerRadius = UDim.new(0, 6) }) })
        RegisterTheme(btn, "BackgroundColor3", "Element"); RegisterTheme(btn, "TextColor3", "Text")
        local page = Create("ScrollingFrame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ScrollBarThickness = 2, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false, Parent = PageHolder })
        Create("UIListLayout", { Padding = UDim.new(0, 6), Parent = page })
        local function Activate()
            if activeTabPage then activeTabPage.Visible = false end
            if activeTabBtn then RegisterTheme(activeTabBtn, "BackgroundColor3", "Element") end
            page.Visible = true
            RegisterTheme(btn, "BackgroundColor3", "Accent")
            activeTabPage, activeTabBtn = page, btn
        end
        btn.MouseButton1Click:Connect(Activate)
        if #tabs == 0 then Activate() end
        table.insert(tabs, { Name = tabName, Button = btn, Page = page })
        return AttachControls(page)
    end

    return WindowObj
end

return CustomUI
