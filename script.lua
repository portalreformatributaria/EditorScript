--// WINDUI | Version 1.0.0

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

-- Local Player
local LocalPlayer = Players.LocalPlayer

-- Character
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- Config
local CONFIG = {
    Nane = "LoserHub",
    Version = "1.0.0",
    Dev = "GroupLoser",
} 

-- WindUI Library
 local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))() 

local LP = LocalPlayer
local UIS = UserInputService
local Camera = workspace.CurrentCamera
local CAS = game:GetService("ContextActionService")
local Stats = game:GetService("Stats")
local MPS = game:GetService("MarketplaceService")

local getChar = function() return LocalPlayer.Character end
local getHum = function() local c = LocalPlayer.Character return c and c:FindFirstChildOfClass("Humanoid") end
local getRoot = function() local c = LocalPlayer.Character return c and c:FindFirstChild("HumanoidRootPart") end
local function notificar(t, c) WindUI:Notify({ Title = t, Content = c, Duration = 3 }) end

local S = {
    Speed = 16, SpeedOn = false,
    Jump = 50, JumpOn = false,
    InfJump = false, Noclip = false,
    FlyVel = 60, God = false,
    Invis = false, Escala = 1,
}

-- Languages
-- Paste this before 'CreateWindow()'
WindUI:Localization({ -- it automatically detects the user's language 
    Enabled = true,
    Prefix = "loc:",
    DefaultLanguage = "pt-br",
    Translations = {
        ["pt-br"] = {
                   ["WELCOME"] = "Bem vindo a o LoserHub!",
  ["HUB_NAME"] = "LoserHub",
},


            ["en"]  =  {
                   ["WELCOME"]  =  "Welcome to LoserHub!",
 ["HUB_NAME"] = "LoserHub",
},

           ["es"]  =  {
                  ["WELCOME"]  =  "¡Bienvenido a LoserHub!",
 ["HUB_NAME"] = "LoserHub",
},
}
})

--// Window
 local Window = WindUI:CreateWindow({
    Title = "loc:HUB_NAME",
    Icon = "home",
    Author = "GroupLoser",
    Theme = "Dark",
}) 

 --// Tab
local Tab = Window:Tab({
    Title = "Principal",
    Icon = "home"
})

 --// Configs
local ConfigManager = Window.ConfigManager
local myConfig = ConfigManager:CreateConfig("config1")

--// Toggle
local ToggleElement = Tab:Toggle({
    Title = "Toggle Example",
    Flag = "ToggleElement",
    Callback = function(v)
        print("Toggle: " .. tostring(v))
    end
})

--// 
myConfig:Load()  

local Mov = Window:Tab({ Title = "Movimento", Icon = "move" })

    -- Fly
    local bv, bg, flyConn
    local function pararFly()
        if flyConn then flyConn:Disconnect() flyConn = nil end
        if bv then bv:Destroy() bv = nil end
        if bg then bg:Destroy() bg = nil end
        local h = getHum() if h then h.PlatformStand = false end
    end
    local function iniciarFly()
        local root, hum = getRoot(), getHum()
        if not root or not hum then return end
        pararFly()
        bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        bv.Velocity = Vector3.zero
        bv.Parent = root
        bg = Instance.new("BodyGyro")
        bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.P = 9e4
        bg.Parent = root
        hum.PlatformStand = true
        flyConn = RunService.RenderStepped:Connect(function()
            local cf = Camera.CFrame
            local md = hum.MoveDirection
            local dir = Vector3.zero
            if md.Magnitude > 0 then
                local look = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z).Unit
                local right = Vector3.new(cf.RightVector.X, 0, cf.RightVector.Z).Unit
                dir = cf.LookVector * md:Dot(look) + cf.RightVector * md:Dot(right)
            end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
            bv.Velocity = dir * S.FlyVel
            bg.CFrame = cf
        end)
    end

    Mov:Toggle({ Title = "Fly (voar)", Desc = "WASD/joystick + Espaço sobe, Ctrl desce", Default = false,
        Callback = function(v) if v then iniciarFly() else pararFly() end end })
    Mov:Slider({ Title = "Velocidade do Fly", Value = { Min = 10, Max = 300, Default = 60 },
        Callback = function(v) S.FlyVel = v end })

    -- Speed
    Mov:Toggle({ Title = "Speed (velocidade)", Default = false,
        Callback = function(v)
            S.SpeedOn = v
            local h = getHum() if h then h.WalkSpeed = v and S.Speed or 16 end
        end })
    Mov:Slider({ Title = "Valor da velocidade", Value = { Min = 16, Max = 250, Default = 16 },
        Callback = function(v)
            S.Speed = v
            local h = getHum() if h and S.SpeedOn then h.WalkSpeed = v end
        end })

    -- Jump Power
    Mov:Toggle({ Title = "Jump Power (força do pulo)", Default = false,
        Callback = function(v)
            S.JumpOn = v
            local h = getHum()
            if h then h.UseJumpPower = true h.JumpPower = v and S.Jump or 50 end
        end })
    Mov:Slider({ Title = "Valor do pulo", Value = { Min = 50, Max = 400, Default = 50 },
        Callback = function(v)
            S.Jump = v
            local h = getHum()
            if h and S.JumpOn then h.UseJumpPower = true h.JumpPower = v end
        end })

    -- Infinite Jump
    UIS.JumpRequest:Connect(function()
        if S.InfJump then
            local h = getHum() if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
        end
    end)
Mov:Toggle({ Title = "Infinite Jump (pulo infinito)", Default = false,
    Callback = function(v) S.InfJump = v end })

-- Noclip
RunService.Stepped:Connect(function()
    if S.Noclip then
        local c = getChar()
        if c then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end
end)
Mov:Toggle({ Title = "Noclip (atravessar objetos)", Default = false,
    Callback = function(v) S.Noclip = v end })

------------------------------------------------------------------
-- Player
------------------------------------------------------------------
local Jog = Window:Tab({ Title = "Jogador", Icon = "user" })

-- God Mode
local ff
RunService.Heartbeat:Connect(function()
    if S.God then
        local h = getHum()
        if h then h.MaxHealth = 1e9 h.Health = 1e9 end
    end
end)
Jog:Toggle({ Title = "God Mode (invulnerabilidade)", Default = false,
    Callback = function(v)
        S.God = v
        local c = getChar()
        if v and c then
            ff = Instance.new("ForceField")
            ff.Visible = false
            ff.Parent = c
        else
            if ff then ff:Destroy() ff = nil end
            local h = getHum() if h then h.MaxHealth = 100 h.Health = 100 end
        end
    end })

-- Invisibility (Visual)
local orig = {}
local function aplicarInvis(v)
    local c = getChar() if not c then return end
    for _, o in ipairs(c:GetDescendants()) do
        if (o:IsA("BasePart") and o.Name ~= "HumanoidRootPart") or o:IsA("Decal") then
            if v then
                if orig[o] == nil then orig[o] = o.Transparency end
                o.Transparency = 1
            else
                o.Transparency = orig[o] or 0
            end
        end
    end
end
Jog:Toggle({ Title = "Invisibilidade", Desc = "Muda só no seu lado (cliente)", Default = false,
    Callback = function(v) S.Invis = v aplicarInvis(v) end })

Jog:Button({ Title = "Reset Character", Desc = "Mata o personagem",
    Callback = function() local h = getHum() if h then h.Health = 0 end end })

Jog:Button({ Title = "Respawn", Desc = "Renasce no mesmo lugar",
    Callback = function()
        local r = getRoot()
        local pos = r and r.CFrame
        local h = getHum() if h then h.Health = 0 end
        if pos then
            LocalPlayer.CharacterAdded:Wait()
            local nr = LocalPlayer.Character:WaitForChild("HumanoidRootPart", 5)
            if nr then task.wait(0.3) nr.CFrame = pos end
        end
    end })

Jog:Slider({ Title = "Tamanho do personagem", Desc = "Funciona em R15", Value = { Min = 1, Max = 10, Default = 1 },
    Callback = function(v)
        S.Escala = v
        local h = getHum() if not h then return end
        for _, n in ipairs({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
            local o = h:FindFirstChild(n) if o then o.Value = v end
        end
    end })

Jog:Slider({ Title = "Gravidade", Value = { Min = 0, Max = 400, Default = math.floor(workspace.Gravity) },
    Callback = function(v) workspace.Gravity = v end })

Jog:Toggle({ Title = "Freeze Character", Default = false,
    Callback = function(v) local r = getRoot() if r then r.Anchored = v end end })

------------------------------------------------------------------
-- ESP
------------------------------------------------------------------
local Vis = Window:Tab({ Title = "Visual", Icon = "eye" })
local ESP = { On = false, Highlight = false, Nomes = false, Dist = false, Caixas = false }
local objs = {}

local function limparESP(p)
    local o = objs[p]
    if o then
        for _, i in pairs({ o.hl, o.gui, o.box }) do if i then i:Destroy() end end
        objs[p] = nil
    end
end

local function criarESP(p, char, root)
    limparESP(p)
    local o = { root = root }
    o.hl = Instance.new("Highlight")
    o.hl.FillColor = Color3.fromRGB(255, 60, 60)
    o.hl.OutlineColor = Color3.new(1, 1, 1)
    o.hl.FillTransparency = 0.5
    o.hl.Adornee = char
    o.hl.Parent = char

    o.gui = Instance.new("BillboardGui")
    o.gui.AlwaysOnTop = true
    o.gui.Size = UDim2.fromOffset(160, 40)
    o.gui.StudsOffset = Vector3.new(0, 3.5, 0)
    o.gui.Adornee = root
    o.gui.Parent = root
    o.txt = Instance.new("TextLabel")
    o.txt.BackgroundTransparency = 1
    o.txt.Size = UDim2.fromScale(1, 1)
    o.txt.TextColor3 = Color3.new(1, 1, 1)
    o.txt.TextStrokeTransparency = 0
    o.txt.TextScaled = true
    o.txt.Font = Enum.Font.GothamBold
    o.txt.Parent = o.gui

    o.box = Instance.new("BoxHandleAdornment")
    o.box.Size = Vector3.new(4, 5.5, 1.5)
    o.box.Color3 = Color3.fromRGB(255, 60, 60)
    o.box.Transparency = 0.6
    o.box.AlwaysOnTop = true
    o.box.ZIndex = 5
    o.box.Adornee = root
    o.box.Parent = root
    objs[p] = o
end

RunService.RenderStepped:Connect(function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local c = p.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if ESP.On and r then
                local o = objs[p]
                if not o or o.root ~= r or not o.hl.Parent then criarESP(p, c, r) o = objs[p] end
                o.hl.Enabled = ESP.Highlight
                o.box.Visible = ESP.Caixas
                o.gui.Enabled = ESP.Nomes or ESP.Dist
                local t = ESP.Nomes and p.DisplayName or ""
                if ESP.Dist then
                    local mr = getRoot()
                    local d = mr and math.floor((mr.Position - r.Position).Magnitude) or 0
                    t = t .. (ESP.Nomes and "\n" or "") .. d .. "m"
                end
                o.txt.Text = t
            else
                limparESP(p)
            end
        end
    end
end)
Players.PlayerRemoving:Connect(limparESP)

Vis:Toggle({ Title = "ESP de jogadores", Desc = "Liga o sistema; escolha o que mostrar abaixo", Default = false,
    Callback = function(v) ESP.On = v end })
Vis:Toggle({ Title = "Highlight de jogadores", Default = false, Callback = function(v) ESP.Highlight = v end })
Vis:Toggle({ Title = "Mostrar nomes", Default = false, Callback = function(v) ESP.Nomes = v end })
Vis:Toggle({ Title = "Mostrar distância", Default = false, Callback = function(v) ESP.Dist = v end })
Vis:Toggle({ Title = "Mostrar caixas ao redor dos jogadores", Default = false, Callback = function(v) ESP.Caixas = v end })
Vis:Slider({ Title = "Alterar FOV da câmera", Value = { Min = 30, Max = 120, Default = 70 },
    Callback = function(v) Camera.FieldOfView = v end })

------------------------------------------------------------------
-- Camera
------------------------------------------------------------------
local Cam = Window:Tab({ Title = "Câmera", Icon = "camera" })

-- Free Camera (PC)
local fc = { on = false, pos = Vector3.zero, rot = Vector2.zero, vel = 2, conn = nil }
local function pararFC()
    fc.on = false
    if fc.conn then fc.conn:Disconnect() fc.conn = nil end
    CAS:UnbindAction("HubFreeCam")
    Camera.CameraType = Enum.CameraType.Custom
end
local function iniciarFC()
    fc.on = true
    local x, y = Camera.CFrame:ToOrientation()
    fc.pos = Camera.CFrame.Position
    fc.rot = Vector2.new(x, y)
    Camera.CameraType = Enum.CameraType.Scriptable
    CAS:BindActionAtPriority("HubFreeCam", function() return Enum.ContextActionResult.Sink end, false,
        Enum.ContextActionPriority.High.Value,
        Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D,
        Enum.KeyCode.Q, Enum.KeyCode.E, Enum.KeyCode.Space)
    fc.conn = RunService.RenderStepped:Connect(function()
        if UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            local d = UIS:GetMouseDelta()
            fc.rot = Vector2.new(math.clamp(fc.rot.X - d.Y * 0.004, -1.5, 1.5), fc.rot.Y - d.X * 0.004)
        end
        local cf = CFrame.fromOrientation(fc.rot.X, fc.rot.Y, 0)
        local m = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then m += cf.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then m -= cf.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then m += cf.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then m -= cf.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.E) then m += Vector3.yAxis end
        if UIS:IsKeyDown(Enum.KeyCode.Q) then m -= Vector3.yAxis end
        fc.pos += m * fc.vel
        Camera.CFrame = CFrame.new(fc.pos) * cf
    end)
end
Cam:Toggle({ Title = "Free Camera", Desc = "WASD move, Q/E desce/sobe, botão direito gira (PC)", Default = false,
    Callback = function(v) if v then iniciarFC() else pararFC() end end })
Cam:Slider({ Title = "Velocidade da Free Camera", Value = { Min = 1, Max = 10, Default = 2 },
    Callback = function(v) fc.vel = v end })

Cam:Button({ Title = "First Person", Desc = "Primeira pessoa",
    Callback = function() LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson end })
Cam:Button({ Title = "Third Person", Desc = "Terceira pessoa",
    Callback = function()
        LocalPlayer.CameraMode = Enum.CameraMode.Classic
        LocalPlayer.CameraMaxZoomDistance = 128
    end })
Cam:Slider({ Title = "Field of View", Value = { Min = 30, Max = 120, Default = 70 },
    Callback = function(v) Camera.FieldOfView = v end })

-- Camera Shake
local shake = 0
Cam:Toggle({ Title = "Camera Shake", Default = false,
    Callback = function(v)
        RunService:UnbindFromRenderStep("HubShake")
        if v then
            RunService:BindToRenderStep("HubShake", Enum.RenderPriority.Camera.Value + 1, function()
                local a = shake * 0.01
                Camera.CFrame = Camera.CFrame * CFrame.Angles(
                    (math.random() - 0.5) * a, (math.random() - 0.5) * a, (math.random() - 0.5) * a)
            end)
        end
    end })
Cam:Slider({ Title = "Intensidade do shake", Value = { Min = 1, Max = 20, Default = 5 },
    Callback = function(v) shake = v end })

------------------------------------------------------------------
-- Teleport
------------------------------------------------------------------
local Tp = Window:Tab({ Title = "Teleport", Icon = "map-pin" })
local alvo
local function listaJogadores()
    local l = {}
    for _, p in ipairs(Players:GetPlayers()) do if p ~= LocalPlayer then table.insert(l, p.Name) end end
    if #l == 0 then l = { "(nenhum jogador)" } end
    return l
end
local dd = Tp:Dropdown({ Title = "Escolha um jogador", Values = listaJogadores(),
    Callback = function(v) alvo = v end })
Tp:Button({ Title = "Atualizar lista", Callback = function()
    pcall(function() dd:Refresh(listaJogadores()) end)
end })
Tp:Button({ Title = "Teleport para o jogador", Callback = function()
    local p = alvo and Players:FindFirstChild(alvo)
    local tr = p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
    local r = getRoot()
    if tr and r then r.CFrame = tr.CFrame * CFrame.new(0, 0, 3)
    else notificar("Teleport", "Jogador inválido ou sem personagem") end
end })
Tp:Button({ Title = "Teleport para o spawn", Callback = function()
    local r = getRoot() if not r then return end
    local sp = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
    r.CFrame = sp and (sp.CFrame * CFrame.new(0, 5, 0)) or CFrame.new(0, 10, 0)
end })
local salvo
Tp:Button({ Title = "Salvar localização", Callback = function()
    local r = getRoot()
    if r then salvo = r.CFrame notificar("Localização", "Posição salva!") end
end })
Tp:Button({ Title = "Voltar à localização salva", Callback = function()
    local r = getRoot()
    if r and salvo then r.CFrame = salvo else notificar("Localização", "Nenhuma posição salva") end
end })

------------------------------------------------------------------
-- Information
------------------------------------------------------------------
local Inf = Window:Tab({ Title = "Informações", Icon = "info" })
local nomeJogo = "Desconhecido"
pcall(function() nomeJogo = MPS:GetProductInfo(game.PlaceId).Name end)

Inf:Paragraph({ Title = "Nome do jogador", Desc = LocalPlayer.Name .. " (" .. LocalPlayer.DisplayName .. ")" })
Inf:Paragraph({ Title = "User ID", Desc = tostring(LocalPlayer.UserId) })
Inf:Paragraph({ Title = "Nome do jogo", Desc = nomeJogo })
local pFps = Inf:Paragraph({ Title = "FPS", Desc = "..." })
local pPing = Inf:Paragraph({ Title = "Ping", Desc = "..." })
Inf:Paragraph({ Title = "Versão do Hub", Desc = CONFIG.Version })

local frames = 0
RunService.RenderStepped:Connect(function() frames += 1 end)
task.spawn(function()
    while task.wait(1) do
        local fps = frames frames = 0
        local ping = "?"
        pcall(function() ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValueString() end)
        pcall(function() pFps:SetDesc(tostring(fps)) end)
        pcall(function() pPing:SetDesc(tostring(ping)) end)
    end
end)

------------------------------------------------------------------
-- Reapply values upon rebirth
------------------------------------------------------------------
LocalPlayer.CharacterAdded:Connect(function(c)
    local h = c:WaitForChild("Humanoid", 10)
    task.wait(0.5)
    if not h then return end
    if S.SpeedOn then h.WalkSpeed = S.Speed end
    if S.JumpOn then h.UseJumpPower = true h.JumpPower = S.Jump end
    if S.Invis then aplicarInvis(true) end
    if S.God then
        ff = Instance.new("ForceField") ff.Visible = false ff.Parent = c
    end
end)

notificar("LoserHub", "Hub carregado!")
