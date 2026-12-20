cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.17"
  sha256 arm:   "def6571dabfd650fa6b7229b00b16809889ea8e8a957fdabe8d1de38896fd827",
         intel: "b66d6205df011694d14e3de77e21a4d9cca776d3da04cbc3fbc2760f7cdd5084"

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
