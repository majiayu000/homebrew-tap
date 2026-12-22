cask "quotabar" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.2"
  sha256 arm:   "ac43764e6c3c6f78258a332f0e2b1877e98d527319adb2bc21460fa674aff6bb",
         intel: "5ef420bca88caf8f802e72bf42b203d44eb07df70f7126fb2e3d2e5458a90bca"

  url "https://github.com/majiayu000/quotabar/releases/download/v#{version}/QuotaBar_#{version}_#{arch}.dmg"
  name "QuotaBar"
  desc "Menu bar monitor for AI coding assistant quotas"
  homepage "https://github.com/majiayu000/quotabar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "QuotaBar.app"

  zap trash: [
    "~/Library/Application Support/quotabar",
    "~/Library/Caches/com.starlight.quotabar",
    "~/Library/Caches/quotabar",
    "~/Library/LaunchAgents/QuotaBar.plist",
    "~/Library/Logs/quotabar",
    "~/Library/Preferences/com.starlight.quotabar.plist",
    "~/Library/WebKit/com.starlight.quotabar",
  ]
end
