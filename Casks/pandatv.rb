cask "pandatv" do
  arch arm: "arm64", intel: "x64"

  version "1.2.14"
  sha256 arm:   "4f268b30cc773ab0462fe1ef5881d8d8f2ccd40c5af51168a27abdb30303358a",
         intel: "153c22e99ec9808ad80009dc3d57ad56870523d7f42c752671ecb43db040f716"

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
