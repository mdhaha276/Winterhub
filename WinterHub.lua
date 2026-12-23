-- WinterHub.lua
-- Safe UI template for your own Roblox Studio experience.
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("WinterHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "WinterHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(520, 350)
main.Position = UDim2.new(0.5, -260, 0.5, -175)
main.BackgroundColor3 = Color3.fromRGB(18, 27, 45)
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(92, 190, 255)
stroke.Thickness = 1.5
stroke.Parent = main

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 48)
top.BackgroundColor3 = Color3.fromRGB(25, 43, 68)
top.BorderSizePixel = 0
top.Parent = main
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(16, 0)
title.Size = UDim2.new(1, -70, 1, 0)
title.Font = Enum.Font.GothamBold
title.Text = "❄  WINTER HUB"
title.TextColor3 = Color3.fromRGB(225, 245, 255)
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(38, 32)
close.Position = UDim2.new(1, -46, 0, 8)
close.BackgroundColor3 = Color3.fromRGB(180, 65, 75)
close.Text = "×"
close.TextColor3 = Color3.new(1, 1, 1)
close.TextSize = 24
close.Font = Enum.Font.GothamBold
close.Parent = top
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(12, 60)
sidebar.Size = UDim2.fromOffset(130, 278)
sidebar.BackgroundColor3 = Color3.fromRGB(23, 36, 57)
sidebar.BorderSizePixel = 0
sidebar.Parent = main
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 10)

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(154, 60)
content.Size = UDim2.new(1, -166, 1, -72)
content.BackgroundColor3 = Color3.fromRGB(23, 36, 57)
content.BorderSizePixel = 0
content.Parent = main
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 10)

local pageTitle = Instance.new("TextLabel")
pageTitle.BackgroundTransparency = 1
pageTitle.Position = UDim2.fromOffset(16, 12)
pageTitle.Size = UDim2.new(1, -32, 0, 30)
pageTitle.Font = Enum.Font.GothamBold
pageTitle.Text = "Главная"
pageTitle.TextColor3 = Color3.fromRGB(230, 245, 255)
pageTitle.TextSize = 18
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.Parent = content

local info = Instance.new("TextLabel")
info.BackgroundTransparency = 1
info.Position = UDim2.fromOffset(16, 54)
info.Size = UDim2.new(1, -32, 0, 150)
info.Font = Enum.Font.Gotham
info.Text = "Добро пожаловать в Winter Hub!\n\nЭто безопасный шаблон интерфейса для твоей собственной игры в Roblox Studio.\n\nВыбери вкладку слева."
info.TextColor3 = Color3.fromRGB(190, 211, 232)
info.TextSize = 14
info.TextWrapped = true
info.TextYAlignment = Enum.TextYAlignment.Top
info.TextXAlignment = Enum.TextXAlignment.Left
info.Parent = content

local pages = {
    Home = {"Главная", "Добро пожаловать в Winter Hub!\n\nДобавляй сюда функции своей игры."},
    Farm = {"Фарм", "Здесь можно разместить статистику и механику сбора предметов своей игры."},
    ESP = {"Подсветка", "Здесь можно добавить визуальные подсказки для объектов в собственной игре."},
    Stats = {"Статистика", "Сессия: 0 минут\nСобрано предметов: 0\nРекорд: —"},
    Settings = {"Настройки", "Открыть / закрыть меню: CTRL\nКнопка ❄ в углу снова открывает меню."},
}

local function showPage(key)
    local page = pages[key]
    pageTitle.Text = page[1]
    info.Text = page[2]
end

local names = {"Home", "Farm", "ESP", "Stats", "Settings"}
for i, key in ipairs(names) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -16, 0, 38)
    button.Position = UDim2.fromOffset(8, 8 + (i - 1) * 46)
    button.BackgroundColor3 = Color3.fromRGB(39, 61, 89)
    button.Text = "  " .. pages[key][1]
    button.TextColor3 = Color3.fromRGB(225, 240, 255)
    button.TextSize = 14
    button.Font = Enum.Font.GothamMedium
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.Parent = sidebar
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)
    button.MouseButton1Click:Connect(function() showPage(key) end)
end

-- Drag the window by its title bar.
do
    local dragging, dragStart, startPos
    top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local reopen = Instance.new("TextButton")
reopen.Name = "SnowflakeButton"
reopen.Size = UDim2.fromOffset(48, 48)
reopen.Position = UDim2.new(0, 18, 0.5, -24)
reopen.BackgroundColor3 = Color3.fromRGB(35, 75, 110)
reopen.Text = "❄"
reopen.TextColor3 = Color3.fromRGB(235, 250, 255)
reopen.TextSize = 28
reopen.Font = Enum.Font.GothamBold
reopen.Visible = false
reopen.Parent = gui
Instance.new("UICorner", reopen).CornerRadius = UDim.new(1, 0)

local function setVisible(value)
    main.Visible = value
    reopen.Visible = not value
end
close.MouseButton1Click:Connect(function() setVisible(false) end)
reopen.MouseButton1Click:Connect(function() setVisible(true) end)
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.LeftControl or input.KeyCode == Enum.KeyCode.RightControl then
        setVisible(not main.Visible)
    end
end)

showPage("Home")
