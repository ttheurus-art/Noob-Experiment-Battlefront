--// Konversi penuh dari Rayfield ke Zyne
local Zyne = loadstring(game:HttpGet('https://raw.githubusercontent.com/ttheurus-art/Zynz-Library/refs/heads/main/Zyne.luau'))()

local Window = Zyne:CreateWindow({
    Name = "Noob Experiment: Battlefront V4.6",
    Theme = "Modern",
    LoadingTitle = "The Best Noob Experiment: Battlefront",
    LoadingSubtitle = "By: Theurus_The_Creator",
})

--// Stats Tab
local MainTab = Window:CreateTab({ Name = "Stats" })
local MoneyDisplay = MainTab:CreateParagraph({
    Title = "Currency",
    Content = "Keys: Loading...\nTime Essence: Loading...\nMoney: Loading..."
})

task.spawn(function()
    while true do
        local player = game:GetService("Players").LocalPlayer
        local moneyAmount = player.PlayerGui:WaitForChild("Intermission"):WaitForChild("IntermissionFrame"):WaitForChild("MoneyAmount")
        local leaderstats = player:WaitForChild("leaderstats")
        local timeEssences = leaderstats:WaitForChild("Time Essences")
        local keys = leaderstats:WaitForChild("Keys")
        MoneyDisplay:Set({
            Title = "Currency",
            Content = "Keys: " .. keys.Value .. "\nTime Essence: " .. timeEssences.Value .. "\nMoney: " .. moneyAmount.Text
        })
        task.wait(0.2)
    end
end)

--// Game Status
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Status = LocalPlayer.PlayerGui:WaitForChild("GameStatus"):WaitForChild("Status")

local GameStatusParagraph = MainTab:CreateParagraph({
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

--// Player That Use This Script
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
                table.insert(result, player.Name .. " (OWNER SCRIPT)")
            else
                table.insert(result, player.Name)
            end
        end
    end
    Paragraph:Set({
        Title = "Player That Use This Script (In this server):\n================",
        Content = #result > 0 and table.concat(result, "\n") or "No Player Use This Script (in this server)"
    })
end

task.spawn(function()
    while true do
        UpdateParagraph()
        task.wait(0.5)
    end
end)

--// Army (Team) That Exist In Battlefield
local PlayersFolder = workspace:FindFirstChild("Players")
local MorphParagraph = MainTab:CreateParagraph({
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

--// Information Tab
local InfoTab = Window:CreateTab({ Name = "Information" })
InfoTab:CreateSection("Information")
InfoTab:CreateParagraph({
    Title = "information",
    Content = "I make this script for fun, but the dev ban me, so I decided to upload it and keep updating, For Revenge!"
})
InfoTab:CreateParagraph({
    Title = "Tips",
    Content = "You Can Delete Npc Like Erlking, Sus_Moogus, And Others With Titan Builderman.\nJust Use Titan Builderman Then Teleport To Safe Place In Teleport (Script) Then Use Hook, And The Npc Disappear (deleted / died)\n\nIf You Lazy Or Whatever, You Can Just Click ''Call Titans / Call Special Titans'' In Shop (Script) That Feature Is Soo Useful When You Do Nightmare Mode\n\nYou Can Be Invisible And Invincible Forever By Using Any Titan/Unit That Has Teleport Skill\nFirst, Use Teleport, Then Use ''Buy Cannon Bloxxer/Speaker''\nHere The List\n\n•Titan Guest, Use Teleport Then Buy Speaker\n•Multiverse Titan Guest, Use Teleport Then Buy Bloxxer Cannon\n•Titan John Doe, Use Teleport Then Buy Speaker\n•Titan Bloxxer, Use Teleport(animation must be gone) Then Buy Speaker\n--* Thanks @wallance_editzz That Figure It Out And Telling Me *--"
})
InfoTab:CreateParagraph({
    Title = "Massage From Owner Script",
    Content = "Subscribe My Channel And Tell Or Ask Me Anytimg On The Community, The Channel Name Is @TheLastCloned The Display Name Is Theurus\n\n ⚠️WARNING⚠️ if the game updated, dont use this script! theres might be an anti cheat that ban you, so I will shut down this script for a while when the game update and check if there any anti Cheat"
})
InfoTab:CreateParagraph({
    Title = "List Player That Not Allowed To Use This Script:",
    Content = "- game_131214"
})
InfoTab:CreateParagraph({
    Title = "Update Log",
    Content = "+Auto Buy/Use Bloxxer Cannon (on fun menu)"
})

--// Shop Tab
local ShopTab = Window:CreateTab({ Name = "Shop" })
ShopTab:CreateSection("You can buy thing")
Window:Notify({
    Title = "Welcome!",
    Content = "Enjoy Player!",
    Duration = 4.5,
    Image = nil,
})

ShopTab:CreateButton({
    Name = "Call Titans (Shop 2000 money)",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
        Event:FireServer("Call Titans")
    end,
})

ShopTab:CreateButton({
    Name = "Call Special Titans (Shop 5000 money)",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
        Event:FireServer("Call Special Titans")
    end,
})

ShopTab:CreateSection("The Op item")

ShopTab:CreateButton({
    Name = "Buy Bloxxer Cannon (3000 money)",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
        Event:FireServer("Call Bloxxer Cannon")
    end,
})

ShopTab:CreateButton({
    Name = "Buy Speaker (750 money)(weak)",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
        Event:FireServer("Call Speakers")
    end,
})

ShopTab:CreateSection("Repair Up")

ShopTab:CreateButton({
    Name = "Repair For Titan Noob And Titan Noob 1.5 (only if you lose a life)",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
        Event:FireServer("Repair")
    end,
})

ShopTab:CreateButton({
    Name = "Special Repair For Titan Brickbattler (only on Tired State or already use second life)",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
        Event:FireServer("Special Repair")
    end,
})

ShopTab:CreateSection("Fucking Useless")

ShopTab:CreateButton({
    Name = "Buy Blaster (500 money)",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
        Event:FireServer("Blaster")
    end,
})

ShopTab:CreateButton({
    Name = "Buy Sword (100 money)",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
        Event:FireServer("Sword")
    end,
})

ShopTab:CreateButton({
    Name = "Buy Jetpack (100 money or less idk)",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
        Event:FireServer("Jetpack")
    end,
})

ShopTab:CreateButton({
    Name = "Buy Bruh (50 money)",
    Callback = function()
        local Event = game:GetService("ReplicatedStorage").ItemsEvent
        Event:FireServer("Bruh")
    end,
})

--// Teleport Tab
local TeleportTab = Window:CreateTab({ Name = "Teleport" })
TeleportTab:CreateSection("Teleport")

TeleportTab:CreateButton({
    Name = "Teleport to safe area(not 100% safe)",
    Callback = function()
        local player = game.Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        character:PivotTo(CFrame.new(1575, -444, 555))
    end,
})

TeleportTab:CreateButton({
    Name = "Teleport to lobby inside (No Titans)",
    Callback = function()
        local player = game.Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        character:PivotTo(CFrame.new(1689, -490, -138))
    end,
})

TeleportTab:CreateButton({
    Name = "Teleport to lobby outside",
    Callback = function()
        local player = game.Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        character:PivotTo(CFrame.new(1747, -399, -146))
    end,
})

TeleportTab:CreateButton({
    Name = "Teleport Back (WayPoint I Think)",
    Callback = function()
        local player = game.Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        character:PivotTo(CFrame.new(557, 178, -430))
    end,
})

--// Auto Thing Tab
local AutoTab = Window:CreateTab({ Name = "Auto Thing" })
AutoTab:CreateSection("Auto Thing")

local Running = false
AutoTab:CreateToggle({
    Name = "Auto Missle And Auto Reload (Guest Mech Only)",
    CurrentValue = false,
    Callback = function(Value)
        Running = Value
        if Value then
            task.spawn(function()
                while Running do
                    local Event = game:GetService("Players").LocalPlayer.Character.Abilities.Missiles.RemoteEvent
                    Event:FireServer()
                    task.wait(0.2)
                end
            end)
            task.spawn(function()
                while Running do
                    local Event = game:GetService("ReplicatedStorage").ItemsEvent
                    Event:FireServer("Refill Rockets")
                    task.wait(2.3)
                end
            end)
        end
    end,
})

local AttackRunning = false
AutoTab:CreateToggle({
    Name = "Auto M1 / Attack",
    CurrentValue = false,
    Flag = "AutoAttack",
    Callback = function(Value)
        AttackRunning = Value
        if not Value then return end
        task.spawn(function()
            local Players = game:GetService("Players")
            local player = Players.LocalPlayer
            while AttackRunning do
                local character = player.Character
                if character then
                    local abilities = character:FindFirstChild("Abilities")
                    if abilities then
                        local slash = abilities:FindFirstChild("Slash")
                        local punch = abilities:FindFirstChild("Punch")
                        local sword = abilities:FindFirstChild("Sword")
                        local combo = abilities:FindFirstChild("Combo")
                        local drill = abilities:FindFirstChild("Drill")
                        local hit = abilities:FindFirstChild("Hit")
                        local energysword = abilities:FindFirstChild("Energy Sword")
                        local knife = abilities:FindFirstChild("Knife")
                        local hammer = abilities:FindFirstChild("Hammer")
                        local slashEvent = slash and slash:FindFirstChild("RemoteEvent")
                        local punchEvent = punch and punch:FindFirstChild("RemoteEvent")
                        local swordEvent = sword and sword:FindFirstChild("RemoteEvent")
                        local comboEvent = combo and combo:FindFirstChild("RemoteEvent")
                        local drillEvent = drill and drill:FindFirstChild("RemoteEvent")
                        local hitEvent = hit and hit:FindFirstChild("RemoteEvent")
                        local energyswordEvent = energysword and energysword:FindFirstChild("RemoteEvent")
                        local knifeEvent = knife and knife:FindFirstChild("RemoteEvent")
                        local hammerEvent = hammer and hammer:FindFirstChild("RemoteEvent")
                        if slashEvent then slashEvent:FireServer() end
                        if hammerEvent then hammerEvent:FireServer() end
                        if punchEvent then punchEvent:FireServer() end
                        if swordEvent then swordEvent:FireServer() end
                        if knifeEvent then knifeEvent:FireServer() end
                        if drillEvent then drillEvent:FireServer() end
                        if energyswordEvent then energyswordEvent:FireServer() end
                        if hitEvent then hitEvent:FireServer() end
                        if comboEvent then comboEvent:FireServer() end
                    end
                end
                task.wait(0.1)
            end
        end)
    end,
})

local ProjectileRunning = false
AutoTab:CreateToggle({
    Name = "Auto Projectile / Shoot",
    CurrentValue = false,
    Flag = "AutoProjectile",
    Callback = function(Value)
        ProjectileRunning = Value
        if not Value then return end
        task.spawn(function()
            local Players = game:GetService("Players")
            local player = Players.LocalPlayer
            while ProjectileRunning do
                local character = player.Character
                if character then
                    local abilities = character:FindFirstChild("Abilities")
                    if abilities then
                        local blasters = abilities:FindFirstChild("Blasters")
                        local blaster = abilities:FindFirstChild("Blaster")
                        local rocket = abilities:FindFirstChild("Rocket")
                        local rockets = abilities:FindFirstChild("Rockets")
                        local rocketlaunchers = abilities:FindFirstChild("Rocket Launchers")
                        local rocketlauncher = abilities:FindFirstChild("Rocket Launcher")
                        local lasergun = abilities:FindFirstChild("Laser Gun")
                        local lasergunleft = abilities:FindFirstChild("Laser Gun Left")
                        local lasergunright = abilities:FindFirstChild("Laser Gun Right")
                        local corecannon = abilities:FindFirstChild("Core Cannon")
                        local blastersEvent = blasters and blasters:FindFirstChild("RemoteEvent")
                        local blasterEvent = blaster and blaster:FindFirstChild("RemoteEvent")
                        local rocketEvent = rocket and rocket:FindFirstChild("RemoteEvent")
                        local rocketsEvent = rockets and rockets:FindFirstChild("RemoteEvent")
                        local rocketlaunchersEvent = rocketlaunchers and rocketlaunchers:FindFirstChild("RemoteEvent")
                        local rocketlauncherEvent = rocketlauncher and rocketlauncher:FindFirstChild("RemoteEvent")
                        local lasergunEvent = lasergun and lasergun:FindFirstChild("RemoteEvent")
                        local lasergunrightEvent = lasergunright and lasergunright:FindFirstChild("RemoteEvent")
                        local lasergunleftEvent = lasergunleft and lasergunleft:FindFirstChild("RemoteEvent")
                        local corecannonEvent = corecannon and corecannon:FindFirstChild("RemoteEvent")
                        if blastersEvent then blastersEvent:FireServer() end
                        if lasergunleftEvent then lasergunleftEvent:FireServer() end
                        if lasergunrightEvent then lasergunrightEvent:FireServer() end
                        if corecannonEvent then corecannonEvent:FireServer() end
                        if lasergunEvent then lasergunEvent:FireServer() end
                        if blasterEvent then blasterEvent:FireServer() end
                        if rocketEvent then rocketEvent:FireServer() end
                        if rocketsEvent then rocketsEvent:FireServer() end
                        if rocketlauncherEvent then rocketlauncherEvent:FireServer() end
                        if rocketlaunchersEvent then rocketlaunchersEvent:FireServer() end
                    end
                end
                task.wait(0.1)
            end
        end)
    end,
})

local StompRunning = false
AutoTab:CreateToggle({
    Name = "Auto Stomp (kinda op with tbb)",
    CurrentValue = false,
    Flag = "AutoStomp",
    Callback = function(Value)
        StompRunning = Value
        if not Value then return end
        task.spawn(function()
            local Players = game:GetService("Players")
            local player = Players.LocalPlayer
            while StompRunning do
                local character = player.Character
                if character then
                    local abilities = character:FindFirstChild("Abilities")
                    local animate = character:FindFirstChild("Animate")
                    if abilities then
                        local stompAbility = abilities:FindFirstChild("Stomp")
                        local stompEvent = stompAbility and stompAbility:FindFirstChild("RemoteEvent")
                        if stompEvent then stompEvent:FireServer() end
                    end
                    if animate then
                        local stomp = animate:FindFirstChild("Stomp")
                        if stomp then
                            task.spawn(function() stomp:FireServer("L") end)
                            task.spawn(function() stomp:FireServer("R") end)
                        end
                    end
                end
                task.wait(0.1)
            end
        end)
    end,
})

local EssenceRunning = false
AutoTab:CreateToggle({
    Name = "Auto TP Time Essence",
    CurrentValue = false,
    Flag = "AutoTPTimeEssence",
    Callback = function(Value)
        EssenceRunning = Value
        if not Value then return end
        task.spawn(function()
            local Players = game:GetService("Players")
            local player = Players.LocalPlayer
            while EssenceRunning do
                local character = player.Character
                local essence = workspace:FindFirstChild("TimeEssence")
                if character and essence then
                    local targetCFrame
                    if essence:IsA("BasePart") then
                        targetCFrame = essence.CFrame
                    elseif essence:IsA("Model") then
                        targetCFrame = essence:GetPivot()
                    else
                        local part = essence:FindFirstChildWhichIsA("BasePart", true)
                        if part then targetCFrame = part.CFrame end
                    end
                    if targetCFrame then
                        character:PivotTo(targetCFrame)
                    end
                end
                task.wait(0.1)
            end
        end)
    end,
})

--// Fun Tab
local FunTab = Window:CreateTab({ Name = "Fun" })
FunTab:CreateSection("I dont know what I make")

--// AUTO BUY/USE BLOXXER CANNON
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Player = Players.LocalPlayer
local AbilityName = "Call Bloxxer Cannon"
local AutoBloxxerCannon = false
local AutoCannonTask = nil
local TaskGeneration = 0
local SpawnInterval = 1
local UseInterval = 0.05
local UseDuration = 1

FunTab:CreateDropdown({
    Name = "Spawn Speed",
    Options = {"Spawn 2.5s", "Spawn 2s", "Spawn 1.5s", "Spawn 1s", "Spawn 0.5s", "Spawn 0.25s", "Spawn 0s"},
    CurrentOption = {"Spawn 1s"},
    Flag = "BloxxerSpawnSpeed",
    Callback = function(Option)
        if type(Option) == "table" then Option = Option[1] end
        local Speeds = {
            ["Spawn 2.5s"] = 2.5,
            ["Spawn 2s"] = 2,
            ["Spawn 1.5s"] = 1.5,
            ["Spawn 1s"] = 1,
            ["Spawn 0.5s"] = 0.5,
            ["Spawn 0.25s"] = 0.25,
            ["Spawn 0s"] = 0,
        }
        if Speeds[Option] ~= nil then
            SpawnInterval = Speeds[Option]
        end
    end,
})

FunTab:CreateToggle({
    Name = "Auto Buy/Use Bloxxer Cannon (cost 3k money per spawn)",
    CurrentValue = false,
    Flag = "AutoBloxxerCannon",
    Callback = function(Value)
        AutoBloxxerCannon = Value
        TaskGeneration += 1
        local CurrentGeneration = TaskGeneration

        if AutoCannonTask then
            pcall(task.cancel, AutoCannonTask)
            AutoCannonTask = nil
        end

        if not Value then return end

        AutoCannonTask = task.spawn(function()
            while AutoBloxxerCannon and TaskGeneration == CurrentGeneration do
                --// CHECK MORPH / ABILITY SLOT
                local PlayerGui = Player:FindFirstChild("PlayerGui")
                local AbilitiesGui = PlayerGui and PlayerGui:FindFirstChild("Abilities")
                local AbilitySlot = AbilitiesGui and AbilitiesGui:FindFirstChild("AbilitySlot")
                local HasAnyAbility = false

                if AbilitySlot then
                    for _, Child in ipairs(AbilitySlot:GetChildren()) do
                        if Child.Name ~= "UIListLayout" then
                            HasAnyAbility = true
                            break
                        end
                    end
                end

                if not HasAnyAbility then
                    task.wait(0.5)
                    continue
                end

                --// BUY CANNON
                local ItemsEvent = ReplicatedStorage:FindFirstChild("ItemsEvent")
                if ItemsEvent then
                    ItemsEvent:FireServer(AbilityName)
                else
                    task.wait(1)
                    continue
                end

                --// WAIT FOR CANNON TO APPEAR
                local SpawnDeadline = os.clock() + SpawnInterval
                repeat
                    if not AutoBloxxerCannon or TaskGeneration ~= CurrentGeneration then break end
                    task.wait(0.03)
                until os.clock() >= SpawnDeadline

                if not AutoBloxxerCannon or TaskGeneration ~= CurrentGeneration then break end

                --// USE CANNON FOR 1 SECOND
                local UseUntil = os.clock() + UseDuration
                repeat
                    if not AutoBloxxerCannon or TaskGeneration ~= CurrentGeneration then break end

                    local Character = Player.Character
                    local Abilities = Character and Character:FindFirstChild("Abilities")
                    local Cannon = Abilities and Abilities:FindFirstChild(AbilityName)
                    local RemoteEvent = Cannon and Cannon:FindFirstChild("RemoteEvent")

                    if RemoteEvent and RemoteEvent:IsA("RemoteEvent") then
                        RemoteEvent:FireServer()
                    end

                    task.wait(UseInterval)
                until os.clock() >= UseUntil
            end

            if TaskGeneration == CurrentGeneration then
                AutoCannonTask = nil
            end
        end)
    end,
})
