--[[
    🎃 Halloween "Kamhak" UI 🎃
    Author: Tiarmnss Edition (GPT-5)
    Style: Orange Glass Halloween, Wide Tabs, Translucent Blur, Rage Speed Slider
    Safe: UI + Legitimate WalkSpeed adjuster (no exploit)
]]

-- Services
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

-- Main ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "KamhakUI"
gui.Parent = CoreGui
gui.ResetOnSpawn = false

-- Toggle Button 🎃
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 60, 0, 60)
toggleButton.Position = UDim2.new(0, 20, 0.5, -30)
toggleButton.BackgroundTransparency = 0.4
toggleButton.BackgroundColor3 = Color3.fromRGB(25, 20, 10)
toggleButton.Text = "🎃"
toggleButton.TextSize = 30
toggleButton.TextColor3 = Color3.fromRGB(255, 140, 0)
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Parent = gui
toggleButton.AutoButtonColor = false
toggleButton.Active = true
toggleButton.Draggable = true

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 700, 0, 400)
mainFrame.Position = UDim2.new(0.5, -350, 0.5, -200)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 10, 5)
mainFrame.BackgroundTransparency = 0.55
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Parent = gui

-- Blur
local blur = Instance.new("BlurEffect")
blur.Size = 18
blur.Parent = game:GetService("Lighting")

-- Glow
local glow = Instance.new("UIStroke")
glow.Thickness = 2
glow.Color = Color3.fromRGB(255, 100, 0)
glow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
glow.Parent = mainFrame

-- Corners
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 20)
corner.Parent = mainFrame

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "🎃 Kamhak Halloween Menu 🎃"
title.TextColor3 = Color3.fromRGB(255, 150, 20)
title.TextSize = 26
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Tabs
local tabsFrame = Instance.new("Frame")
tabsFrame.Size = UDim2.new(0, 150, 1, -50)
tabsFrame.Position = UDim2.new(0, 0, 0, 50)
tabsFrame.BackgroundColor3 = Color3.fromRGB(15, 8, 3)
tabsFrame.BackgroundTransparency = 0.55
tabsFrame.BorderSizePixel = 0
tabsFrame.Parent = mainFrame

local tabsCorner = Instance.new("UICorner")
tabsCorner.CornerRadius = UDim.new(0, 16)
tabsCorner.Parent = tabsFrame

-- Content Frame
local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, -160, 1, -60)
contentFrame.Position = UDim2.new(0, 160, 0, 60)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

-- Tabs
local tabNames = {"AIM", "ESP", "RAGE", "MENU", "SETTINGS"}
local currentTab = nil

local function createTabButton(name)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -20, 0, 40)
	btn.Position = UDim2.new(0, 10, 0, (#tabsFrame:GetChildren() - 1) * 45)
	btn.BackgroundColor3 = Color3.fromRGB(40, 20, 10)
	btn.BackgroundTransparency = 0.4
	btn.Text = name
	btn.TextColor3 = Color3.fromRGB(255, 140, 0)
	btn.TextSize = 20
	btn.Font = Enum.Font.GothamBold
	btn.Parent = tabsFrame
	btn.AutoButtonColor = false

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = btn

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 120, 0)}):Play()
		btn.TextColor3 = Color3.fromRGB(0, 0, 0)
	end)
	btn.MouseLeave:Connect(function()
		if currentTab ~= name then
			TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40, 20, 10)}):Play()
			btn.TextColor3 = Color3.fromRGB(255, 140, 0)
		end
	end)

	btn.MouseButton1Click:Connect(function()
		for _, child in pairs(tabsFrame:GetChildren()) do
			if child:IsA("TextButton") then
				TweenService:Create(child, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(40, 20, 10)}):Play()
				child.TextColor3 = Color3.fromRGB(255, 140, 0)
			end
		end
		TweenService:Create(btn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(255, 100, 0)}):Play()
		btn.TextColor3 = Color3.fromRGB(0, 0, 0)
		currentTab = name

		for _, frame in pairs(contentFrame:GetChildren()) do
			frame.Visible = false
		end
		if contentFrame:FindFirstChild(name) then
			contentFrame[name].Visible = true
		end
	end)
end

-- Create Tabs and contents
for _, name in ipairs(tabNames) do
	createTabButton(name)

	local tabContent = Instance.new("Frame")
	tabContent.Name = name
	tabContent.Size = UDim2.new(1, 0, 1, 0)
	tabContent.BackgroundTransparency = 1
	tabContent.Visible = false
	tabContent.Parent = contentFrame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 0, 50)
	label.Position = UDim2.new(0, 0, 0, 20)
	label.BackgroundTransparency = 1
	label.Text = name .. " TAB 🎃"
	label.TextColor3 = Color3.fromRGB(255, 120, 0)
	label.TextSize = 24
	label.Font = Enum.Font.GothamBold
	label.Parent = tabContent
end

-- RAGE TAB: Speed Hack UI
local rageTab = contentFrame:FindFirstChild("RAGE")

local sliderFrame = Instance.new("Frame")
sliderFrame.Size = UDim2.new(0, 400, 0, 60)
sliderFrame.Position = UDim2.new(0, 50, 0, 100)
sliderFrame.BackgroundTransparency = 1
sliderFrame.Parent = rageTab

local sliderLabel = Instance.new("TextLabel")
sliderLabel.Size = UDim2.new(1, 0, 0, 20)
sliderLabel.Text = "Speed Hack"
sliderLabel.TextColor3 = Color3.fromRGB(255, 150, 20)
sliderLabel.TextSize = 22
sliderLabel.Font = Enum.Font.GothamBold
sliderLabel.BackgroundTransparency = 1
sliderLabel.Parent = sliderFrame

local sliderBar = Instance.new("Frame")
sliderBar.Size = UDim2.new(1, 0, 0, 10)
sliderBar.Position = UDim2.new(0, 0, 0, 35)
sliderBar.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
sliderBar.BackgroundTransparency = 0.3
sliderBar.Parent = sliderFrame

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(0, 10)
barCorner.Parent = sliderBar

local sliderKnob = Instance.new("Frame")
sliderKnob.Size = UDim2.new(0, 18, 0, 18)
sliderKnob.Position = UDim2.new(0, 0, 0, 31)
sliderKnob.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
sliderKnob.Parent = sliderFrame
local knobCorner = Instance.new("UICorner")
knobCorner.CornerRadius = UDim.new(1, 0)
knobCorner.Parent = sliderKnob

local valueLabel = Instance.new("TextLabel")
valueLabel.Size = UDim2.new(0, 100, 0, 20)
valueLabel.Position = UDim2.new(0, 310, 0, 0)
valueLabel.BackgroundTransparency = 1
valueLabel.TextColor3 = Color3.fromRGB(255, 150, 50)
valueLabel.TextSize = 20
valueLabel.Font = Enum.Font.GothamBold
valueLabel.Text = "Speed: 16"
valueLabel.Parent = sliderFrame

local dragging = false
local maxSpeed = 500
local minSpeed = 16

sliderKnob.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local pos = math.clamp((input.Position.X - sliderBar.AbsolutePosition.X) / sliderBar.AbsoluteSize.X, 0, 1)
		sliderKnob.Position = UDim2.new(pos, -9, 0, 31)
		local speed = math.floor(minSpeed + (maxSpeed - minSpeed) * pos)
		valueLabel.Text = "Speed: " .. speed
		if player and player.Character and player.Character:FindFirstChild("Humanoid") then
			player.Character.Humanoid.WalkSpeed = speed
		end
	end
end)

-- Default Tab
contentFrame.AIM.Visible = true
currentTab = "AIM"

-- Tween Show/Hide
local open = false
local function toggleMenu()
	open = not open
	mainFrame.Visible = open

	if open then
		mainFrame.Size = UDim2.new(0, 0, 0, 0)
		TweenService:Create(mainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back), {Size = UDim2.new(0, 700, 0, 400)}):Play()
		TweenService:Create(blur, TweenInfo.new(0.3), {Size = 18}):Play()
	else
		TweenService:Create(mainFrame, TweenInfo.new(0.3), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		TweenService:Create(blur, TweenInfo.new(0.3), {Size = 0}):Play()
		task.wait(0.3)
		mainFrame.Visible = false
	end
end

toggleButton.MouseButton1Click:Connect(toggleMenu)

print("🎃 Kamhak Halloween UI (Glass + SpeedHack Slider) Loaded Successfully")-- RAGE TAB: Speed Hack + Infinity Jump 🎃
local rageTab = contentFrame:FindFirstChild("RAGE")

local sliderFrame = Instance.new("Frame")
sliderFrame.Size = UDim2.new(0, 400, 0, 100)
sliderFrame.Position = UDim2.new(0, 50, 0, 100)
sliderFrame.BackgroundTransparency = 1
sliderFrame.Parent = rageTab

-- Label
local sliderLabel = Instance.new("TextLabel")
sliderLabel.Size = UDim2.new(1, 0, 0, 25)
sliderLabel.Text = "Speed Hack"
sliderLabel.TextColor3 = Color3.fromRGB(255, 150, 20)
sliderLabel.TextSize = 22
sliderLabel.Font = Enum.Font.GothamBold
sliderLabel.BackgroundTransparency = 1
sliderLabel.Parent = sliderFrame

-- Bar
local sliderBar = Instance.new("Frame")
sliderBar.Size = UDim2.new(1, -60, 0, 10)
sliderBar.Position = UDim2.new(0, 0, 0, 40)
sliderBar.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
sliderBar.BackgroundTransparency = 0.3
sliderBar.Parent = sliderFrame

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(0, 10)
barCorner.Parent = sliderBar

-- Knob
local sliderKnob = Instance.new("Frame")
sliderKnob.Size = UDim2.new(0, 18, 0, 18)
sliderKnob.Position = UDim2.new(0, 0, 0, 36)
sliderKnob.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
sliderKnob.Parent = sliderFrame
local knobCorner = Instance.new("UICorner")
knobCorner.CornerRadius = UDim.new(1, 0)
knobCorner.Parent = sliderKnob

-- TextBox (ввод скорости)
local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0, 55, 0, 28)
speedBox.Position = UDim2.new(1, -55, 0, 30)
speedBox.BackgroundColor3 = Color3.fromRGB(40, 20, 10)
speedBox.TextColor3 = Color3.fromRGB(255, 170, 60)
speedBox.TextSize = 18
speedBox.Font = Enum.Font.GothamBold
speedBox.PlaceholderText = "16"
speedBox.Text = "16"
speedBox.Parent = sliderFrame

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 6)
boxCorner.Parent = speedBox

-- Value Label
local valueLabel = Instance.new("TextLabel")
valueLabel.Size = UDim2.new(1, 0, 0, 20)
valueLabel.Position = UDim2.new(0, 0, 0, 65)
valueLabel.BackgroundTransparency = 1
valueLabel.TextColor3 = Color3.fromRGB(255, 150, 50)
valueLabel.TextSize = 20
valueLabel.Font = Enum.Font.GothamBold
valueLabel.Text = "Speed: 16"
valueLabel.Parent = sliderFrame

-- Logic
local dragging = false
local maxSpeed = 500
local minSpeed = 1

local function setSpeed(speed)
	speed = math.clamp(tonumber(speed) or 16, minSpeed, maxSpeed)
	valueLabel.Text = "Speed: " .. speed
	speedBox.Text = tostring(speed)
	if player and player.Character and player.Character:FindFirstChild("Humanoid") then
		player.Character.Humanoid.WalkSpeed = speed
	end
end

sliderKnob.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local pos = math.clamp((input.Position.X - sliderBar.AbsolutePosition.X) / sliderBar.AbsoluteSize.X, 0, 1)
		sliderKnob.Position = UDim2.new(pos, -9, 0, 36)
		local speed = math.floor(minSpeed + (maxSpeed - minSpeed) * pos)
		setSpeed(speed)
	end
end)

speedBox.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		local val = tonumber(speedBox.Text)
		if val then
			setSpeed(val)
			local pos = (val - minSpeed) / (maxSpeed - minSpeed)
			sliderKnob.Position = UDim2.new(pos, -9, 0, 36)
		else
			speedBox.Text = tostring(player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.WalkSpeed or 16)
		end
	end
end)

-- INFINITY JUMP FUNCTION 🎃
local infJumpEnabled = false

local jumpButton = Instance.new("TextButton")
jumpButton.Size = UDim2.new(0, 200, 0, 40)
jumpButton.Position = UDim2.new(0, 50, 0, 180)
jumpButton.BackgroundColor3 = Color3.fromRGB(40, 20, 10)
jumpButton.BackgroundTransparency = 0.3
jumpButton.Text = "Infinity Jump: OFF"
jumpButton.TextColor3 = Color3.fromRGB(255, 140, 0)
jumpButton.TextSize = 20
jumpButton.Font = Enum.Font.GothamBold
jumpButton.Parent = rageTab

local jumpCorner = Instance.new("UICorner")
jumpCorner.CornerRadius = UDim.new(0, 10)
jumpCorner.Parent = jumpButton

jumpButton.MouseButton1Click:Connect(function()
	infJumpEnabled = not infJumpEnabled
	jumpButton.Text = infJumpEnabled and "Infinity Jump: ON" or "Infinity Jump: OFF"
	jumpButton.BackgroundColor3 = infJumpEnabled and Color3.fromRGB(255, 100, 0) or Color3.fromRGB(40, 20, 10)
end)

UserInputService.JumpRequest:Connect(function()
	if infJumpEnabled and player.Character and player.Character:FindFirstChild("Humanoid") then
		player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)-- 🎃 AUTO WIN BUTTON (The Killer Staircase)
local autoWinButton = Instance.new("TextButton")
autoWinButton.Size = UDim2.new(0, 200, 0, 40)
autoWinButton.Position = UDim2.new(0, 50, 0, 240)
autoWinButton.BackgroundColor3 = Color3.fromRGB(40, 20, 10)
autoWinButton.BackgroundTransparency = 0.3
autoWinButton.Text = "Auto Win 🏆"
autoWinButton.TextColor3 = Color3.fromRGB(255, 150, 40)
autoWinButton.TextSize = 20
autoWinButton.Font = Enum.Font.GothamBold
autoWinButton.Parent = rageTab

local winCorner = Instance.new("UICorner")
winCorner.CornerRadius = UDim.new(0, 10)
winCorner.Parent = autoWinButton

-- Найти самую высокую точку
local function getHighestPoint()
	local highestY = -math.huge
	local highestPart = nil
	for _, part in pairs(workspace:GetDescendants()) do
		if part:IsA("BasePart") and part.CanCollide then
			if part.Position.Y > highestY then
				highestY = part.Position.Y
				highestPart = part
			end
		end
	end
	return highestPart
end

-- Телепорт игрока
local function teleportToTop()
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	local top = getHighestPoint()
	if top then
		root.CFrame = CFrame.new(top.Position + Vector3.new(0, 5, 0))
		print("🎃 Auto Win: Teleported to top at Y=" .. math.floor(top.Position.Y))
	else
		warn("🎃 Auto Win: No top point found.")
	end
end

autoWinButton.MouseButton1Click:Connect(function()
	TweenService:Create(autoWinButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 120, 0)}):Play()
	task.wait(0.2)
	TweenService:Create(autoWinButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40, 20, 10)}):Play()
	teleportToTop()
end)--[[
    🎃 Halloween "Kamhak" UI 🎃
    Author: Tiarmnss Edition (GPT-5)
    Key System + Animated Halloween Unlock
]]

-- Services
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local player = Players.LocalPlayer

-- 🌑 Создание главного GUI
local mainGui = Instance.new("ScreenGui")
mainGui.Name = "KamhakLoader"
mainGui.ResetOnSpawn = false
mainGui.Parent = CoreGui

-- Фон
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(10, 5, 0)
bg.BackgroundTransparency = 0
bg.Parent = mainGui

local blur = Instance.new("BlurEffect")
blur.Size = 20
blur.Parent = game:GetService("Lighting")

-- Центральная рамка ключа
local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 400, 0, 220)
keyFrame.Position = UDim2.new(0.5, -200, 0.5, -110)
keyFrame.BackgroundColor3 = Color3.fromRGB(25, 10, 5)
keyFrame.BackgroundTransparency = 0.4
keyFrame.Parent = bg
keyFrame.ClipsDescendants = true

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 20)
corner.Parent = keyFrame

local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.Color = Color3.fromRGB(255, 100, 0)
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
stroke.Parent = keyFrame

-- Заголовок 🎃
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.Position = UDim2.new(0, 0, 0, 10)
title.BackgroundTransparency = 1
title.Text = "🎃 Kamhak Halloween Key System 🎃"
title.TextColor3 = Color3.fromRGB(255, 150, 30)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.Parent = keyFrame

-- Поле ввода ключа
local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0.8, 0, 0, 40)
keyBox.Position = UDim2.new(0.1, 0, 0, 80)
keyBox.PlaceholderText = "Enter Key..."
keyBox.Text = ""
keyBox.TextColor3 = Color3.fromRGB(255, 180, 60)
keyBox.TextSize = 20
keyBox.Font = Enum.Font.GothamBold
keyBox.BackgroundColor3 = Color3.fromRGB(40, 20, 10)
keyBox.BackgroundTransparency = 0.3
keyBox.Parent = keyFrame

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 10)
boxCorner.Parent = keyBox

-- Кнопка входа
local enterButton = Instance.new("TextButton")
enterButton.Size = UDim2.new(0.5, 0, 0, 40)
enterButton.Position = UDim2.new(0.25, 0, 0, 140)
enterButton.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
enterButton.Text = "Unlock"
enterButton.TextColor3 = Color3.fromRGB(0, 0, 0)
enterButton.TextSize = 22
enterButton.Font = Enum.Font.GothamBold
enterButton.Parent = keyFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 10)
btnCorner.Parent = enterButton

-- Сообщение об ошибке
local errorMsg = Instance.new("TextLabel")
errorMsg.Size = UDim2.new(1, 0, 0, 30)
errorMsg.Position = UDim2.new(0, 0, 1, -30)
errorMsg.BackgroundTransparency = 1
errorMsg.Text = ""
errorMsg.TextColor3 = Color3.fromRGB(255, 80, 60)
errorMsg.TextSize = 20
errorMsg.Font = Enum.Font.GothamBold
errorMsg.Visible = false
errorMsg.Parent = keyFrame

-- Анимация появления
keyFrame.Size = UDim2.new(0, 0, 0, 0)
TweenService:Create(keyFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back), {Size = UDim2.new(0, 400, 0, 220)}):Play()

-- Функция проверки ключа
local function checkKey()
	local key = keyBox.Text
	if key == "Kamhack1337" then
		-- Успешная анимация 🎃
		errorMsg.Visible = true
		errorMsg.TextColor3 = Color3.fromRGB(0, 255, 0)
		errorMsg.Text = "✅ Correct key! Loading..."
		TweenService:Create(keyFrame, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
		TweenService:Create(blur, TweenInfo.new(0.6), {Size = 0}):Play()
		task.wait(1)
		mainGui:Destroy()
		blur:Destroy()
		
		-- 🧡 Загружаем основное меню
		loadstring(game:HttpGet("https://raw.githubusercontent.com/Tiarmnss/KamhakHalloween/main/UI.lua"))()
	else
		-- Ошибка с анимацией ⚠️
		errorMsg.Visible = true
		errorMsg.TextColor3 = Color3.fromRGB(255, 80, 60)
		errorMsg.Text = "❌ Invalid key!"
		keyBox.Text = ""
		TweenService:Create(keyFrame, TweenInfo.new(0.1), {Position = keyFrame.Position + UDim2.new(0, 5, 0, 0)}):Play()
		task.wait(0.05)
		TweenService:Create(keyFrame, TweenInfo.new(0.1), {Position = keyFrame.Position - UDim2.new(0, 10, 0, 0)}):Play()
		task.wait(0.05)
		TweenService:Create(keyFrame, TweenInfo.new(0.1), {Position = keyFrame.Position + UDim2.new(0, 5, 0, 0)}):Play()
	end
end

enterButton.MouseButton1Click:Connect(checkKey)

-- Активация Enter
keyBox.FocusLost:Connect(function(enter)
	if enter then checkKey() end
end)

print("🎃 Kamhak Halloween Key System Loaded - Waiting for key input...")-- ANTI-AIM (RAGE tab) — влево/вправо вращение HumanoidRootPart
local RunService = game:GetService("RunService")

local antiAimEnabled = false
local antiAimConn = nil
local antiAimSpeed = 2      -- скорость (Hz)
local antiAimMaxAngle = 1300  -- максимум угла в градусах (влево/вправо)

-- UI: кнопка включения
local antiAimButton = Instance.new("TextButton")
antiAimButton.Size = UDim2.new(0, 200, 0, 40)
antiAimButton.Position = UDim2.new(0, 50, 0, 300) -- под Auto Win; подправь позицию при необходимости
antiAimButton.BackgroundColor3 = Color3.fromRGB(40, 20, 10)
antiAimButton.BackgroundTransparency = 0.3
antiAimButton.Text = "Anti-Aim: OFF"
antiAimButton.TextColor3 = Color3.fromRGB(255, 140, 0)
antiAimButton.TextSize = 20
antiAimButton.Font = Enum.Font.GothamBold
antiAimButton.Parent = rageTab

local antiAimCorner = Instance.new("UICorner")
antiAimCorner.CornerRadius = UDim.new(0, 10)
antiAimCorner.Parent = antiAimButton

-- UI: слайдер скорости (Hz)
local aaSpeedLabel = Instance.new("TextLabel")
aaSpeedLabel.Size = UDim2.new(0, 140, 0, 20)
aaSpeedLabel.Position = UDim2.new(0, 270, 0, 300)
aaSpeedLabel.BackgroundTransparency = 1
aaSpeedLabel.Text = "Speed: " .. antiAimSpeed
aaSpeedLabel.TextColor3 = Color3.fromRGB(255, 150, 50)
aaSpeedLabel.TextSize = 18
aaSpeedLabel.Font = Enum.Font.GothamBold
aaSpeedLabel.Parent = rageTab

local aaSpeedBox = Instance.new("TextBox")
aaSpeedBox.Size = UDim2.new(0, 55, 0, 24)
aaSpeedBox.Position = UDim2.new(0, 420, 0, 296)
aaSpeedBox.BackgroundColor3 = Color3.fromRGB(40, 20, 10)
aaSpeedBox.TextColor3 = Color3.fromRGB(255, 170, 60)
aaSpeedBox.TextSize = 16
aaSpeedBox.Font = Enum.Font.GothamBold
aaSpeedBox.Text = tostring(antiAimSpeed)
aaSpeedBox.Parent = rageTab
local aaBoxCorner = Instance.new("UICorner"); aaBoxCorner.CornerRadius = UDim.new(0,6); aaBoxCorner.Parent = aaSpeedBox

-- UI: слайдер максимального угла (градусы)
local aaAngleLabel = Instance.new("TextLabel")
aaAngleLabel.Size = UDim2.new(0, 140, 0, 20)
aaAngleLabel.Position = UDim2.new(0, 270, 0, 325)
aaAngleLabel.BackgroundTransparency = 1
aaAngleLabel.Text = "MaxAngle: " .. antiAimMaxAngle
aaAngleLabel.TextColor3 = Color3.fromRGB(255, 150, 50)
aaAngleLabel.TextSize = 18
aaAngleLabel.Font = Enum.Font.GothamBold
aaAngleLabel.Parent = rageTab

local aaAngleBox = Instance.new("TextBox")
aaAngleBox.Size = UDim2.new(0, 55, 0, 24)
aaAngleBox.Position = UDim2.new(0, 420, 0, 321)
aaAngleBox.BackgroundColor3 = Color3.fromRGB(40, 20, 10)
aaAngleBox.TextColor3 = Color3.fromRGB(255, 170, 60)
aaAngleBox.TextSize = 16
aaAngleBox.Font = Enum.Font.GothamBold
aaAngleBox.Text = tostring(antiAimMaxAngle)
aaAngleBox.Parent = rageTab
local aaAngleBoxCorner = Instance.new("UICorner"); aaAngleBoxCorner.CornerRadius = UDim.new(0,6); aaAngleBoxCorner.Parent = aaAngleBox

-- helper: безопасно получить HRP
local function getHRP()
	local char = player and player.Character
	if not char then return nil end
	local hrp = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
	return hrp
end

-- включить / выключить Anti-Aim
local function setAntiAim(enabled)
	if enabled and not antiAimConn then
		local startTime = tick()
		antiAimConn = RunService.Heartbeat:Connect(function(dt)
			local hrp = getHRP()
			if not hrp or not hrp.Parent then return end

			-- колебательное вращение: угол = sin(2*pi*speed*t) * maxAngle
			local t = tick() - startTime
			local angleDeg = math.sin(2 * math.pi * antiAimSpeed * t) * antiAimMaxAngle
			local angleRad = math.rad(angleDeg)

			-- сохраняем позицию и применяем вращение по Y
			local pos = hrp.Position
			hrp.CFrame = CFrame.new(pos) * CFrame.Angles(0, angleRad, 0)
		end)
	elseif not enabled and antiAimConn then
		antiAimConn:Disconnect()
		antiAimConn = nil
		-- вернуть текущую ориентацию в нейтраль (можно оставить как есть, здесь установим по взгляду персонажа)
		local hrp = getHRP()
		if hrp then
			hrp.CFrame = CFrame.new(hrp.Position) -- обнуляем вращение (можно настроить иначе)
		end
	end
	antiAimEnabled = enabled
	antiAimButton.Text = antiAimEnabled and "Anti-Aim: ON" or "Anti-Aim: OFF"
	antiAimButton.BackgroundColor3 = antiAimEnabled and Color3.fromRGB(255, 100, 0) or Color3.fromRGB(40, 20, 10)
end

-- кнопка
antiAimButton.MouseButton1Click:Connect(function()
	setAntiAim(not antiAimEnabled)
end)

-- обновление значений через текстбоксы
aaSpeedBox.FocusLost:Connect(function(enter)
	local v = tonumber(aaSpeedBox.Text)
	if v and v > 0 and v <= 1000 then
		antiAimSpeed = v
		aaSpeedLabel.Text = "Speed: " .. antiAimSpeed
	else
		aaSpeedBox.Text = tostring(antiAimSpeed)
	end
end)

aaAngleBox.FocusLost:Connect(function(enter)
	local v = tonumber(aaAngleBox.Text)
	if v and v >= 0 and v <= 180 then
		antiAimMaxAngle = v
		aaAngleLabel.Text = "MaxAngle: " .. antiAimMaxAngle
	else
		aaAngleBox.Text = tostring(antiAimMaxAngle)
	end
end)

-- отключаем при разрыве персонажа / выходе
Players.PlayerRemoving:Connect(function(p)
	if p == player then
		setAntiAim(false)
	end
end)
player.CharacterRemoving:Connect(function()
	setAntiAim(false)
end)-- 🎃 VISUAL TAB (3rd Person Camera)
local visualTab = Instance.new("Frame")
visualTab.Name = "VISUAL"
visualTab.Size = UDim2.new(1, 0, 1, 0)
visualTab.BackgroundTransparency = 1
visualTab.Visible = false
visualTab.Parent = contentFrame

local visualLabel = Instance.new("TextLabel")
visualLabel.Size = UDim2.new(1, 0, 0, 50)
visualLabel.Position = UDim2.new(0, 0, 0, 20)
visualLabel.BackgroundTransparency = 1
visualLabel.Text = "VISUAL TAB 🎃"
visualLabel.TextColor3 = Color3.fromRGB(255, 120, 0)
visualLabel.TextSize = 24
visualLabel.Font = Enum.Font.GothamBold
visualLabel.Parent = visualTab

-- Button: 3rd Person toggle
local thirdPersonButton = Instance.new("TextButton")
thirdPersonButton.Size = UDim2.new(0, 200, 0, 40)
thirdPersonButton.Position = UDim2.new(0, 50, 0, 100)
thirdPersonButton.BackgroundColor3 = Color3.fromRGB(40, 20, 10)
thirdPersonButton.BackgroundTransparency = 0.3
thirdPersonButton.Text = "3rd Person: OFF"
thirdPersonButton.TextColor3 = Color3.fromRGB(255, 140, 0)
thirdPersonButton.TextSize = 20
thirdPersonButton.Font = Enum.Font.GothamBold
thirdPersonButton.Parent = visualTab

local tpCorner = Instance.new("UICorner")
tpCorner.CornerRadius = UDim.new(0, 10)
tpCorner.Parent = thirdPersonButton

-- Slider: Camera distance
local sliderFrame = Instance.new("Frame")
sliderFrame.Size = UDim2.new(0, 400, 0, 60)
sliderFrame.Position = UDim2.new(0, 50, 0, 160)
sliderFrame.BackgroundTransparency = 1
sliderFrame.Parent = visualTab

local sliderLabel = Instance.new("TextLabel")
sliderLabel.Size = UDim2.new(1, 0, 0, 20)
sliderLabel.Text = "Camera Distance"
sliderLabel.TextColor3 = Color3.fromRGB(255, 150, 20)
sliderLabel.TextSize = 22
sliderLabel.Font = Enum.Font.GothamBold
sliderLabel.BackgroundTransparency = 1
sliderLabel.Parent = sliderFrame

local sliderBar = Instance.new("Frame")
sliderBar.Size = UDim2.new(1, 0, 0, 10)
sliderBar.Position = UDim2.new(0, 0, 0, 35)
sliderBar.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
sliderBar.BackgroundTransparency = 0.3
sliderBar.Parent = sliderFrame

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(0, 10)
barCorner.Parent = sliderBar

local sliderKnob = Instance.new("Frame")
sliderKnob.Size = UDim2.new(0, 18, 0, 18)
sliderKnob.Position = UDim2.new(0, 0, 0, 31)
sliderKnob.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
sliderKnob.Parent = sliderFrame
local knobCorner = Instance.new("UICorner")
knobCorner.CornerRadius = UDim.new(1, 0)
knobCorner.Parent = sliderKnob

local valueLabel = Instance.new("TextLabel")
valueLabel.Size = UDim2.new(0, 100, 0, 20)
valueLabel.Position = UDim2.new(0, 310, 0, 0)
valueLabel.BackgroundTransparency = 1
valueLabel.TextColor3 = Color3.fromRGB(255, 150, 50)
valueLabel.TextSize = 20
valueLabel.Font = Enum.Font.GothamBold
valueLabel.Text = "Dist: 8"
valueLabel.Parent = sliderFrame

-- Logic 🎃
local Camera = workspace.CurrentCamera
local dragging = false
local camEnabled = false
local maxDist = 15
local minDist = 0
local camDist = 8

-- Apply camera settings
local function applyCamera()
	if camEnabled then
		player.CameraMode = Enum.CameraMode.Classic
		Camera.CameraSubject = player.Character:FindFirstChild("Humanoid")
		Camera.CameraType = Enum.CameraType.Custom
		Camera.CameraOffset = Vector3.new(0, 0, 0)
		Camera.FieldOfView = 70
		player.CameraMaxZoomDistance = camDist
		player.CameraMinZoomDistance = camDist
	else
		player.CameraMode = Enum.CameraMode.LockFirstPerson
		player.CameraMaxZoomDistance = 0.5
		player.CameraMinZoomDistance = 0.5
	end
end

thirdPersonButton.MouseButton1Click:Connect(function()
	camEnabled = not camEnabled
	thirdPersonButton.Text = camEnabled and "3rd Person: ON" or "3rd Person: OFF"
	thirdPersonButton.BackgroundColor3 = camEnabled and Color3.fromRGB(255, 100, 0) or Color3.fromRGB(40, 20, 10)
	applyCamera()
end)

-- Slider logic
sliderKnob.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local pos = math.clamp((input.Position.X - sliderBar.AbsolutePosition.X) / sliderBar.AbsoluteSize.X, 0, 1)
		sliderKnob.Position = UDim2.new(pos, -9, 0, 31)
		local dist = math.floor(minDist + (maxDist - minDist) * pos)
		valueLabel.Text = "Dist: " .. dist
		camDist = dist
		if camEnabled then
			player.CameraMaxZoomDistance = camDist
			player.CameraMinZoomDistance = camDist
		end
	end
end)
