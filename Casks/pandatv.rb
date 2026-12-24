cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.19"
  sha256 arm:   "a489c4b375b5c54e0416fc011a3b8fa5ae3022c72319cf2493c74f9cbefb01e2",
         intel: "74528bedd0abc4473de388b12d4f9eb7262f2b815c134fd72927ad1583938a5c"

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
