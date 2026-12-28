cask "shoji" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "82a57477b3c541bb39699b9e47ac2e2015eacbebfcb3730a33d1355ad144a50e",
         intel: "822a8449439bb4dc77c7798e29655e0425104a1d0a6f81949a09dd280db4367f"

  url "https://github.com/walnutgeek/shoji/releases/download/v#{version}/Shoji-#{version}-#{arch}.zip"
  name "Shoji"
  desc "Work alongside coding agents: humans talk, agents show"
  homepage "https://github.com/walnutgeek/shoji"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Shoji.app"

  # Not ~/.local/bin/shoji, show or hc: running gateways and the boxes use them.
  zap trash: [
    "~/.config/shoji",
    "~/Library/Application Support/Shoji",
    "~/Library/Caches/com.walnutgeek.shoji",
    "~/Library/Preferences/com.walnutgeek.shoji.plist",
    "~/Library/Saved Application State/com.walnutgeek.shoji.savedState",
  ]
end
