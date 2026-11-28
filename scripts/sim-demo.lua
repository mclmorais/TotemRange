-- Puts a shaman's totems on the main bar, so Totem Range has buttons to draw on.
-- Slots 1-4: Searing, Healing Stream, Strength of Earth and Mana Spring Totem (classic spell IDs).
-- The simulator does not know all of them: in the first render only slot 2 showed an icon.
local SEARING, HEALING_STREAM, STRENGTH_OF_EARTH, MANA_SPRING = 3599, 5394, 8075, 5675

for slot, spellId in ipairs({ SEARING, HEALING_STREAM, STRENGTH_OF_EARTH, MANA_SPRING }) do
    A_Admin.SetActionSlot(slot, spellId)
    A_Admin.FireEvent("ACTIONBAR_SLOT_CHANGED", slot)
end
