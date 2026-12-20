-- SPDX-License-Identifier: MIT
-- Project attribution: Scoobert
-- Read-only permission check. Does not change the game.
local M = {}
function M.allowed()
    -- Evaluate on the game thread immediately before each supported operation.
    -- Never cache a successful result. Errors always deny.
    local ok, mode, ready, reason = pcall(function()
        return require('Detector').current()
    end)
    if not ok then return false, 'UNKNOWN', 'detector error' end
    if ready ~= true then return false, mode or 'UNKNOWN', reason end
    return (mode == 'OFFLINE' or mode == 'COOP'), mode, reason
end
return M
