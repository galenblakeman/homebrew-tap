cask "resourcemon" do
  arch arm: "arm64", intel: "x64"

  version "8.3.1"
  sha256 arm:   "4f6c83db3923232f28d88b8957d84dd78366954b2ab1da8d4d6c5cb8da6e6a5e",
         intel: "09fa5dce3d815f7b311f15017aeaf5086972e6b4841a8c8e0912ecacf2fa20f0"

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
