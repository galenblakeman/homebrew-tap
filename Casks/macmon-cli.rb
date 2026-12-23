cask "macmon-cli" do
  arch arm: "arm64", intel: "x64"

  version "7.0.0"
  sha256 arm:   "bab86ac381f681e62b59b180014d9ef039c300f8ecf270eef96ea187fd471568",
         intel: "0d9b203caa7391f2a5ae98d8fa502d1ee4da6bd9cfffd75a97a366badbfd8076"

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
