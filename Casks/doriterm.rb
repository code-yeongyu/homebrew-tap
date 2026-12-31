cask "doriterm" do
  arch arm: "arm64", intel: "x64"

  version "0.1.183"
  sha256 arm:   "70dba0d6d1ef08b4d6fef3a38b2a34360ac504172ea0ebd3a70392d1dace1cb3",
         intel: "ffe35d095e1ef4b5e797f2fb246eb5e94c2f00f8efac7f12acb4dc9777ae6186"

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
