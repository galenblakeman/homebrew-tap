cask "macmon-cli" do
  arch arm: "arm64", intel: "x64"

  version "7.1.0"
  sha256 arm:   "e61d8d4a16c2453be4d1a56da84ff128bcebf7ea4cd63acbc86d163794897eb1",
         intel: "7af63ab3af5780edc923669d43b3a3893b12042e199f84e4a454eafb1b1e0762"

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
