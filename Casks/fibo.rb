cask "fibo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.10"
  sha256 arm:   "76520faca1e93d183cf96afea5ed7e3cfff346e8229b32ac6c5d49f14a7ad13b",
         intel: "e8b619850757aa9f7ea060c2d14174c8830933c3254cf1fe7202ad1719ae343e"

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
