cask "doriterm" do
  arch arm: "arm64", intel: "x64"

  version "0.1.171"
  sha256 arm:   "848d8540e84fa492ebe3dc897158ab14b0b90079c922d10e1d771c410ff0410e",
         intel: "302408ef878277ff9c766ef8897b3c2ba75a24426a626bde148f6e05d17c7d57"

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
