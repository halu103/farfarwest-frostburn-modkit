# FFWFrostburn8 download and installation website

Production: <https://farfarwest-frostburn-modkit.vercel.app/>.
This SvelteKit app is deployed with the Vercel adapter. Changing local files
does **not** change production until the new source is deployed.

## Local development and checks

Use Node.js 24 and pnpm 10. Copy `.env.example` to `.env` and set the public
repository/support links. A GitHub token is optional; never commit it or put it
in a `PUBLIC_` variable. No commercial game files are needed to build this site.

```sh
pnpm install --frozen-lockfile
pnpm test
pnpm check
pnpm build
pnpm dev
```

The game build label and preflight checklist share `src/lib/game-build.json`.
When the installer target changes, update its `gameVersion` and `artifactVersion`
from `../config/upstream.lock.json`. The web tests fail if either value drifts,
while the site can still build with Vercel's `web` root directory.

## Release discovery

The server reads the repository's public GitHub Releases API. It shows up to
100 published releases, including legacy and prerelease entries, newest first.
Drafts are excluded. A release must contain an identifiable Windows player ZIP
or Setup EXE. Standalone, game-version-qualified Setup files are supported.
Download URLs come from GitHub's actual asset metadata.

Successful pages require browser revalidation and allow the CDN to cache for
60 seconds, with a further 60-second stale refresh window. Failed requests are
not cached and show a direct GitHub Releases link. GitHub rate limits or API
outages can still prevent live fetching. An optional server-only
`PRIVATE_GITHUB_TOKEN` increases the authenticated API allowance.

`PRIVATE_GITHUB_API_URL` is optional and defaults to this repository's releases
endpoint. Existing query parameters are preserved; `per_page` is set to 100.
The token and API requests stay server-side.

## Publish and verify

1. Publish the mod release on GitHub with its standalone Setup/Uninstall EXEs
   and checksums.
   Preserve the historical `legacy-v1.2.3` tag and its assets.
2. Review and push the website changes to the branch connected to Vercel, or
   deploy them through your existing Vercel project. Use `web` as Root Directory,
   `pnpm build` as Build Command, and the Vercel/SvelteKit framework settings.
   `package.json` pins Node.js 24 for the build and `svelte.config.js` sets
   `nodejs24.x` for Vercel Functions.
3. Set the `.env.example` variables in Vercel's environment configuration.
   Keep `PRIVATE_GITHUB_TOKEN`, if used, server-only. Redeploy after changing
   environment variables.
4. Check that the new deployment is assigned to the production domain. Confirm
   that the newest published release links to its player assets and that legacy
   releases still link to their own Setup EXEs.
