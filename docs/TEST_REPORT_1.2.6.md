# v1.2.6 compatibility verification — 2026-12-08

## Steam target

- Far Far West **Merry Fishmas 0.4.0.0**, CL4785. [Official patch notes](https://store.steampowered.com/news/app/3124540/view/670635640232083555)
- The public Steam branch and local install both report build `27121194` and depot manifest `863926046672715636`.
- The executable reports `++depot+CanyonEngine_Dev-CL-4785` with SHA-256 `584AC7BCE2452A588F971FF0E182CCC540A10AE4029F6E941255814B14C50FD0`. Setup continues to require an exact match for both values.

## UE4SS startup compatibility

The previous `FName_Constructor` and `ProcessLocalScriptFunction` patterns both found zero matches on CL4785. The Fishmas compatibility configuration supplies replacements for both functions and adds a `StaticConstructObject` override. The `GNatives` pattern still matches. Each pattern has one match, and all three function patterns land at PE unwind function starts. [Community compatibility reference](https://www.nexusmods.com/farfarwest/mods/2?source_placement=requirements&tab=posts)

| Pattern | File offset | Matches |
| --- | --- | ---: |
| `FName_Constructor` | `0x149A930` | 1 |
| `GNatives` | `0xFA6CB0` | 1 |
| `ProcessLocalScriptFunction` | `0x1203554` | 1 |
| `StaticConstructObject` | `0x16BB1F0` | 1 |

The bundled runtime is the official `v3.0.1-1183-gcdbc0b66` archive, verified against GitHub's SHA-256 digest. This build includes the upstream change that validates an FName override using `ByteProperty`, which is available during early initialization. The CL4785 constructor entry is the wide-string wrapper specialized for Add mode. Runtime acceptance of the new overrides is pending. [Official runtime archive](https://github.com/UE4SS-RE/RE-UE4SS/releases/download/experimental/UE4SS_v3.0.1-1183-gcdbc0b66.zip) · [Upstream validation change](https://github.com/UE4SS-RE/RE-UE4SS/commit/b4544ce7a2027391f27efdf3876f3e9c48c9a594)

## Gameplay and package checks

- Targeted comparisons with CL3041 confirmed the existing four-lever missile check and delay call sites. The same-map Joker backup struct, backup lookup, identity and setter contracts are still present. The Session widgets retain the player-list and Allow Mods fields used by the mod. The game adds friendly-fire UI and session metadata.
- Source validation and all 172 offline Lua checks passed in PowerShell 7 and Windows PowerShell 5.1. Gameplay-source changes are confined to the version and build labels.
- Setup and Uninstall passed read-only verification against the installed CL4785 executable. Setup verified 30 embedded files, including all four runtime overrides. The sandbox setup test passed installation, backup, rollback, and rejection of a modified executable that still reports the correct version. The sandbox uninstall test passed mod-only removal, snapshot restoration, corrupt-backup handling, preservation of unrelated mods, and rollback.
- Both web regression tests, Svelte checks and the Vercel production build passed locally.

## Release files

The two unsigned EXEs and their adjacent checksum files are in `dist/release-v1.2.6/`. Both EXEs report file version `1.2.6.0`.

| File | SHA-256 |
| --- | --- |
| `FarFarWest-Frostburn-CL4785-FFWFrostburn8-v1.2.6-Setup.exe` | `2BAEA0C4DB50C72A09CE191DEFAADF4EEB84F067EE34E35A6DDE6CD1049E12B1` |
| `FarFarWest-Frostburn-CL4785-FFWFrostburn8-v1.2.6-Uninstall.exe` | `24224CB9BA4F7A76D6B913A05AFBA9E42108881B5C95404B189C12F35211CD28` |

Owned Lua source-tree SHA-256 `589B88D49090823DB39D553D7DCB9ED282EAEA7608091E52464001735440B168`.

In-game startup, live 5–8 player sessions and host-only compatibility with unmodded guests remain pending. All tests used read-only checks or isolated fixtures. Release publication and web deployment remain separate steps.
