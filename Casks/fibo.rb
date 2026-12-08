cask "fibo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.6"
  sha256 arm:   "3008e49834ddb3d16eb8d888a83158d7816020a3022488dae3652e3b94faea77",
         intel: "45a9bf4b39510d223a21f0db3b4e1b8e8f0ea62b03009b7e04b9483354003d6c"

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
