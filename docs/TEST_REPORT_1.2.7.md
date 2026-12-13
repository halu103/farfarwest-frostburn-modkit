# v1.2.7 compatibility verification — 2026-12-13

## Steam target

The installed game is Merry Fishmas patch `0.4.0.1`, Steam build `27296792`,
depot manifest `438149413214020657`. The Steam News API identifies `0.4.0.1`
as the latest developer patch announcement. Steam's current local appinfo cache
also reports `depots/branches/public/buildid = 27296792`.
[Official patch notes](https://store.steampowered.com/news/app/3124540/view/686398872497423025)

Setup pins ProductVersion `++depot+ReleaseEngine_Dev-CL-4994` and executable
SHA-256 `F53821AE464D4482C6304BDD3B247086727E9C9444BEBE324E9CE1917BBAC479`.
The runtime remains UE4SS `v3.0.1-1183-gcdbc0b66`.

## Static verification

All four existing signatures match exactly once. Each function signature
points at a PE unwind function entry.

| Signature | File offset | Matches |
| --- | --- | ---: |
| FName_Constructor | `0x149A9C0` | 1 |
| GNatives | `0xFA6CB0` | 1 |
| ProcessLocalScriptFunction | `0x12035E4` | 1 |
| StaticConstructObject | `0x16BB280` | 1 |

Read-only extraction to ignored `work/compatibility-CL4994` confirmed that
eight focused packages match CL4785 byte for byte, including the missile,
three Session widgets, multiplayer manager/library, game mode and backup
struct. GameInstance, GameState and the Joker component have changed as whole
packages. Focused comparison of the native backup save/setter function exports
and mission-finished notification matched after resolving equivalent import
and name references. The Joker component's backup lookup, Found guard and list
assignment sequence also matched in a scoped serialized window. Other changed
game logic was outside that comparison.

The mod's gameplay source changes only the mod version and target-build label.
Both PowerShell 7 and Windows PowerShell 5.1 passed source validation and all
172 offline Lua checks. Setup and Uninstall passed read-only verification
against CL4994. Setup verified all 30 embedded payload files.

The isolated installer suite passed normal installation, backups, legacy-mod
handling, tampered-executable rejection and rollback. The uninstaller suite
passed mod-only removal, clean-snapshot restoration, preservation of unrelated
mods, corrupt-backup handling and failure rollback.

The website compatibility label is `0.4.0.1 / CL4994`. Its two regression checks,
Svelte type checks and the complete Vercel adapter build passed. The prior Node
version repair pins build Node.js to `24.x` and function runtime to `nodejs24.x`.
The temporary RAR support was removed following the upload correction.

## Player files

The four files in `dist/release-v1.2.7/` are standalone EXEs and their adjacent
SHA-256 files. Both EXEs report file version `1.2.7.0` and are unsigned.

| File | SHA-256 |
| --- | --- |
| FarFarWest-Frostburn-CL4994-FFWFrostburn8-v1.2.7-Setup.exe | `429456C0FAFBF46415233A50E50C9FCB27C3AEC66D9A0C3EDD54E30163033335` |
| FarFarWest-Frostburn-CL4994-FFWFrostburn8-v1.2.7-Uninstall.exe | `F2C52B817A4804985CB0A132BEE0044BA3E092439FEBC2A397CB63B8F0557AD0` |

Owned Lua source-tree SHA-256
`CB53304E400C78EB92C300551F742C5587FBF199D76C880984D94451F2A9AE98`.

In-game startup, live 5–8 player sessions and unmodded guest compatibility
remain pending. Release publication and website deployment are pending.
