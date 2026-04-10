-- The menu is context-sensitive:
--   before sync  →  "Initialize & Sync" (runs initialize())
--   after sync   →  "Reset"             (runs reset())
-- "Assign player color" is always available so players can self-assign at any time.
function buildContextMenu(initialized)
    dblog("func:buildContextMenu()")
    self.clearContextMenu()

    if not initialized then
        self.addContextMenuItem("Initialize & Sync", initialize)
    else
        self.addContextMenuItem("Reset", reset)
    end
    self.addContextMenuItem("Assign player color", setColor)
end

-- TTS color strings ("Red", "Blue", etc.) double as both the color tint
-- and the player seat identifier used in onObjectRotate's `color` param.
function setColor(color)
    COLOR = color
    self.setColorTint(COLOR)
end

