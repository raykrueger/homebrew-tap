# Homebrew Tap

Homebrew tap for [mdless](https://github.com/raykrueger/mdless) — a
terminal-based markdown file viewer.

## Install

```bash
brew tap raykrueger/tap
brew install --cask mdless-rs
```

The cask installs the prebuilt macOS binary as `mdless`. New releases are
picked up automatically with `brew upgrade mdless-rs`.

## Casks

| Cask | Description |
|------|-------------|
| `mdless-rs` | Terminal-based markdown file viewer ([raykrueger/mdless](https://github.com/raykrueger/mdless)) |

The cask token is `mdless-rs` because `mdless` conflicts with an unrelated
formula of the same name in homebrew-core.

## License

[Apache-2.0](LICENSE)
