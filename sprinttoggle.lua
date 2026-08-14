herelocal Players = game:GetService("Players")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- Configurações de velocidade
local WALK_SPEED = 8    -- Velocidade de caminhada lenta (padrão do Roblox é 16)
local SPRINT_SPEED = 22  -- Velocidade ao correr
local FOV_WALK = 70      -- Campo de visão normal
local FOV_SPRINT = 85    -- Campo de visão ao correr

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local isSprinting = false

-- Função para atualizar a velocidade e a câmera
local function toggleSprint()
	local character = player.Character
	if not character then return end
	
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return end

	isSprinting = not isSprinting

	if isSprinting then
		humanoid.WalkSpeed = SPRINT_SPEED
		TweenService:Create(camera, TweenInfo.new(0.4), {FieldOfView = FOV_SPRINT}):Play()
	else
		humanoid.WalkSpeed = WALK_SPEED
		TweenService:Create(camera, TweenInfo.new(0.4), {FieldOfView = FOV_WALK}):Play()
	end
end

-- Ajusta a velocidade inicial quando o personagem renasce
local function onCharacterAdded(char)
	local humanoid = char:WaitForChild("Humanoid")
	humanoid.WalkSpeed = WALK_SPEED
	isSprinting = false
end

if player.Character then
	onCharacterAdded(player.Character)
end
player.CharacterAdded:Connect(onCharacterAdded)

-- Suporte para Computador (Tecla Shift Esquerdo)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.LeftShift then
		toggleSprint()
	end
end)

-- Suporte para Celular (Botão na Tela)
local function handleMobileAction(actionName, inputState, inputObject)
	if inputState == Enum.UserInputState.Begin then
		toggleSprint()
	end
end

ContextActionService:BindAction("SprintToggle", handleMobileAction, true, Enum.KeyCode.ButtonR2)
ContextActionService:SetPosition("SprintToggle", UDim2.new(0.7, 0, 0.5, 0))
ContextActionService:SetTitle("SprintToggle", "Correr/Andar")
