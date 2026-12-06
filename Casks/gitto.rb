cask "gitto" do
  version "0.3.0"
  sha256 "225561084fb85de4420570e3c025ffe83339342f2730ce6654df39631785a9b1"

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
