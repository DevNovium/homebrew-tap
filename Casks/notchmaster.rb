# Homebrew cask for NotchMaster. Scripts/release.sh fills in the version and checksum and writes
# dist/notchmaster.rb; commit that file to the tap repo as Casks/notchmaster.rb.
cask "notchmaster" do
  version "0.9.3"
  sha256 "1e404ee3af614a0f92ff4daa2ab8b24bf7cddc28eeae6ac263d5a5cc0e8f0372"

  url "https://github.com/DevNovium/notchmaster-releases/releases/download/v#{version}/NotchMaster-#{version}.dmg"
  name "NotchMaster"
  desc "Live activities, media, files and coding agents in the MacBook notch"
  homepage "https://github.com/DevNovium/notchmaster-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Sparkle updates the app in place.
  auto_updates true
  depends_on macos: ">= :tahoe"

  app "NotchMaster.app"

  uninstall quit: "com.devnovium.notchmaster"

  zap trash: [
    "~/Library/Application Support/com.devnovium.notchmaster",
    "~/Library/Caches/com.devnovium.notchmaster",
    "~/Library/HTTPStorages/com.devnovium.notchmaster",
    "~/Library/Preferences/com.devnovium.notchmaster.plist",
  ]
end
