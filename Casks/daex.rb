cask "daex" do
  arch arm: "arm64", intel: "x64"

  version "1.2.153"
  sha256 arm: "91f1d68ccb9bf4e268a0261bbef2a4beef4feaa8d9a44bb51a9c80be96fa8a13", intel: "27a77e83464b315462e0b1484a2ce922091e1dbf545bf03db764783ab45dc199"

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
