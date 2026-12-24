cask "macmon-mcp" do
  arch arm: "arm64", intel: "x64"

  version "7.0.0"
  sha256 arm:   "58e55c24670264e7dfb75d4105ba0c7083568479e811b6b2a56e0e4daa1ff9f8",
         intel: "10a133b13298552b618dccfa79510334f7f24a623da9f84d69eb45a65541bcb5"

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
