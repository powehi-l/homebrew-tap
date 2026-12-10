cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.10"
  sha256 arm:   "fbd9dd2e9b896496bb9e86d4d1d04fe5f5638d35c9ffa0ca34f8a40b5643ef2b",
         intel: "1240e6617973eaebd139432a8810ff5e98a6277af3f5300e7bc4e083784fd888"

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
