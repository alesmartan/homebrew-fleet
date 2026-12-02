cask "fleet" do
  # scripts/release.sh stable fills in version (the Stable's version and build)
  # and sha256 for each Stable, in the tap's copy.
  version "0.1.1,2132"
  sha256 "b45a3e51b024d07ae7c5b7b6018e2dbeecefae7b6d4914cb66755c05f06e205f"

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
