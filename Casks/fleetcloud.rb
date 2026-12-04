cask "fleetcloud" do
  # scripts/release-app.sh fills in version (the release's version and build)
  # and sha256 for each release, in the tap's copy.
  version "0.1.8,2308"
  sha256 "5cb8e0ecab34433fc2254e64fd36805ad61efd52233da3f09be45bb9144d54e8"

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
