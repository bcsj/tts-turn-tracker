
-- Wraps TTS log() with the object's GUID prefix for easier filtering.
-- Controlled by the global DEBUGGING flag set in main.lua.
-- Use: dblog("your message") anywhere in the script.
function dblog(msg)
    local GUID = self.getGUID()
    if DEBUGGING ~= nil and DEBUGGING then
        log(GUID .. " | " .. tostring(msg))
    end
end
