cask "fleet" do
  # scripts/release.sh stable fills in version (the Stable's version and build)
  # and sha256 for each Stable, in the tap's copy.
  version "0.1.0,2112"
  sha256 "c920aede8f779fd99c0b7b5ae08df27cf45f397e44a08394b71fcaa231d47c6f"

  url "https://getfleet.cloud/download/app/Fleet-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Fleet"
  desc "One setup for every AI provider: skills, connectors and keys"
  homepage "https://getfleet.cloud/"

  livecheck do
    url "https://getfleet.cloud/releases/stable.json"
    strategy :json do |json|
      "#{json["version"]},#{json["build"]}"
    end
  end

  # Fleet updates itself, so Homebrew leaves updates to it.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Fleet.app"

  uninstall quit: "cloud.getfleet.Fleet"

  zap trash: [
    "~/Library/Application Support/Fleet",
    "~/Library/Caches/cloud.getfleet.Fleet",
    "~/Library/HTTPStorages/cloud.getfleet.Fleet",
    "~/Library/LaunchAgents/cloud.getfleet.fleetd.plist",
    "~/Library/Preferences/cloud.getfleet.Fleet.plist",
    "~/Library/Saved Application State/cloud.getfleet.Fleet.savedState",
  ]
end
