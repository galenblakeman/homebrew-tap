cask "resourcemon" do
  arch arm: "arm64", intel: "x64"

  version "8.7.0"
  sha256 arm:   "8ab75f2f24dfd54ee9555f1a5ddd213c5d520a97b9c93c17592bf138330a6d55",
         intel: "48ebeaac12eafb9cb7f086cc2bb1c49ddbeb3f492da6fdd259bd50130c17b3e0"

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
