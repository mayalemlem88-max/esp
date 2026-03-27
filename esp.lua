local Players = game:GetService("Players")

local function createOverheadUI(player, character)
	local head = character:WaitForChild("Head")
	
	-- 1. Create the Highlight effect
	local highlight = Instance.new("Highlight")
	highlight.Name = "PlayerHighlight"
	highlight.FillColor = Color3.fromRGB(255, 0, 0) -- Red fill
	highlight.OutlineColor = Color3.fromRGB(255, 255, 255) -- White outline
	highlight.Parent = character
	
	-- 2. Create the BillboardGui (The container for the text)
	local billboard = Instance.new("BillboardGui")
	billboard.Name = "OverheadName"
	billboard.Size = UDim2.new(0, 200, 0, 50)
	billboard.StudsOffset = Vector3.new(0, 3, 0) -- Positions it 3 studs above the head
	billboard.Adornee = head
	billboard.AlwaysOnTop = true
	billboard.Parent = head
	
	-- 3. Create the TextLabel
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = player.Name
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextStrokeTransparency = 0 -- Adds an outline to the text
	label.TextScaled = true
	label.Font = Enum.Font.GothamBold
	label.Parent = billboard
end

-- Run for players who join the game
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		createOverheadUI(player, character)
	end)
end)

-- Run for players already in the game (useful for testing)
for _, player in pairs(Players:GetPlayers()) do
	if player.Character then
		createOverheadUI(player, player.Character)
	end
end
