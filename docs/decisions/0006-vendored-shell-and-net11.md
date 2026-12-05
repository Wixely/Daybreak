# ADR 0006: Use .NET 11 and a vendored application shell

- Status: Accepted
- Date: 2026-12-04
- Owners: Wixely and implementation agent
- Supersedes: Runtime version in ADR 0001

## Decision

Use .NET 11, SDK 11.0.100 and ASP.NET Core 11.0.0, with the full Ubuntu Resolute container bases pinned by digest. Keep the existing interactive-server model, database manifest, authentication identity, API/MCP routes, feature flags, credentials and data paths. ADR 0001's Docker production profile remains the supported distribution; Windows interactive development is verified separately from native service installation.

Vendor the MIT-licensed shell source as a local Razor class library under `vendor/SelfHosted.AppShell`. Record file hashes in its manifest and review source updates before merging them. No private runtime package feed is required.

Appearance follows the computer preference, with dark mode when no preference is available. The 2026-12-05 correction removes the added selector and ignores its saved override. Use local browser icons derived from the existing SVG and a shared connection dialog that distinguishes connecting, retrying, failed, rejected and paused sessions. Preserve Daybreak's activity cards, kiosk layout and status colors. Theme tokens also cover inputs, administration, alerts and history.

Retain `/health` as a readiness alias. Add `/health/ready` and `/health/live`; readiness checks required application tables and the complete migration sequence. The executable's `--healthcheck` mode probes readiness without starting another application instance. Docker uses that mode directly.

## Evidence and limits

The Release suite passes 67 tests, including a missing-table case where readiness returns 503 while liveness stays 200. Two synthetic browser tabs synchronized completion and undo. Browser checks covered Light/Dark, persisted selection after navigation, cross-tab appearance changes and 390 px overflow.

The exact Linux image was tested against an offline full-volume copy. Existing administrator cookies and dashboard titles survived restart; key hashes remained stable. Browser scripts, icon variants and health routes loaded successfully, and the application process ran as UID 1654 after the existing ownership entrypoint. The live replacement preserved the Compose contract apart from image and pull policy, retained all 44 dashboard cards and established a secure WebSocket connection.

Full keyboard, screen-reader, zoom and native service acceptance remain open. No macOS support is claimed. Preserve the original image, Compose configuration and offline data/key backups for rollback.
