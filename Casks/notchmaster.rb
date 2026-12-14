# Homebrew cask for NotchMaster. Scripts/release.sh fills in the version and checksum and writes
# dist/notchmaster.rb; commit that file to the tap repo as Casks/notchmaster.rb.
cask "notchmaster" do
  version "0.9.1"
  sha256 "1c45a20dbd455629f90a32358ee6609c3a17db23909095c69553ebf8be70523b"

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
