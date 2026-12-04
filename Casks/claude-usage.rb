cask "claude-usage" do
  version "1.2.0"
  sha256 "9c9ea8f8f54ea3d5148ace3cc57c894dc5de6b47bfcf1bdc2d77e278d0e4abce"

  url "https://github.com/botikadar/claude-usage-widget/releases/download/v#{version}/ClaudeUsage-#{version}-macOS.zip"
  name "Claude Usage"
  desc "Floating card showing Claude plan usage limits and reset times"
  homepage "https://github.com/botikadar/claude-usage-widget"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Claude Usage.app"

  uninstall quit:       "local.claude-usage",
            login_item: "Claude Usage"

  zap trash: "~/Library/Preferences/local.claude-usage.plist"

  caveats <<~EOS
    Claude Usage is not notarized by Apple, so macOS blocks its first launch.
    Open System Settings → Privacy & Security and click "Open Anyway",
    or run:
      xattr -dr com.apple.quarantine "#{appdir}/Claude Usage.app"

    It needs Claude Code installed and logged in.
  EOS
end
