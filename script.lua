--// LOSERHUB | Version 1.1.0
--// English / Portuguese (Brazil) / Spanish

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Configuration
local CONFIG = {
    Version = "1.1.0",

-- WindUI
local WindUIVersion = "1.6.66"
local WindUI = loadstring(game:HttpGet(
    "https://github.com/Footagesus/WindUI/releases/download/"
    .. WindUIVersion .. "/main.lua"
))()

-- Language dictionaries
local TXT = {
    en = {
        movement = "Movement",
        player = "Player",
        visual = "Visual",
        camera = "Camera",
        teleport = "Teleport",
        information = "Information",
        detection = "Detection",
        language = "Language",

        fly = "Fly",
        flySpeed = "Fly Speed",
        walkSpeed = "Walk Speed",
        jumpPower = "Jump Power",
        infiniteJump = "Infinite Jump",
        noclip = "Noclip",

        godMode = "God Mode",
        invisible = "Invisibility",
        reset = "Reset Character",
        respawn = "Respawn at Same Position",
        characterSize = "Character Size",
        gravity = "World Gravity",
        freeze = "Freeze Character",

        esp = "Player ESP",
        highlight = "Player Highlight",
        names = "Show Names",
        distance = "Show Distance",
        boxes = "Show Boxes",
        fov = "Camera FOV",

        freeCamera = "Free Camera",
        freeCameraSpeed = "Free Camera Speed",
        firstPerson = "First Person",
        thirdPerson = "Third Person",
        cameraShake = "Camera Shake",

        selectPlayer = "Select Player",
        refreshPlayers = "Refresh Player List",
        teleportPlayer = "Teleport to Player",
        teleportSpawn = "Teleport to Spawn",
        savePosition = "Save Current Position",
        returnPosition = "Return to Saved Position",

        playerName = "Player Name",
        userId = "User ID",
        gameName = "Game Name",
        fps = "FPS",
        ping = "Ping",
        version = "Hub Version",
        executor = "Executor",

        scanEnvironment = "Scan Environment",
        scanPlayers = "Scan Player Activity",
        clearSuspects = "Clear Suspects",

        selectLanguage = "Select Language",
        languageSaved = "Language saved. Reopening hub...",

        loaded = "LoserHub loaded successfully.",
        noPlayer = "Select a player first.",
        noPosition = "No saved position.",
        saved = "Position saved.",
        noSpawn = "No spawn location found.",
        unknown = "Unknown",
        suspicious = "Possible suspicious activity detected.",
        noSuspicious = "No unusual values detected."
    },

    pt = {
        movement = "Movimento",
        player = "Jogador",
        visual = "Visual",
        camera = "Câmera",
        teleport = "Teleporte",
        information = "Informações",
        detection = "Detecção",
        language = "Idioma",

        fly = "Voar",
        flySpeed = "Velocidade do Fly",
        walkSpeed = "Velocidade de Movimento",
        jumpPower = "Força do Pulo",
        infiniteJump = "Pulo Infinito",
        noclip = "Atravessar Objetos",

        godMode = "Modo Invulnerável",
        invisible = "Invisibilidade",
        reset = "Reiniciar Personagem",
        respawn = "Renascer na Mesma Posição",
        characterSize = "Tamanho do Personagem",
        gravity = "Gravidade do Mundo",
        freeze = "Congelar Personagem",

        esp = "ESP de Jogadores",
        highlight = "Destacar Jogadores",
        names = "Mostrar Nomes",
        distance = "Mostrar Distância",
        boxes = "Mostrar Caixas",
        fov = "FOV da Câmera",

        freeCamera = "Câmera Livre",
        freeCameraSpeed = "Velocidade da Câmera Livre",
        firstPerson = "Primeira Pessoa",
        thirdPerson = "Terceira Pessoa",
        cameraShake = "Tremor da Câmera",

        selectPlayer = "Escolher Jogador",
        refreshPlayers = "Atualizar Lista de Jogadores",
        teleportPlayer = "Teletransportar até Jogador",
        teleportSpawn = "Teletransportar até o Spawn",
        savePosition = "Salvar Posição Atual",
        returnPosition = "Voltar à Posição Salva",

        playerName = "Nome do Jogador",
        userId = "ID do Usuário",
        gameName = "Nome do Jogo",
        fps = "FPS",
        ping = "Ping",
        version = "Versão do Hub",
        executor = "Executor",

        scanEnvironment = "Verificar Ambiente",
        scanPlayers = "Verificar Atividade dos Jogadores",
        clearSuspects = "Limpar Suspeitos",

        selectLanguage = "Escolher Idioma",
        languageSaved = "Idioma salvo. Reabrindo hub...",


        loaded = "LoserHub carregado com sucesso.",
        noPlayer = "Escolha um jogador primeiro.",
        noPosition = "Nenhuma posição salva.",
        saved = "Posição salva.",
        noSpawn = "Nenhum local de spawn encontrado.",
        unknown = "Desconhecido",
        suspicious = "Possível atividade suspeita detectada.",
        noSuspicious = "Nenhum valor incomum detectado."
    },

    es = {
        movement = "Movimiento",
        player = "Jugador",
        visual = "Visual",
        camera = "Cámara",
        teleport = "Teletransporte",
        information = "Información",
        detection = "Detección",
        language = "Idioma",

        fly = "Volar",
        flySpeed = "Velocidad de Vuelo",
        walkSpeed = "Velocidad de Movimiento",
        jumpPower = "Fuerza de Salto",
        infiniteJump = "Salto Infinito",
        noclip = "Atravesar Objetos",

        godMode = "Modo Invulnerable",
        invisible = "Invisibilidad",
        reset = "Reiniciar Personaje",
        respawn = "Reaparecer en la Misma Posición",
        characterSize = "Tamaño del Personaje",
        gravity = "Gravedad del Mundo",
        freeze = "Congelar Personaje",

        esp = "ESP de Jugadores",
        highlight = "Resaltar Jugadores",
        names = "Mostrar Nombres",
        distance = "Mostrar Distancia",
        boxes = "Mostrar Cajas",
        fov = "FOV de Cámara",

        freeCamera = "Cámara Libre",
        freeCameraSpeed = "Velocidad de Cámara Libre",
        firstPerson = "Primera Persona",
        thirdPerson = "Tercera Persona",
        cameraShake = "Vibración de Cámara",

        selectPlayer = "Elegir Jugador",
        refreshPlayers = "Actualizar Lista de Jugadores",
        teleportPlayer = "Teletransportarse al Jugador",
        teleportSpawn = "Teletransportarse al Spawn",
        savePosition = "Guardar Posición Actual",
        returnPosition = "Volver a la Posición Guardada",

        playerName = "Nombre del Jugador",
        userId = "ID de Usuario",
        gameName = "Nombre del Juego",
        fps = "FPS",
        ping = "Ping",
        version = "Versión del Hub",
        executor = "Ejecutor",

        scanEnvironment = "Escanear Entorno",
        scanPlayers = "Escanear Actividad de Jugadores",
        clearSuspects = "Limpiar Sospechosos",

        selectLanguage = "Elegir Idioma",
        languageSaved = "Idioma guardado. Reiniciando hub...",

        loaded = "LoserHub cargado correctamente.",
        noPlayer = "Elige un jugador primero.",
        noPosition = "No hay posición guardada.",
        saved = "Posición guardada.",
        noSpawn = "No se encontró ningún spawn.",
        unknown = "Desconocido",
        suspicious = "Posible actividad sospechosa detectada.",
        noSuspicious = "No se detectaron valores inusuales."
    }
}

-- Language setup
local function detectLanguage()
    local success, locale = pcall(function()
        return LocalizationService.RobloxLocaleId
    end)

    if success then
        locale = tostring(locale):lower()

        if locale:sub(1, 2) == "pt" then
            return "pt"
        elseif locale:sub(1, 2) == "es" then
            return "es"
        end
    end

    return "en"
end

-- Save system
local SAVE_FILE = "LoserHub_Config.json"

local function readSave()
    if isfile and readfile then
        local success, result = pcall(function()
            if isfile(SAVE_FILE) then
                return HttpService:JSONDecode(readfile(SAVE_FILE))
            end
        end)

        if success and type(result) == "table" then
            return result
        end
    end

    return {}
end

local save = readSave()

local function writeSave()
    if writefile then
        pcall(function()
            writefile(SAVE_FILE, HttpService:JSONEncode(save))
        end)
    end
end

local language = save.lang or "en"

if not TXT[language] then
    language = "en"
end

local function L(key)
    return TXT[language][key] or TXT.en[key] or key
end

-- Key system
local function generateSessionId()
    local chars = "abcdefghijklmnopqrstuvwxyz"
    local result = ""

    for _ = 1, 12 do
        local index = math.random(1, #chars)
        result ..= chars:sub(index, index)
    end

    return result
end

if not save.sid then
    save.sid = generateSessionId()
end

local userId = tostring(LocalPlayer.UserId)

if save.uid ~= userId then
    save.uid = userId
    save.sid = generateSessionId()
    save.keyOk = nil
end

local function generateKey(uid, sid)
    local hash = 7
    local source = tostring(uid) .. tostring(sid) .. CONFIG.Salt

    for index = 1, #source do
        hash = (hash * 31 + source:byte(index)) % 1000000
    end

    return string.format("%06d", hash)
end

local function isKeyValid(key)
    return tostring(key) == generateKey(userId, save.sid)
end

writeSave()

-- Runtime variables
local hubGen
local connections = {}
local espObjects = {}

local savedPosition
local selectedPlayer

local flying = false
local noclip = false
local freeCamera = false
local frozen = false
local infiniteJump = false
local cameraShake = false

local flySpeed = 50
local cameraSpeed = 50

local originalGravity = workspace.Gravity
local originalCameraType = Enum.CameraType.Custom
local originalCameraSubject = nil

local showNames = true
local showDistance = true
local showHighlights = true
local showBoxes = true

-- Utilities
local function notify(message, title)
    pcall(function()
        WindUI:Notify({
            Title = title or "LoserHub",
            Content = message,
            Duration = 3
        })
    end)
end

local function addConnection(connection)
    table.insert(connections, connection)
    return connection
end

local function disconnectAll()
    for _, connection in ipairs(connections) do
        pcall(function()
            connection:Disconnect()
        end)
    end

    table.clear(connections)
end

local function getCharacter(player)
    return (player or LocalPlayer).Character
end

local function getHumanoid(player)
    local character = getCharacter(player)
    return character and character:FindFirstChildOfClass("Humanoid")
end

local function getRoot(player)
    local character = getCharacter(player)
    return character and character:FindFirstChild("HumanoidRootPart")
end

local function getPlayerNames()
    local names = {}

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(names, player.Name)
        end
    end

    table.sort(names)

    if #names == 0 then
        table.insert(names, L("unknown"))
    end

    return names
end

local function findPlayer(name)
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Name == name or player.DisplayName == name then
            return player
        end
    end
end

local function copyText(value)
    if setclipboard then
        local success = pcall(setclipboard, tostring(value))
        return success
    elseif toclipboard then
        local success = pcall(toclipboard, tostring(value))
        return success
    end

    return false
end

-- Movement
local function stopFly()
    flying = false

    local root = getRoot()

    if root then
        for _, name in ipairs({
            "LoserHubFlyVelocity",
            "LoserHubFlyGyro"
        }) do
            local object = root:FindFirstChild(name)

            if object then
                object:Destroy()
            end
        end
    end
end

local function startFly()
    local root = getRoot()

    if not root then
        return
    end

    stopFly()
    flying = true

    local velocity = Instance.new("BodyVelocity")
    velocity.Name = "LoserHubFlyVelocity"
    velocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    velocity.Velocity = Vector3.zero
    velocity.Parent = root

    local gyro = Instance.new("BodyGyro")
    gyro.Name = "LoserHubFlyGyro"
    gyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
    gyro.P = 10000
    gyro.CFrame = Camera.CFrame
    gyro.Parent = root

    addConnection(RunService.RenderStepped:Connect(function()
        if not flying or not root.Parent then
            stopFly()
            return
        end

        local direction = Vector3.zero

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            direction += Camera.CFrame.LookVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            direction -= Camera.CFrame.LookVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            direction -= Camera.CFrame.RightVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            direction += Camera.CFrame.RightVector
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            direction += Vector3.yAxis
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            direction -= Vector3.yAxis
        end

        velocity.Velocity = direction.Magnitude > 0
            and direction.Unit * flySpeed
            or Vector3.zero

        gyro.CFrame = Camera.CFrame
    end))
end

local function setNoclip(state)
    noclip = state

    if not state then
        local character = getCharacter()

        if character then
            for _, part in ipairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

local function setWalkSpeed(value)
    local humanoid = getHumanoid()

    if humanoid then
        humanoid.WalkSpeed = value
    end
end

local function setJumpPower(value)
    local humanoid = getHumanoid()

    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = value
    end
end

local function setCharacterScale(value)
    local humanoid = getHumanoid()

    if not humanoid then
        return
    end

    for _, name in ipairs({
        "BodyHeightScale",
        "BodyWidthScale",
        "BodyDepthScale",
        "HeadScale"
    }) do
        local scale = humanoid:FindFirstChild(name)

        if scale then
            scale.Value = value
        end
    end
end

local function setInvisible(state)
    local character = getCharacter()

    if not character then
        return
    end

    for _, object in ipairs(character:GetDescendants()) do
        if object:IsA("BasePart") or object:IsA("Decal") then
            if state then
                if object:GetAttribute("LoserHubOldTransparency") == nil then
                    object:SetAttribute(
                        "LoserHubOldTransparency",
                        object.Transparency
                    )
                end

                object.Transparency = 1
            else
                local old = object:GetAttribute("LoserHubOldTransparency")

                if old ~= nil then
                    object.Transparency = old
                    object:SetAttribute("LoserHubOldTransparency", nil)
                end
            end
        end
    end
end

local function setFrozen(state)
    frozen = state

    local root = getRoot()

    if root then
        root.Anchored = state
    end
end

local function resetCharacter()
    local humanoid = getHumanoid()

    if humanoid then
        humanoid.Health = 0
    end
end

local function respawnAtSamePosition()
    local root = getRoot()

    if not root then
        return
    end

    local position = root.CFrame
    local connection

    connection = LocalPlayer.CharacterAdded:Connect(function(character)
        connection:Disconnect()

        local newRoot = character:WaitForChild("HumanoidRootPart", 10)

        if newRoot then
            newRoot.CFrame = position
        end
    end)

    resetCharacter()
end

-- ESP
local function removeESP(player)
    local objects = espObjects[player]

    if not objects then
        return
    end

    for _, object in pairs(objects) do
        pcall(function()
            object:Destroy()
        end)
    end

    espObjects[player] = nil
end

local function createESP(player)
    if player == LocalPlayer or espObjects[player] then
        return
    end

    local character = getCharacter(player)
    local root = getRoot(player)

    if not character or not root then
        return
    end

    local objects = {}

    local highlight = Instance.new("Highlight")
    highlight.Name = "LoserHubHighlight"
    highlight.Adornee = character
    highlight.FillColor = Color3.fromRGB(140, 70, 255)
    highlight.OutlineColor = Color3.fromRGB(220, 190, 255)
    highlight.FillTransparency = 0.65
    highlight.OutlineTransparency = 0
    highlight.Enabled = showHighlights
    highlight.Parent = character

    objects.Highlight = highlight

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "LoserHubName"
    billboard.Adornee = root
    billboard.Size = UDim2.fromOffset(180, 40)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Enabled = showNames or showDistance
    billboard.Parent = root

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.fromScale(1, 1)
    label.Font = Enum.Font.GothamBold
    label.TextColor3 = Color3.fromRGB(220, 190, 255)
    label.TextStrokeTransparency = 0.25
    label.TextScaled = true
    label.Parent = billboard

    objects.Billboard = billboard
    objects.Label = label

    local box = Instance.new("BoxHandleAdornment")
    box.Name = "LoserHubBox"
    box.Adornee = root
    box.Size = Vector3.new(4, 6, 2)
    box.Color3 = Color3.fromRGB(140, 70, 255)
    box.Transparency = 0.5
    box.AlwaysOnTop = true
    box.ZIndex = 5
    box.Visible = showBoxes
    box.Parent = root

    objects.Box = box

    espObjects[player] = objects
end

local function clearESP()
    for player in pairs(espObjects) do
        removeESP(player)
    end
end

local function refreshESP()
    clearESP()

    for _, player in ipairs(Players:GetPlayers()) do
        createESP(player)
    end
end

local function updateESP()
    for player, objects in pairs(espObjects) do
        local root = getRoot(player)

        if not root then
            removeESP(player)
        else
            local localRoot = getRoot()
            local distance = localRoot
                and math.floor((localRoot.Position - root.Position).Magnitude)
                or 0

            local parts = {}

            if showNames then
                table.insert(parts, player.DisplayName)
            end

            if showDistance then
                table.insert(parts, tostring(distance) .. "m")
            end

            objects.Label.Text = table.concat(parts, " | ")
            objects.Billboard.Enabled = showNames or showDistance
            objects.Highlight.Enabled = showHighlights
            objects.Box.Visible = showBoxes
        end
    end
end

-- Teleport
local function teleportToPlayer(player)
    local targetRoot = player and getRoot(player)
    local root = getRoot()

    if targetRoot and root then
        root.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 3)
    else
        notify(L("noPlayer"))
    end
end

local function teleportToSpawn()
    local root = getRoot()

    if not root then
        return
    end

    local spawn = workspace:FindFirstChildWhichIsA("SpawnLocation", true)

    if spawn then
        root.CFrame = spawn.CFrame + Vector3.new(0, 4, 0)
    else
        notify(L("noSpawn"))
    end
end

local function saveCurrentPosition()
    local root = getRoot()

    if root then
        savedPosition = root.CFrame
        notify(L("saved"))
    end
end

local function returnToSavedPosition()
    local root = getRoot()

    if root and savedPosition then
        root.CFrame = savedPosition
    else
        notify(L("noPosition"))
    end
end

-- Camera
local function setFreeCamera(state)
    freeCamera = state

    if state then
        originalCameraType = Camera.CameraType
        originalCameraSubject = Camera.CameraSubject
        Camera.CameraType = Enum.CameraType.Scriptable
    else
        Camera.CameraType = originalCameraType
        Camera.CameraSubject = originalCameraSubject
    end
end

local function updateFreeCamera()
    if not freeCamera then
        return
    end

    local direction = Vector3.zero

    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
        direction += Camera.CFrame.LookVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
        direction -= Camera.CFrame.LookVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
        direction -= Camera.CFrame.RightVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
        direction += Camera.CFrame.RightVector
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.E) then
        direction += Vector3.yAxis
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
        direction -= Vector3.yAxis
    end

    if direction.Magnitude > 0 then
        Camera.CFrame += direction.Unit * (cameraSpeed / 10)
    end
end

-- Information
local function getPing()
    local success, result = pcall(function()
        return Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()
    end)

    return success and result or L("unknown")
end

local function getExecutorName()
    if identifyexecutor then
        local success, result = pcall(identifyexecutor)

        if success then
            return tostring(result)
        end
    end

    return L("unknown")
end

local function getGameName()
    local success, result = pcall(function()
        return MarketplaceService:GetProductInfo(game.PlaceId).Name
    end)

    return success and result or L("unknown")
end

-- Main hub
local function CarregarHub()
    if hubGen then
        pcall(function()
            hubGen:Destroy()
        end)
    end

    disconnectAll()

    hubGen = WindUI:CreateWindow({
        Title = "LoserHub 1.1.0",
        Icon = "zap",
        Author = "LoserHub",
        Folder = "LoserHub",
        Size = UDim2.fromOffset(580, 460),
        Transparent = true,
        Theme = "Dark",
        Resizable = true,
        SideBarWidth = 170,
        ScrollBarEnabled = true
    })

    local MovementTab = hubGen:Tab({
        Title = L("movement"),
        Icon = "footprints"
    })

    local PlayerTab = hubGen:Tab({
        Title = L("player"),
        Icon = "user"
    })

    local VisualTab = hubGen:Tab({
        Title = L("visual"),
        Icon = "eye"
    })

    local CameraTab = hubGen:Tab({
        Title = L("camera"),
        Icon = "camera"
    })

    local TeleportTab = hubGen:Tab({
        Title = L("teleport"),
        Icon = "map-pin"
    })

    local InfoTab = hubGen:Tab({
        Title = L("information"),
        Icon = "info"
    })

    local DetectionTab = hubGen:Tab({
        Title = L("detection"),
        Icon = "scan"
    })

    local LanguageTab = hubGen:Tab({
        Title = L("language"),
        Icon = "languages"
    })

    -- Movement
    MovementTab:Section({
        Title = L("movement")
    })

    MovementTab:Toggle({
        Title = L("fly"),
        Value = false,
        Callback = function(value)
            if value then
                startFly()
            else
                stopFly()
            end
        end
    })

    MovementTab:Slider({
        Title = L("flySpeed"),
        Value = {
            Min = 10,
            Max = 200,
            Default = 50
        },
        Callback = function(value)
            flySpeed = value
        end
    })

    MovementTab:Slider({
        Title = L("walkSpeed"),
        Value = {
            Min = 16,
            Max = 250,
            Default = 16
        },
        Callback = setWalkSpeed
    })

    MovementTab:Slider({
        Title = L("jumpPower"),
        Value = {
            Min = 50,
            Max = 250,
            Default = 50
        },
        Callback = setJumpPower
    })

    MovementTab:Toggle({
        Title = L("infiniteJump"),
        Value = false,
        Callback = function(value)
            infiniteJump = value
        end
    })

    MovementTab:Toggle({
        Title = L("noclip"),
        Value = false,
        Callback = setNoclip
    })

    -- Player
    PlayerTab:Section({
        Title = L("player")
    })

    PlayerTab:Toggle({
        Title = L("godMode"),
        Value = false,
        Callback = function(value)
            local humanoid = getHumanoid()

            if humanoid then
                if value then
                    humanoid.MaxHealth = 1000000
                    humanoid.Health = humanoid.MaxHealth
                else
                    humanoid.MaxHealth = 100
                    humanoid.Health = math.min(humanoid.Health, 100)
                end
            end
        end
    })

    PlayerTab:Toggle({
        Title = L("invisible"),
        Value = false,
        Callback = setInvisible
    })

    PlayerTab:Button({
        Title = L("reset"),
        Callback = resetCharacter
    })

    PlayerTab:Button({
        Title = L("respawn"),
        Callback = respawnAtSamePosition
    })

    PlayerTab:Slider({
        Title = L("characterSize"),
        Value = {
            Min = 0.5,
            Max = 2,
            Default = 1
        },
        Callback = setCharacterScale
    })

    PlayerTab:Slider({
        Title = L("gravity"),
        Value = {
            Min = 0,
            Max = 300,
            Default = originalGravity
        },
        Callback = function(value)
            workspace.Gravity = value
        end
    })

    PlayerTab:Toggle({
        Title = L("freeze"),
        Value = false,
        Callback = setFrozen
    })

    -- Visual
    VisualTab:Section({
        Title = L("visual")
    })

    VisualTab:Toggle({
        Title = L("esp"),
        Value = false,
        Callback = function(value)
            if value then
                refreshESP()
            else
                clearESP()
            end
        end
    })

    VisualTab:Toggle({
        Title = L("highlight"),
        Value = true,
        Callback = function(value)
            showHighlights = value
            updateESP()
        end
    })

    VisualTab:Toggle({
        Title = L("names"),
        Value = true,
        Callback = function(value)
            showNames = value
            updateESP()
        end
    })

    VisualTab:Toggle({
        Title = L("distance"),
        Value = true,
        Callback = function(value)
            showDistance = value
            updateESP()
        end
    })

    VisualTab:Toggle({
        Title = L("boxes"),
        Value = true,
        Callback = function(value)
            showBoxes = value
            updateESP()
        end
    })

    VisualTab:Slider({
        Title = L("fov"),
        Value = {
            Min = 40,
            Max = 120,
            Default = Camera.FieldOfView
        },
        Callback = function(value)
            Camera.FieldOfView = value
        end
    })

    -- Camera
    CameraTab:Section({
        Title = L("camera")
    })

    CameraTab:Toggle({
        Title = L("freeCamera"),
        Value = false,
        Callback = setFreeCamera
    })

    CameraTab:Slider({
        Title = L("freeCameraSpeed"),
        Value = {
            Min = 10,
            Max = 200,
            Default = 50
        },
        Callback = function(value)
            cameraSpeed = value
        end
    })

    CameraTab:Toggle({
        Title = L("firstPerson"),
        Value = false,
        Callback = function(value)
            LocalPlayer.CameraMode = value
                and Enum.CameraMode.LockFirstPerson
                or Enum.CameraMode.Classic
        end
    })

    CameraTab:Button({
        Title = L("thirdPerson"),
        Callback = function()
            LocalPlayer.CameraMode = Enum.CameraMode.Classic
        end
    })

    CameraTab:Toggle({
        Title = L("cameraShake"),
        Value = false,
        Callback = function(value)
            cameraShake = value
        end
    })

    -- Teleport
    TeleportTab:Section({
        Title = L("teleport")
    })

    local PlayerDropdown = TeleportTab:Dropdown({
        Title = L("selectPlayer"),
        Values = getPlayerNames(),
        Callback = function(value)
            selectedPlayer = findPlayer(value)
        end
    })

    TeleportTab:Button({
        Title = L("refreshPlayers"),
        Callback = function()
            PlayerDropdown:Refresh(getPlayerNames())
        end
    })

    TeleportTab:Button({
        Title = L("teleportPlayer"),
        Callback = function()
            teleportToPlayer(selectedPlayer)
        end
    })

    TeleportTab:Button({
        Title = L("teleportSpawn"),
        Callback = teleportToSpawn
    })

    TeleportTab:Button({
        Title = L("savePosition"),
        Callback = saveCurrentPosition
    })

    TeleportTab:Button({
        Title = L("returnPosition"),
        Callback = returnToSavedPosition
    })

    -- Information
    InfoTab:Section({
        Title = L("information")
    })

    InfoTab:Paragraph({
        Title = L("playerName"),
        Content = LocalPlayer.Name
    })

    InfoTab:Paragraph({
        Title = L("userId"),
        Content = userId
    })

    InfoTab:Paragraph({
        Title = L("gameName"),
        Content = getGameName()
    })

    InfoTab:Paragraph({
        Title = "Place ID",
        Content = tostring(game.PlaceId)
    })

    InfoTab:Paragraph({
        Title = L("executor"),
        Content = getExecutorName()
    })

    InfoTab:Paragraph({
        Title = L("ping"),
        Content = getPing()
    })

    InfoTab:Paragraph({
        Title = L("version"),
        Content = CONFIG.Version
    })

    -- Detection
    DetectionTab:Section({
        Title = L("detection")
    })

    DetectionTab:Button({
        Title = L("scanEnvironment"),
        Callback = function()
            local detected = {}

            if identifyexecutor then
                table.insert(detected, "Executor identification available")
            end

            if getgenv then
                table.insert(detected, "getgenv available")
            end

            if isfile and readfile and writefile then
                table.insert(detected, "File functions available")
            end

            if setclipboard or toclipboard then
                table.insert(detected, "Clipboard available")
            end

            if #detected == 0 then
                notify(L("unknown"))
            else
                notify(table.concat(detected, "\n"))
            end
        end
    })

    DetectionTab:Button({
        Title = L("scanPlayers"),
        Callback = function()
            local suspicious = {}

            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    local humanoid = getHumanoid(player)

                    if humanoid then
                        if humanoid.WalkSpeed > 40 then
                            table.insert(
                                suspicious,
                                player.Name .. ": High WalkSpeed"
                            )
                        end

                        if humanoid.JumpPower > 100 then
                            table.insert(
                                suspicious,
                                player.Name .. ": High JumpPower"
                            )
                        end
                    end
                end
            end

            if #suspicious == 0 then
                notify(L("noSuspicious"))
            else
                notify(table.concat(suspicious, "\n"))
            end
        end
    })

    -- Language
    LanguageTab:Section({
        Title = L("language")
    })

    LanguageTab:Dropdown({
        Title = L("selectLanguage"),
        Values = {
            "English",
            "Português (Brasil)",
            "Español"
        },
        Value = language == "pt" and "Português (Brasil)"
            or language == "es" and "Español"
            or "English",

        Callback = function(value)
            local selected = ({
                ["English"] = "en",
                ["Português (Brasil)"] = "pt",
                ["Español"] = "es"
            })[value]

            if selected and TXT[selected] then
                language = selected
                save.lang = selected
                writeSave()

                notify(L("languageSaved"))

                task.wait(1)
                CarregarHub()
            end
        end
    })

    hubGen:Tag({
        Title = CONFIG.Version,
        Color = Color3.fromRGB(140, 70, 255)
    })

    notify(L("loaded"))
end

-- Key window
local function AbrirKey()
    local KeyWindow = WindUI:CreateWindow({
        Title = L("keyTitle"),
        Icon = "lock",
        Author = "LoserHub",
        Folder = "LoserHub",
        Size = UDim2.fromOffset(420, 320),
        Transparent = true,
        Theme = "Dark",
        Resizable = false,
        SideBarWidth = 150
    })

    local KeyTab = KeyWindow:Tab({
        Title = "Key",
        Icon = "key"
    })

    KeyTab:Section({
        Title = L("keyTitle")
    })

    KeyTab:Paragraph({
        Title = "LoserHub 1.1.0",
        Content = L("keyDescription")
    })

    local enteredKey = ""

    KeyTab:Input({
        Title = L("keyInput"),
        Placeholder = "000000",
        Callback = function(value)
            enteredKey = tostring(value)
        end
    })

    KeyTab:Button({
        Title = L("copyLink"),
        Callback = function()
            if copyText(CONFIG.KeyLink) then
                notify(L("copied"))
            else
                notify(L("noClipboard"))
            end
        end
    })

    KeyTab:Button({
        Title = L("verify"),
        Callback = function()
            if isKeyValid(enteredKey) then
                save.keyOk = enteredKey
                writeSave()

                notify(L("validKey"))

                pcall(function()
                    KeyWindow:Destroy()
                end)

                CarregarHub()
            else
                notify(L("invalidKey"))
            end
        end
    })

    KeyTab:Paragraph({
        Title = L("userId"),
        Content = userId
    })
end

-- Runtime events
addConnection(Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        task.wait(1)

        if espObjects[player] then
            removeESP(player)
            createESP(player)
        end
    end)
end))

addConnection(Players.PlayerRemoving:Connect(function(player)
    removeESP(player)

    if selectedPlayer == player then
        selectedPlayer = nil
    end
end))

addConnection(LocalPlayer.CharacterAdded:Connect(function(character)
    task.wait(1)

    Camera = workspace.CurrentCamera

    if noclip then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end

    if frozen then
        local root = character:WaitForChild("HumanoidRootPart", 10)

        if root then
            root.Anchored = true
        end
    end
end))

addConnection(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    Camera = workspace.CurrentCamera
end))

addConnection(RunService.Stepped:Connect(function()
    if noclip then
        local character = getCharacter()

        if character then
            for _, part in ipairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end
end))

addConnection(UserInputService.JumpRequest:Connect(function()
    if infiniteJump then
        local humanoid = getHumanoid()

        if humanoid then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end))

addConnection(RunService.RenderStepped:Connect(function()
    updateESP()
    updateFreeCamera()

    if cameraShake and Camera then
        Camera.CFrame = Camera.CFrame * CFrame.new(
            math.random(-2, 2) / 1000,
            math.random(-2, 2) / 1000,
            0
        )
    end
end))

addConnection(UserInputService.WindowFocusReleased:Connect(function()
    if flying then
        stopFly()
    end
end))

-- Start
CarregarHub()
