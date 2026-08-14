here-- Limpa instâncias anteriores para não duplicar se rodar duas vezes
if game.CoreGui:FindFirstChild("SprintToggleUI") then game.CoreGui:FindFirstChild("SprintToggleUI"):Destroy() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- Configurações
local WALK_SPEED = 8    -- Velocidade de caminhada
local SPRINT_SPEED = 22 -- Velocidade de corrida
local isSprinting = false

-- Criação da Interface (UI)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SprintToggleUI"
screenGui.Parent = game.CoreGui -- CoreGui costuma ser mais estável que PlayerGui
screenGui.ResetOnSpawn = false

local button = Instance.new("TextButton")
button.Parent = screenGui
button.Size = UDim2.new(0, 120, 0, 50)
button.Position = UDim2.new(0.1, 0, 0.4, 0) -- Posição inicial
button.Text = "Andando"
button.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
button.TextColor3 = Color3.new(1, 1, 1)
button.Draggable = true -- Permite mover o botão na tela
button.Active = true

-- Lógica do Toggle
button.MouseButton1Click:Connect(function()
	isSprinting = not isSprinting
	button.Text = isSprinting and "Correndo" or "Andando"
	button.BackgroundColor3 = isSprinting and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
end)

-- Loop "Anti-Game": Força a velocidade a cada frame (impede que scripts do jogo mudem sua speed)
RunService.Heartbeat:Connect(function()
	local char = player.Character
	if char and char:FindFirstChild("Humanoid") then
		local humanoid = char.Humanoid
		local targetSpeed = isSprinting and SPRINT_SPEED or WALK_SPEED
		
		-- Isso sobrescreve qualquer alteração do jogo
		if humanoid.WalkSpeed ~= targetSpeed then
			humanoid.WalkSpeed = targetSpeed
		end
	end
end)
