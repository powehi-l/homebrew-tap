cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.24"
  sha256 arm:   "2806c52c4c69375f603def9776aad097c1cc539e5961c1c7cf88bb90ec3f5162",
         intel: "fa623bd565a5140ce011cca97bb3f12d506bcb1540dc4397f183835677206859"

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
