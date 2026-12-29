cask "daex" do
  arch arm: "arm64", intel: "x64"

  version "1.2.158"
  sha256 arm: "841b13590e21765321f7fe9de0c23c6ee0930c073bf328b5cb6c5ab875c7b617", intel: "02c41123f98ea02e5d9eaaecbdcfc90600ff593042978172890e18dc1a6f3e6c"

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
