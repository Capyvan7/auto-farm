local players = game:GetService("Players")
local workspace = game:GetService("Workspace")
local userInputService = game:GetService("UserInputService")
local coreGui = game:GetService("CoreGui")

local player = players.LocalPlayer

local autoFarm = Instance.new("ScreenGui")
autoFarm.Name = "AutoFarm"
autoFarm.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
autoFarm.Parent = coreGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 335, 0, 199)
mainFrame.Position = UDim2.new(0.25176, 0, 0.28399, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(51, 51, 51)
mainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = autoFarm

local function enableDrag(frame)
	local dragging = false
	local dragInput, dragStart, startPos

	frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	userInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

enableDrag(mainFrame)

local mainFrameStroke = Instance.new("UIStroke")
mainFrameStroke.Thickness = 2
mainFrameStroke.Color = Color3.fromRGB(21, 21, 21)
mainFrameStroke.Parent = mainFrame

local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 20, 0, 20)
closeButton.Position = UDim2.new(1, -22, 0, 2)
closeButton.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
closeButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
closeButton.BorderSizePixel = 0
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 12
closeButton.Font = Enum.Font.SourceSansBold
closeButton.Parent = mainFrame

local closeButtonCorner = Instance.new("UICorner")
closeButtonCorner.CornerRadius = UDim.new(0, 4)
closeButtonCorner.Parent = closeButton

local nameText = Instance.new("TextLabel")
nameText.Name = "NameText"
nameText.Size = UDim2.new(0, 200, 0, 29)
nameText.Position = UDim2.new(0.2, 0, 0, 0)
nameText.BackgroundTransparency = 1
nameText.Text = "Auto Farm by Capyvan7"
nameText.TextColor3 = Color3.fromRGB(255, 255, 255)
nameText.TextSize = 14
nameText.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
nameText.Parent = mainFrame

local autoFarmButton = Instance.new("TextButton")
autoFarmButton.Name = "AutoFarmButton"
autoFarmButton.Size = UDim2.new(0, 122, 0, 35)
autoFarmButton.Position = UDim2.new(-0.00299, 0, 0.14573, 0)
autoFarmButton.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
autoFarmButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
autoFarmButton.BorderSizePixel = 0
autoFarmButton.Text = "Auto Farm"
autoFarmButton.TextColor3 = Color3.fromRGB(255, 255, 255)
autoFarmButton.TextSize = 14
autoFarmButton.TextScaled = true
autoFarmButton.TextWrapped = true
autoFarmButton.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
autoFarmButton.Parent = mainFrame

local teleportsButton = Instance.new("TextButton")
teleportsButton.Name = "TeleportsButton"
teleportsButton.Size = UDim2.new(0, 122, 0, 35)
teleportsButton.Position = UDim2.new(-0.00299, 0, 0.41206, 0)
teleportsButton.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
teleportsButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
teleportsButton.BorderSizePixel = 0
teleportsButton.Text = "Teleports"
teleportsButton.TextColor3 = Color3.fromRGB(255, 255, 255)
teleportsButton.TextSize = 14
teleportsButton.TextScaled = true
teleportsButton.TextWrapped = true
teleportsButton.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
teleportsButton.Parent = mainFrame

local autoFarmFrame = Instance.new("Frame")
autoFarmFrame.Name = "AutoFarmFrame"
autoFarmFrame.Size = UDim2.new(0, 204, 0, 170)
autoFarmFrame.Position = UDim2.new(0.39104, 0, 0.14573, 0)
autoFarmFrame.BackgroundTransparency = 1
autoFarmFrame.BorderSizePixel = 0
autoFarmFrame.Visible = true
autoFarmFrame.Parent = mainFrame

local farmTextBox = Instance.new("TextBox")
farmTextBox.Name = "TextBox"
farmTextBox.Size = UDim2.new(0.67549, 0, 0.1977, 0)
farmTextBox.Position = UDim2.new(0.16137, 0, 0.18824, 0)
farmTextBox.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
farmTextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
farmTextBox.BorderSizePixel = 0
farmTextBox.Text = "STAGE (1-9)"
farmTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
farmTextBox.TextSize = 14
farmTextBox.TextScaled = true
farmTextBox.TextWrapped = true
farmTextBox.CursorPosition = -1
farmTextBox.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
farmTextBox.Parent = autoFarmFrame

local farmTextBoxStroke = Instance.new("UIStroke")
farmTextBoxStroke.Thickness = 2
farmTextBoxStroke.Color = Color3.fromRGB(21, 21, 21)
farmTextBoxStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
farmTextBoxStroke.Parent = farmTextBox

local farmStartButton = Instance.new("TextButton")
farmStartButton.Name = "Button"
farmStartButton.Size = UDim2.new(0.67549, 0, 0.1977, 0)
farmStartButton.Position = UDim2.new(0.16137, 0, 0.44524, 0)
farmStartButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
farmStartButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
farmStartButton.BorderSizePixel = 0
farmStartButton.Text = "Auto Farm: OFF"
farmStartButton.TextColor3 = Color3.fromRGB(86, 0, 0)
farmStartButton.TextSize = 14
farmStartButton.TextScaled = true
farmStartButton.TextWrapped = true
farmStartButton.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
farmStartButton.Parent = autoFarmFrame

local farmStartButtonStroke = Instance.new("UIStroke")
farmStartButtonStroke.Thickness = 2
farmStartButtonStroke.Color = Color3.fromRGB(86, 0, 0)
farmStartButtonStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
farmStartButtonStroke.Parent = farmStartButton

local teleportsFrame = Instance.new("Frame")
teleportsFrame.Name = "TeleportsFrame"
teleportsFrame.Size = UDim2.new(0, 204, 0, 170)
teleportsFrame.Position = UDim2.new(0.39104, 0, 0.14573, 0)
teleportsFrame.BackgroundTransparency = 1
teleportsFrame.BorderSizePixel = 0
teleportsFrame.Visible = false
teleportsFrame.Parent = mainFrame

local tpTextBox = Instance.new("TextBox")
tpTextBox.Name = "TextBox"
tpTextBox.Size = UDim2.new(0.67549, 0, 0.1977, 0)
tpTextBox.Position = UDim2.new(0.16137, 0, 0.18824, 0)
tpTextBox.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
tpTextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
tpTextBox.BorderSizePixel = 0
tpTextBox.Text = "STAGE (1-9)"
tpTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
tpTextBox.TextSize = 14
tpTextBox.TextScaled = true
tpTextBox.TextWrapped = true
tpTextBox.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
tpTextBox.Parent = teleportsFrame

local tpTextBoxStroke = Instance.new("UIStroke")
tpTextBoxStroke.Thickness = 2
tpTextBoxStroke.Color = Color3.fromRGB(21, 21, 21)
tpTextBoxStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
tpTextBoxStroke.Parent = tpTextBox

local tpActionButton = Instance.new("TextButton")
tpActionButton.Name = "Button"
tpActionButton.Size = UDim2.new(0.67549, 0, 0.1977, 0)
tpActionButton.Position = UDim2.new(0.16137, 0, 0.44524, 0)
tpActionButton.BackgroundColor3 = Color3.fromRGB(86, 255, 0)
tpActionButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
tpActionButton.BorderSizePixel = 0
tpActionButton.Text = "Teleport"
tpActionButton.TextColor3 = Color3.fromRGB(0, 86, 0)
tpActionButton.TextSize = 14
tpActionButton.TextScaled = true
tpActionButton.TextWrapped = true
tpActionButton.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
tpActionButton.Parent = teleportsFrame

local tpActionButtonStroke = Instance.new("UIStroke")
tpActionButtonStroke.Thickness = 2
tpActionButtonStroke.Color = Color3.fromRGB(0, 86, 0)
tpActionButtonStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
tpActionButtonStroke.Parent = tpActionButton

local farmEnabled = false

autoFarmButton.MouseButton1Click:Connect(function()
	autoFarmFrame.Visible = true
	teleportsFrame.Visible = false
end)

teleportsButton.MouseButton1Click:Connect(function()
	autoFarmFrame.Visible = false
	teleportsFrame.Visible = true
end)

closeButton.MouseButton1Click:Connect(function()
	farmEnabled = false
	autoFarm:Destroy()
end)

local function getStagesFolder()
	local map = workspace:FindFirstChild("Map")
	local world = map and map:FindFirstChild("World1")
	return world and world:FindFirstChild("Stages")
end

local function getWinButtonPart(stageNum)
	local stages = getStagesFolder()
	if stages then
		local stage = stages:FindFirstChild("Stage" .. tostring(stageNum))
		if stage then
			local normalWin = stage:FindFirstChild("NormalWin")
			if normalWin then
				local button = normalWin:FindFirstChild("Button")
				if button and button:IsA("BasePart") then
					return button
				end
			end
		end
	end
	return nil
end

local function getStageTargetPart(stageNum)
	local stages = getStagesFolder()
	if stages then
		local stage = stages:FindFirstChild("Stage" .. tostring(stageNum))
		if stage then
			local main = stage:FindFirstChild("Main")
			if main then
				local stageEnd = main:FindFirstChild("StageEnd")
				if stageEnd and stageEnd:IsA("BasePart") then
					return stageEnd
				end
			end
			local normalWin = stage:FindFirstChild("NormalWin")
			if normalWin then
				local button = normalWin:FindFirstChild("Button")
				if button and button:IsA("BasePart") then
					return button
				end
			end
		end
	end
	return nil
end

local function teleportToPart(part)
	if not part then return end

	player:RequestStreamAroundAsync(part.Position)
	task.wait(0.1)

	local character = player.Character
	if character then
		local hrp = character:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.CFrame = part.CFrame + Vector3.new(0, 3, 0)
		end
	end
end

farmStartButton.MouseButton1Click:Connect(function()
	farmEnabled = not farmEnabled

	if farmEnabled then
		farmStartButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
		farmStartButton.Text = "Auto Farm: ON"
		farmStartButtonStroke.Color = Color3.fromRGB(0, 86, 0)

		task.spawn(function()
			while farmEnabled do
				local stageNum = tonumber(farmTextBox.Text)
				if stageNum then
					local winBtn = getWinButtonPart(stageNum)
					if winBtn then
						teleportToPart(winBtn)
					end
				end
				task.wait(3)
			end
		end)
	else
		farmStartButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
		farmStartButton.Text = "Auto Farm: OFF"
		farmStartButtonStroke.Color = Color3.fromRGB(86, 0, 0)
	end
end)

tpActionButton.MouseButton1Click:Connect(function()
	local stageNum = tonumber(tpTextBox.Text)
	if stageNum then
		local targetPart = getStageTargetPart(stageNum)
		if targetPart then
			teleportToPart(targetPart)
		end
	end
end)
