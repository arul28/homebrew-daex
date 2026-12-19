cask "daex" do
  arch arm: "arm64", intel: "x64"

  version "1.2.149"
  sha256 arm: "169fb9236106f6383d89779ad3a6ba40f5f8a53c0d5dda62ab45e338a009fb7b", intel: "d25ca65e02dc3ef1f6990d76f3113dce962ce0e04242ade91fa055f5eeac4e86"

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
