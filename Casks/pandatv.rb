cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.13"
  sha256 arm:   "60f43e62b50206b56892c083f846cc41a90ef22e5bbd6a981fa302ee63e733e6",
         intel: "d288d7a894539858437abf79481fa0eff2f09e7f9f2484b80f0e67088ed51999"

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
