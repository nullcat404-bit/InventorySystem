--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Knit = require(ReplicatedStorage.Packages.Knit)

local DebugSpawnerService = Knit.CreateService {
    Name = "DebugSpawnerService",
    Client = {},
}

function DebugSpawnerService:KnitStart()
    local DropService = Knit.GetService("DropService")
    
    Players.PlayerAdded:Connect(function(player)
        player.CharacterAdded:Connect(function(character)
            task.wait(3) 
            
            print("[Debug] Spawning test items for " .. player.Name)
            
            task.wait(0.1); DropService:SpawnItem(player, "ClassicSword", 1)
            task.wait(0.1); DropService:SpawnItem(player, "ClassicSword", 1) 
            task.wait(0.1); DropService:SpawnItem(player, "WoodenSword", 1)
            task.wait(0.1); DropService:SpawnItem(player, "Hammer", 1)
            
            -- Bucle para palos
            for i = 1, 15 do
                task.wait(0.05)
                DropService:SpawnItem(player, "Stick", 1)
            end

            -- FIX: Bucle para esparcir 5 Manzanas individuales por el mapa
            for i = 1, 5 do
                task.wait(0.08)
                DropService:SpawnItem(player, "Apple", 1)
            end
        end)
    end)
end

return DebugSpawnerService