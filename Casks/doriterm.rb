cask "doriterm" do
  arch arm: "arm64", intel: "x64"

  version "0.1.150"
  sha256 arm:   "945274233fb875d951569a4ecc0a961a1c29e6d7d2023c146c5378a899d7b38d",
         intel: "086ba2074352d19960e713f8f00e0ef08adb0ce8a02ab21e45e68ded891d1b53"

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
