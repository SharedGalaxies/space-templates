-- A quiz for any Space. Visitors use its terminal and pick an answer.
--
-- For other packages:
--   the event `answered`   whenever somebody answers, with `question`, `right` and `points`
--   the question `points`  what a right answer is worth, with `question` and `points` from the table

local scene = require("sg.shared.capability.scene.v1")
local display = require("sg.shared.capability.gameplay_display.v1")
local Deck = require("./lib/deck")
local questions = require("./data/questions.tab")
local options = require("./options.json")

local DISPLAY = "sg.shared.capability.gameplay_display.v1"
local TERMINAL = "object/tangible/furniture/all/shared_frn_all_data_terminal_free_s1.iff"

local package = script.package
local deck = Deck.of(questions)

-- What another package does not decide is worth what the table says.
space.define("points", function(question)
	return question.data.points
end)

-- ---------------------------------------------------------------- A question

local function answered(visitor, row, right)
	local points = 0
	if right then
		points = space.ask(`{package}/points`, { question = row.question, points = row.points }, row.points)
		visitor.state.points = (visitor.state.points or 0) + points
		scene.tell(visitor, `Right! That makes {visitor.state.points}.`)
		if visitor:supports(DISPLAY) then
			display.set_attribute(visitor, "quiz_points", visitor.state.points, nil, options.title)
		end
	else
		scene.tell(visitor, `No, it is "{row.right}".`)
	end
	space.emit("answered", { visitor = visitor, question = row.question, right = right, points = points })
end

local function ask(visitor)
	if visitor.state.asked then
		return
	end
	local row = deck:draw()
	local choices = Deck.of({ row.right, row.wrong_1, row.wrong_2 })
	local items = { choices:draw(), choices:draw(), choices:draw() }
	local window, clock
	window = visitor:open_window({
		kind = "list",
		title = options.title,
		prompt = row.question,
		items = items,
		on_answer = function(answer)
			clock:cancel()
			visitor.state.asked = nil
			if answer.confirmed then
				answered(visitor, row, answer.item == row.right)
			end
		end,
	})
	-- There is no window for whoever has just left.
	if not window then
		return
	end
	visitor.state.asked = true
	clock = space.after(options.answer_seconds, function()
		window:close()
		visitor.state.asked = nil
		scene.tell(visitor, "Time is up.")
	end)
end

-- ---------------------------------------------------------------- The terminal

-- A scene can have a terminal of its own, called `quiz_terminal`. Any other gets one near the place where
-- visitors arrive.
local function spawn_terminal(place)
	return scene.spawn({
		template = TERMINAL,
		asset_pack = "sg.shared.assets.classic_base.v1",
		name = options.title,
		use_label = "Play",
		position = place,
	})
end

local terminal = scene.find("quiz_terminal")
if not terminal then
	local spawn = scene.info().spawn
	local beside = table.clone(spawn)
	beside.x += 2
	-- The scene can end before that. Where visitors arrive, there is always a place.
	local has_room, spawned = pcall(spawn_terminal, beside)
	terminal = if has_room then spawned else spawn_terminal(spawn)
end

terminal:on("object.used", function(event)
	ask(event.visitor)
end)
