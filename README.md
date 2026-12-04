# botikadar's Homebrew tap

Homebrew packages for my macOS tools.

## Claude Usage

A tiny macOS widget that keeps your Claude plan usage in view: session and weekly limits, reset times and renewal date, on a floating card. See [claude-usage-widget](https://github.com/botikadar/claude-usage-widget) for details.

```sh
brew tap botikadar/tap
brew trust --cask botikadar/tap/claude-usage
brew install --cask claude-usage
```

Recent versions of Homebrew only load casks from third-party taps you have trusted, hence the `brew trust` step. It trusts only this cask; use `brew trust botikadar/tap` to trust everything in the tap.

The app is not notarized by Apple, so macOS blocks its first launch. Open **System Settings → Privacy & Security** and click **Open Anyway**, or run:

```sh
xattr -dr com.apple.quarantine "/Applications/Claude Usage.app"
```

Update with `brew upgrade --cask claude-usage`; uninstall with `brew uninstall --cask claude-usage` (add `--zap` to also remove its settings).
