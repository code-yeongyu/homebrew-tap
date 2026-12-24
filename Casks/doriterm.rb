cask "doriterm" do
  arch arm: "arm64", intel: "x64"

  version "0.1.153"
  sha256 arm:   "18cfad81f1f5f1f49c0f6f9bb88e171892d736231021e36e33d8d3ebdaa51bba",
         intel: "caa7f6b2e3a92e3928e89973a56a8bb1002dd2867a830abed9d107d09f68f9b2"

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

  caveats "If Doriterm is open, quit and reopen it to start the new version."
end
