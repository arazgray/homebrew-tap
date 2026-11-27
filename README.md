# arazgray/tap

## Coffee

[Coffee](https://github.com/arazgray/coffee) is a native player for video,
music, and photos. Install it on an Apple Silicon or Intel Mac:

```sh
brew install --cask arazgray/tap/coffee
```

Homebrew installs `Coffee.app` and its `mpv`, `libheif`, and `ffmpeg`
dependencies. The app is not notarized, so macOS may block it on first launch.

To upgrade:

```sh
brew update && brew upgrade --cask arazgray/tap/coffee
```

## az

[`az`](https://github.com/arazgray/az) is a fast, small & sane terminal text
editor.

### Install

```sh
brew install arazgray/tap/az
```

Then run `az --version`.

### Upgrade

```sh
brew update && brew upgrade arazgray/tap/az
```

### From source (no tap)

```sh
brew install rust
cargo install --locked --git https://github.com/arazgray/az.git --tag 4.0
```

### Maintainer notes

New `az` release? Bump `url` (short tag, e.g. `4.1`), `version` (full Cargo
version, e.g. `4.1.0`), and `sha256` (of the tag archive) in `Formula/az.rb`,
or `brew bump-formula-pr --version=<ver> arazgray/tap/az`.

### az CI (one-time setup)

The `az` formula workflow is not enabled yet. To enable it: open
<https://github.com/arazgray/homebrew-tap/new/main?filename=.github/workflows/test.yml>,
paste the contents of
[`test-workflow.yml`](https://github.com/arazgray/az/blob/main/dist/homebrew/test-workflow.yml),
and commit. It installs the formula from source on `macos-15` +
`macos-15-intel` and runs `brew test` + `brew audit`.

## Maintaining the Coffee cask

After publishing a new Coffee release, update the version and both macOS ZIP
checksums in [`Casks/coffee.rb`](Casks/coffee.rb) from the release's
`SHA256SUMS.txt`. The Coffee cask workflow tests installation on both Mac
architectures.
