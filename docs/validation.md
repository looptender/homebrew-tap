# Package rename validation

## Mapping and release boundary

`Formula/looptender.rb` and class `Looptender` are the canonical formula. `formula_renames.json` maps the unqualified old name `keepgoing` to `looptender`, as required for a same-tap rename. The rename metadata also resolves legacy install requests to that formula. Homebrew audit rejects an alias and rename entry for the same old name, so there is no duplicate `Aliases/keepgoing` file. Homebrew 7 requires explicitly trusting the canonical formula before resolving an old-name install; the fixture grants only that formula-scoped trust.

The original v0.2.0 archives contain `keepgoing`. Revision 1 installed that binary and added a relative `looptender` executable symlink. The revision made the existing release outdated for upgrade purposes. Renaming a receipt alone does not add the executable symlink. Tests check both executable names and their common real path. The v0.6.0 formula preserves this layout and pins the four macOS and Linux archives to the published [checksums](https://github.com/looptender/looptender/releases/download/v0.6.0/checksums.txt). It requires macOS 13 (Ventura) or newer, declared inside `on_macos` because a top-level macOS requirement would mark the formula as macOS-only.

Homebrew's `Formula#oldnames` uses the reverse rename mapping. `Formulary.tap_formula_name_type` resolves the old name through that mapping. `Migrator#from_same_tap_user?` checks installed receipt ownership; a `connorburgess/tap` receipt does not become a `looptender/tap` receipt merely because GitHub redirects a repository URL. No `tap_migrations.json` is added to the shared transferred tree.

References: [formula renaming](https://docs.brew.sh/Rename-A-Formula), [tap migration](https://docs.brew.sh/Migrating-A-Formula-To-A-Tap), and Homebrew [migrator](https://github.com/Homebrew/brew/blob/main/Library/Homebrew/migrator.rb), [formulary](https://github.com/Homebrew/brew/blob/main/Library/Homebrew/formulary.rb) and [formula](https://github.com/Homebrew/brew/blob/main/Library/Homebrew/formula.rb) implementations. Preparation also inspected installed Homebrew source at commit `bf464f57275cae0be106b43d190c98564ac59b0e`, without running its package manager.

## Disposable hosted fixtures

The workflow creates a separate GitHub-hosted macOS arm64 runner for each scenario. `scripts/check-package.sh` refuses developer-machine execution before any Homebrew command. It requires the hosted-runner environment, repository identity and runner workspace path. The workflow checks out full history so the old formula comes from the exact merged pre-rename tap commit `cb3ff9ebdd4a4534042ef5bd070ad7c65b1d2c1e`.

| Scenario | Exercise |
| --- | --- |
| `fresh` | Install the canonical formula, test both executables, check the new receipt, run strict online audit, uninstall and check both command links are gone. |
| `alias` | Trust only the canonical formula, then fresh install through `looptender/tap/keepgoing`, then verify the same canonical package, receipt, executable links and uninstall behavior. |
| `upgrade` | Install actual v0.2.0 from the pre-rename formula under `looptender/tap`, verify its receipt and absent new command, switch the tap to the tested head, upgrade and assert the canonical v0.6.0 receipt, both commands and uninstall. |
| `upgrade-v03` | Install the canonical v0.3.0 package from tap commit `792f0990399d4c7b911bcba84a2560d5c4c98dd8`, verify its receipt and both versions, switch to the tested head and upgrade to v0.6.0. |
| `upgrade-v05` | Do the same from the canonical v0.5.0 package at tap commit `a12b85c18bc58aee51c97cd6ecb530ee8f971992`. |
| `legacy-upgrade` | Install actual v0.2.0 under `connorburgess/tap` and trust only the canonical formula. Require an owner refusal and an unchanged receipt. Force migration only on this disposable fixture, upgrade to v0.6.0, then verify canonical receipt, commands and uninstall. |

Each scenario requires a canonical v0.6.0 receipt, both commands reporting v0.6.0, the relative symlink, formula tests and clean removal. These checks do not exercise [saved-state upgrades](../README.md).

All scenarios use real published archives and Homebrew-created receipts, not fabricated receipt JSON. They invoke version/help-only formula tests and no providers, loops or services. The forced legacy migration is fixture code, not an endorsed blanket command for an owner's installation. Homebrew 7.0.12 prints its cross-owner refusal while returning exit status zero. The fixture therefore requires the specific owner-refusal diagnostic, byte-identical original receipt and absent destination Cellar before permitting its explicit fixture-only migration; exit status alone is not treated as proof. The script checks migration refusal because Homebrew's dry-run path does not instantiate the migrator and therefore cannot prove its owner guard.

## Historical v0.2.0 rename evidence and limits

The results below cover the original four scenarios only. They provide no v0.6.0 installation or upgrade evidence.

[Run 43646291288](https://github.com/looptender/homebrew-tap/actions/runs/43646291288) passed all four scenarios on head `bfd9d4c801babb9a3d48487f8f72554f67aeecca` against base `cb3ff9ebdd4a4534042ef5bd070ad7c65b1d2c1e`, using Homebrew 7.0.12 on macOS 15 arm64. Fresh install plus strict online audit, old-name installation with canonical-formula trust, same-tap v0.2.0 upgrade and explicit legacy-owner migration/upgrade all passed. Each scenario verified the new receipt, both executable links/version outputs, formula tests and uninstall cleanup.

The initial run exposed invalid duplicate alias/rename metadata and missing canonical-formula trust. The redundant alias file was removed; the rename mapping resolves old names. A subsequent diagnostic run established that Homebrew prints the owner refusal but exits zero; the fixture now requires its specific diagnostic plus unchanged receipt and destination state. These findings were corrected without dropping the refusal, receipt, executable or cleanup assertions.

Local Ruby/shell/YAML/JSON syntax, rename metadata, unchanged published asset URLs/checksums and the developer-machine refusal guard also passed. No owner Homebrew checkout, receipt or executable was changed.

Native Intel macOS and Linux installation/upgrade, pinned or unlinked kegs, colliding preexisting `looptender` packages, custom prefixes and arbitrary old receipts are not covered. Existing configurations, services, plugins and running loops are not migrated. No new CLI release or live rollout is included.
