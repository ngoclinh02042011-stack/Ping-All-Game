--// ThanhDuy HUD | Rainbow Ping - Player - CPU
--// Auto ON | Draggable | Small Text | Horizontal

if game.CoreGui:FindFirstChild("ThanhDuyHUD") then
    game.CoreGui.ThanhDuyHUD:Destroy()
end

local Players = game:GetService("Players")
local Stats = game:GetService("Stats")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- Notification
pcall(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "ThanhDuy Script",
        Text = "Following TikTok ThanhDuy đẳng cấp",
        Duration = 5
    })
end)

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "ThanhDuyHUD"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 320, 0, 24)
frame.Position = UDim2.new(0.5, -160, 0.05, 0)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BackgroundTransparency = 0.2
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true

local text = Instance.new("TextLabel", frame)
text.Size = UDim2.new(1, -10, 1, 0)
text.Position = UDim2.new(0, 5, 0, 0)
text.BackgroundTransparency = 1
text.TextXAlignment = Enum.TextXAlignment.Left
text.TextYAlignment = Enum.TextYAlignment.Center
text.Font = Enum.Font.Gotham
text.TextSize = 13
text.RichText = true

-- Rainbow
local hue = 0

RunService.RenderStepped:Connect(function(dt)
    hue = (hue + dt * 0.25) % 1
    text.TextColor3 = Color3.fromHSV(hue, 1, 1)

    -- Ping
    local ping = 0
    pcall(function()
        ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
    end)

    -- Players
    local playerCount = #Players:GetPlayers()

    -- CPU (ước lượng client)
    local cpu = math.clamp(math.floor(collectgarbage("count") / 1024 * 8), 1, 100)

    text.Text = string.format(
        "PING: %d ms   |   PLAYER: %d   |   CPU: %d%%",
        ping,
        playerCount,
        cpu
    )
end)