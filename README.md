# Looptender Homebrew tap

**Already using Looptender?** Stop supervision and back up each loop’s state, configuration, prompts and accounts before replacing the binary. A running daemon can adopt the new build automatically. Saved state can change irreversibly. Follow the [v0.5.0 upgrade instructions](https://github.com/looptender/looptender/blob/v0.5.0/docs/releases/v0.5.0.md#upgrading-from-v040). Only v0.4.0 is a supported starting point. From v0.3.0 or earlier, follow the [v0.4.0 instructions](https://github.com/looptender/looptender/blob/v0.5.0/docs/releases/v0.4.0.md#upgrading-from-v030) first using the v0.4.0 release archive, or start fresh.

## Fresh installation

```sh
brew install looptender/tap/looptender
looptender version
```

Installs [looptender](https://github.com/looptender/looptender), which keeps long-running coding-agent loops going. This formula packages the published v0.5.0 archives for macOS and Linux and verifies their SHA-256 checksums. Those archives contain the `keepgoing` executable, and the formula adds `looptender` as a symlink to the same executable. Both commands report the released version and provide the same behavior.

The old formula name resolves through `formula_renames.json`, which records the same-tap package rename. On Homebrew 7, trust the canonical formula before installing through the old name:

```sh
brew trust --formula looptender/tap/looptender
brew install looptender/tap/keepgoing
```

There is no duplicate formula alias entry.

## Existing installations

A formula rename, executable symlink and installed tap receipt serve different purposes. The GitHub repository transfer preserves old download/Git redirects, but does not rewrite an installed `connorburgess/tap` receipt. Homebrew normally refuses migrating a renamed formula across different tap owners without an explicit override. No automatic cross-tap mapping is included here.

The [disposable fixtures](docs/validation.md) check fresh installs under both formula names, a canonical v0.3.0 package upgrade and both v0.2.0 rename paths. They exercise package receipts and commands only. Inspect the installed receipt and conflicts before considering any cross-owner migration. The forced migration is for the disposable fixture only.

Homebrew does not back up saved state, install the BB plugin or rewrite service definitions and command paths outside Homebrew.
