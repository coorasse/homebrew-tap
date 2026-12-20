cask "gitto" do
  version "0.6.0"
  sha256 "56d99d32d9f754ba545d76136eb51624ac9ed195531dba135a6a288bb3167626"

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
