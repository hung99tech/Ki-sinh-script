-- Parasite Orbit & Fling Menu (Standalone LocalScript)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ================= UI SETUP =================
local guiParent = (gethui and gethui()) or LocalPlayer:WaitForChild("PlayerGui")
local oldGui = guiParent:FindFirstChild("ParasiteOrbitMenu")
if oldGui then oldGui:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ParasiteOrbitMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = guiParent

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 265, 0, 325)
Main.Position = UDim2.new(0.5, -132, 0.5, -162)
Main.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = ScreenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = Main

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 32)
TopBar.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 8)
topCorner.Parent = TopBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -66, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "HACK KÃ SINH á»A LÃN Äáº¦U"
Title.TextColor3 = Color3.fromRGB(240, 240, 248)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 24)
MinBtn.Position = UDim2.new(1, -62, 0, 4)
MinBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 54)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.new(1, 1, 1)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.Parent = TopBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 5)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 24)
CloseBtn.Position = UDim2.new(1, -32, 0, 4)
CloseBtn.BackgroundColor3 = Color3.fromRGB(165, 48, 56)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 13
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)

-- Dragging
do
	local dragging, dragInput, dragStart, startPos
	TopBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = Main.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	TopBar.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

local Body = Instance.new("Frame")
Body.Size = UDim2.new(1, -16, 1, -44)
Body.Position = UDim2.new(0, 8, 0, 38)
Body.BackgroundTransparency = 1
Body.Parent = Main

-- Target header + Refresh
local TargetLabel = Instance.new("TextLabel")
TargetLabel.Size = UDim2.new(1, -74, 0, 22)
TargetLabel.BackgroundTransparency = 1
TargetLabel.Text = "Má»¥c tiÃªu: ChÆ°a chá»n"
TargetLabel.TextColor3 = Color3.fromRGB(190, 210, 255)
TargetLabel.Font = Enum.Font.GothamSemibold
TargetLabel.TextSize = 12
TargetLabel.TextXAlignment = Enum.TextXAlignment.Left
TargetLabel.Parent = Body

local RefreshBtn = Instance.new("TextButton")
RefreshBtn.Size = UDim2.new(0, 70, 0, 22)
RefreshBtn.Position = UDim2.new(1, -70, 0, 0)
RefreshBtn.BackgroundColor3 = Color3.fromRGB(58, 62, 78)
RefreshBtn.Text = "Refresh"
RefreshBtn.TextColor3 = Color3.new(1, 1, 1)
RefreshBtn.Font = Enum.Font.GothamBold
RefreshBtn.TextSize = 11
RefreshBtn.Parent = Body
Instance.new("UICorner", RefreshBtn).CornerRadius = UDim.new(0, 5)

local PlayerList = Instance.new("ScrollingFrame")
PlayerList.Size = UDim2.new(1, 0, 0, 95)
PlayerList.Position = UDim2.new(0, 0, 0, 26)
PlayerList.BackgroundColor3 = Color3.fromRGB(21, 21, 25)
PlayerList.BorderSizePixel = 0
PlayerList.ScrollBarThickness = 5
PlayerList.Parent = Body
Instance.new("UICorner", PlayerList).CornerRadius = UDim.new(0, 6)

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 3)
listLayout.Parent = PlayerList

-- Speed & Distance inputs
local SpeedBox = Instance.new("TextBox")
SpeedBox.Size = UDim2.new(0.48, 0, 0, 26)
SpeedBox.Position = UDim2.new(0, 0, 0, 128)
SpeedBox.BackgroundColor3 = Color3.fromRGB(38, 38, 45)
SpeedBox.Text = "5"
SpeedBox.PlaceholderText = "Speed"
SpeedBox.TextColor3 = Color3.new(1, 1, 1)
SpeedBox.Font = Enum.Font.Gotham
SpeedBox.TextSize = 12
SpeedBox.Parent = Body
Instance.new("UICorner", SpeedBox).CornerRadius = UDim.new(0, 5)

local DistBox = Instance.new("TextBox")
DistBox.Size = UDim2.new(0.48, 0, 0, 26)
DistBox.Position = UDim2.new(0.52, 0, 0, 128)
DistBox.BackgroundColor3 = Color3.fromRGB(38, 38, 45)
DistBox.Text = "5"
DistBox.PlaceholderText = "Distance"
DistBox.TextColor3 = Color3.new(1, 1, 1)
DistBox.Font = Enum.Font.Gotham
DistBox.TextSize = 12
DistBox.Parent = Body
Instance.new("UICorner", DistBox).CornerRadius = UDim.new(0, 5)

local function makeBtn(text, yPos, wScale, xScale, color)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(wScale, -3, 0, 32)
	b.Position = UDim2.new(xScale, xScale > 0 and 3 or 0, 0, yPos)
	b.BackgroundColor3 = color
	b.Text = text
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 12
	b.Parent = Body
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	return b
end

local ParasiteBtn   = makeBtn("KÃ­ sinh (Orbit)", 162, 0.5, 0,   Color3.fromRGB(46, 125, 92))
local UnparasiteBtn = makeBtn("ThÃ´i kÃ­ sinh",    162, 0.5, 0.5, Color3.fromRGB(110, 55, 62))
local BackBtn       = makeBtn("TELE LÆ°ng: OFF",   200, 1.0, 0,   Color3.fromRGB(68, 76, 128))
local FlingBtn      = makeBtn("Fling (BETA!)",      238, 1.0, 0,   Color3.fromRGB(185, 86, 38))

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, 0, 0, 18)
StatusLabel.Position = UDim2.new(0, 0, 1, -18)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Tráº¡ng thÃ¡i: Sáºµn sÃ ng"
StatusLabel.TextColor3 = Color3.fromRGB(170, 175, 185)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = Body

-- ================= CORE LOGIC =================
local selectedPlayer = nil
local orbitConn = nil
local backEnabled = false
local backConn = nil
local flingActive = false
local flingToken = 0
local savedCFrame = nil

local function getRoot(char)
	if not char then return nil end
	local hum = char:FindFirstChildOfClass("Humanoid")
	return (hum and hum.RootPart) or char:FindFirstChild("HumanoidRootPart")
end

local function setStatus(txt)
	StatusLabel.Text = "Tráº¡ng thÃ¡i: " .. txt
end

local function setCharacterCollide(char, state)
	if not char then return end
	for _, v in ipairs(char:GetDescendants()) do
		if v:IsA("BasePart") then
			v.CanCollide = state
		end
	end
end

local function stopOrbit()
	if orbitConn then
		orbitConn:Disconnect()
		orbitConn = nil
	end
end

local function stopBack()
	backEnabled = false
	if backConn then
		backConn:Disconnect()
		backConn = nil
	end
	BackBtn.Text = "Sau lÆ°ng: OFF"
	BackBtn.BackgroundColor3 = Color3.fromRGB(68, 76, 128)
end

local function stopFling(returnToSaved)
	flingToken += 1
	flingActive = false
	FlingBtn.Text = "Fling (5s)"
	FlingBtn.BackgroundColor3 = Color3.fromRGB(185, 86, 38)

	local char = LocalPlayer.Character
	local root = getRoot(char)
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if root then
		local bv = root:FindFirstChild("ParasiteWalkFlingBV")
		if bv then bv:Destroy() end
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end
	if hum then
		hum.PlatformStand = false
	end
	setCharacterCollide(char, true)

	if returnToSaved and savedCFrame and root then
		root.CFrame = savedCFrame
		savedCFrame = nil
	end
end

local function getTargetRoot()
	if not selectedPlayer or not selectedPlayer.Parent then return nil end
	return getRoot(selectedPlayer.Character)
end

local function startOrbit()
	local targetRoot = getTargetRoot()
	if not targetRoot then
		setStatus("Chá»n Äá»i thá»§ há»£p lá» trÆ°á»c!")
		return
	end
	stopBack()
	stopOrbit()

	local angle = 0
	orbitConn = RunService.RenderStepped:Connect(function(dt)
		local myRoot = getRoot(LocalPlayer.Character)
		local tRoot = getTargetRoot()
		if not myRoot or not tRoot then
			stopOrbit()
			setStatus("Máº¥t má»¥c tiÃªu")
			return
		end

		local speed = tonumber(SpeedBox.Text) or 5
		local dist = math.max(1.5, tonumber(DistBox.Text) or 5)
		angle += dt * speed

		local offset = Vector3.new(math.cos(angle) * dist, 0, math.sin(angle) * dist)
		local pos = tRoot.Position + offset
		myRoot.CFrame = CFrame.lookAt(pos, tRoot.Position)
		myRoot.AssemblyLinearVelocity = Vector3.zero
		myRoot.AssemblyAngularVelocity = Vector3.zero
	end)
	setStatus("Äang kÃ­ sinh: " .. selectedPlayer.Name)
end

local function toggleBack()
	if backEnabled then
		stopBack()
		setStatus("ÄÃ£ táº¯t bÃ¡m sau lÆ°ng")
		return
	end
	local targetRoot = getTargetRoot()
	if not targetRoot then
		setStatus("Chá»n Äá»i thá»§ há»£p lá» trÆ°á»c!")
		return
	end

	stopOrbit()
	backEnabled = true
	BackBtn.Text = "Sau lÆ°ng: ON"
	BackBtn.BackgroundColor3 = Color3.fromRGB(58, 115, 195)

	backConn = RunService.Heartbeat:Connect(function()
		if not backEnabled then return end
		local myRoot = getRoot(LocalPlayer.Character)
		local tRoot = getTargetRoot()
		if not myRoot or not tRoot then
			stopBack()
			setStatus("Máº¥t má»¥c tiÃªu")
			return
		end

		local dist = math.max(1.5, tonumber(DistBox.Text) or 4)
		-- LuÃ´n giá»¯ á» phÃ­a sau lÆ°ng Äá»i thá»§ vÃ  hÆ°á»ng máº·t theo hÆ°á»ng nhÃ¬n cá»§a Äá»i thá»§
		local behindCF = tRoot.CFrame * CFrame.new(0, 0, dist)
		myRoot.CFrame = CFrame.lookAt(behindCF.Position, behindCF.Position + tRoot.CFrame.LookVector)
		myRoot.AssemblyLinearVelocity = Vector3.zero
		myRoot.AssemblyAngularVelocity = Vector3.zero
	end)
	setStatus("Äang bÃ¡m sau lÆ°ng: " .. selectedPlayer.Name)
end

local function startTimedFling()
	if flingActive then
		stopFling(true)
		setStatus("ÄÃ£ há»§y fling & quay vá»")
		return
	end

	local targetRoot = getTargetRoot()
	local myChar = LocalPlayer.Character
	local myRoot = getRoot(myChar)
	local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
	if not targetRoot or not myRoot or not myHum then
		setStatus("Thiáº¿u nhÃ¢n váº­t hoáº·c má»¥c tiÃªu!")
		return
	end

	stopOrbit()
	stopBack()

	savedCFrame = myRoot.CFrame
	flingToken += 1
	local myToken = flingToken
	flingActive = true

	FlingBtn.Text = "Dá»«ng Fling (5s)"
	FlingBtn.BackgroundColor3 = Color3.fromRGB(190, 45, 55)
	setStatus("Äang fling 5s...")

	local bv = Instance.new("BodyVelocity")
	bv.Name = "ParasiteWalkFlingBV"
	bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
	bv.Velocity = Vector3.zero
	bv.Parent = myRoot

	local startTime = os.clock()
	local stepConn
	stepConn = RunService.Heartbeat:Connect(function()
		if not flingActive or myToken ~= flingToken then
			if stepConn then stepConn:Disconnect() end
			return
		end

		local char = LocalPlayer.Character
		local root = getRoot(char)
		local tRoot = getTargetRoot()
		if not root or not tRoot then
			stepConn:Disconnect()
			stopFling(true)
			return
		end

		setCharacterCollide(char, false)
		-- Walkfling: bÃ¡m dÃ­nh sÃ¡t Äá»i thá»§ + Äáº©y xung lÆ°á»£ng máº¡nh (khÃ´ng xoay mÃ¹ nhÆ° spinfling)
		local jitter = Vector3.new(math.random(-10, 10) * 0.05, 0, math.random(-10, 10) * 0.05)
		root.CFrame = CFrame.new(tRoot.Position + jitter)
		local pushDir = (tRoot.Position - root.Position)
		if pushDir.Magnitude < 0.1 then pushDir = tRoot.CFrame.LookVector end
		bv.Velocity = pushDir.Unit * 160 + Vector3.new(0, 65, 0)
		root.AssemblyLinearVelocity = bv.Velocity

		if os.clock() - startTime >= 5 then
			stepConn:Disconnect()
			stopFling(true)
			setStatus("Xong 5s fling, ÄÃ£ quay vá» chá» cÅ©")
		end
	end)
end

-- ================= PLAYER LIST =================
local function refreshPlayers()
	for _, child in ipairs(PlayerList:GetChildren()) do
		if child:IsA("TextButton") then child:Destroy() end
	end

	local count = 0
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			count += 1
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(1, -6, 0, 24)
			btn.BackgroundColor3 = (plr == selectedPlayer) and Color3.fromRGB(65, 110, 175) or Color3.fromRGB(36, 36, 42)
			btn.Text = plr.DisplayName .. " (@" .. plr.Name .. ")"
			btn.TextColor3 = Color3.new(1, 1, 1)
			btn.Font = Enum.Font.Gotham
			btn.TextSize = 11
			btn.Parent = PlayerList
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

			btn.MouseButton1Click:Connect(function()
				selectedPlayer = plr
				TargetLabel.Text = "Má»¥c tiÃªu: " .. plr.Name
				refreshPlayers()
			end)
		end
	end

	PlayerList.CanvasSize = UDim2.new(0, 0, 0, count * 27)
end

-- ================= BUTTON CONNECTIONS =================
ParasiteBtn.MouseButton1Click:Connect(startOrbit)
UnparasiteBtn.MouseButton1Click:Connect(function()
	stopOrbit()
	setStatus("ÄÃ£ thÃ´i kÃ­ sinh")
end)
BackBtn.MouseButton1Click:Connect(toggleBack)
FlingBtn.MouseButton1Click:Connect(startTimedFling)
RefreshBtn.MouseButton1Click:Connect(refreshPlayers)

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	Body.Visible = not minimized
	Main.Size = minimized and UDim2.new(0, 265, 0, 32) or UDim2.new(0, 265, 0, 325)
	MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
	stopOrbit()
	stopBack()
	stopFling(false)
	ScreenGui:Destroy()
end)

Players.PlayerRemoving:Connect(function(plr)
	if plr == selectedPlayer then
		selectedPlayer = nil
		TargetLabel.Text = "Má»¥c tiÃªu: ÄÃ£ rá»i game"
		stopOrbit()
		stopBack()
	end
	refreshPlayers()
end)

Players.PlayerAdded:Connect(refreshPlayers)
refreshPlayers()
