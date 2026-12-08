cask "gitto" do
  version "0.4.0"
  sha256 "791c1cb71b2221219edca8b56aab4087a006223d7347825650daa9bbdb40fa30"

  url "https://github.com/coorasse/gitto-releases/releases/download/v#{version}/gitto-macos.dmg"
  name "gitto"
  desc "Git client with repositories over SSH"
  homepage "https://gitto.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "gitto.app"

  zap trash: [
    "~/.gitto",
    "~/Library/Logs/gitto",
    "~/Library/Saved Application State/io.github.coorasse.gitto.savedState",
  ]
end
