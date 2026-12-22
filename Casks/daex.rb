cask "daex" do
  arch arm: "arm64", intel: "x64"

  version "1.2.151"
  sha256 arm: "c3ab3b6ae59770779172949323f0e9e1cc208ab3a31a3feef05cc487f7fcce59", intel: "98a3f0a272b031c9eb9223028ccbc63dee9914f6c4c57de0311be156643eca19"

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
