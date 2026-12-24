cask "macmon-cli" do
  arch arm: "arm64", intel: "x64"

  version "7.0.1"
  sha256 arm:   "24003da3a68c572fae456492230e6b6603c7cf72a087a69697c88eb263d103bd",
         intel: "7c00773ceb7ba27e84946ba1ae750ab43fc05b98ed8dfe921f4a63f8ddbf4dca"

  url "https://github.com/galenblakeman/MacMon/releases/download/v#{version}/MacMon.Cli-#{version}-osx-#{arch}.zip"
  name "MacMon CLI"
  desc "Terminal system monitor and diagnostics"
  homepage "https://github.com/galenblakeman/MacMon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  binary "MacMon.Cli", target: "macmon-cli"

  zap trash: "~/Library/Application Support/MacMon/Cli"
end
