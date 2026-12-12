cask "gitto" do
  version "0.5.0"
  sha256 "a2d376653eca498c2d7c140fe01e4e34f24d785ceb5cd53c88cc53a33a8d9dd4"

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
