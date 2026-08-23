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
mainFrame.Size = UDim2.new(0, 150, 0, 100)
mainFrame.Position = UDim2.new(0.75529, 0, 0.15706, 0)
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

local textBox = Instance.new("TextBox")
textBox.Name = "TextBox"
textBox.Size = UDim2.new(0.7, 0, 0.3, 0)
textBox.Position = UDim2.new(0.14667, 0, 0.2, 0)
textBox.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
textBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
textBox.BorderSizePixel = 0
textBox.Text = "STAGE (1-9)"
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.TextSize = 14
textBox.TextScaled = true
textBox.TextWrapped = true
textBox.CursorPosition = -1
textBox.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
textBox.Parent = mainFrame

local textBoxStroke = Instance.new("UIStroke")
textBoxStroke.Thickness = 2
textBoxStroke.Color = Color3.fromRGB(21, 21, 21)
textBoxStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
textBoxStroke.Parent = textBox

local button = Instance.new("TextButton")
button.Name = "Button"
button.Size = UDim2.new(0.7, 0, 0.3, 0)
button.Position = UDim2.new(0.14667, 0, 0.59, 0)
button.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
button.BorderColor3 = Color3.fromRGB(0, 0, 0)
button.BorderSizePixel = 0
button.Text = "Auto Farm: OFF"
button.TextColor3 = Color3.fromRGB(86, 0, 0)
button.TextSize = 14
button.TextScaled = true
button.TextWrapped = true
button.FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
button.Parent = mainFrame

local buttonStroke = Instance.new("UIStroke")
buttonStroke.Thickness = 2
buttonStroke.Color = Color3.fromRGB(86, 0, 0)
buttonStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
buttonStroke.Parent = button

local farmEnabled = false

closeButton.MouseButton1Click:Connect(function()
	farmEnabled = false
	autoFarm:Destroy()
end)

button.MouseButton1Click:Connect(function()
	farmEnabled = not farmEnabled

	if farmEnabled then
		button.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
		button.Text = "Auto Farm: ON"

		task.spawn(function()
			while farmEnabled do
				local stageNum = tonumber(textBox.Text)
				if stageNum then
					local stagesFolder = workspace:FindFirstChild("Map") 
						and workspace.Map:FindFirstChild("World1") 
						and workspace.Map.World1:FindFirstChild("Stages")

					if stagesFolder then
						local stage = stagesFolder:FindFirstChild("Stage" .. tostring(stageNum))
						if stage and stage:FindFirstChild("NormalWin") and stage.NormalWin:FindFirstChild("Button") then
							local targetButton = stage.NormalWin.Button
							player:RequestStreamAroundAsync(targetButton.Position)
							
							local character = player.Character
							if character and character:FindFirstChild("HumanoidRootPart") then
								character.HumanoidRootPart.CFrame = targetButton.CFrame + Vector3.new(0, 3, 0)
							end
						end
					end
				end
				task.wait(0.5)
			end
		end)
	else
		button.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
		button.Text = "Auto Farm: OFF"
	end
end)
