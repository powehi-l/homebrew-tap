cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.9"
  sha256 arm:   "c65da10dd05f8934cc04ae6317151bffcf7c4d98f2621dfedc8273ede7b3373f",
         intel: "792aec78fe9b59725f5279d5cec86899e60b6b6666980adbb613ac2903c79274"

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
