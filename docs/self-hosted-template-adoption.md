# Self-hosted template adoption

Recorded: 2026-12-05. Review: 2026-12-12. Owner: application maintainer.

This application adopts self-hosted-blazor specification 0.3. The template is copied or forked and its reusable source is vendored into the application; builds require no private runtime library feed. The implementation uses .NET 11 with SDK 11.0.100. The template's configured-listener health fix is revision f89fa1086634071debd7d04a4a6fe6f3a9c58c1e.

The application vendors SelfHosted.AppShell source at revision ca8c540bb77446f7d56d9efba5d4c9b5314cd667. Its vendor-manifest.json records 13 maintained files and their hashes. The Git attributes preserve bytes across checkout. The original product artwork and application authorization remain owned by this repository.

## Compatibility and evidence

The candidate starts from be6a00f, with the reconciled application/deployment changes and the template adoption. Existing accounts, application data, encryption identity and enabled remote interfaces remain application-owned. Production replacement uses the existing deployment contract with an immutable image and retained rollback material. The deployment evidence below identifies the tested source inputs; release commits can also contain documentation, version and workflow updates.

67 Windows and Linux tests; missing-table readiness failure with live process health; two-tab completion/undo; full-volume clone and restart with the original cookie, keys and 44 cards.

The retained runtime build archive has source-manifest SHA-256 1fc7a3875bd12671b24c047afd537f36f1a808dc6c2ab2b7ad7678e8dcb55696. Later source-control metadata and this record do not retroactively change that archive identity. The final service-adapter source identity is 770c52eb3c7cca70694ef6fda6784b8b534dbb78e713e3e832bc9ae82ce43cab across 404 matching Windows/Linux inputs. Its deployed image is sha256:c6c444fa5b82c53d8cb30303cccff059046e40d0219b47bbd8df00ae6b79b9cf. The full Linux suite, strict-host/custom-port clone, original cookie, assets, restart, native health and CA-trusted HTTPS passed. Fresh stopped-state backup and the previous image remain available.

The staged native-health executable also passed Windows acceptance at a fresh custom port with strict host filtering, and returned exit code 1 after the test application stopped.

## Exceptions and remaining work

The demo test uses a fixed clock while retaining its 16-card assertion. Scheduling and completion history remain application-owned. Windows Service/systemd adapters and configured-listener native health are implemented; final Linux image acceptance and deployment are complete.

For browser consumers, Light/Dark/System, local icon/manifest assets and relevant connection states were exercised during adoption. First-paint capture, complete keyboard traversal and real retry/resume acceptance remain open. No macOS or installed native service-manager support is claimed by this record.

Recommended next action: application maintainer to review the source handoff and deployment evidence. Application maintainer owns broader platform/accessibility acceptance and future template merges. Keep rollback backups and images until the deployment review is accepted.

## Appearance correction, 2026-12-05

This amendment supersedes the earlier appearance policy and deployed identities above. Specification 0.4 follows the computer light/dark preference by default and updates live. If no preference can be determined, the fallback is dark. The added appearance controls are removed, and their saved overrides are ignored.

The vendored UI is pinned to a356b8285f6cddd22502f995c8399c743085aa03; the private template is ddce3fc9a34c1aff91020ce8866d8189822e0007. The final deployed image is sha256:4e2fd933e22812b735e51e86b9745bb852eabbcad05221f6405bab0ebf558a6b, with source-manifest SHA-256 ee27b3f6d4f6afdee33a510227e98e5f6631d25be60e437c531b328c0795a117 across 404 matching Windows/Linux inputs. Exact manifests are retained in the fleet work directory.

The published image passed cloned-state health, cookie/access, exact local appearance asset and restart checks before replacement. Browser checks cover live light/dark preferences, no-preference dark fallback and the retained-control policy. Actual clicks on the two preserved buttons pass. The shared connection dialog passes all six states in both themes at a mobile viewport. Daybreak, Stashographer and Monkeysphere Web suites pass 67, 222 and 264 tests respectively.

No deployment work remains for this correction. Recommended next action: application maintainer to review release results; users should refresh existing tabs to load the updated shell. Previously documented platform limits remain.
