-- Hands out the entries of a list in a random order, and none twice before all had their turn.

local Deck = {}
Deck.__index = Deck

function Deck.of(entries)
	return setmetatable({ entries = entries, left = {} }, Deck)
end

function Deck:draw()
	if #self.left == 0 then
		self.left = table.clone(self.entries)
	end
	return table.remove(self.left, math.random(#self.left))
end

return Deck
