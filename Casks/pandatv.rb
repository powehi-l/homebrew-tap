cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.12"
  sha256 arm:   "347c69e61615bfbdca5d48a98f6a4f983f6bf277b3318a3290faf46748e40047",
         intel: "7054ab6913dc4dda567d150f6e4e862e2206c4f6974b5e8e75101c45272f6308"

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
