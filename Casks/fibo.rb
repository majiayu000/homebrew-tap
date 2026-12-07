cask "fibo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.5"
  sha256 arm:   "b9453bf05ac5356ec100ed4fb1f3c1fd8efcc666934c308e48d052dfe2acfd7c",
         intel: "bd625af6cbe34524a46767ac58f633f60016914972505d0c9da17011265762f1"

  url "https://github.com/majiayu000/fibo/releases/download/v#{version}/Fibo-#{version}-#{arch}.dmg",
      verified: "github.com/majiayu000/fibo/"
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
