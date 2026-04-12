-- Called when any object is rotated with the 'f' key.
-- flip == 180  →  player is DONE this round  (STATE = false)
-- any other angle  →  player is still PLAYING  (STATE = true)
function onObjectRotate(obj, spin, flip, color, old_spin, old_flip)
    if not SYNCED then return end
    if self != obj then return end
    dblog("Callback:onObjectRotate()")

    if flip == 180 then
        STATE = false -- done
        updateClones(flip)

        -- sumState is false only when every tracker is done.
        local sumState = checkAllTrackers()
        if sumState != true then
            -- broadcast round over
            broadcastToAll(BROADCAST_MSG, color)

            -- reset trackers after small delay to let the flip animation finish
            Wait.time(function()
                resetAllTrackers()
            end, RESET_DELAY, 1)
        end
    else
        STATE = true -- playing
        updateClones(flip)
    end
end

-- Sync all same-color clones to match this token's current state and rotation.
-- Y=180 keeps the token's facing consistent; only Z changes with the flip.
function updateClones(flip)
    dblog("func: updateClones()")
    for obj in CLONES do
        obj.setVar("STATE", STATE)
        obj.setRotationSmooth({
            x = 0,
            y = 180,
            z = flip
        })
    end
end

-- OR-reduce all tracker states.
-- Returns false only when every tracker is done (all STATE == false).
-- Returns true as soon as any tracker is still playing (STATE == true).
function checkAllTrackers()
    dblog("func:checkAllTrackers()")

    local sumState = STATE
    for i, obj in ipairs(ALL_TRACKERS) do
        local state = obj.getVar("STATE");
        sumState = sumState or state
        if sumState == true then break end
    end

    dblog("return : " .. tostring(sumState))
    return sumState
end

-- Rotate all trackers back to face-up without calling reset(), so INITIALIZED
-- stays true and players don't need to re-sync before the next round.
function resetAllTrackers()
    dblog("func:resetAllTrackers()")
    
    for i, obj in ipairs(ALL_TRACKERS) do
        obj.setRotationSmooth(__ROTATION)
        obj.setVar("STATE", true)
    end
end
