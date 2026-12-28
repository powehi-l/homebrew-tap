cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.21"
  sha256 arm:   "b0ba32d3a34446fec27798538e54e9490815fc5591dc9407a3640f110b2ba8f1",
         intel: "21dd98d2c78ca40c15ddb8d40d3a6c17a5218e1757da4ef2d96feac4b6b53bef"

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
