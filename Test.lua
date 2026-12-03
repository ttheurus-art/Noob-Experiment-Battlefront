
local Zyne = loadstring(game:HttpGet("https://raw.githubusercontent.com/ttheurus-art/Zynz-Library/refs/heads/main/Zyne.luau"))()

local Window = Zyne:CreateWindow({
    Name = "Zyne Library Tet",
    MainTabTheme = "Clock"
})

local MainTab = Window:CreateTab("Stats", nil)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- CURRENCY
local MoneyDisplay = MainTab:CreateParagraph({
    Title = "Currency💵",
    Content = "Keys: Loading...\nTime Essence: Loading...\nMoney: Loading..."
})

task.spawn(function()
    while true do
        pcall(function()
            local player = Players.LocalPlayer

            local moneyAmount = player.PlayerGui
                :WaitForChild("Intermission")
                :WaitForChild("IntermissionFrame")
                :WaitForChild("MoneyAmount")

            local leaderstats = player:WaitForChild("leaderstats")
            local timeEssences = leaderstats:WaitForChild("Time Essences")
            local keys = leaderstats:WaitForChild("Keys")

            MoneyDisplay:Set({
                Title = "Currency💵",
                Content = "Keys: " .. tostring(keys.Value)
                    .. "\nTime Essence: " .. tostring(timeEssences.Value)
                    .. "\nMoney: " .. moneyAmount.Text
            })
        end)

        task.wait(0.2)
    end
end)

-- GAME STATUS
local Status = LocalPlayer.PlayerGui
    :WaitForChild("GameStatus")
    :WaitForChild("Status")

local GameStatusParagraph = MainTab:CreateParagraph({
    Title = "Game Status",
    Content = "Checking..."
})

task.spawn(function()
    while true do
        pcall(function()
            local WaveCount = Status:FindFirstChild("WaveCount")
            local Difficulty = Status:FindFirstChild("Difficulty")

            local WaveText = WaveCount and WaveCount.Text or "Wave: Unknown"
            local DifficultyText = Difficulty and Difficulty.Text or "Mode: Unknown"

            GameStatusParagraph:Set({
                Title = "Game Status",
                Content = WaveText .. "\n" .. DifficultyText
            })
        end)

        task.wait(0.2)
    end
end)

-- SCRIPT USERS
local Paragraph = MainTab:CreateParagraph({
    Title = "Player That Use This Script (In this server):\n================",
    Content = "Checking..."
})

local function UpdateParagraph()
    local result = {}

    for _, player in ipairs(Players:GetPlayers()) do
        local charsBought = player:FindFirstChild("charsBought")
        local xtreme = charsBought and charsBought:FindFirstChild("X-TREME")

        if xtreme and xtreme:IsA("BoolValue") and xtreme.Value == true then
            if player.Name == "player_yusup" or player.Name == "Kinds_eye" then
                table.insert(result, player.Name .. " (🔥OWNER SCRIPT🔥)")
            else
                table.insert(result, player.Name)
            end
        end
    end

    Paragraph:Set({
        Title = "Player That Use This Script (In this server):\n================",
        Content = #result > 0
            and table.concat(result, "\n")
            or "No Player Use This Script (in this server)"
    })
end

task.spawn(function()
    while true do
        pcall(UpdateParagraph)
        task.wait(0.5)
    end
end)

-- BATTLEFIELD ARMY
local MorphParagraph = MainTab:CreateParagraph({
    Title = "Army (Team) That Exist In Battlefield:\n================",
    Content = "Checking..."
})

task.spawn(function()
    while true do
        pcall(function()
            local PlayersFolder = workspace:FindFirstChild("Players")

            if not PlayersFolder then
                MorphParagraph:Set({
                    Title = "Army (Team) That Exist In Battlefield:\n================",
                    Content = "No Army Detected..."
                })
            else
                local Morphs = PlayersFolder:GetChildren()

                if #Morphs == 0 then
                    MorphParagraph:Set({
                        Title = "Army (Team) That Exist In Battlefield:\n================",
                        Content = "No Army Detected..."
                    })
                else
                    local Result = {}

                    for _, Morph in ipairs(Morphs) do
                        table.insert(Result, Morph.Name)
                    end

                    MorphParagraph:Set({
                        Title = "Army (Team) That Exist In Battlefield:\n================",
                        Content = table.concat(Result, "\n")
                    })
                end
            end
        end)

        task.wait(0.5)
    end
end)

-- TAB 2
local Tab2 = Window:CreateTab("Tab 2", nil)

-- TAB 3
local Tab3 = Window:CreateTab("Tab 3", nil)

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
