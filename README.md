<h1 align="center">🍺 botikadar's Homebrew tap</h1>

<p align="center">
  Homebrew casks for my macOS tools.
</p>

<p align="center">
  <a href="https://github.com/botikadar/homebrew-tap/releases/latest"><img alt="Tap version" src="https://img.shields.io/github/v/release/botikadar/homebrew-tap?label=tap&color=orange"></a>
  <a href="https://github.com/botikadar/claude-usage-widget/releases/latest"><img alt="Claude Usage version" src="https://img.shields.io/github/v/release/botikadar/claude-usage-widget?label=claude-usage&color=blue"></a>
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-green"></a>
  <img alt="macOS 13+" src="https://img.shields.io/badge/macOS-13%2B-lightgrey">
</p>

## Casks

| Cask | What it is | Requires |
| --- | --- | --- |
| [`claude-usage`](Casks/claude-usage.rb) | [Claude Usage](https://github.com/botikadar/claude-usage-widget): a floating card that keeps your Claude plan limits, reset times and renewal date in view, for one or several accounts | macOS 13+, Claude Code logged in |

## Claude Usage

<p align="center">
  <img src="https://raw.githubusercontent.com/botikadar/claude-usage-widget/main/docs/screenshot.png" alt="The Claude Usage card floating over the desktop, showing session and weekly usage with reset times" width="380">
</p>

### Install

```sh
brew tap botikadar/tap
brew trust --cask botikadar/tap/claude-usage
brew install --cask claude-usage
```

> [!NOTE]
> Recent versions of Homebrew only load casks from third-party taps you have trusted, hence the `brew trust` step. It trusts only this cask; `brew trust botikadar/tap` trusts everything in the tap.

### First launch

> [!IMPORTANT]
> Claude Usage is not notarized by Apple, so macOS blocks its first launch. Open **System Settings → Privacy & Security**, scroll down and click **Open Anyway**. Or run:
>
> ```sh
> xattr -dr com.apple.quarantine "/Applications/Claude Usage.app"
> ```

Then look for ✳ in the menu bar. The [project README](https://github.com/botikadar/claude-usage-widget#readme) covers features, accounts and settings.

### Update and uninstall

| To | Run |
| --- | --- |
| Update | `brew upgrade --cask claude-usage` |
| Uninstall | `brew uninstall --cask claude-usage` |
| Uninstall and remove its settings | `brew uninstall --cask --zap claude-usage` |
| Remove the tap | `brew untap botikadar/tap` |

## Versioning

The tap has its own version, in [`VERSION`](VERSION), tagged as `vX.Y.Z` with a GitHub release for each. Adding a cask raises the minor version; updating a cask raises the patch version. See [`CHANGELOG.md`](CHANGELOG.md).

## License

The cask definitions in this tap are released under the [MIT License](LICENSE). Each app has its own license; Claude Usage is also MIT.
