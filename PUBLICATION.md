# Publication materials — SAOFB Game Mode Safety Framework v0.3

## Title
SAOFB Game Mode Safety Framework

## Short description
Reusable UE4SS Lua permission checks for offline-only and offline + CO-OP mods, with unknown-state protection and F8 diagnostics.

## Full description (Nexus Mods / GameBanana / CurseForge / ModDB)

The SAOFB Game Mode Safety Framework is an open-source community resource for Sword Art Online: Fatal Bullet mod authors who want to restrict supported Lua mod operations to their intended game modes.

Two permission policies are included:
- **Offline Only:** Allows recognized standalone offline sessions; blocks multiplayer sessions.
- **Offline + CO-OP:** Allows recognized offline and CO-OP sessions; blocks PvP.

Both policies deny unrecognized or inconsistent session data, missing or unrecognized local playable pawns, and detection errors. The common detector uses game-state and network-state information rather than maintaining individual map whitelists. F8 runs two harmless diagnostic counters and writes the results to the UE4SS log.

### Requirements
- Sword Art Online: Fatal Bullet (PC)
- A working Fatal Bullet-compatible UE4SS installation

### Installation — diagnostic
1. Close the game and extract the archive.
2. Remove any earlier ModeProbe folder from your existing UE4SS Mods directory. Copy SAOFB_Mod_SafetyCheck into that Mods directory.
3. If your UE4SS installation uses mods.txt, ensure SAOFB_Mod_SafetyCheck : 1 is enabled and remove the old ModeProbe entry, if present.
4. Launch the game, press F8, and read UE4SS.txt (or UE4SS.log, depending on your installation). EXECUTED means the corresponding test counter increased; BLOCKED means it did not.

### Mod authors
Choose the supplied policy appropriate to your mod. The README explains the shared dependency and integration scope. The files are intended for developers and do not automatically change, disable, or repair unrelated existing mods.

### Verification
The project used 27 real captured game-state snapshots (offline, Abyss, CO-OP host/guest, and Hero PvP) and 174 synthetic cases. The v0.3 Lua policy implementation passed 201 local replay/simulation checks. In-game snapshots were collected with v0.1 and v0.2; the final v0.3 policy code was replay-tested outside the game. Guest lobby captures were successfully replayed, including a valid local pawn. Spectating without a playable pawn is blocked. Active guest mission results were not directly captured.

### Scope
This is a point-in-time permission check, not a continuous multiplayer enforcement or anti-cheat system. Individual mods remain responsible for their own persistent changes, transition handling and restoration. Unknown game modes are blocked by design. Static PAK changes cannot be disabled by this Lua framework alone. Use the framework in accordance with the game and platform rules.

### License and permissions
MIT. You are welcome to use, modify, integrate and redistribute covered source code under the terms of the included license. Preserve applicable copyright and license notices. Public-facing credit is appreciated but is not an additional requirement of MIT.

Suggested credit: SAOFB Game Mode Safety Framework — Scoobert.

### AI disclosure
The Lua implementation was generated with assistance from ChatGPT. Scoobert established the project requirements, provided the relevant game-state evidence, performed in-game diagnostics and maintains the project.

## GitHub release
Tag: v0.3
Release title: SAOFB Game Mode Safety Framework v0.3
Release type: Normal public release (not a pre-release)
License: MIT

### Release notes
- Shared map-independent game-mode detector.
- Offline-only and offline + CO-OP permission policies.
- Fail-closed handling for unknown or invalid states.
- Recognized CO-OP guest lobby detection and spectator readiness checks.
- PvP denial, including Hero lobby and match evidence.
- F8 read-only diagnostics, source code and installation guide. Replay tests are retained in the complete development archive.
- Documented scope and integration limitations.

Use the same license, credits, scope and disclosure on every official distribution site. Add the actual GitHub repository URL once it exists; no URL has been invented.

For the optional AI-assisted workflow and copyable policy prompts, see AI_INSTRUCTIONS.md.
