-- Script de Mouse Lock/Unlock para Roblox Mobile
-- Coloque este script em StarterPlayerScripts (LocalScript)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local mouse = player:GetMouse()

-- Verificar se tem suporte para mouse
if not UserInputService.MouseEnabled then
    return -- Sair se não há mouse
end

-- Criar ScreenGui com DisplayOrder alto para ficar acima de outros menus
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MouseLockGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 999999999 -- Valor muito alto para ficar acima de tudo
screenGui.IgnoreGuiInset = true -- Ignora as margens padrão da GUI
screenGui.Parent = playerGui

-- Frame principal (aumentado para acomodar nova opção)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 220, 0, 220)
mainFrame.Position = UDim2.new(1, -240, 0, 20)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.ZIndex = 10 -- ZIndex alto para garantir visibilidade
mainFrame.Parent = screenGui

-- Cantos arredondados
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = mainFrame

-- Título
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.new(1, -10, 0, 30)
titleLabel.Position = UDim2.new(0, 5, 0, 5)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Mouse Control"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBold
titleLabel.ZIndex = 11
titleLabel.Parent = mainFrame

-- Botão principal de toggle
local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Size = UDim2.new(1, -20, 0, 40)
toggleButton.Position = UDim2.new(0, 10, 0, 40)
toggleButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
toggleButton.BorderSizePixel = 0
toggleButton.Text = "🖱️ MOSTRAR CURSOR"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextScaled = true
toggleButton.Font = Enum.Font.GothamBold
toggleButton.ZIndex = 11
toggleButton.Parent = mainFrame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 6)
toggleCorner.Parent = toggleButton

-- Status label
local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "StatusLabel"
statusLabel.Size = UDim2.new(1, -10, 0, 20)
statusLabel.Position = UDim2.new(0, 5, 0, 85)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Cursor: Oculto (Camera Livre)"
statusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
statusLabel.TextScaled = true
statusLabel.Font = Enum.Font.Gotham
statusLabel.ZIndex = 11
statusLabel.Parent = mainFrame

-- Seção de Bind de Tecla
local bindFrame = Instance.new("Frame")
bindFrame.Name = "BindFrame"
bindFrame.Size = UDim2.new(1, -20, 0, 50)
bindFrame.Position = UDim2.new(0, 10, 0, 110)
bindFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
bindFrame.BorderSizePixel = 0
bindFrame.ZIndex = 11
bindFrame.Parent = mainFrame

local bindCorner = Instance.new("UICorner")
bindCorner.CornerRadius = UDim.new(0, 4)
bindCorner.Parent = bindFrame

-- Label do bind
local bindLabel = Instance.new("TextLabel")
bindLabel.Name = "BindLabel"
bindLabel.Size = UDim2.new(0, 60, 1, 0)
bindLabel.Position = UDim2.new(0, 5, 0, 0)
bindLabel.BackgroundTransparency = 1
bindLabel.Text = "Tecla:"
bindLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
bindLabel.TextScaled = true
bindLabel.Font = Enum.Font.Gotham
bindLabel.TextXAlignment = Enum.TextXAlignment.Left
bindLabel.ZIndex = 12
bindLabel.Parent = bindFrame

-- Botão de bind atual
local bindButton = Instance.new("TextButton")
bindButton.Name = "BindButton"
bindButton.Size = UDim2.new(0, 60, 0, 30)
bindButton.Position = UDim2.new(0, 50, 0, 10)
bindButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
bindButton.BorderSizePixel = 0
bindButton.Text = "SHIFT"
bindButton.TextColor3 = Color3.fromRGB(255, 255, 255)
bindButton.TextScaled = true
bindButton.Font = Enum.Font.GothamBold
bindButton.ZIndex = 12
bindButton.Parent = bindFrame

local bindBtnCorner = Instance.new("UICorner")
bindBtnCorner.CornerRadius = UDim.new(0, 3)
bindBtnCorner.Parent = bindButton

-- Botão de resetar bind
local resetBindBtn = Instance.new("TextButton")
resetBindBtn.Name = "ResetBindBtn"
resetBindBtn.Size = UDim2.new(0, 40, 0, 30)
resetBindBtn.Position = UDim2.new(0, 120, 0, 10)
resetBindBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 50)
resetBindBtn.BorderSizePixel = 0
resetBindBtn.Text = "↻"
resetBindBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetBindBtn.TextScaled = true
resetBindBtn.Font = Enum.Font.GothamBold
resetBindBtn.ZIndex = 12
resetBindBtn.Parent = bindFrame

local resetBtnCorner = Instance.new("UICorner")
resetBtnCorner.CornerRadius = UDim.new(0, 3)
resetBtnCorner.Parent = resetBindBtn

-- Seção Shift Lock Mode
local shiftLockFrame = Instance.new("Frame")
shiftLockFrame.Name = "ShiftLockFrame"
shiftLockFrame.Size = UDim2.new(1, -20, 0, 40)
shiftLockFrame.Position = UDim2.new(0, 10, 0, 170)
shiftLockFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
shiftLockFrame.BorderSizePixel = 0
shiftLockFrame.ZIndex = 11
shiftLockFrame.Parent = mainFrame

local shiftLockCorner = Instance.new("UICorner")
shiftLockCorner.CornerRadius = UDim.new(0, 4)
shiftLockCorner.Parent = shiftLockFrame

-- Label do Shift Lock
local shiftLockLabel = Instance.new("TextLabel")
shiftLockLabel.Name = "ShiftLockLabel"
shiftLockLabel.Size = UDim2.new(0, 120, 1, 0)
shiftLockLabel.Position = UDim2.new(0, 5, 0, 0)
shiftLockLabel.BackgroundTransparency = 1
shiftLockLabel.Text = "Shift Lock Mode:"
shiftLockLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
shiftLockLabel.TextScaled = true
shiftLockLabel.Font = Enum.Font.Gotham
shiftLockLabel.TextXAlignment = Enum.TextXAlignment.Left
shiftLockLabel.ZIndex = 12
shiftLockLabel.Parent = shiftLockFrame

-- Toggle Shift Lock
local shiftLockToggle = Instance.new("TextButton")
shiftLockToggle.Name = "ShiftLockToggle"
shiftLockToggle.Size = UDim2.new(0, 70, 0, 25)
shiftLockToggle.Position = UDim2.new(0, 130, 0, 7.5)
shiftLockToggle.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
shiftLockToggle.BorderSizePixel = 0
shiftLockToggle.Text = "OFF"
shiftLockToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
shiftLockToggle.TextScaled = true
shiftLockToggle.Font = Enum.Font.GothamBold
shiftLockToggle.ZIndex = 12
shiftLockToggle.Parent = shiftLockFrame

local shiftLockToggleCorner = Instance.new("UICorner")
shiftLockToggleCorner.CornerRadius = UDim.new(0, 3)
shiftLockToggleCorner.Parent = shiftLockToggle

-- Botão de minimizar
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Name = "MinimizeBtn"
minimizeBtn.Size = UDim2.new(0, 20, 0, 20)
minimizeBtn.Position = UDim2.new(1, -25, 0, 5)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Text = "−"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextScaled = true
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.ZIndex = 11
minimizeBtn.Parent = mainFrame

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 3)
minCorner.Parent = minimizeBtn

-- Variáveis de controle
local isMouseLocked = true -- Começa com cursor oculto (modo camera livre)
local isMinimized = false
local isBindingKey = false
local isGuiVisible = true -- Nova variável para controlar visibilidade da GUI
local isShiftLockEnabled = false -- Nova variável para controlar Shift Lock
local currentBindKey = Enum.KeyCode.LeftShift -- Tecla padrão

-- Referências do jogador para Shift Lock
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Função para atualizar referências do personagem
local function updateCharacterReferences()
    character = player.Character
    if character then
        humanoid = character:FindFirstChild("Humanoid")
        rootPart = character:FindFirstChild("HumanoidRootPart")
    end
end

-- Conectar para quando o personagem spawnar
player.CharacterAdded:Connect(updateCharacterReferences)

-- Função para alternar o estado do mouse
local function toggleMouseLock()
    isMouseLocked = not isMouseLocked
    
    if isMouseLocked then
        -- CURSOR OCULTO - Modo camera livre (como shift lock)
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        UserInputService.MouseIconEnabled = false
        
        -- Aplicar Shift Lock se estiver ativado
        if isShiftLockEnabled and humanoid then
            humanoid.AutoRotate = false
        end
        
        toggleButton.Text = "🖱️ MOSTRAR CURSOR"
        toggleButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
        statusLabel.Text = "Cursor: Oculto (Camera Livre)"
        statusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
        
    else
        -- CURSOR VISÍVEL - Modo normal
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true
        
        -- Desativar Shift Lock
        if humanoid then
            humanoid.AutoRotate = true
        end
        
        toggleButton.Text = "🔒 TRAVAR CAMERA"
        toggleButton.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
        statusLabel.Text = "Cursor: Visível (Modo Normal)"
        statusLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    end
end

-- Função para alternar Shift Lock Mode
local function toggleShiftLock()
    if not isGuiVisible then return end -- Não permite toggle se GUI está oculta
    
    isShiftLockEnabled = not isShiftLockEnabled
    
    if isShiftLockEnabled then
        shiftLockToggle.Text = "ON"
        shiftLockToggle.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
        
        -- Se o cursor está oculto, aplicar shift lock imediatamente
        if isMouseLocked and humanoid then
            humanoid.AutoRotate = false
        end
    else
        shiftLockToggle.Text = "OFF"
        shiftLockToggle.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
        
        -- Restaurar rotação automática
        if humanoid then
            humanoid.AutoRotate = true
        end
    end
end

-- Função para alternar visibilidade da GUI (F11)
local function toggleGuiVisibility()
    isGuiVisible = not isGuiVisible
    
    if isGuiVisible then
        -- Mostrar GUI com animação
        mainFrame.Visible = true
        local showTween = TweenService:Create(
            mainFrame,
            TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {
                Size = isMinimized and UDim2.new(0, 220, 0, 35) or UDim2.new(0, 220, 0, 220),
                Position = UDim2.new(1, -240, 0, 20)
            }
        )
        showTween:Play()
    else
        -- Esconder GUI com animação
        local hideTween = TweenService:Create(
            mainFrame,
            TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In),
            {
                Size = UDim2.new(0, 0, 0, 0),
                Position = UDim2.new(1, -110, 0, 20)
            }
        )
        hideTween:Play()
        
        hideTween.Completed:Connect(function()
            mainFrame.Visible = false
        end)
    end
end

-- Função para minimizar/maximizar
local function toggleMinimize()
    if not isGuiVisible then return end -- Não permite minimizar se GUI está oculta
    
    isMinimized = not isMinimized
    
    local targetSize = isMinimized and UDim2.new(0, 220, 0, 35) or UDim2.new(0, 220, 0, 220)
    local targetText = isMinimized and "+" or "−"
    
    local tween = TweenService:Create(
        mainFrame,
        TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Size = targetSize}
    )
    
    tween:Play()
    minimizeBtn.Text = targetText
end

-- Função para converter KeyCode em texto legível
local function keyCodeToString(keyCode)
    local keyName = string.gsub(tostring(keyCode), "Enum.KeyCode.", "")
    
    -- Casos especiais para nomes mais amigáveis
    if keyName == "LeftShift" or keyName == "RightShift" then
        return "SHIFT"
    elseif keyName == "LeftControl" or keyName == "RightControl" then
        return "CTRL"
    elseif keyName == "LeftAlt" or keyName == "RightAlt" then
        return "ALT"
    elseif keyName == "Space" then
        return "SPACE"
    elseif keyName == "Return" then
        return "ENTER"
    elseif keyName == "BackSlash" then
        return "\\"
    elseif keyName == "Slash" then
        return "/"
    elseif keyName == "Period" then
        return "."
    elseif keyName == "Comma" then
        return ","
    elseif keyName == "F11" then
        return "F11"
    else
        return keyName
    end
end

-- Função para iniciar bind de tecla
local function startKeyBinding()
    if not isGuiVisible then return end -- Não permite bind se GUI está oculta
    
    isBindingKey = true
    bindButton.Text = "..."
    bindButton.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
    statusLabel.Text = "Pressione qualquer tecla..."
    statusLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
end

-- Função para resetar bind para padrão
local function resetKeyBind()
    if not isGuiVisible then return end -- Não permite reset se GUI está oculta
    
    currentBindKey = Enum.KeyCode.LeftShift
    bindButton.Text = keyCodeToString(currentBindKey)
    bindButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    
    if isMouseLocked then
        statusLabel.Text = "Cursor: Oculto (Camera Livre)"
        statusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
    else
        statusLabel.Text = "Cursor: Visível (Modo Normal)"
        statusLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    end
end

-- Conectar eventos
toggleButton.MouseButton1Click:Connect(toggleMouseLock)
minimizeBtn.MouseButton1Click:Connect(toggleMinimize)
bindButton.MouseButton1Click:Connect(startKeyBinding)
resetBindBtn.MouseButton1Click:Connect(resetKeyBind)
shiftLockToggle.MouseButton1Click:Connect(toggleShiftLock) -- Novo evento

-- Sistema para Shift Lock - Rotacionar personagem com a câmera
game:GetService("RunService").Heartbeat:Connect(function()
    if isShiftLockEnabled and isMouseLocked and character and humanoid and rootPart then
        if humanoid.Health > 0 then
            local camera = workspace.CurrentCamera
            if camera then
                -- Pegar a direção da câmera (apenas Y-axis rotation)
                local cameraCFrame = camera.CFrame
                local _, yRotation, _ = cameraCFrame:toEulerAnglesYXZ()
                
                -- Aplicar rotação ao personagem
                rootPart.CFrame = CFrame.new(rootPart.Position) * CFrame.Angles(0, yRotation, 0)
            end
        end
    end
end)

-- Sistema de bind de teclas e controle da GUI
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    -- F11 para mostrar/ocultar GUI (sempre funciona, mesmo com GUI oculta)
    if input.KeyCode == Enum.KeyCode.F11 then
        toggleGuiVisibility()
        return
    end
    
    -- Se estamos no modo de binding, capturar a próxima tecla
    if isBindingKey and isGuiVisible then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            -- Não permitir F11 como bind (reservado para mostrar/ocultar GUI)
            if input.KeyCode == Enum.KeyCode.F11 then
                statusLabel.Text = "F11 é reservado para mostrar/ocultar GUI!"
                statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
                wait(2)
                if isMouseLocked then
                    statusLabel.Text = "Cursor: Oculto (Camera Livre)"
                    statusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
                else
                    statusLabel.Text = "Cursor: Visível (Modo Normal)"
                    statusLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
                end
                return
            end
            
            currentBindKey = input.KeyCode
            bindButton.Text = keyCodeToString(currentBindKey)
            bindButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
            isBindingKey = false
            
            -- Restaurar status
            if isMouseLocked then
                statusLabel.Text = "Cursor: Oculto (Camera Livre)"
                statusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
            else
                statusLabel.Text = "Cursor: Visível (Modo Normal)"
                statusLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
            end
        end
        return
    end
    
    -- Verificar se a tecla bindada foi pressionada
    if input.KeyCode == currentBindKey then
        toggleMouseLock()
    end
end)

-- Detecção automática quando o jogador pressiona Escape
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.Escape and not gameProcessed then
        -- Se ESC for pressionado, mostrar cursor automaticamente
        if isMouseLocked then
            toggleMouseLock()
        end
    end
end)

-- Inicializar no modo correto
toggleMouseLock() -- Chama uma vez para definir o estado inicial

-- Animação de entrada
mainFrame.Size = UDim2.new(0, 0, 0, 0)
mainFrame.Position = UDim2.new(1, -110, 0, 20)

local entranceTween = TweenService:Create(
    mainFrame,
    TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    {
        Size = UDim2.new(0, 220, 0, 220),
        Position = UDim2.new(1, -240, 0, 20)
    }
)

entranceTween:Play()

-- Função para detectar se o mouse está conectado
spawn(function()
    while wait(2) do
        if not UserInputService.MouseEnabled then
            screenGui:Destroy()
            break
        end
    end
end)

print("✅ Mouse Lock/Unlock carregado!")
print("📱 Use o botão na tela ou sua tecla bindada para alternar")
print("⌨️ Clique em 'SHIFT' para bindar uma nova tecla")
print("🎮 ESC automaticamente mostra o cursor")
print("🖥️ Pressione F11 para mostrar/ocultar a GUI")
print("🔄 Use 'Shift Lock Mode' para travar o personagem com a câmera")
