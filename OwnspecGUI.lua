local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local spectateIndex = 1
local spectatorsList = {}
local spectating = false
local currentTarget
local running = true
local MAX_DISTANCE = 1500

local oldGui = player:WaitForChild("PlayerGui"):FindFirstChild("OwnspecGUI")
if oldGui then oldGui:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "OwnspecGUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function makeRounded(obj, radius)
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, radius)
c.Parent = obj
end

local function notify(text)
task.defer(function()
pcall(function()
StarterGui:SetCore("SendNotification", {Title = "Spectator", Text = text, Duration = 2})
end)
end)
end

-- UI utama
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 55)
frame.Position = UDim2.new(0.5, -140, 1, -75)
frame.BackgroundColor3 = Color3.fromRGB(10, 15, 25)
frame.BackgroundTransparency = 0.15
frame.BorderSizePixel = 0
frame.Parent = gui
makeRounded(frame, 10)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 200, 255)
stroke.Thickness = 1.8
stroke.Parent = frame

local displayNameLabel = Instance.new("TextLabel")
displayNameLabel.Size = UDim2.new(0, 160, 0, 25)
displayNameLabel.Position = UDim2.new(0.5, -80, 0, 4)
displayNameLabel.BackgroundTransparency = 1
displayNameLabel.TextColor3 = Color3.fromRGB(0, 200, 255)
displayNameLabel.TextScaled = true
displayNameLabel.Font = Enum.Font.GothamBold
displayNameLabel.Parent = frame

local indexLabel = Instance.new("TextLabel")
indexLabel.Size = UDim2.new(0, 160, 0, 18)
indexLabel.Position = UDim2.new(0.5, -80, 0, 27)
indexLabel.BackgroundTransparency = 1
indexLabel.TextColor3 = Color3.fromRGB(150, 200, 255)
indexLabel.TextScaled = true
indexLabel.Font = Enum.Font.GothamBold
indexLabel.Parent = frame

local nextButton = Instance.new("TextButton")
nextButton.Size = UDim2.new(0, 50, 0, 28)
nextButton.Position = UDim2.new(1, -55, 0.5, -10)
nextButton.BackgroundColor3 = Color3.fromRGB(0, 40, 80)
nextButton.TextColor3 = Color3.fromRGB(0, 200, 255)
nextButton.Font = Enum.Font.GothamBold
nextButton.Text = "▶"
nextButton.AutoButtonColor = false
nextButton.Parent = frame
makeRounded(nextButton, 8)

local prevButton = Instance.new("TextButton")
prevButton.Size = UDim2.new(0, 50, 0, 28)
prevButton.Position = UDim2.new(0, 5, 0.5, -10)
prevButton.BackgroundColor3 = Color3.fromRGB(0, 40, 80)
prevButton.TextColor3 = Color3.fromRGB(0, 200, 255)
prevButton.Font = Enum.Font.GothamBold
prevButton.Text = "◀"
prevButton.AutoButtonColor = false
prevButton.Parent = frame
makeRounded(prevButton, 8)

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 22, 0, 22)
closeButton.Position = UDim2.new(0.5, -11, 0, -16)
closeButton.BackgroundColor3 = Color3.fromRGB(20, 30, 50)
closeButton.TextColor3 = Color3.fromRGB(0, 200, 255)
closeButton.Text = "X"
closeButton.Font = Enum.Font.GothamBold
closeButton.TextScaled = true
closeButton.AutoButtonColor = false
closeButton.Parent = frame
makeRounded(closeButton, 6)

local infoFrame = Instance.new("Frame")
infoFrame.Size = UDim2.new(0, 150, 0, 60)
infoFrame.Position = UDim2.new(1, -160, 0, 20)
infoFrame.BackgroundColor3 = Color3.fromRGB(10, 15, 25)
infoFrame.BackgroundTransparency = 0.2
infoFrame.BorderSizePixel = 0
infoFrame.Parent = gui
makeRounded(infoFrame, 10)

local infoStroke = Instance.new("UIStroke")
infoStroke.Color = Color3.fromRGB(0, 200, 255)
infoStroke.Thickness = 1.5
infoStroke.Parent = infoFrame

local avatar = Instance.new("ImageButton")
avatar.Size = UDim2.new(0, 45, 0, 45)
avatar.Position = UDim2.new(0, 8, 0, 8)
avatar.BackgroundColor3 = Color3.fromRGB(20, 25, 40)
avatar.AutoButtonColor = false
avatar.Parent = infoFrame
makeRounded(avatar, 10)

local usernameLabel = Instance.new("TextLabel")
usernameLabel.Size = UDim2.new(0, 85, 0, 20)
usernameLabel.Position = UDim2.new(0, 60, 0, 10)
usernameLabel.BackgroundTransparency = 1
usernameLabel.TextColor3 = Color3.fromRGB(0, 200, 255)
usernameLabel.TextScaled = true
usernameLabel.Font = Enum.Font.GothamBold
usernameLabel.TextXAlignment = Enum.TextXAlignment.Left
usernameLabel.Parent = infoFrame

local distanceLabel = Instance.new("TextLabel")
distanceLabel.Size = UDim2.new(0, 85, 0, 20)
distanceLabel.Position = UDim2.new(0, 60, 0, 33)
distanceLabel.BackgroundTransparency = 1
distanceLabel.TextColor3 = Color3.fromRGB(150, 200, 255)
distanceLabel.TextScaled = true
distanceLabel.Font = Enum.Font.Gotham
distanceLabel.TextXAlignment = Enum.TextXAlignment.Left
distanceLabel.Parent = infoFrame

-- =====================================
-- FUNCTIONAL
-- =====================================

local function updateList()
spectatorsList = {}
local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
if myRoot then
local dist = (plr.Character.HumanoidRootPart.Position - myRoot.Position).Magnitude
if dist <= MAX_DISTANCE then
table.insert(spectatorsList, plr)
end
else
table.insert(spectatorsList, plr)
end
end
end
table.sort(spectatorsList, function(a, b)
return a.DisplayName:lower() < b.DisplayName:lower()
end)
end

local function updateIndexLabel()
if #spectatorsList > 0 then
indexLabel.Text = string.format("%d/%d", spectateIndex, #spectatorsList)
else
indexLabel.Text = "0/0"
end
end

local function setTarget(target)
currentTarget = target
if not target then
displayNameLabel.Text = ""
usernameLabel.Text = ""
avatar.Image = ""
camera.CameraSubject = player.Character and player.Character:FindFirstChild("Humanoid")
updateIndexLabel()
return
end
displayNameLabel.Text = target.DisplayName
usernameLabel.Text = target.Name
local thumb = Players:GetUserThumbnailAsync(target.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
avatar.Image = thumb
if target.Character and target.Character:FindFirstChild("Humanoid") then
camera.CameraSubject = target.Character:FindFirstChild("Humanoid")
end
updateIndexLabel()
end

local function updateDistance()
if spectating and currentTarget and player.Character and currentTarget.Character then
local myRoot = player.Character:FindFirstChild("HumanoidRootPart")
local targetRoot = currentTarget.Character:FindFirstChild("HumanoidRootPart")
if myRoot and targetRoot then
local dist = (myRoot.Position - targetRoot.Position).Magnitude
distanceLabel.Text = string.format("%.1f studs", dist)
return
end
end
distanceLabel.Text = ""
end

-- tombol
nextButton.MouseButton1Click:Connect(function()
if not running then return end
updateList()
if #spectatorsList == 0 then return end
spectateIndex += 1
if spectateIndex > #spectatorsList then spectateIndex = 1 end
setTarget(spectatorsList[spectateIndex])
end)

prevButton.MouseButton1Click:Connect(function()
if not running then return end
updateList()
if #spectatorsList == 0 then return end
spectateIndex -= 1
if spectateIndex < 1 then spectateIndex = #spectatorsList end
setTarget(spectatorsList[spectateIndex])
end)

closeButton.MouseButton1Click:Connect(function()
running = false
spectating = false
currentTarget = nil
camera.CameraSubject = player.Character and player.Character:FindFirstChild("Humanoid")
camera.CameraType = Enum.CameraType.Custom
gui:Destroy()
end)

avatar.MouseButton1Click:Connect(function()
if currentTarget then
if setclipboard then
setclipboard(currentTarget.Name)
notify("Copied username: " .. currentTarget.Name)
else
notify("Clipboard tidak didukung di device ini.")
end
end
end)

updateList()
if #spectatorsList > 0 then
spectating = true
spectateIndex = 1
setTarget(spectatorsList[1])
end

local renderConn
renderConn = RunService.RenderStepped:Connect(function()
if not running then
renderConn:Disconnect()
return
end
if spectating and currentTarget then
if currentTarget.Character and currentTarget.Character:FindFirstChild("Humanoid") then
camera.CameraSubject = currentTarget.Character:FindFirstChild("Humanoid")
else
updateList()
if #spectatorsList > 0 then
setTarget(spectatorsList[1])
end
end
updateDistance()
end
end)

task.spawn(function()
while running do
updateList()
updateIndexLabel()
task.wait(5)
end
end)

Players.PlayerAdded:Connect(function()
if running then updateList() end
end)

Players.PlayerRemoving:Connect(function()
if running then updateList() end
if currentTarget and not currentTarget.Parent then
setTarget(nil)
end
end)

