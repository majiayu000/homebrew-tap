cask "fibo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.9"
  sha256 arm:   "f183e634fd5e67a0da58bfa725dca057dae5a3cbd35d8e2bed9c4cf19b797848",
         intel: "05ace794a8a81dd096ebbef18f3b551c597bb73dbe5268181c6ebed3be48f71c"

  url "https://github.com/majiayu000/fibo/releases/download/v#{version}/Fibo-#{version}-#{arch}.dmg"
  name "Fibo"
  desc "Native workbench for coding agents"
  homepage "https://fibo.page/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Fibo.app"

  zap trash: [
    "~/.config/fibo",
    "~/.local/share/fibo-workbench",
    "~/Library/Caches/Fibo",
    "~/Library/Logs/Fibo",
    "~/Library/Preferences/page.fibo.app.plist",
  ]
end
