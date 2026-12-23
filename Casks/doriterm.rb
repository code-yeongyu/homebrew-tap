cask "doriterm" do
  arch arm: "arm64", intel: "x64"

  version "0.1.149"
  sha256 arm:   "c608c17ad637a34a26cf4fe8ce9c33e8a9ff5391d331fd887138453f310a36ca",
         intel: "d9d72134ddaae9b4810d42bb5a8ef3d667d3f6f62f769f01fb1d1835faa07da5"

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
