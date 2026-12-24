# Homebrew tap for MacMon

[MacMon](https://github.com/galenblakeman/MacMon) is a system monitor for macOS 15 or later.

## Desktop app

```bash
brew install galenblakeman/tap/macmon-app
```

If MacMon is already in Applications, add `--cask --adopt` after `install`. See the
[App guide](https://github.com/galenblakeman/MacMon/blob/main/docs/APP.md#install-with-homebrew) if macOS blocks it.

## Terminal app

```bash
brew install galenblakeman/tap/macmon-cli
```

Then run `macmon-cli`.

## MCP server

```bash
brew install galenblakeman/tap/macmon-mcp
```

Then add it to your client with `macmon-mcp register claude` or `macmon-mcp register codex`.
Before uninstalling, run `macmon-mcp unregister` with the same client name.

## Update or remove

Use `brew upgrade NAME` to update and `brew uninstall NAME` to remove, where `NAME` is
`macmon-app`, `macmon-cli` or `macmon-mcp`. Add `--zap` when uninstalling the app or CLI to remove its preferences too.

The unrelated `macmon` formula in Homebrew's main repository is a different project.
