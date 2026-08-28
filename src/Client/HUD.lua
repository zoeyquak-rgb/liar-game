-- HUD.lua
-- Client-side HUD (Heads Up Display)
-- Shows timer, role, objective, and notifications

local HUD = {}
local GameConfig = require(game.ServerScriptService:WaitForChild("Config"):WaitForChild("GameConfig"))

function HUD:CreateTimerDisplay()
	print("[HUD] Creating timer display...")
	-- This would create a TextLabel at the top of the screen showing the timer
	-- For now, just a placeholder
end

function HUD:CreateObjectiveDisplay()
	print("[HUD] Creating objective display...")
	-- This would show the current objective on the side of the screen
	-- For now, just a placeholder
end

function HUD:CreateRoleScreen(role, objective)
	print("[HUD] Showing role screen: " .. role)
	-- Display role to player
	-- " You are " .. role
	-- For Liar: show liar-specific objective
end

function HUD:ShowNotification(message)
	print("[HUD] Notification: " .. message)
	-- Display notification to player
end

return HUD