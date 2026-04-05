-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game.CoreGui

-- Create Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 150)
frame.Position = UDim2.new(0, 50, 0, 50)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

-- Create Title Label
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "Simple TatRaESP"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
title.Parent = frame

-- Create ESP Toggle Button
local espButton = Instance.new("TextButton")
espButton.Size = UDim2.new(0, 20, 0, 20)
espButton.Position = UDim2.new(0, 10, 0, 50)
espButton.Text = "☐" -- Unchecked state
espButton.TextColor3 = Color3.fromRGB(255, 255, 255)
espButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
espButton.Parent = frame

-- Create ESP Label
local espLabel = Instance.new("TextLabel")
espLabel.Size = UDim2.new(0, 50, 0, 20)
espLabel.Position = UDim2.new(0, 40, 0, 50)
espLabel.Text = "ESP"
espLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
espLabel.BackgroundTransparency = 1
espLabel.Parent = frame

-- Create Color Changer Slider
local colorSlider = Instance.new("TextButton")
colorSlider.Size = UDim2.new(0, 180, 0, 20)
colorSlider.Position = UDim2.new(0, 10, 0, 80)
colorSlider.Text = "Change Color"
colorSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
colorSlider.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
colorSlider.Parent = frame

local colorIndex = 1
local colors = {
    Color3.fromRGB(255, 0, 0), -- Red
    Color3.fromRGB(0, 255, 0), -- Green
    Color3.fromRGB(0, 0, 255), -- Blue
    Color3.fromRGB(255, 255, 0), -- Yellow
    Color3.fromRGB(255, 0, 255), -- Magenta
    Color3.fromRGB(0, 255, 255) -- Cyan
}

local function highlightCharacter(character, enable)
    local highlight = character:FindFirstChildOfClass("Highlight")
    if enable then
        if not highlight then
            highlight = Instance.new("Highlight")
            highlight.Parent = character
        end
        highlight.FillColor = colors[colorIndex]
        highlight.OutlineColor = colors[colorIndex]
    else
        if highlight then
            highlight:Destroy()
        end
    end
end

-- Toggle ESP function
local espEnabled = false
local function toggleESP()
    espEnabled = not espEnabled
    espButton.Text = espEnabled and "☑" or "☐" -- Update checkmark
    
    for _, player in pairs(game.Players:GetPlayers()) do
        if player.Character then
            highlightCharacter(player.Character, espEnabled)
        end
    end
end

espButton.MouseButton1Click:Connect(toggleESP)

-- Change Color function
local function changeColor()
    colorIndex = colorIndex % #colors + 1 -- Cycle through colors
    
    if espEnabled then
        for _, player in pairs(game.Players:GetPlayers()) do
            if player.Character then
                highlightCharacter(player.Character, true)
            end
        end
    end
end

colorSlider.MouseButton1Click:Connect(changeColor)

-- Apply highlight to new players when ESP is enabled
game.Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        if espEnabled then
            highlightCharacter(character, true)
        end
    end)
end)

-- Handle Right Ctrl key press to toggle screen visibility
local UserInputService = game:GetService("UserInputService")
local isGuiVisible = true

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.RightControl then
        isGuiVisible = not isGuiVisible
        screenGui.Enabled = isGuiVisible
    end
end)