-- GameConfig.lua
-- All game configuration settings in one place

local GameConfig = {}

-- ===== ROUND SETTINGS =====
GameConfig.ROUND_DURATION = 360  -- 6 minutes (in seconds)
GameConfig.MIN_PLAYERS = 4
GameConfig.MAX_PLAYERS = 6

-- ===== ROLE SETTINGS =====
GameConfig.LIAR_COUNT = 1  -- Number of liars per round

-- ===== COIN REWARDS =====
GameConfig.COIN_REWARDS = {
	InnocentWin = 50,
	LiarWin = 75,
	Loss = 10,
}

-- ===== TRAP SETTINGS =====
GameConfig.TRAPS = {
	BearTrap = {
		name = "Bear Trap",
		duration = 3,  -- seconds
		cooldown = 15,
		charges = 2,
	},
	SmokeBomb = {
		name = "Smoke Bomb",
		duration = 4,
		cooldown = 20,
		charges = 2,
	},
	SlowTrap = {
		name = "Slow Trap",
		duration = 5,
		cooldown = 18,
		charges = 3,
	},
	FakeItem = {
		name = "Fake Item/Decoy",
		duration = 8,
		cooldown = 25,
		charges = 2,
	},
	EnvironmentalTrap = {
		name = "Environmental Trap",
		duration = 6,
		cooldown = 20,
		charges = 1,
	},
}

-- ===== MEETING SETTINGS =====
GameConfig.MEETINGS_PER_ROUND = 2
GameConfig.MEETING_DISCUSSION_TIME = 30  -- seconds
GameConfig.MEETING_VOTING_TIME = 15  -- seconds
GameConfig.MIN_PROGRESS_FOR_MEETING = 1  -- Need at least 1 objective item

-- ===== FINAL PERIOD SETTINGS =====
GameConfig.FINAL_PERIOD_DURATION = 40  -- seconds after liar is eliminated

return GameConfig