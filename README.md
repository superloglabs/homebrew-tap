# superloglabs/homebrew-tap

Homebrew tap for [Superlog](https://superlog.sh) on-host tools.

## Formulas

### superlog-agent

OpenTelemetry Collector + `superlog-log` helper binary for instrumenting macOS AppleScript automation. Source: [superloglabs/agent](https://github.com/superloglabs/agent).

```
brew install superloglabs/tap/superlog-agent
```

After install, run `superlog agent install` (from the separately-distributed `superlog` CLI) to configure the per-user LaunchAgent.

## License

Formulas in this tap are MIT-licensed. Each formula declares its own upstream license (`superlog-agent` is Apache-2.0, for example).
