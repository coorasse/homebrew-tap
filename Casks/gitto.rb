cask "gitto" do
  version "0.6.1"
  sha256 "d539279880805b6c6d5a621bfd268b7a0710fe780e409f3a3014c6c0da00c30c"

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
