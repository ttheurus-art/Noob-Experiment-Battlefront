--// Noob Experiment: Battlefront V4.6 - Zyne UI conversion
--// Safe UI sections converted to Zyne.
--// Combat, weapon/item purchasing, attack automation, fling, and related gameplay
--// automation are intentionally not included in this converted file.

local Zyne = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/ttheurus-art/Zynz-Library/refs/heads/main/Zyne.luau"
))()

local Window = Zyne:CreateWindow({
    Name = "Noob Experiment: Battlefront V4.6🔥",
    MainTabTheme = "Modern"
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

--// Detect All Currency

local StatsTab = Window:CreateTab({Name = "Stats"})

local MoneyDisplay = StatsTab:CreateParagraph({
    Title = "Currency💵",
    Content = "Keys: Loading...\nTime Essence: Loading...\nMoney: Loading..."
})

task.spawn(function()
    while true do
        local player = Players.LocalPlayer
        local playerGui = player:FindFirstChild("PlayerGui")
        local intermission = playerGui and playerGui:FindFirstChild("Intermission")
        local intermissionFrame = intermission and intermission:FindFirstChild("IntermissionFrame")
        local moneyAmount = intermissionFrame and intermissionFrame:FindFirstChild("MoneyAmount")

        local leaderstats = player:FindFirstChild("leaderstats")
        local timeEssences = leaderstats and leaderstats:FindFirstChild("Time Essences")
        local keys = leaderstats and leaderstats:FindFirstChild("Keys")

        MoneyDisplay:Set({
            Title = "Currency💵",
            Content = "Keys: " .. (keys and tostring(keys.Value) or "Loading...")
                .. "\nTime Essence: " .. (timeEssences and tostring(timeEssences.Value) or "Loading...")
                .. "\nMoney: " .. (moneyAmount and moneyAmount.Text or "Loading...")
        })

        task.wait(0.2)
    end
end)

--// Detect Wave, And Mode

local Status = LocalPlayer.PlayerGui
    :WaitForChild("GameStatus")
    :WaitForChild("Status")

local GameStatusParagraph = StatsTab:CreateParagraph({
    Title = "Game Status",
    Content = "Checking..."
})

task.spawn(function()
    while task.wait(0.2) do
        local WaveCount = Status:FindFirstChild("WaveCount")
        local Difficulty = Status:FindFirstChild("Difficulty")

        local WaveText = WaveCount and WaveCount.Text or "Wave: Unknown"
        local DifficultyText = Difficulty and Difficulty.Text or "Mode: Unknown"

        GameStatusParagraph:Set({
            Title = "Game Status",
            Content = WaveText .. "\n" .. DifficultyText
        })
    end
end)

--// Detect Player That Use This Script

local Paragraph = StatsTab:CreateParagraph({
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
        UpdateParagraph()
        task.wait(0.5)
    end
end)

--// Detect Morph That Exist In Battlefield

local PlayersFolder = workspace:FindFirstChild("Players")

local MorphParagraph = StatsTab:CreateParagraph({
    Title = "Army (Team) That Exist In Battlefield:\n",
    Content = "Checking..."
})

task.spawn(function()
    while true do
        PlayersFolder = workspace:FindFirstChild("Players")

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
                    Title = "Army (Team) That Exist In Battlefield\n================",
                    Content = table.concat(Result, "\n")
                })
            end
        end

        task.wait(0.5)
    end
end)

--// Information

local InformationTab = Window:CreateTab({Name = "Information"})

InformationTab:CreateSection({Name = "Information"})

InformationTab:CreateParagraph({
    Title = "information",
    Content = "I make this script for fun, but the dev ban me, so I decided to upload it and keep updating, For Revenge!"
})

InformationTab:CreateParagraph({
    Title = "Tips",
    Content = "The original gameplay tips section has been left out of this conversion."
})

InformationTab:CreateParagraph({
    Title = "Massage From Owner Script",
    Content = "Subscribe My Channel And Tell Or Ask Me Anytimg On The Community, The Channel Name Is @TheLastCloned The Display Name Is Theurus\n\n ⚠️WARNING⚠️ if the game updated, dont use this script! theres might be an anti cheat that ban you, so I will shut down this script for a while when the game update and check if there any anti Cheat"
})

InformationTab:CreateParagraph({
    Title = "List Player That Not Allowed To Use This Script:",
    Content = "- game_131214"
})

InformationTab:CreateParagraph({
    Title = "Update Log",
    Content = "Safe UI conversion to Zyne."
})

--// Teleport

local TeleportTab = Window:CreateTab({Name = "Teleport"})
TeleportTab:CreateSection({Name = "Teleport🧿"})

TeleportTab:CreateButton({
    Name = "Teleport to safe area(not 100% safe)",
    Callback = function()
        local player = Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        character:PivotTo(CFrame.new(1575, -444, 555))
    end
})

TeleportTab:CreateButton({
    Name = "Teleport to lobby inside (No Titans)",
    Callback = function()
        local player = Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        character:PivotTo(CFrame.new(1689, -490, -138))
    end
})

TeleportTab:CreateButton({
    Name = "Teleport to lobby outside",
    Callback = function()
        local player = Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        character:PivotTo(CFrame.new(1747, -399, -146))
    end
})

TeleportTab:CreateButton({
    Name = "Teleport Back (WayPoint I Think)",
    Callback = function()
        local player = Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        character:PivotTo(CFrame.new(557, 178, -430))
    end
})

--// ESP Thing

local ESPTab = Window:CreateTab({Name = "Esp Thing"})
ESPTab:CreateSection({Name = "Visual Detection"})

local EnemyESPEnabled = false
local EnemyESPColor = Color3.fromRGB(200, 0, 0)
local EnemyHighlights = {}
local EnemyAddedConnection

local function addEnemyESP(enemy)
    if not enemy:IsA("Model") or EnemyHighlights[enemy] then
        return
    end

    local highlight = Instance.new("Highlight")
    highlight.Name = "EnemyESP"
    highlight.FillColor = EnemyESPColor
    highlight.OutlineColor = EnemyESPColor
    highlight.FillTransparency = 0.7
    highlight.OutlineTransparency = 0.5
    highlight.Adornee = enemy
    highlight.Parent = enemy

    EnemyHighlights[enemy] = highlight
end

local function removeEnemyESP()
    for enemy, highlight in pairs(EnemyHighlights) do
        if highlight then
            highlight:Destroy()
        end
        EnemyHighlights[enemy] = nil
    end
end

local function updateEnemyESPColor()
    for _, highlight in pairs(EnemyHighlights) do
        if highlight then
            highlight.FillColor = EnemyESPColor
            highlight.OutlineColor = EnemyESPColor
        end
    end
end

ESPTab:CreateToggle({
    Name = "Esp Enemy",
    Value = false,
    Callback = function(Value)
        EnemyESPEnabled = Value

        local Enemies = workspace:FindFirstChild("Enemies")
        if not Enemies then
            return
        end

        if Value then
            for _, enemy in ipairs(Enemies:GetChildren()) do
                addEnemyESP(enemy)
            end

            if EnemyAddedConnection then
                EnemyAddedConnection:Disconnect()
            end

            EnemyAddedConnection = Enemies.ChildAdded:Connect(function(enemy)
                if EnemyESPEnabled then
                    task.wait()
                    addEnemyESP(enemy)
                end
            end)
        else
            if EnemyAddedConnection then
                EnemyAddedConnection:Disconnect()
                EnemyAddedConnection = nil
            end
            removeEnemyESP()
        end
    end
})

ESPTab:CreateColorPicker({
    Name = "Enemy ESP Color",
    Color = Color3.fromRGB(200, 0, 0),
    Callback = function(Value)
        EnemyESPColor = Value
        updateEnemyESPColor()
    end
})

local AlliesESPEnabled = false
local AlliesESPColor = Color3.fromRGB(0, 200, 55)
local AlliesHighlights = {}
local AlliesAddedConnection

local function addAlliesESP(summon)
    if not summon:IsA("Model") or AlliesHighlights[summon] then
        return
    end

    local highlight = Instance.new("Highlight")
    highlight.Name = "AlliesESP"
    highlight.FillColor = AlliesESPColor
    highlight.OutlineColor = AlliesESPColor
    highlight.FillTransparency = 0.7
    highlight.OutlineTransparency = 0.5
    highlight.Adornee = summon
    highlight.Parent = summon

    AlliesHighlights[summon] = highlight
end

local function removeAlliesESP()
    for summon, highlight in pairs(AlliesHighlights) do
        if highlight then
            highlight:Destroy()
        end
        AlliesHighlights[summon] = nil
    end
end

local function updateAlliesESPColor()
    for _, highlight in pairs(AlliesHighlights) do
        if highlight then
            highlight.FillColor = AlliesESPColor
            highlight.OutlineColor = AlliesESPColor
        end
    end
end

ESPTab:CreateToggle({
    Name = "Esp Allies",
    Value = false,
    Callback = function(Value)
        AlliesESPEnabled = Value

        local Summons = workspace:FindFirstChild("Summons")
        if not Summons then
            return
        end

        if Value then
            for _, summon in ipairs(Summons:GetChildren()) do
                addAlliesESP(summon)
            end

            if AlliesAddedConnection then
                AlliesAddedConnection:Disconnect()
            end

            AlliesAddedConnection = Summons.ChildAdded:Connect(function(summon)
                if AlliesESPEnabled then
                    task.wait()
                    addAlliesESP(summon)
                end
            end)
        else
            if AlliesAddedConnection then
                AlliesAddedConnection:Disconnect()
                AlliesAddedConnection = nil
            end
            removeAlliesESP()
        end
    end
})

ESPTab:CreateColorPicker({
    Name = "Allies ESP Color",
    Color = Color3.fromRGB(0, 200, 55),
    Callback = function(Value)
        AlliesESPColor = Value
        updateAlliesESPColor()
    end
})

--// Disabled original sections (not included as executable code):
--// Shop / item purchasing
--// Automatic attacks, projectiles, missiles, stomping, reload, and farming
--// Automatic item purchasing / item use
--// Fling / slinging mechanic
--// Special item unlocks
--// Automatic morph event and player kick logic
