cask "daex" do
  arch arm: "arm64", intel: "x64"

  version "1.2.146"
  sha256 arm: "4c8bd5d79fcc0fdcf3618a6f3e850f09be4d2b9931b15615ca68c42b766d8864", intel: "6a54562773a3b0cb2c1233ae61913a3f5bd4255aa76bc620d8f7772b945012f7"

  url "https://github.com/arul28/DAEX/releases/download/v#{version}/DAEX-#{version}-#{arch}.dmg"
  name "DAEX"
  desc "Agent development environment for orchestrating coding agents, lanes, and PRs"
  homepage "https://github.com/arul28/DAEX"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "ADE.app"
  # `daex` is the command's name; `ade` stays its alias. The app puts `ade`
  # on PATH itself (~/.local/bin, adeCliAutoInstall.ts), so only `daex` is
  # linked here. Releases before the rename have no bin/daex: do not point
  # this script at one.
  binary "#{appdir}/ADE.app/Contents/Resources/ade-cli/bin/daex"

  zap trash: [
    "~/Library/Application Support/ADE",
    "~/Library/Caches/com.ade.desktop",
    "~/Library/Caches/com.ade.desktop.ShipIt",
    "~/Library/LaunchAgents/com.ade.runtime.plist",
    "~/Library/Preferences/com.ade.desktop.plist",
    "~/Library/Saved Application State/com.ade.desktop.savedState",
  ]
end
