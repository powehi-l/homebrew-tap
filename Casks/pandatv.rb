cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.23"
  sha256 arm:   "a3c2ad6d5e25c1c1abf807c6895c75480c253577ea4a9c664dfac31d0edb8bd6",
         intel: "4fbec6c0d169e59a313e5daf6d910db0c624c2cf1b32f5d3eedfbc96e3bd7760"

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
