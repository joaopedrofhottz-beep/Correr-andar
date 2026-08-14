herelocal Players = game:GetService("Players")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

-- Configurações de velocidade
local WALK_SPEED = 8     -- Velocidade de caminhada lenta
local SPRINT_SPEED = 22  -- Velocidade ao correr
local FOV_WALK = 70       -- Campo de visão normal
local FOV_SPRINT = 85     -- Campo de visão ao correr

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local isSprinting = false

-- Alterna o estado de corrida
local function toggleSprint()
	isSprinting = not isSprinting
	
	-- Efeito visual de FOV na Câmera
	local targetFOV = isSprinting and FOV_SPRINT or FOV_WALK
	TweenService:Create(camera, TweenInfo.new(0.3), {FieldOfView = targetFOV}):Play()
end

-- Loop contínuo para FORÇAR a velocidade em qualquer jogo
RunService.RenderStepped:Connect(function()
	local character = player.Character
	if character then
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			-- Define a velocidade continuamente para o jogo não sobrescrever
			humanoid.WalkSpeed = isSprinting and SPRINT_SPEED or WALK_SPEED
		end
	end
end)

-- Suporte para Teclado (Tecla Shift Esquerdo no PC)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.LeftShift then
		toggleSprint()
	end
end)

-- Suporte para Mobile (Criar botão na tela)
local function handleMobileAction(actionName, inputState, inputObject)
	if inputState == Enum.UserInputState.Begin then
		toggleSprint()
	end
end

ContextActionService:BindAction("SprintToggle", handleMobileAction, true, Enum.KeyCode.ButtonR2)
ContextActionService:SetPosition("SprintToggle", UDim2.new(0.7, 0, 0.5, 0))
ContextActionService:SetTitle("SprintToggle", "Correr/Andar")
