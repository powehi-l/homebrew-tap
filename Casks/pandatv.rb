cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.20"
  sha256 arm:   "04bdc8d7e412f6d222eb18859db8b9418e0f17f5792e01d668c2481d879c60e6",
         intel: "310a317863863af1f7a247cc28be00ae6b146aec0b160207f76f2b0a6c8b747e"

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
