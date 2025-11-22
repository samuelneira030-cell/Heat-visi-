-- HEAT VISION PARA MOBILE (DELTA)

-- Crear botón en pantalla
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Boton = Instance.new("TextButton", ScreenGui)

Boton.Size = UDim2.new(0, 150, 0, 60)
Boton.Position = UDim2.new(0.05, 0, 0.75, 0)
Boton.Text = "HEAT VISIÓN"
Boton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
Boton.TextColor3 = Color3.new(1,1,1)
Boton.TextScaled = true
Boton.BorderSizePixel = 0
Boton.BackgroundTransparency = 0.2

-- Variables
local activado = false
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local head = char:WaitForChild("Head")

-- Sonido
local sonido = Instance.new("Sound", head)
sonido.SoundId = "rbxassetid://6345938002" -- sonido láser
sonido.Volume = 2
