--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Knit = require(ReplicatedStorage.Packages.Knit)

local ItemClass = require(ServerScriptService.Classes.Item)

local DropService = {
    Name = "DropService",
    Client = {},
}

export type DropService = typeof(DropService)

function DropService.SpawnItem(self: DropService, player: Player, itemId: string, amount: number)
    local character = player.Character
    if not character then return end
    
    local rootPart = character:FindFirstChild("HumanoidRootPart") :: BasePart
    if not rootPart then return end
    
    -- Usa la clase base Item
    local item = ItemClass.new(itemId, amount)
    item:DropTo(rootPart.CFrame)
end

function DropService.KnitStart(self: DropService) end

Knit.CreateService(DropService)

return DropService