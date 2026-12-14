cask "quotabar" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "dae7c11a8d66449be171a4dedb9636b15fea6d31c9ec1854eccb8f7b70571e8f",
         intel: "19e4c39174bfbfe3e29a28b11b37f4a4e4434e9d990c7e59c7c08cf8f9a541ed"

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
