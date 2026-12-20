cask "haikos-clean" do
  version "1.2.2"
  sha256 "73767ed99667ce0ad8c4c093f74aac2d15fcfb54ca65ab9bc0f4eeb3f8e7229f"

  url "https://github.com/HaikoTek/haikos-clean-app/releases/download/v#{version}/HaikosClean_#{version}_universal.dmg"
  name "Haikos Clean"
  desc "Privacy-first storage cleaner for developers and AI coding tools"
  homepage "https://haikosclean.haikotek.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app checks for new versions but leaves installing to `brew upgrade` on this channel.
  auto_updates false
  depends_on macos: :monterey

  app "Haikos Clean.app"
  binary "#{appdir}/Haikos Clean.app/Contents/MacOS/haikos"

  uninstall launchctl: "com.haikotek.haikosclean.weekly",
            quit:      "com.haikotek.haikosclean"

  zap trash: [
    "~/Library/Application Support/com.Haikotek.HaikosClean",
    "~/Library/Caches/com.haikotek.haikosclean",
    "~/Library/HTTPStorages/com.haikotek.haikosclean",
    "~/Library/LaunchAgents/com.haikotek.haikosclean.weekly.plist",
    "~/Library/Preferences/com.haikotek.haikosclean.plist",
    "~/Library/Saved Application State/com.haikotek.haikosclean.savedState",
    "~/Library/WebKit/com.haikotek.haikosclean",
  ]
end
