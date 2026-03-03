-- Full working script - N7GHTSWARE FPS DEVOUR
task.wait(1)

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Backpack = LocalPlayer:WaitForChild("Backpack")

-- Remove old UI
local old = game.CoreGui:FindFirstChild("HypeOnUI")  -- MUDADO PARA HypeOnUI
if old then
    old:Destroy()
end

-- FPS BOOST
Lighting.GlobalShadows = false
Lighting.EnvironmentDiffuseScale = 0
Lighting.EnvironmentSpecularScale = 0

for _, v in ipairs(Lighting:GetChildren()) do
    if v:IsA("PostEffect") then
        v.Enabled = false
    end
end

for _, v in ipairs(workspace:GetDescendants()) do
    if v:IsA("ParticleEmitter") then
        v.Enabled = false
    end
end

-- CHARACTER CLEAN 
local function cleanCharacter(char)
    if char == LocalPlayer.Character then return end
    for _, a in ipairs(char:GetChildren()) do
        if a:IsA("Accessory") then
            a:Destroy()
        end
    end
    char.ChildAdded:Connect(function(c)
        if c:IsA("Accessory") then
            c:Destroy()
        end
    end)
end

for _, h in ipairs(workspace:GetDescendants()) do
    if h:IsA("Humanoid") then
        cleanCharacter(h.Parent)
    end
end

workspace.DescendantAdded:Connect(function(d)
    if d:IsA("Humanoid") then
        task.wait(0.1)
        cleanCharacter(d.Parent)
    end
end)

-- GUI 
local gui = Instance.new("ScreenGui")
gui.Name = "HypeOnUI"  -- MUDADO PARA HypeOnUI
gui.Parent = game.CoreGui
gui.ResetOnSpawn = false

local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.new(0, 250, 0, 145)  -- AUMENTEI UM POUCO PRA CABER O TIKTOK
main.Position = UDim2.new(0.5, -125, 0.5, -72)
main.BackgroundColor3 = Color3.fromRGB(5, 10, 35) -- azul muy oscuro, realista
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true

local mainCorner = Instance.new("UICorner", main)
mainCorner.CornerRadius = UDim.new(0, 18)

-- Borde azul fuerte pero sutil
local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 2.5
stroke.Color = Color3.fromRGB(0, 110, 255)
stroke.Transparency = 0.25
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- Fondo galaxy sutil
local bgImage = Instance.new("ImageLabel")
bgImage.Parent = main
bgImage.Size = UDim2.new(1, 0, 1, 0)
bgImage.Position = UDim2.new(0, 0, 0, 0)
bgImage.BackgroundTransparency = 1
bgImage.Image = "rbxassetid://6071579801" -- patrÃ³n clÃ¡sico de estrellas/polvo
bgImage.ImageTransparency = 0.82
bgImage.ScaleType = Enum.ScaleType.Tile
bgImage.TileSize = UDim2.new(0, 512, 0, 512)

-- Capa extra de partÃ­culas suaves
local dust = Instance.new("ImageLabel")
dust.Parent = main
dust.Size = UDim2.new(1, 20, 1, 20)
dust.Position = UDim2.new(0, -10, 0, -10)
dust.BackgroundTransparency = 1
dust.Image = "rbxassetid://361554425" -- textura de ruido/partÃ­culas finas
dust.ImageTransparency = 0.88
dust.ScaleType = Enum.ScaleType.Slice
dust.SliceCenter = Rect.new(128, 128, 128, 128)

-- Main title - MUDADO PARA HypeOn 💫
local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.new(1, -20, 0, 30)
title.Position = UDim2.new(0, 10, 0, 4)
title.BackgroundTransparency = 1
title.Text = "HypeOn 💫"
title.Font = Enum.Font.GothamBlack
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(80, 170, 255)
title.TextStrokeTransparency = 0.6
title.TextStrokeColor3 = Color3.fromRGB(0, 60, 180)
title.TextXAlignment = Enum.TextXAlignment.Center
title.TextYAlignment = Enum.TextYAlignment.Center

-- TikTok small text - MUDADO PARA @HypeOn2026
local tiktok = Instance.new("TextLabel")
tiktok.Parent = main
tiktok.Size = UDim2.new(1, -16, 0, 14)
tiktok.Position = UDim2.new(0, 8, 0, 36)
tiktok.BackgroundTransparency = 1
tiktok.Text = "TikTok: @HypeOn2026 📲"
tiktok.Font = Enum.Font.Gotham
tiktok.TextSize = 12
tiktok.TextColor3 = Color3.fromRGB(160, 200, 255)
tiktok.TextXAlignment = Enum.TextXAlignment.Center
tiktok.TextYAlignment = Enum.TextYAlignment.Center

-- Button
local button = Instance.new("TextButton")
button.Parent = main
button.Size = UDim2.new(1, -40, 0, 44)
button.Position = UDim2.new(0, 20, 0, 54)
button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
button.Text = "Devour"
button.Font = Enum.Font.GothamBold
button.TextSize = 18
button.TextColor3 = Color3.fromRGB(0, 140, 220)
button.BorderSizePixel = 0
button.AutoButtonColor = true

local btnCorner = Instance.new("UICorner", button)
btnCorner.CornerRadius = UDim.new(0, 16)

-- Discord text - MUDADO PARA O NOVO LINK
local discord = Instance.new("TextLabel")
discord.Parent = main
discord.Size = UDim2.new(1, 0, 0, 20)
discord.Position = UDim2.new(0, 0, 1, -22)
discord.BackgroundTransparency = 1
discord.Text = "discord.gg/FtejqjMu"
discord.Font = Enum.Font.Gotham
discord.TextSize = 12
discord.TextColor3 = Color3.fromRGB(160, 200, 255)
discord.TextXAlignment = Enum.TextXAlignment.Center

-- BUTTON LOGIC (NÃO MEXI)
local originalText = "Devour"

button.MouseButton1Click:Connect(function()
    button.Text = "WORKING"
    button.AutoButtonColor = false

    local char = LocalPlayer.Character
    if not char then
        button.Text = "ERROR"
        task.wait(1)
        button.Text = originalText
        button.AutoButtonColor = true
        return
    end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    local tool = Backpack:FindFirstChild("Quantum Cloner")

    if not humanoid or not tool then
        button.Text = "ERROR"
        task.wait(1)
        button.Text = originalText
        button.AutoButtonColor = true
        return
    end

    humanoid:EquipTool(tool)
    task.wait(0.1)

    for _, t in ipairs(Backpack:GetChildren()) do
        if t:IsA("Tool") then
            t.Parent = char
        end
    end

    task.wait(0.1)
    tool:Activate()

    task.delay(0.6, function()
        button.Text = originalText
        button.AutoButtonColor = true
    end)
end)
