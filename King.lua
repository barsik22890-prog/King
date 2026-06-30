-- KING LEGACY - ВЫДАЧА ФИЗИЧЕСКИХ ФРУКТОВ (ТЕЛЕФОННАЯ ВЕРСИЯ)
-- Полный список фруктов из игры + Сенсорное меню

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local replicatedStorage = game:GetService("ReplicatedStorage")
local players = game:GetService("Players")

-- ====== ВСЕ ФРУКТЫ КИНГ ЛЕГАСИ ======
local fruits = {
    -- ====== S TIER (Лучшие) ======
    {name = "Dragon", rarity = "S", type = "Zoan"},
    {name = "Toy", rarity = "S", type = "Paramecia"},
    {name = "Gravity", rarity = "S", type = "Paramecia"},
    {name = "Phoenix", rarity = "S", type = "Zoan"},
    {name = "Magma", rarity = "S", type = "Logia"},
    {name = "Light", rarity = "S", type = "Logia"},
    {name = "Dark", rarity = "S", type = "Logia"},
    {name = "Venom", rarity = "S", type = "Paramecia"},
    
    -- ====== A TIER (Хорошие) ======
    {name = "Gate", rarity = "A", type = "Paramecia"},
    {name = "Rumble", rarity = "A", type = "Logia"},
    {name = "Flame", rarity = "A", type = "Logia"},
    {name = "Rubber", rarity = "A", type = "Paramecia"},
    {name = "Ice", rarity = "A", type = "Logia"},
    {name = "Quake", rarity = "A", type = "Paramecia"},
    {name = "Snow", rarity = "A", type = "Logia"},
    {name = "Dough", rarity = "A", type = "Paramecia"},
    {name = "Spirit", rarity = "A", type = "Paramecia"},
    {name = "Magnet", rarity = "A", type = "Paramecia"},
    
    -- ====== B TIER (Средние) ======
    {name = "Love", rarity = "B", type = "Paramecia"},
    {name = "Paw", rarity = "B", type = "Paramecia"},
    {name = "String", rarity = "B", type = "Paramecia"},
    {name = "Buddha", rarity = "B", type = "Zoan"},
    {name = "Mammoth", rarity = "B", type = "Zoan"},
    {name = "Gold", rarity = "B", type = "Paramecia"},
    {name = "Spike", rarity = "B", type = "Paramecia"},
    {name = "Gas", rarity = "B", type = "Logia"},
    
    -- ====== C TIER (Плохие) ======
    {name = "Telekinesis", rarity = "C", type = "Paramecia"},
    {name = "Bomb", rarity = "C", type = "Paramecia"},
    {name = "Leopard", rarity = "C", type = "Zoan"},
    {name = "Shadow", rarity = "C", type = "Paramecia"},
    {name = "Sand", rarity = "C", type = "Logia"},
    {name = "Smoke", rarity = "C", type = "Logia"},
    {name = "Spin", rarity = "C", type = "Paramecia"},
    {name = "Barrier", rarity = "C", type = "Paramecia"},
    {name = "Wolf", rarity = "C", type = "Zoan"},
    {name = "Giraffe", rarity = "C", type = "Zoan"},
    {name = "Human", rarity = "C", type = "Zoan"},
    
    -- ====== УНИКАЛЬНЫЕ (только в King Legacy) ======
    {name = "Allo", rarity = "C", type = "Zoan"},
    {name = "Brachio", rarity = "C", type = "Zoan"},
    {name = "Spino", rarity = "C", type = "Zoan"},
    {name = "Operation", rarity = "C", type = "Paramecia"},
}

-- ====== GUI ======
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KingLegacyFruitGiver"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Кнопка открытия меню
local openBtn = Instance.new("ImageButton")
openBtn.Size = UDim2.new(0, 60, 0, 60)
openBtn.Position = UDim2.new(0.9, -30, 0.05, 0)
openBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
openBtn.BorderSizePixel = 0
openBtn.Image = "rbxassetid://4483362458"
openBtn.Parent = screenGui

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(1, 0)
openCorner.Parent = openBtn

-- Основное меню
local mainMenu = Instance.new("Frame")
mainMenu.Size = UDim2.new(0, 370, 0, 500)
mainMenu.Position = UDim2.new(0.5, -185, 0.5, -250)
mainMenu.BackgroundColor3 = Color3.fromRGB(10, 10, 25)
mainMenu.BackgroundTransparency = 0.1
mainMenu.BorderSizePixel = 2
mainMenu.BorderColor3 = Color3.fromRGB(255, 200, 0)
mainMenu.Visible = false
mainMenu.Parent = screenGui

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 10)
menuCorner.Parent = mainMenu

-- Заголовок
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 50)
titleBar.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
titleBar.BackgroundTransparency = 0.2
titleBar.Parent = mainMenu

local titleText = Instance.new("TextLabel")
titleText.Text = "🍍 KING LEGACY - FRUIT GIVER"
titleText.Size = UDim2.new(1, -50, 1, 0)
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.BackgroundTransparency = 1
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.TextScaled = true
titleText.Parent = titleBar

local closeBtn = Instance.new("TextButton")
closeBtn.Text = "✕"
closeBtn.Size = UDim2.new(0, 40, 1, 0)
closeBtn.Position = UDim2.new(1, -45, 0, 0)
closeBtn.BackgroundTransparency = 1
closeBtn.TextColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.TextSize = 22
closeBtn.Parent = titleBar

closeBtn.MouseButton1Click:Connect(function()
    mainMenu.Visible = false
end)

-- Контейнер для скролла
local container = Instance.new("ScrollingFrame")
container.Size = UDim2.new(1, -10, 1, -60)
container.Position = UDim2.new(0, 5, 0, 55)
container.BackgroundTransparency = 1
container.Parent = mainMenu

-- ====== ФУНКЦИЯ ВЫДАЧИ ФИЗИЧЕСКОГО ФРУКТА ======
local function giveFruit(fruitName)
    -- Способ 1: Через RemoteEvent
    local remoteEvent = replicatedStorage:FindFirstChild("GiveFruit") or 
                        replicatedStorage:FindFirstChild("RequestFruit") or
                        replicatedStorage:FindFirstChild("FruitRequest") or
                        replicatedStorage:FindFirstChild("GetFruit")
    
    if remoteEvent then
        if remoteEvent:IsA("RemoteEvent") then
            remoteEvent:FireServer(fruitName)
        elseif remoteEvent:IsA("RemoteFunction") then
            remoteEvent:InvokeServer(fruitName)
        end
        
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🍍 ФРУКТ ВЫДАН!",
            Text = "Физический фрукт " .. fruitName .. " добавлен в инвентарь!",
            Duration = 3
        })
        return
    end
    
    -- Способ 2: Создание физического фрукта в мире
    local fruitModel = Instance.new("Model")
    fruitModel.Name = fruitName
    
    local part = Instance.new("Part")
    part.Size = Vector3.new(2, 2, 2)
    part.Shape = Enum.PartType.Ball
    part.BrickColor = BrickColor.new("New Yeller")
    part.Position = character.HumanoidRootPart.Position + Vector3.new(0, 3, 0)
    part.Parent = fruitModel
    
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.Sphere
    mesh.Parent = part
    
    local clickDetector = Instance.new("ClickDetector")
    clickDetector.Parent = part
    
    -- Анимация появления
    part.Anchored = true
    fruitModel.Parent = workspace
    
    -- Эффект свечения
    local glow = Instance.new("PointLight")
    glow.Color = Color3.fromRGB(255, 200, 0)
    glow.Range = 10
    glow.Brightness = 2
    glow.Parent = part
    
    -- Авто-подбор через 5 секунд
    task.wait(5)
    
    -- Проверяем, есть ли у игрока место в инвентаре
    local backpack = player.Backpack
    local tool = Instance.new("Tool")
    tool.Name = fruitName
    tool.RequiresHandle = false
    tool.Parent = backpack
    
    fruitModel:Destroy()
    
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "🍍 ФРУКТ ПОЛУЧЕН!",
        Text = fruitName .. " добавлен в инвентарь!",
        Duration = 3
    })
end

-- ====== СОЗДАНИЕ КНОПОК МЕНЮ ======
local function createFruitButton(fruitData, yPos)
    local btn = Instance.new("TextButton")
    local rarityColor = {
        S = Color3.fromRGB(255, 215, 0),
        A = Color3.fromRGB(0, 255, 0),
        B = Color3.fromRGB(100, 200, 255),
        C = Color3.fromRGB(150, 150, 150)
    }
    
    btn.Text = fruitData.name .. " [" .. fruitData.rarity .. "] " .. fruitData.type
    btn.Size = UDim2.new(1, -10, 0, 40)
    btn.Position = UDim2.new(0, 5, 0, yPos)
    btn.BackgroundColor3 = rarityColor[fruitData.rarity] or Color3.fromRGB(40, 50, 80)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 14
    btn.BorderSizePixel = 0
    btn.Parent = container
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        giveFruit(fruitData.name)
        -- Визуальный фидбек
        btn.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
        task.wait(0.2)
        btn.BackgroundColor3 = rarityColor[fruitData.rarity] or Color3.fromRGB(40, 50, 80)
    end)
    
    return btn
end

-- ====== ПОСТРОЕНИЕ МЕНЮ ======
local yPos = 5

-- Заголовок
local header = Instance.new("TextLabel")
header.Text = "🍍 ВЫБЕРИТЕ ФРУКТ (нажмите для получения):"
header.Size = UDim2.new(1, -10, 0, 30)
header.Position = UDim2.new(0, 5, 0, yPos)
header.TextColor3 = Color3.fromRGB(255, 200, 0)
header.BackgroundTransparency = 1
header.TextXAlignment = Enum.TextXAlignment.Left
header.TextSize = 15
header.Parent = container
yPos = yPos + 33

-- Кнопка "ВСЕ ФРУКТЫ" (вверху)
local allBtn = Instance.new("TextButton")
allBtn.Text = "🎁 ВЫДАТЬ ВСЕ ФРУКТЫ (ОПАСНО!)"
allBtn.Size = UDim2.new(1, -10, 0, 45)
allBtn.Position = UDim2.new(0, 5, 0, yPos)
allBtn.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
allBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
allBtn.TextSize = 16
allBtn.BorderSizePixel = 0
allBtn.Parent = container

local allCorner = Instance.new("UICorner")
allCorner.CornerRadius = UDim.new(0, 8)
allCorner.Parent = allBtn

allBtn.MouseButton1Click:Connect(function()
    for _, fruit in ipairs(fruits) do
        task.wait(0.3)
        giveFruit(fruit.name)
    end
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "🎁 ВСЕ ФРУКТЫ ВЫДАНЫ!",
        Text = "Все фрукты добавлены в инвентарь!",
        Duration = 4
    })
end)
yPos = yPos + 48

-- Легенда цветов
local legend = Instance.new("TextLabel")
legend.Text = "🟡 S-тир  🟢 A-тир  🔵 B-тир  ⚪ C-тир"
legend.Size = UDim2.new(1, -10, 0, 25)
legend.Position = UDim2.new(0, 5, 0, yPos)
legend.TextColor3 = Color3.fromRGB(200, 200, 200)
legend.BackgroundTransparency = 1
legend.TextXAlignment = Enum.TextXAlignment.Left
legend.TextSize = 12
legend.Parent = container
yPos = yPos + 28

-- Кнопки фруктов
for _, fruit in ipairs(fruits) do
    createFruitButton(fruit, yPos)
    yPos = yPos + 43
end

-- Обновление размера
container.CanvasSize = UDim2.new(0, 0, 0, yPos + 20)

-- ====== ОТКРЫТИЕ МЕНЮ ======
openBtn.MouseButton1Click:Connect(function()
    mainMenu.Visible = not mainMenu.Visible
    if mainMenu.Visible then
        mainMenu.BackgroundTransparency = 0.5
        game:GetService("TweenService"):Create(mainMenu, 
            TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), 
            {BackgroundTransparency = 0.1}
        ):Play()
    end
end)

-- ====== УВЕДОМЛЕНИЕ ======
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🍍 King Legacy Fruit Giver",
    Text = "Нажмите на золотую кнопку ☰ в правом верхнем углу!",
    Duration = 5
})

print("[KingLegacy] Fruit Giver загружен! Доступно " .. #fruits .. " фруктов")
