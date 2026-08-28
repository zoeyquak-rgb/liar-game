-- GameManager.lua
-- Main game orchestrator

local GameManager = {}
local GameConfig = require(game.ServerScriptService:WaitForChild("Config"):WaitForChild("GameConfig"))

GameManager.gameState = "Lobby"  -- Lobby, Loading, InProgress, Completed
GameManager.roundStartTime = 0
GameManager.players = {}  -- List of players in current round
GameManager.roles = {}  -- player -> role mapping
GameManager.currentMap = nil

function GameManager:Initialize()
	print("[GameManager] Initializing game...")
	print("[GameManager] Round duration: " .. GameConfig.ROUND_DURATION .. " seconds")
	print("[GameManager] Min players: " .. GameConfig.MIN_PLAYERS)
	print("[GameManager] Max players: " .. GameConfig.MAX_PLAYERS)
end

function GameManager:StartRound(playerList)
	print("[GameManager] Starting new round with " .. #playerList .. " players")
	
	if #playerList < GameConfig.MIN_PLAYERS then
		print("[GameManager] Not enough players! Need at least " .. GameConfig.MIN_PLAYERS)
		return false
	end
	
	self.gameState = "InProgress"
	self.players = playerList
	self.roundStartTime = tick()
	
	-- Assign roles
	self:AssignRoles()
	
	-- Send role information to each player
	for _, player in ipairs(self.players) do
		local role = self.roles[player.UserId]
		print("[GameManager] " .. player.Name .. " is assigned role: " .. role)
	end
	
	return true
end

function GameManager:AssignRoles()
	-- Randomly select one player as the Liar
	local liarIndex = math.random(1, #self.players)
	local liarPlayer = self.players[liarIndex]
	
	for _, player in ipairs(self.players) do
		if player == liarPlayer then
			self.roles[player.UserId] = "Liar"
		else
			self.roles[player.UserId] = "Innocent"
		end
	end
end

function GameManager:GetRemainingTime()
	local elapsed = tick() - self.roundStartTime
	local remaining = GameConfig.ROUND_DURATION - elapsed
	return math.max(0, remaining)
end

function GameManager:GetPlayerRole(player)
	return self.roles[player.UserId] or "Unknown"
end

return GameManager