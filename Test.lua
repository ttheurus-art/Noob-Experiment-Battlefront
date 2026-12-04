
local Zyne = loadstring(game:HttpGet("https://raw.githubusercontent.com/ttheurus-art/Zynz-Library/refs/heads/main/Zyne.luau"))()

local Window = Zyne:CreateWindow({
    Name = "Zyne Library | Noob Experiment: Battlefront",
    MainTabTheme = "Clock",
    WindowType = "Left"
})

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
    Name = "Noob Experiment: Battlefront",
    Paragraph = "Notification test successful.",
    Duration = 3
})


local MainTab = Window:CreateTab({
    Name = "Stats",
    Icon = "Stats"
})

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

local MainTab = Window:CreateTab({
    Name = "Information",
    Icon = "Information"
})

MainTab:CreateParagraph({
    Title = "About",
    Content = "I make this script is for fun, but I got banned, then I just decided *why not upload it?* that why this script is exist"
})

MainTab:CreateParagraph({
    Title = "Paragraph Title",
    Content = "You Can Delete Npc Like Erlking, Sus_Moogus, And Others With Titan Builderman.\nJust Use Titan Builderman Then Teleport To Safe Place In Teleport (Script) Then Use Hook, And The Npc Disappear (deleted / died)\n\nIf You Lazy Or Whatever, You Can Just Click ''Call Titans / Call Special Titans'' In Shop (Script) That Feature Is Soo Useful When You Do Nightmare Mode\n\nYou Can Be Invisible And Invincible Forever By Using Any Titan/Unit That Has Teleport Skill\nFirst, Use Teleport, Then Use ''Buy Cannon Bloxxer/Speaker''\nHere The List\n\n•Titan Guest, Use Teleport Then Buy Speaker\n•Multiverse Titan Guest, Use Teleport Then Buy Bloxxer Cannon\n•Titan John Doe, Use Teleport Then Buy Speaker\n•Titan Bloxxer, Use Teleport(animation must be gone) Then Buy Speaker"
})

MainTab:CreateParagraph({
    Title = "Update Log",
    Content = "+ Auto Time Essence (on auto things)"
})

local MainTab = Window:CreateTab({
    Name = "Shop",
    Icon = "Shop"
})

local Section = MainTab:CreateSection("You Can Buy Thing")

MainTab:CreateButton({
    Name = "Buy Titan",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
Event:FireServer(
    "Call Titans"
)
    end
})

MainTab:CreateButton({
    Name = "Buy Special Titan",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
Event:FireServer(
    "Call Special Titans"
)
    end
})

local Section = MainTab:CreateSection("The Op Item")

MainTab:CreateButton({
    Name = "Test Button",
    Callback = function()
        print("Zyne Button Clicked!")
    end
})

MainTab:CreateButton({
    Name = "Test Button",
    Callback = function()
        print("Zyne Button Clicked!")
    end
})

MainTab:CreateButton({
    Name = "Test Button",
    Callback = function()
        print("Zyne Button Clicked!")
    end
})
