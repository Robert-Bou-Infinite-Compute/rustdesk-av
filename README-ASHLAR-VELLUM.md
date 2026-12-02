# AV Screen Share (Ashlar-Vellum build of RustDesk)

This is the complete source of **AV Screen Share** ("Ashlar-Vellum Screen Share"), the screen-sharing client that
Ashlar-Vellum support asks customers to run so support staff can see and help on their screen (Windows + macOS).

- **Upstream:** https://github.com/rustdesk/rustdesk, tag `1.5.3` (commit `95cca3f661f635b3cc85c04935fe8d96d8f432ef`),
  submodule `libs/hbb_common` at `fae47e024dd83cef6aaecde0aa7d11731df11649`. © Purslane Tech Pte. Ltd. and the RustDesk
  contributors. Licence: GNU Affero General Public License version 3 (see `LICENCE`). Libraries under `libs/` keep their own
  licences (e.g. `libs/enigo`, `libs/scrap`: MIT).
- **Branch:** `av/1.5.3`. Release tags: `1.5.3-av1`, `1.5.3-av2`, …
- **Submodule:** `libs/hbb_common` points to the Ashlar-Vellum fork https://github.com/Robert-Bou-Infinite-Compute/hbb_common,
  branch `av/1.5.3` (from upstream `fae47e0`); its changes are listed below with the file prefixed `libs/hbb_common/`.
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
| H2 | No `custom.txt` is read, and no custom-client string from the UI layer is accepted: `load_custom_client()` and `read_custom_client()` both apply the AV locks (L1) instead. Upstream's bodies are kept, uncalled, as `upstream_load_custom_client()` / `upstream_read_custom_client()`. | `src/common.rs` |
| L1 | The locked settings, filled in code where a signed `custom.txt` would put them: incoming-only, no settings / installation / TCP listen / address book / account (`HARD_SETTINGS`); our server `screen-share.ashlar-vellum.com` + its public key; one-time password only (8 digits); no LAN discovery, direct IP or websocket; screen + keyboard + mouse only; staff may record; no update check; no API server (`OVERWRITE_SETTINGS`, `OVERWRITE_LOCAL_SETTINGS`, `BUILTIN_SETTINGS`). The full list is `AV_HARD_SETTINGS` / `AV_OVERRIDE_SETTINGS`. | `src/common.rs` |
| H3 | Command-line arguments that change the config, password, id or pin, install / update / uninstall anything (app, service, drivers, certificate, printer), delete a file, elevate (`--elevate`, `--run-as-system`, `--quick_support`, `--portable-service…`), or start an outgoing connection are refused before they are acted on. Upstream gates some only by "installed + root" or not at all (`--import-config`, `--remove`). The list is `AV_DENIED_ARGS`. | `src/core_main.rs` |
| H4 | macOS: the app is never "installed" (`is_installed()` is always false; upstream counted `/Applications/<name>.app`), so the card that installs a LaunchDaemon + LaunchAgent never appears (it is also hidden for incoming-only) and the LAN-discovery listener never starts. Upstream's body is kept, uncalled, as `upstream_is_installed()`. | `src/platform/macos.rs`, `flutter/lib/desktop/pages/desktop_home_page.dart` |
| H5 | The ⋮ button next to the ID, which opens Settings and About even with settings disabled, is hidden for incoming-only / settings-disabled builds. | `flutter/lib/desktop/pages/desktop_home_page.dart` |
| H6 | No third-party STUN servers (upstream contacts stun.cloudflare.com, stun.l.google.com, stun.antisip.com and stun.nextcloud.com on every start and in every WebRTC answer, with no option to turn it off): `AV_USE_DEFAULT_STUN = false`; the STUN IPv6 probe is skipped. Upstream's list is kept for its tests; `test_webrtc_ice_server_list` is ignored. | `libs/hbb_common/src/webrtc.rs`, `src/common.rs` |
| H7 | Switch sides is refused in incoming-only builds: a controller's switch-sides request no longer makes this machine connect out (upstream ran `--connect`), and a switch-sides response, which upstream logs in without a password, closes the connection. | `src/server/connection.rs` |
| H8 | macOS: no URL scheme is registered (upstream's `CFBundleURLTypes` registered `rustdesk://`). | `flutter/macos/Runner/Info.plist` |
| H9 | Writing the device id over local IPC is refused when `disable-change-id` is set (upstream ignored it there). The automatic id change after an id conflict is in-process and still works. | `src/ipc.rs` |
| H11 | No rustdesk.com links in the AV builds: upstream's "Powered by RustDesk" line is hidden (L1 `hide-powered-by-me`) and its link is inert; the About page's RustDesk privacy statement and website links are hidden. | `flutter/lib/common.dart`, `flutter/lib/desktop/pages/desktop_setting_page.dart`, `src/common.rs` |
| N1 | The customer's first screen shows Ashlar-Vellum's privacy / ITAR notice, in bold, above the ID and one-time password. | `flutter/lib/desktop/widgets/av_notice.dart`, `flutter/lib/desktop/pages/desktop_home_page.dart` |
| N2 | A line "Ashlar-Vellum Screen Share · based on RustDesk (AGPL-3.0) · source & licence" is always visible; it opens the legal notices (copyright, no warranty, AGPL-3.0, where the complete source is). | `flutter/lib/desktop/widgets/av_notice.dart`, `flutter/lib/desktop/pages/desktop_home_page.dart` |
| H12 | Every session must complete the key exchange (fail closed). Upstream skips it when the controller doesn't request a secure connection (for a relay the controller chooses this) or when there is no key pair, and continues unencrypted when the controller sends an empty key or a wrong first message; the AV build refuses the session in all four cases. Direct-IP connections (never secure upstream, and disabled by L1) are refused too. | `src/server.rs` |
| ID1 | Device IDs are 10 digits starting with `2` (`2` + the 9-digit MAC-derived id; on an ID conflict, `2` + 9 random digits), so Ashlar-Vellum's server can tell its customers' sessions apart. | `libs/hbb_common/src/config.rs` |
| CI1 | Build: one manual-only workflow `av-build.yml` runs upstream's `flutter-build.yml` for Windows x86_64, macOS x86_64 and macOS arm64 only (the other jobs and the Windows ARM64 entry are switched off, the GitHub-release steps are off), producing unsigned run artifacts. Upstream's other workflows (CI, nightly, tag, F-Droid, playground, cache, webpki-roots) are removed from this branch. Signing happens off CI. | `.github/workflows/` |

## What ships

To be filled in at the first release: the macOS app bundle and the Windows zip, what each contains, and who signed what.

- macOS: signed "Developer ID Application: Ashlar-Vellum (3Z2VQ4H3YH)", notarized; this source as a zip inside the app
  at `Contents/Resources/`.
- Windows: every exe and DLL signed with Azure Trusted Signing (subject "Vellum Investment Partners, L.L.C."); this
  source as a zip next to the exe.
- The same source zip is published next to each download (workshop `support-tools/<tool>/<version>/`, with
  `SHA256SUMS`).
