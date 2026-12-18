# Homebrew tap for developer tools

Homebrew formulae and casks for [remem](https://github.com/majiayu000/remem),
[ccstats](https://github.com/majiayu000/ccstats),
[keyspoor](https://github.com/majiayu000/keyspoor),
[rust-litellm-gateway](https://github.com/majiayu000/litellm-rs), AtlasCloud CLI,
[markitdown-rs](https://github.com/majiayu000/markitdown-rs), [receipt](https://github.com/majiayu000/receipt),
[trustsweep](https://github.com/majiayu000/trustsweep), [rust1100-check](https://github.com/majiayu000/rust1100-check),
[bbhost-check](https://github.com/majiayu000/bbhost-check), [clonewatch](https://github.com/majiayu000/clonewatch),
[exposewatch](https://github.com/majiayu000/exposewatch), [vibeguard](https://github.com/majiayu000/vibeguard), and the [QuotaBar](https://github.com/majiayu000/quotabar)
and [Fibo](https://fibo.page) macOS apps.
This repository distributes packages; application source and usage documentation live upstream.

## Install

With [Homebrew](https://brew.sh/) installed, choose a formula:

```bash
brew tap majiayu000/tap
brew install remem
# Or: brew install keyspoor
# Or: brew install ccstats
# Or: brew install rust-litellm-gateway
# Or: brew install atlascloud-cli
# Or: brew install vibeguard
# Or: brew install markitdown-rs   (likewise receipt, trustsweep, rust1100-check,
#     bbhost-check, clonewatch, exposewatch)
```

| Formula | Installed command | Documentation | Platforms in this tap |
| --- | --- | --- | --- |
| [`remem`](Formula/remem.rb) | `remem` | [Agent memory and integration](https://github.com/majiayu000/remem#readme) | macOS and Linux, Intel and ARM64 |
| [`keyspoor`](Formula/keyspoor.rb) | `keyspoor` | [Secret scanning and agent interfaces](https://github.com/majiayu000/keyspoor#readme) | macOS and Linux, Intel and ARM64 |
| [`ccstats`](Formula/ccstats.rb) | `ccstats` | [Usage statistics](https://github.com/majiayu000/ccstats#readme) | Builds from source with Rust |
| [`rust-litellm-gateway`](Formula/rust-litellm-gateway.rb) | `gateway` | [AI gateway](https://github.com/majiayu000/litellm-rs#readme) | macOS, Intel and Apple Silicon |
| [`atlascloud-cli`](Formula/atlascloud-cli.rb) | `atlas`, `atlas-mcp` | [Pinned distribution release](https://github.com/majiayu000/homebrew-tap/releases/tag/atlascloud-cli-v0.1.0) | macOS and Linux, Intel and ARM64 |
| [`markitdown-rs`](Formula/markitdown-rs.rb) | `markitdown` | [Documents to Markdown](https://github.com/majiayu000/markitdown-rs#readme) | macOS Intel and Apple Silicon, Linux x86_64 |
| [`receipt`](Formula/receipt.rb) | `receipt` | [Agent Stop hook](https://github.com/majiayu000/receipt#readme) | macOS Intel and Apple Silicon, Linux x86_64 |
| [`trustsweep`](Formula/trustsweep.rb) | `trustsweep` | [Revoked CA scanner](https://github.com/majiayu000/trustsweep#readme) | macOS Intel and Apple Silicon, Linux x86_64 |
| [`rust1100-check`](Formula/rust1100-check.rb) | `cargo-rust1100-check` | [Rust 1.100 readiness check](https://github.com/majiayu000/rust1100-check#readme) | macOS Intel and Apple Silicon, Linux x86_64 |
| [`bbhost-check`](Formula/bbhost-check.rb) | `bbhost-check` | [Bitbucket SSH migration check](https://github.com/majiayu000/bbhost-check#readme) | macOS Intel and Apple Silicon, Linux x86_64 |
| [`clonewatch`](Formula/clonewatch.rb) | `clonewatch` | [Impersonating repo finder](https://github.com/majiayu000/clonewatch#readme) | macOS Intel and Apple Silicon, Linux x86_64 |
| [`exposewatch`](Formula/exposewatch.rb) | `exposewatch` | [Exposed container check](https://github.com/majiayu000/exposewatch#readme) | macOS Intel and Apple Silicon, Linux x86_64 |
| [`vibeguard`](Formula/vibeguard.rb) | `vibeguard-runtime` | [Coding-agent hooks](https://github.com/majiayu000/vibeguard#readme) | macOS and Linux, Intel and ARM64 |

QuotaBar and Fibo are macOS apps distributed as casks:

```bash
brew install --cask majiayu000/tap/quotabar
brew install --cask majiayu000/tap/fibo
```

| Cask | Installs | Documentation | Platforms in this tap |
| --- | --- | --- | --- |
| [`quotabar`](Casks/quotabar.rb) | `QuotaBar.app` | [AI quota menu bar app](https://github.com/majiayu000/quotabar#readme) | macOS, Intel and Apple Silicon (signed, notarized DMG) |
| [`fibo`](Casks/fibo.rb) | `Fibo.app` | [Workbench for coding agents](https://fibo.page) | macOS 14+, Intel and Apple Silicon (signed, notarized DMG) |

After installing remem, follow its upstream integration instructions or run `brew info remem`
for the tap's configuration steps. Installing the binary alone does not configure agent hooks.
Likewise, after installing vibeguard run `vibeguard-runtime install claude --dry-run` (or `codex`,
`grok`), then without `--dry-run`; `brew info vibeguard` repeats these steps.

The `atlascloud-cli` formula in this tap distributes the pinned v0.1.0 archives mirrored in
this repository. For the separately maintained AtlasCloud CLI distribution, see
[AtlasCloudAI/cli](https://github.com/AtlasCloudAI/cli#install) and its Homebrew instructions.

## Update or remove

```bash
brew update
brew upgrade remem       # Replace with the formula you installed
brew uninstall remem
```

Formula versions and download checksums are recorded in [`Formula/`](Formula/);
cask versions and checksums are in [`Casks/`](Casks/). Use `brew upgrade --cask <cask>`
and `brew uninstall --cask <cask>` for a cask (`--zap` also removes its settings and caches).

## Choose the intended formula and command

A fully qualified formula name selects this tap when another tap offers a similar
name. For example, to inspect and install this distribution of remem:

```bash
brew info --formula majiayu000/tap/remem
brew install majiayu000/tap/remem
remem --version
```

`brew info` and [Formula/](Formula/) show this tap's pinned release. An upstream
release announcement does not mean the formula already points to that release.
After installation, follow the upstream project's setup guide; remem's agent hooks
and a gateway's runtime configuration are separate from copying an executable.

### Which AtlasCloud distribution do I want?

This tap's `atlascloud-cli` v0.1.0 archives expose `atlas` and `atlas-mcp`.
The separately maintained [AtlasCloudAI tap](https://github.com/AtlasCloudAI/homebrew-tap#readme)
uses the formula name `atlascloud` and exposes `atlas`. Inspect the source and
version before choosing a distribution:

```bash
brew info --formula majiayu000/tap/atlascloud-cli
brew info --formula AtlasCloudAI/tap/atlascloud
command -v atlas
atlas version
```

Both can expose the same command name. Resolve any existing installation/link
conflict deliberately using Homebrew's output; installing one formula is not a
migration procedure for the other distribution.

## Support and upstream documentation

For a formula URL, checksum, build, or linking failure, open
[a tap issue](https://github.com/majiayu000/homebrew-tap/issues) with the fully
qualified formula, OS/architecture, pinned version, and exact error. For runtime
behavior, use the relevant upstream project's issue tracker from the table above.
Package licenses are declared in each formula and maintained by their upstream
projects; this tap is not a shared application with one setup or runtime license.

[Homebrew's tap documentation](https://docs.brew.sh/Taps) explains tap names and
fully qualified formula selection.

## Keyspoor updates

The [Keyspoor updater](.github/workflows/update-keyspoor.yml) checks the latest stable
upstream release hourly (GitHub schedules can be delayed) and can also be run manually
with **Run workflow**. It verifies all four binaries plus licensing files against the
release `SHA256SUMS`, installs and tests the macOS formula, and commits only
`Formula/keyspoor.rb`. It uses this repository’s short-lived `GITHUB_TOKEN`; no personal
access token or cross-repository secret is needed. Missing downloads, checksum mismatches,
installation failures, or rejected pushes fail the workflow visibly.
