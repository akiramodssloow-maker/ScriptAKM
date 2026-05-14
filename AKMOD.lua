--[[ 
    AKIRA RIVALS V69 - ULTRA EDITION 💎
    - ESP: 3D Box Render (Lobby + Arena)
    - AIMBOT: Magnetismo Pro con Smooth Lerp
    - BYPASS: Total Ugc & R15 UpperTorso
]]

local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

-- Carga Segura de Rayfield
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

_G.Config = {
    Aimbot = false,
    MagnetForce = 0.6,
    FOV = 200,
    ESP3D = false,
    EspColor = Color3.fromRGB(255, 0, 0),
    SpeedActive = false,
    SpeedMult = 2,
    FlyActive = false,
    FlySpd = 70
}

local Window = Rayfield:CreateWindow({
    Name = "AKIRA RIVALS V69 | ULTRA 💎",
    LoadingTitle = "Inyectando Protocolos 3D...",
    LoadingSubtitle = "Bypass R15 & Ugc Active"
})

-- PESTAÑAS
local Tab1 = Window:CreateTab("🎯 Combate")
local Tab2 = Window:CreateTab("🚀 Movimiento")
local Tab3 = Window:CreateTab("👁️ Visuales")

-- SECCIÓN COMBATE
Tab1:CreateSection("Configuración de Imán")
Tab1:CreateToggle({
    Name = "Aimbot Magnético",
    CurrentValue = false,
    Callback = function(v) _G.Config.Aimbot = v end
})

Tab1:CreateSlider({
    Name = "Fuerza del Imán",
    Range = {0.1, 1},
    Increment = 0.1,
    CurrentValue = 0.6,
    Callback = function(v) _G.Config.MagnetForce = v end
})

Tab1:CreateSlider({
    Name = "Radio FOV",
    Range = {50, 800},
    Increment = 10,
    CurrentValue = 200,
    Callback = function(v) _G.Config.FOV = v end
})

-- SECCIÓN MOVIMIENTO
Tab2:CreateSection("Bypass de Velocidad")
Tab2:CreateToggle({
    Name = "CFrame Speed",
    CurrentValue = false,
    Callback = function(v) _G.Config.SpeedActive = v end
})

Tab2:CreateSlider({
    Name = "Multiplicador",
    Range = {1, 10},
    Increment = 1,
    CurrentValue = 2,
    Callback = function(v) _G.Config.SpeedMult = v end
})

Tab2:CreateSection("Vuelo [E]")
Tab2:CreateToggle({
    Name = "Admin Fly",
    CurrentValue = false,
    Callback = function(v) _G.Config.FlyActive = v end
})

-- SECCIÓN VISUALES (ESP 3D)
Tab3:CreateSection("Renderizado Avanzado")
Tab3:CreateToggle({
    Name = "Activar ESP 3D Boxes",
    CurrentValue = false,
    Callback = function(v) _G.Config.ESP3D = v end
})

-- FUNCIONES DE APOYO
local function GetBodyPart(char)
    return char:FindFirstChild("UpperTorso") or char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head")
end

local function GetTarget()
    local target, closest = nil, _G.Config.FOV
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= lp and v.Character then
            local p = GetBodyPart(v.Character)
            local hum = v.Character:FindFirstChildOfClass("Humanoid")
            if p and hum and hum.Health > 0 then
                local pos, vis = Camera:WorldToViewportPoint(p.Position)
                if vis then
                    local mag = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                    if mag < closest then target = p; closest = mag end
                end
            end
        end
    end
    return target
end

-- MOTOR ESP 3D
local function Apply3DESP(p)
    local lines = {}
    for i=1, 12 do 
        lines[i] = Drawing.new("Line")
        lines[i].Color = _G.Config.EspColor
        lines[i].Thickness = 1.5
        lines[i].Visible = false
    end

    RunService.RenderStepped:Connect(function()
        if _G.Config.ESP3D and p.Character and GetBodyPart(p.Character) then
            local part = GetBodyPart(p.Character)
            local pos, vis = Camera:WorldToViewportPoint(part.Position)
            
            if vis then
                local cf = part.CFrame
                local s = Vector3.new(2, 3, 1.5)
                local p3d = {
                    Camera:WorldToViewportPoint((cf * CFrame.new(s.X, s.Y, s.Z)).Position),
                    Camera:WorldToViewportPoint((cf * CFrame.new(-s.X, s.Y, s.Z)).Position),
                    Camera:WorldToViewportPoint((cf * CFrame.new(-s.X, -s.Y, s.Z)).Position),
                    Camera:WorldToViewportPoint((cf * CFrame.new(s.X, -s.Y, s.Z)).Position),
                    Camera:WorldToViewportPoint((cf * CFrame.new(s.X, s.Y, -s.Z)).Position),
                    Camera:WorldToViewportPoint((cf * CFrame.new(-s.X, s.Y, -s.Z)).Position),
                    Camera:WorldToViewportPoint((cf * CFrame.new(-s.X, -s.Y, -s.Z)).Position),
                    Camera:WorldToViewportPoint((cf * CFrame.new(s.X, -s.Y, -s.Z)).Position)
                }
                local con = {{1,2},{2,3},{3,4},{4,1},{5,6},{6,7},{7,8},{8,5},{1,5},{2,6},{3,7},{4,8}}
                for i, c in pairs(con) do
                    lines[i].Visible = true
                    lines[i].From = Vector2.new(p3d[c[1]].X, p3d[c[1]].Y)
                    lines[i].To = Vector2.new(p3d[c[2]].X, p3d[c[2]].Y)
                end
            else for i=1, 12 do lines[i].Visible = false end end
        else 
            for i=1, 12 do lines[i].Visible = false end 
            if not p.Parent then for i=1, 12 do lines[i]:Destroy() end end
        end
    end)
end

-- BUCLE MAESTRO
local FOVCircle = Drawing.new("Circle")
FOVCircle.Color = Color3.fromRGB(0, 255, 150)
FOVCircle.Thickness = 1

local bv, bg
RunService.RenderStepped:Connect(function()
    FOVCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    FOVCircle.Radius = _G.Config.FOV
    FOVCircle.Visible = _G.Config.Aimbot

    local char = lp.Character
    local root = char and GetBodyPart(char)
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    -- Aimbot
    if _G.Config.Aimbot then
        local t = GetTarget()
        if t then Camera.CFrame = Camera.CFrame:Lerp(CFrame.lookAt(Camera.CFrame.Position, t.Position), _G.Config.MagnetForce/4) end
    end

    -- Speed
    if _G.Config.SpeedActive and root and hum and hum.MoveDirection.Magnitude > 0 then
        root.Parent.PrimaryPart.CFrame = root.Parent.PrimaryPart.CFrame + (hum.MoveDirection * (_G.Config.SpeedMult / 10))
    end

    -- Fly (Simplificado para estabilidad)
    if _G.Config.FlyActive and root then
        if not bv then
            bv = Instance.new("BodyVelocity", root); bv.MaxForce = Vector3.new(9e9,9e9,9e9)
            bg = Instance.new("BodyGyro", root); bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
        end
        local d = Vector3.new(0,0,0)
        if UIS:IsKeyDown(Enum.KeyCode.W) then d = d + Camera.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then d = d - Camera.CFrame.LookVector end
        bv.Velocity = d * _G.Config.FlySpd
        bg.CFrame = Camera.CFrame
    elseif bv then bv:Destroy(); bg:Destroy(); bv = nil; bg = nil end
end)

-- Inicializar ESP
for _, p in pairs(Players:GetPlayers()) do if p ~= lp then Apply3DESP(p) end end
Players.PlayerAdded:Connect(function(p) Apply3DESP(p) end)
UIS.InputBegan:Connect(function(i, g) if not g and i.KeyCode == Enum.KeyCode.E then _G.Config.FlyActive = not _G.Config.FlyActive end end)

Rayfield:Notify({Title = "AKIRA V69 ULTRA", Content = "ESP 3D y Bypass Ugc activos.", Duration = 5})