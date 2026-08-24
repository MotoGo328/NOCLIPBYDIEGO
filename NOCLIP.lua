local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local noclip = false

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "NoclipRivalsCopy"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(220, 105)
frame.Position = UDim2.fromOffset(30, 150)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = frame

-- Título / zona para mover
local title = Instance.new("TextButton")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
title.Text = "NOCLIP"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 14
title.Font = Enum.Font.GothamBold
title.AutoButtonColor = false
title.Parent = frame

-- Botón
local button = Instance.new("TextButton")
button.Size = UDim2.fromOffset(180, 35)
button.Position = UDim2.fromOffset(20, 40)
button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
button.Text = "Noclip: OFF [N]"
button.TextColor3 = Color3.new(1, 1, 1)
button.TextSize = 13
button.Font = Enum.Font.GothamBold
button.Parent = frame

-- Crédito
local credit = Instance.new("TextLabel")
credit.Size = UDim2.fromOffset(180, 18)
credit.Position = UDim2.fromOffset(20, 82)
credit.BackgroundTransparency = 1
credit.Text = "RIVALSCOPY BY DIEGO"
credit.TextColor3 = Color3.fromRGB(150, 150, 150)
credit.TextSize = 9
credit.Font = Enum.Font.Gotham
credit.Parent = frame

-- Noclip
local function setNoclip(state)
	noclip = state

	if noclip then
		button.Text = "Noclip: ON [N]"
	else
		button.Text = "Noclip: OFF [N]"
	end
end

button.MouseButton1Click:Connect(function()
	setNoclip(not noclip)
end)

-- Aplicar noclip
RunService.Stepped:Connect(function()
	if not noclip then
		return
	end

	local character = player.Character
	if not character then
		return
	end

	for _, part in ipairs(character:GetDescendants()) do
		if part:IsA("BasePart") then
			part.CanCollide = false
		end
	end
end)

-- Teclado
UserInputService.InputBegan:Connect(function(input, processed)
	if processed then
		return
	end

	if input.KeyCode == Enum.KeyCode.N then
		setNoclip(not noclip)

	elseif input.KeyCode == Enum.KeyCode.T then
		frame.Visible = not frame.Visible
	end
end)

-- Restaurar colisiones al respawn
player.CharacterAdded:Connect(function()
	noclip = false
	button.Text = "Noclip: OFF [N]"
end)

-- Panel movible
local dragging = false
local dragStart
local startPosition

title.MouseButton1Down:Connect(function()
	dragging = true
	dragStart = UserInputService:GetMouseLocation()
	startPosition = frame.Position
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local currentPosition = UserInputService:GetMouseLocation()
		local delta = currentPosition - dragStart

		frame.Position = UDim2.new(
			startPosition.X.Scale,
			startPosition.X.Offset + delta.X,
			startPosition.Y.Scale,
			startPosition.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)