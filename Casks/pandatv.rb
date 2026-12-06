cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.6"
  sha256 arm:   "b8f0be7c94e995f95e2ce854d43a84ed2dff41bdd5a9f8ac22bd93de4c8db49c",
         intel: "496d7e043939dd385515137aa0ee091583e0baa56c594b398b4b41ba531a1c0c"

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
