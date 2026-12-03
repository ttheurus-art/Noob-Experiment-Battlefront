
local Zyne = loadstring(game:HttpGet("https://raw.githubusercontent.com/ttheurus-art/Zynz-Library/refs/heads/main/Zyne.luau"))()

local Window = Zyne:CreateWindow({
    Name = "Zyne Library Test",
    MainTabTheme = "Clock"
})

local Tab1 = Window:CreateTab({
    Name = "Stats"
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- CURRENCY
local MoneyDisplay = Tab1:CreateParagraph({
    Title = "Currency💵",
    Content = "Keys: Loading...\nTime Essence: Loading...\nMoney: Loading..."
})

local function FindRecursive(parent, name)
    return parent and parent:FindFirstChild(name, true)
end

task.spawn(function()
    while task.wait(0.2) do
        local success, err = pcall(function()
            local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

            local MoneyAmount = FindRecursive(PlayerGui, "MoneyAmount")
            local Leaderstats = LocalPlayer:FindFirstChild("leaderstats")

            local Keys = FindRecursive(Leaderstats, "Keys")
            local TimeEssences = FindRecursive(Leaderstats, "Time Essences")

            MoneyDisplay:Set({
                Title = "Currency💵",
                Content =
                    "Keys: " .. tostring(Keys and Keys.Value or "Unknown")
                    .. "\nTime Essence: " .. tostring(TimeEssences and TimeEssences.Value or "Unknown")
                    .. "\nMoney: " .. tostring(MoneyAmount and MoneyAmount.Text or "Unknown")
            })
        end)

        if not success then
            warn("Currency Error:", err)
        end
    end
end)

-- GAME STATUS
local GameStatusParagraph = Tab1:CreateParagraph({
    Title = "Game Status",
    Content = "Checking..."
})

task.spawn(function()
    while task.wait(0.2) do
        pcall(function()
            local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
            local Status = FindRecursive(PlayerGui, "Status")

            local WaveCount = Status and Status:FindFirstChild("WaveCount", true)
            local Difficulty = Status and Status:FindFirstChild("Difficulty", true)

            GameStatusParagraph:Set({
                Title = "Game Status",
                Content =
                    (WaveCount and WaveCount.Text or "Wave: Unknown")
                    .. "\n"
                    .. (Difficulty and Difficulty.Text or "Mode: Unknown")
            })
        end)
    end
end)

-- SCRIPT USERS
local Paragraph = Tab1:CreateParagraph({
    Title = "Player That Use This Script (In this server):\n================",
    Content = "Checking..."
})

local function UpdateParagraph()
    local Result = {}

    for _, Player in ipairs(Players:GetPlayers()) do
        local CharsBought = Player:FindFirstChild("charsBought")
        local Xtreme = CharsBought and CharsBought:FindFirstChild("X-TREME")

        if Xtreme and Xtreme:IsA("BoolValue") and Xtreme.Value then
            if Player.Name == "player_yusup" or Player.Name == "Kinds_eye" then
                table.insert(Result, Player.Name .. " (🔥OWNER SCRIPT🔥)")
            else
                table.insert(Result, Player.Name)
            end
        end
    end

    Paragraph:Set({
        Title = "Player That Use This Script (In this server):\n================",
        Content = #Result > 0 and table.concat(Result, "\n")
            or "No Player Use This Script (in this server)"
    })
end

task.spawn(function()
    while task.wait(0.5) do
        pcall(UpdateParagraph)
    end
end)

-- BATTLEFIELD ARMY
local MorphParagraph = Tab1:CreateParagraph({
    Title = "Army (Team) That Exist In Battlefield:\n================",
    Content = "Checking..."
})

task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            local PlayersFolder = workspace:FindFirstChild("Players")
            local Result = {}
            local Seen = {}

            if PlayersFolder then
                for _, Object in ipairs(PlayersFolder:GetDescendants()) do
                    if Object:IsA("Model") and not Seen[Object] then
                        Seen[Object] = true
                        table.insert(Result, Object.Name)
                    end
                end

                for _, Object in ipairs(PlayersFolder:GetChildren()) do
                    if Object:IsA("Model") and not Seen[Object] then
                        Seen[Object] = true
                        table.insert(Result, Object.Name)
                    end
                end
            end

            MorphParagraph:Set({
                Title = "Army (Team) That Exist In Battlefield:\n================",
                Content = #Result > 0 and table.concat(Result, "\n")
                    or "No Army Detected..."
            })
        end)
    end
end)

-- OTHER TABS
local Tab2 = Window:CreateTab({
    Name = "Tab 2"
})

local Tab3 = Window:CreateTab({
    Name = "Tab 3"
})

-- PARTS
local p = Instance.new("Part")
p.Size = Vector3.new(500, 15, 500)
p.Position = Vector3.new(1575, -469, 555)
p.Anchored = true
p.CanCollide = true
p.Transparency = 0.3
p.Parent = workspace

local p2 = Instance.new("Part")
p2.Size = Vector3.new(45, 5, 45)
p2.Position = Vector3.new(1690, -498, -139)
p2.Anchored = true
p2.CanCollide = true
p2.Transparency = 1
p2.Parent = workspace

-- NOTIFICATION
Zyne:Notify({
    Name = "Zyne Library Test",
    Paragraph = "Notification test successful.",
    Duration = 3
})
