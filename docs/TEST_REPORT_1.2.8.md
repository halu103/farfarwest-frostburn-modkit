# v1.2.8 verification — 2026-12-23

## Supported build

Far Far West Merry Fishmas `0.4.0.2 / CL5353`, Steam build `27610343`, depot
manifest `381488854109065044`. Steam completed the pending update before the
build checks. Setup validates the full executable ProductVersion
`++depot+ReleaseEngine_Dev-CL-5353` and SHA-256
`8DBBF4530A11132C1B9ADFBC39747C5436EC4D68805FF9FC2533AE06AB25F72E`.

The Lua diff contains only `MOD_VERSION` and `TARGET_BUILD_LABEL` updates.
The compatibility lock, current-version documentation and website build label
were updated to match. UE4SS remains pinned to `v3.0.1-1183-gcdbc0b66`.

## Checks

All four existing UE4SS signatures matched exactly once on the installed EXE.

| Signature | File offset |
| --- | --- |
| FName_Constructor | `0x13D2EF0` |
| GNatives | `0xFA6CB0` |
| ProcessLocalScriptFunction | `0x1183AC4` |
| StaticConstructObject | `0x17D4020` |

Source validation and 172 offline Lua checks passed under PowerShell 7 and
Windows PowerShell 5.1. Both EXEs passed native read-only verification against
CL5353, including validation of Setup's 30 embedded payload files. The two
website build-label tests passed.

The installer sandbox passed installation, backups, tampered-executable
rejection and rollback. The uninstaller sandbox passed mod-only removal,
snapshot restoration, unrelated-mod preservation, corrupt-backup handling and
rollback. The adjacent checksums match both final EXEs.

## Release files

The standalone EXEs and their `.sha256.txt` files are in `dist/release-v1.2.8/`.
Both EXEs are unsigned and report file version `1.2.8.0`.

| File | SHA-256 |
| --- | --- |
| FarFarWest-Frostburn-CL5353-FFWFrostburn8-v1.2.8-Setup.exe | `046E894AE5C56F3729B6F75D888A2074911A41D6190AA1373822F7AC047924D6` |
| FarFarWest-Frostburn-CL5353-FFWFrostburn8-v1.2.8-Uninstall.exe | `075E8F98A7C1718B754F36BED3A65EC10EA3EE2ADC3F872C0B33ECC9DD85F5CC` |

Owned Lua source-tree SHA-256
`1B481851FD2B5476B19B523D21B6E5D159F700C1EC901820837474B32F27881A`.

In-game startup and multiplayer on CL5353 remain untested. The existing game
mod installation is untouched by the build. GitHub publication and website
deployment are pending.
