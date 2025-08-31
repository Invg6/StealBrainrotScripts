-- ⚠️ UTILISER SUR COMPTE SECONDAIRE UNIQUEMENT
-- TP instantané + ESP Brainrot

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- Etat Auto-Return
local autoReturnEnabled = false

-- Fonction pour trouver automatiquement la base
local function getMyBase()
    for _, base in pairs(workspace:GetChildren()) do
        if base:IsA("Model") and base:FindFirstChild("Owner") then
            local owner = base:FindFirstChild("Owner")
            if owner.Value == player then
                if base:FindFirstChild("BasePart") then
                    return base.BasePart.Position
                elseif base:FindFirstChildWhichIsA("Part") then
                    return base:FindFirstChildWhichIsA("Part").Position
                end
            end
        end
    end
    return nil
end

-- TP instantané
local function instantTP(pos)
    if hrp and hrp.Parent then
        hrp.Velocity = Vector3.new(0,0,0)
        hrp.RotVelocity = Vector3.new(0,0,0)
        hrp.CFrame = CFrame.new(pos + Vector3.new(0,5,0))
    end
end

-- GUI simple
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 260, 0, 100)
frame.Position = UDim2.new(0.05, 0, 0.1, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)

local toggle = Instance.new("TextButton", frame)
toggle.Size = UDim2.new(0, 240, 0, 40)
toggle.Position = UDim2.new(0.05, 0, 0.1, 0)
toggle.Text = "Auto-Return : OFF"
toggle.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
toggle.TextScaled = true

toggle.MouseButton1Click:Connect(function()
    autoReturnEnabled = not autoReturnEnabled
    if autoReturnEnabled then
        toggle.Text = "Auto-Return : ON"
        toggle.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
    else
        toggle.Text = "Auto-Return : OFF"
        toggle.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
    end
end)

print("✅ GUI Auto-Return chargé.")

-- Détection du vol de Brainrot
workspace.ChildRemoved:Connect(function(obj)
    if autoReturnEnabled and obj:IsA("Part") and obj.Name == "Brainrot" then
        local basePos = getMyBase()
        if basePos then
            instantTP(basePos)
            print("⚡ TP instantané à la base après vol du Brainrot.")
        end
    end
end)

-- === ESP Brainrot (meilleur Brainrot) ===
local function createESP(brainrot)
    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = brainrot
    billboard.Size = UDim2.new(0,200,0,50)
    billboard.StudsOffset = Vector3.new(0,3,0)
    billboard.AlwaysOnTop = true

    local textLabel = Instance.new("TextLabel", billboard)
    textLabel.Size = UDim2.new(1,0,1,0)
    textLabel.BackgroundTransparency = 1
    textLabel.TextColor3 = Color3.fromRGB(255,0,0)
    textLabel.TextScaled = true
    textLabel.TextStrokeTransparency = 0
    textLabel.Font = Enum.Font.Antique
    textLabel.Text = brainrot.Name .. " (Best)"
    return billboard
end

local function updateESP()
    for _,v in pairs(workspace:GetChildren()) do
        if v:FindFirstChild("BillboardGui") then
            v:FindFirstChild("BillboardGui"):Destroy()
        end
    end

    local best = nil
    local bestSize = 0
    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("Part") and v.Name == "Brainrot" then
            local s = v.Size.X * v.Size.Y * v.Size.Z
            if s > bestSize then
                bestSize = s
                best = v
            end
        end
    end

    if best then
        createESP(best).Parent = best
    end
end

game:GetService("RunService").RenderStepped:Connect(function()
    if autoReturnEnabled then
        updateESP()
    end
end)
