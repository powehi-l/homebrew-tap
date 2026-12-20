cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.16"
  sha256 arm:   "acb1e494d18169477488a3d53fb3de1a507b20e7c5dd38c5bf8ccbf313fb7dd5",
         intel: "be9dd16f39b6927900f694720d5a40114077f21943e6567b6204be9e923e1858"

  url "https://github.com/7788dev/PandaTv/releases/download/v#{version}/Panda-#{version}-mac-#{arch}.dmg"
  name "PandaTv"
  desc "Open-source cross-platform video streaming client with real-time danmaku"
  homepage "https://github.com/7788dev/PandaTv"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Panda.app"

  zap trash: [
    "~/Library/Application Support/Panda",
    "~/Library/Preferences/com.panda.desktop.plist",
    "~/Library/Saved Application State/com.panda.desktop.savedState",
  ]
end
