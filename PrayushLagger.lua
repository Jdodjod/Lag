local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")

local toggled = false
local iterations = 999999

local gui = Instance.new("ScreenGui")
gui.Name = "prayush lagger"
gui.Parent = player:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 230, 0, 130)
frame.Position = UDim2.new(0.4, 0, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0,8)
frameCorner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,35)
title.BackgroundTransparency = 1
title.Text = "prayush lagger"
title.TextColor3 = Color3.fromRGB(0,255,120)
title.Font = Enum.Font.Code
title.TextSize = 18
title.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.new(1,-20,0,55)
button.Position = UDim2.new(0,10,0,60)
button.BackgroundColor3 = Color3.fromRGB(170,0,0)
button.TextColor3 = Color3.new(1,1,1)
button.Text = "ON"
button.Font = Enum.Font.Code
button.TextSize = 22
button.BorderSizePixel = 0
button.Parent = frame

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0,6)
buttonCorner.Parent = button

button.MouseButton1Click:Connect(function()
	toggled = not toggled
	
	if toggled then
		button.Text = "OFF"
		button.BackgroundColor3 = Color3.fromRGB(0,170,0)
	else
		button.Text = "ON"
		button.BackgroundColor3 = Color3.fromRGB(170,0,0)
	end
end)

RunService.Heartbeat:Connect(function()
	if toggled then
		
		for i = 1, iterations do
			local x = math.sqrt(i) * math.random()
		end
		
		local character = player.Character
		if character then
			local toolInBackpack = player.Backpack:FindFirstChild("Bat")
			
			if toolInBackpack then
				toolInBackpack.Parent = character
			else
				local toolInChar = character:FindFirstChild("Bat")
				if toolInChar then
					toolInChar.Parent = player.Backpack
				end
			end
		end
		
	end
end)