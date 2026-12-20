-- SPDX-License-Identifier: MIT
-- Project attribution: Scoobert
local M = {}
local function safe(fn)
    local ok, value = pcall(fn)
    if ok then return value end
    return nil
end
local function valid(obj)
    return obj ~= nil and safe(function() return obj:IsValid() end) == true
end
local function name(obj)
    if valid(obj) then return safe(function() return obj:GetFullName() end) end
end
local function class(obj)
    if valid(obj) then return name(safe(function() return obj:GetClass() end)) end
end
function M.snapshot()
    local helpers = require('UEHelpers')
    local pc = safe(function() return helpers:GetPlayerController() end)
    if not valid(pc) then return {} end
    local world = safe(function() return pc:GetWorld() end)
    if not valid(world) then return {} end
    local gs = safe(function() return world.GameState end)
    local gm = safe(function() return world.AuthorityGameMode end)
    local system = safe(function() return StaticFindObject('/Script/Engine.Default__KismetSystemLibrary') end)
    local gameplay = safe(function() return StaticFindObject('/Script/Engine.Default__GameplayStatics') end)
    local standalone = safe(function() return system:IsStandalone(pc) end)
    local server = safe(function() return system:IsServer(pc) end)
    local dedicated = safe(function() return system:IsDedicatedServer(pc) end)
    if not valid(gs) then gs = safe(function() return gameplay:GetGameState(pc) end) end
    if not valid(gm) then gm = safe(function() return gameplay:GetGameMode(pc) end) end
    return {world=name(world), level=name(safe(function() return world.PersistentLevel end)),
        map=safe(function() return gameplay:GetCurrentLevelName(pc, true):ToString() end),
        gameMode=name(gm), gameModeClass=class(gm), gameState=name(gs), gameStateClass=class(gs),
        controller=name(pc), controllerClass=class(pc), standalone=standalone, server=server,
        dedicated=dedicated, pawnClass=class(safe(function() return pc.Pawn end)),
        localController=safe(function() return pc:IsLocalPlayerController() end)}
end
-- Exact full class paths. Map names are diagnostic only; no map whitelist.
-- Only observed OFFLINE and COOP class pairs can authorize a host/standalone.
local approved = {
    ["BlueprintGeneratedClass /Game/Product/GameMode/RoomCustomize/GM_MyRoom.GM_MyRoom_C"] = {state = "BlueprintGeneratedClass /Game/Product/GameState/GS_Roam.GS_Roam_C", mode = "OFFLINE"},
    ["BlueprintGeneratedClass /Game/Product/GameMode/Roam/GM_Roam.GM_Roam_C"] = {state = "BlueprintGeneratedClass /Game/Product/GameState/GS_Roam.GS_Roam_C", mode = "OFFLINE"},
    ["BlueprintGeneratedClass /Game/Product/GameMode/Roam/GM_Roam_Abyss.GM_Roam_Abyss_C"] = {state = "BlueprintGeneratedClass /Game/Product/GameState/GS_RoamAbyss.GS_RoamAbyss_C", mode = "OFFLINE"},
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_AbyssBattle.GM_AbyssBattle_C"] = {state = "BlueprintGeneratedClass /Game/Product/GameState/GS_BattleAbyss.GS_BattleAbyss_C", mode = "OFFLINE"},
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_SingleBattle.GM_SingleBattle_C"] = {state = "BlueprintGeneratedClass /Game/Product/GameState/GS_BattleSingle.GS_BattleSingle_C", mode = "OFFLINE"},
    ["BlueprintGeneratedClass /Game/Product/GameMode/Lobby/GM_CoopVisualLobbyGameMode.GM_CoopVisualLobbyGameMode_C"] = {state = "BlueprintGeneratedClass /Game/Product/GameState/GS_CoopVisualLobby.GS_CoopVisualLobby_C", mode = "COOP"},
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_CoopBattle.GM_CoopBattle_C"] = {state = "BlueprintGeneratedClass /Game/Product/GameState/GS_BattleCoop.GS_BattleCoop_C", mode = "COOP"},
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_CoopExtraBattle.GM_CoopExtraBattle_C"] = {state = "BlueprintGeneratedClass /Game/Product/GameState/GS_BattleCoopExtra.GS_BattleCoopExtra_C", mode = "COOP"},
}

-- Replicated GameStates identified in the host logs.
-- Guest normal COOP state was also directly captured (spectator, no pawn).
-- A playable guest or a guest lobby/extra mission has not been live-tested.
local coopStates = {
    ["BlueprintGeneratedClass /Game/Product/GameState/GS_CoopVisualLobby.GS_CoopVisualLobby_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameState/GS_BattleCoop.GS_BattleCoop_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameState/GS_BattleCoopExtra.GS_BattleCoopExtra_C"] = true,
}

-- Deny-only PvP evidence: exact runtime-observed GameStates and GameModes,
-- plus candidate GameModes identified in the vanilla scene table.
local pvpStates = {
    ["BlueprintGeneratedClass /Game/Product/GameState/GS_BattleVersus.GS_BattleVersus_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameState/GS_HeroPlayerMatchLobby.GS_HeroPlayerMatchLobby_C"] = true,
}
local pvpModes = {
    -- Runtime-observed
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_VersusSpecifiedBattle.GM_VersusSpecifiedBattle_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Lobby/GM_HeroPlayerMatchGameMode.GM_HeroPlayerMatchGameMode_C"] = true,
    -- Asset-referenced candidates; deny only
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_VersusOwnBattle.GM_VersusOwnBattle_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_TDMOwnBattle.GM_TDMOwnBattle_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_TDMSpecifiedBattle.GM_TDMSpecifiedBattle_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_BROwnBattle.GM_BROwnBattle_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_BRSpecifiedBattle.GM_BRSpecifiedBattle_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Battle/GM_FreeForAllBattle.GM_FreeForAllBattle_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Lobby/GM_HeroRankDeathMatchGameMode.GM_HeroRankDeathMatchGameMode_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Lobby/GM_HeroRankMatchGameMode.GM_HeroRankMatchGameMode_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Lobby/GM_PlayerMatchGameMode.GM_PlayerMatchGameMode_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Lobby/GM_RankDeathMatchGameMode.GM_RankDeathMatchGameMode_C"] = true,
    ["BlueprintGeneratedClass /Game/Product/GameMode/Lobby/GM_RankMatchGameMode.GM_RankMatchGameMode_C"] = true,
}
local function present(value)
    return type(value) == 'string' and value ~= '' and value ~= 'nil'
end

-- Returns mode, gameplayReady, explanation.
-- A session may be positively identified even if gameplay is not ready.
function M.classify(s)
    if type(s) ~= 'table' then return 'UNKNOWN', false, 'missing snapshot' end
    if pvpStates[s.gameStateClass] or pvpModes[s.gameModeClass] then
        return 'PVP', false, 'PvP is restricted'
    end
    if not present(s.world) or not present(s.gameStateClass)
        or s.localController ~= true or s.dedicated ~= false
        or type(s.standalone) ~= 'boolean' or type(s.server) ~= 'boolean' then
        return 'UNKNOWN', false, 'missing or invalid session information'
    end
    local mode
    if s.server == true then
        local rule = approved[s.gameModeClass]
        if rule and rule.state == s.gameStateClass then
            if rule.mode == 'OFFLINE' and s.standalone == true then mode = 'OFFLINE'
            elseif rule.mode == 'COOP' and s.standalone == false then mode = 'COOP' end
        end
    elseif s.standalone == false and s.gameModeClass == nil and coopStates[s.gameStateClass] then
        -- Guests have no authority GameMode. Require positive replicated COOP
        -- evidence, never merely the absence of a PvP identifier.
        mode = 'COOP'
    end
    if not mode then return 'UNKNOWN', false, 'unverified or contradictory session' end
    if not present(s.pawnClass) then
        return mode, false, 'no valid local pawn (spectating/loading/unpossessed)'
    end
    -- Only the playable pawn class present in the captured logs is approved.
    if s.pawnClass ~= 'DynamicClass /Game/Product/Character/Human/UCR000/BC_UCR000.BC_UCR000_C' then
        return mode, false, 'unverified local pawn class'
    end
    return mode, true, 'recognized session with local pawn'
end

-- Never retain a previous successful authorization.
function M.current()
    local ok, mode, ready, reason = pcall(function()
        return M.classify(M.snapshot())
    end)
    if not ok then return 'UNKNOWN', false, 'snapshot error' end
    return mode, ready == true, reason
end
return M
