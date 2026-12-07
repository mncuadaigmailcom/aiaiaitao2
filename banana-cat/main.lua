--[[
    Banana-Cat | Script Hub
    Standalone language selector with a dark obsidian + warm banana-gold theme.

    NOTE: The buttons below fetch and execute remote source. Only use sources you trust.
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

repeat task.wait() until game:IsLoaded()
    and Players.LocalPlayer
    and Players.LocalPlayer:FindFirstChild("PlayerGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local previous = playerGui:FindFirstChild("BananaCatLanguageHub")
if previous then
    previous:Destroy()
end

local COLORS = {
    background = Color3.fromRGB(11, 12, 17),
    surface = Color3.fromRGB(20, 22, 30),
    surfaceRaised = Color3.fromRGB(29, 32, 43),
    surfaceHover = Color3.fromRGB(39, 43, 56),
    border = Color3.fromRGB(60, 66, 84),
    text = Color3.fromRGB(238, 241, 248),
    muted = Color3.fromRGB(154, 162, 180),
    gold = Color3.fromRGB(240, 201, 122),
    goldDeep = Color3.fromRGB(198, 141, 62),
    goldLight = Color3.fromRGB(255, 238, 203),
    green = Color3.fromRGB(93, 214, 155),
    red = Color3.fromRGB(239, 112, 112),
}

local SOURCES = {
    Vietnamese = {
        title = "Tiếng Việt",
        subtitle = "Giao diện tiếng Việt",
        code = "VI",
        url = "https://raw.githubusercontent.com/duczsitink/Vinh-Yeager/refs/heads/main/main.lua",
        loading = "Đang tải bản tiếng Việt...",
        success = "Đã chạy script tiếng Việt.",
    },
    English = {
        title = "English",
        subtitle = "English interface",
        code = "EN",
        url = "https://raw.githubusercontent.com/xinchaotoilahuy/Real_VNTK/refs/heads/main/Free3nn.lua",
        loading = "Loading the English version...",
        success = "English script started.",
    },
}

local function create(className, properties, parent)
    local object = Instance.new(className)
    for property, value in pairs(properties or {}) do
        object[property] = value
    end
    object.Parent = parent
    return object
end

local function addCorner(object, radius)
    return create("UICorner", {
        CornerRadius = UDim.new(0, radius),
    }, object)
end

local function addStroke(object, color, transparency, thickness)
    return create("UIStroke", {
        Color = color,
        Transparency = transparency or 0,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, object)
end

local function tween(object, duration, properties)
    TweenService:Create(
        object,
        TweenInfo.new(duration, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        properties
    ):Play()
end

local gui = create("ScreenGui", {
    Name = "BananaCatLanguageHub",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 10000,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, playerGui)

local main = create("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(560, 350),
    BackgroundColor3 = COLORS.background,
    BorderSizePixel = 0,
}, gui)
addCorner(main, 18)
addStroke(main, COLORS.border, 0.12, 1)
create("UIGradient", {
    Color = ColorSequence.new(COLORS.surface, COLORS.background),
    Rotation = 135,
}, main)

local scale = create("UIScale", { Scale = 1 }, main)
local viewportConnection
local cameraConnection
local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then
        return
    end
    local viewport = camera.ViewportSize
    scale.Scale = math.clamp(math.min(viewport.X / 590, viewport.Y / 390), 0.45, 1)
end
updateScale()
local function watchCamera(camera)
    if viewportConnection then
        viewportConnection:Disconnect()
        viewportConnection = nil
    end
    if camera then
        viewportConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
    end
end
watchCamera(workspace.CurrentCamera)
cameraConnection = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    watchCamera(workspace.CurrentCamera)
    updateScale()
end)

local header = create("Frame", {
    Name = "Header",
    Size = UDim2.new(1, 0, 0, 74),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
}, main)

local logo = create("Frame", {
    Name = "Logo",
    Position = UDim2.fromOffset(18, 15),
    Size = UDim2.fromOffset(42, 42),
    BackgroundColor3 = COLORS.gold,
    BorderSizePixel = 0,
}, header)
addCorner(logo, 13)
create("UIGradient", {
    Color = ColorSequence.new(COLORS.goldLight, COLORS.goldDeep),
    Rotation = 45,
}, logo)
create("TextLabel", {
    Name = "LogoLetters",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "BC",
    TextColor3 = COLORS.background,
    TextSize = 15,
    Font = Enum.Font.GothamBlack,
}, logo)

create("TextLabel", {
    Name = "Title",
    Position = UDim2.fromOffset(72, 14),
    Size = UDim2.fromOffset(235, 27),
    BackgroundTransparency = 1,
    Text = "banana-cat",
    TextColor3 = COLORS.text,
    TextSize = 20,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)
create("TextLabel", {
    Name = "Subtitle",
    Position = UDim2.fromOffset(73, 41),
    Size = UDim2.fromOffset(270, 16),
    BackgroundTransparency = 1,
    Text = "SCRIPT HUB  /  LANGUAGE SELECTOR",
    TextColor3 = COLORS.muted,
    TextSize = 9,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local versionBadge = create("TextLabel", {
    Name = "VersionBadge",
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -90, 0, 24),
    Size = UDim2.fromOffset(72, 23),
    BackgroundColor3 = COLORS.surfaceRaised,
    Text = "2 VERSIONS",
    TextColor3 = COLORS.gold,
    TextSize = 9,
    Font = Enum.Font.GothamBold,
}, header)
addCorner(versionBadge, 8)
addStroke(versionBadge, COLORS.border, 0.5, 1)

local function makeWindowButton(name, text, xOffset, textColor)
    local button = create("TextButton", {
        Name = name,
        Position = UDim2.new(1, xOffset, 0, 22),
        Size = UDim2.fromOffset(28, 28),
        BackgroundColor3 = COLORS.surfaceRaised,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = text,
        TextColor3 = textColor,
        TextSize = 17,
        Font = Enum.Font.GothamMedium,
    }, header)
    addCorner(button, 9)
    button.MouseEnter:Connect(function()
        tween(button, 0.14, { BackgroundColor3 = COLORS.surfaceHover })
    end)
    button.MouseLeave:Connect(function()
        tween(button, 0.14, { BackgroundColor3 = COLORS.surfaceRaised })
    end)
    return button
end

local minimizeButton = makeWindowButton("Minimize", "−", -80, COLORS.muted)
local closeButton = makeWindowButton("Close", "×", -44, COLORS.goldLight)

create("Frame", {
    Name = "HeaderDivider",
    Position = UDim2.new(0, 18, 0, 74),
    Size = UDim2.new(1, -36, 0, 1),
    BackgroundColor3 = COLORS.border,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
}, main)

local intro = create("Frame", {
    Name = "IntroCard",
    Position = UDim2.fromOffset(18, 92),
    Size = UDim2.fromOffset(142, 198),
    BackgroundColor3 = COLORS.surface,
    BorderSizePixel = 0,
}, main)
addCorner(intro, 15)
addStroke(intro, COLORS.border, 0.48, 1)

local introTag = create("TextLabel", {
    Name = "IntroTag",
    Position = UDim2.fromOffset(14, 14),
    Size = UDim2.fromOffset(80, 20),
    BackgroundColor3 = Color3.fromRGB(58, 48, 33),
    Text = "WELCOME",
    TextColor3 = COLORS.goldLight,
    TextSize = 9,
    Font = Enum.Font.GothamBold,
}, intro)
addCorner(introTag, 7)

create("TextLabel", {
    Name = "IntroTitle",
    Position = UDim2.fromOffset(14, 48),
    Size = UDim2.new(1, -28, 0, 48),
    BackgroundTransparency = 1,
    Text = "Chào bạn!",
    TextColor3 = COLORS.text,
    TextSize = 19,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
}, intro)
create("TextLabel", {
    Name = "IntroCopy",
    Position = UDim2.fromOffset(14, 82),
    Size = UDim2.new(1, -28, 0, 62),
    BackgroundTransparency = 1,
    Text = "Chọn phiên bản phù hợp với ngôn ngữ bạn muốn dùng.",
    TextColor3 = COLORS.muted,
    TextSize = 11,
    Font = Enum.Font.Gotham,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
}, intro)

local introDivider = create("Frame", {
    Name = "IntroDivider",
    Position = UDim2.new(0, 14, 1, -42),
    Size = UDim2.new(1, -28, 0, 1),
    BackgroundColor3 = COLORS.border,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
}, intro)
create("TextLabel", {
    Name = "IntroFooter",
    Position = UDim2.new(0, 14, 1, -34),
    Size = UDim2.new(1, -28, 0, 22),
    BackgroundTransparency = 1,
    Text = "●  2 phiên bản",
    TextColor3 = COLORS.gold,
    TextSize = 10,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
}, intro)

create("TextLabel", {
    Name = "OptionsTitle",
    Position = UDim2.fromOffset(176, 93),
    Size = UDim2.new(1, -194, 0, 23),
    BackgroundTransparency = 1,
    Text = "Chọn phiên bản",
    TextColor3 = COLORS.text,
    TextSize = 16,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
}, main)
create("TextLabel", {
    Name = "OptionsSubtitle",
    Position = UDim2.fromOffset(176, 116),
    Size = UDim2.new(1, -194, 0, 18),
    BackgroundTransparency = 1,
    Text = "Chọn một mục để tải và chạy script từ xa.",
    TextColor3 = COLORS.muted,
    TextSize = 10,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
}, main)

local statusDot = create("Frame", {
    Name = "StatusDot",
    Position = UDim2.fromOffset(20, 320),
    Size = UDim2.fromOffset(8, 8),
    BackgroundColor3 = COLORS.green,
    BorderSizePixel = 0,
}, main)
addCorner(statusDot, 99)
local statusLabel = create("TextLabel", {
    Name = "Status",
    Position = UDim2.fromOffset(35, 312),
    Size = UDim2.new(1, -205, 0, 24),
    BackgroundTransparency = 1,
    Text = "Sẵn sàng — hãy chọn ngôn ngữ.",
    TextColor3 = COLORS.muted,
    TextSize = 10,
    Font = Enum.Font.Gotham,
    TextTruncate = Enum.TextTruncate.AtEnd,
    TextXAlignment = Enum.TextXAlignment.Left,
}, main)
create("TextLabel", {
    Name = "FooterBrand",
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -18, 0, 312),
    Size = UDim2.fromOffset(150, 24),
    BackgroundTransparency = 1,
    Text = "BANANA-CAT  •  v1.0",
    TextColor3 = COLORS.goldDeep,
    TextSize = 9,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Right,
}, main)

local busy = false
local function setStatus(message, color)
    if not statusLabel.Parent then
        return
    end
    statusLabel.Text = message
    statusLabel.TextColor3 = color or COLORS.muted
    statusDot.BackgroundColor3 = color or COLORS.green
end

local function makeOptionCard(key, xOffset, footerText)
    local source = SOURCES[key]
    local button = create("TextButton", {
        Name = key .. "Option",
        Position = UDim2.fromOffset(xOffset, 143),
        Size = UDim2.fromOffset(176, 147),
        BackgroundColor3 = COLORS.surface,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
    }, main)
    addCorner(button, 14)
    local stroke = addStroke(button, COLORS.border, 0.4, 1)

    local codeBadge = create("TextLabel", {
        Name = "LanguageCode",
        Position = UDim2.fromOffset(13, 13),
        Size = UDim2.fromOffset(34, 24),
        BackgroundColor3 = Color3.fromRGB(58, 48, 33),
        Text = source.code,
        TextColor3 = COLORS.goldLight,
        TextSize = 10,
        Font = Enum.Font.GothamBold,
    }, button)
    addCorner(codeBadge, 7)

    create("TextLabel", {
        Name = "Arrow",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -13, 0, 13),
        Size = UDim2.fromOffset(22, 24),
        BackgroundTransparency = 1,
        Text = "↗",
        TextColor3 = COLORS.gold,
        TextSize = 17,
        Font = Enum.Font.GothamMedium,
    }, button)
    create("TextLabel", {
        Name = "LanguageTitle",
        Position = UDim2.fromOffset(13, 49),
        Size = UDim2.new(1, -26, 0, 23),
        BackgroundTransparency = 1,
        Text = source.title,
        TextColor3 = COLORS.text,
        TextSize = 15,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, button)
    create("TextLabel", {
        Name = "LanguageSubtitle",
        Position = UDim2.fromOffset(13, 73),
        Size = UDim2.new(1, -26, 0, 18),
        BackgroundTransparency = 1,
        Text = source.subtitle,
        TextColor3 = COLORS.muted,
        TextSize = 10,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, button)
    create("Frame", {
        Name = "CardDivider",
        Position = UDim2.new(0, 13, 1, -35),
        Size = UDim2.new(1, -26, 0, 1),
        BackgroundColor3 = COLORS.border,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
    }, button)
    create("TextLabel", {
        Name = "CardAction",
        Position = UDim2.new(0, 13, 1, -29),
        Size = UDim2.new(1, -26, 0, 18),
        BackgroundTransparency = 1,
        Text = footerText,
        TextColor3 = COLORS.gold,
        TextSize = 9,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, button)

    button.MouseEnter:Connect(function()
        if not busy then
            tween(button, 0.16, { BackgroundColor3 = COLORS.surfaceHover })
            tween(stroke, 0.16, { Color = COLORS.goldDeep, Transparency = 0.12 })
        end
    end)
    button.MouseLeave:Connect(function()
        tween(button, 0.16, { BackgroundColor3 = COLORS.surface })
        tween(stroke, 0.16, { Color = COLORS.border, Transparency = 0.4 })
    end)

    button.Activated:Connect(function()
        if busy then
            setStatus("Đang tải một script khác, vui lòng đợi...", COLORS.gold)
            return
        end

        busy = true
        setStatus(source.loading, COLORS.gold)
        task.spawn(function()
            local ok, err = pcall(function()
                if type(loadstring) ~= "function" then
                    error("loadstring không có sẵn trong môi trường hiện tại.")
                end

                local code = game:HttpGet(source.url)
                if type(code) ~= "string" or code == "" then
                    error("Nguồn không trả về mã script.")
                end

                local compiled, compileError = loadstring(code)
                if not compiled then
                    error(compileError or "Không thể biên dịch script.")
                end
                compiled()
            end)

            if ok then
                setStatus(source.success, COLORS.green)
            else
                warn("[Banana-Cat] " .. source.title .. " load failed: " .. tostring(err))
                setStatus("Tải thất bại — kiểm tra môi trường hoặc URL.", COLORS.red)
            end
            busy = false
        end)
    end)

    return button
end

makeOptionCard("Vietnamese", 176, "TẢI & CHẠY")
makeOptionCard("English", 364, "LOAD & RUN")

local launcher = create("TextButton", {
    Name = "ReopenButton",
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 20, 1, -20),
    Size = UDim2.fromOffset(142, 42),
    BackgroundColor3 = COLORS.surface,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "  BC   banana-cat",
    TextColor3 = COLORS.goldLight,
    TextSize = 12,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Visible = false,
}, gui)
addCorner(launcher, 13)
addStroke(launcher, COLORS.goldDeep, 0.2, 1)
launcher.MouseEnter:Connect(function()
    tween(launcher, 0.14, { BackgroundColor3 = COLORS.surfaceHover })
end)
launcher.MouseLeave:Connect(function()
    tween(launcher, 0.14, { BackgroundColor3 = COLORS.surface })
end)
launcher.Activated:Connect(function()
    launcher.Visible = false
    main.Visible = true
end)

minimizeButton.Activated:Connect(function()
    main.Visible = false
    launcher.Visible = true
end)
closeButton.Activated:Connect(function()
    gui:Destroy()
end)

-- Drag the panel by its top bar.
local dragging = false
local dragInput
local dragStart
local startPosition
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
        dragInput = input
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

local dragConnection = UserInputService.InputChanged:Connect(function(input)
    if not dragging then
        return
    end
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

gui.Destroying:Connect(function()
    if dragConnection then
        dragConnection:Disconnect()
    end
    if viewportConnection then
        viewportConnection:Disconnect()
    end
    if cameraConnection then
        cameraConnection:Disconnect()
    end
end)
