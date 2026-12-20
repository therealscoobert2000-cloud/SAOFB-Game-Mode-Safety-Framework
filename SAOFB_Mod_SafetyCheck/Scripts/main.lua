-- SPDX-License-Identifier: MIT
-- Project attribution: Scoobert
local detector = require('Detector')
local offline = require('OfflineOnly')
local coop = require('OfflineAndCoop')
local sample, aCount, bCount = 0, 0, 0
local function log(message)
    print('[ModeSafety v0.3] '..message..'\n')
end
RegisterKeyBind(Key.F8, function()
    ExecuteInGameThread(function()
        sample = sample + 1
        local a, am, ar = offline.allowed()
        local b, bm, br = coop.allowed()
        -- Harmless Lua-only counters: no UE objects or gameplay are modified.
        if a then aCount = aCount + 1 end
        if b then bCount = bCount + 1 end
        log('BEGIN '..sample)
        log('Test 1 '..(a and 'EXECUTED' or 'BLOCKED')..' mode='..tostring(am)..' counter='..aCount..' reason='..tostring(ar))
        log('Test 2 '..(b and 'EXECUTED' or 'BLOCKED')..' mode='..tostring(bm)..' counter='..bCount..' reason='..tostring(br))
        local ok,s = pcall(detector.snapshot)
        if ok then
            for _,k in ipairs({'map','world','gameModeClass','gameStateClass','controllerClass','standalone','server','dedicated','localController','pawnClass'}) do
                log(k..' = '..tostring(s[k]))
            end
        else log('diagnostic snapshot failed') end
        log('END '..sample)
    end)
end)
log('Loaded. Press F8 for both read-only permission tests.')
