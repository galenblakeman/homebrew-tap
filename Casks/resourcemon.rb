cask "resourcemon" do
  arch arm: "arm64", intel: "x64"

  version "8.1.0"
  sha256 arm:   "e1dfb1abe3e76b8673ac4e3c5a3ac515c3584f242dcfdc74f41b031fda683d5a",
         intel: "519ff1184684b9ae3ed6b7a68d144894bc7ea14ea651b7af07ea4d448724e89c"

  url "https://github.com/galenblakeman/ResourceMon/releases/download/v#{version}/ResourceMon-#{version}-macos-#{arch}.zip"
  name "ResourceMon"
  desc "Light system monitor with history, a command-line tool and an MCP server"
  homepage "https://github.com/galenblakeman/ResourceMon"

  depends_on :macos

  app "ResourceMon.app"
  binary "#{appdir}/ResourceMon.app/Contents/MacOS/resourcemon"
  binary "#{appdir}/ResourceMon.app/Contents/MacOS/resourcemon-mcp"
end
