cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.7"
  sha256 arm:   "dd05f85942fd914ace9dfd1a58569d0541ae8d2005e3cd1cf7ed1376b990ff86",
         intel: "d93d0278cae71cc913347c2352b40a9756460b5b9900f17872087725ee2cf213"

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
