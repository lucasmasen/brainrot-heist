--!strict
-- Every tunable number in the game. Change these to rebalance; no other file hardcodes them.

local Config = {
	STARTING_CASH = 50,

	-- Bases
	PLOT_COUNT = 8, -- also set Max Players to 8 in Game Settings
	PADS_PER_PLOT = 10,
	LOCK_DURATION = 30, -- seconds the laser door stays on
	LOCK_COOLDOWN = 30, -- seconds after the laser turns off before you can lock again

	-- Conveyor
	SPAWN_INTERVAL = 2.5, -- seconds between new brainrots on the belt
	BELT_TRAVEL_TIME = 30, -- seconds a brainrot takes to ride the whole belt

	-- Stealing
	STEAL_HOLD_SECONDS = 1.5,
	CARRY_WALKSPEED = 10, -- normal walk speed is 16
	CARRY_TIMEOUT = 60, -- a steal fails if you don't get home in time
	CATCH_DISTANCE = 6, -- the owner gets it back by touching the thief

	SELL_REFUND = 0.5, -- selling gives back half the price
	MAX_PROMPT_DISTANCE = 14, -- server-side reach check for every prompt
	AUTOSAVE_INTERVAL = 90,
	DATASTORE_NAME = "BrainrotHeist_v1",
}

return Config
