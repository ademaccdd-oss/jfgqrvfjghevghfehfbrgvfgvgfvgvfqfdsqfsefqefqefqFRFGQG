
-- WOD R6 | Delta Loader
-- Client-side prototype

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local IDS = {
    Walk = "101148556384874",
    Run = "132508804703496",
    Jump = "999121006062655",
    Blast = "90196632435148"
}

-- Remove previous interface
local old = player.PlayerGui:FindFirstChild("WOD_Interface")
if old then
    old:Destroy()
end

-- Main interface
local gui = Instance.new("ScreenGui")
gui.Name = "WOD_Interface"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Crosshair
local crosshair = Instance.new("TextLabel")
crosshair.Name = "Crosshair"
crosshair.Size = UDim2.fromOffset(40, 40)
crosshair.Position = UDim2.fromScale(0.5, 0.5)
crosshair.AnchorPoint = Vector2.new(0.5, 0.5)
crosshair.BackgroundTransparency = 1
crosshair.Text = "+"
crosshair.TextSize = 30
crosshair.TextColor3 = Color3.new(1, 1, 1)
crosshair.Parent = gui

-- Blast button
local button = Instance.new("TextButton")
button.Name = "WODBlast"
button.Size = UDim2.fromOffset(120, 65)
button.Position = UDim2.new(1, -145, 1, -190)
button.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
button.TextColor3 = Color3.fromRGB(255, 120, 20)
button.Text = "WOD BLAST"
button.TextScaled = true
button.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = button

-- Animation helper
local function playAnimation(id)
    local character = player.Character
    if not character then return nil end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return nil end

    local animator = humanoid:FindFirstChildOfClass("Animator")
    if not animator then return nil end

    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://" .. id

    local ok, track = pcall(function()
        return animator:LoadAnimation(anim)
    end)

    if not ok then
        warn(track)
        return nil
    end

    track:Play()
    return track
end

-- Blast ability
local busy = false

button.Activated:Connect(function()
    if busy then return end
    busy = true

    button.Text = "CHARGING..."

    local track = playAnimation(IDS.Blast)

    if track then
        task.wait(2)

        -- Aim at screen centre
        local camera = workspace.CurrentCamera
        local ray = camera:ViewportPointToRay(
            camera.ViewportSize.X / 2,
            camera.ViewportSize.Y / 2
        )

        print("WOD BLAST AIM:", ray.Direction)

        track.Stopped:Wait()
    end

    task.wait(1)
    button.Text = "WOD BLAST"
    busy = false
end)

print("WOD R6 Loader initialized!")
