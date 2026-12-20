# bigduu Homebrew tap

[English](README.md) · [简体中文](README.zh-CN.md)

This tap provides the Bamboo desktop preview, [Bodhi AI](https://github.com/bigduu/Bodhi-AI) and the [Jiandu](https://github.com/bigduu/Jiandu), [Nova](https://github.com/bigduu/Nova), and [Magpie](https://github.com/bigduu/Magpie) command-line tools.

## Bamboo desktop preview (Lotus Native)

Requires Apple Silicon and macOS 14 or later. The [preview archive](https://github.com/bigduu/lotus-next/releases) includes the native client, local Bamboo engine and Chromium. It needs no Node.js or WebView. Move any existing manual copy of `Bamboo.app` out of Applications before installing.

```sh
brew tap bigduu/tap
brew install --cask bigduu/tap/bamboo
```

Open **Bamboo** from Applications. The preview is ad hoc signed and has not been notarized by Apple. The cask preserves the original signature and macOS quarantine. If macOS blocks the first launch, [review Apple's guidance](https://support.apple.com/en-us/102445) and only proceed if you trust the download.

Preview versions are pinned in separately reviewed PRs outside the stable updater. After a new pin lands, run `brew update` and `brew upgrade --cask bigduu/tap/bamboo`. To remove the app, run `brew uninstall --cask bigduu/tap/bamboo`. This leaves user data, Bodhi and the Bamboo CLI untouched.

## Bodhi AI and command-line tools

```sh
brew tap bigduu/tap
brew trust bigduu/tap
brew install --cask bigduu/tap/bodhi
```

Homebrew requires explicit trust to load formula dependencies from a third-party tap. `brew trust bigduu/tap` trusts this tap, including future packages from it.

The Bodhi cask supports Apple Silicon (arm64) and installs the published Bodhi DMG and prebuilt `jiandu` and `nova` command-line tools. These packages require no Rust or LLVM toolchain. Homebrew manages the two command-line tools separately so `brew upgrade` can update them. Install Magpie separately for the Telegram/Feishu bridge.

On first launch, Bodhi downloads and verifies Bamboo and Lotus Next from the official component catalog. If the catalog provides a browser runtime for your platform, Bodhi installs it too. See [Bodhi's component download guide](https://github.com/bigduu/Bodhi-AI#thin-shell-component-downloads).

To install only one of the command-line tools, use its fully qualified name; Homebrew trusts that item for the install:

```sh
brew tap bigduu/tap
brew install bigduu/tap/nova     # macOS only; installs the Nova release archive
brew install bigduu/tap/jiandu   # on macOS, installs the prebuilt universal Jiandu release
brew install bigduu/tap/magpie   # macOS / Linux x86_64; Magpie IM bridge for Bamboo
```

Check the installed tools with `jiandu --help`, `nova --version`, and `magpie --version`. From Jiandu 0.3.0, `--session-id` / `--project-id` are optional defaults — the host can pass identity per MCP call; installing the formula does not start a background service or configure an MCP host. Nova CLI also needs its own host configuration and macOS permissions for computer control. From Nova 0.3.0, macOS `nova mcp` expects a separately installed matching Nova.app (development preview, not in this tap) with Screen Recording and Accessibility granted to that app.

**Current release signing:** Bodhi `2026.9.20` is ad-hoc signed and has no notarization ticket. During cask installation, Homebrew automatically removes download quarantine from the installed Bodhi app, re-signs it locally with an ad-hoc signature while keeping the hardened runtime, and verifies the signature. This is the same local workaround as Bodhi’s self-sign script; the downloaded DMG remains checksum-verified and unchanged. `spctl` still rejects the app because ad-hoc signing is not Developer ID signing. This procedure skips Gatekeeper’s quarantine-based first-launch assessment and may require macOS privacy permissions to be granted again after upgrades. Remove the cask postflight steps when Bodhi publishes a Developer ID signed and notarized DMG (tracked in [Bodhi #75](https://github.com/bigduu/Bodhi-AI/issues/75)).

The Nova formula installs the CLI only. The separately published Nova.app archive is labelled development-only and is not part of this cask. Jiandu stores user memory under its own data root; uninstalling the formula does not delete that data.

Maintainers: update the cask and formula versions only after their upstream release assets are final. Copy SHA-256 values from the release assets and verify the downloaded bytes before merging. Test both macOS architectures when changing the Bodhi cask.

## Automatic tap updates

Agents and maintainers follow [AGENTS.md](AGENTS.md) and the
[complete local delivery workflow](docs/delivery-workflow.md) and
[Actions audit](docs/ci-workflow-audit.md).
PRs own their contract and native installation checks; main stores the accepted
definitions without another postmerge audit. The updater owns its prepared
candidate's native audit. [#24/PR25](https://github.com/bigduu/homebrew-tap/pull/25)
installed original-audit verification for automatic PRs, avoiding a repeated
Unit or installation run. Ordinary PRs still run their real contract and
two-architecture installation tests.

The updater first scans the stable release metadata and hashes the pinned Jiandu Linux source archive.
An explicit no-change result skips Unit, PR creation, snapshot upload and native
checks; a missing/unknown result or scan failure fails the job. A real candidate
runs Unit once, then independently prepares and fully verifies current downloads
before creating its PR. This scan is only routing; the manual full `probe` and
all original-output/proof checks retain their existing meaning.

[PR26](https://github.com/bigduu/homebrew-tap/pull/26) passed the original updater's
four prepare/native/merge jobs in [run40430189865](https://github.com/bigduu/homebrew-tap/actions/runs/40430189865).
Its [additional PR workflow](https://github.com/bigduu/homebrew-tap/actions/runs/40430245940)
expired awaiting approval with zero jobs. That failure is retained; it is not a
passed PR proof or a product failure. Two later successful schedules were no-ops
that still ran Unit under the earlier definition. These facts do not certify the
new scan's hosted execution or a future candidate's proof.

The `Update tap releases` workflow checks the latest published stable releases of Bodhi, Jiandu, and Nova every six hours. It also supports a manual run from `main`. When all three match, it performs a read-only no-op. The updater refuses downgrades and changed digests at the same version. Every Bodhi DMG selected by the reviewed cask and the universal macOS CLI archives for Jiandu and Nova must match their published asset digests. The standalone Jiandu formula on Linux builds the pinned release source with Rust. The updater hashes that source archive even when the scan finds no changes.

The current ARM-only cask selects the exact ARM DMG. Historical dual-architecture casks continue to require both DMGs. Version updates preserve that reviewed architecture contract, dependencies and installation behavior; missing selected assets stop the update. CI verifies the ARM installation and the explicit Intel rejection while retaining formula checks on both architectures.

For new versions, it resolves each upstream tag to an exact source commit and verifies all selected downloads, then opens one `automation/tap-<release-identity>` PR with the necessary cask/formula versions, URLs, hashes, and formula revision resets for new upstream versions. A snapshot fixes all three release identities, tap base, PR head, and candidate tree. The same workflow audits, fetches, and installs that exact candidate on Apple Silicon and Intel using the normal tap checks. It rechecks the releases, downloads, PR head/base, reviews, and required checks before merging the exact head. Version updates never push directly to `main`.

The PR body records an original run/prepare-attempt locator. Read-only PR jobs
use the verifier from the exact trusted base to authenticate the workflow ID and
path, repository, scheduled/manual main controller, immutable snapshot and live
candidate, then require successful original Unit and architecture-specific audit
jobs. A locator or bot branch name alone grants no reuse. Missing, foreign, stale,
failed or skipped evidence stops admission. The existing check names and the
`Tap Acceptance` aggregate pass only on real checks or authenticated successful
original checks. The first human PR landing the verifier runs the ordinary real
checks; automatic reuse is unavailable until the trusted base contains it.

If the updater squashes the PR before a proof finishes, the read-only verifier
checks that the bot merged the same PR, main points to that squash, its only
parent is the prepared base and its tree matches the audited candidate. A PR
closed without merging fails verification. The updater itself still requires an
open PR and an unchanged base before merging.

Proof jobs wait for prepare/native jobs only. They do not wait for the updater's
merge job or whole-run conclusion, so an approval-pending PR cannot create that
dependency cycle. A merge-only retry keeps the original snapshot attempt and
successful native results. A failed-native-only retry retains successful sibling
results and verifies the latest attempt of the failed target; rerunning prepare
requires its new locator and snapshot. Historical snapshots keep their existing
merge contract but cannot provide new automatic-PR proof.

Before any installation postflight, the checks mount the downloaded Bodhi DMG read-only and verify the original app's signature. Only the current valid ad-hoc signing class is admitted. A Developer ID/certificate signature or unknown signing state stops the update so a maintainer can migrate the temporary quarantine/signing workaround before accepting that release.

No PAT or additional secret is required. Repository administrators must enable **Settings → Actions → General → Allow GitHub Actions to create and approve pull requests**. Keep the default workflow permission at read-only; only the updater's prepare and merge jobs request `contents: write` and `pull-requests: write`. The verifier adds only Actions and pull-request read access. The updater retains its own checks when a `GITHUB_TOKEN` PR workflow does not start or awaits approval. Required checks and branch protection continue to apply to its merge; this change does not alter protection settings or bypass pending required checks.

If a release or PR changes during validation, a check fails, or a review requests changes, the workflow stops and leaves the PR for inspection. Rerun the updater after correcting the failure. When `main` has advanced, a later run can refresh its own bot-authored candidate if its diff can be reconstructed solely from the admitted releases, using an exact-head force-with-lease before repeating both architecture checks. It preserves human edits and requested changes. A competing automated release PR, stale orphan branch, or previously closed release PR requires maintainer review: close obsolete PRs and delete their automation branches before running again. The updater does not undo a maintainer's closure.

GitHub's merge endpoint guards the PR head but has no atomic expected-base option. The updater checks `main` immediately before the merge and verifies the landed tree afterwards; a concurrent base change in that final API interval is reported as a failure. Branch deletion also reads the exact audited SHA before DELETE, whose API has no compare-and-swap parameter. An already-deleted branch is successful cleanup; a head observed to have moved is preserved.

Maintainer checks:

```sh
node --test scripts/*.test.cjs
actionlint .github/workflows/check.yml .github/workflows/check-tap.yml .github/workflows/update-tap.yml
node scripts/tap-update.cjs probe # read-only; uses your existing gh authentication
```

`brew update` refreshes the tap metadata on a user's machine. Upgrade the application with `brew upgrade --cask bigduu/tap/bodhi` and both companion tools with `brew upgrade bigduu/tap/jiandu bigduu/tap/nova`.

## License

This tap's formulae, casks and documentation are licensed under the [MIT License](./LICENSE). The installed software keeps its own license.
