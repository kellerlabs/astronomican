# ⚙️ CI Overview

## 🚦 PR Gate

Branch protection on `main` requires `pre-commit`, `test-models` and `validate-title`. Renovate automerges a PR once all three pass and every update in it is on the allow-list in [renovate.json5](../../renovate.json5).

| Workflow | Job | Runs |
|---|---|---|
| [`ci.yml`](ci.yml) | `pre-commit` | Every `pre-commit` stage hook in [.pre-commit-config.yaml](../../.pre-commit-config.yaml), including scadfmt, flatten validation, actionlint, zizmor, yamllint and the Renovate config validator |
| [`ci.yml`](ci.yml) | `test-models` | `scadm render` on every `models/*/test/*.scad` |
| [`validate-pr-title.yml`](validate-pr-title.yml) | `validate-title` | Conventional Commit check on the PR title, which becomes the squash commit |

A PR may merge while behind `main`: the ruleset leaves "require branches to be up to date" off, and Renovate rebases only on conflict (`rebaseWhen` in [renovate.json5](../../renovate.json5)). Turning either on reruns CI on every open PR after each merge.

Keep `ci.yml` free of path filters: a required check that never reports blocks the merge.

## 🚀 Releases

- [`release-please.yml`](release-please.yml) keeps a release PR open on every push to `main`. It carries the `automerge` label.
- [`automerge-release.yml`](automerge-release.yml) enables auto-merge on labeled PRs every Monday at 06:00 UTC, or on manual dispatch.

Both authenticate as the `kellerlab-release-please` GitHub App through the `RELEASES_APP_ID` and `RELEASES_APP_PRIVATE_KEY` secrets. A `GITHUB_TOKEN` push starts no workflows, so a release PR opened with it would never run CI.

Changelog sections in [release-please-config.json](../config/release-please-config.json) and the title types in [`validate-pr-title.yml`](validate-pr-title.yml) must list the same commit types.
