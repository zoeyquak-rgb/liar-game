-- Timer.lua
-- Handles the round countdown timer

local Timer = {}
local GameManager = require(game.ServerScriptService:WaitForChild("GameManager"))
local GameConfig = require(game.ServerScriptService:WaitForChild("Config"):WaitForChild("GameConfig"))

Timer.timerRunning = false

function Timer:StartTimer()
	self.timerRunning = true
	print("[Timer] Round timer started - " .. GameConfig.ROUND_DURATION .. " seconds")
	
	while self.timerRunning do
		local remainingTime = GameManager:GetRemainingTime()
		
		if remainingTime <= 0 then
			print("[Timer] Time's up!")
			self.timerRunning = false
			-- Trigger end round
			break
		end
		
		wait(0.1)  -- Update timer 10 times per second
	end
end

function Timer:StopTimer()
	self.timerRunning = false
	print("[Timer] Round timer stopped")
end

return Timer