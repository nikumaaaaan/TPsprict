local player = game.Players.LocalPlayer

local slots = {
    [1] = nil,
    [2] = nil,
    [3] = nil
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0.8, 0, 0.4, 0)
Frame.Position = UDim2.new(0.1, 0, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
Frame.BackgroundTransparency = 0.6
Frame.BorderSizePixel = 0

Instance.new("UICorner", Frame)

local Stroke = Instance.new("UIStroke", Frame)
Stroke.Color = Color3.fromRGB(0, 200, 255)
Stroke.Thickness = 2

local Status = Instance.new("TextLabel", Frame)
Status.Size = UDim2.new(1, 0, 0.15, 0)
Status.Position = UDim2.new(0, 0, 0.85, 0)
Status.BackgroundTransparency = 1
Status.TextColor3 = Color3.fromRGB(0,200,255)
Status.TextScaled = true
Status.Text = ""

local function createRow(y, slot)
    local Save = Instance.new("TextButton", Frame)
    Save.Size = UDim2.new(0.4, 0, 0.2, 0)
    Save.Position = UDim2.new(0.05, 0, y, 0)
    Save.Text = "SAVE "..slot
    Save.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    Save.BackgroundTransparency = 0.3
    Save.TextColor3 = Color3.new(1,1,1)
    Save.TextScaled = true
    Instance.new("UICorner", Save)
    Instance.new("UIStroke", Save).Color = Color3.fromRGB(0,200,255)

    local Load = Instance.new("TextButton", Frame)
    Load.Size = UDim2.new(0.4, 0, 0.2, 0)
    Load.Position = UDim2.new(0.55, 0, y, 0)
    Load.Text = "LOAD "..slot
    Load.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    Load.BackgroundTransparency = 0.3
    Load.TextColor3 = Color3.new(0,0,0)
    Load.TextScaled = true
    Instance.new("UICorner", Load)
    Instance.new("UIStroke", Load).Color = Color3.fromRGB(0,200,255)

    Save.MouseButton1Click:Connect(function()
        local char = player.Character or player.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart")
        slots[slot] = hrp.CFrame
        Status.Text = "SLOT "..slot.." SAVED"
        task.wait(1)
        Status.Text = ""
    end)

    Load.MouseButton1Click:Connect(function()
        if not slots[slot] then
            Status.Text = "EMPTY"
            task.wait(1)
            Status.Text = ""
            return
        end

        local char = player.Character or player.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart")
        hrp.CFrame = slots[slot]
        Status.Text = "SLOT "..slot.." LOADED"
        task.wait(1)
        Status.Text = ""
    end)
end

createRow(0.05, 1)
createRow(0.3, 2)
createRow(0.55, 3)
