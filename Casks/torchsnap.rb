cask "torchsnap" do
  version "0.16.0"
  sha256 "b23ea9c843ddd2a94d8cda985c74062a13533573f14cd5e14c5bffd957a5e6f6"

  url "https://github.com/jakobwesthoff/torchsnap/releases/download/v#{version}/Torchsnap.dmg"
  name "Torchsnap"
  desc "Keyboard-driven launcher with sandboxed WebAssembly gadgets"
  homepage "https://torchsnap.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Torchsnap updates itself from its own feed; `brew upgrade` only
  # replaces it with `--greedy`.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Torchsnap.app"

  uninstall quit: "app.torchsnap"

  # The autostart LaunchAgent is only removed by `zap`: an `uninstall
  # launchctl:` also runs on `brew upgrade` and `brew reinstall` and would
  # switch autostart off.
  zap trash: [
    "~/Library/Application Support/app.torchsnap",
    "~/Library/Caches/app.torchsnap",
    "~/Library/LaunchAgents/Torchsnap.plist",
    "~/Library/Logs/Torchsnap",
    "~/Library/Preferences/app.torchsnap.plist",
    # Left behind by Torchsnap 0.16 and older, which drew in a web view.
    "~/Library/WebKit/app.torchsnap",
  ]
end
