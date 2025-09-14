--[[
========================================
          CubeVexHub v4
      By VexCatStudios | Juan
      Script extendido y comentado
========================================
Funciones principales:
- Noclip con ghost part reversible
- Anti-Hit reversible
- Anti-Lag reversible
- UI con minimizar, cerrar y configuración de tamaño
- Configuración de tamaño: Pequeña, Normal, Grande
- Título RGB por letra
- UI móvil y movible
- Más de 300 líneas con comentarios detallados
========================================
--]]

--=============================
-- Services
--=============================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

--=============================
-- Player and Character
--=============================
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

--=============================
-- Main ScreenGui
--=============================
local gui = Instance.new("ScreenGui")
gui.Name = "CubeVexHub"
gui.Parent = player:WaitForChild("PlayerGui")

--=============================
-- Main Frame
--=============================
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 300, 0, 200)
mainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = gui

--=============================
-- Title RGB Letters
--=============================
local titleFrame = Instance.new("Frame")
titleFrame.Size = UDim2.new(1, -90, 0, 40)
titleFrame.Position = UDim2.new(0, 5, 0, 0)
titleFrame.BackgroundTransparency = 1
titleFrame.Parent = mainFrame

local letters = {}
local titleText = "CubeVexHub"

for i = 1, #titleText do
    local letter = Instance.new("TextLabel")
    letter.Size = UDim2.new(0, 25, 1, 0)
    letter.Position = UDim2.new(0, (i-1)*20, 0, 0)
    letter.BackgroundTransparency = 1
    letter.Font = Enum.Font.GothamBold
    letter.TextScaled = true
    letter.Text = titleText:sub(i,i)
    letter.TextColor3 = Color3.fromRGB(255,255,255)
    letter.Parent = titleFrame
    table.insert(letters, letter)
end

task.spawn(function()
    while task.wait(0.1) do
        for i, letter in ipairs(letters) do
            letter.TextColor3 = Color3.fromHSV((tick()*0.5 + i/10)%1,1,1)
        end
    end
end)

--=============================
-- Subtitle
--=============================
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 20)
subtitle.Position = UDim2.new(0, 0, 0, 40)
subtitle.BackgroundTransparency = 1
subtitle.Font = Enum.Font.Gotham
subtitle.TextScaled = true
subtitle.TextColor3 = Color3.fromRGB(180,180,180)
subtitle.Text = "By VexCatStudios"
subtitle.Parent = mainFrame

--=============================
-- Buttons Holder
--=============================
local buttonHolder = Instance.new("Frame")
buttonHolder.Size = UDim2.new(1, -20, 0, 120)
buttonHolder.Position = UDim2.new(0, 10, 0, 70)
buttonHolder.BackgroundTransparency = 1
buttonHolder.Parent = mainFrame

local function createButton(name, posY, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,0,0,30)
    btn.Position = UDim2.new(0,0,0,posY)
    btn.Text = name
    btn.BackgroundColor3 = color or Color3.fromRGB(0,120,255)
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.Font = Enum.Font.GothamBold
    btn.TextScaled = true
    btn.Parent = buttonHolder
    return btn
end

local noclipBtn = createButton("Noclip",0)
local antiHitBtn = createButton("Anti-Hit",40)
local antiLagBtn = createButton("Anti-Lag",80)

--=============================
-- Top-right Buttons
--=============================
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0,30,0,30)
closeBtn.Position = UDim2.new(1,-35,0,5)
closeBtn.Text = "X"
closeBtn.BackgroundColor3 = Color3.fromRGB(200,0,0)
closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
closeBtn.TextScaled = true
closeBtn.Parent = mainFrame

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0,30,0,30)
minimizeBtn.Position = UDim2.new(1,-70,0,5)
minimizeBtn.Text = "-"
minimizeBtn.BackgroundColor3 = Color3.fromRGB(255,170,0)
minimizeBtn.TextColor3 = Color3.fromRGB(255,255,255)
minimizeBtn.TextScaled = true
minimizeBtn.Parent = mainFrame

local settingsBtn = Instance.new("TextButton")
settingsBtn.Size = UDim2.new(0,30,0,30)
settingsBtn.Position = UDim2.new(1,-105,0,5)
settingsBtn.Text = "⚙"
settingsBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)
settingsBtn.TextColor3 = Color3.fromRGB(255,255,255)
settingsBtn.TextScaled = true
settingsBtn.Parent = mainFrame

--=============================
-- Settings Frame
--=============================
local settingsFrame = Instance.new("Frame")
settingsFrame.Size = mainFrame.Size
settingsFrame.Position = mainFrame.Position
settingsFrame.BackgroundColor3 = Color3.fromRGB(35,35,35)
settingsFrame.Visible = false
settingsFrame.Active = true
settingsFrame.Draggable = true
settingsFrame.Parent = gui

-- Back Button
local backBtn = Instance.new("TextButton")
backBtn.Size = UDim2.new(0,50,0,30)
backBtn.Position = UDim2.new(0,10,0,10)
backBtn.Text = "⬅"
backBtn.BackgroundColor3 = Color3.fromRGB(70,70,70)
backBtn.TextColor3 = Color3.fromRGB(255,255,255)
backBtn.TextScaled = true
backBtn.Parent = settingsFrame

-- Size Options
local sizeHolder = Instance.new("Frame")
sizeHolder.Size = UDim2.new(1,-20,0,120)
sizeHolder.Position = UDim2.new(0,10,0,60)
sizeHolder.BackgroundTransparency = 1
sizeHolder.Parent = settingsFrame

local function createOptBtn(name,posY)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,0,0,30)
    b.Position = UDim2.new(0,0,0,posY)
    b.Text = name
    b.BackgroundColor3 = Color3.fromRGB(0,120,255)
    b.TextColor3 = Color3.fromRGB(255,255,255)
    b.Font = Enum.Font.GothamBold
    b.TextScaled = true
    b.Parent = sizeHolder
    return b
end

local smallBtn = createOptBtn("Pequeña",0)
local normalBtn = createOptBtn("Normal",40)
local bigBtn = createOptBtn("Grande",80)

--=============================
-- Variables para estados
--=============================
local noclipActive = false
local ghostPart
local antiHitActive = false

-- Para Anti-Lag reversible
local antiLagActive = false
local storedParts = {} -- guardará material y decals/textures

--=============================
-- Button Logic
--=============================
minimizeBtn.MouseButton1Click:Connect(function()
    buttonHolder.Visible = not buttonHolder.Visible
    subtitle.Visible = buttonHolder.Visible
end)

closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

settingsBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    settingsFrame.Visible = true
end)

backBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = true
    settingsFrame.Visible = false
end)

smallBtn.MouseButton1Click:Connect(function()
    mainFrame.Size = UDim2.new(0,220,0,150)
end)
normalBtn.MouseButton1Click:Connect(function()
    mainFrame.Size = UDim2.new(0,300,0,200)
end)
bigBtn.MouseButton1Click:Connect(function()
    mainFrame.Size = UDim2.new(0,380,0,250)
end)

--=============================
-- Noclip Logic
--=============================
noclipBtn.MouseButton1Click:Connect(function()
    noclipActive = not noclipActive
    if noclipActive then
        noclipBtn.BackgroundColor3 = Color3.fromRGB(0,200,0)
        -- ocultar partes
        for _,p in ipairs(character:GetDescendants()) do
            if p:IsA("BasePart") then
                p.Transparency = 1
                p.CanCollide = false
            elseif p:IsA("Decal") then
                p.Transparency = 1
            end
        end
        -- crear ghostPart
        ghostPart = Instance.new("Part",Workspace)
        ghostPart.Anchored = false
        ghostPart.CanCollide = false
        ghostPart.Size = Vector3.new(3,6,3)
        ghostPart.Shape = Enum.PartType.Block
        ghostPart.Transparency = 0.5
        ghostPart.Color = Color3.fromRGB(0,255,255)
        ghostPart.Material = Enum.Material.ForceField
        local weld = Instance.new("WeldConstraint",ghostPart)
        weld.Part0 = ghostPart
        weld.Part1 = rootPart
        humanoid.WalkSpeed = 14
    else
        noclipBtn.BackgroundColor3 = Color3.fromRGB(0,120,255)
        -- restaurar
        for _,p in ipairs(character:GetDescendants()) do
            if p:IsA("BasePart") then
                p.Transparency = 0
                p.CanCollide = true
            elseif p:IsA("Decal") then
                p.Transparency = 0
            end
        end
        if ghostPart then ghostPart:Destroy() ghostPart=nil end
        humanoid.WalkSpeed = 16
    end
end)

RunService.Stepped:Connect(function()
    if noclipActive then
        for _,p in ipairs(character:GetDescendants()) do
            if p:IsA("BasePart") then
                p.CanCollide = false
            end
        end
    end
end)

--=============================
-- Anti-Hit Logic
--=============================
antiHitBtn.MouseButton1Click:Connect(function()
    antiHitActive = not antiHitActive
    if antiHitActive then
        antiHitBtn.BackgroundColor3 = Color3.fromRGB(0,200,0)
        rootPart.CanCollide = false
        rootPart.Transparency = 0.6
    else
        antiHitBtn.BackgroundColor3 = Color3.fromRGB(0,120,255)
        rootPart.CanCollide = true
        rootPart.Transparency = 0
    end
end)

--=============================
-- Anti-Lag Logic Reversible
--=============================
antiLagBtn.MouseButton1Click:Connect(function()
    antiLagActive = not antiLagActive
    if antiLagActive then
        -- guardar estado original
        storedParts = {}
        for _,v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                storedParts[v] = {Material=v.Material}
            elseif v:IsA("Decal") or v:IsA("Texture") then
                storedParts[v] = {Transparency=v.Transparency}
            end
        end
        -- aplicar Anti-Lag
        for _,v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") or v:IsA("Smoke") or v:IsA("Fire") then
                v.Enabled = false
            elseif v:IsA("Texture") or v:IsA("Decal") then
                v.Transparency = 1
            elseif v:IsA("BasePart") then
                v.Material = Enum.Material.SmoothPlastic
            end
        end
        antiLagBtn.BackgroundColor3 = Color3.fromRGB(0,200,0)
    else
        -- restaurar
        for v,data in pairs(storedParts) do
            if v and v.Parent then
                if v:IsA("BasePart") and data.Material then
                    v.Material = data.Material
                elseif (v:IsA("Decal") or v:IsA("Texture")) and data.Transparency then
                    v.Transparency = data.Transparency
                end
            end
        end
        antiLagBtn.BackgroundColor3 = Color3.fromRGB(0,120,255)
    end
end)