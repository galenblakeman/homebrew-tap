cask "macmon-mcp" do
  arch arm: "arm64", intel: "x64"

  version "7.1.0"
  sha256 arm:   "16bd2ff5176152f4c6fe35e5caaf5dfef5d2c3690b3a58f784483edcc222fa35",
         intel: "d188419de2d4c20e7a423adcfccc1a981b58f2cae54a943fd4a1085dde3c891e"

  url "https://github.com/galenblakeman/MacMon/releases/download/v#{version}/MacMon.Mcp-#{version}-osx-#{arch}.zip"
  name "MacMon MCP"
  desc "Local MCP server for system monitoring and diagnostics"
  homepage "https://github.com/galenblakeman/MacMon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  binary "MacMon.Mcp", target: "macmon-mcp"

  zap :not_required
end
