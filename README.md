# SAOFB Game Mode Safety Framework v0.3
Project creator, requirements, testing and maintainer: Scoobert. AI-generated implementation; MIT license. Public release v0.3. This is a reusable permission-checking framework, not a general-purpose multiplayer enforcement system.

## The two policies (source files)
- OfflineOnly.lua: permits only a positively identified standalone offline session with a recognized local playable pawn. Every multiplayer session is denied.
- OfflineAndCoop.lua: permits positively identified offline or CO-OP sessions with a recognized local playable pawn. PvP and unknown sessions are denied.
- Detector.lua: common read-only dependency. No individual map whitelist. Exact full class paths and consistent network-state flags are required. The two policy files do not independently modify or disable other mods.

Both policies deny missing data, unexpected classes, inconsistent network flags, missing/unrecognized pawn, and detector errors. PvP identifiers are deny-only. All unrecognized game modes remain blocked by default.

## Installation: harmless diagnostic only
1. Close Fatal Bullet.
2. Remove the old ModeProbe folder from your existing UE4SS Mods directory, if present. Copy SAOFB_Mod_SafetyCheck into that Mods directory.
3. If your UE4SS uses mods.txt, enable SAOFB_Mod_SafetyCheck : 1 and remove the old ModeProbe entry, if present.
4. Start Fatal Bullet and press F8. It runs both policies and increments only in-memory Lua counters when permitted (no game objects, player stats, save data, or network behavior are modified).
5. Review UE4SS.txt (or UE4SS.log, depending on your installation) for [ModeSafety v0.3]. EXECUTED means the corresponding counter increased; BLOCKED means it did not. Do not use the diagnostic alongside unverified multiplayer gameplay modifications.

## Integration
Copy SAOFB_Mod_SafetyCheck/Scripts/Detector.lua and the selected policy file from the same Scripts directory into your UE4SS Lua mod's Scripts directory. Keep module names unique within that mod and preserve the included LICENSE. The policy exposes allowed() => boolean, mode, reason. Evaluate on the game thread directly before invoking any supported operation. Missing or erroneous detection must deny. Do not treat the reported mode alone as permission: readiness and the selected policy also matter. F8 is for diagnostic testing only, not a manual authorization switch.

For AI integration: preserve exact runtime evidence checks, do not invent class names, never treat an unknown or not-ready session as allowed, never cache a successful check, and do not modify anti-cheat, networking or permissions. Use only within the game's rules and intended modes.

## Scope and limitations
- The guest's normal CO-OP GameState was captured while spectating a host's ongoing mission, with standalone=false, server=false, no authoritative GameMode, and no pawn. This is classified as COOP, but not ready, so both policies block. Three additional real guest lobby captures contained the same CO-OP lobby GameState used by the host, with a valid local playable pawn and no authoritative GameMode. All three passed the v0.3 replay: policy 1 blocked and policy 2 allowed. Playable guests in normal/extra missions are supported using recognized CO-OP GameStates; active guest mission outcomes were not directly captured.
- This release uses exact GameMode/GameState pairs for offline/host cases, not maps. The five verified offline classes and three verified CO-OP host classes are included. Unobserved offline classes (tutorial, defence, Abyss defence, etc.) are not automatically approved.
- The Hero PvP match and lobby were observed in the supplied logs. Other PvP classes referenced by the vanilla scene asset are denied, even if the runtime class has not been observed. Unknown modes deny regardless of name.
- A point-in-time check is NOT a continuous transition guard: old objects may remain valid during matchmaking/travel, and F8 may execute after loading. This package has no verified pre-travel invalidation hooks or persistent-effect rollback. For mods that cannot guarantee restoration before restricted sessions, do not use them online. Static PAK edits and persistent changes cannot be disabled by a Lua permission check alone. No actual gameplay mod is supplied.
- v0.3 source was syntax-checked and replay-tested against 27 real captured snapshots and 174 synthetic cases (201 total). The live logs were captured with v0.1/v0.2, not v0.3. Respect game/platform rules. Each integrating mod must separately handle persistent effects and transitions; a permission result is not a blanket guarantee about other mods.

## Tests
See TEST_RESULTS.md for the verification record. Automated replay scripts are retained in the original complete development archive and are not required to install or integrate this distribution.

## License and attribution
MIT (see LICENSE). Retain applicable copyright/license notices with copies or substantial portions; public-facing credit is requested, not an extra MIT condition. Suggested credit: "SAOFB Game Mode Safety Framework — Scoobert". Implementation generated with AI assistance. No original game assets, UE4SS binaries, or third-party source are bundled.

For the optional AI-assisted workflow and copyable policy prompts, see AI_INSTRUCTIONS.md.
