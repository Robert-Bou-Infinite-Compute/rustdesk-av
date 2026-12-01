# AV Screen Share (Ashlar-Vellum build of RustDesk)

This is the complete source of **AV Screen Share** ("Ashlar-Vellum Screen Share"), the screen-sharing client that
Ashlar-Vellum support asks customers to run so support staff can see and help on their screen (Windows + macOS).

- **Upstream:** https://github.com/rustdesk/rustdesk, tag `1.5.3` (commit `95cca3f661f635b3cc85c04935fe8d96d8f432ef`),
  submodule `libs/hbb_common` at `fae47e024dd83cef6aaecde0aa7d11731df11649`. © Purslane Tech Pte. Ltd. and the RustDesk
  contributors. Licence: GNU Affero General Public License version 3 (see `LICENCE`). Libraries under `libs/` keep their own
  licences (e.g. `libs/enigo`, `libs/scrap`: MIT).
- **Branch:** `av/1.5.3`. Release tags: `1.5.3-av1`, `1.5.3-av2`, …
- **What the Ashlar-Vellum build is:** incoming-only (it can't control other machines), locked to Ashlar-Vellum's own
  server and public key (it can't be repointed), one-time password only, no settings, and it leaves nothing persistent
  on the customer's machine (no service, LaunchDaemon, autostart or permanent password).
- **Not offered upstream:** these changes lock and rebrand the client for one organisation, so they are not suitable
  as upstream pull requests.

## Changes (every change, by id)

Each change is marked in the source with a comment `AV Screen Share (Ashlar-Vellum build), change <id>`.

| Id | What | Files |
|---|---|---|
| H1 | The exe file name (`rustdesk-host=…,key=….exe`, base64 JSON, or env `RUSTDESK_APPNAME`) can no longer override the server, key, API or relay. `get_license_from_exe_name()` always fails; upstream's body is kept, uncalled, as `upstream_get_license_from_exe_name()`. | `src/platform/windows.rs` |

## What ships

To be filled in at the first release: the macOS app bundle and the Windows zip, what each contains, and who signed what.

- macOS: signed "Developer ID Application: Ashlar-Vellum (3Z2VQ4H3YH)", notarized; this source as a zip inside the app
  at `Contents/Resources/`.
- Windows: every exe and DLL signed with Azure Trusted Signing (subject "Vellum Investment Partners, L.L.C."); this
  source as a zip next to the exe.
- The same source zip is published next to each download (workshop `support-tools/<tool>/<version>/`, with
  `SHA256SUMS`).
