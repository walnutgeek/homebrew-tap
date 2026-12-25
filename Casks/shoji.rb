cask "shoji" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0-rc5"
  sha256 arm:   "cbe1544af55bb70b94c95336866ac5d0bf8d5cc5430685a0644c8b85c4a6b61b",
         intel: "4d419e3e056f95930d6629dbccaef37f8511a0e6c59d9cf3a78aad0447f813f1"

  url "https://github.com/walnutgeek/shoji/releases/download/v#{version}/Shoji-#{version}-#{arch}.zip"
  name "Shoji"
  desc "Work alongside coding agents: humans talk, agents show"
  homepage "https://github.com/walnutgeek/shoji"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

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
