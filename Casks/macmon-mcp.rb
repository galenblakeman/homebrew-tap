cask "macmon-mcp" do
  arch arm: "arm64", intel: "x64"

  version "7.0.1"
  sha256 arm:   "e977fc38ce17ea33425b5ac1130b56c3fcc853865479abf30350e1a585d68b2a",
         intel: "2defb48baf24ad0e6a3a32bb62cefc0cdbc128afd5b224654e77b46b4c5fced0"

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
