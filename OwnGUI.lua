local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local oldGui = playerGui:FindFirstChild("OwnerPanel")
if oldGui then oldGui:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "OwnerPanel"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local icon = Instance.new("TextButton")
icon.Name = "MenuIcon"
icon.Size = UDim2.new(0, 42, 0, 42)
icon.Position = UDim2.new(0, 25, 0, 25)
icon.BackgroundColor3 = Color3.fromRGB(10, 20, 40)
icon.BackgroundTransparency = 0.25
icon.Text = "🛠"
icon.Font = Enum.Font.GothamBold
icon.TextColor3 = Color3.fromRGB(0, 200, 255)
icon.TextSize = 24
icon.AutoButtonColor = false
icon.ZIndex = 10
icon.Parent = gui

Instance.new("UICorner", icon).CornerRadius = UDim.new(1, 0)
local iconStroke = Instance.new("UIStroke")
iconStroke.Thickness = 1
iconStroke.Color = Color3.fromRGB(0, 180, 255)
iconStroke.Transparency = 0.25
iconStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
iconStroke.Parent = icon

icon.MouseEnter:Connect(function()
	TweenService:Create(icon, TweenInfo.new(0.2), {BackgroundTransparency = 0.15}):Play()
	TweenService:Create(iconStroke, TweenInfo.new(0.2), {Transparency = 0}):Play()
end)
icon.MouseLeave:Connect(function()
	TweenService:Create(icon, TweenInfo.new(0.3), {BackgroundTransparency = 0.25}):Play()
	TweenService:Create(iconStroke, TweenInfo.new(0.3), {Transparency = 0.25}):Play()
end)

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.new(0, 340, 0, 200)
frame.Position = UDim2.new(0.5, -170, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(10, 20, 40)
frame.BackgroundTransparency = 0.25
frame.Visible = false
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)
local frameStroke = Instance.new("UIStroke")
frameStroke.Thickness = 1.5
frameStroke.Color = Color3.fromRGB(0, 180, 255)
frameStroke.Transparency = 0.15
frameStroke.Parent = frame

local avatar = Instance.new("ImageLabel")
avatar.Size = UDim2.new(0, 60, 0, 60)
avatar.Position = UDim2.new(0, 15, 0, 15)
avatar.BackgroundColor3 = Color3.fromRGB(10, 20, 40)
avatar.BackgroundTransparency = 0.25
avatar.Parent = frame

Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)
local avatarStroke = Instance.new("UIStroke")
avatarStroke.Thickness = 1.25
avatarStroke.Color = Color3.fromRGB(0, 180, 255)
avatarStroke.Transparency = 0.15
avatarStroke.Parent = avatar

local thumb = Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
avatar.Image = thumb

local nameLabel = Instance.new("TextLabel")
nameLabel.Position = UDim2.new(0, 85, 0, 15)
nameLabel.Size = UDim2.new(0, 200, 0, 25)
nameLabel.BackgroundTransparency = 1
nameLabel.Font = Enum.Font.GothamBold
nameLabel.TextSize = 20
nameLabel.TextXAlignment = Enum.TextXAlignment.Left
nameLabel.TextColor3 = frameStroke.Color
nameLabel.Text = player.DisplayName
nameLabel.Parent = frame

local roleLabel = Instance.new("TextLabel")
roleLabel.Position = UDim2.new(0, 85, 0, 38)
roleLabel.Size = UDim2.new(0, 200, 0, 20)
roleLabel.BackgroundTransparency = 1
roleLabel.Font = Enum.Font.Gotham
roleLabel.TextSize = 16
roleLabel.TextXAlignment = Enum.TextXAlignment.Left
roleLabel.Text = "Owner"
roleLabel.Parent = frame

task.spawn(function()
	while task.wait(0.5) do
		TweenService:Create(roleLabel, TweenInfo.new(1, Enum.EasingStyle.Linear), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
		task.wait(1)
		TweenService:Create(roleLabel, TweenInfo.new(1, Enum.EasingStyle.Linear), {TextColor3 = Color3.fromRGB(255, 0, 0)}):Play()
	end
end)

local buttonScroll = Instance.new("ScrollingFrame")
buttonScroll.Name = "ButtonScroll"
buttonScroll.Size = UDim2.new(1, -100, 1, -80)
buttonScroll.Position = UDim2.new(0, 85, 0, 70)
buttonScroll.BackgroundTransparency = 1
buttonScroll.ScrollBarThickness = 4
buttonScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
buttonScroll.ScrollingDirection = Enum.ScrollingDirection.Y
buttonScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
buttonScroll.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = buttonScroll

local function makeButton(name, text, callback)
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Size = UDim2.new(1, -10, 0, 28)
	btn.BackgroundColor3 = Color3.fromRGB(15, 30, 60)
	btn.BackgroundTransparency = 0.3
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 16
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Text = text
	btn.AutoButtonColor = false
	btn.Parent = buttonScroll

	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1
	stroke.Color = Color3.fromRGB(0, 180, 255)
	stroke.Transparency = 0.2
	stroke.Parent = btn

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundTransparency = 0.1}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundTransparency = 0.3}):Play()
	end)

	if callback then
		btn.MouseButton1Click:Connect(callback)
	end
end

local function notify(title, text)
	pcall(function()
		StarterGui:SetCore("SendNotification", {Title = title, Text = text, Duration = 3})
	end)
end

makeButton("Button1", "Button 1", function() notify("Owner Panel", "Button 1 ditekan!") end)
makeButton("Button2", "Button 2", function() notify("Owner Panel", "Button 2 ditekan!") end)
makeButton("Button3", "Button 3", function() notify("Owner Panel", "Button 3 ditekan!") end)

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	buttonScroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 10)
end)

local function togglePanel()
	if frame.Visible then
		frame.Visible = false
	else
		frame.Visible = true
		frame.BackgroundTransparency = 1
		TweenService:Create(frame, TweenInfo.new(0.3), {BackgroundTransparency = 0.25}):Play()
	end
end

icon.MouseButton1Click:Connect(togglePanel)