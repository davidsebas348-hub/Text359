repeat task.wait() until game:IsLoaded()

--------------------------------------------------
-- ANTI DOBLE EJECUCIÓN
--------------------------------------------------
if getgenv().AUTOFARMWINS_GUI then return end
getgenv().AUTOFARMWINS_GUI = true

--------------------------------------------------
-- SERVICIOS
--------------------------------------------------
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")

local player = Players.LocalPlayer

--------------------------------------------------
-- PERSISTENCIA (NO SE BORRA AL TELEPORT)
--------------------------------------------------
getgenv().AFW_DATA = getgenv().AFW_DATA or {
    startTime = os.time(),
    startEscapes = 0
}

local DATA = getgenv().AFW_DATA

-- auto execute al teleport
if queue_on_teleport then
    queue_on_teleport(game:HttpGet(
        "https://raw.githubusercontent.com/davidsebas348-hub/Text359/refs/heads/main/Text359.lua"
    ))
end

--------------------------------------------------
-- OBTENER ESCAPES
--------------------------------------------------
local function getEscapes()
    local ls = player:FindFirstChild("leaderstats")
    if ls then
        local stat = ls:FindFirstChild("Escapes")
        if stat then
            return stat.Value
        end
    end
    return 0
end

-- guardar escapes iniciales una sola vez
if DATA.startEscapes == 0 then
    DATA.startEscapes = getEscapes()
end

--------------------------------------------------
-- CREAR GUI
--------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "AUTO_FARM_WINS_GUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,300,0,260)
frame.Position = UDim2.new(0.35,0,0.25,0)
frame.BackgroundColor3 = Color3.fromRGB(120,220,255)
frame.BackgroundTransparency = 0.6
frame.Active = true
frame.Draggable = true
frame.Parent = gui

--------------------------------------------------
-- TITULO
--------------------------------------------------
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,35)
title.BackgroundTransparency = 1
title.Text = "AUTO FARM WINS"
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.new(1,1,1)
title.Parent = frame

--------------------------------------------------
-- FUNCION CREAR BOTONES
--------------------------------------------------
local function makeButton(y,color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-20,0,35)
    b.Position = UDim2.new(0,10,0,y)
    b.BackgroundColor3 = color
    b.TextScaled = true
    b.Font = Enum.Font.GothamBold
    b.TextColor3 = Color3.new(1,1,1)
    b.Parent = frame
    return b
end

--------------------------------------------------
-- BOTONES
--------------------------------------------------
local btnEscapesTotal = makeButton(45, Color3.fromRGB(0,40,120)) -- azul oscuro
local btnEscapesGui   = makeButton(85, Color3.fromRGB(200,40,40)) -- rojo
local btnTiempo       = makeButton(125, Color3.fromRGB(255,220,40)) -- amarillo
local btnPlayers      = makeButton(165, Color3.fromRGB(60,60,60))
local btnEstado       = makeButton(205, Color3.fromRGB(40,160,120))

--------------------------------------------------
-- FORMATO TIEMPO
--------------------------------------------------
local function formatTime(sec)
    local days = math.floor(sec/86400)
    sec %= 86400
    local hours = math.floor(sec/3600)
    sec %= 3600
    local mins = math.floor(sec/60)
    sec %= 60

    return string.format("%dd %02dh %02dm %02ds",
        days,hours,mins,sec)
end

--------------------------------------------------
-- IDS
--------------------------------------------------
local LOBBY_ID = 87141336196355
local GAME_ID  = 97210805647799

--------------------------------------------------
-- ACTUALIZACIÓN CONSTANTE
--------------------------------------------------
RunService.RenderStepped:Connect(function()

    local escapes = getEscapes()
    local gained = escapes - DATA.startEscapes
    local elapsed = os.time() - DATA.startTime

    --------------------------------------------------
    -- BOTON 1
    --------------------------------------------------
    btnEscapesTotal.Text =
        "Escapes Totales: "..escapes

    --------------------------------------------------
    -- BOTON 2
    --------------------------------------------------
    btnEscapesGui.Text =
        "Escapes con GUI: "..math.max(0,gained)

    --------------------------------------------------
    -- BOTON 3
    --------------------------------------------------
    btnTiempo.Text =
        "Tiempo Activo: "..formatTime(elapsed)

    --------------------------------------------------
    -- BOTON 4
    --------------------------------------------------
    btnPlayers.Text =
        "Jugadores: "..#Players:GetPlayers()

    --------------------------------------------------
    -- BOTON 5
    --------------------------------------------------
    local id = game.PlaceId

    if id == LOBBY_ID then
        btnEstado.Text = "Estado: LOBBY"
    elseif id == GAME_ID then
        btnEstado.Text = "Estado: PARTIDA"
    else
        btnEstado.Text = "Estado: DESCONOCIDO"
    end

end)
