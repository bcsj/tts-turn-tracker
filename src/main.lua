require("tts-turn-tracker/src/debug")

require("tts-turn-tracker/src/menu")
require("tts-turn-tracker/src/save")
require("tts-turn-tracker/src/flip_callback")

require("tts-turn-tracker/src/config")

function init()
    SYNCED = false
    STATE = true -- face-up

    ALL_TRACKERS = {}
    CLONES = {}
    
    BROADCAST_MSG = __BROADCAST_MSG
    self.setRotationSmooth(__ROTATION)
    self.setColorTint(__COLOR)
    self.setName(__NAME)
    
    buildContextMenu(SYNCED)
end

function onLoad(saved_state)
    init()

    -- Load saved state if it exists, otherwise set defaults.
    local state = JSON.decode(saved_state)
    if state != nil then
        loadState(state)
    else
        self.setColorTint(__COLOR)
    end

    buildContextMenu(SYNCED)
end

function onSave()
    local state = saveState()
    return JSON.encode(state)
end

function sync()
    if SYNCED then return end
    dblog("func:sync()")
    SYNCED = true

    -- Pass 1: collect every object that shares our name into ALL_TRACKERS.
    -- Calling sync() on each ensures they all end up with the same list.
    for obj in getObjects() do
        if obj.getName() == self.getName() then
            obj.call("sync")
            table.insert(ALL_TRACKERS, obj)
        end
    end

    -- Pass 2: filter ALL_TRACKERS down to CLONES — trackers sharing our color tint.
    -- CLONES are kept in sync with this object (same player, possibly multiple tokens).
    for obj in ALL_TRACKERS do
        if self.getColorTint() == obj.getColorTint() then
            table.insert(CLONES, obj)
        end
    end

    self.setRotationSmooth(__ROTATION)
    buildContextMenu(SYNCED)
end

function reset()
    if not SYNCED then return end 
    dblog("func:reset()")

    SYNCED = false -- guard to prevent infinite loop
    for _, obj in ipairs(ALL_TRACKERS) do
        obj.call("reset")
    end

    init()
end

