cask "fibo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.8"
  sha256 arm:   "e1a164c6d8d4deae56778660c199fd97bbff9a51dfc430b2053c09083b03cf7f",
         intel: "f38888117e973bd367e2fbbf2e9ea3d885695658dd2f39327156aace889053a7"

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
