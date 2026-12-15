cask "fibo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.7"
  sha256 arm:   "1cadf885b363b3993ea44b913c2b1d0f3d3838d484b577c7f861fe5b617b3943",
         intel: "b957ccf692fb46e24b5506f19281eb749bccdf477739fa1a9db7136846f93349"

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
