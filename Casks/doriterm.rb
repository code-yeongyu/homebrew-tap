cask "doriterm" do
  arch arm: "arm64", intel: "x64"

  version "0.1.135"
  sha256 arm:   "afe3061db1d1111e17ce806d7232a86cf7894b3a779999258a703a687adc409f",
         intel: "b176f7f4d65b928900460f5d63fb566aed3f344a6a7edb28c2ed46d30ce1b685"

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
