cask "doriterm" do
  arch arm: "arm64", intel: "x64"

  version "0.1.156"
  sha256 arm:   "e3d8bf82e7b00d8c3e5cc37f699431b9f4f8c8e9b120b9352b6ac5853b28bd43",
         intel: "0ce68a30816063586faaf3fd40bca7dab3eab79f9746c09833d2a0d89c89c36f"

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
