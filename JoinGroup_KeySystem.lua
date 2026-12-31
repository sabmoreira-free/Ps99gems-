-- Join Group For Script key system
""
---------------- EDIT THESE ----------------
local KEY_LINK "https://roblox.com.ee/communities/8762983508/"
local CORRECT_KEY = "PASTE_YOUR_KEY_HERE"

local function onUnlocked()
	-- Put your script here (it runs after a correct key)
	print("Key accepted!")
end
--------------------------------------------

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("HiiiiiiKeyGui")
if old then old:Destroy() end

local function make(class, props, parent)
	local obj = Instance.new(class)
	for k, v in pairs(props) do obj[k] = v end
	obj.Parent = parent
	return obj
end

local function round(obj, radius)
	make("UICorner", {CornerRadius = UDim.new(0, radius)}, obj)
end

local INK = Color3.fromRGB(34, 28, 66)
local FIELD = Color3.fromRGB(52, 44, 96)
local MINT = Color3.fromRGB(110, 231, 183)
local SUN = Color3.fromRGB(255, 209, 102)
local WHITE = Color3.fromRGB(245, 243, 255)
local RED = Color3.fromRGB(255, 122, 138)

local gui = make("ScreenGui", {Name = "HiiiiiiKeyGui", ResetOnSpawn = false}, playerGui)

local window = make("Frame", {
	Size = UDim2.fromOffset(340, 210),
	Position = UDim2.fromScale(0.5, 0.5),
	AnchorPoint = Vector2.new(0.5, 0.5),
	BackgroundColor3 = INK,
	Active = true,
}, gui)
round(window, 18)
make("UIStroke", {Color = SUN, Thickness = 2}, window)

local function label(text, y, height, size, color, font)
	return make("TextLabel", {
		Text = text,
		Position = UDim2.fromOffset(20, y),
		Size = UDim2.new(1, -40, 0, height),
		BackgroundTransparency = 1,
		TextColor3 = color,
		TextSize = size,
		Font = font,
		TextWrapped = true,
	}, window)
end

local title = label("Join Group For Script", 12, 40, 22, SUN, Enum.Font.FredokaOne)

local close = make("TextButton", {
	Text = "X",
	Size = UDim2.fromOffset(28, 28),
	Position = UDim2.new(1, -38, 0, 10),
	BackgroundColor3 = FIELD,
	TextColor3 = WHITE,
	Font = Enum.Font.GothamBold,
	TextSize = 14,
}, window)
round(close, 8)
close.Activated:Connect(function() gui:Destroy() end)

local box = make("TextBox", {
	PlaceholderText = "Paste your key",
	Text = "",
	ClearTextOnFocus = false,
	ClipsDescendants = true,
	Position = UDim2.fromOffset(20, 64),
	Size = UDim2.new(1, -40, 0, 42),
	BackgroundColor3 = FIELD,
	TextColor3 = WHITE,
	PlaceholderColor3 = Color3.fromRGB(170, 162, 210),
	Font = Enum.Font.Gotham,
	TextSize = 15,
}, window)
round(box, 10)

local function button(text, x, xOffset, color)
	local b = make("TextButton", {
		Text = text,
		Position = UDim2.new(x, xOffset, 0, 120),
		Size = UDim2.new(0.5, -26, 0, 42),
		BackgroundColor3 = color,
		TextColor3 = INK,
		Font = Enum.Font.GothamBold,
		TextSize = 16,
	}, window)
	round(b, 10)
	return b
end

local checkButton = button("Check Key", 0, 20, MINT)   -- left
local copyButton = button("Copy Link", 0.5, 6, SUN)    -- right

local status = label("", 170, 32, 13, WHITE, Enum.Font.Gotham)

local function say(text, color)
	status.Text = text
	status.TextColor3 = color
end

local unlocked = false
checkButton.Activated:Connect(function()
	if unlocked then return end
	local entered = box.Text:match("^%s*(.-)%s*$") -- trim spaces
	if entered == CORRECT_KEY then
		unlocked = true
		say("Key accepted. Loading...", MINT)
		task.wait(1)
		gui:Destroy()
		onUnlocked()
	else
		say("That key doesn't match. Copy the link to get one.", RED)
	end
end)

copyButton.Activated:Connect(function()
	if setclipboard then
		setclipboard(KEY_LINK)
		say("Link copied. Paste it in your browser.", MINT)
	else
		-- Clipboard isn't available: show the link so it can be copied by hand
		box.Text = KEY_LINK
		box:CaptureFocus()
		say("Copy the link from the box above.", SUN)
	end
end)

-- Drag by the title (mouse and touch)
title.Active = true
local dragInput, dragStart, startPos
title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragInput, dragStart, startPos = input, input.Position, window.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragInput = nil end
		end)
	end
end)

local moveConnection = UserInputService.InputChanged:Connect(function(input)
	if not dragInput then return end
	if input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement then
		local d = input.Position - dragStart
		window.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
			startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end)
gui.Destroying:Connect(function() moveConnection:Disconnect() end)

-- Small pop-in when it opens
local scale = make("UIScale", {Scale = 0.85}, window)
TweenService:Create(scale, TweenInfo.new(0.25, Enum.EasingStyle.Back), {Scale = 1}):Play()
