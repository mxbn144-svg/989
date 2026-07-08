--[[
    Мертвые рельсы: Зомби-убегание (МОБИЛЬНАЯ ВЕРСИЯ)
    Управление:
    - Кнопка меню в левом верхнем углу
    - Бессмертие, проход сквозь стены, копирование предмета
    - Зомби постоянно убегают от игрока
]]

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local mouse = player:GetMouse()

-- Состояния
local godMode = false
local noclip = false
local menuVisible = true

-- Создаем GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui
screenGui.ResetOnSpawn = false

-- Главная кнопка меню (всегда видна)
local mainButton = Instance.new("ImageButton")
mainButton.Size = UDim2.new(0, 60, 0, 60)
mainButton.Position = UDim2.new(0, 10, 0, 10)
mainButton.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
mainButton.BackgroundTransparency = 0.2
mainButton.BorderSizePixel = 2
mainButton.BorderColor3 = Color3.fromRGB(255, 255, 255)
mainButton.Parent = screenGui

local mainIcon = Instance.new("TextLabel")
mainIcon.Size = UDim2.new(1, 0, 1, 0)
mainIcon.BackgroundTransparency = 1
mainIcon.Text = "⚙"
mainIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
mainIcon.TextScaled = true
mainIcon.Font = Enum.Font.SourceSansBold
mainIcon.Parent = mainButton

-- Панель меню
local menuFrame = Instance.new("Frame")
menuFrame.Size = UDim2.new(0, 300, 0, 400)
menuFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
menuFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
menuFrame.BackgroundTransparency = 0.15
menuFrame.BorderSizePixel = 3
menuFrame.BorderColor3 = Color3.fromRGB(255, 50, 50)
menuFrame.Visible = true
menuFrame.Parent = screenGui

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
title.Text = "🧟 МЁРТВЫЕ РЕЛЬСЫ"
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.TextScaled = true
title.Font = Enum.Font.SourceSansBold
title.Parent = menuFrame

-- Кнопки
local btnData = {
    {text = "🛡 БЕССМЕРТИЕ: ВЫКЛ", color = Color3.fromRGB(100, 100, 100)},
    {text = "🚪 СКВОЗЬ СТЕНЫ: ВЫКЛ", color = Color3.fromRGB(100, 100, 100)},
    {text = "📋 КОПИРОВАТЬ ПРЕДМЕТ", color = Color3.fromRGB(50, 150, 255)},
    {text = "👻 ЗОМБИ УБЕГАЮТ", color = Color3.fromRGB(0, 255, 100)},
    {text = "❌ ЗАКРЫТЬ МЕНЮ", color = Color3.fromRGB(255, 50, 50)}
}

local buttons = {}

for i, data in ipairs(btnData) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 50)
    btn.Position = UDim2.new(0.05, 0, 0, 55 + (i-1) * 60)
    btn.BackgroundColor3 = data.color
    btn.BackgroundTransparency = 0.3
    btn.Text = data.text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.SourceSansBold
    btn.BorderSizePixel = 2
    btn.BorderColor3 = Color3.fromRGB(255, 255, 255)
    btn.Parent = menuFrame
    buttons[i] = btn
end

-- Функции
function toggleMenu()
    menuVisible = not menuVisible
    menuFrame.Visible = menuVisible
end

function toggleGodMode()
    godMode = not godMode
    if godMode then
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
        buttons[1].Text = "🛡 БЕССМЕРТИЕ: ВКЛ"
        buttons[1].BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    else
        humanoid.MaxHealth = 100
        humanoid.Health = 100
        buttons[1].Text = "🛡 БЕССМЕРТИЕ: ВЫКЛ"
        buttons[1].BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    end
end

function toggleNoclip()
    noclip = not noclip
    if noclip then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
        buttons[2].Text = "🚪 СКВОЗЬ СТЕНЫ: ВКЛ"
        buttons[2].BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    else
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
        buttons[2].Text = "🚪 СКВОЗЬ СТЕНЫ: ВЫКЛ"
        buttons[2].BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    end
end

function copyItem()
    local target = mouse.Target
    if target and target:IsA("BasePart") then
        local clone = target:Clone()
        clone.Parent = workspace
        clone.Position = target.Position + Vector3.new(0, 0, 5)
        clone.Anchored = true
        -- Визуальный фидбек
        buttons[3].Text = "✅ КОПИРОВАНО!"
        buttons[3].BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        wait(0.5)
        buttons[3].Text = "📋 КОПИРОВАТЬ ПРЕДМЕТ"
        buttons[3].BackgroundColor3 = Color3.fromRGB(50, 150, 255)
    else
        buttons[3].Text = "❌ НЕТ ПРЕДМЕТА!"
        buttons[3].BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        wait(0.5)
        buttons[3].Text = "📋 КОПИРОВАТЬ ПРЕДМЕТ"
        buttons[3].BackgroundColor3 = Color3.fromRGB(50, 150, 255)
    end
end

-- Подключение кнопок
buttons[1].MouseButton1Click:Connect(toggleGodMode)
buttons[2].MouseButton1Click:Connect(toggleNoclip)
buttons[3].MouseButton1Click:Connect(copyItem)
buttons[4].MouseButton1Click:Connect(function()
    buttons[4].Text = "👻 ЗОМБИ УБЕГАЮТ ✅"
    buttons[4].BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    wait(0.5)
    buttons[4].Text = "👻 ЗОМБИ УБЕГАЮТ"
    buttons[4].BackgroundColor3 = Color3.fromRGB(0, 255, 100)
end)
buttons[5].MouseButton1Click:Connect(toggleMenu)

-- Главная кнопка открывает/закрывает меню
mainButton.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    menuFrame.Visible = menuVisible
end)

-- Зомби убегают
local function makeZombiesRun()
    if not character or not character.PrimaryPart then return end
    
    local playerPos = character.PrimaryPart.Position
    
    for _, zombie in ipairs(workspace:GetChildren()) do
        if zombie:IsA("Model") and zombie ~= character then
            local zHumanoid = zombie:FindFirstChild("Humanoid")
            local zRoot = zombie:FindFirstChild("HumanoidRootPart")
            
            if zHumanoid and zRoot and zHumanoid.Health > 0 then
                local direction = (zRoot.Position - playerPos).Unit
                local runPos = zRoot.Position + direction * 50
                zHumanoid:MoveTo(runPos)
            end
        end
    end
end

-- Постоянный цикл для зомби и бессмертия
game:GetService("RunService").Heartbeat:Connect(function()
    makeZombiesRun()
    
    if godMode and humanoid then
        humanoid.Health = math.huge
    end
end)

-- Обновляем при появлении персонажа
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoid = character:WaitForChild("Humanoid")
    
    if godMode then
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
    end
end)

print("✅ Мёртвые рельсы загружены! Нажмите кнопку ⚙ в левом верхнем углу")
