cask "fleetcloud" do
  # scripts/release-app.sh fills in version (the release's version and build)
  # and sha256 for each release, in the tap's copy.
  version "0.1.12,2770"
  sha256 "447511bac2ebb8ad0bcae31e4be494e76039f08860c5f7ac1dff33b602b1f577"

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
