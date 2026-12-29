cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.22"
  sha256 arm:   "2a62eb9761f94ef8d43ca449dcba285c47cc85ef035231d272d16678822c6823",
         intel: "db2e9dc2ce20d80b593137e68d23190705571966ae47190cfe42faf7549f1879"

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
