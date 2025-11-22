-- HEAT VISION REALISTA (DELTA – MÓVIL)
-- Dos rayos, daño, sonido, apunta donde MIRA el personaje

-- Crear botón
local gui = Instance.new("ScreenGui", game.Players.LocalPlayer:WaitForChild("PlayerGui"))
local btn = Instance.new("TextButton", gui)

btn.Size = UDim2.new(0,160,0,60)
btn.Position = UDim2.new(0.05,0,0.75,0)
btn.BackgroundColor3 = Color3.fromRGB(255,0,0)
btn.TextColor3 = Color3.new(1,1,1)
btn.TextScaled = true
btn.BorderSizePixel = 0
btn.Text = "HEAT VISIÓN"

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local head = char:WaitForChild("Head")

local activado = false

-- Sonido
local sonido = Instance.new("Sound", head)
sonido.SoundId = "rbxassetid://6345938002" -- láser
sonido.Volume = 1
sonido.Looped = true

-- Crear attachments para los ojos
local ojoI = Instance.new("Attachment", head)
ojoI.Position = Vector3.new(-0.18, 0.15, -0.55)

local ojoD = Instance.new("Attachment", head)
ojoD.Position = Vector3.new(0.18, 0.15, -0.55)

-- Crear attachments de destino
local destI = Instance.new("Attachment", workspace.Terrain)
local destD = Instance.new("Attachment", workspace.Terrain)

-- Crear beams
local function crearBeam(att0, att1)
    local b = Instance.new("Beam")
    b.Attachment0 = att0
    b.Attachment1 = att1
    b.Color = ColorSequence.new(Color3.fromRGB(255,0,0))
    b.FaceCamera = true
    b.LightEmission = 1
    b.Width0 = 0.18
    b.Width1 = 0.18
    b.Parent = head
    return b
end

local beamI = crearBeam(ojoI, destI)
local beamD = crearBeam(ojoD, destD)
beamI.Enabled = false
beamD.Enabled = false

-- Daño
local function aplicarDaño(part)
    if part and part.Parent and part.Parent:FindFirstChild("Humanoid") then
        part.Parent.Humanoid:TakeDamage(3)
    end
end

-- Actualizar dirección del rayo
local function actualizarRayos()
    while activado do
        task.wait()

        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then continue end

        local camLook = workspace.CurrentCamera.CFrame.LookVector
        local origen = head.Position
        local direccion = camLook * 200

        local r = RaycastParams.new()
        r.FilterType = Enum.RaycastFilterType.Blacklist
        r.FilterDescendantsInstances = {char}

        local res = workspace:Raycast(origen, direccion, r)

        if res then
            destI.WorldPosition = res.Position
            destD.WorldPosition = res.Position
            aplicarDaño(res.Instance)
        else
            destI.WorldPosition = origen + direccion
            destD.WorldPosition = origen + direccion
        end
    end
end

-- Botón
btn.MouseButton1Click:Connect(function()
    activado = not activado

    if activado then
        btn.Text = "APAGAR"
        btn.BackgroundColor3 = Color3.fromRGB(0,170,0)

        beamI.Enabled = true
        beamD.Enabled = true

        sonido:Play()

        task.spawn(actualizarRayos)

    else
        btn.Text = "HEAT VISIÓN"
        btn.BackgroundColor3 = Color3.fromRGB(255,0,0)

        beamI.Enabled = false
        beamD.Enabled = false

        sonido:Stop()
    end
end)
