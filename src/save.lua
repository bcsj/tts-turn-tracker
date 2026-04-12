
function saveState()
    local guids = {}
    for i, obj in ipairs(ALL_TRACKERS) do
        table.insert(guids, obj.getGUID())
    end
    local clones_guids = {}
    for i, obj in ipairs(CLONES) do
        table.insert(clones_guids, obj.getGUID())
    end

    local state = {
        color = self.getColorTint(),
        all_trackers_guids = guids,
        clones_guids = clones_guids,
        name = self.getName(),
        state = STATE,
        synced = SYNCED,
        position = self.getPosition(),
        rotation = self.getRotation(),
    }
    return state
end

function loadState(state)
    local all_trackers = {}
    for i, guid in ipairs(state.all_trackers_guids) do
        local obj = getObjectFromGUID(guid)
        if obj != nil then
            table.insert(all_trackers, obj)
        end
    end
    
    local clones = {}
    for i, guid in ipairs(state.clones_guids) do
        local obj = getObjectFromGUID(guid)
        if obj != nil then
            table.insert(clones, obj)
        end
    end

    ALL_TRACKERS = all_trackers
    CLONES = clones
    
    STATE = state.state
    SYNCED = state.synced
    
    self.setColorTint(state.color)
    self.setName(state.name)
    self.setPosition(state.position)
    self.setRotation(state.rotation)
end