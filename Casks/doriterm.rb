cask "doriterm" do
  arch arm: "arm64", intel: "x64"

  version "0.1.144"
  sha256 arm:   "92c351cd1e20de3c35003e530a92d36e79242811b12d4f9f41dd2b05d8d9157b",
         intel: "734ae838559c41763b76708773dd4c0cd3e371c20868fce8f24332b2c89a4e27"

  url "https://github.com/sisyphuslabs/doriterm/releases/download/v#{version}/Doriterm-#{version}-#{arch}.dmg"
  name "Doriterm"
  desc "Terminal for the shells and coding agents on all your machines"
  homepage "https://doriterm.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Doriterm.app"

  zap trash: [
    "~/Library/Application Support/doriface",
    "~/Library/Caches/@dorifacedesktop-updater",
    "~/Library/Caches/dev.omo.doriface",
    "~/Library/Caches/dev.omo.doriface.ShipIt",
    "~/Library/HTTPStorages/dev.omo.doriface",
    "~/Library/Preferences/dev.omo.doriface.plist",
    "~/Library/Saved Application State/dev.omo.doriface.savedState",
  ]
end
