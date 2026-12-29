cask "resourcemon" do
  arch arm: "arm64", intel: "x64"

  version "8.4.0"
  sha256 arm:   "044657b135029c154b9ef18f9672ff4b49d5fa3feb191df9eed3cb2956fa09a0",
         intel: "348fe0ba990dd40cd23032284617611881d08976b1891b3a562553d2a5876bc6"

  url "https://github.com/galenblakeman/ResourceMon/releases/download/v#{version}/ResourceMon-#{version}-macos-#{arch}.zip"
  name "ResourceMon"
  desc "Light system monitor with history, a command-line tool and an MCP server"
  homepage "https://github.com/galenblakeman/ResourceMon"

  auto_updates true
  depends_on :macos

  app "ResourceMon.app"
  binary "#{appdir}/ResourceMon.app/Contents/MacOS/resourcemon"
  binary "#{appdir}/ResourceMon.app/Contents/MacOS/resourcemon-mcp"
end
