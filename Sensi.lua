-- 99 Nights - Menú con pestañas: Casita y Pistolita (Autotalado + Teleport mejorados)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ============ GUI PRINCIPAL ============
local gui = Instance.new("ScreenGui")
gui.Name = "BosqueMenu"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 120, 0, 36)
toggleBtn.Position = UDim2.new(0, 20, 0, 20)
toggleBtn.Text = "☰ BOSQUE MOD"
toggleBtn.BackgroundColor3 = Color3.fromRGB(15, 25, 15)
toggleBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
toggleBtn.Font = Enum.Font.Code
toggleBtn.TextSize = 14
toggleBtn.BorderSizePixel = 0
toggleBtn.Active = true
toggleBtn.Draggable = true
toggleBtn.Parent = gui
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 6)

local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 300, 0, 360)
panel.Position = UDim2.new(0, 20, 0, 65)
panel.BackgroundColor3 = Color3.fromRGB(10, 18, 10)
panel.BorderSizePixel = 0
panel.Visible = false
panel.Active = true
panel.Draggable = true
panel.ClipsDescendants = true
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 8)
local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(100, 255, 100)
panelStroke.Thickness = 1
panelStroke.Parent = panel

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, -10, 0, 22)
titulo.Position = UDim2.new(0, 8, 0, 2)
titulo.BackgroundTransparency = 1
titulo.Text = "99 NIGHTS - BOSQUE"
titulo.TextColor3 = Color3.fromRGB(100, 255, 100)
titulo.Font = Enum.Font.Code
titulo.TextSize = 13
titulo.TextXAlignment = Enum.TextXAlignment.Left
titulo.Parent = panel

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 40, 1, -24)
sidebar.Position = UDim2.new(0, 0, 0, 24)
sidebar.BackgroundColor3 = Color3.fromRGB(5, 12, 5)
sidebar.BorderSizePixel = 0
sidebar.Parent = panel
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 8)

local function crearIcono(texto, posY)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 32, 0, 32)
    b.Position = UDim2.new(0, 4, 0, posY)
    b.Text = texto
    b.BackgroundColor3 = Color3.fromRGB(20, 35, 20)
    b.TextColor3 = Color3.fromRGB(100, 255, 100)
    b.Font = Enum.Font.Code
    b.TextSize = 16
    b.BorderSizePixel = 0
    b.Parent = sidebar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end

local casaIcono = crearIcono("🏠", 8)
local pistolIcono = crearIcono("🔫", 48)

local contenido = Instance.new("Frame")
contenido.Size = UDim2.new(1, -50, 1, -30)
contenido.Position = UDim2.new(0, 45, 0, 26)
contenido.BackgroundTransparency = 1
contenido.Parent = panel

local function crearPagina()
    local p = Instance.new("Frame")
    p.Size = UDim2.new(1, 0, 1, 0)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.Parent = contenido
    return p
end

local paginaCasa = crearPagina()
local paginaPistol = crearPagina()
local paginas = {paginaCasa, paginaPistol}
local iconos = {casaIcono, pistolIcono}

local function mostrarPagina(i)
    for idx, p in ipairs(paginas) do
        p.Visible = (idx == i)
        iconos[idx].BackgroundColor3 = (idx == i) and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
    end
end

casaIcono.MouseButton1Click:Connect(function() mostrarPagina(1) end)
pistolIcono.MouseButton1Click:Connect(function() mostrarPagina(2) end)

local abierto = false
toggleBtn.MouseButton1Click:Connect(function()
    abierto = not abierto
    panel.Visible = abierto
    toggleBtn.Text = abierto and "✕ BOSQUE MOD" or "☰ BOSQUE MOD"
    if abierto then mostrarPagina(1) end
end)

local function crearBotonPagina(pagina, texto, posY)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -10, 0, 28)
    b.Position = UDim2.new(0, 5, 0, posY)
    b.Text = texto
    b.BackgroundColor3 = Color3.fromRGB(20, 35, 20)
    b.TextColor3 = Color3.fromRGB(100, 255, 100)
    b.Font = Enum.Font.Code
    b.TextSize = 11
    b.BorderSizePixel = 0
    b.Parent = pagina
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    local s = Instance.new("UIStroke")
    s.Color = Color3.fromRGB(50, 150, 50)
    s.Thickness = 1
    s.Parent = b
    return b
end

-- ============ PÁGINA CASA ============
local wallBtn          = crearBotonPagina(paginaCasa, "Wallhack/Noclip: OFF", 4)
local floatingWallOpt  = crearBotonPagina(paginaCasa, "Floating Wallhack: OFF", 36)
local velBtn           = crearBotonPagina(paginaCasa, "Velocidad x15: OFF", 68)
local floatingVelOpt   = crearBotonPagina(paginaCasa, "Floating Velocidad: OFF", 100)
local infinitBtn       = crearBotonPagina(paginaCasa, "Infinit: OFF", 132)

-- ============ PÁGINA PISTOLA ============
local dmgBtn           = crearBotonPagina(paginaPistol, "Daño x5: OFF", 4)
local espBtn           = crearBotonPagina(paginaPistol, "ESP Distancia (equipo): OFF", 36)
local flyBtn           = crearBotonPagina(paginaPistol, "Volar: OFF", 68)
local floatingOptBtn   = crearBotonPagina(paginaPistol, "Floating Volar: OFF", 100)
local floatingInfOpt   = crearBotonPagina(paginaPistol, "Floating Infinit: OFF", 132)
local autoChopBtn      = crearBotonPagina(paginaPistol, "Autotalado: OFF", 164)
local teleportBtn      = crearBotonPagina(paginaPistol, "Teleport: OFF", 196)

-- ============ FLOATING WALLHACK ============
local floatingWall = Instance.new("TextButton")
floatingWall.Size = UDim2.new(0, 110, 0, 44)
floatingWall.Position = UDim2.new(0, 20, 0, 210)
floatingWall.Text = "WALL: OFF"
floatingWall.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
floatingWall.TextColor3 = Color3.fromRGB(100, 255, 100)
floatingWall.Font = Enum.Font.SourceSansBold
floatingWall.TextSize = 16
floatingWall.BorderSizePixel = 0
floatingWall.Active = true
floatingWall.Draggable = true
floatingWall.Visible = false
floatingWall.Parent = gui
Instance.new("UICorner", floatingWall).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", floatingWall).Color = Color3.fromRGB(100, 255, 100)

local floatingWallActivo = false
floatingWallOpt.MouseButton1Click:Connect(function()
    floatingWallActivo = not floatingWallActivo
    floatingWallOpt.Text = "Floating Wallhack: " .. (floatingWallActivo and "ON" or "OFF")
    floatingWallOpt.BackgroundColor3 = floatingWallActivo and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
    floatingWall.Visible = floatingWallActivo
end)

-- ============ FLOATING VELOCIDAD ============
local floatingVel = Instance.new("TextButton")
floatingVel.Size = UDim2.new(0, 110, 0, 44)
floatingVel.Position = UDim2.new(0, 140, 0, 210)
floatingVel.Text = "VEL: OFF"
floatingVel.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
floatingVel.TextColor3 = Color3.fromRGB(100, 255, 100)
floatingVel.Font = Enum.Font.SourceSansBold
floatingVel.TextSize = 16
floatingVel.BorderSizePixel = 0
floatingVel.Active = true
floatingVel.Draggable = true
floatingVel.Visible = false
floatingVel.Parent = gui
Instance.new("UICorner", floatingVel).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", floatingVel).Color = Color3.fromRGB(100, 255, 100)

local floatingVelActivo = false
floatingVelOpt.MouseButton1Click:Connect(function()
    floatingVelActivo = not floatingVelActivo
    floatingVelOpt.Text = "Floating Velocidad: " .. (floatingVelActivo and "ON" or "OFF")
    floatingVelOpt.BackgroundColor3 = floatingVelActivo and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
    floatingVel.Visible = floatingVelActivo
end)

-- ============ FLOATING INFINIT ============
local floatingInf = Instance.new("TextButton")
floatingInf.Size = UDim2.new(0, 110, 0, 44)
floatingInf.Position = UDim2.new(0, 20, 0, 260)
floatingInf.Text = "INF: OFF"
floatingInf.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
floatingInf.TextColor3 = Color3.fromRGB(100, 255, 100)
floatingInf.Font = Enum.Font.SourceSansBold
floatingInf.TextSize = 16
floatingInf.BorderSizePixel = 0
floatingInf.Active = true
floatingInf.Draggable = true
floatingInf.Visible = false
floatingInf.Parent = gui
Instance.new("UICorner", floatingInf).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", floatingInf).Color = Color3.fromRGB(100, 255, 100)

local floatingInfActivo = false
floatingInfOpt.MouseButton1Click:Connect(function()
    floatingInfActivo = not floatingInfActivo
    floatingInfOpt.Text = "Floating Infinit: " .. (floatingInfActivo and "ON" or "OFF")
    floatingInfOpt.BackgroundColor3 = floatingInfActivo and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
    floatingInf.Visible = floatingInfActivo
end)

-- ============ FLOATING VOLAR ============
local floatingFly = Instance.new("TextButton")
floatingFly.Size = UDim2.new(0, 110, 0, 44)
floatingFly.Position = UDim2.new(0, 140, 0, 260)
floatingFly.Text = "VOLAR"
floatingFly.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
floatingFly.TextColor3 = Color3.fromRGB(255, 255, 255)
floatingFly.Font = Enum.Font.SourceSansBold
floatingFly.TextSize = 18
floatingFly.BorderSizePixel = 0
floatingFly.Active = true
floatingFly.Draggable = true
floatingFly.Visible = false
floatingFly.Parent = gui
Instance.new("UICorner", floatingFly).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", floatingFly).Color = Color3.fromRGB(100, 255, 100)

local botonFlotanteActivo = false
floatingOptBtn.MouseButton1Click:Connect(function()
    botonFlotanteActivo = not botonFlotanteActivo
    floatingOptBtn.Text = "Floating Volar: " .. (botonFlotanteActivo and "ON" or "OFF")
    floatingOptBtn.BackgroundColor3 = botonFlotanteActivo and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
    floatingFly.Visible = botonFlotanteActivo
end)

-- ============ WALLHACK + NOCLIP ============
local wallActivo = false
local conexWall

local function iniciarWall()
    if conexWall then conexWall:Disconnect() end
    conexWall = RunService.Stepped:Connect(function()
        if not wallActivo then return end
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {char}
        local resultado = workspace:Raycast(hrp.Position, Vector3.new(0, -6, 0), params)
        local piso = resultado and resultado.Instance or nil
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then
                if piso and (p == piso or piso:IsDescendantOf(p)) then
                    p.CanCollide = true
                else
                    p.CanCollide = false
                end
            end
        end
    end)
end

local function detenerWall()
    if conexWall then conexWall:Disconnect() end
    local char = LocalPlayer.Character
    if char then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = true end
        end
    end
end

local function setWall(active)
    wallActivo = active
    wallBtn.Text = "Wallhack/Noclip: " .. (active and "ON" or "OFF")
    wallBtn.BackgroundColor3 = active and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
    floatingWall.Text = "WALL: " .. (active and "ON" or "OFF")
    floatingWall.BackgroundColor3 = active and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(10, 10, 10)
    if active then iniciarWall() else detenerWall() end
end

wallBtn.MouseButton1Click:Connect(function() setWall(not wallActivo) end)
floatingWall.MouseButton1Click:Connect(function() setWall(not wallActivo) end)

-- ============ VELOCIDAD x15 ============
local velActivo = false
local conexVel
local VEL_BASE = 16
local MULT = 15

local function mantenerVel()
    if not velActivo then return end
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = VEL_BASE * MULT end
end

local function setVel(active)
    velActivo = active
    velBtn.Text = "Velocidad x15: " .. (active and "ON" or "OFF")
    velBtn.BackgroundColor3 = active and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
    floatingVel.Text = "VEL: " .. (active and "ON" or "OFF")
    floatingVel.BackgroundColor3 = active and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(10, 10, 10)
    if active then
        if conexVel then conexVel:Disconnect() end
        conexVel = RunService.Heartbeat:Connect(mantenerVel)
        mantenerVel()
    else
        if conexVel then conexVel:Disconnect() end
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = VEL_BASE end
    end
end

velBtn.MouseButton1Click:Connect(function() setVel(not velActivo) end)
floatingVel.MouseButton1Click:Connect(function() setVel(not velActivo) end)

-- ============ INFINIT ============
local infinitActivo = false
local conexInfinit

local function activarInfinit()
    if conexInfinit then conexInfinit:Disconnect() end
    conexInfinit = UserInputService.JumpRequest:Connect(function()
        if not infinitActivo then return end
        local character = LocalPlayer.Character
        if character and character:FindFirstChild("Humanoid") then
            character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)
end

local function setInfinit(active)
    infinitActivo = active
    infinitBtn.Text = "Infinit: " .. (active and "ON" or "OFF")
    infinitBtn.BackgroundColor3 = active and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
    floatingInf.Text = "INF: " .. (active and "ON" or "OFF")
    floatingInf.BackgroundColor3 = active and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(10, 10, 10)
    if active then activarInfinit() end
end

infinitBtn.MouseButton1Click:Connect(function() setInfinit(not infinitActivo) end)
floatingInf.MouseButton1Click:Connect(function() setInfinit(not infinitActivo) end)

-- ============ DAÑO x5 ============
local dmgActivo = false
local MULT_DMG = 5
local hooksHechos = {}
local conexDmg

local function hookRemote(remote)
    if not remote:IsA("RemoteEvent") or hooksHechos[remote] then return end
    hooksHechos[remote] = true
    local fireServerOriginal = remote.FireServer
    local nuevaFunc = function(self, ...)
        if not dmgActivo then return fireServerOriginal(self, ...) end
        local args = {...}
        for i, v in ipairs(args) do
            if type(v) == "number" and v > 0 and v < 500 then
                args[i] = v * MULT_DMG
            end
        end
        return fireServerOriginal(self, table.unpack(args))
    end
    if newcclosure then
        remote.FireServer = newcclosure(nuevaFunc)
    else
        remote.FireServer = nuevaFunc
    end
end

local takeDamageOriginal = nil
local function hookTakeDamage()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if not hum or takeDamageOriginal then return end
    takeDamageOriginal = hum.TakeDamage
    hum.TakeDamage = function(self, cantidad)
        if dmgActivo and type(cantidad) == "number" then
            cantidad = cantidad * MULT_DMG
        end
        return takeDamageOriginal(self, cantidad)
    end
end

local function hookearTool(tool)
    if not tool then return end
    for _, obj in ipairs(tool:GetDescendants()) do
        if obj:IsA("RemoteEvent") then
            local n = obj.Name:lower()
            if n:find("damage") or n:find("hit") or n:find("attack") or n:find("dmg") then
                hookRemote(obj)
            end
        end
    end
end

dmgBtn.MouseButton1Click:Connect(function()
    dmgActivo = not dmgActivo
    dmgBtn.Text = "Daño x5: " .. (dmgActivo and "ON" or "OFF")
    dmgBtn.BackgroundColor3 = dmgActivo and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
    if dmgActivo then
        hookTakeDamage()
        local char = LocalPlayer.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if tool then hookearTool(tool) end
        if conexDmg then conexDmg:Disconnect() end
        if char then
            conexDmg = char.ChildAdded:Connect(function(obj)
                if obj:IsA("Tool") then
                    task.wait(0.1)
                    hookearTool(obj)
                end
            end)
        end
    else
        if conexDmg then conexDmg:Disconnect() end
    end
end)

-- ============ ESP DISTANCIA (equipo) ============
local espActivo = false
local distLabels = {}

local function esCompanero(jugador)
    if jugador == LocalPlayer then return false end
    if jugador.Team and LocalPlayer.Team and jugador.Team == LocalPlayer.Team then
        return true
    end
    local char = jugador.Character
    if char and char:GetAttribute("Companero") then return true end
    if jugador:GetAttribute("Companero") then return true end
    local n = jugador.Name:lower()
    if n:find("companero") or n:find("ally") or n:find("friend") then return true end
    return false
end

local function crearLabel(jugador, parte)
    local bb = Instance.new("BillboardGui")
    bb.Name = "ESP_Distancia_Equipo"
    bb.Size = UDim2.new(0, 120, 0, 22)
    bb.StudsOffsetWorldSpace = Vector3.new(0, -(parte.Size.Y / 2) - 0.3, 0)
    bb.AlwaysOnTop = true
    bb.Parent = parte

    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, 0, 1, 0)
    txt.BackgroundTransparency = 1
    txt.Text = "0m"
    txt.TextColor3 = Color3.fromRGB(100, 255, 100)
    txt.Font = Enum.Font.Code
    txt.TextSize = 13
    txt.TextStrokeTransparency = 0
    txt.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    txt.Parent = bb

    distLabels[jugador] = {billboard = bb, texto = txt, parte = parte}
end

local function quitarDistancias()
    for _, data in pairs(distLabels) do
        if data.billboard and data.billboard.Parent then data.billboard:Destroy() end
    end
    distLabels = {}
end

RunService.RenderStepped:Connect(function()
    if not espActivo then
        if next(distLabels) then quitarDistancias() end
        return
    end

    for jugador, data in pairs(distLabels) do
        local char = jugador.Character
        local cabeza = char and char:FindFirstChild("Head")
        if not cabeza or not esCompanero(jugador) then
            if data.billboard and data.billboard.Parent then data.billboard:Destroy() end
            distLabels[jugador] = nil
        end
    end

    local miPos = Camera.CFrame.Position
    for _, j in ipairs(Players:GetPlayers()) do
        if esCompanero(j) then
            local char = j.Character
            local cabeza = char and char:FindFirstChild("Head")
            if cabeza then
                local data = distLabels[j]
                if not data or not data.billboard.Parent then
                    crearLabel(j, cabeza)
                    data = distLabels[j]
                end
                local dist = (cabeza.Position - miPos).Magnitude
                data.billboard.StudsOffsetWorldSpace = Vector3.new(0, -(cabeza.Size.Y / 2) - 0.3, 0)
                data.texto.Text = string.format("%.0fm", dist)
            end
        end
    end
end)

espBtn.MouseButton1Click:Connect(function()
    espActivo = not espActivo
    espBtn.Text = "ESP Distancia (equipo): " .. (espActivo and "ON" or "OFF")
    espBtn.BackgroundColor3 = espActivo and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
    if not espActivo then quitarDistancias() end
end)

-- ============ VOLAR ============
local flying = false
local flySpeed = 50
local linearVelocity, alignOrientation, attachment

local function startFlying()
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not rootPart then return end
    flying = true
    attachment = Instance.new("Attachment", rootPart)
    linearVelocity = Instance.new("LinearVelocity")
    linearVelocity.Attachment0 = attachment
    linearVelocity.MaxForce = 9e9
    linearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
    linearVelocity.Parent = rootPart
    alignOrientation = Instance.new("AlignOrientation")
    alignOrientation.Attachment0 = attachment
    alignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
    alignOrientation.RigidityEnabled = true
    alignOrientation.Parent = rootPart
    humanoid.PlatformStand = true
    flyBtn.Text = "Volar: ON"
    flyBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 60)
    floatingFly.Text = "DETENER"
    floatingFly.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
end

local function stopFlying()
    flying = false
    if linearVelocity then linearVelocity:Destroy() end
    if alignOrientation then alignOrientation:Destroy() end
    if attachment then attachment:Destroy() end
    linearVelocity, alignOrientation, attachment = nil, nil, nil
    local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid.PlatformStand = false end
    flyBtn.Text = "Volar: OFF"
    flyBtn.BackgroundColor3 = Color3.fromRGB(20, 35, 20)
    floatingFly.Text = "VOLAR"
    floatingFly.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
end

flyBtn.MouseButton1Click:Connect(function()
    if flying then stopFlying() else startFlying() end
end)
floatingFly.MouseButton1Click:Connect(function()
    if flying then stopFlying() else startFlying() end
end)

RunService.Heartbeat:Connect(function()
    if flying and linearVelocity and alignOrientation then
        local character = LocalPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return end
        alignOrientation.CFrame = Camera.CFrame
        local moveDir = humanoid.MoveDirection
        if moveDir.Magnitude > 0.1 then
            local direction = (Camera.CFrame.LookVector * moveDir.Z) + (Camera.CFrame.RightVector * moveDir.X)
            linearVelocity.VectorVelocity = direction * flySpeed
        else
            linearVelocity.VectorVelocity = Vector3.new(0, 0, 0)
        end
    end
end)

-- ============ AUTOTALADO (MEJORADO) ============
local autoChopActivo = false
local conexAutoChop
local radioAutotalado = 40
local cooldownChop = 0.2
local ultimoChop = 0

local function esArbol(obj)
    local n = obj.Name:lower()
    if n:find("tree") or n:find("arbol") or n:find("log") or n:find("pine") or n:find("oak") or n:find("wood") then
        return true
    end
    if obj:GetAttribute("Tree") or obj:GetAttribute("Arbol") or obj:GetAttribute("Wood") then
        return true
    end
    if obj:IsA("Model") then
        for _, hijo in ipairs(obj:GetChildren()) do
            local hn = hijo.Name:lower()
            if hn == "trunk" or hn == "wood" or hn == "log" or hn == "tree" then
                return true
            end
        end
    end
    return false
end

local function getParteArbol(obj)
    if obj:IsA("BasePart") then return obj end
    if obj:IsA("Model") then
        return obj:FindFirstChild("Trunk") or obj:FindFirstChild("Wood") or obj:FindFirstChild("Log") or obj.PrimaryPart
    end
    return nil
end

local function getArbolesCercanos()
    local arboles = {}
    local miChar = LocalPlayer.Character
    local miHRP = miChar and miChar:FindFirstChild("HumanoidRootPart")
    if not miHRP then return arboles end

    for _, obj in ipairs(workspace:GetDescendants()) do
        if (obj:IsA("Model") or obj:IsA("BasePart")) and esArbol(obj) then
            local parte = getParteArbol(obj)
            if parte and parte:IsA("BasePart") then
                local dist = (parte.Position - miHRP.Position).Magnitude
                if dist <= radioAutotalado then
                    table.insert(arboles, {modelo = obj, parte = parte, distancia = dist})
                end
            end
        end
    end
    table.sort(arboles, function(a, b) return a.distancia < b.distancia end)
    return arboles
end

local function golpearArbol(arbol)
    local char = LocalPlayer.Character
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then return end
    pcall(function() tool:Activate() end)
    for _, obj in ipairs(tool:GetDescendants()) do
        if obj:IsA("RemoteEvent") then
            local n = obj.Name:lower()
            if n:find("chop") or n:find("hit") or n:find("damage") or n:find("tree") or n:find("attack") then
                pcall(function() obj:FireServer(arbol.modelo) end)
            end
        end
    end
end

autoChopBtn.MouseButton1Click:Connect(function()
    autoChopActivo = not autoChopActivo
    if autoChopActivo then
        if conexAutoChop then conexAutoChop:Disconnect() end
        conexAutoChop = RunService.Heartbeat:Connect(function()
            if not autoChopActivo then return end
            local ahora = tick()
            if ahora - ultimoChop < cooldownChop then return end
            ultimoChop = ahora
            local arboles = getArbolesCercanos()
            autoChopBtn.Text = "Autotalado: ON (" .. #arboles .. ")"
            if #arboles > 0 then golpearArbol(arboles[1]) end
        end)
        autoChopBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 60)
    else
        if conexAutoChop then conexAutoChop:Disconnect() end
        autoChopBtn.Text = "Autotalado: OFF"
        autoChopBtn.BackgroundColor3 = Color3.fromRGB(20, 35, 20)
    end
end)

-- ============ TELEPORT (al jugador más cercano) ============
local teleportActivo = false
local ultimoTeleport = 0
local cooldownTeleport = 1.5
local radioTeleport = 60

teleportBtn.MouseButton1Click:Connect(function()
    teleportActivo = not teleportActivo
    teleportBtn.Text = "Teleport: " .. (teleportActivo and "ON" or "OFF")
    teleportBtn.BackgroundColor3 = teleportActivo and Color3.fromRGB(0, 100, 60) or Color3.fromRGB(20, 35, 20)
end)

RunService.Heartbeat:Connect(function()
    if not teleportActivo then return end
    local ahora = tick()
    if ahora - ultimoTeleport < cooldownTeleport then return end

    local miChar = LocalPlayer.Character
    local miHRP = miChar and miChar:FindFirstChild("HumanoidRootPart")
    if not miHRP then return end

    local mejorHRP, mejorDist = nil, math.huge
    for _, j in ipairs(Players:GetPlayers()) do
        if j ~= LocalPlayer and j.Character then
            local hrp = j.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local d = (hrp.Position - miHRP.Position).Magnitude
                if d < mejorDist and d <= radioTeleport and d > 4 then
                    mejorHRP, mejorDist = hrp, d
                end
            end
        end
    end

    if mejorHRP then
        ultimoTeleport = ahora
        miHRP.CFrame = CFrame.new(mejorHRP.Position + Vector3.new(0, 3, 0))
    end
end)

-- ============ RESPAWN ============
LocalPlayer.CharacterAdded:Connect(function(c)
    task.wait(0.5)
    if velActivo then mantenerVel() end
    if wallActivo then iniciarWall() end
    if infinitActivo then activarInfinit() end
    if dmgActivo then
        hookTakeDamage()
        local tool = c:FindFirstChildOfClass("Tool")
        if tool then hookearTool(tool) end
        if conexDmg then conexDmg:Disconnect() end
        conexDmg = c.ChildAdded:Connect(function(obj)
            if obj:IsA("Tool") then
                task.wait(0.1)
                hookearTool(obj)
            end
        end)
    end
    if espActivo then quitarDistancias() end
    if flying then stopFlying() end
end)
