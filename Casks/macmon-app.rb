cask "macmon-app" do
  arch arm: "arm64", intel: "x64"

  version "7.1.0"
  sha256 arm:   "1d9f5898482f1b4abcdc1960e1973bcd0be4dbff7b8e1345052c494021c44f20",
         intel: "99cc865ccd50c23386710607cbc2aa14f9278139448b69f3edb03e6a0c6f93c4"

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
