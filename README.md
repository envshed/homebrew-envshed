# envshed/homebrew-envshed

Homebrew tap for the [`envshed`](https://envshed.com) CLI.

## Install

```sh
brew install envshed/envshed/envshed
```

The tap's name reduces to `envshed/envshed` (the `homebrew-` prefix is implicit), and the formula is `envshed`. The command above is equivalent to:

```sh
brew tap envshed/envshed
brew install envshed
```

## Upgrade

```sh
brew update
brew upgrade envshed
```

## What this tap ships

A single bottle-less formula (`Formula/envshed.rb`) that downloads the signed, notarized binary for your OS/arch from the matching release on [envshed/envshed](https://github.com/envshed/envshed) and installs it as `envshed`.

Supported platforms:

- macOS (arm64, x64) — notarized
- Linux (arm64, x64) — SHA256 + minisign verified

For Windows, npm, and curl installer paths, see [docs/install.md](https://docs.envshed.com/install).

## Release flow

1. `envshed/envshed` cuts a tag `cli-vX.Y.Z`.
2. The main repo's `cli-release.yml` uploads notarized binaries + `SHA256SUMS` to the GitHub release.
3. `mislav/bump-homebrew-formula-action` opens a PR against this tap rewriting `version` + `sha256` values.
4. The brew-test workflow (`.github/workflows/brew-test.yml`) runs `brew audit --strict --online` and `brew install --build-from-source` on macOS 14, macOS 13, and Ubuntu 22.04.
5. If CI is green, the PR is auto-merged and the new version is live within ~10 minutes of the release tag.

The token used by the bump action must be stored as `HOMEBREW_TAP_TOKEN` in the `envshed/envshed` repo secrets with `contents:write` on this tap.

## Policies

- `main` is branch-protected: PR required, `brew-test` status check required, and only the release bot token has write access beyond admin.
- Do not hand-edit `Formula/envshed.rb` versions or SHA values — the bump action is the single writer. Manual edits will race the next release.
- Formula-only PRs must keep `brew audit --strict` green. Add new deps with care; this tap is intentionally minimal.

## Reporting issues

File against the main repo: [github.com/envshed/envshed/issues](https://github.com/envshed/envshed/issues). Don't file here unless the bug is specifically a formula-packaging issue.
