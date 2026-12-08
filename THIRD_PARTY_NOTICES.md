# Third-party notices

## RE-UE4SS

The build tooling downloads pinned release assets from
[UE4SS-RE/RE-UE4SS](https://github.com/UE4SS
-RE/RE-UE4SS). The tracked Far Far
West compatibility configuration also originates from that project. RE-UE4SS
is used under its MIT license.

Original Far Far West configuration commit:
`5b2663e955a2dfa15d7d960415dc737608dc676d`.

Bundled UE4SS runtime commit:
`cdbc0b66cb2bb5b4a3d2f69b6e61a8460961e54c`.

The CL4785 signature updates were checked against the local Steam executable
using the function locations reported by xyvorin in the
[Merry Fishmas UE4SS compatibility note](https://www.nexusmods.com/farfarwest/mods/2?source_placement=requirements&tab=posts).

## Far Far West

Far Far West and its executable/assets belong to their respective owners. No
game files or cooked game assets are included in this repository. The
compatibility scanner reads a locally installed executable to calculate a hash
and locate byte signatures. Installation changes only the user's local game
directory after creating a recoverable backup.

## Owned mod source

`FFWFrostburn8` and this repository's maintenance scripts are original project
source released under the repository's MIT license. The build has no dependency
on another Far Far West player-capacity mod or its distribution archive.
