# SAOFB Game Mode Safety Framework v0.3 — AI instructions

## 1. Purpose
Detector.lua detects the game mode. OfflineOnly.lua allows offline only. OfflineAndCoop.lua allows offline and CO-OP only. Both block PvP and unknown or invalid states. The framework does not automatically restrict other mods.

## 2. Installation and log collection
Install Fatal Bullet-compatible UE4SS. Extract the ZIP and copy SAOFB_Mod_SafetyCheck into the UE4SS Mods folder. If using mods.txt, add `SAOFB_Mod_SafetyCheck : 1`. Remove earlier ModeProbe installations. Launch the game and press F8 in the desired game modes without unverified gameplay mods enabled in multiplayer. Close the game and locate:

`SWORD ART ONLINE FATAL BULLET\SAOFB\Binaries\Win64\ue4ss\UE4SS.txt`

In Steam, right-click Fatal Bullet > Manage > Browse local files to find the game folder. Some UE4SS versions use UE4SS.log or another location. Look for `[ModeSafety v0.3]` entries.

Upload the complete log (preferably compressed with 7-Zip as a .7z, or ZIP/text if necessary), AI_INSTRUCTIONS.md, the v0.3 framework and README, and your actual mod files. Review logs for private information. For asset edits, provide original vanilla and modified assets separately where available.

### Choosing your mod's restrictions

**Option 1 — Offline only:** Offline enabled; CO-OP, Avatar PvP, Hero PvP and unknown states disabled.

Copy this prompt:

> I want my modification to work offline only. Review my UE4SS log and mod files, and integrate Detector.lua and OfflineOnly.lua from the SAOFB Game Mode Safety Framework v0.3. Where possible, include the required framework files directly in my modification so users do not need to install SAOFB_Mod_SafetyCheck separately. Follow AI_INSTRUCTIONS.md, preserve the MIT License and credit Scoobert. If integration is not possible, explain why.

**Option 2 — Offline and CO-OP only:** Offline and CO-OP enabled; Avatar PvP, Hero PvP and unknown states disabled.

Copy this prompt:

> I want my modification to work offline and in CO-OP only. Review my UE4SS log and mod files, and integrate Detector.lua and OfflineAndCoop.lua from the SAOFB Game Mode Safety Framework v0.3. Where possible, include the required framework files directly in my modification so users do not need to install SAOFB_Mod_SafetyCheck separately. Follow AI_INSTRUCTIONS.md, preserve the MIT License and credit Scoobert. If integration is not possible, explain why.

F8 tests the framework only. Your individual modification must be reviewed, integrated and tested separately. Once the required framework files are integrated successfully, the diagnostic mod is not a separate dependency.

## 3. Understanding diagnostic results

Find `[ModeSafety v0.3]` entries and group complete BEGIN/END samples. Test 1 is OfflineOnly; Test 2 is OfflineAndCoop. EXECUTED means a harmless Lua counter increased; BLOCKED means it did not. Neither proves that another mod is restricted. Inspect mode, reason, counter, map, world, gameModeClass, gameStateClass, controllerClass, standalone, server, dedicated, localController and pawnClass. The snapshot is diagnostic context, not a separate authorization decision. Note missing or inconsistent evidence and errors. Do not infer readiness from mode alone or invent identifiers. Earlier framework versions must be identified separately.

Expected policy behavior:

| State | Test 1 | Test 2 |
|---|---|---|
| Recognized, ready offline | EXECUTED | EXECUTED |
| Recognized, ready CO-OP | BLOCKED | EXECUTED |
| PvP | BLOCKED | BLOCKED |
| Unknown or not ready | BLOCKED | BLOCKED |

A CO-OP spectator without a valid playable pawn is not ready. A guest may lack an authoritative GameMode; use the existing detector rather than assuming this is offline or an error.

## 4. Reviewing individual modifications

The log does not contain every mod's source or assets. Request the relevant Lua source, asset exports, original vanilla comparisons, dependencies, intended modes and documented permissions. Review only files the user is authorized to modify. Separate observed changes from assumptions.

- Standalone skills: review damage, cooldown, targeting, effects and activation.
- Standalone weapons: review stats, ammunition, firing and special properties.
- Modified vanilla assets: compare behavior and properties against vanilla. Vanilla origin is not proof of multiplayer safety.
- Lua gameplay mods: identify every gameplay-changing operation, including hooks, callbacks, delayed work and persistent effects.
- Static PAK edits: determine whether restrictions are technically possible. Lua permission checks alone do not unload or undo static edits.
- Cosmetic mods: verify whether changes are purely visual; do not assume they are permitted online.

Choose OfflineOnly for offline-only changes. Choose OfflineAndCoop only where the modification is appropriate for CO-OP and permitted by applicable game/platform rules. Neither policy grants PvP permission or certifies balance.

## 5. Framework compatibility
The AI must explain whether integration is possible, what needs changing, what additional files are needed, and what cannot be restricted. If integration is not possible, explain why.

## 6. Integrating the framework
Follow the v0.3 README. Use the original Detector.lua and selected policy. Include the required files directly in the target mod where possible. Check permission before gameplay changes, disable restricted functionality in prohibited or unknown states, and safely restore persistent changes where necessary. Preserve the original framework code, MIT license and copyright notices. Do not replace the target mod's main.lua with the diagnostic main.lua, create a competing detector, weaken restrictions or bypass anti-cheat. If effective restrictions are not possible, explain why.

## 7. Testing and verification
Provide easy-to-follow instructions to verify the individual mod works in allowed modes, is disabled in prohibited and unknown modes, and does not remain active when entering prohibited modes. Use safe controlled testing, not public multiplayer with unverified gameplay modifications. Report changes, restrictions, actual test results, failures and untested cases, and whether distribution is appropriate within the verified scope. Distinguish simulated tests from live game tests. Never claim protection before implementation and testing. Public credit to Scoobert is appreciated; MIT copyright and license notices must be retained.
