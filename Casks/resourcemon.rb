cask "resourcemon" do
  arch arm: "arm64", intel: "x64"

  version "8.7.1"
  sha256 arm:   "5a93ed7afa84606679b35678136a608d5d5b725a83b331b9673ca81583f8be0d",
         intel: "3bffc71818cf4a456bae1f8232e42af333d5c7dea54ce0c7b8c9582de47358b3"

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
