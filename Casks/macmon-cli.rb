cask "macmon-cli" do
  arch arm: "arm64", intel: "x64"

  version "6.2.0"
  sha256 arm:   "373a4ba47246e3d2c5b537eb6fcbac855407c95e7ecc7c5766935230a724c602",
         intel: "78cf2866661f3e4a841e83e8d4d77c4cf619d72c42af927bebd353099fd72c27"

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
