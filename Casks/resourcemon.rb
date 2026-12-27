cask "resourcemon" do
  arch arm: "arm64", intel: "x64"

  version "8.3.0"
  sha256 arm:   "8baa2cfee712eb09e5f0131176fbeb25caab880fea38efe5fb3d2629647b3846",
         intel: "4f42f466ccf98b63fc2ddb81b56e17c4668f6e0a205676537ca1e9457b467c20"

  url "https://github.com/galenblakeman/ResourceMon/releases/download/v#{version}/ResourceMon-#{version}-macos-#{arch}.zip"
  name "ResourceMon"
  desc "Light system monitor with history, a command-line tool and an MCP server"
  homepage "https://github.com/galenblakeman/ResourceMon"

  depends_on :macos

  app "ResourceMon.app"
  binary "#{appdir}/ResourceMon.app/Contents/MacOS/resourcemon"
  binary "#{appdir}/ResourceMon.app/Contents/MacOS/resourcemon-mcp"
end
