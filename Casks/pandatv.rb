cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.15"
  sha256 arm:   "c0ea868e358b196e681867b97965f9e89890eb51c6754d4e194a9e137a33b9e2",
         intel: "fe48c9db3e359b12fa461bbb9bed238ed84534a36c94f720328965eae02bce19"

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
