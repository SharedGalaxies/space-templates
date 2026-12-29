-- A hunt for supplies. They are in one of the crates of the scene, and whoever finds them ends the round.
-- Nothing that anybody finds goes home with them: it is all told, and nothing is given.

local scene = require("sg.shared.capability.scene.v1")
local rules = require("./rules.json")

local FOUND_SOUND = "sound/music_mission_complete.snd"

local board = scene.find("notice_board")
local crates = {}
-- The crate that holds the supplies, or nil between two rounds.
local hiding_place = nil
-- The timer that begins the next round, or nil if there is no pause.
local pause = nil
-- How many times each visitor found them, for as long as they stay.
local finds = {}

-- ---------------------------------------------------------------- The hunt

local function hide_supplies()
	if pause then
		pause:cancel()
		pause = nil
	end
	if #crates == 0 then
		return
	end
	hiding_place = crates[math.random(#crates)]
	scene.tell(nil, "Supplies are hidden in one of the crates. Search them!")
end

local function search(event)
	local visitor, crate = event.visitor, event.object
	if crate ~= hiding_place then
		scene.tell(visitor, "Nothing but straw.")
		return
	end
	hiding_place = nil
	finds[visitor.id] = (finds[visitor.id] or 0) + 1
	local supplies = rules.supplies[math.random(#rules.supplies)]
	scene.tell(nil, `{visitor.name} of {visitor.galaxy} found {supplies}!`)
	scene.play_sound(FOUND_SOUND, { from = crate })
	pause = space.after(rules.pause_seconds, hide_supplies)
end

for _, object in scene.objects() do
	if object.data and object.data.hides then
		table.insert(crates, object)
		object:on("object.used", search)
	end
end

-- ---------------------------------------------------------------- The notice board

local function standings()
	local lines = {}
	for _, visitor in space.visitors() do
		table.insert(lines, `{visitor.name}: {finds[visitor.id] or 0}`)
	end
	return table.concat(lines, "\n")
end

board:on("object.used", function(event)
	local visitor = event.visitor
	visitor:open_window({
		kind = "list",
		title = "Notice board",
		prompt = "Welcome to the camp.",
		items = { "How does the hunt work?", "Who found the most?" },
		on_answer = function(answer)
			if not answer.confirmed then
				return
			elseif answer.index == 1 then
				scene.tell(visitor, "Supplies are in one of the crates. Walk up to a crate and search it.")
			else
				visitor:open_window({ title = "Finds", prompt = standings() })
			end
		end,
	})
end)

-- ---------------------------------------------------------------- Coming and going

-- Scripts start before anybody is there, so a round begins once there is somebody to see it. It takes
-- the place of whatever was left of the last one.
space.on("visitor.entered", function(event)
	scene.tell(event.visitor, `Welcome to the camp, {event.visitor.name}. The notice board knows more.`)
	if #space.visitors() == 1 then
		hide_supplies()
	end
end)

space.on("visitor.left", function(event)
	finds[event.visitor.id] = nil
end)
