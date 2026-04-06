-- =========================================
-- MYRSICK SPEED - FIXED REAL VERSION
-- =========================================
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer

-- ========================
-- ESPERAR TODO BIEN (CLAVE)
-- ========================
repeat task.wait() until game:IsLoaded()
repeat task.wait() until player
repeat task.wait() until player:FindFirstChild("PlayerGui")
repeat task.wait() until player.Character

local playerGui = player:WaitForChild("PlayerGui")

-- ========================
-- INTRO (AHORA SÍ SALE)
-- ========================
local function intro()
    local gui = Instance.new("ScreenGui")
    gui.Name = "MyrsickSpeed"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 999999
    gui.Parent = playerGui

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1,0,1,0)
    bg.BackgroundColor3 = Color3.new(0,0,0)
    bg.BackgroundTransparency = 0.2
    bg.BorderSizePixel = 0
    bg.Parent = gui

    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(0,700,0,120)
    text.Position = UDim2.new(0.5,-350,0.5,-60)
    text.BackgroundTransparency = 1
    text.Text = "MYRSICK SPEED"
    text.Font = Enum.Font.GothamBlack
    text.TextSize = 90
    text.TextColor3 = Color3.fromRGB(255,0,0)
    text.TextStrokeTransparency = 0.5
    text.TextTransparency = 1
    text.Parent = gui

    -- Fade IN
    TweenService:Create(text, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
    task.wait(0.6)

    -- Fade OUT
    TweenService:Create(text, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
    TweenService:Create(bg, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()

    task.wait(0.4)
    gui:Destroy()
end

-- ========================
-- OPTIMIZACIÓN REAL (DESPUÉS DEL SPAWN)
-- ========================
local function optimize()
    -- Lighting
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9

        for _,v in pairs(Lighting:GetChildren()) do
            if v:IsA("PostEffect") or v:IsA("BloomEffect") or v:IsA("BlurEffect")
            or v:IsA("ColorCorrectionEffect") or v:IsA("SunRaysEffect")
            or v:IsA("DepthOfFieldEffect") then
                v.Enabled = false
            end
        end
    end)

    -- Efectos pesados (sin romper mapa)
    for _,v in pairs(workspace:GetDescendants()) do
        pcall(function()
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") then
                v.Enabled = false
            elseif v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
                v.Enabled = false
            end
        end)
    end

    -- Agua
    pcall(function()
        if workspace:FindFirstChild("Terrain") then
            workspace.Terrain.WaterWaveSize = 0
            workspace.Terrain.WaterWaveSpeed = 0
            workspace.Terrain.WaterReflectance = 0
        end
    end)
end

-- ========================
-- BORRAR LOADING FAKE
-- ========================
task.spawn(function()
    while task.wait(0.2) do
        for _, gui in pairs(playerGui:GetChildren()) do
            if gui:IsA("ScreenGui") and gui.Name ~= "MyrsickSpeed" then
                local n = gui.Name:lower()
                if n:match("loading") or n:match("intro") then
                    pcall(function() gui:Destroy() end)
                end
            end
        end
    end
end)

-- ========================
-- EJECUCIÓN CORRECTA
-- ========================
task.delay(0.5, intro)     -- asegura que SÍ se vea
task.delay(1, optimize)    -- optimiza cuando ya sirve
