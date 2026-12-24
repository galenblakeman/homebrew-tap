cask "macmon-app" do
  arch arm: "arm64", intel: "x64"

  version "7.0.1"
  sha256 arm:   "778a591e184fe6b1150a23dfede08f6e3ef30707985ab3b417f9bbcc46284611",
         intel: "cc282c11f2e40731980538e435aaf5cf7936f193d7fedd94af4d972dd73ce7fb"

  url "https://github.com/galenblakeman/MacMon/releases/download/v#{version}/MacMon-#{version}-osx-#{arch}.zip"
  name "MacMon"
  desc "System monitor with history, incidents and diagnostics"
  homepage "https://github.com/galenblakeman/MacMon"

  livecheck do
    url "https://github.com/galenblakeman/MacMon/releases/latest/download/appcast-osx-#{arch}.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "MacMon.app"

  uninstall launchctl: "com.galenblakeman.macmon.collector",
            quit:      "com.galenblakeman.macmon"

  zap trash: [
    "~/Library/Caches/com.galenblakeman.macmon",
    "~/Library/HTTPStorages/com.galenblakeman.macmon",
    "~/Library/HTTPStorages/com.galenblakeman.macmon.binarycookies",
    "~/Library/Preferences/com.galenblakeman.macmon.plist",
    "~/Library/WebKit/com.galenblakeman.macmon",
  ]
end
