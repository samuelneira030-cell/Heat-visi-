-- HEAT VISION PARA MOBILE (versión mejorada)
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
if not player then return end

-- Crear ScreenGui en PlayerGui (más compatible que CoreGui)
local playerGui = player:WaitForChild("PlayerGui")
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HeatVisionGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

local Boton = Instance.new("TextButton")
Boton.Size = UDim2.new(0, 150, 0, 60)
Boton.Position = UDim2.new(0.05, 0, 0.75, 0)
Boton.Text = "HEAT VISIÓN"
Boton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
Boton.TextColor3 = Color3.new(1,1,1)
Boton.TextScaled = true
Boton.BorderSizePixel = 0
Boton.BackgroundTransparency = 0.2
Boton.Parent = ScreenGui

-- Variables
local activado = false
local char = player.Character or player.CharacterAdded:Wait()

-- Función de helper para (re)colocar el sonido en la cabeza
local sonido
local function attachSoundToHead()
    if sonido then
        sonido:Destroy()
        sonido = nil
    end
    char = player.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end
    sonido = Instance.new("Sound")
    sonido.Name = "HeatSound"
    sonido.SoundId = "rbxassetid://6345938002" -- sonido láser
    sonido.Volume = 2
    sonido.Looped = false
    sonido.Parent = head
end

-- Llamar al inicio
attachSoundToHead()

-- Reconectar en respawn
player.CharacterAdded:Connect(function(newChar)
    char = newChar
    -- pequeño delay para que Head exista
    newChar:WaitForChild("Head", 5)
    attachSoundToHead()
end)

-- Crear/Eliminar efectos de postprocesado locales
local function enableHeatEffects()
    -- ColorCorrection
    if not Lighting:FindFirstChild("HeatColorCorrection") then
        local cc = Instance.new("ColorCorrectionEffect")
        cc.Name = "HeatColorCorrection"
        cc.TintColor = Color3.fromRGB(255, 150, 50) -- tono cálido
        cc.Contrast = 0.1
        cc.Saturation = -0.4
        cc.Parent = Lighting
    end

    -- Blur
    if not Lighting:FindFirstChild("HeatBlur") then
        local blur = Instance.new("BlurEffect")
        blur.Name = "HeatBlur"
        blur.Size = 6
        blur.Parent = Lighting
    end

    -- Bloom (opcional para realzar)
    if not Lighting:FindFirstChild("HeatBloom") then
        local bloom = Instance.new("BloomEffect")
        bloom.Name = "HeatBloom"
        bloom.Intensity = 1
        bloom.Threshold = 0.6
        bloom.Size = 24
        bloom.Parent = Lighting
    end
end

local function disableHeatEffects()
    for _, name in ipairs({"HeatColorCorrection", "HeatBlur", "HeatBloom"}) do
        local obj = Lighting:FindFirstChild(name)
        if obj then obj:Destroy() end
    end
end

-- Toggle cuando se pulse el botón (Activated compatible con móvil)
Boton.Activated:Connect(function()
    activado = not activado
    if activado then
        Boton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        Boton.Text = "HEAT ON"
        enableHeatEffects()
        if sonido then
            pcall(function() sonido:Play() end)
        end
    else
        Boton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        Boton.Text = "HEAT VISIÓN"
        disableHeatEffects()
        if sonido then
            pcall(function() sonido:Play() end) -- sonido al apagar (opcional)
        end
    end
end)

-- Limpieza al salir si quieres
player.AncestryChanged:Connect(function()
    if not player:IsDescendantOf(game) then
        disableHeatEffects()
    end
end)
