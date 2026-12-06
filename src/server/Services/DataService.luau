--!strict
--[=[
    @class DataService
    @server
    @description Manages ProfileStore initialization and data replication.
]=]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Knit = require(ReplicatedStorage.Packages.Knit)
local PlayerDataTemplate = require(ReplicatedStorage.Config.Data.PlayerDataTemplate)
local ProfileStore = require(game:GetService("ServerScriptService").ServerPackages.ProfileStore)

local GameProfileStore = ProfileStore.New("PlayerData_V1", PlayerDataTemplate)
type PlayerProfile = typeof(assert(GameProfileStore:StartSessionAsync("", {})))

local DataService = Knit.CreateService({
	Name = "DataService",
	Client = {},
	Profiles = {} :: { [Player]: PlayerProfile },
})

export type DataService = typeof(DataService)

function DataService.GetProfile(self: DataService, player: Player)
	return self.Profiles[player]
end

function DataService.PlayerAdded(self: DataService, player: Player)
	-- 1. Se usa StartSessionAsync en lugar de LoadProfileAsync
	local profile = GameProfileStore:StartSessionAsync("Player_" .. player.UserId)

	if profile ~= nil then
		profile:AddUserId(player.UserId)
		-- Nota: profile:Reconcile() ya no es necesario, se hace automáticamente.

		-- 2. Se usa el evento OnSessionEnd en lugar de ListenToRelease()
		profile.OnSessionEnd:Connect(function()
			self.Profiles[player] = nil
			player:Kick("Session safely terminated. Profile released.")
		end)

		if player:IsDescendantOf(Players) then
			self.Profiles[player] = profile
		else
			-- 3. Se usa EndSession() en lugar de Release()
			profile:EndSession()
		end
	else
		player:Kick("Failed to contact DataStoreService. Please rejoin.")
	end
end

function DataService.KnitStart(self: DataService)
	for _, player in ipairs(Players:GetPlayers()) do
		task.spawn(function()
			self:PlayerAdded(player)
		end)
	end

	Players.PlayerAdded:Connect(function(player)
		self:PlayerAdded(player)
	end)

	Players.PlayerRemoving:Connect(function(player)
		local profile = self.Profiles[player]
		if profile then
			-- 3. Se usa EndSession() en lugar de Release()
			profile:EndSession()
		end
	end)
end

return DataService
